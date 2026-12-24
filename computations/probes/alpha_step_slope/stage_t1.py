#!/usr/bin/env python3
"""Stage T1 of PREREGISTRATION.md: the structural bulk α step Y(A) − Y(A−4) against arm_4's
regression step 4 a_vol − a_surf (A^{2/3} − (A−4)^{2/3}). Y(A) is the producer's own structural
trace at Z = A/2 (TFCG complex, incident-star polynomials, octahedral caps), built by the producer's
own functions inside its own main() through a read-only hook. Diagnostic only. Output: stage-t1.json."""
import json
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")

A_LIST = list(range(144, 272, 4))
hook = '''    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh
    _H['a_vol'] = a_vol_tfcg
    _H['a_surf'] = a_surf_tfcg
    _H['shells'] = list(zip(HEAVY_FCC_SHELLS, ys_tfcg))
    _H['Y'] = {}
    for _ac in _A_LIST:
        _comp = build_tfcg_oct_complex(_ac, fcc_pts, rcache_tfcg)
        _stars = group_td_stars(_comp["p_pref"], _comp["pts"]) + group_td_stars(_comp["n_pref"], _comp["pts"])
        _sh = {e: (one if (_comp["deg"][e[0]] <= 3 and _comp["deg"][e[1]] <= 3)
                   else tfcg_shares[_comp["edge_nt"][e] + _comp["edge_no"][e]]) for e in _comp["edges"]}
        _p = precompute_incident_star_polynomials(_comp, _stars, _sh, b_pair, b_like, w_face, w_tet, w_hinge)
        _H['Y'][_ac] = eval_poly_continuous(_p, half * mp.mpf(_ac)) + w_oct * _comp["oct_caps_sum"]
    raise _Stop()
'''
anchor = "    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n"
assert src.count(anchor) == 1
src = src.replace(anchor, hook, 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(COMP)]


class _Stop(Exception):
    pass


g = {"__name__": "alpha_step_slope_t1", "__file__": str(PROD), "_H": {}, "_A_LIST": A_LIST, "_Stop": _Stop}
exec(compile(src, str(PROD), "exec"), g)
try:
    g["main"]()
except _Stop:
    pass
H = g["_H"]
mp = g["mp"]
av, asf = H["a_vol"], H["a_surf"]
two3 = mp.mpf(2) / 3
rows = []
for a in A_LIST[1:]:
    s_dir = H["Y"][a] - H["Y"][a - 4]
    s_reg = 4 * av - asf * (mp.mpf(a) ** two3 - mp.mpf(a - 4) ** two3)
    y_reg = a * av - asf * mp.mpf(a) ** two3
    rows.append(dict(A=a, S_dir=float(s_dir), S_reg=float(s_reg), diff=float(s_dir - s_reg),
                     Y=float(H["Y"][a]), Y_reg=float(y_reg), Y_minus_reg=float(H["Y"][a] - y_reg)))
d = [r["diff"] for r in rows]
mean = sum(d) / len(d)
sd = (sum((x - mean) ** 2 for x in d) / (len(d) - 1)) ** 0.5
out = {"a_vol": float(av), "a_surf": float(asf), "shell_points": [(a, float(y)) for a, y in H["shells"]],
       "rows": rows, "diff_mean_MeV": mean, "diff_sd_MeV": sd,
       "diff_150_209_mean_MeV": sum(r["diff"] for r in rows if 150 <= r["A"] <= 209) / max(1, sum(1 for r in rows if 150 <= r["A"] <= 209))}
(HERE / "stage-t1.json").write_text(json.dumps(out, indent=1))
for r in rows:
    print(f'{r["A"]:4d}  S_dir {r["S_dir"]:9.3f}  S_reg {r["S_reg"]:9.3f}  diff {r["diff"]:8.3f}   Y-Yreg {r["Y_minus_reg"]:8.3f}')
print("a_vol", float(av), "a_surf", float(asf), "mean diff", mean, "sd", sd, "150-209 mean", out["diff_150_209_mean_MeV"])
