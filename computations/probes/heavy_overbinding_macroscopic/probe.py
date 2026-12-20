"""Heavy overbinding: test the volume/surface extrapolation step (see PREREGISTRATION.md).

Runs the production producer's own source with two read-only hooks, so the
model numbers are exactly production's:
  * after a_vol/a_surf are set, record the eight shell values y(A) and do the
    two- and three-term least-squares in u = A^(-1/3) (T1, T2);
  * in the arm_4 binding loop, also evaluate the binding with the three-term
    macroscopic part (T3, comparison only).
The witness of the producer is never written.
"""
import json, re, sys, statistics as st
from pathlib import Path

HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
SRC = (NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py").read_text(encoding="utf-8")
OUT = {}

hook1_anchor = "    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n"
hook1 = hook1_anchor + '''    _H["shells"] = [int(a) for a in HEAVY_FCC_SHELLS]
    _H["y"] = list(ys_tfcg)
    _H["a_vol"], _H["a_surf"] = a_vol_tfcg, a_surf_tfcg
    _M = mp.matrix([[one, u_v, u_v * u_v] for u_v in us_sh])
    _yv = mp.matrix([[y_v] for y_v in ys_tfcg])
    _c3 = mp.lu_solve(_M.T * _M, _M.T * _yv)
    _H["c3"] = [_c3[0], _c3[1], _c3[2]]
'''
hook2_anchor = "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"
hook2 = '''            if arm_name.startswith("arm_4"):
                _uu = am ** (-one / three)
                _two = am * a_vol_tfcg - a_surf_tfcg * (am ** (two / three))
                _three = am * (_H["c3"][0] + _H["c3"][1] * _uu + _H["c3"][2] * _uu * _uu)
                _H.setdefault("dmac", {})[(zi, ni)] = _three - _two
''' + hook2_anchor
for a in (hook1_anchor, hook2_anchor):
    assert SRC.count(a) == 1, a
src = SRC.replace(hook1_anchor, hook1, 1).replace(hook2_anchor, hook2, 1)
src = src.replace("    out_path = wb.save()", "    out_path = '(not saved)'", 1)
src = src.replace('if __name__ == "__main__":\n    raise SystemExit(main())', "")
sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "heavy_probe", "__file__": str(NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"), "_H": {}}
exec(compile(src, str(NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"), "exec"), g)
g["main"]()
H, mp = g["_H"], g["mp"]
mp.mp.dps = 50

def s(x, n=6):
    return mp.nstr(x, n)

# T1, T2
t1 = []
for a, y in zip(H["shells"], H["y"]):
    u = mp.mpf(a) ** (-mp.mpf(1) / 3)
    r2 = a * (y - (H["a_vol"] - H["a_surf"] * u))
    r3 = a * (y - (H["c3"][0] + H["c3"][1] * u + H["c3"][2] * u * u))
    t1.append({"A": a, "resid_two_term_MeV": s(r2), "resid_three_term_MeV": s(r3)})
curv = {str(a): s(H["c3"][2] * a ** (mp.mpf(1) / 3)) for a in (208, 238)}
# T3: comparison only
ame = {(e["Z"], e["N"]): e for e in json.loads((HERE.parents[1] / "data" / "ame2020.json").read_text())["entries"]}
rows = []
for (z, n), d in H["dmac"].items():
    e = ame.get((z, n))
    if not e or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None or z + n < 2:
        continue
    rows.append((z + n, float(d)))
OUT = {
    "preregistration": "PREREGISTRATION.md",
    "two_term": {"a_vol": s(H["a_vol"], 12), "a_surf": s(H["a_surf"], 12)},
    "three_term": [s(c, 12) for c in H["c3"]],
    "T1_shell_residuals": t1,
    "T2_curvature_term_MeV_at_A": curv,
    "T3_shift_of_bulk_binding_MeV_median_by_band": {
        "A57-150": s(st.median([d for a, d in rows if 57 <= a <= 150])),
        "A151-208": s(st.median([d for a, d in rows if 151 <= a <= 208])),
        "A>208": s(st.median([d for a, d in rows if a > 208])),
    },
}
(HERE / "heavy-overbinding-macroscopic.json").write_text(json.dumps(OUT, indent=1))
print(json.dumps(OUT, indent=1))
