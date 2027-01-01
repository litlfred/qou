"""Post-hoc control (not preregistered): layer_signature.py with production shell term removed from the base."""
import json, os, sys
from statistics import median
import numpy as np
H = os.path.dirname(os.path.abspath(__file__))
exec(open(os.path.join(H, "isobar_slope_diagnostic.py")).read().split("byA={}")[0])
r = {}
for row in c["rows"]:
    Z, N = row["Z"], row["N"]; A = Z + N; nq = min(Z // 2, N // 2)
    e, f, t, h, C, sh, Ba = (mp.mpf(row[x]) for x in ("edge_unc", "face", "tet", "hinge", "Cc", "shell", "Bame"))
    r[(Z, N)] = float(e * ub + f + t + h - C * qs / cL(A) + nq * Dl * (4 + 2 * wl) * b - Ba)
strata = {}
for (Z, N), v in r.items():
    if N < Z or (Z - 1, N + 1) not in r or Z < 1: continue
    A = Z + N
    dL = E(Z - 1, N + 1) - E(Z, N)
    strata.setdefault((A // 10, N - Z, Z % 2), []).append((A, r[(Z - 1, N + 1)] - v, dL))
kept = {k: s for k, s in strata.items() if any(d == 0 for *_, d in s) and any(d >= 1 for *_, d in s)}
def deltas(lbl):
    out = []
    for k, s in kept.items():
        z = [x for (_, x, _), l in zip(s, lbl[k]) if l == 0]; p = [x for (_, x, _), l in zip(s, lbl[k]) if l >= 1]
        out.append(sum(p) / len(p) - sum(z) / len(z))
    return out
lab = {k: [d for *_, d in s] for k, s in kept.items()}
obs = deltas(lab)
rho = []
for k, s in kept.items():
    z = [x for _, x, d in s if d == 0]; p = [(x, d) for _, x, d in s if d >= 1]
    dl = sum(d for _, d in p) / len(p); Am = round(sum(a for a, *_ in s) / len(s))
    rho.append((sum(x for x, _ in p) / len(p) - sum(z) / len(z)) / (ST.hbar_omega(Am) * dl))
rng = np.random.default_rng(20261225); m0 = median(obs); ge = 0
for _ in range(500):
    sh = {k: list(rng.permutation(v)) for k, v in lab.items()}
    if median(deltas(sh)) >= m0: ge += 1
out = {"n_strata": len(kept), "n_steps": sum(len(s) for s in kept.values()), "median_delta": m0, "perm_p": ge / 2000,
       "median_rho": median(rho), "frac_delta_pos": sum(x > 0 for x in obs) / len(obs)}
out["pred1"] = m0 > 0; out["pred2"] = out["perm_p"] < 0.05; out["pred3"] = 0.5 <= out["median_rho"] <= 2
for lo, hi in ((0, 4), (5, 10), (11, 15), (16, 30)):
    ks = [i for i, k in enumerate(kept) if lo <= k[0] <= hi]
    if ks: out[f"A_{lo*10}_{hi*10+9}"] = {"n": len(ks), "median_delta": median(obs[i] for i in ks), "median_rho": median(rho[i] for i in ks)}
json.dump(out, open(os.path.join(H, "layer-signature-noshell.witness.json"), "w"), indent=0)
print(out)
