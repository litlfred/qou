"""U-1 covariance tests. Preregistration: PREREGISTRATION.md (commit ad62a77d5).
Exact in sympy; numbers at the proton pin with set_compute_dps(). CODATA: comparison only."""
import json
import pathlib
import sys

import mpmath as mp
import sympy as sp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

set_compute_dps()
q, lam = sp.symbols("q lambda", positive=True)
P = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
t = -P / q**6
two = q + 1 / q
eps = (q - 1 / q) * t / 3
me_cl = (q**8 - 1) / (q**3 * (q**2 - 1)) / q**3
m_rw = two * q**-2 * (q - 1 / q)
m_free = two**2 / q**4
assert sp.simplify(m_rw + m_free - me_cl) == 0
tower = q**2 / (2 * q - 1)
out = {}

u1 = lambda e, me, rw: e * me / rw  # noqa: E731
out["V1_U1_scaled_over_unscaled"] = str(sp.simplify(u1(lam * eps, lam * me_cl, lam * m_rw) / u1(eps, me_cl, m_rw)))
out["V1_ratio_scaled_over_unscaled"] = str(sp.simplify((lam * eps / (lam * m_rw)) / (eps / m_rw)))


def handed(e):
    for k in range(-8, 9):
        g = sp.simplify(e * q**-k)
        gb = g.subs(q, 1 / q)
        if sp.simplify(g - gb) == 0 or sp.simplify(g + gb) == 0:
            return k
    return None


V2 = {}
for name, X in (("m_e_cl", me_cl), ("m_rw", m_rw), ("m_free", m_free)):
    c = sp.simplify(eps / X)
    V2[name] = {"cell": str(sp.factor(c)), "at_q1": str(sp.limit(c, q, 1)), "k": handed(c)}
out["V2_V3"] = V2

q0 = dm._q_0()
me = dm.M_E_MEV
TARGET = mp.mpf("1.29333205")
cov = sp.lambdify(q, eps / m_rw * tower, "mpmath")(q0) * me
F = TARGET / cov
out["V4"] = {"cov_cell_MeV": mp.nstr(cov, 10), "F": mp.nstr(F, 8),
             "ln(F/4)/(q0-1)": mp.nstr(mp.log(F / 4) / (q0 - 1), 6)}
for k, v in out.items():
    print(k, v)
(HERE / "result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
