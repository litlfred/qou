#!/usr/bin/env python3
"""Score the derived bulk coefficients in the production producer (PREREGISTRATION.md). Nothing is written to the
producer's witness; AME2020 enters only the scores (comparison side).
Arms: P (production as is), V1, V2, W (Wulff a_surf, addendum 2); O1, O1V1, O1V2 (w_oct = n_eff(1) w_tet).
  V1: a_vol = a_vol_inf, a_surf = V1 fit (derive.json).  V2: plus -a_curv A^(1/3) in the bulk binding.
  WX, WXF (addendum 4): W plus the site-sum Coulomb with Slater exchange (bulk_terms_site_geometry arm B2's Coulomb);
  WXF also softens the kinetic symmetry half with the certified kappa_k (arm F1's symmetry term).
Usage: score.py ARM
"""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import json
import os
import sys
from collections import defaultdict
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "85")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from _precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402

set_compute_dps(85)
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
arm = sys.argv[1]
assert arm in ("P", "V1", "V2", "O1", "O1V1", "O1V2", "W", "WX", "WXF", "WXL", "WXFL", "WXLT", "WXFLT", "WXLTZ2"), arm
D = json.loads((HERE / "derive.json").read_text(encoding="utf-8"), parse_float=str)
base = "O1" if arm.startswith("O1") else "production"
V = arm[-2:] if arm.endswith(("V1", "V2")) else ("W" if arm.startswith("W") else None)
SITE = arm in ("WX", "WXF", "WXL", "WXFL", "WXLT", "WXFLT", "WXLTZ2")
Z2 = arm == "WXLTZ2"  # addendum 11: Hartree Z^2 f with Slater exchange (no double self-energy removal)
BT = HERE.parent / "bulk_terms_site_geometry"

import mpmath as mp  # noqa: E402

_ATU_MP = mp.mpf(0)
if "T" in arm:
    _TJSON = json.loads((HERE / "tensor.json").read_text(encoding="utf-8"), parse_float=str)
    _ATU_MP = mp.mpf(str(_TJSON["chiral_ope_derived"]["a_T_chiral_ope_U_R40_midpoint_85dps"]))

src = PROD.read_text(encoding="utf-8")
edits = [
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            if arm_name.startswith('arm_4'):\n"
     "                _H.setdefault('terms', {})[(zi, ni)] = (ec_val, e_sym_val)\n"
     "                _H.setdefault('parts', {})[(zi, ni)] = {'vol': am * a_vol_tfcg, 'surf': -a_surf_tfcg * (am ** (two / three)),"
     " 'curv': -_ACURV * am ** (one / three), 'sym': e_sym_val, 'shell': sh_d, 'deform': db_def, 'octupole': b_oct_v,"
     " 'pairing': dpair, 'pauli': -pauli_blk, 'coulomb': -ec_val}\n"
     "            bmap[(zi, ni)] = (\n                - _ACURV * am ** (one / three)\n                + am * a_vol_tfcg"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
    ("    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n",
     "    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n"
     "    if _AVOL is not None:\n        a_vol_tfcg, a_surf_tfcg = _AVOL, _ASURF\n"
     "    _H['a_vol'] = a_vol_tfcg\n    _H['a_surf'] = a_surf_tfcg\n"),
]
if SITE:
    _yuk = ("    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:\n"
            "        if z_i < 2 or a_i < 1:\n            return zero\n")
    edits.append((_yuk, _yuk + "        return _SITE(z_i, a_i)\n"))
