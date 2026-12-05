"""PREREGISTRATION_SHELLSMOOTH.md. Diagnostic only."""
import os, json, math
import numpy as np
HERE = os.path.dirname(os.path.abspath(__file__))
ame = json.load(open(os.path.join(HERE, "..", "..", "data", "ame2020.json")), parse_float=str)["entries"]
B = {(int(e["Z"]), int(e["N"])): float(e["binding_energy_total_keV"])/1000 for e in ame
     if int(e["A"]) >= 4 and not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
eps = 0.449
C = lambda k: (k+1)*(k+2)*(k+3)/3.0
def omega_step(A):
    n = A/2.0; k = 0
    while C(k) < n: k += 1
    return (k+1)*(k+2)/2
def omega_real(A):
    n = A/2.0; lo, hi = 0.0, 40.0
    for _ in range(80):
        m = (lo+hi)/2
        lo, hi = (m, hi) if C(m) < n else (lo, m)
    k = (lo+hi)/2
    return (k+1)*(k+2)/2
# shell midpoints in A: shell k holds C(k-1)*2 < A <= C(k)*2
mids = []
for k in range(0, 14):
    a0 = 2*(C(k-1) if k > 0 else 0); a1 = 2*C(k); mids.append(((a0+a1)/2, (k+1)*(k+2)/2))
xs, ys = zip(*mids)
def omega_pl(A): return float(np.interp(A, xs, ys))
pts = []
for (Z, N), b in B.items():
    if N % 2 and (Z, N-1) in B and (Z, N+1) in B: pts.append(("N", Z+N, (B[(Z, N-1)]-2*b+B[(Z, N+1)])/2))
    if Z % 2 and (Z-1, N) in B and (Z+1, N) in B: pts.append(("Z", Z+N, (B[(Z-1, N)]-2*b+B[(Z+1, N)])/2))
bins = [(17,30),(31,56),(57,100),(101,150),(151,220),(221,400)]
out = {}
for name, f in (("V0_step", omega_step), ("V1_real_k", omega_real), ("V2_piecewise", omega_pl)):
    r = {}; allc = []
    for lo, hi in bins:
        for sp in "NZ":
            cs = [d/(eps*f(a)/(2*a)) for s, a, d in pts if s == sp and lo <= a <= hi]
            m = float(np.median(cs)); r[f"{lo}-{hi}{sp}"] = round(m, 2); allc.append(m)
    X = np.log([a for _, a, d in pts if a >= 17]); Y = np.log([d/(eps*f(a)/(2*a)) for _, a, d in pts if a >= 17 and d > 0]) if False else None
    sel = [(a, d) for _, a, d in pts if a >= 17 and d > 0]
    slope = float(np.polyfit(np.log([a for a, d in sel]), np.log([d for a, d in sel]) - np.log([eps*f(a)/(2*a) for a, d in sel]), 1)[0])
    out[name] = {"bins": r, "M1_spread_pct": round(100*(max(allc)-min(allc))/np.mean(allc), 1),
                 "M2_mean_level": round(float(np.mean(allc)), 2), "M3_residual_slope_ln_c_vs_ln_A": round(slope, 3)}
print(json.dumps(out, indent=1)); json.dump(out, open(os.path.join(HERE, "shellsmooth.witness.json"), "w"), indent=1)
