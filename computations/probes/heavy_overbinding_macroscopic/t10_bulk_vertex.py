"""T10 of PREREGISTRATION.md (Addendum 7): bulk gap at c_fcc and per-vertex-class bulk contributions.

Runs the production producer source with r0 = c_fcc * lambda_pi (comparison only) and read-only hooks:
the model's own y(A) at the eight heavy shells is recomputed with one vertex weight zeroed at a time.
The producer's witness is never written.
"""
import json, sys
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
from pathlib import Path
import numpy as np
HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
anchor = ('            ys_tfcg.append(\n'
          '                (eval_poly_continuous(p_tfcg, half * mp.mpf(ac)) + w_oct * comp["oct_caps_sum"])\n'
          '                / mp.mpf(ac)\n'
          '            )\n')
hook = anchor + '''            _w = dict(b_pair=b_pair, b_like=b_like, w_face=w_face, w_tet=w_tet, w_hinge=w_hinge)
            _row = {"A": ac, "y_full": ys_tfcg[-1], "oct": w_oct * comp["oct_caps_sum"] / mp.mpf(ac)}
            for _k in _w:
                _ww = dict(_w); _ww[_k] = zero
                _p = precompute_incident_star_polynomials(comp, stars_td, sh_tfcg, _ww["b_pair"], _ww["b_like"],
                                                          _ww["w_face"], _ww["w_tet"], _ww["w_hinge"])
                _row[_k] = ys_tfcg[-1] - (eval_poly_continuous(_p, half * mp.mpf(ac)) + w_oct * comp["oct_caps_sum"]) / mp.mpf(ac)
            _H.setdefault("shells", []).append(_row)
'''
edits = [
    (anchor, hook),
    ("    r0_pi_fm = lam_pi_fm\n", "    r0_pi_fm = mp.cbrt(three / (four * mp.pi * mp.sqrt(two))) * (three / two) * lam_pi_fm\n"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("    out_path = wb.save()", "    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
]
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)

def _wkb_or_nan(*a):
    import mpmath as _mp
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": _mp.nan}

sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t10_probe", "__file__": str(PROD), "_H": {}, "_wkb_or_nan": _wkb_or_nan}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
classes = ["b_pair", "b_like", "w_face", "w_tet", "w_hinge", "oct"]
sh = H["shells"]
u = np.array([float(r["A"]) ** (-1 / 3) for r in sh])
X2 = np.c_[np.ones_like(u), u]
v = {}
for k in classes:
    yk = np.array([float(r[k]) for r in sh])
    c, *_ = np.linalg.lstsq(X2, yk, rcond=None)
    v[k] = float(c[0])
lin = [float(sum(r[k] for k in classes) / r["y_full"]) for r in sh]
# gap: arm_4 residuals under c_fcc, measured bulk A >= 57
ame = {(e["Z"], e["N"]): e for e in json.loads((HERE.parents[1] / "data" / "ame2020.json").read_text())["entries"]}
cls = g["classify_nuclear_phase"]
A_, d_ = [], []
for (z, n), b in H["bmap"].items():
    e = ame.get((z, n))
    if z + n < 57 or not e or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    if cls(z, n) != "bulkFccHoneycomb":
        continue
    a = z + n
    A_.append(a); d_.append(float(b) - float(e["binding_energy_per_A_keV"]) * a / 1000)
A_, d_ = np.array(A_, float), np.array(d_)
Xg = np.c_[A_, A_ ** (2 / 3)]
cg, *_ = np.linalg.lstsq(Xg, d_, rcond=None)
s2 = ((d_ - Xg @ cg) ** 2).sum() / (len(d_) - 2)
se = np.sqrt(np.diag(s2 * np.linalg.inv(Xg.T @ Xg)))
gv, sev = float(cg[0]), float(se[0])
cands = {f"{k}{m}": abs(v[k]) * f for k in classes for m, f in (("", 1.0), ("/2", 0.5))}
hits = {k: c for k, c in cands.items() if abs(c - abs(gv)) <= 2 * sev}
out = {"gap": {"n": len(d_), "g_v": gv, "g_v_se": sev, "g_s": float(cg[1]), "g_s_se": float(se[1]),
               "rms_MeV": float(np.sqrt(s2))},
       "v_k_per_nucleon_MeV": v, "linearity_sum_over_full_by_shell": lin,
       "candidates_MeV": cands, "P10b_hits_within_2se": hits,
       "shells": [{k: float(r[k]) if k != "A" else r["A"] for k in r} for r in sh]}
(HERE / "t10-bulk-vertex.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default))
print(json.dumps({k: out[k] for k in ("gap", "v_k_per_nucleon_MeV", "linearity_sum_over_full_by_shell", "candidates_MeV", "P10b_hits_within_2se")}, indent=1, default=_mpf_strict_json_default))