if arm in ("WXF", "WXL", "WXFL", "WXLT", "WXFLT", "WXLTZ2"):
    # Kinetic half: kappa_k (F1) or kappa_ss. Virial half: a_kin (reading) or the L1 Wigner-exchange c_pot (addendum 7).
    # Addendum 9 ("T"): plus zero-fit delocalized chiral OPE pion-tensor stiffness a_T^U(q_0) * D^2 / A (no linear |D| cusp).
    _KK = ("mp.mpf('" + json.loads((BT / "fermi-split.json").read_text(encoding="utf-8"), parse_float=str)["Y_half"]["kappa_k"] + "')") if "F" in arm else "kappa_ss"
    _CP = "(((one) / three) * (a_vol_tfcg + (mp.mpf(9) / five) * a_kin_fcc))" if "L" in arm else "a_kin_fcc"
    _AT_TERM = " - (_ATU / (one + kappa_ss * ua)) * (mp.mpf(d_iso * d_iso) / am)" if "T" in arm else ""
    _AT_QB = " - (_ATU / (one + kappa_ss * ua)) * (mp.mpf(df * df - di * di) / am)" if "T" in arm else ""
    _es = "            e_sym_val = -((two * a_kin_fcc) / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 2)) / am)\n"
    edits.append((_es, "            e_sym_val = -(a_kin_fcc / (one + " + _KK + " * ua)) * (mp.mpf(d_iso * d_iso) / am)"
                  " - (" + _CP + " / (one + kappa_ss * ua)) * (mp.mpf(d_iso * (d_iso + 4)) / am)" + _AT_TERM + "\n"))
    _qb = "            d_sym = (-a_eff * (mp.mpf(df * (df + 2)) / am)) - (-a_eff * (mp.mpf(di * (di + 2)) / am))\n"
    edits.append((_qb, "            _ak = a_kin_fcc / (one + " + _KK + " * ua)\n"
                  "            d_sym = (-_ak * (mp.mpf(df * df - di * di) / am)) - (" + _CP + " / (one + kappa_ss * ua))"
                  " * (mp.mpf(df * (df + 4) - di * (di + 4)) / am)" + _AT_QB + "\n"))
    if "L" in arm:
        edits.append(("    _H['a_vol'] = a_vol_tfcg\n",
                      "    _H['a_vol'] = a_vol_tfcg\n    _H['c_pot'] = " + _CP + "\n    _H['a_T_U'] = _ATU\n"))
if base == "O1":
    edits.append(("    w_oct = b_pair * (rho_q1 ** 4)\n", "    w_oct = b_pair * (rho_q1 ** 4)\n    w_oct = _NEFF * w_tet\n"))
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(COMP)]


def _wkb_or_nan(*a):
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": mp.nan}


_site_ec = None
if SITE:
    # Site-sum Coulomb with Slater exchange at d = (3/2) lam_pi, Y_half spread (coulomb_fcc_site_radii; arm B2).
    sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
    import sitesum as S  # noqa: E402
    _SS = S.SiteSum(340)
    _D, _SP = S.spacings(_SS.C)["D2"], S.spreads(_SS.C)["Y_half"]
    _E2 = _SS.C["aq"] * _SS.C["hbar_c"]
    _EXC = mp.mpf(3) / 4 * (mp.mpf(3) / (2 * mp.pi)) ** (mp.mpf(2) / 3)

    def _site_ec(z, a):
        if a > 340:
            raise ValueError(f"A = {a} beyond the site table")
        r_s = _D * mp.cbrt(3 * mp.mpf(a) / (4 * mp.pi * mp.sqrt(2)))
        ex = mp.mpf(0) if z < 2 else -_EXC * _E2 * mp.mpf(z) ** (mp.mpf(4) / 3) / r_s
        if Z2 and z >= 2:
            return mp.mpf(z * z) / (a * (a - 1)) * mp.mpf(_SS.S(a, _D, _SP)) + ex
        return mp.mpf(_SS.E_C(z, a, _D, _SP)) + ex
B = D[base]
avol = asurf = None
acurv = mp.mpf(0)
if V == "V1":
    avol, asurf = mp.mpf(B["a_vol_inf"]), mp.mpf(B["V1"]["a_surf"])
elif V == "W":  # addendum 2: a_surf from facet energies and the Wulff shape (wulff.json)
    avol, asurf = mp.mpf(B["a_vol_inf"]), mp.mpf(json.loads((HERE / "wulff.json").read_text(encoding="utf-8"), parse_float=str)[base]["a_surf_W"])
elif V == "V2":
    avol, asurf, acurv = mp.mpf(B["a_vol_inf"]), mp.mpf(B["V2"]["a_surf"]), mp.mpf(B["V2"]["a_curv"])
