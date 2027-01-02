#!/usr/bin/env python3
"""Score the canonical-lift run against PREREGISTRATION_canonical_lift.md (Q1-Q6)."""
import json
from pathlib import Path

import sys
import mpmath as mp

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parents[2] / 'tools/qou-substrate/python'))
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps(30)
V_TET = mp.mpf("1.01494160640965362502120255427")
V_OCT = mp.mpf("3.66386237670887606021841405679")
CORPUS = {"4_1": mp.mpf("2.02988321281930725004240510855"),
          "Borromean": mp.mpf("7.32772475341775212043682811358"),
          "8_18": mp.mpf("12.0460920306499")}

d = json.loads((HERE / "canonical-lift.result.json").read_text())
rows = d["rows"]
lor = {}
for f in ("lorenz-modular-knots.result.json", "lorenz-modular-knots-n10-11.result.json"):
    for r in json.loads((HERE / f).read_text())["rows"]:
        lor[r["word"]] = r
print(f"chi={d['chi']}  V0_choice={d['V0_choice']}  V1_choice={d['V1_choice']}  agree={d['V0_V1_agree']}")
print("rows", len(rows))

# V2: linking = -(nL - nR) with one global sign
signs = {(r["linking"] == r["nR"] - r["nL"], r["linking"] == r["nL"] - r["nR"]) for r in rows}
print("V2 sign classes", signs)

# Q1
nonhyp = [r["word"] for r in rows if r["solution_type"] != "all tetrahedra positively oriented"]
print("Q1 non-positive solutions:", nonhyp)

# Q2 Dehn filling
q2 = []
for r in rows:
    L = lor.get(r["word"])
    if L and L.get("hyperbolic"):
        q2.append((r["word"], L["snappy_identify"][:1], float(L["volume_snappy"]), float(r["volume"])))
print("Q2 (word, knot, Vol(S3-K), Vol(S3-(KuT))):")
for t in q2:
    print("   ", t, "strict" if t[2] < t[3] else "VIOLATION")

# Q3 Hui-Rodriguez-Migueles bound
viol = [r["word"] for r in rows
        if mp.mpf(r["volume"]) > 12 * V_TET * (r["period"] ** 2 + 3 * r["period"] + 2)]
print("Q3 bound violations:", viol)
print("   max Vol/bound:", max(float(mp.mpf(r["volume"]) / (12 * V_TET * (r["period"] ** 2 + 3 * r["period"] + 2))) for r in rows))

# Q4 x^a y^b
xy = [r for r in rows if r["period"] == 1]
print("Q4 x^a y^b: n =", len(xy), " max Vol =", max(float(r["volume"]) for r in xy), " (< 7.33 predicted)")
print("   ", sorted((r["word"].count("L"), r["word"].count("R"), round(float(r["volume"]), 6)) for r in xy if r["n"] <= 6))

# Q5 Spearman(length, Vol)
def ranks(v):
    o = sorted(range(len(v)), key=lambda i: v[i]); rk = [0.0] * len(v); i = 0
    while i < len(o):
        j = i
        while j + 1 < len(o) and v[o[j + 1]] == v[o[i]]:
            j += 1
        for k in range(i, j + 1):
            rk[o[k]] = (i + j) / 2
        i = j + 1
    return rk
def spearman(a, b):
    ra, rb = ranks(a), ranks(b); n = len(a)
    ma, mb = sum(ra) / n, sum(rb) / n
    cov = sum((x - ma) * (y - mb) for x, y in zip(ra, rb))
    return cov / (sum((x - ma) ** 2 for x in ra) * sum((y - mb) ** 2 for y in rb)) ** 0.5
ell = [float(mp.mpf(r["geodesic_length"])) for r in rows]
vol = [float(mp.mpf(r["volume"])) for r in rows]
print("Q5 Spearman(length, Vol) =", round(spearman(ell, vol), 4), " n =", len(rows))
per = [r["period"] for r in rows]
print("   Spearman(period, Vol) =", round(spearman(per, vol), 4))

# Q6 exploratory corpus matches (8 digits) and octahedral multiples
print("Q6 matches to corpus volumes (8 digits) and to k*v_oct:")
for r in rows:
    v = mp.mpf(r["volume"])
    for name, c in CORPUS.items():
        if abs(v - c) < mp.mpf("1e-8"):
            print("   ", r["word"], name, r["identify"][:2])
    k = v / V_OCT
    if abs(k - mp.nint(k)) < mp.mpf("1e-9"):
        print("   ", r["word"], f"{int(mp.nint(k))} v_oct", r["identify"][:2])
    k = v / V_TET
    if abs(k - mp.nint(k)) < mp.mpf("1e-9"):
        print("   ", r["word"], f"{int(mp.nint(k))} v_tet", r["identify"][:2])

# distinct volumes and smallest
vs = sorted({mp.nstr(mp.mpf(r["volume"]), 10) for r in rows}, key=float)
print("distinct volumes:", len(vs), " smallest:", vs[:6], " largest:", vs[-3:])
by_n = {}
for r in rows:
    by_n.setdefault(r["n"], []).append(float(mp.mpf(r["volume"])))
for n in sorted(by_n):
    print(f"   n={n:2d}  count={len(by_n[n]):3d}  min={min(by_n[n]):.4f}  max={max(by_n[n]):.4f}")
