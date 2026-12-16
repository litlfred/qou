"""T16a of PREREGISTRATION.md (Addendum 13): arm_4 beta2_eff vs the deformed well's shell-selected beta*."""
import json, statistics as st
from pathlib import Path
from scipy.stats import spearmanr
H = Path(__file__).resolve().parent
T = {}
for c in range(4):
    for A, byb in json.loads((H / f"t13-dE-{c}.json").read_text()).items():
        T[int(A)] = {float(b): {int(n): v for n, v in d.items()} for b, d in byb.items()}
b2 = {tuple(map(int, k.split(","))): v for k, v in json.loads((H / "t13-betas.json").read_text()).items()}
bstar = {}
for (z, n) in b2:
    A = z + n
    if A in T and z in T[A][0.0] and n in T[A][0.0]:
        bstar[(z, n)] = min(T[A], key=lambda b: T[A][b][z] + T[A][b][n])
MAG = (2, 8, 20, 28, 50, 82, 126)
near = lambda x: min(abs(x - m) for m in MAG)
groups = {
    "magic_adjacent": lambda z, n: (z in MAG and near(n) <= 2) or (n in MAG and near(z) <= 2),
    "rare_earth_Z62_70_N90_104": lambda z, n: 62 <= z <= 70 and 90 <= n <= 104,
    "actinide_Z90_96_N140_150": lambda z, n: 90 <= z <= 96 and 140 <= n <= 150,
    "Hg80_N108_122": lambda z, n: z == 80 and 108 <= n <= 122,
    "Pb82_N108_122": lambda z, n: z == 82 and 108 <= n <= 122,
    "Po84_N108_122": lambda z, n: z == 84 and 108 <= n <= 122,
}
out = {"groups": {}}
for g, f in groups.items():
    ks = [k for k in bstar if f(*k)]
    out["groups"][g] = {"n": len(ks), "median_beta2_arm4": st.median(b2[k] for k in ks), "median_beta_star": st.median(bstar[k] for k in ks)}
bulk = [k for k in bstar if sum(k) >= 57]
out["spearman_bulk"] = float(spearmanr([b2[k] for k in bulk], [bstar[k] for k in bulk])[0])
out["n_bulk"] = len(bulk)
out["frac_beta_star_at_grid_edge_0.55"] = sum(1 for k in bulk if bstar[k] == 0.55) / len(bulk)
(H / "t16-beta-star.json").write_text(json.dumps({"stats": out, "beta_star": {f"{z},{n}": b for (z, n), b in bstar.items()}}))
print(json.dumps(out, indent=1))
