#!/usr/bin/env python3
"""Bulk terms on the site-sum geometry: arms B0, B1, B2, B12 and diagnostic G3 (PREREGISTRATION.md).

Runs the production producer's own source (`computations/nuclear/lipkin_nogami_shared_core_qbeta_qalpha_probe.py`)
the same way `coulomb_fcc_site_radii/compensation_arm.py` does: every `ec_single_yukawa(Z, A, r0)` returns the
isospin-averaged FCC site-sum E_C(Z, A) at d = (3/2) lam_pi with the Y_half spread (arm X_half). On top of that:
  B1  a_kin_fcc evaluated at the site density rho_s = sqrt2/d^3 (factor (16 sqrt2/27)^(2/3));
  B2  the Slater Coulomb exchange -(3/4)(3/(2 pi))^(2/3) e^2 Z^(4/3)/R_s, R_s = d (3A/(4 pi sqrt2))^(1/3), added to E_C;
  B12 both;
  M0, M2  B0, B2 with every cell cap = min of its vertex caps (addendum 2);
  JL, JM  B2 with inter-quartet edge shares x J(4,4)/J(1,1), lowest-spin / Markov (addendum 3);
  MO1     B2 with the min cap and O1's octahedral weight (addendum 4);
  O1-O3   B2 with w_oct = n_eff(j) w_tet, the octahedral Turaev-Viro weight at edge label j (addendum 3).
All other terms are held. The producer's witness is never written. Nothing is fitted: g_v, g_s, kappa and the G3 fits
are diagnostics of the residual against AME2020 and feed nothing back.
Usage: bulk_arms.py C0|B0|B1|B2|B12|M0|M2|JL|JM|O1|O2|O3|MO1   (C0 = production ball Coulomb, for the G4/G5 diagnostics)
"""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
from pathlib import Path


HERE = Path(__file__).resolve().parent
COMP = HERE.parents[1]
NUC = COMP / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
sys.path.insert(0, str(HERE.parent / "coulomb_fcc_site_radii"))
arm = sys.argv[1]
ARMS3 = ("JL", "JM", "O1", "O2", "O3", "MO1")
assert arm in ("C0", "B0", "B1", "B2", "B12", "M0", "M2") + ARMS3, arm
SITE = arm != "C0"
USE_RHO = arm in ("B1", "B12")
USE_EX = arm in ("B2", "B12", "M2") + ARMS3
MINCAP = arm in ("M0", "M2", "MO1")
# Addendum 3. Junction ratios J(4,4)/J(1,1) and octahedral n_eff, read from the 2026-12-05 witnesses.
_PR = HERE.parent
_JT = json.loads((_PR / "quartet_junction_weight" / "junction-transfer-table.witness.json").read_text())
_JM = json.loads((_PR / "quartet_junction_weight" / "junction-transfer-markov.witness.json").read_text())
_OT = json.loads((_PR / "octahedral_tv_weight" / "octahedral-tv.witness.json").read_text())
JR = {"JL": _JT["result"]["J_over_b"]["4,4"], "JM": _JM["result"]["J_over_J11_equals_over_b_pair"]["4,4"]}.get(arm)
NEFF = {f"O{u['j']}": u["n_eff_full"] for u in _OT["uniform"]}.get("O1" if arm == "MO1" else arm)

import mpmath as mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()  # before any module-level mpf (import-time dps ratchet)
import sitesum as S  # noqa: E402

_SS = S.SiteSum(340)
_D = S.spacings(_SS.C)["D2"]
_A = S.spreads(_SS.C)["Y_half"]
_E2 = _SS.C["aq"] * _SS.C["hbar_c"]
_EX_C = mp.mpf(3) / 4 * (mp.mpf(3) / (2 * mp.pi)) ** (mp.mpf(2) / 3)
AKIN_SCALE = (16 * mp.sqrt(2) / 27) ** (mp.mpf(2) / 3)


def r_s(a):
    """Radius of the uniform ball holding A sites at the site density sqrt2/d^3, fm."""
    return _D * mp.cbrt(3 * mp.mpf(a) / (4 * mp.pi * mp.sqrt(2)))


def e_x(z, a):
    if z < 2:
        return mp.mpf(0)
    return -_EX_C * _E2 * mp.mpf(z) ** (mp.mpf(4) / 3) / r_s(a)


def _site_ec(z, a):
    if a > 340:
        raise ValueError(f"A = {a} beyond the site table")
    v = mp.mpf(_SS.E_C(z, a, _D, _A))
    return v + e_x(z, a) if USE_EX else v


