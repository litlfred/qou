"""T9 of PREREGISTRATION.md (Addendum 6): Coulomb slope vs a missing term linear in D = |N - Z|.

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
EC = lambda r: -float(r["term_coul"])
ES = lambda r: -float(r["term_sym"])
L = lambda r: abs(int(r["N"]) - int(r["Z"])) / int(r["A"])

def fit(cols, names):
    X, y = [], []
    for i, a in enumerate(As):
        for r in byA[a]:
            oh = [0.0] * len(As); oh[i] = 1.0
            X.append(oh + [f(r) for f in cols]); y.append(float(r["dB_MeV"]))
    X, y = np.array(X), np.array(y)
    c, *_ = np.linalg.lstsq(X, y, rcond=None)
    s2 = ((y - X @ c) ** 2).sum() / (len(y) - X.shape[1])
    cov = s2 * np.linalg.inv(X.T @ X)
    k = len(cols)
    sub = cov[-k:, -k:]
    se = np.sqrt(np.diag(sub))
    corr = sub / np.outer(se, se)
    return {"rms_MeV": float(np.sqrt(s2)), "n": len(y),
            "kappa": {n: float(v) for n, v in zip(names, c[-k:])}, "se": {n: float(v) for n, v in zip(names, se)},
            "corr": {f"{names[i]}~{names[j]}": float(corr[i, j]) for i in range(k) for j in range(i + 1, k)}}

out = {"M1": fit([EC, ES], ["C", "S"]), "M2": fit([EC, ES, L], ["C", "S", "L"]), "M3": fit([ES, L], ["S", "L"]),
       "literature_comparison_only": "a_W ~ tens of MeV (Myers-Swiatecki / FRDM Wigner term a_W |N-Z|/A)"}
out["M3_rms_over_M1"] = out["M3"]["rms_MeV"] / out["M1"]["rms_MeV"]
(H / "t9-linear-d.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
