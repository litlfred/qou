"""Surface-shared pair term, shape test (bean qou-8d6i). Preregistered in PREREGISTRATION.md.

S(A): sites of production's cluster(A) with fewer than 12 contacts. Omega(A): open layer of the
layered folding (closes at 4, 16, 40, 80). AME double differences are read from the
np_pair_double_difference probe output, for comparison only. Exact rationals throughout.
"""
from __future__ import annotations

import json
import sys
from fractions import Fraction
from pathlib import Path

HERE = Path(__file__).resolve()
sys.path.insert(0, str(HERE.parents[1] / "face_port_sharing"))
from probe import cluster  # noqa: E402

SRC = HERE.parents[1] / "np_pair_double_difference" / "probe.out.json"


def omega(A):
    for close, size in ((16, 12), (40, 24), (80, 40)):
        if A <= close:
            return size
    raise ValueError(A)


def cv(xs):
    m = sum(xs, Fraction(0)) / len(xs)
    var = sum(((x - m) ** 2 for x in xs), Fraction(0)) / len(xs)
    return m, var, var / (m * m)  # squared coefficient of variation, exact


def main():
    prev = json.loads(SRC.read_text())
    rows = []
    for r in prev["table"]:
        A = r["A"]
        _pts, nb = cluster(A)
        S = sum(1 for n in nb if len(n) < 12)
        d = Fraction(r["D_AME"])
        rows.append({"Z": r["Z"], "A": A, "S": S, "Omega": omega(A), "D_AME": r["D_AME"],
                     "D_S": d * S, "D_Om": d * omega(A), "D_A": d * A})
    out = {"rows": []}
    for key in ("D_S", "D_Om", "D_A"):
        m, var, cv2 = cv([r[key] for r in rows])
        out[key] = {"mean": float(m), "cv": float(cv2) ** 0.5, "cv_le_0.15": cv2 <= Fraction(9, 400),
                    "end_ratio": float(rows[0][key] / rows[-1][key])}
    for r in rows:
        out["rows"].append({k: (float(v) if isinstance(v, Fraction) else v) for k, v in r.items()})
    s, a, o = out["D_S"], out["D_A"], out["D_Om"]
    out["S1"] = bool(s["cv_le_0.15"] and s["cv"] < a["cv"])
    out["S2"] = 0.8 <= s["end_ratio"] <= 1.25
    out["S3"] = not o["cv_le_0.15"]
    HERE.with_name("results.json").write_text(json.dumps(out, indent=1) + "\n")
    print(json.dumps({k: out[k] for k in ("D_S", "D_Om", "D_A", "S1", "S2", "S3")}, indent=1))
    for r in out["rows"]:
        print(r["A"], r["S"], r["Omega"], round(r["D_S"], 2), round(r["D_Om"], 2), round(r["D_A"], 2))


if __name__ == "__main__":
    main()
