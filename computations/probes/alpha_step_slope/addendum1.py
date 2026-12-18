#!/usr/bin/env python3
"""Addendum 1 of PREREGISTRATION.md: binding-residual slope and per-term scale diagnostics, from
stage-d-t2.json plus the producer's B (re-run through stage_d_t2's hook). Diagnostic only."""
import json
import runpy
import statistics as st
from pathlib import Path

HERE = Path(__file__).resolve().parent
ns = runpy.run_path(str(HERE / "stage_d_t2.py"))  # re-runs D/T2 (17 s) to get rows and bmap in memory
rows, bmap, ame = ns["rows"], ns["bmap"], ns["ame"]
bands = ns["bands"]


def b_ame(z, n):
    e = ame[(z, n)]
    return float(e["binding_energy_per_A_keV"]) * (z + n) / 1000


def spearman(x, y):
    def rk(v):
        o = sorted(range(len(v)), key=lambda i: v[i])
        r = [0.0] * len(v)
        for k, i in enumerate(o):
            r[i] = float(k)
        return r
    rx, ry = rk(x), rk(y)
    mx, my = st.mean(rx), st.mean(ry)
    num = sum((a - mx) * (b - my) for a, b in zip(rx, ry))
    den = (sum((a - mx) ** 2 for a in rx) * sum((b - my) ** 2 for b in ry)) ** 0.5
    return num / den if den else 0.0


out = {}
for name, f in bands.items():
    rs = [r for r in rows if f(r["a"])]
    dbp = [float(bmap[(r["z"], r["n"])]) - b_ame(r["z"], r["n"]) for r in rs]
    dbd = [float(bmap[(r["z"] - 2, r["n"] - 2)]) - b_ame(r["z"] - 2, r["n"] - 2) for r in rs]
    res = {"A1a": {"dB_parent": st.median(dbp), "dB_daughter": st.median(dbd),
                   "dB_p_minus_d": st.median([p - d for p, d in zip(dbp, dbd)])}, "A1b": {}}
    resid = [r["qp"] - r["qe"] for r in rs]
    for t in ["surf", "sym", "coul", "shell", "defo"]:
        ct = [r["c"][t] for r in rs]
        best = min((sum(abs(-(q - r["qe"]) - (s / 100 - 1) * c) for q, r, c in
                        zip([r["qp"] for r in rs], rs, ct)), s / 100) for s in range(0, 201))
        res["A1b"][t] = {"spearman_r_vs_c": spearman(resid, ct), "s_best": best[1],
                         "l1_at_s1": sum(abs(x) for x in resid), "l1_at_best": best[0]}
    out[name] = res
(HERE / "addendum1.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
