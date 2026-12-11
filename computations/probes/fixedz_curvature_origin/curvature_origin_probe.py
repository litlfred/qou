#!/usr/bin/env python3
"""Fixed-Z second difference in N of production binding, split strong / Coulomb, vs AME (qou-o16c)."""
from qou_substrate.witness import _mpf_strict_json_default
from qou_substrate.precision import set_compute_dps  # noqa: E402
import json, sys
from pathlib import Path
from mpmath import mp, mpf
set_compute_dps(50)
ROOT = Path(__file__).resolve().parents[3]
W = json.loads((ROOT/"computations"/"mass-table-comprehensive.witness.json").read_text(), parse_float=str)
AME = json.loads((ROOT/"computations"/"data"/"ame2020.json").read_text(), parse_float=str)["entries"]
ame = {(int(e["Z"]), int(e["A"])-int(e["Z"])): mpf(str(e["binding_energy_total_keV"]))/1000
       for e in AME if not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_total_keV") is not None}
S, C = {}, {}
for r in W["data"]["rows"]:
    if not r.get("B_pred_MeV") or r.get("E_C_corpus_MeV") is None: continue
    c = mpf(str(r["E_C_corpus_MeV"])); S[(r["Z"], r["N"])] = mpf(str(r["B_pred_MeV"]))+c; C[(r["Z"], r["N"])] = -c
def d2(f, Z, N):
    k = [(Z, N-1), (Z, N), (Z, N+1)]
    if all(x in f for x in k): return f[k[0]]-2*f[k[1]]+f[k[2]]
def mean(v): return sum(v)/len(v) if v else None
def sel(lo, hi, gap):
    out = {"S": [], "C": [], "T": [], "AME": []}
    for (Z, N) in S:
        A = Z+N
        if not (lo <= A <= hi) or abs(N-Z) < gap: continue
        a = d2(S, Z, N); b = d2(C, Z, N); m = d2(ame, Z, N)
        if a is None or b is None or m is None: continue
        out["S"].append(a); out["C"].append(b); out["T"].append(a+b); out["AME"].append(m)
    return out
res = {}
for lo, hi in ((17, 56), (57, 150), (151, 300)):
    o = sel(lo, hi, 4)
    res[f"A{lo}-{hi}"] = {k: (str(mp.nstr(mean(v), 6)) if v else None) for k, v in o.items()} | {"n": len(o["S"])}
# P3: raw fixed-Z second differences of the strong part S (exact). The cubic-removal variant was dropped
# (owner 2026-12-05): a degree-3 least-squares smooth is a fit-driven choice, not an exact quantity.
import numpy as np
chains = {}
for (Z, N), v in S.items(): chains.setdefault(Z, {})[N] = float(v)
tot = 0.0; n = 0
for Z, d in chains.items():
    Ns = sorted(d)
    if len(Ns) < 8: continue
    x = np.array(Ns, float); y = np.array([d[k] for k in Ns])
    for lo, hi in ((17, 56),):
        m = np.array([(lo <= Z+k <= hi and abs(k-Z) >= 4) for k in Ns])
        if m.sum() < 3: continue
        for i in range(1, len(Ns)-1):
            if m[i] and Ns[i-1] == Ns[i]-1 and Ns[i+1] == Ns[i]+1:
                raw = y[i-1]-2*y[i]+y[i+1]
                tot += raw; n += 1
res["P3_strong_A17-56_raw_mean"] = [tot/n if n else None, n]
print(json.dumps(res, indent=1, default=_mpf_strict_json_default))
json.dump(res, open(Path(__file__).with_name("curvature-origin.out.json"), "w"), indent=1, default=_mpf_strict_json_default)

# P4 (added after the P1-P3 run; reported as exploratory): add the derived-Reading Pauli ladder a_kin=8.025 MeV (PR 11262), 
# B_ladder = -a (N-Z)^2/A, exact fixed-Z second difference, to the production total; compare with AME.
a = mpf("8.025")
def lad(Z, N): return -a*(N-Z)**2/(Z+N)
LAD = {k: lad(*k) for k in S}
T = {k: S[k]+C[k] for k in S}
TL = {k: T[k]+LAD[k] for k in S}
out = {}
for lo, hi in ((17, 56), (57, 150), (151, 300)):
    for gap in (4,):
        v = {"model": [], "model+ladder": [], "AME": []}
        for (Z, N) in S:
            A = Z+N
            if not (lo <= A <= hi) or abs(N-Z) < gap: continue
            x, y, m = d2(T, Z, N), d2(TL, Z, N), d2(ame, Z, N)
            if None in (x, y, m): continue
            v["model"].append(x); v["model+ladder"].append(y); v["AME"].append(m)
        out[f"A{lo}-{hi}"] = {k: str(mp.nstr(mean(x), 5)) for k, x in v.items()} | {"n": len(v["AME"])}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
res["P4_ladder_added"] = out
json.dump(res, open(Path(__file__).with_name("curvature-origin.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
