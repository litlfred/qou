"""T7 of PREREGISTRATION.md (Addendum 4): shell damping exp(-theta^2) at the Z = 82 isotonic spike.

Runs the production producer source with a read-only hook recording, for arm_4, sh(Z), sh(N), theta^2,
the damped shell term and the deformation term per nuclide. The producer's witness is never written.
"""
import json, sys
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
edits = [
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            if arm_name.startswith('arm_4'):\n"
     "                _H[(zi, ni)] = (float(sh_tbl_skew4[zi]), float(sh_tbl_skew4[ni]), float(th2_sq), float(sh_d), float(db_def))\n"
     "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"),
    ("    out_path = wb.save()", "    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
]
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t7_probe", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
t6 = json.loads((HERE / "t6-pb-shell.json").read_text())["T6b_spike_S_by_N"]
spk = lambda f, n: f((82, n)) - 0.5 * (f((80, n)) + f((84, n)))
rows = {}
for n in range(104, 125, 2):
    if not all((z, n) in H for z in (80, 82, 84)):
        continue
    S_sh = spk(lambda k: H[k][3], n)
    S_sh0 = spk(lambda k: H[k][0] + H[k][1], n)
    S_def = spk(lambda k: H[k][4], n)
    D = S_sh - S_sh0
    rows[n] = {"theta2_Hg80": H[(80, n)][2], "theta2_Pb82": H[(82, n)][2], "theta2_Po84": H[(84, n)][2],
               "S_sh": S_sh, "S_sh0": S_sh0, "S_def": S_def, "D": D, "D_net": D + S_def, "S_T6": t6.get(str(n))}
ns = [n for n in rows if rows[n]["S_T6"] is not None]
r = float(np.corrcoef([rows[n]["D_net"] for n in ns], [rows[n]["S_T6"] for n in ns])[0, 1])
mid = sorted(rows[n]["D_net"] for n in rows if 112 <= n <= 120)
out = {"by_N": {str(k): {kk: round(vv, 4) for kk, vv in v.items()} for k, v in rows.items()},
       "P7a_pearson_Dnet_vs_S": r, "P7b_median_Dnet_N112_120": float(np.median(mid))}
(HERE / "t7-shell-damping.json").write_text(json.dumps(out, indent=1))
print(json.dumps(out, indent=1))
