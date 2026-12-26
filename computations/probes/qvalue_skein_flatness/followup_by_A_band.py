#!/usr/bin/env python3
"""UNREGISTERED follow-up to probe.py (written after its run): the same correlations inside fixed A bands,
to separate the asymmetry and Coulomb shapes from overall size. Run from the repo root with
PYTHONPATH=computations:tools/qou-substrate/python."""
import sys, json
sys.path.insert(0, "computations/probes/qvalue_skein_flatness")
import probe as P, mpmath as mp
vals = json.load(open("library/ame-2020/values.json"))
rows = []
for k, v in vals.items():
    if v.get("estimated"): continue
    try: qk = mp.mpf(v["beta_decay_energy_keV"])
    except Exception: continue
    Z, N = int(v["Z"]), int(v["N"])
    if qk > 0 and Z >= 1 and N >= 2:
        d = P.delta(Z, N); A = Z + N
        rows.append((A, Z, N, qk/1000, d, mp.mpf(N-Z-1)/A, mp.mpf(Z)/mp.cbrt(A)))
print("n", len(rows), "delta<0:", sum(1 for r in rows if r[4] < 0))
for lo, hi in [(0,40),(40,80),(80,120),(120,160),(160,300)]:
    s = [r for r in rows if lo <= r[0] < hi]
    print(lo, hi, len(s), "rho(Qbare,Qexp)", mp.nstr(P.spearman([abs(r[4]) for r in s],[r[3] for r in s]),3),
          "rho(delta,xa)", mp.nstr(P.spearman([r[4] for r in s],[r[5] for r in s]),3),
          "rho(delta,xc)", mp.nstr(P.spearman([r[4] for r in s],[r[6] for r in s]),3),
          "rho(Qexp,xa)", mp.nstr(P.spearman([r[3] for r in s],[r[5] for r in s]),3))
