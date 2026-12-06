"""Seifert orbit data of Brieskorn links x^a+y^b+z^c via the C* action (exact, Fractions, no floats).
Orbit of {x_k=0} points: gcd(a_i,a_j) orbits, isotropy gcd(w_i,w_j), w_i=L/a_i.  e = -L/(w1 w2 w3).
Checks (2,3,5)->S^2(2,3,5), e=-1/30; (2,4,5)->(2,5,5), e=-1/10.  Scope (a): orbit data only;
the Seifert beta invariants are NOT computed, only the admissible (b; beta) set consistent with e."""
from fractions import Fraction as F
from math import gcd
from itertools import product
def lcm(a,b): return a*b//gcd(a,b)
def data(a):
    L=lcm(lcm(a[0],a[1]),a[2]); w=[L//x for x in a]
    gen=gcd(gcd(w[0],w[1]),w[2]); orb=[]
    for i,j in ((0,1),(0,2),(1,2)):
        g=gcd(a[i],a[j]); s=gcd(w[i],w[j])
        orb+= [s]*g if s>1 else []
    e=-F(L,w[0]*w[1]*w[2])
    chi=2-sum(1-F(1,s) for s in orb)
    return L,w,gen,sorted(orb),e,chi
for a in ((2,3,5),(2,4,5),(2,5,5)):
    L,w,gen,orb,e,chi=data(a)
    print(a,"L",L,"weights",w,"generic isotropy",gen,"exceptional orbit orders",orb,"e",e,"chi_orb(g=0)",chi)
L,w,gen,orb,e,chi=data((2,4,5))
sols=[]
for betas in product(*[[b for b in range(1,s) if gcd(b,s)==1] for s in orb]):
    for b in range(-6,7):
        if b+sum(F(x,s) for x,s in zip(betas,orb))==-e: sols.append((b,betas))
print("W12 (2,4,5): (b;beta) with b+sum beta/alpha = -e:",sols)
print("star arms orders",orb,"-> Z3 permuting arms impossible (orders 2,5,5); only the two order-5 arms can swap")
print("D4 star: C^2/Q8 link base S^2(2,2,2): chi",2-3*(1-F(1,2)))
print("S^2/V4 -> S^2/A5 degree",60//4,"; (2,2,2) vs (2,3,5)")

# --- Corrected Seifert convention (checked on E8): e = -b + sum beta/alpha, central curve self-int -b,
# arms alpha/beta = Hirzebruch-Jung continued fractions.  E8 check: b=2, betas (1,2,4) -> e=-1/30.
def hj(a,b):
    out=[]
    while b:
        c=-(-a//b); out.append(c); a,b=b,c*b-a
    return out
print("E8 check e:",-2+F(1,2)+F(2,3)+F(4,5),"arms",[hj(2,1),hj(3,2),hj(5,4)])
# W12: the two order-5 orbits are exchanged by x -> -x (holomorphic, orientation-preserving, commutes with C*),
# so their betas are EQUAL.  Solve -b + 1/2 + 2*beta/5 = -1/10.
print("W12 equal-beta solutions:",[(b,bt) for b in range(1,8) for bt in (1,2,3,4) if -b+F(1,2)+2*F(bt,5)==-F(1,10)])
print("W12 arms:",[hj(2,1),hj(5,1),hj(5,1)],"central -1; e",-1+F(1,2)+F(2,5))
print("HJ duality beta<->alpha-beta: E8 5-arm",hj(5,4),"vs W12 5-arm",hj(5,1),"dual:",4+1==5)
