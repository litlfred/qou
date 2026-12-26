"""Q_beta epsilon, y3: functionals built from the ruled weak vertex (W1-W5), preregistered.

Preregistered 2026-12-03 in /mnt/project-files/y3-routes/weak-vertex-preregistration.md before any
value was computed; every candidate reported. Weak vertex W_L = q^-1 J, W_R = q J, J = (s + s^-1)/[2]
(LeftLineDefinition.weakVertex, OneSidedWeakVertex.lean). Densities C = J(...) are scalar-invariant,
so W_L and W_R give the same density functional. Reading only; probe only: no witness, no row.
CODATA and m_e appear only in the comparison block.
"""
import sympy as sp, mpmath as mp
from qou_substrate.constants import q_at
q=sp.symbols("q",positive=True); qi=1/q; h=q-qi; b2=q+qi
S=[(q,sp.Matrix([[q,0],[1,-qi]]),-qi),(q,sp.Matrix([[-qi,1],[0,q]]),-qi)]
mul=lambda a,b:(a[0]*b[0],a[1]*b[1],a[2]*b[2]); add=lambda a,b:(a[0]+b[0],a[1]+b[1],a[2]+b[2])
sc=lambda c:(c,c*sp.eye(2),c); smul=lambda c,a:(c*a[0],c*a[1],c*a[2])
inv=lambda s: add(s,sc(-h))
J=lambda s: smul(1/b2, add(s,inv(s)))
yD=((q**4+1)/(q**2+1)**2, q**2/(q**2+1)**2, 0)
tau=lambda a,y: y[0]*a[0]+y[1]*a[1].trace()+y[2]*a[2]
dS=lambda s1,s2: add(sc(h**2/2),smul(-h/2,add(s1,s2)))
D0=dS(*S); n=-h*b2/2
R={}
for nm,C in [("W1 J(s1)",J(S[0])),("W2 J(s2)",J(S[1])),("W3 J(s1)J(s2)",mul(J(S[0]),J(S[1])))]:
    R[nm]=sp.simplify(tau(mul(D0,C),yD)/tau(C,yD)/n)
R["W4 subst W_L"]=sp.simplify(tau(dS(smul(qi,J(S[0])),smul(qi,J(S[1]))),yD)/n)
R["W5 subst W_R"]=sp.simplify(tau(dS(smul(q,J(S[0])),smul(q,J(S[1]))),yD)/n)
checks = []
def check(name, ok):
    checks.append(bool(ok)); print(("PASS " if ok else "FAIL ") + name)
check("J^2 = 1 on every block", all(sp.simplify(x) == 0 for x in [J(S[0])[0]**2 - 1, J(S[0])[2]**2 - 1]) and sp.simplify(J(S[0])[1]**2 - sp.eye(2)) == sp.zeros(2))
check("W1 = W2 (sigma1 <-> sigma2 symmetry of tau_D)", sp.simplify(R["W1 J(s1)"] - R["W2 J(s2)"]) == 0)
check("W3 = 1/y_D exactly", sp.simplify(R["W3 J(s1)J(s2)"] - 1/yD[0]) == 0)
check("W1 closed form", sp.simplify(R["W1 J(s1)"] - (q**8 + 2*q**6 + 4*q**4 + 2*q**2 + 1)/((q**2 + 1)**2*(q**4 + 1))) == 0)
check("W4, W5 closed forms", sp.simplify(R["W4 subst W_L"] + (q**6 - q**4 - q**2 - 3)/(q**2 + 1)**3) == 0 and sp.simplify(R["W5 subst W_R"] - (q**6 - q**4 + 3*q**2 + 1)/(q**2 + 1)**3) == 0)
import pathlib as _cc_pl, sys as _cc_sys  # noqa: E402  codata_constants lives in computations/substrate (bean qou-q5pf)
_cc_sys.path.insert(0, str(next(_p for _p in _cc_pl.Path(__file__).resolve().parents if (_p / "computations" / "substrate" / "codata_constants.py").is_file()) / "computations" / "substrate"))
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
with mp.workdps(max(40, mp.mp.dps)):
    qq=mp.mpf(str(q_at())); me=+_CODATA_M_E; Qc=mp.mpf(str(__import__("codata_constants").Q_BETA_MEV))
    pref=(qq-1/qq)*(qq+1/qq)/2; E00=me/(qq*(qq-1)); E0t=E00/(1-(1-1/qq)**2)
    for k,y in R.items():
        v=sp.lambdify(q,y,"mpmath")(qq)
        print("%-16s %s  Qb %s%% / %s%%   %s"%(k,mp.nstr(v,12),mp.nstr((pref*v*E00/Qc-1)*100,6),mp.nstr((pref*v*E0t/Qc-1)*100,6),sp.factor(y)))
    print("\n%d/%d checks" % (sum(checks), len(checks)))
    raise SystemExit(0 if all(checks) else 1)
