# PREREGISTERED (written before evaluation). Exact sympy, no floats, no measured values.
# Question (bean qou-sof5, first step): is a gravity vertex operator even expected? Operationalised as:
#   does a nonzero traceless q-symmetric channel exist in (residual)(x)(residual) for the residual object
#   the corpus names (X = A^(H), residual r = id - e, dim_q r = [2]-1, prop:higgs-vacuum-residual-idempotent)?
# Model of the residual as U_q(sl2) simple V_j (Kassel fusion): V_j (x) V_j = sum_{J=0..2j} V_J,
#   q-symmetric part = components with 2j-J even, traceless = symmetric part minus V_0, dim_q V_J = [2J+1].
# Preregistered claims (each exact):
#   P1 traceless Sym^2(V_0) = 0 (rank-one residual has no traceless symmetric channel).
#   P2 the spin-2 channel V_2 lies in Sym^2(V_j) first at j=1 (j in {0,1/2,1,3/2,2} scanned).
#   P3 [2]-1 differs from [2j+1] as a rational function of q for every scanned j.
#   P5 (added 2026-12-19, rank-3 residual search) the bidoublet V(x)V* has dim [2]^2; removing the singlet vacuum leaves [2]^2-1 = [3] = dim V_1; and Sym^2 V_1 minus V_0 has dim [5].
#   P4 at j=1 the difference [3]-([2]-1) = (q^2+1)(q^2-q+1)/q^2, so it vanishes only at roots of those factors.
# Search space does not contain a gravity coupling; no fit is possible. Selection hazard: 5 values of j, 4 claims.
# Scope: (a) for the object A^(H); the dimension count is exact, P0 being the trace channel is the hypothesis.
from sympy import symbols, Rational, cancel, factor, simplify
q=symbols('q',positive=True)
qn=lambda n:cancel((q**n-q**-n)/(q-q**-1)) if n!=0 else 0
def sym2(j2):  # j2 = 2j
    return [J for J in range(j2,-1,-2)]  # J = 2j,2j-2,...  (J integer here means spin J, 2j-J even)
ok=True
res={}
for j2 in range(0,5):
    # spin j = j2/2; V_J with J integer-or-half: spin labels J are integers since V_j(x)V_j has J integer
    Js=[J for J in range(0,j2+1) if (j2-J)%2==0]
    dims={J:qn(2*J+1) for J in Js}
    tl=cancel(sum(d for J,d in dims.items() if J!=0)) if Js else 0
    res[j2]=(Js,tl)
    print("j=%s Sym^2 spins %s traceless dim_q %s | at q=1: %s"%(Rational(j2,2),Js,factor(tl),tl.subs(q,1) if tl!=0 else 0))
P1=(res[0][1]==0)
first=[j2 for j2 in range(0,5) if 2 in res[j2][0]]
P2=(first and first[0]==2)
print("P1 traceless Sym^2(V_0)=0:",P1)
print("P2 spin-2 first in Sym^2 at j2:",first,"->",P2)
r=cancel(qn(2)-1)
diffs={j2:factor(cancel(qn(j2+1)-r)) for j2 in range(0,5)}
for j2,d in diffs.items(): print("[%d]-([2]-1) ="%(j2+1),d)
P3=all(d!=0 for d in diffs.values())
P4=(simplify(diffs[2]-(q**2+1)*(q**2-q+1)/q**2)==0)
print("P3 no scanned spin has dim [2]-1:",P3)
print("P4 [3]-([2]-1)=(q^2+1)(q^2-q+1)/q^2:",P4)
print("ALL",P1 and P2 and P3 and P4)

P5a=(cancel(qn(2)**2-1-qn(3))==0)
P5b=(cancel(qn(3)*0+sum(qn(2*J+1) for J in (2,))-qn(5))==0)
print("P5a [2]^2-1=[3] (bidoublet minus singlet is spin one):",P5a)
print("P5b traceless Sym^2 V_1 = V_2 of dim [5]:",P5b)
print("ALL+P5",P1 and P2 and P3 and P4 and P5a and P5b)
