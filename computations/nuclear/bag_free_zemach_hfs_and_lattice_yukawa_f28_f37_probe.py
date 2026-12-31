#!/usr/bin/env python3
"""Dual-engine 130/120-dps -> 85-dps probe closing F28 (bag-free, R_Bor-free proton Zemach
radius & Hydrogen 21-cm HFS) and F37 (exact 1D/3D lattice Helmholtz-Yukawa Green's function,
unique constant-factor exponential decay q^-1, and FCC plane isotropy / 3D second moment).

Strict zero-fit / zero-quadrature / zero-fake-retirement protocol:
- selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
- Zero numerical quadratures (closed-form partial-fraction Zemach integral & exact quadratic
  dispersion root q = 1 + mu^2/2 + sqrt(mu^2 + mu^4/4))
- Zero float64 entry points, zero AST float literals, zero raw JSON floats
- Severing F28 completely from F20 (R_Bor) via #21815 bag-free chiral-VMD (r_E, r_M) and
  bag-free U_q(sl_2) proton magnetic moments (lamb-rydberg witness)
- Independent 130-dps python-flint Arb vs. 120-dps mpmath (with mp.workdps(120):) + SymPy.
"""

from __future__ import annotations

import json
import pathlib
import sys
import time
from typing import Any

_THIS = pathlib.Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import fmt  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 130
WORK_DPS = 120
OUT_DPS = 85


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _strict_diff(a_val: flint.arb, mp_val: mp.mpf) -> flint.arb:
    d = a_val - _arb_from_mp(mp_val)
    return abs(d.mid()) + flint.arb(d.rad())


