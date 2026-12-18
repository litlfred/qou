"""Post-hoc (not preregistered): least-squares standard error of κ from the residual scatter of each curve.

Reads stiffness.witness.json; prints κ ± σ per axis and for the Lebedev-26 average (axes treated as independent).
"""
import json
import math
from pathlib import Path

import numpy as np

HERE = Path(__file__).resolve().parent
import sys

W = json.loads((HERE / (sys.argv[1] if len(sys.argv) > 1 else "stiffness.witness.json")).read_text())
B = np.array(W["betas"], dtype=float)
M = np.stack([0.5 * B * B, B ** 3 / 6], 1)
COV = np.linalg.inv(M.T @ M)
LEB26 = {"100": 6 / 21, "110": 12 * 4 / 105, "111": 8 * 9 / 280}
K = 4 * math.pi / 5
for A, r in W["results"].items():
    print(f"A = {A}")
    for k in ("M_raw", "M_tet", "B_arm4", "S_coul"):
        parts, var = [], 0.0
        for ax in LEB26:
            row = r["per_axis"][ax][k]
            c = np.array(row["curve"], dtype=float)
            y = c - c[list(B).index(0.0)]
            res = y - M @ np.array([row["K2"], row["K3"]], dtype=float)
            s2 = (res @ res) / (len(B) - 2)
            sK2 = math.sqrt(s2 * COV[0, 0])
            norm = float(r["E_s_prod"]) if k == "B_arm4" else float(row["F0"])
            sk = K * sK2 / abs(norm)
            parts.append(f"<{ax}> {float(row['kappa']):+.2f}±{sk:.2f}")
            var += (LEB26[ax] * sk) ** 2
        print(f"  {k:7s} " + "  ".join(parts) + f"   avg {float(r['avg'][k]['kappa_leb26']):+.2f}±{math.sqrt(var):.2f}")