g = {"_wkb_or_nan": _wkb_or_nan, "__name__": "bulk_coeff_score", "__file__": str(PROD), "_H": {},
     "_AVOL": avol, "_ASURF": asurf, "_SITE": _site_ec, "_ACURV": acurv, "_NEFF": mp.mpf(D["n_eff_O1"]),
     "_ATU": _ATU_MP}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
set_compute_dps(85)
H = g["_H"]
a4 = H["arms"]["arm_4_combined_ln_shared_hf_pauli_y1"]
ame = {(e["Z"], e["N"]): e for e in json.loads((COMP / "data" / "ame2020.json").read_text(encoding="utf-8"), parse_float=str)["entries"]}
rows = []
for (z, n), (ec, es) in H["terms"].items():
    e = ame.get((z, n))
    if not e or e.get("binding_energy_per_A_estimated") or e.get("binding_energy_per_A_keV") is None:
        continue
    a = z + n
    rows.append((a, H["bmap"][(z, n)] - mp.mpf(str(e["binding_energy_per_A_keV"])) * a / 1000, z, n))


def median(v):
    v = sorted(v)
    m = len(v) // 2
    return v[m] if len(v) % 2 else (v[m - 1] + v[m]) / 2


def normal_solve(cols, y):
    """Least squares by the exact normal equations (closed form) in mpmath; returns coefficients and residuals."""
    k = len(cols)
    G, b = mp.matrix(k, k), mp.matrix(k, 1)
    for i in range(k):
        b[i] = mp.fsum(ci * yi for ci, yi in zip(cols[i], y))
        for j in range(k):
            G[i, j] = mp.fsum(ci * cj for ci, cj in zip(cols[i], cols[j]))
    c = mp.lu_solve(G, b)
    return [c[i] for i in range(k)], [yi - mp.fsum(c[i] * cols[i][t] for i in range(k)) for t, yi in enumerate(y)]


band = lambda lo, hi: median([d for a, d, *_ in rows if lo <= a <= hi])  # noqa: E731
cls = g["classify_nuclear_phase"]
bulk = [(a, d, z) for a, d, z, n in rows if a >= 57 and cls(z, n) == "bulkFccHoneycomb"]
db = [d for _, d, _ in bulk]
Xg = [[mp.mpf(a) for a, _, _ in bulk], [mp.mpf(a) ** (mp.mpf(2) / 3) for a, _, _ in bulk],
      [mp.mpf(a - 2 * z) ** 2 / a for a, _, z in bulk]]
c, res3 = normal_solve(Xg, db)
out = {"q0Anchor": "proton", "arm": arm, "c_pot": H.get("c_pot"), "a_T_U": H.get("a_T_U"),
       "c_pot_plus_a_T_U": (H["c_pot"] + H["a_T_U"]) if (H.get("c_pot") is not None and H.get("a_T_U") is not None) else None,
       "a_vol": H["a_vol"], "a_surf": H["a_surf"], "a_curv": acurv,
       "binding_2548_median_pct": a4["binding_2548_median_pct"],
       "qalpha_1051_median_pct": a4["qalpha_1051_median_pct"],
       "qbeta_1009_canonical_median_pct": a4["qbeta_1009_canonical_median_pct"],
       "qbeta_1013_unified_median_pct": a4["qbeta_1013_unified_median_pct"],
       "signed_median_dB_MeV": {"A57-150": band(57, 150), "A151-208": band(151, 208), "A>208": band(209, 999), "A>=151": band(151, 999)},
       "three_term_residual_vol_surf_asym": c,
       "three_term_rms_MeV": mp.sqrt(mp.fsum(r * r for r in res3) / (len(db) - 3)),
       "B_model_MeV_by_Z_N": {f"{z},{n}": b for (z, n), b in sorted(H["bmap"].items())}}
# Addendum 1 (D1): per-term medians by band and single-term scale diagnostics (no scale is used anywhere).
TERMS = ("vol", "surf", "curv", "sym", "shell", "deform", "octupole", "pairing", "pauli", "coulomb")
brow = [(a, d, {k: mp.mpf(v) for k, v in H["parts"][(z, n)].items()}) for a, d, z, n in rows
        if a >= 57 and cls(z, n) == "bulkFccHoneycomb"]
