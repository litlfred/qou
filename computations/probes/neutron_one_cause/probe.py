#!/usr/bin/env python3
"""Pass 8 (preregistered): one cause for ([2]/2)^6. Exact sympy; F_req comparison only."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = sp.symbols("q", positive=True)
def br(n): return sp.simplify((q**n - q**-n) / (q - 1 / q))
d2, d4 = br(2), br(4)
target_over_share = d2**6 / 24
S2 = d2**3 * d2**3 / (3 * 2**3)                       # qtr(x(x)1) = Tr*[2]^3, /dim_cl 24, relative to Tr/[2]^3
S1_ratio = (d4**2 + 2 * d2**2) / (4**2 + 2 * 2**2)    # Plancherel weight / classical
S1 = d2**3 / 3 * S1_ratio                              # per-state x Plancherel ratio, relative to share
T1 = sp.simplify(S2 - target_over_share) == 0
T2_equal = sp.simplify(S1 - target_over_share) == 0
T3 = str(sp.limit(S2, q, 1))
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at()
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0     # relative to the per-state cell
per_state = lambda x: x                                 # convert "relative to share" -> relative to per-state
ev = lambda e: mp.mpf(str(sp.N(e.subs(q, sp.Float(str(q0), 60)), 50)))
ps0 = ev(d2**3 / 3)
res = {
    "T1_S2_equals_target_form": T1,
    "T2_S1_equals_target_form": T2_equal,
    "S1_residual_pct": mp.nstr(100 * (q0**-2 * ev(S1) / ps0 / Fr - 1), 6),
    "S2_residual_pct": mp.nstr(100 * (q0**-2 * ev(S2) / ps0 / Fr - 1), 6),
    "T3_S2_at_q1": T3,
    "S1_minus_S2_factored": str(sp.factor(sp.simplify(S1 - S2))),
}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
