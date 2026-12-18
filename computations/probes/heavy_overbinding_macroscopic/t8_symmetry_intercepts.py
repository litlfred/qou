"""T8 of PREREGISTRATION.md (Addendum 5): symmetry halves and isobar intercepts on arm_4 residuals.

Same input and A-selection as T4 (binding-mass-residuals.csv, production arm_4 at main 8e94c409b).
Diagnostic only; AME2020 is the comparison side.
"""
import csv, json
from pathlib import Path
from collections import defaultdict
import numpy as np
H = Path(__file__).resolve().parent
rows = [r for r in csv.DictReader(open(H / "binding-mass-residuals.csv")) if r["term_coul"]]
byA = defaultdict(list)
for r in rows:
    byA[int(r["A"])].append(r)
As = sorted(a for a, rs in byA.items() if a >= 100 and len(rs) >= 5)

def fit(cols):
    X, y = [], []
    for i, a in enumerate(As):
        for r in byA[a]:
            oh = [0.0] * len(As); oh[i] = 1.0
            X.append(oh + cols(r)); y.append(float(r["dB_MeV"]))
    X, y = np.array(X), np.array(y)
    c, *_ = np.linalg.lstsq(X, y, rcond=None)
    s2 = ((y - X @ c) ** 2).sum() / (len(y) - X.shape[1])
    se = np.sqrt(np.diag(s2 * np.linalg.inv(X.T @ X)))
    return c, se, float(np.sqrt(s2))

def split(r):
    ec, es = -float(r["term_coul"]), -float(r["term_sym"])
    d = abs(int(r["N"]) - int(r["Z"]))
    if d == 0:
        return [ec, 0.0, 0.0]
    return [ec, es * d / (2 * (d + 2)), es * (d + 4) / (2 * (d + 2))]

c3, se3, rms3 = fit(split)
c2, se2, rms2 = fit(lambda r: [-float(r["term_coul"]), -float(r["term_sym"])])
alpha = dict(zip(As, c2[:len(As)]))
band = lambda lo, hi: float(np.median([v for a, v in alpha.items() if lo <= a <= hi]))
out = {
    "T8a": {"kappa_C": c3[-3], "kappa_C_se": se3[-3], "kappa_2_D2_derived": c3[-2], "kappa_2_se": se3[-2],
            "kappa_4_DD4_reading": c3[-1], "kappa_4_se": se3[-1], "rms_MeV": rms3, "rms_two_regressor_MeV": rms2},
    "T8b": {"median_alpha_A100_150": band(100, 150), "median_alpha_A151_208": band(151, 208),
            "median_alpha_A_gt_208": band(209, 999),
            "alpha_by_A": {str(a): round(float(v), 2) for a, v in alpha.items()}},
}
(H / "t8-symmetry-intercepts.json").write_text(json.dumps(out, indent=1, default=float))
print(json.dumps({k: (v if k == "T8a" else {kk: vv for kk, vv in v.items() if kk != "alpha_by_A"}) for k, v in out.items()}, indent=1, default=float))
a = sorted(alpha); print([(x, round(float(alpha[x]), 1)) for x in a[::10]])