src = PROD.read_text(encoding="utf-8")
yuk = ("    def ec_single_yukawa(z_i: int, a_i: int, r0_fm: mp.mpf) -> mp.mpf:\n"
       "        if z_i < 2 or a_i < 1:\n            return zero\n")
akin = "    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * ((m_pi ** 2) / m_p_pred)\n"
edits = [
    ("            bmap[(zi, ni)] = (\n                am * a_vol_tfcg",
     "            if arm_name.startswith('arm_4'):\n"
     "                _H.setdefault('terms', {})[(zi, ni)] = (ec_val, e_sym_val)\n"
     "                _H.setdefault('shd', {})[(zi, ni)] = (sh_d, db_def, dpair)\n"
     "            bmap[(zi, ni)] = (\n                am * a_vol_tfcg"),
    ("        arms_out[arm_name] = {\n",
     "        if arm_name.startswith('arm_4'):\n            _H['bmap'] = dict(bmap)\n        arms_out[arm_name] = {\n"),
    ("            wkb = froman_prolate_wkb_half_life(\n", "            wkb = _wkb_or_nan(\n"),
    ("    out_path = wb.save()", "    _H['arms'] = clean_arms_out\n    out_path = '(not saved)'"),
    ('if __name__ == "__main__":\n    raise SystemExit(main())', ""),
    ("    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n",
     "    a_surf_tfcg = -(nk_sh * suy_t - su_sh * sy_t) / det_sh\n    _H['a_vol'] = a_vol_tfcg\n    _H['a_surf'] = a_surf_tfcg\n"),
]
if SITE:
    edits.append((yuk, yuk + "        return _SITE(z_i, a_i)\n"))
if JR is not None:
    anchor = "            for e in comp[\"edges\"]\n        }\n        p_tfcg = precompute_incident_star_polynomials("
    assert src.count(anchor) == 1, "junction anchor"
    src = src.replace(anchor, anchor.replace("        p_tfcg =", "        sh_tfcg = {e_j: (s_j * _JR if _inter(comp['pts'][e_j[0]], comp['pts'][e_j[1]]) else s_j) "
                                               "for e_j, s_j in sh_tfcg.items()}\n        p_tfcg ="), 1)
if NEFF is not None:
    edits.append(("    w_oct = b_pair * (rho_q1 ** 4)\n", "    w_oct = b_pair * (rho_q1 ** 4)\n    w_oct = _NEFF * w_tet\n"))
if USE_RHO:
    edits.append((akin, akin + "    a_kin_fcc = a_kin_fcc * _AKIN_SCALE\n    _H['a_kin_fcc'] = a_kin_fcc\n"))
for a, b in edits:
    assert src.count(a) == 1, a
    src = src.replace(a, b, 1)
sys.path[:0] = [str(NUC), str(COMP)]

if MINCAP:
    # Arm M (addendum 2): cell cap = min of the vertex caps, in place of their geometric mean.
    import unified_bstarstar_joint_probe as U
    usrc = Path(U.__file__).read_text(encoding="utf-8")
    old = "    def cap_root(k_arity: int, idxs: tuple[int, ...]) -> mp.mpf:\n        den = 1\n"
    assert usrc.count(old) == 1
    usrc = usrc.replace(old, old.replace("        den = 1\n", "        return min(mp.mpf(CAP_PORTS) / mp.mpf(eff[ix]) for ix in idxs)\n"), 1)
    exec(compile(usrc, U.__file__, "exec"), U.__dict__)


def _wkb_or_nan(*a):
    from radial_star_qalpha_and_prolate_wkb_probe import froman_prolate_wkb_half_life as _f
    try:
        return _f(*a)
    except TypeError:
        return {"T_half_prolate_s": mp.nan}


g = {"_wkb_or_nan": _wkb_or_nan, "__name__": "bulk_terms_probe", "__file__": str(PROD), "_H": {},
     "_SITE": _site_ec, "_AKIN_SCALE": AKIN_SCALE,
     "_JR": mp.mpf(JR) if JR is not None else None, "_NEFF": mp.mpf(NEFF) if NEFF is not None else None,
     "_inter": lambda p, r: tuple(c // 2 for c in p) != tuple(c // 2 for c in r)}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
# Only the two inputs addendum J reads are written (the isobar refit and residual-shape
# diagnostics of the original bulk_arms.py are left out here).
out = {"arm": arm,
       "B_model_MeV_by_Z_N": {f"{z},{n}": float(b) for (z, n), b in sorted(H["bmap"].items())},
       "shell_def_pair_by_Z_N": {f"{z},{n}": [float(x) for x in v] for (z, n), v in sorted(H["shd"].items())}}
(Path("/tmp/bulk") / f"arm-{arm}-terms.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
