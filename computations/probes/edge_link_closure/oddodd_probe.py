#!/usr/bin/env python3
"""N = Z odd-odd staggering under S0/L1/TB/TF (PREREGISTRATION-oddodd.md). Scope (a)."""
import importlib.util, json
from pathlib import Path
HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location("elc", HERE / "edge_link_closure_probe.py")
P = importlib.util.module_from_spec(spec); spec.loader.exec_module(P)
mp = P.mp
ame = {}
for e in P.ame:
    if e.get("binding_energy_total_keV") and not e.get("binding_energy_per_A_estimated"):
        ame[(int(e["Z"]), int(e["N"]))] = mp.mpf(str(e["binding_energy_total_keV"])) / 1000
nuc = [(z, z) for z in range(5, 31, 2) if all(x in ame for x in [(z, z), (z-1, z-1), (z+1, z+1), (z-1, z+1), (z+1, z-1)])]
print("nuclides", nuc)
cache = {}
def B(x):
    if x not in cache: cache[x] = P.job(x)[2]
    return cache[x]
nb = lambda z: [(z-1, z-1), (z+1, z+1), (z-1, z+1), (z+1, z-1)]
out = {"nuclides": [f"{2*z}" for z, _ in nuc], "rows": {}}
for vi, v in enumerate(P.VARS):
    ds = [B((z, z))[vi] - mp.fsum(B(y)[vi] for y in nb(z)) / 4 for z, _ in nuc]
    out["rows"][v] = {"mean": mp.nstr(mp.fsum(ds) / len(ds), 5), "per": [mp.nstr(d, 4) for d in ds]}
da = [ame[(z, z)] - mp.fsum(ame[y] for y in nb(z)) / 4 for z, _ in nuc]
out["rows"]["AME"] = {"mean": mp.nstr(mp.fsum(da) / len(da), 5), "per": [mp.nstr(d, 4) for d in da]}
print(json.dumps(out, indent=1))
