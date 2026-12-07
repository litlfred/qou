#!/usr/bin/env python3
"""Addendum 1 of PREREGISTRATION.md: the β⁻ binding step δ = B(Z+1, N−1) − B(Z, N) per arm. Diagnostic; nothing wired."""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "one_density_three_radii"))
import one_density_probe as OD  # noqa: E402
from one_density_probe import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(OD.WORK_DPS)
T = json.loads((HERE / "binding-by-arm.json").read_text())
RAW = json.loads((HERE / "raw-counts.json").read_text()); RAW.pop("_meta")
keys = sorted(tuple(map(int, k.split(","))) for k in T)
ame = {k: mp.mpf(RAW[f"{k[0]},{k[1]}"]["AME"]) for k in keys}
pairs = [(k, (k[0], k[1] + 1)) for k in keys if f"{k[0]},{k[1] + 1}" in T]
def med(v):
    v = sorted(v); n = len(v); return (v[(n - 1) // 2] + v[n // 2]) / 2
arms = [a for a in T[f"{keys[0][0]},{keys[0][1]}"]]
out = {"n_pairs": len(pairs), "median_abs_step_error_MeV": {}}
for a in arms:
    err = {p: abs((mp.mpf(T[f"{p[1][0]},{p[1][1]}"][a]) - mp.mpf(T[f"{p[0][0]},{p[0][1]}"][a])) - (ame[p[1]] - ame[p[0]])) for p in pairs}
    row = {"all": mp.nstr(med(err.values()), 5)}
    for nm, lo, hi in OD.BANDS:
        row[nm] = mp.nstr(med([e for p, e in err.items() if lo <= p[0][0] <= hi]), 5)
    out["median_abs_step_error_MeV"][a] = row; print(a, row, flush=True)
(HERE / "beta-step.json").write_text(json.dumps(out, indent=1))
