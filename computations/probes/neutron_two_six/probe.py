#!/usr/bin/env python3
"""Pass 7 (preregistered): is the [2]^6 a natural weight or a double count? Exact sympy + comparison."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent; ROOT = HERE.parents[2]
for p in ("computations", "computations/substrate", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import sympy as sp
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
q = sp.symbols("q", positive=True); two = q + 1 / q
release = (two / 2) ** 3
per_state = two ** 3 / 3
D1 = {"release_at_q1": str(sp.limit(release, q, 1)),
      "per_state_at_q1": str(sp.limit(per_state, q, 1)),
      "corrected_classical_value": str(sp.limit(per_state * release, q, 1) * sp.Rational(3, 4)),
      "ruled_classical_value": str(sp.limit(per_state, q, 1) * sp.Rational(3, 4))}
D2 = {"per_state_eq_8over3_times_release": sp.simplify(per_state - sp.Rational(8, 3) * release) == 0,
      "corrected_over_share": str(sp.factor(per_state * release / 1))}
from qou_substrate.constants import q_at
from codata_constants import M_P_MEV_VALIDATION as MP, M_N_MEV_VALIDATION as MN
q0 = q_at(); t = (q0 + 1 / q0) / 2
W = json.load(open(ROOT / "computations/m-p-substrate-identity-50dps.witness.json"))["data"]["predictions"]
from codata_constants import M_E_MEV as _CODATA_M_E  # noqa: E402  (registry, bean qou-q5pf)
Q0 = mp.mpf(W["Q_beta_MeV"]); me = +_CODATA_M_E
Fr = (mp.mpf(str(MN)) - mp.mpf(str(MP)) - me) / Q0      # relative to the per-state cell
Fr_share83 = Fr * t**3                                     # same target relative to share x 8/3
D3 = {str(k): mp.nstr(100 * (q0**-2 * t**k / Fr_share83 - 1), 6) for k in range(10)}
hits = [k for k, v in D3.items() if abs(mp.mpf(v)) <= mp.mpf("0.01")]
res = {"D1": D1, "D2": D2, "D3_residual_pct_by_k": D3, "D3_hits": hits,
       "D1_no_normalisation_double_count": D1["corrected_classical_value"] == D1["ruled_classical_value"]}
json.dump(res, open(HERE / "result.json", "w"), indent=2, default=str)
print(json.dumps(res, indent=2, default=str))
