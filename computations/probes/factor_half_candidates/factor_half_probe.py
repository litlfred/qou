import json, warnings
import sympy as sp
warnings.filterwarnings("ignore")
a, b, m = sp.symbols('a b m', positive=True)
x, y, z = sp.symbols('x y z', real=True); X = [x, y, z]
Z = sp.zeros(2)
s = [sp.Matrix([[0,1],[1,0]]), sp.Matrix([[0,-sp.I],[sp.I,0]]), sp.Matrix([[1,0],[0,-1]])]
beta = sp.diag(1,1,-1,-1)
alpha = [sp.Matrix(sp.BlockMatrix([[Z,si],[si,Z]])) for si in s]
Sig = [sp.Matrix(sp.BlockMatrix([[si,Z],[Z,si]])) for si in s]
P = (sp.eye(4) + beta) / 2
psi = sp.Matrix(sp.symbols('f0:4', cls=sp.Function)).applyfunc(lambda F: F(x, y, z))
def p(k, F): return -sp.I * sp.diff(F, X[k])
def L(k, F):
    i, j = [(1,2),(2,0),(0,1)][k]; return -sp.I*(X[i]*sp.diff(F, X[j]) - X[j]*sp.diff(F, X[i]))
def D(ps, proj):
    out = sp.zeros(4, 1)
    for k in range(3):
        out += alpha[k]*ps.applyfunc(lambda e: a*p(k, e)) - sp.I*b*m*X[k]*(alpha[k]*beta*proj*ps)
    return out + m*beta*ps
def slcoef(proj):
    D2 = D(D(psi, proj), proj)
    sl = sp.zeros(4, 1)
    for k in range(3): sl += Sig[k]*psi.applyfunc(lambda e: L(k, e))
    # fit D2 = a^2 p^2 + b^2 m^2 r^2 stuff + m^2 + c1*beta*psi + c2*beta*sigma.L psi, find c2 by testing on a spin-orbit probe
    c = sp.symbols('c')
    pred = sp.zeros(4,1); r2 = x**2+y**2+z**2
    for i in range(4):
        pred[i] = -a**2*sum(sp.diff(psi[i], v, 2) for v in X) + b**2*m**2*r2*psi[i] + m**2*psi[i]
    resid = (D2 - pred).applyfunc(sp.simplify)
    return resid, sl
out = {}
r0, sl = slcoef(sp.eye(4))
# unprojected: resid should be -a b m beta (3 + 2 sigma.L) psi
chk = (r0 - (-a*b*m*beta*(3*psi + 2*sl))).applyfunc(sp.simplify)
out["control_unprojected_matches"] = bool(chk == sp.zeros(4,1))
r1, _ = slcoef(P)
# compare to c * unprojected cross term, solve c on component 0
tgt = (-a*b*m*beta*(3*psi + 2*sl))
c = sp.symbols('c')
eqs = [sp.simplify(r1[i] - c*tgt[i]) for i in range(4)]
out["C1_residual_components"] = [str(sp.simplify(r1[i])) [:200] for i in range(4)]
out["C1_equals_half_of_unprojected"] = bool(all(sp.simplify(r1[i] - tgt[i]/2) == 0 for i in range(4)))
out["C1_equals_unprojected"] = bool(all(sp.simplify(r1[i] - tgt[i]) == 0 for i in range(4)))
# C2: exact centroid and unweighted mean of l.s for j = l+-1/2
l = sp.symbols('l', positive=True)
ls_p, ls_m = l/2, -(l+1)/2
out["C2_degeneracy_weighted_mean"] = str(sp.simplify(((2*(l+sp.Rational(1,2))+1)*ls_p + (2*(l-sp.Rational(1,2))+1)*ls_m)))
out["C2_unweighted_mean"] = str(sp.simplify((ls_p+ls_m)/2))
out["C2_unweighted_mean_over_ls_plus_minus_gap"] = str(sp.simplify(((ls_p+ls_m)/2)/(ls_p-ls_m)))
# C3: cross term linear in b -> mean over b -> +-b is 0
out["C3_average_over_signs_of_cross_term"] = str(sp.simplify((sp.Symbol('t')*b + sp.Symbol('t')*(-b))/2))
print(json.dumps(out, indent=1))
from pathlib import Path
import sys
_HERE = Path(__file__).resolve().parent
if str(_HERE.parents[2] / "tools" / "qou-substrate" / "python") not in sys.path:
    sys.path.insert(0, str(_HERE.parents[2] / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import q0_stamped, WitnessBuilder as _WB
out_payload = {"scriptFile": Path(__file__).name, **out}
(_HERE / "factor-half-candidates.witness.json").write_text(
    json.dumps(_WB.stamp_staleness_metadata(q0_stamped(out_payload, "independent", "pure sympy symbolic algebra; never reads q0"), script_path=__file__, engine="sympy", q0_anchor=False), indent=1),
    encoding="utf-8",
)
