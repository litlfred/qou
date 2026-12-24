#!/usr/bin/env python3
"""One-sided weak-vertex factors on Q (preregistered). Scope (a). mpmath only."""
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
Qt = mn - mpr - me; Qs = dm.q_beta_scored_mev(q, me); Qm = dm.q_beta_scored_mev(q, me, normalisation="markov")
Fr = Qt / Qs
o = (q - 1 / q) / (q + 1 / q)
assert abs((1 + o) / (1 - o) - q ** 2) < mpf("1e-30")          # exact identity used in the framework
D = {}
for k in (1, 2):
    D[f"(1-o)^{k}"] = (1 - o) ** k; D[f"(1+o)^-{k}"] = (1 + o) ** -k
    D[f"(1+o)^{k}"] = (1 + o) ** k; D[f"(1-o)^-{k}"] = (1 - o) ** -k
D["lead 1/(1+2o)"] = 1 / (1 + 2 * o)
vals = list(D.values()); span = mp.log(max(vals)) - mp.log(min(vals))
null = len(D) * 2 * mpf("0.01") / span
rows = sorted(((abs(v / Fr - 1), k, v) for k, v in D.items()))
def cell(Q):
    m = mpr + me + Q
    return {"Q": mp.nstr(Q, 8), "Q_vs_target_pct": mp.nstr((Q / Qt - 1) * 100, 4), "m_n": mp.nstr(m, 10),
            "m_n_ppm": mp.nstr((m / mn - 1) * 1e6, 6)}
best = {k: cell(v * Qs) for d, k, v in rows[:3]}
out = {"F_req": mp.nstr(Fr, 9), "o": mp.nstr(o, 8), "n": len(D), "null_hits_expected": mp.nstr(null, 4),
       "hits_within_1pct": sum(1 for r in rows if r[0] < mpf("0.01")),
       "ranked": [{"cand": k, "mult": mp.nstr(v, 6), "dev_pct": mp.nstr(d * 100, 4)} for d, k, v in rows],
       "best_cells": best, "current_scored_per_state": cell(Qs), "current_markov": cell(Qm)}
_awj(HERE / "result.json", out, indent=1); print(json.dumps(out, indent=1, default=_mpfj))
