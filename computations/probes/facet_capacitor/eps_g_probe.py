"""Which of epsilon, g, the charge unit can the corpus fix? Preregistered in PREREGISTRATION_EPS_G.md."""
from qou_substrate.constants import Q_MP  # noqa: E402
import sympy as sp
from mpmath import mp, mpf, sqrt, log
mp.dps = 50
e,g,A,V,Q,s=sp.symbols("epsilon g A V Q s",positive=True)
C=e*A/g
U_V=C*V**2/2; F_V=U_V/g; U_Q=Q**2/(2*C); F_Q=sp.diff(U_Q,g)
# S1: scaling (e,g)->(s e, s g) leaves C and U(V) invariant, changes F(V) as 1/s, F(Q) as 1/s
sub={e:s*e,g:s*g}
S1=[sp.simplify(x.subs(sub,simultaneous=True)/x) for x in (C,U_V,F_V,F_Q)]
print("S1 scale factors (C, U_V, F_V, F_Q):",S1)
q=Q_MP; h=q-1/q
# facet capacitance coefficients in units eps*a
Cto=1/sqrt(2); Ctt=3/(2*sqrt(2))
res=[]
for name,Ctarget in (("P1 Q^2/2C=E0, Q=1",lambda E0:1/(2*E0)),("P2 Q^2/2C=h*E0, Q=1",lambda E0:1/(2*h*E0))):
    for fac,Cc in (("tet-oct",Cto),("tet-tet",Ctt)):
        # eps_a*E0 = Cc^-1 * Ctarget*E0
        v=Ctarget(1)/Cc
        res.append((name,fac,v)); print(name,fac,"eps*a*E0 =",mp.nstr(v,12))
# S2 hit test: candidates from corpus objects for eps*a*E0 within 1 %
cands={"1":1,"q":q,"1/q":1/q,"q-1":q-1,"hbar_q=1-1/q":1-1/q,"hbar_q^2":(1-1/q)**2,"h":h,"1/2":mpf(1)/2,"z_D":q**3/(q**2+1),"q(q-1)":q*(q-1),"1/(q(q-1))":1/(q*(q-1)),"[2]=q+1/q":q+1/q}
hits=[(n,f,cn) for (n,f,v) in res for cn,cv in cands.items() if abs(v/cv-1)<mpf("0.01")]
print("S2 trials: 4 premises/facets x",len(cands),"candidates =",4*len(cands),"; hits:",hits)
# S3 Planck lengths
for nm,l in (("q/(q-1)",q/(q-1)),("sqrt(q)(q-1)",sqrt(q)*(q-1))): print("S3 Planck",nm,mp.nstr(l,10))
