#!/usr/bin/env python3
"""Pass 10 (preregistered): q^-2 as the antineutrino framing a^{+1}. Exact; F_req comparison only."""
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
a = q**-2
bm, bp = a**1, a**-1                           # beta-minus emits nu-bar (f=+1); beta-plus emits nu (f=-1)
C1 = {"product_is_1": sp.simplify(bm * bp) == 1, "bar_swaps": sp.simplify(bm.subs(q, 1 / q) - bp) == 0}
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at(); t = (q0 + 1 / q0) / 2
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0
res_f = lambda f: 100 * (q0**(-2 * f) * t**3 / Fr - 1)
C2 = {str(f): mp.nstr(res_f(f), 6) for f in range(-3, 4)}
C3 = {name: mp.nstr(res_f(w), 6) for name, w in (("T35_writhe_10", 10), ("electron_writhe_3", 3), ("residue_writhe_7", 7))}
res = {"C1": C1, "C2_residual_pct_by_framing": C2,
       "C2_hits": [f for f, v in C2.items() if abs(mp.mpf(v)) <= mp.mpf("0.01")],
       "C3_alternative_counts_residual_pct": C3,
       "C3_all_miss_gt_1pct": all(abs(mp.mpf(v)) > 1 for v in C3.values())}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
