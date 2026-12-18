"""T4 of PREREGISTRATION.md: within-isobar Coulomb vs symmetry attribution on arm_4 residuals.

Input: the per-nuclide dump of arm_4 (binding-mass-residuals.csv from the error map, made by
diag-dump.patch on the production producer at main 8e94c409b). AME2020 is the comparison side only.
"""
import csv, sys, json
import numpy as np
from collections import defaultdict
rows = [r for r in csv.DictReader(open(sys.argv[1])) if r["term_coul"]]
byA = defaultdict(list)
for r in rows:
    byA[int(r["A"])].append(r)
As = sorted(a for a, rs in byA.items() if a >= 100 and len(rs) >= 5)
X, y = [], []
for i, a in enumerate(As):
    for r in byA[a]:
        onehot = [0.0] * len(As); onehot[i] = 1.0
        X.append(onehot + [-float(r["term_coul"]), -float(r["term_sym"])])
        y.append(float(r["dB_MeV"]))
X, y = np.array(X), np.array(y)
coef, res, *_ = np.linalg.lstsq(X, y, rcond=None)
dof = len(y) - X.shape[1]
s2 = ((y - X @ coef) ** 2).sum() / dof
cov = s2 * np.linalg.inv(X.T @ X)
kC, kS = coef[-2], coef[-1]
eC, eS = np.sqrt(cov[-2, -2]), np.sqrt(cov[-1, -1])
heavy = [r for r in rows if int(r["A"]) > 208]
med = lambda v: float(np.median(v))
share_C = med([kC * -float(r["term_coul"]) for r in heavy]) / med([float(r["dB_MeV"]) for r in heavy])
share_S = med([kS * -float(r["term_sym"]) for r in heavy]) / med([float(r["dB_MeV"]) for r in heavy])
out = {"n_nuclides": len(y), "n_isobar_chains": len(As), "kappa_C": kC, "kappa_C_se": eC, "kappa_S": kS, "kappa_S_se": eS,
       "share_of_A_gt_208_median_from_kappa_C": share_C, "share_from_kappa_S": share_S, "rms_resid_MeV": float(np.sqrt(s2))}
print(json.dumps(out, indent=1))
json.dump(out, open(sys.argv[2], "w"), indent=1)