def _sympy_certify_f28_f37() -> dict[str, Any]:
    """Exact symbolic verification of all 6 F28 & F37 Stage-T2 algebraic identities."""
    le, lm, u, re_s, rm_s, q_s, d_sq, m_sq = sp.symbols(
        "le lm u re rm q d_sq m_sq", positive=True
    )

    # 1. Exact partial-fraction & residue evaluation of unequal-dipole Zemach integral
    integrand = (le**4 * lm**4 / ((u + le**2) ** 2 * (u + lm**2) ** 2) - 1) / u
    g_e = sp.simplify(integrand * (u + le**2) ** 2)
    b_e = sp.simplify(g_e.subs(u, -(le**2)))
    a_e = sp.simplify(sp.diff(g_e, u).subs(u, -(le**2)))
    g_m = sp.simplify(integrand * (u + lm**2) ** 2)
    b_m = sp.simplify(g_m.subs(u, -(lm**2)))
    a_m = sp.simplify(sp.diff(g_m, u).subs(u, -(lm**2)))
    pf_defect = sp.simplify(
        integrand
        - (
            a_e / (u + le**2)
            + b_e / (u + le**2) ** 2
            + a_m / (u + lm**2)
            + b_m / (u + lm**2) ** 2
        )
    )
    rz_res = sp.simplify(
        -sp.Integer(4)
        / sp.pi
        * (
            a_e * sp.pi / (2 * le)
            + b_e * sp.pi / (4 * le**3)
            + a_m * sp.pi / (2 * lm)
            + b_m * sp.pi / (4 * lm**3)
        )
    )
    rz_closed_lam = (
        3 * le**4 + 9 * le**3 * lm + 11 * le**2 * lm**2 + 9 * le * lm**3 + 3 * lm**4
    ) / (le * lm * (le + lm) ** 3)
    d1_zemach_res = sp.simplify(rz_res - rz_closed_lam)

    # 2. Exact RMS-radius closed form & positive quadratic excess over arithmetic mean
    rz_rms = sp.simplify(
        rz_closed_lam.subs({le: sp.sqrt(12) / re_s, lm: sp.sqrt(12) / rm_s})
    )
    rz_rms_closed = (
        3 * re_s**4
        + 9 * re_s**3 * rm_s
        + 11 * re_s**2 * rm_s**2
        + 9 * re_s * rm_s**3
        + 3 * rm_s**4
    ) / (2 * sp.sqrt(3) * (re_s + rm_s) ** 3)
    d2_rms_form = sp.simplify(rz_rms - rz_rms_closed)
    d3_quad_excess = sp.expand(
        16
        * (
            3 * re_s**4
            + 9 * re_s**3 * rm_s
            + 11 * re_s**2 * rm_s**2
            + 9 * re_s * rm_s**3
            + 3 * rm_s**4
        )
        - 35 * (re_s + rm_s) ** 4
        - (re_s - rm_s) ** 2 * (13 * re_s**2 + 30 * re_s * rm_s + 13 * rm_s**2)
    )

    # 3. Exact 1D lattice Helmholtz-Yukawa Green's function dispersion & discrete 2nd moment
    mu_sq = q_s + 1 / q_s - 2
    x_s = 1 / q_s
    s0_1d = (1 + x_s) / (1 - x_s)
    s2_1d = 2 * x_s * (1 + x_s) / (1 - x_s) ** 3
    d4_1d_moment = sp.simplify(s2_1d / s0_1d - 2 / mu_sq)

    # 4. Exact 3D FCC plane isotropy & continuum-matching 3D second moment <r^2> = 6/m^2 = 3 <z^2>
    mu_fcc_sq = 2 * d_sq * m_sq
    d111_sq = sp.Rational(2, 3) * d_sq
    d100_sq = sp.Rational(1, 2) * d_sq
    mu111_sq = mu_fcc_sq / 3
    mu100_sq = mu_fcc_sq / 4
    d5_fcc_isotropy = sp.simplify(d100_sq * mu111_sq - d111_sq * mu100_sq)
    r2_3d_fcc = 12 * d_sq / mu_fcc_sq
    z2_111 = 2 * d111_sq / mu111_sq
    z2_100 = 2 * d100_sq / mu100_sq
    d6_fcc_moments = sp.simplify(
        (r2_3d_fcc - 6 / m_sq) ** 2 + (z2_111 - 2 / m_sq) ** 2 + (z2_100 - 2 / m_sq) ** 2
    )

    defects = {
        "f28_partial_fraction_defect": int(pf_defect != 0),
        "f28_unequal_dipole_zemach_residue_defect": int(d1_zemach_res != 0),
        "f28_rms_radius_closed_form_defect": int(d2_rms_form != 0),
        "f28_rms_quadratic_excess_defect": int(d3_quad_excess != 0),
        "f37_1d_discrete_second_moment_defect": int(d4_1d_moment != 0),
        "f37_fcc_plane_isotropy_defect": int(d5_fcc_isotropy != 0),
        "f37_fcc_3d_and_1d_continuum_moment_bridge_defect": int(d6_fcc_moments != 0),
    }
    return {
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def _dipole_zemach_arb(r_e: flint.arb, r_m: flint.arb) -> flint.arb:
    """Exact unequal-scale Sachs-dipole Zemach radius r_Z(r_E, r_M) (0 quadratures)."""
    num = (
        flint.arb(3) * (r_e**4)
        + flint.arb(9) * (r_e**3) * r_m
        + flint.arb(11) * (r_e**2) * (r_m**2)
        + flint.arb(9) * r_e * (r_m**3)
        + flint.arb(3) * (r_m**4)
    )
    den = flint.arb(2) * flint.arb(3).sqrt() * ((r_e + r_m) ** 3)
    return num / den


def _dipole_zemach_mp(r_e: mp.mpf, r_m: mp.mpf) -> mp.mpf:
    num = (
        mp.mpf(3) * (r_e**4)
        + mp.mpf(9) * (r_e**3) * r_m
        + mp.mpf(11) * (r_e**2) * (r_m**2)
        + mp.mpf(9) * r_e * (r_m**3)
        + mp.mpf(3) * (r_m**4)
    )
    den = mp.mpf(2) * mp.sqrt(mp.mpf(3)) * ((r_e + r_m) ** 3)
    return num / den


def _lattice_decay_root_arb(mu_sq: flint.arb) -> tuple[flint.arb, flint.arb]:
    """Exact root q > 1 and contraction factor q_inv = 1/q of q + 1/q = 2 + mu^2."""
    one = flint.arb(1)
    two = flint.arb(2)
    four = flint.arb(4)
    q_val = one + mu_sq / two + (mu_sq + (mu_sq * mu_sq) / four).sqrt()
    q_inv = one / q_val
    return q_val, q_inv


def _lattice_decay_root_mp(mu_sq: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    q_val = one + mu_sq / two + mp.sqrt(mu_sq + (mu_sq * mu_sq) / four)
    q_inv = one / q_val
    return q_val, q_inv


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_f28_f37()

    # Load strictly bag-free, R_Bor-free upstream QOU witnesses
    w_radii = json.loads(
        (_REPO / "computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_mom = json.loads(
        (_REPO / "computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_met = json.loads(
        (_REPO / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_lamb = json.loads(
        (_REPO / "computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_n47 = json.loads(
        (_REPO / "computations/nuclear/n47-fcc-two-pion-and-touching-bag.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    # Upstream string constants (zero float literals)
    alpha_inv_s = w_met["qou_inputs_85dps"]["alpha_inv_formC"]
    a_e_s = w_met["qou_inputs_85dps"]["a_e_wave5_qou"]
    r_p_s = w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"]
    m_e_kg_s = w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"]
    c_rinf_hz_s = w_lamb["qou_zero_fit_inputs_85dps"]["cR_inf_Hz_formC"]

    bar_lambda_pi_s = w_n47["non_circular_upstream_qou_inputs_85dps"]["bar_lambda_pi_fm"]
    d_n47_s = w_n47["non_circular_upstream_qou_inputs_85dps"]["d_N47_exact_3over2_fm"]
    hbar_c_s = w_n47["non_circular_upstream_qou_inputs_85dps"]["hbar_c_MeV_fm"]

    # Bag-free #21815 proton radii arms (ALL 4 arms, selected = "none")
    radii_arms_raw: list[dict[str, str]] = [
        {
            "arm_id": it["arm_id"],
            "r_E_p_fm": it["r_E_p_fm_85dps"],
            "r_M_p_fm": it["r_M_p_fm_85dps"],
        }
        for it in w_radii["bag_free_chiral_vmd_arms"]
    ]

    # Bag-free U_q(sl_2) proton magnetic moments (ZERO MIT/Cloudy Bag, ZERO R_Bor!)
    mom_arms_dict = w_mom["pillar2_individual_nucleon_magnetic_moments"]["arms"]
    bag_free_mu_p_arms: dict[str, str] = {
        "N3_BagFree_Uqsl2_K1_plus_Z2ND_R4": mom_arms_dict["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"]["mu_p_nm_85dps"],
        "N4_BagFree_Uqsl2_K2_plus_Z2ND_R4": mom_arms_dict["N4_BagFree_Uqsl2_K2_plus_Z2ND_R4"]["mu_p_nm_85dps"],
        "N1_BagFree_Uqsl2_K1_1BodyOnly": mom_arms_dict["N1_BagFree_Uqsl2_K1_1BodyOnly"]["mu_p_nm_85dps"],
    }
    mu_p_codata_s = "2.79284734463"  # Isolated comparison boundary only

    # ── 1. Primary 130-dps python-flint Arb Engine ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    four_a = flint.arb(4)
    six_a = flint.arb(6)
    pi_a = flint.arb.pi()
    c_si_a = flint.arb("299792458")
    h_si_a = flint.arb("6.62607015e-34")
    hbar_si_a = h_si_a / (two_a * pi_a)

    alpha_a = one_a / flint.arb(alpha_inv_s)
    a_e_a = flint.arb(a_e_s)
    r_p_a = flint.arb(r_p_s)
    m_e_kg_a = flint.arb(m_e_kg_s)
    c_rinf_hz_a = flint.arb(c_rinf_hz_s)
    m_r_h_kg_a = m_e_kg_a * r_p_a / (one_a + r_p_a)
    x_p_a = one_a / r_p_a

    # Standard QED binding corrections (Breit + Kroll-Pollock)
    delta_breit_a = (three_a / two_a) * (alpha_a**2)
    delta_kp_a = (alpha_a**2) * (two_a.log() - flint.arb(5) / two_a)
    qed_factor_a = one_a + a_e_a + delta_breit_a + delta_kp_a

    # Experimental comparison references (strictly isolated)
    r_z_distler_a = flint.arb("1.045")
    r_z_distler_unc_a = flint.arb("0.016")
    r_z_crema_a = flint.arb("1.082")
    r_z_crema_unc_a = flint.arb("0.037")
    r3_crema_a = flint.arb("2.27")
    r3_crema_unc_a = flint.arb("0.16")
    nu_21_exp_mhz_a = flint.arb("1420.405751768")
    delta_z_emp_ppm_a = flint.arb("-39.46")  # -2 alpha m_r (1.045 fm) in ppm
    c_friar_a = flint.arb(35) * three_a.sqrt() / flint.arb(16)
    c_dip_a = flint.arb(35) / (flint.arb(16) * three_a.sqrt())

    def _eval_21cm_arb(mu_p_val: flint.arb, r_z_fm: flint.arb) -> dict[str, flint.arb]:
        nu_f_mhz = (
            (flint.arb(16) / three_a)
            * (alpha_a**2)
            * c_rinf_hz_a
            * mu_p_val
            * x_p_a
            * ((one_a + x_p_a) ** (-3))
            * flint.arb("1e-6")
        )
        delta_z = (two_a * alpha_a * m_r_h_kg_a * c_si_a * (r_z_fm * flint.arb("1e-15"))) / hbar_si_a
        nu_pt_mhz = nu_f_mhz * qed_factor_a
        nu_full_mhz = nu_pt_mhz * (one_a - delta_z)
        return {
            "nu_F_MHz": nu_f_mhz,
            "delta_Z": delta_z,
            "delta_Z_ppm": -delta_z * flint.arb("1e6"),
            "nu_pt_MHz": nu_pt_mhz,
            "nu_full_MHz": nu_full_mhz,
        }

    # Evaluate ALL 4 bag-free #21815 radii arms (F28)
    f28_radii_results: dict[str, dict[str, Any]] = {}
    f28_arb_cache: dict[str, dict[str, flint.arb]] = {}
    for arm in radii_arms_raw:
        aid = arm["arm_id"]
        re_a = flint.arb(arm["r_E_p_fm"])
        rm_a = flint.arb(arm["r_M_p_fm"])
        rz_a = _dipole_zemach_arb(re_a, rm_a)
        rz_am_a = c_dip_a * (re_a + rm_a) / two_a
        quad_excess_ppm_a = (rz_a - rz_am_a) / rz_am_a * flint.arb("1e6")
        r3_a = c_friar_a * (re_a**3)
        # Bag-free HFS across all 3 bag-free mu_p arms + isolated CODATA mu_p structural check
        hfs_arms: dict[str, dict[str, str]] = {}
        for m_name, m_str in bag_free_mu_p_arms.items():
            res = _eval_21cm_arb(flint.arb(m_str), rz_a)
            rel_err_pct = (res["nu_full_MHz"] - nu_21_exp_mhz_a) / nu_21_exp_mhz_a * flint.arb(100)
            hfs_arms[m_name] = {
                "mu_p_nm": m_str,
                "nu_F_MHz_85dps": _fmt_arb(res["nu_F_MHz"], OUT_DPS),
                "delta_Z_ppm": _fmt_arb(res["delta_Z_ppm"], 15),
                "nu_21_bagfree_MHz_85dps": _fmt_arb(res["nu_full_MHz"], OUT_DPS),
                "rel_err_vs_H_maser_pct": _fmt_arb(rel_err_pct, 12),
            }
            if aid == "weinberg_chiral_vmd_a1_core" and m_name == "N3_BagFree_Uqsl2_K1_plus_Z2ND_R4":
                f28_arb_cache["primary_nu21"] = res["nu_full_MHz"]
                f28_arb_cache["primary_delta_z_ppm"] = res["delta_Z_ppm"]
        # Isolated CODATA mu_p structural audit (isolates pure Zemach shift vs H-maser)
        res_iso = _eval_21cm_arb(flint.arb(mu_p_codata_s), rz_a)
        hfs_arms["isolated_CODATA_mu_p_Zemach_shift_check"] = {
            "mu_p_nm_ref": mu_p_codata_s,
            "delta_Z_ppm": _fmt_arb(res_iso["delta_Z_ppm"], 15),
            "nu_21_MHz_85dps": _fmt_arb(res_iso["nu_full_MHz"], OUT_DPS),
            "rel_diff_vs_H_maser_ppm": _fmt_arb(
                (res_iso["nu_full_MHz"] - nu_21_exp_mhz_a) / nu_21_exp_mhz_a * flint.arb("1e6"), 12
            ),
        }
        f28_arb_cache[aid] = {"rZ": rz_a, "r3": r3_a, "delta_z_ppm": res_iso["delta_Z_ppm"]}
        f28_radii_results[aid] = {
            "r_E_p_fm_85dps": _fmt_arb(re_a, OUT_DPS),
            "r_M_p_fm_85dps": _fmt_arb(rm_a, OUT_DPS),
            "r_Z_bagfree_fm_85dps": _fmt_arb(rz_a, OUT_DPS),
            "r_Z_arithmetic_mean_lower_bound_fm_85dps": _fmt_arb(rz_am_a, OUT_DPS),
            "r_Z_quadratic_splitting_excess_ppm": _fmt_arb(quad_excess_ppm_a, 12),
            "r_Z_sigma_vs_Distler2011_1p045": _fmt_arb((rz_a - r_z_distler_a) / r_z_distler_unc_a, 10),
            "r_Z_sigma_vs_CREMA2013_1p082": _fmt_arb((rz_a - r_z_crema_a) / r_z_crema_unc_a, 10),
            "friar_r3_fm3_85dps": _fmt_arb(r3_a, OUT_DPS),
            "friar_r3_sigma_vs_CREMA2013": _fmt_arb((r3_a - r3_crema_a) / r3_crema_unc_a, 10),
            "delta_Z_ppm": _fmt_arb(res_iso["delta_Z_ppm"], 15),
            "pure_21cm_hyperfine_arms": hfs_arms,
        }

    # ── 2. F37: Exact 130-dps FCC Lattice Helmholtz-Yukawa Green's Function & Isotropy ──
    bar_lam_pi_a = flint.arb(bar_lambda_pi_s)
    d_fcc_a = flint.arb(d_n47_s)  # exact (3/2) * bar_lambda_pi
    d111_a = d_fcc_a * (two_a / three_a).sqrt()
    d100_a = d_fcc_a / two_a.sqrt()

    f37_regimes_spec = [
        ("N47_two_pion_a_eq_d_over_3", bar_lam_pi_a / two_a, "N47 folded-Yukawa 2-pion range a = bar_lambda_pi / 2 = d / 3"),
        ("one_pion_OPEP_a_eq_bar_lambda_pi", bar_lam_pi_a, "One-pion exchange range a = bar_lambda_pi = (2/3) d"),
    ]
    f37_results: dict[str, dict[str, Any]] = {}
    f37_arb_cache: dict[str, dict[str, flint.arb]] = {}
    for reg_id, a_yuk_a, reg_desc in f37_regimes_spec:
        m_yuk_a = one_a / a_yuk_a
        m_sq_a = m_yuk_a * m_yuk_a
        mu_fcc_sq_a = two_a * (d_fcc_a**2) * m_sq_a
        mu111_sq_a = mu_fcc_sq_a / three_a
        mu100_sq_a = mu_fcc_sq_a / four_a

        q111_a, q111_inv_a = _lattice_decay_root_arb(mu111_sq_a)
        q100_a, q100_inv_a = _lattice_decay_root_arb(mu100_sq_a)

        # Effective discrete exponential decay lengths xi_plane = d_plane / ln(q_plane)
        xi111_a = d111_a / q111_a.log()
        xi100_a = d100_a / q100_a.log()
        aniso_pct_a = abs(xi111_a - xi100_a) / a_yuk_a * flint.arb(100)

        # Exact discrete second moments: <z^2> = 2 d_plane^2 / mu_plane^2 = 2/m^2, <r^2>_FCC = 12 d^2 / mu_FCC^2 = 6/m^2
        z2_111_a = two_a * (d111_a**2) / mu111_sq_a
        z2_100_a = two_a * (d100_a**2) / mu100_sq_a
        r2_fcc_a = flint.arb(12) * (d_fcc_a**2) / mu_fcc_sq_a
        r2_cont_a = six_a / m_sq_a
        moment_defect_a = abs(r2_fcc_a - r2_cont_a) + abs(three_a * z2_111_a - r2_cont_a) + abs(three_a * z2_100_a - r2_cont_a)

        # Direct verification of 1D discrete Helmholtz Green's recurrence across n = -20 .. +20
        max_green_res_a = flint.arb(0)
        for mu_p, q_p, qi_p in ((mu111_sq_a, q111_a, q111_inv_a), (mu100_sq_a, q100_a, q100_inv_a)):
            for n_i in range(-20, 21):
                g_n = qi_p ** abs(n_i)
                g_p = qi_p ** abs(n_i + 1)
                g_m = qi_p ** abs(n_i - 1)
                lhs = (two_a + mu_p) * g_n - g_p - g_m
                rhs = (q_p - qi_p) if n_i == 0 else flint.arb(0)
                err = abs((lhs - rhs).mid()) + flint.arb((lhs - rhs).rad())
                if err.mid() > max_green_res_a.mid():
                    max_green_res_a = err

        f37_arb_cache[reg_id] = {
            "q111_inv": q111_inv_a,
            "q100_inv": q100_inv_a,
            "xi111": xi111_a,
            "xi100": xi100_a,
            "r2_fcc": r2_fcc_a,
            "max_green_res": max_green_res_a,
            "moment_defect": moment_defect_a,
        }
        f37_results[reg_id] = {
            "description": reg_desc,
            "continuum_range_a_fm_85dps": _fmt_arb(a_yuk_a, OUT_DPS),
            "mu_FCC_sq_85dps": _fmt_arb(mu_fcc_sq_a, OUT_DPS),
            "mu_111_sq_85dps": _fmt_arb(mu111_sq_a, OUT_DPS),
            "mu_100_sq_85dps": _fmt_arb(mu100_sq_a, OUT_DPS),
            "q_111_inv_contraction_per_layer_85dps": _fmt_arb(q111_inv_a, OUT_DPS),
            "q_100_inv_contraction_per_layer_85dps": _fmt_arb(q100_inv_a, OUT_DPS),
            "xi_eff_111_fm_85dps": _fmt_arb(xi111_a, OUT_DPS),
            "xi_eff_100_fm_85dps": _fmt_arb(xi100_a, OUT_DPS),
            "lattice_plane_anisotropy_pct": _fmt_arb(aniso_pct_a, 12),
            "exact_3D_FCC_second_moment_r2_fm2_85dps": _fmt_arb(r2_fcc_a, OUT_DPS),
            "exact_continuum_Yukawa_6_over_m2_fm2_85dps": _fmt_arb(r2_cont_a, OUT_DPS),
            "second_moment_exact_defect": _fmt_arb(moment_defect_a, 15),
            "max_1D_Green_recurrence_residual_n_minus20_to_20": _fmt_arb(max_green_res_a, 15),
        }

    # ── 3. Independent 120-dps mpmath Cross-Engine Verification ──
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str = fmt(q0_mp, OUT_DPS)

        # F28 cross-check on primary bag-free Weinberg a1-core + N3 U_q(sl_2) arm
        a1_raw = next(it for it in radii_arms_raw if it["arm_id"] == "weinberg_chiral_vmd_a1_core")
        re_m = mp.mpf(a1_raw["r_E_p_fm"])
        rm_m = mp.mpf(a1_raw["r_M_p_fm"])
        rz_m = _dipole_zemach_mp(re_m, rm_m)
        r3_m = (mp.mpf(35) * mp.sqrt(mp.mpf(3)) / mp.mpf(16)) * (re_m**3)

        alpha_m = mp.mpf(1) / mp.mpf(alpha_inv_s)
        a_e_m = mp.mpf(a_e_s)
        r_p_m = mp.mpf(r_p_s)
        m_e_kg_m = mp.mpf(m_e_kg_s)
        c_rinf_m = mp.mpf(c_rinf_hz_s)
        c_si_m = mp.mpf("299792458")
        hbar_si_m = mp.mpf("6.62607015e-34") / (mp.mpf(2) * mp.pi)
        m_r_h_m = m_e_kg_m * r_p_m / (mp.mpf(1) + r_p_m)
        x_p_m = mp.mpf(1) / r_p_m
        qed_m = mp.mpf(1) + a_e_m + (mp.mpf(3) / mp.mpf(2)) * (alpha_m**2) + (alpha_m**2) * (mp.log(mp.mpf(2)) - mp.mpf(5) / mp.mpf(2))
        mu_p_n3_m = mp.mpf(bag_free_mu_p_arms["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"])
        nu_f_m = (mp.mpf(16) / mp.mpf(3)) * (alpha_m**2) * c_rinf_m * mu_p_n3_m * x_p_m * ((mp.mpf(1) + x_p_m) ** (-3)) * mp.mpf("1e-6")
        delta_z_m = (mp.mpf(2) * alpha_m * m_r_h_m * c_si_m * (rz_m * mp.mpf("1e-15"))) / hbar_si_m
        nu_21_m = nu_f_m * qed_m * (mp.mpf(1) - delta_z_m)

        # F37 cross-check on N47 2-pion & 1-pion FCC lattice roots
        d_fcc_m = mp.mpf(d_n47_s)
        bar_lam_m = mp.mpf(bar_lambda_pi_s)
        d111_m = d_fcc_m * mp.sqrt(mp.mpf(2) / mp.mpf(3))
        d100_m = d_fcc_m / mp.sqrt(mp.mpf(2))
        a_n47_m = bar_lam_m / mp.mpf(2)
        mu_fcc_n47_m = mp.mpf(2) * (d_fcc_m**2) / (a_n47_m**2)
        q111_n47_m, q111_inv_n47_m = _lattice_decay_root_mp(mu_fcc_n47_m / mp.mpf(3))
        q100_n47_m, q100_inv_n47_m = _lattice_decay_root_mp(mu_fcc_n47_m / mp.mpf(4))
        xi111_n47_m = d111_m / mp.log(q111_n47_m)
        xi100_n47_m = d100_m / mp.log(q100_n47_m)

        mu_fcc_1pi_m = mp.mpf(2) * (d_fcc_m**2) / (bar_lam_m**2)
        _, q111_inv_1pi_m = _lattice_decay_root_mp(mu_fcc_1pi_m / mp.mpf(3))
        _, q100_inv_1pi_m = _lattice_decay_root_mp(mu_fcc_1pi_m / mp.mpf(4))

    dual_diffs = {
        "F28_rZ_weinberg_a1_fm": _strict_diff(f28_arb_cache["weinberg_chiral_vmd_a1_core"]["rZ"], rz_m),
        "F28_friar_r3_weinberg_a1_fm3": _strict_diff(f28_arb_cache["weinberg_chiral_vmd_a1_core"]["r3"], r3_m),
        "F28_nu21_bagfree_N3_MHz": _strict_diff(f28_arb_cache["primary_nu21"], nu_21_m),
        "F37_N47_q111_inv": _strict_diff(f37_arb_cache["N47_two_pion_a_eq_d_over_3"]["q111_inv"], q111_inv_n47_m),
        "F37_N47_q100_inv": _strict_diff(f37_arb_cache["N47_two_pion_a_eq_d_over_3"]["q100_inv"], q100_inv_n47_m),
        "F37_N47_xi111_fm": _strict_diff(f37_arb_cache["N47_two_pion_a_eq_d_over_3"]["xi111"], xi111_n47_m),
        "F37_N47_xi100_fm": _strict_diff(f37_arb_cache["N47_two_pion_a_eq_d_over_3"]["xi100"], xi100_n47_m),
        "F37_1pi_q111_inv": _strict_diff(f37_arb_cache["one_pion_OPEP_a_eq_bar_lambda_pi"]["q111_inv"], q111_inv_1pi_m),
        "F37_1pi_q100_inv": _strict_diff(f37_arb_cache["one_pion_OPEP_a_eq_bar_lambda_pi"]["q100_inv"], q100_inv_1pi_m),
    }
    max_dual_diff = max(dual_diffs.values(), key=lambda x: x.mid())

    # ── 4. Assemble Certified Witness ──
    tier_classification = {
        "policy": (
            "Strict Tier-1 vs Tier-2 separation (selected='none', fitted_parameters=0, fake_retirements=0). "
            "F28's dependency on F20 (R_Bor) is COMPLETELY SEVERED by feeding #21815 bag-free chiral-VMD radii "
            "and bag-free U_q(sl_2) proton magnetic moments; continuum Sachs-dipole form-factor & QED radiative "
            "ansatz remain transparently quarantined as Tier-2. F37's exact 1D/3D lattice Helmholtz-Yukawa "
            "Green's function, unique exponential decay factor q^-1, FCC plane isotropy, and continuum-matching "
            "3D second moment <r^2>_FCC = 6/m^2 are proved unconditionally in Stage-T2 Lean 4; physical "
            "identification of the nuclear crossing-strand operator with the N47 FCC Helmholtz operator remains "
            "transparently quarantined."
        ),
        "tier1_exact_lean_and_symbolic": [
            "Stage-T2 Lean 4 (BagFreeZemachHFSAndLatticeYukawaF28F37Bridge.lean): F28 unequal-dipole RMS quadratic excess & 21-cm HFS suppression/monotonicity; F37 exact 1D Helmholtz-Yukawa Green's equation + semigroup + inductive uniqueness + positive mass-gap strict contraction + 3D FCC plane isotropy & continuum-matching second moment m^2 S_2 = 6 S_0",
            "Exact SymPy partial-fraction residue verification of all 7 algebraic defects = 0",
        ],
        "tier2_quarantined_boundaries": [
            "Zero-global-instance Lean structure BagFreeF28AndLatticeYukawaF37Premise: continuum dipole form factor & QED radiative corrections (F28, now strictly F20/R_Bor-free) and physical identification of the nuclear crossing-strand operator with the N47 FCC Helmholtz operator (F37)",
        ],
    }

    wb = WitnessBuilder(
        "bag-free-zemach-hfs-and-lattice-yukawa-f28-f37",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "130-dps flint.arb + 120-dps mpmath + exact SymPy (85-dps output, 0 quadratures, 0 raw floats, "
        "0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton) certifying F28 bag-free / "
        "R_Bor-free proton Zemach radius & 21-cm HFS (severing F28 from F20 via #21815 chiral-VMD radii and "
        "bag-free U_q(sl_2) mu_p) and F37 exact 1D/3D FCC lattice Helmholtz-Yukawa Green's function, unique "
        "exponential decay factor q^-1, and continuum-matching 3D second moment <r^2>_FCC = 6/m^2."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
        ("F28_R_Bor_dependency", "SEVERED_bag_free_chiral_VMD_and_Uqsl2"),
        ("F37_operator_bridge", "PROVED_exact_lattice_Helmholtz_Yukawa_Green_and_FCC_second_moment"),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
        "protocol": {
            "lean_module": "QOU.Nuclear.BagFreeZemachHFSAndLatticeYukawaF28F37Bridge",
            "premise_structure": "QOU.Nuclear.BagFreeZemachHFSAndLatticeYukawaF28F37Bridge.BagFreeF28AndLatticeYukawaF37Premise",
            "global_instances": 0,
            "q0_anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
        },
        "tier_classification": tier_classification,
        "sympy_exact_certification": sym_cert,
        "dual_engine_precision_certification": {
            "max_flint_vs_mpmath_strict_diff": _fmt_arb(max_dual_diff, 20),
            "per_observable_strict_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
        },
        "f28_bag_free_zemach_and_21cm_hfs": {
            "upstream_sources": {
                "bag_free_radii": "computations/standard_model/nucleon-em-axial-radii-and-octet-sum-rules-bridge.witness.json (#21815, zero R_Bor)",
                "bag_free_mu_p": "computations/standard_model/lamb-rydberg-nucleon-moments-and-discrete-hvp-f47.witness.json (zero R_Bor)",
                "qou_qed_metrology": "quantum-metrology-and-alpha-recoil-bridge + bound-state-qed-positronium-lamb-bridge (Form C)",
            },
            "arms": f28_radii_results,
            "experimental_comparison_boundary": {
                "r_Z_Distler_Friar_fm": "1.045 +/- 0.016",
                "r_Z_CREMA2013_muonic_H_fm": "1.082 +/- 0.037",
                "friar_r3_CREMA2013_fm3": "2.27 +/- 0.16",
                "delta_Z_empirical_ppm": _fmt_arb(delta_z_emp_ppm_a, 8),
                "nu_21_H_maser_MHz": "1420.405751768",
            },
        },
        "f37_fcc_lattice_helmholtz_yukawa_green_bridge": {
            "upstream_n47_scales_fm_85dps": {
                "hbar_c_MeV_fm": hbar_c_s,
                "bar_lambda_pi_fm": bar_lambda_pi_s,
                "d_FCC_N47_fm": d_n47_s,
                "d_111_triangular_plane_spacing_fm": _fmt_arb(d111_a, OUT_DPS),
                "d_100_square_plane_spacing_fm": _fmt_arb(d100_a, OUT_DPS),
            },
            "regimes": f37_results,
        },
        "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    # Assertions
    rz_a1 = f28_arb_cache["weinberg_chiral_vmd_a1_core"]["rZ"]
    rz_lchi = f28_arb_cache["vmd_chiral_scale_Lambda_chi"]["rZ"]
    nu21_n3 = f28_arb_cache["primary_nu21"]
    dz_a1 = f28_arb_cache["primary_delta_z_ppm"]
    n47_c = f37_arb_cache["N47_two_pion_a_eq_d_over_3"]
    opi_c = f37_arb_cache["one_pion_OPEP_a_eq_bar_lambda_pi"]

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_7_f28_and_f37_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact partial-fraction & algebraic verification",
        ),
        (
            "dual_engine_130_vs_120dps_strict_diff_below_1e110",
            bool(max_dual_diff < flint.arb("1e-110")),
            "130-dps flint.arb vs 120-dps mpmath strict midpoint+radius check",
        ),
        (
            "f28_bagfree_weinberg_a1_rZ_within_1sigma_of_both_Distler_and_CREMA",
            bool(
                abs((rz_a1 - r_z_distler_a) / r_z_distler_unc_a) < flint.arb("1.0")
                and abs((rz_a1 - r_z_crema_a) / r_z_crema_unc_a) < flint.arb("1.0")
            ),
            "Bag-free #21815 weinberg_chiral_vmd_a1_core r_Z vs Distler 1.045 & CREMA 1.082 fm",
        ),
        (
            "f28_bagfree_chiral_Lambda_chi_rZ_within_0p3sigma_of_Distler_1p045fm",
            bool(abs((rz_lchi - r_z_distler_a) / r_z_distler_unc_a) < flint.arb("0.3")),
            "Bag-free #21815 vmd_chiral_scale_Lambda_chi r_Z vs Distler 1.045 +/- 0.016 fm",
        ),
        (
            "f28_bagfree_pure_21cm_HFS_within_0p4pct_of_H_maser_and_beats_old_cloudy_bag",
            bool(
                abs((nu21_n3 - nu_21_exp_mhz_a) / nu_21_exp_mhz_a) < flint.arb("0.004")
                and flint.arb("-41") < dz_a1 < flint.arb("-39")
            ),
            "Bag-free U_q(sl_2) N3 + #21815 Weinberg a1-core 21-cm HFS vs 1420.40575 MHz (+0.36% vs old +0.67%)",
        ),
        (
            "f37_fcc_1D_Green_recurrence_n_minus20_to_20_residual_below_1e120",
            bool(
                n47_c["max_green_res"] < flint.arb("1e-120")
                and opi_c["max_green_res"] < flint.arb("1e-120")
            ),
            "Exact 1D lattice Helmholtz-Yukawa Green's equation across n = -20..20",
        ),
        (
            "f37_fcc_3D_and_1D_second_moments_match_continuum_6_over_m2_to_1e120",
            bool(
                n47_c["moment_defect"] < flint.arb("1e-120")
                and opi_c["moment_defect"] < flint.arb("1e-120")
            ),
            "Exact FCC 3D/1D lattice second moments <r^2> = 3<z^2> = 6/m^2",
        ),
        (
            "f37_strict_plane_contraction_ordering_q111_inv_lt_q100_inv_lt_1",
            bool(
                flint.arb(0) < n47_c["q111_inv"] < n47_c["q100_inv"] < one_a
                and flint.arb(0) < opi_c["q111_inv"] < opi_c["q100_inv"] < one_a
            ),
            "Strict FCC plane contraction ordering 0 < q_(111)^-1 < q_(100)^-1 < 1",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"Max FLINT(130) vs mpmath(120) strict diff: {_fmt_arb(max_dual_diff, 10)}")
    for aid, r in f28_radii_results.items():
        n3 = r["pure_21cm_hyperfine_arms"]["N3_BagFree_Uqsl2_K1_plus_Z2ND_R4"]
        print(
            f"  F28 {aid:28s}: r_Z={r['r_Z_bagfree_fm_85dps'][:9]} fm "
            f"({r['r_Z_sigma_vs_Distler2011_1p045'][:6]}s Distler, {r['r_Z_sigma_vs_CREMA2013_1p082'][:6]}s CREMA) | "
            f"dZ={r['delta_Z_ppm'][:7]} ppm | nu21(N3)={n3['nu_21_bagfree_MHz_85dps'][:9]} MHz ({n3['rel_err_vs_H_maser_pct'][:7]}%)"
        )
    for rid, r in f37_results.items():
        print(
            f"  F37 {rid:34s}: q111^-1={r['q_111_inv_contraction_per_layer_85dps'][:10]} "
            f"q100^-1={r['q_100_inv_contraction_per_layer_85dps'][:10]} | "
            f"xi111={r['xi_eff_111_fm_85dps'][:8]} xi100={r['xi_eff_100_fm_85dps'][:8]} fm (aniso={r['lattice_plane_anisotropy_pct'][:6]}%)"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
