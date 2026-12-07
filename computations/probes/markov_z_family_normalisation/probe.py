"""Markov-trace z family test, see PREREGISTRATION.md. sympy exact + mpmath 50 dps. No float64."""
import sympy as sp, mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
from sympy.utilities.iterables import partitions
set_compute_dps(50)
q=sp.symbols('q',positive=True)
def parts(n):
    return [tuple(sorted(sum(([k]*m for k,m in p.items()),[]),reverse=True)) for p in partitions(n)]
def s_lam(lam,Q,z,transpose_prefactor=True):
    conj=[sum(1 for l in lam if l>j) for j in range(lam[0])]
    nl=sum(i*l for i,l in enumerate(lam))
    if transpose_prefactor: nl=sum(j*c for j,c in enumerate(conj))  # n(lambda'); fixed by sum f^lambda s_lambda = 1, see PREREGISTRATION addendum
    r=Q**nl
    for i,l in enumerate(lam):
        for j in range(l):
            c=i-j; h=l-j+conj[j]-i-1
            r*=((1-Q)+z*(1-Q**c))/(1-Q**h)
    return r
zD=q**3/(q**2+1)
zC=sp.sqrt(q)/(q+1)
Q=q**2
def zp(M,z): return q*z if M=='M1' else -q*(z-(q-1/q))
yD={(3,):(q**4+1)/(q**2+1)**2,(2,1):q**2/(q**2+1)**2,(1,1,1):sp.Integer(0)}
q0=mp.mpf('1.1099785827513808075916690956107688798744991218736')
regC={(3,):'0.4153958',(2,1):'0.2809296',(1,1,1):'0.0227449'}
print("normalisation check (Sum f s = 1 for any z): as printed n(lambda): ", sp.simplify(sum(f*s_lam(l,Q,zp('M2',zD),False) for l,f in {(3,):1,(2,1):2,(1,1,1):1}.items())), "| n(lambda'):", sp.simplify(sum(f*s_lam(l,Q,zp('M2',zD)) for l,f in {(3,):1,(2,1):2,(1,1,1):1}.items())))
print("P1 dictionary test")
for M in('M1','M2'):
    okD=all(sp.simplify(s_lam(l,Q,zp(M,zD))-yD[l])==0 for l in yD)
    vals={l:s_lam(l,Q,zp(M,zC)).subs(q,sp.Float(str(q0),50)) for l in yD}
    okC=all(abs(sp.N(vals[l],8)-sp.Float(regC[l]))<2e-7 for l in yD)
    print(M,'D symbolic match:',okD,'| C at q0:',[sp.N(vals[l],8) for l in yD],'match 7dp:',okC)
M='M2'
zpD=sp.simplify(zp(M,zD)); print("P2 z_paper(D) =",zpD,"== -1/(1+Q):",sp.simplify(zpD+1/(1+Q))==0)
for n in range(3,7):
    bad=[l for l in parts(n) if len(l)>=3 and sp.simplify(s_lam(l,Q,zpD))!=0]
    print(" n=%d lambda with >=3 rows and s!=0:"%n,bad)
tD=sp.simplify(1+zpD/(Q-1)*(-1)) # z=(Q-1)(1-t) -> t=1-z/(Q-1)
print("P3 t(D) =",sp.simplify(1-zpD/(Q-1)),"; t-1 =",sp.simplify(-zpD/(Q-1)),"> 0 at q0:",sp.N((-zpD/(Q-1)).subs(q,sp.Float(str(q0),50)),10))
print(" positivity of s_lambda, rows<=2, n<=8 at q0:")
allpos=True
for n in range(1,9):
    for l in parts(n):
        if len(l)<=2:
            v=sp.N(s_lam(l,Q,zpD).subs(q,sp.Float(str(q0),50)),30)
            if v<=0: allpos=False; print("  nonpositive",l,v)
print("  all positive:",allpos)
print("P4 c=2 factor numerator zero:",sp.simplify((1-Q)+zpD*(1-Q**2))==0)