bands = {"57-150": (57, 150), "151-208": (151, 208), ">208": (209, 999)}
d1 = {"band_median_terms": {b: {t: median([pt[t] for a, _d, pt in brow if lo <= a <= hi]) for t in TERMS}
                            | {"dB": median([_d for a, _d, pt in brow if lo <= a <= hi])} for b, (lo, hi) in bands.items()}}
dvec = [d for _a, d, _p in brow]
avec = [a for a, _d, _p in brow]


def band_rms(res):
    meds = [median([r for r, a in zip(res, avec) if lo <= a <= hi]) for lo, hi in bands.values()]
    return mp.sqrt(mp.fsum(m * m for m in meds) / len(meds))


single = {}
for t in TERMS:
    x = [pt[t] for _a, _d, pt in brow]
    if not any(x):
        continue
    k = mp.fsum(u * v for u, v in zip(x, dvec)) / mp.fsum(u * u for u in x)  # dB ~ k * T  =>  scale s = 1 - k removes it
    single[t] = {"scale": 1 - k, "band_rms_before": band_rms(dvec),
                 "band_rms_after": band_rms([dv - k * u for dv, u in zip(dvec, x)])}
live = [t for t in TERMS if any(q[t] for _a, _d, q in brow)]
kall, res_all = normal_solve([[pt[t] for _a, _d, pt in brow] for t in live], dvec)
d1["single_term_scale"] = single
d1["joint_scales"] = {t: 1 - k for t, k in zip(live, kall)}
d1["joint_band_rms_after"] = band_rms(res_all)
out["D1"] = d1
# Addendum 5 (D2): beta valley and isobar steps, A >= 57, AME non-estimated nuclides only. Diagnostic only.
by_a = defaultdict(dict)
for a, d, z, n in rows:
    if a >= 57:
        bm = H["bmap"][(z, n)]
        by_a[a][z] = (bm, bm - d, {k: mp.mpf(v) for k, v in H["parts"][(z, n)].items()})
d2 = {"dZ0": {}, "step_residual": {}, "step_parts": {}}
for b, (lo, hi) in bands.items():
    dz, rs, parts = [], [], defaultdict(list)
    for a in sorted(x for x in by_a if lo <= x <= hi):
        iso = by_a[a]
        if len(iso) < 3:
            continue
        zs = sorted(iso)
        z_m = max(zs, key=lambda z: iso[z][0])  # most bound isobar in the model (finite set, exact)
        z_e = max(zs, key=lambda z: iso[z][1])  # and in AME
        dz.append(mp.mpf(z_m - z_e))
        for z in zs:
            if z + 1 in iso:
                r = (iso[z + 1][0] - iso[z][0]) - (iso[z + 1][1] - iso[z][1])
                rs.append(r)
                pc = iso[z + 1][2]["coulomb"] - iso[z][2]["coulomb"]
                ps = iso[z + 1][2]["sym"] - iso[z][2]["sym"]
                parts["coulomb"].append(pc)
                parts["sym"].append(ps)
                parts["other"].append((iso[z + 1][0] - iso[z][0]) - pc - ps)
    d2["dZ0"][b] = {"median": median(dz), "mean": mp.fsum(dz) / len(dz), "n_A": len(dz)}
    d2["step_residual"][b] = {"median": median(rs), "n_steps": len(rs)}
    d2["step_parts"][b] = {k: median(v) for k, v in parts.items()}
out["D2"] = d2
# Addendum 8 (D3): Q_alpha by term, A >= 100 parents with an AME daughter and Q_AME > 0. Diagnostic only.
bame = {(z, n): mp.mpf(str(e["binding_energy_per_A_keV"])) * (z + n) / 1000 for (z, n), e in ame.items()
        if not e.get("binding_energy_per_A_estimated") and e.get("binding_energy_per_A_keV") is not None}
