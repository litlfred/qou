"""T6 (prereg addendum): per-band regression of dB on asymmetry difference x=4(N-Z-1)/A, model (B_3d_cas_MeV) vs AME.

Exact: every input is a Fraction of its recorded decimal string; least squares is solved in Q. No working precision.
"""
import sys, json, os
from fractions import Fraction
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
from _exact_data import load_rows, measured_set, F, show
from qou_substrate.witness import atomic_write_json


def fit(x, y):
    n = len(x); mx = sum(x) / n; my = sum(y) / n
    sxx = sum((a - mx) ** 2 for a in x); sxy = sum((a - mx) * (b - my) for a, b in zip(x, y)); syy = sum((b - my) ** 2 for b in y)
    c = sxy / sxx
    return c, my - c * mx, sxy ** 2 / (sxx * syy)


rows = load_rows(); meas, bame = measured_set()
D = []
for (A, Z), r in rows.items():
    s = rows.get((A, Z + 1))
    if s is None or (A, Z) not in meas or (A, Z + 1) not in bame or (A, Z) not in bame:
        continue
    D.append((A, Z, F(s["B_3d_cas_MeV"]) - F(r["B_3d_cas_MeV"]), bame[(A, Z + 1)] - bame[(A, Z)]))
out = {}
for lo, hi in [(1, 20), (20, 60), (60, 150), (150, 400)]:
    S = [d for d in D if lo <= d[0] < hi]
    x = [Fraction(4 * (d[0] - 2 * d[1] - 1), d[0]) for d in S]
    cm, km, rm = fit(x, [d[2] for d in S]); ce, ke, re = fit(x, [d[3] for d in S])
    out[f"{lo}-{hi-1}"] = dict(n=len(S), slope_model=show(cm), slope_ame=show(ce), ratio_ame_over_model=show(ce / cm),
                               const_model=show(km), const_ame=show(ke), r2_model=show(rm, 4), r2_ame=show(re, 4))
print(json.dumps(out, indent=1))
atomic_write_json(os.path.join(HERE, "beta-difference-slope-cas.witness.json"),
    dict(description="T6 asymmetry-slope regression of dB, model (B_3d_cas_MeV) vs AME (diagnostic, scope a); exact rational arithmetic",
         q0Anchor="proton", checks={"four_bands": len(out) == 4}, allPassed=len(out) == 4, data=out), indent=1, ensure_ascii=True)
