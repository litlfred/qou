#!/usr/bin/env python3
"""Weak-vertex and G2-twist multiplicative Q corrections (preregistered). Scope (a). mpmath only."""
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
h = q - 1 / q; o = h / (q + 1 / q)
# rho from the 2026-12-05 probe, exact rational function values quoted there (5 digits); recompute is not available
rho0, rho1 = mpf("0.49059"), mpf("0.50141")
W = {"rho0": rho0, "rho1": rho1, "2rho0": 2 * rho0, "2rho1": 2 * rho1, "rho1/rho0": rho1 / rho0, "rho0/rho1": rho0 / rho1,
     "1-o": 1 - o, "1-2o": 1 - 2 * o, "1/(1+o)": 1 / (1 + o), "1/(1+2o)": 1 / (1 + 2 * o), "1-o^2": 1 - o ** 2, "1/(1+o^2)": 1 / (1 + o ** 2)}
c = mpf(3) / 4
G = {}
for k in (1, -1, 2, -2, 4, -4):
    G[f"q^({k}c), c=3/4"] = q ** (k * c)
for name, cc in (("T=1/2", mpf(1) / 2), ("T(T+1)/2=3/8", mpf(3) / 8)):
    G[f"q^(c), c={name}"] = q ** cc; G[f"q^(-c), c={name}"] = q ** -cc
def arm(D):
    vals = list(D.values()); span = mp.log(max(vals)) - mp.log(min(vals))
    null = len(D) * 2 * mpf("0.01") / span
    rows = sorted(((abs(v / Fr - 1), k, v) for k, v in D.items()))
    return {"n": len(D), "null_hits_expected": mp.nstr(null, 4), "hits_within_1pct": sum(1 for r in rows if r[0] < mpf("0.01")),
            "best": [{"cand": k, "mult": mp.nstr(v, 6), "dev_pct": mp.nstr(d * 100, 4)} for d, k, v in rows[:4]]}
out = {"F_req": mp.nstr(Fr, 9), "weak_vertex": arm(W), "g2_twist": arm(G)}
_awj(HERE / "result.json", out, indent=1); print(json.dumps(out, indent=1, default=_mpfj))