qbands = {"100-150": (100, 150), "151-208": (151, 208), ">208": (209, 999)}
he = (2, 2)
d3 = {"r_alpha": {}, "rel_abs": {}, "parts": {}, "B_he4_model": H["bmap"][he], "B_he4_ame": bame.get(he)}
for b, (lo, hi) in qbands.items():
    rr, rel, parts = [], [], defaultdict(list)
    for (z, n), be in bame.items():
        a = z + n
        dz = (z - 2, n - 2)
        if not (lo <= a <= hi) or dz not in bame or dz not in H["parts"] or (z, n) not in H["parts"]:
            continue
        q_ame = bame[dz] + bame[he] - be
        if q_ame <= 0:
            continue
        q_m = H["bmap"][dz] + H["bmap"][he] - H["bmap"][(z, n)]
        rr.append(q_m - q_ame)
        rel.append(abs(q_m - q_ame) / q_ame)
        pp, pd = H["parts"][(z, n)], H["parts"][dz]
        for t in TERMS:
            parts[t].append(mp.mpf(pd[t]) - mp.mpf(pp[t]))
        parts["he4_model_binding"].append(H["bmap"][he])
    if not rr:
        continue
    d3["r_alpha"][b] = {"median": median(rr), "n": len(rr)}
    d3["rel_abs"][b] = median(rel)
    d3["parts"][b] = {k: median(v) for k, v in parts.items()}
out["D3"] = d3
# Addendum 10 (D4): the Coulomb alpha step split into a Z step and an A step, per decay. Diagnostic only.
d4 = {"per_decay": {}, "r_alpha_he4_at_ame": {}}
he_off = H["bmap"][he] - bame[he]
for b, (lo, hi) in qbands.items():
    rr = []
    for (z, n), be in bame.items():
        a = z + n
        dz = (z - 2, n - 2)
        if not (lo <= a <= hi) or dz not in bame or dz not in H["parts"] or (z, n) not in H["parts"]:
            continue
        q_ame = bame[dz] + bame[he] - be
        if q_ame <= 0:
            continue
        ep, ed = -mp.mpf(H["parts"][(z, n)]["coulomb"]), -mp.mpf(H["parts"][dz]["coulomb"])
        fp, fd = ep / (z * (z - 1)), ed / ((z - 2) * (z - 3))
        d4["per_decay"][f"{z},{n}"] = {"dEC": ep - ed, "Zstep": (4 * z - 6) * fp, "Astep": (z - 2) * (z - 3) * (fp - fd), "f_parent": fp}
        rr.append(H["bmap"][dz] + H["bmap"][he] - H["bmap"][(z, n)] - q_ame - he_off)
    if rr:
        d4["r_alpha_he4_at_ame"][b] = median(rr)
out["D4"] = d4
# Addendum 12 (D5): which part's shape does the bulk underbinding follow? Diagnostic only; no k is used anywhere.
from itertools import combinations  # noqa: E402
_T5 = ("vol", "surf", "sym", "coulomb")
d5 = {}
for _basis in [(t,) for t in _T5] + list(combinations(_T5, 2)):
    _k, _r = normal_solve([[pt[t] for _a, _d, pt in brow] for t in _basis], dvec)
    _e = {"k": dict(zip(_basis, _k)), "band_rms_after": band_rms(_r),
          "rms_after": mp.sqrt(mp.fsum(x * x for x in _r) / len(_r))}
    if "coulomb" in _basis:
        _hi = [(a, pt) for a, _d, pt in brow if a > 208]
        _ic = _basis.index("coulomb")
        _e["coulomb_share_gt208"] = median([_k[_ic] * pt["coulomb"] for _a, pt in _hi]) / median([d for a, d, _p in brow if a > 208])
    d5["+".join(_basis)] = _e
d5["rms_before"] = mp.sqrt(mp.fsum(x * x for x in dvec) / len(dvec))
out["D5"] = d5


def _to_json_ready(obj, digits=85):
    if isinstance(obj, mp.mpf):
        return mp.nstr(obj, digits)
    if isinstance(obj, dict):
        return {k: _to_json_ready(v, digits) for k, v in obj.items()}
    if isinstance(obj, (list, tuple)):
        return [_to_json_ready(v, digits) for v in obj]
    return obj


atomic_write_json(HERE / f"score-{arm}.json", _to_json_ready(out, 85))
print(json.dumps(_to_json_ready({k: v for k, v in out.items() if k != "B_model_MeV_by_Z_N"}, 10), default=_mpf_strict_json_default))
