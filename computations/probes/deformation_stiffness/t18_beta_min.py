"""T18 (PREREGISTRATION.md): beta_min = argmin_beta (y20/2) c2_bw beta^2 + dE_Z(beta) + dE_N(beta), arm_4's own stiffness.

Pass: run the production source with a read-only hook recording arm_4's c2_bw per bulk nuclide; then minimise on the
T13 grid using the T13 deformed-well tables. The producer's witness is never written.
"""
import json, sys, math
from pathlib import Path
from scipy.stats import spearmanr
import statistics as st
HERE = Path(__file__).resolve().parent
HO = HERE.parent / "heavy_overbinding_macroscopic"
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
a = "            db_def = (y20_norm / two) * c2_bw * (b2_eff ** 2)\n"
b = a + "            if arm_name.startswith('arm_4'):\n                _H[(zi, ni)] = float(c2_bw)\n"
for x, y in ((a, b), ("    out_path = wb.save()", "    out_path = '(not saved)'"), ('if __name__ == "__main__":\n    raise SystemExit(main())', "")):
    assert src.count(x) == 1, x
    src = src.replace(x, y, 1)
sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t18", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
C2 = g["_H"]
Y20 = 5 / (4 * math.pi)
T = {}
for c in range(4):
    for A, byb in json.loads((HO / f"t13-dE-{c}.json").read_text()).items():
        T[int(A)] = {float(bb): {int(n): v for n, v in d.items()} for bb, d in byb.items()}
b2 = {tuple(map(int, k.split(","))): v for k, v in json.loads((HO / "t13-betas.json").read_text()).items()}
bmin = {}
for (z, n), c2 in C2.items():
    A = z + n
    if A in T and z in T[A][0.0] and n in T[A][0.0]:
        bmin[(z, n)] = min(T[A], key=lambda bb: (Y20 / 2) * c2 * bb * bb + T[A][bb][z] + T[A][bb][n])
MAG = (2, 8, 20, 28, 50, 82, 126)
near = lambda x: min(abs(x - m) for m in MAG)
grp = {"magic_adjacent": lambda z, n: (z in MAG and near(n) <= 2) or (n in MAG and near(z) <= 2),
       "rare_earth": lambda z, n: 62 <= z <= 70 and 90 <= n <= 104,
       "actinide": lambda z, n: 90 <= z <= 96 and 140 <= n <= 150,
       "Pb_N108_122": lambda z, n: z == 82 and 108 <= n <= 122,
       "Hg_N108_122": lambda z, n: z == 80 and 108 <= n <= 122}
out = {"n": len(bmin), "groups": {k: {"median_beta_min": st.median(bmin[x] for x in bmin if f(*x)),
                                      "median_beta2_arm4": st.median(b2[x] for x in bmin if f(*x))} for k, f in grp.items()}}
bulk = [k for k in bmin if sum(k) >= 57]
out["spearman_bulk_beta2_vs_beta_min"] = float(spearmanr([b2[k] for k in bulk], [bmin[k] for k in bulk])[0])
out["frac_beta_min_zero"] = sum(1 for k in bulk if bmin[k] == 0) / len(bulk)
(HERE / "t18-beta-min.json").write_text(json.dumps({"stats": out, "beta_star": {f"{z},{n}": v for (z, n), v in bmin.items()}}))
print(json.dumps(out, indent=1))
