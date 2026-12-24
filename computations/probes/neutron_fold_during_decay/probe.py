#!/usr/bin/env python3
"""Fold-during-decay multipliers on Q (preregistered). Scope (a). mpmath only."""
import json, sys, warnings
from pathlib import Path
warnings.filterwarnings("ignore")
HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
for p in ("computations", "computations/qbeta", "tools/qou-substrate/python"):
    sys.path.insert(0, str(ROOT / p))
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
set_compute_dps()
import derived_masses as dm
import qou_substrate.constants as C
mpf = mp.mpf
q = dm._q_0(); me = mpf(C.M_E_MEV_STR); mn = mpf(C.M_N_MEV_STR); mpr = mpf(C.M_P_MEV_STR)
Qt = mn - mpr - me; Qs = dm.q_beta_scored_mev(q, me); Fr = Qt / Qs
hb = 1 - 1 / q
D = {}
for n in (1, 2, 3):
    D[f"q^-{n}"] = q ** -n; D[f"q^-{n}/2"] = q ** (-mpf(n) / 2)
    D[f"1-{n}hbar"] = 1 - n * hb; D[f"1/(1+{n}hbar)"] = 1 / (1 + n * hb)
D["3/4 (one of 4 sites)"] = mpf(3) / 4; D["11/12"] = mpf(11) / 12
vals = list(D.values()); span = mp.log(max(vals)) - mp.log(min(vals))
null = len(D) * 2 * mpf("0.01") / span
rows = sorted(((abs(v / Fr - 1), k, v) for k, v in D.items()))
out = {"F_req": mp.nstr(Fr, 9), "n": len(D), "null_hits_expected": mp.nstr(null, 4),
       "hits_within_1pct": sum(1 for r in rows if r[0] < mpf("0.01")),
       "best": [{"cand": k, "mult": mp.nstr(v, 6), "dev_pct": mp.nstr(d * 100, 4)} for d, k, v in rows[:5]]}
_awj(HERE / "result.json", out, indent=1); print(json.dumps(out, indent=1, default=_mpfj))
