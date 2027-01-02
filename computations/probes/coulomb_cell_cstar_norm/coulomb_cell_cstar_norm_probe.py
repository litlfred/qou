"""C*-norm of one γγ vertex V = σ1 σ2^{-1} in H_3(q), real q > 1.

Preregistration: preregistration.md (committed first). Exact sympy for the structure,
mpmath at 60 dps for the value at the proton pin q0. No measured value enters a check.
"""
import json, pathlib, sys
import sympy as sp
import mpmath as mp

q = sp.symbols("q", positive=True)
h = q - 1/q
# (2,1) irrep, Young seminormal orthogonal form: sigma1 diagonal on the two tableaux.
s1 = sp.diag(q, -1/q)
a, b = sp.symbols("a b", real=True)
s2g = sp.Matrix([[a, b], [b, h - a]])
sol = sp.solve([sp.expand((s2g.det() + 1)),
                sp.simplify((s1*s2g*s1 - s2g*s1*s2g)[0, 0])], [a, b], dict=True)
sol = [s for s in sol if sp.simplify(s[b]).is_positive is not False]
s2 = sp.simplify(s2g.subs(sol[0]))
assert sp.simplify(s1*s2*s1 - s2*s1*s2) == sp.zeros(2)
assert sp.simplify((s2 - q*sp.eye(2))*(s2 + sp.eye(2)/q)) == sp.zeros(2)
assert s2 == s2.T

checks = {}
def letter_norm(M):
    ev = [sp.simplify(e) for e in M.eigenvals()]   # symmetric => singular values = |eig|
    return ev
# P1: ||sigma|| = ||sigma^{-1}|| = q (eigenvalues of symmetric matrices)
e1, e1i = s1.eigenvals(), s1.inv().eigenvals()
e2, e2i = s2.eigenvals(), sp.simplify(s2.inv()).eigenvals()
P1 = all(set(sp.simplify(abs(x)) for x in E) == {q, 1/q} for E in (e1, e1i, e2, e2i))
# 1-dim irreps: trivial sigma->q, sign sigma->-1/q ; |.| in {q, 1/q}; max over all irreps = q
checks["P1_letter_norm_eq_q_all_signs"] = bool(P1)

V = sp.simplify(s1*s2.inv())
trV, detV = sp.simplify(V.trace()), sp.simplify(V.det())
checks["trace_V_21"] = str(sp.factor(trV))
checks["det_V_21"] = str(detV)
assert sp.simplify(trV + 1 + h**2) == 0 and sp.simplify(detV - 1) == 0
# singular values of V: s^2 + s^-2 = tr(V^T V)
G = sp.simplify((V.T*V).trace())
checks["tr_VtV"] = str(sp.factor(G))
# P3 exact claim: ||V||^2 < q^4 for q>1  <=>  q^4 + q^-4 > tr(V^T V)
gap = sp.factor(sp.simplify(q**4 + q**-4 - G))
checks["q4_plus_qm4_minus_trVtV"] = str(gap)

from qou_substrate.constants import q_at  # proton pin (default)
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import atomic_write_json

set_compute_dps(max(60, mp.mp.dps))
q0 = mp.mpf(q_at(60))
hv = q0 - 1/q0
Gv = mp.mpf(str(sp.N(G.subs(q, sp.Float(str(q0), 60)), 60)))
s2v = (Gv + mp.sqrt(Gv**2 - 4))/2          # s^2
normV = mp.sqrt(s2v)
spec = 1 + hv**2
checks["q0"] = mp.nstr(q0, 30)
checks["P2_one_plus_h2"] = mp.nstr(spec, 30)
checks["P2_elliptic_at_q0"] = bool(spec < 2)
checks["P2_spectral_radius_V"] = "1 in all irreps (1-dim: V->1; (2,1): det 1, |tr|<2)"
checks["normV"] = mp.nstr(normV, 30)
checks["q0_sq"] = mp.nstr(q0**2, 30)
checks["log_normV_over_log_q0"] = mp.nstr(mp.log(normV)/mp.log(q0), 30)
checks["P3_strictly_between"] = bool(1 < normV < q0**2)
for k, v in checks.items():
    print(f"{k}: {v}")
ok = checks["P1_letter_norm_eq_q_all_signs"] and checks["P2_elliptic_at_q0"] and checks["P3_strictly_between"]
out = pathlib.Path(__file__).with_name("coulomb-cell-cstar-norm.witness.json")
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"description": "C*-norm of one gamma-gamma vertex in H_3(q)",
            "q0Anchor": "proton", "dps": 60, "seminormal_sigma2": str(s2), "checks": checks,
            "all_preregistered_pass": bool(ok)}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="mpmath", q0_anchor="proton")
atomic_write_json(out, _payload)
sys.exit(0 if ok else 1)
