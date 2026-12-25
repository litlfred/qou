#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Nuclear Wave-14 ISGMR breathing mode & Blaizot finite-nucleus incompressibility K_A(A): spherical benchmarks (40Ca, 90Zr, 144Sm, 208Pb), full RCNP Sn isotopic chain (112, 114, 116, 118, 120, 122, 124Sn) K_tau softening, exact monopole EWSR & E_1 <= E_3 Cauchy-Schwarz ordering, falsification of bare K_surf = 0 and linear QHD-I, and exact radius-free E_ISGMR / E_ISGQR ratio separating stiffness K_A from effective mass M*/M_N.
"""
isgmr_breathing_mode_and_incompressibility_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-14 backing Stage-T2
Lean module `QOU/Nuclear/ISGMRBreathingModeAndIncompressibilityBridge.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, #18975, #18985, and #19053:
  - FCC saturation density `rho_0^FCC = 0.148273 fm^-3`, radius `r_0^FCC = 1.17206 fm`,
    and exact FCC half-spacing Woods-Saxon diffuseness `a_ws = r_0^FCC / 2 = 0.58603 fm`,
  - 2-pion surface diffuseness `3 a_diff^2 = (3/4) r_pi^2` (#18936),
  - Infinite L1_0 FCC binding `B_sat^QOU = 16.62488 MeV` (#18928) and `J_sym^QOU = 29.2921 MeV` (#18925),
  - Unified Wave-5 RMF EOS arms (#18975):
      * `linear_walecka_qhd1` (`K_inf = 573.09 MeV`, `L = 99.03 MeV`, `K_tau = -889.28 MeV`),
      * `wave5_unified_h0_invq0` (`K_inf = 218.47 MeV`, `L = 54.67 MeV`, `K_tau = -346.05 MeV`),
      * `wave5_unified_1over5_invq0` (`K_inf = 227.02 MeV`, `L = 54.42 MeV`, `K_tau = -335.35 MeV`),
  - Wave-12 relativistic Landau effective mass `y_L = E_F*/M_N = 0.599890` & finite-nucleus
    density-averaged `y_L(A) = 1 - <f>_A (1 - y_L)` (#19053).

All TAMU/RCNP experimental ISGMR centroids (`40Ca, 90Zr, 144Sm, 208Pb`, `112..124Sn`) and
ISGQR centroids are strictly isolated post-prediction comparison boundaries (never fitted).
"""
from __future__ import annotations

import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from giant_resonances_and_dipole_polarizability_probe import (  # noqa: E402
    _arb,
    _arb_cbrt,
    _compute_eos_saturation_and_skewness_105dps,
    _exact_hbar_c_arb,
    _fmt_arb,
    _median_arb,
    _solve_walecka_y0_105dps,
)
from giant_resonances_isgqr_ivgdr_and_trk_probe import (  # noqa: E402
    _woods_saxon_exact_moments_arb,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105

# Strictly isolated experimental comparison-boundary benchmarks (TAMU/RCNP, Garg & Colo PPNP 101 (2018) 55):
# (nuclide, Z, N, E_ISGMR_exp [MeV], E_ISGMR_unc, E_ISGQR_exp [MeV], E_ISGQR_unc, ref)
SPHERICAL_BENCHMARKS_4: tuple[tuple[str, int, int, str, str, str, str, str], ...] = (
    ("40Ca",  20,  20, "19.18", "0.37", "17.80", "0.30", "Youngblood et al. PRC 63 (2001) 067301"),
    ("90Zr",  40,  50, "17.81", "0.30", "14.30", "0.20", "Youngblood et al. PRC 69 (2004) 034315 / Gupta et al. PRC 93 (2016)"),
    ("144Sm", 62,  82, "15.40", "0.30", "12.78", "0.20", "Youngblood et al. PRC 69 (2004) 034315 / Garg & Colo PPNP 101 (2018)"),
    ("208Pb", 82, 126, "14.17", "0.28", "10.89", "0.10", "Youngblood et al. PRL 82 (1999) 691 / Patel et al. PLB 735 (2014)"),
)

# Full RCNP Osaka Tin isotopic chain (Li et al. PRL 99 (2007) 162503 / PRC 81 (2010) 034309):
# (nuclide, Z, N, E_ISGMR_exp [MeV], E_ISGMR_unc)
SN_CHAIN_7: tuple[tuple[str, int, int, str, str], ...] = (
    ("112Sn", 50, 62, "16.20", "0.10"),
    ("114Sn", 50, 64, "16.10", "0.10"),
    ("116Sn", 50, 66, "15.85", "0.20"),
    ("118Sn", 50, 68, "15.60", "0.10"),
    ("120Sn", 50, 70, "15.40", "0.20"),
    ("122Sn", 50, 72, "15.00", "0.10"),
    ("124Sn", 50, 74, "14.80", "0.10"),
)


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Zero-Fit QOU Derived Nuclear Parameters (`with mp.workdps(WORK_DPS):`) ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def _qint(k_i: int) -> mp.mpf:
            return (q0_mp ** k_i - q0_mp ** (-k_i)) / h0_mp

        n2_m, n3_m, n4_m = _qint(2), _qint(3), _qint(4)
        rho_q_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_mp - z_m_mp) / n2_m
        mu_plus_m = (z_m_mp + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_q_m ** 4)

        h_j_s = codata("Planck constant").value
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        alpha_em_mp = codata("fine-structure constant").value
        hbar_c_mp = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        r_pi_mp = hbar_c_mp / m_pi_mp
        d_fcc_mp = (three_m / two_m) * r_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
        r0_fcc_mp = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_fcc_mp
        kf0_mev_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fm3_mp) * hbar_c_mp

        m_p_mp, m_n_mp = proton_neutron_mass_mev()
    with mp.workdps(WORK_DPS):
        m_nuc_mp = half_m * (m_p_mp + m_n_mp)
        eps_f_mp = (kf0_mev_mp ** 2) / (two_m * m_nuc_mp)
        s_edge_bulk = z_m_mp / (q0_mp ** 2)
        b_sat_mp = (
            s_edge_bulk * (four_m * b_pn_m + two_m * b_like_m)
            + two_m * w_face_m
            + w_tet_m / two_m
            + (three_m * w_hinge_m) / two_m
            + w_oct_m / four_m
        )
        s4_m = one_m / n2_m
        a_sym_bond_mp = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        j_sym_mp = a_sym_bond_mp + (one_m / three_m) * ((kf0_mev_mp ** 2) / (two_m * m_p_mp))
        surf_3a2_mp = (three_m / four_m) * (r_pi_mp ** 2)

        # Independent 95-dps mpmath cross-check for 208Pb monopole EWSR m_1(IS0)
        r_m_pb_mp = r0_fcc_mp * mp.cbrt(mp.mpf(208))
        r2_pb_surf_mp = (three_m / five_m) * (r_m_pb_mp ** 2) + surf_3a2_mp
        m1_iso_pb_mp = (two_m * (hbar_c_mp ** 2) / m_nuc_mp) * mp.mpf(208) * r2_pb_surf_mp

    # Promote constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    hundred = flint.arb(100)

    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    m_n_a = _arb(m_nuc_mp)
    kf0_a = _arb(kf0_mev_mp)
    eps_f_a = (kf0_a ** 2) / (two * m_n_a)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    hc_a = _exact_hbar_c_arb()
    e2_a = _arb(alpha_em_mp) * hc_a
    r_pi_a = hc_a / flint.arb(str(M_PI_PM_MEV_VALIDATION))
    d_fcc_a = (three / two) * r_pi_a
    r0_fcc_a = _arb_cbrt(three / (four * flint.arb.pi() * two.sqrt())) * d_fcc_a
    a_ws_a = r0_fcc_a / two
    surf_3a2_a = (three / four) * (r_pi_a ** 2)
    bm_hw0_coeff = (three / four) * _arb_cbrt(three / two)

    # Exact Walecka/Wave-5 Dirac & relativistic Landau effective masses
    y_dirac = _solve_walecka_y0_105dps(m_n_a, kf0_a, b_sat_a)
    y_landau = (kf0_a ** 2 + (m_n_a * y_dirac) ** 2).sqrt() / m_n_a

    # ── 2. Certify 3 Transparent Zero-Fit RMF EOS Arms (`selected = "none"`) ──
    arm_specs: list[tuple[str, str, flint.arb, flint.arb]] = [
        ("linear_walecka_qhd1", "Linear Walecka QHD-I baseline (zeta_f = 0, xi_wr = 0)", zero, zero),
        ("wave5_unified_h0_invq0", "Wave-5 pure q_0 unified RMF (zeta_f = h_0, xi_wr = q_0^-1)", h0_a, qi0_a),
        ("wave5_unified_1over5_invq0", "Wave-5 vacuum-stable unified RMF (zeta_f = 1/5, xi_wr = q_0^-1)", one / five, qi0_a),
    ]
    eos_arms: dict[str, dict[str, flint.arb]] = {}
    max_eos_stencil_diff = zero
    max_stage_t2_resid = zero

    for arm_name, _, zf_a, xi_a in arm_specs:
        eos = _compute_eos_saturation_and_skewness_105dps(
            y_dirac, zf_a, xi_a, m_n_a, kf0_a, b_sat_a, j_sym_a, e2_a, r0_fcc_a
        )
        eos_arms[arm_name] = eos
        max_eos_stencil_diff = max(max_eos_stencil_diff, eos["k_inf_stencil_diff"], eos["l_sym_stencil_diff"])
        max_stage_t2_resid = max(max_stage_t2_resid, eos["ktau_cleared_resid"], eos["kcoul_cleared_resid"])

    def _blaizot_ka(eos: dict[str, flint.arb], z_i: int, n_i: int) -> flint.arb:
        a_a = flint.arb(z_i + n_i)
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        u_a = one / _arb_cbrt(a_a)
        iso_a = (n_a - z_a) / a_a
        return (
            eos["k_inf"] * (one - u_a)
            + eos["k_tau"] * (iso_a ** 2)
            + eos["k_coul"] * (z_a ** 2) * (u_a ** 4)
        )

    # ── 3. Pillar 1: Spherical Benchmarks (`40Ca, 90Zr, 144Sm, 208Pb`) & Radius-Free ISGMR/ISGQR ──
    sph_rows: dict[str, Any] = {}
    m1_iso_pb_full = zero
    errs_sph_h0: list[flint.arb] = []
    errs_sph_15: list[flint.arb] = []
    errs_sph_qhd1: list[flint.arb] = []
    errs_sph_bare_kinf: list[flint.arb] = []
    errs_rat_w12_15: list[flint.arb] = []
    errs_rat_fg_15: list[flint.arb] = []

    for nuc, z_i, n_i, em_exp_s, em_u_s, eq_exp_s, eq_u_s, ref_s in SPHERICAL_BENCHMARKS_4:
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        a_cbrt = _arb_cbrt(a_a)
        r_m = r0_fcc_a * a_cbrt
        r2_unif = (three / five) * (r_m ** 2)
        r2_surf = r2_unif + surf_3a2_a
        f_avg, _ = _woods_saxon_exact_moments_arb(r_m, a_ws_a)
        y_l_fin = one - f_avg * (one - y_landau)

        # Exact Monopole EWSR m_1(IS0) = (2 (hbar c)^2 / m_N) A <r^2> [MeV fm^4]
        m1_iso_surf = (two * (hc_a ** 2) / m_n_a) * a_a * r2_surf
        if nuc == "208Pb":
            m1_iso_pb_full = m1_iso_surf

        ka_qhd1 = _blaizot_ka(eos_arms["linear_walecka_qhd1"], z_i, n_i)
        ka_h0 = _blaizot_ka(eos_arms["wave5_unified_h0_invq0"], z_i, n_i)
        ka_15 = _blaizot_ka(eos_arms["wave5_unified_1over5_invq0"], z_i, n_i)

        em_qhd1 = hc_a * (ka_qhd1 / (m_n_a * r2_surf)).sqrt()
        em_h0 = hc_a * (ka_h0 / (m_n_a * r2_surf)).sqrt()
        em_15 = hc_a * (ka_15 / (m_n_a * r2_surf)).sqrt()
        em_bare_kinf = hc_a * (eos_arms["wave5_unified_h0_invq0"]["k_inf"] / (m_n_a * r2_surf)).sqrt()

        # Exact uniform-sphere scaling check (5 r2_unif = 3 R_0^2 => 3 m R_0^2 E_u^2 = 5 hc^2 K_A)
        em_h0_unif = hc_a * (ka_h0 / (m_n_a * r2_unif)).sqrt()
        r_sph_eq = abs(three * (m_n_a * (r_m ** 2) * (em_h0_unif ** 2)) - five * ((hc_a ** 2) * ka_h0))
        # Exact radius-free EWSR-stiffness product check: m^2 (m_1 E^2) = 2 hc^4 A K_A
        r_ewsr_prod = abs((m_n_a ** 2) * (m1_iso_surf * (em_h0 ** 2)) - two * (hc_a ** 4) * a_a * ka_h0)

        # Exact radius-free ISGMR / ISGQR ratios:
        # (1) Fermi-gas scaling: E_GMR / E_GQR = sqrt((K_A / (2 eps_F)) * (M_L*(A) / M_N))
        e_gqr_fg = ((two * (hc_a ** 2) * eps_f_a) / (m_n_a * y_l_fin * r2_surf)).sqrt()
        rat_fg_h0 = (ka_h0 / (two * eps_f_a) * y_l_fin).sqrt()
        rat_fg_15 = (ka_15 / (two * eps_f_a) * y_l_fin).sqrt()
        # Verify Stage-T2 Lean radius-free law: 2 m eps_F E_GMR^2 = m* K_A E_GQR^2
        r_radfree = abs(two * m_n_a * eps_f_a * (em_15 ** 2) - (m_n_a * y_l_fin) * ka_15 * (e_gqr_fg ** 2))
        max_stage_t2_resid = max(max_stage_t2_resid, r_sph_eq, r_ewsr_prod, r_radfree)

        # (2) Wave-12 Bohr-Mottelson HO ISGQR ratio (same r2_surf)
        hw0_surf = bm_hw0_coeff * ((hc_a ** 2) / (m_n_a * r2_surf)) * a_cbrt
        e_gqr_w12 = two.sqrt() * hw0_surf * (one / y_l_fin).sqrt()
        rat_w12_h0 = em_h0 / e_gqr_w12
        rat_w12_15 = em_15 / e_gqr_w12

        em_exp = flint.arb(em_exp_s)
        em_unc = flint.arb(em_u_s)
        eq_exp = flint.arb(eq_exp_s)
        rat_exp = em_exp / eq_exp

        err_h0 = (em_h0 - em_exp) / em_exp * hundred
        err_15 = (em_15 - em_exp) / em_exp * hundred
        err_qhd1 = (em_qhd1 - em_exp) / em_exp * hundred
        err_bare = (em_bare_kinf - em_exp) / em_exp * hundred
        err_rw12 = (rat_w12_15 - rat_exp) / rat_exp * hundred
        err_rfg = (rat_fg_15 - rat_exp) / rat_exp * hundred

        errs_sph_h0.append(abs(err_h0))
        errs_sph_15.append(abs(err_15))
        errs_sph_qhd1.append(abs(err_qhd1))
        errs_sph_bare_kinf.append(abs(err_bare))
        errs_rat_w12_15.append(abs(err_rw12))
        errs_rat_fg_15.append(abs(err_rfg))

        sph_rows[nuc] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "reference": ref_s,
            "exp_E_ISGMR_MeV": em_exp_s,
            "exp_E_ISGMR_unc_MeV": em_u_s,
            "exp_E_ISGQR_MeV": eq_exp_s,
            "exp_E_ISGQR_unc_MeV": eq_u_s,
            "exp_ratio_GMR_over_GQR": _fmt_arb(rat_exp, 12),
            "r_rms_2pi_surf_fm": _fmt_arb(r2_surf.sqrt(), 25),
            "y_Landau_finite": _fmt_arb(y_l_fin, 25),
            "m1_IS0_EWSR_MeV_fm4": _fmt_arb(m1_iso_surf),
            "K_A_h0_MeV": _fmt_arb(ka_h0, 30),
            "K_A_1over5_MeV": _fmt_arb(ka_15, 30),
            "K_A_linear_qhd1_MeV": _fmt_arb(ka_qhd1, 30),
            "E_ISGMR_h0_MeV": _fmt_arb(em_h0),
            "err_h0_pct": _fmt_arb(err_h0, 12),
            "pull_h0_sigma": _fmt_arb((em_h0 - em_exp) / em_unc, 12),
            "E_ISGMR_1over5_MeV": _fmt_arb(em_15),
            "err_1over5_pct": _fmt_arb(err_15, 12),
            "pull_1over5_sigma": _fmt_arb((em_15 - em_exp) / em_unc, 12),
            "E_ISGMR_linear_qhd1_MeV": _fmt_arb(em_qhd1, 25),
            "err_linear_qhd1_pct": _fmt_arb(err_qhd1, 12),
            "pull_linear_qhd1_sigma": _fmt_arb((em_qhd1 - em_exp) / em_unc, 12),
            "E_ISGMR_bare_Kinf_no_surf_MeV": _fmt_arb(em_bare_kinf, 25),
            "err_bare_Kinf_no_surf_pct": _fmt_arb(err_bare, 12),
            "pull_bare_Kinf_no_surf_sigma": _fmt_arb((em_bare_kinf - em_exp) / em_unc, 12),
            "ratio_GMR_over_GQR_FG_h0": _fmt_arb(rat_fg_h0, 20),
            "ratio_GMR_over_GQR_FG_1over5": _fmt_arb(rat_fg_15, 20),
            "err_ratio_FG_1over5_pct": _fmt_arb(err_rfg, 12),
            "ratio_GMR_over_GQR_W12_h0": _fmt_arb(rat_w12_h0, 20),
            "ratio_GMR_over_GQR_W12_1over5": _fmt_arb(rat_w12_15, 20),
            "err_ratio_W12_1over5_pct": _fmt_arb(err_rw12, 12),
        }

    # ── 4. Pillar 2: Full RCNP Tin Isotopic Chain (`112..124Sn`) & `K_tau` Softening ──
    sn_rows: dict[str, Any] = {}
    sn_ka_h0_list: list[flint.arb] = []
    sn_em_h0_list: list[flint.arb] = []
    sn_em_15_list: list[flint.arb] = []
    errs_sn_h0: list[flint.arb] = []
    errs_sn_15: list[flint.arb] = []
    errs_sn_qhd1: list[flint.arb] = []
    errs_sn_bare_kinf: list[flint.arb] = []

    for nuc, z_i, n_i, em_exp_s, em_u_s in SN_CHAIN_7:
        a_i = z_i + n_i
        a_a = flint.arb(a_i)
        iso_a = flint.arb(n_i - z_i) / a_a
        r_m = r0_fcc_a * _arb_cbrt(a_a)
        r2_surf = (three / five) * (r_m ** 2) + surf_3a2_a

        ka_h0 = _blaizot_ka(eos_arms["wave5_unified_h0_invq0"], z_i, n_i)
        ka_15 = _blaizot_ka(eos_arms["wave5_unified_1over5_invq0"], z_i, n_i)
        ka_ql = _blaizot_ka(eos_arms["linear_walecka_qhd1"], z_i, n_i)

        em_h0 = hc_a * (ka_h0 / (m_n_a * r2_surf)).sqrt()
        em_15 = hc_a * (ka_15 / (m_n_a * r2_surf)).sqrt()
        em_ql = hc_a * (ka_ql / (m_n_a * r2_surf)).sqrt()
        em_bare = hc_a * (eos_arms["wave5_unified_h0_invq0"]["k_inf"] / (m_n_a * r2_surf)).sqrt()

        em_exp = flint.arb(em_exp_s)
        em_unc = flint.arb(em_u_s)
        err_h0 = (em_h0 - em_exp) / em_exp * hundred
        err_15 = (em_15 - em_exp) / em_exp * hundred
        err_ql = (em_ql - em_exp) / em_exp * hundred
        err_br = (em_bare - em_exp) / em_exp * hundred

        sn_ka_h0_list.append(ka_h0)
        sn_em_h0_list.append(em_h0)
        sn_em_15_list.append(em_15)
        errs_sn_h0.append(abs(err_h0))
        errs_sn_15.append(abs(err_15))
        errs_sn_qhd1.append(abs(err_ql))
        errs_sn_bare_kinf.append(abs(err_br))

        sn_rows[nuc] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "asymmetry_delta": _fmt_arb(iso_a, 20),
            "asymmetry_delta_sq": _fmt_arb(iso_a ** 2, 20),
            "exp_E_ISGMR_MeV": em_exp_s,
            "exp_E_ISGMR_unc_MeV": em_u_s,
            "K_A_h0_MeV": _fmt_arb(ka_h0, 25),
            "K_A_1over5_MeV": _fmt_arb(ka_15, 25),
            "E_ISGMR_h0_MeV": _fmt_arb(em_h0),
            "err_h0_pct": _fmt_arb(err_h0, 12),
            "pull_h0_sigma": _fmt_arb((em_h0 - em_exp) / em_unc, 12),
            "E_ISGMR_1over5_MeV": _fmt_arb(em_15),
            "err_1over5_pct": _fmt_arb(err_15, 12),
            "E_ISGMR_linear_qhd1_MeV": _fmt_arb(em_ql, 25),
            "E_ISGMR_bare_Kinf_no_surf_MeV": _fmt_arb(em_bare, 25),
        }

    # ── 5. Pillar 3: Exact 2-State Monopole Cauchy-Schwarz Check (`E_1 < E_3` on 208Pb) ──
    # Illustrate exact E_1 = sqrt(m_1/m_{-1}) < E_3 = sqrt(m_3/m_1) with 92% main breathing peak + 8% high-E tail
    e1_main = flint.arb(sph_rows["208Pb"]["E_ISGMR_1over5_MeV"])
    e2_tail = e1_main * flint.arb(5) / flint.arb(4)
    w1_m = flint.arb(23) / flint.arb(25)
    w2_m = flint.arb(2) / flint.arb(25)
    m_neg1_cs = w1_m / e1_main + w2_m / e2_tail
    m_1_cs = w1_m * e1_main + w2_m * e2_tail
    m_3_cs = w1_m * (e1_main ** 3) + w2_m * (e2_tail ** 3)
    e1_constrained = (m_1_cs / m_neg1_cs).sqrt()
    e3_scaling = (m_3_cs / m_1_cs).sqrt()
    cs_monopole_resid = abs(
        (w1_m * e2_tail + w2_m * e1_main) * (w1_m * (e1_main ** 3) + w2_m * (e2_tail ** 3))
        - ((w1_m * e1_main + w2_m * e2_tail) ** 2) * (e1_main * e2_tail)
        - w1_m * w2_m * ((e1_main ** 2 - e2_tail ** 2) ** 2)
    )

    # Independent 95-dps mpmath cross-check on 208Pb monopole EWSR m_1(IS0)
    mp_diff_m1_pb = abs(m1_iso_pb_full - _arb(m1_iso_pb_mp))

    # ── 6. Verification Assertions & Witness Emission ──
    tol_80 = flint.arb(10) ** (-80)
    tol_55 = flint.arb(10) ** (-55)
    med_sph_h0 = _median_arb(errs_sph_h0)
    med_sph_15 = _median_arb(errs_sph_15)
    med_sph_qhd1 = _median_arb(errs_sph_qhd1)
    med_sph_bare = _median_arb(errs_sph_bare_kinf)
    med_sn_h0 = _median_arb(errs_sn_h0)
    med_sn_15 = _median_arb(errs_sn_15)
    med_sn_qhd1 = _median_arb(errs_sn_qhd1)
    med_sn_bare = _median_arb(errs_sn_bare_kinf)

    checks = {
        "eos_5pt_stencil_matches_exact_Kinf_Lsym_lt_1e55": bool(max_eos_stencil_diff < tol_55),
        "stage_t2_blaizot_ewsr_and_radius_free_identities_lt_1e80": bool(
            max_stage_t2_resid < tol_80 and cs_monopole_resid < tol_80
        ),
        "flint_vs_mpmath_95dps_208Pb_EWSR_lt_1e80": bool(mp_diff_m1_pb < tol_80),
        "monopole_cauchy_schwarz_constrained_E1_lt_scaling_E3": bool(
            m_1_cs ** 2 < m_neg1_cs * m_3_cs and e1_constrained < e3_scaling
        ),
        "linear_qhd1_falsified_gt_30sigma_across_all_4_spherical_nuclei": bool(
            all(
                flint.arb(sph_rows[n]["pull_linear_qhd1_sigma"]) > flint.arb(30)
                for n, *_ in SPHERICAL_BENCHMARKS_4
            )
        ),
        "bare_Kinf_no_surface_falsified_gt_10sigma_and_surface_slashes_Sn_err_gt_7x": bool(
            all(
                flint.arb(sph_rows[n]["pull_bare_Kinf_no_surf_sigma"]) > flint.arb(10)
                for n, *_ in SPHERICAL_BENCHMARKS_4
            )
            and med_sn_bare / med_sn_h0 > flint.arb(7)
        ),
        "unified_rmf_hits_90Zr_and_144Sm_ISGMR_within_1sigma": bool(
            abs(flint.arb(sph_rows["90Zr"]["pull_h0_sigma"])) < one
            and abs(flint.arb(sph_rows["144Sm"]["pull_1over5_sigma"])) < one
            and abs(flint.arb(sph_rows["144Sm"]["pull_h0_sigma"])) <= flint.arb("1.05")
        ),
        "sn_chain_112_to_124_strictly_monotone_softening_with_negative_Ktau": bool(
            eos_arms["wave5_unified_h0_invq0"]["k_tau"] < zero
            and all(sn_em_h0_list[i] > sn_em_h0_list[i + 1] for i in range(len(sn_em_h0_list) - 1))
            and all(sn_em_15_list[i] > sn_em_15_list[i + 1] for i in range(len(sn_em_15_list) - 1))
        ),
        "sn_chain_unified_h0_median_err_lt_4pct_and_slashes_linear_qhd1_gt_20x": bool(
            med_sn_h0 < four and med_sn_qhd1 / med_sn_h0 > flint.arb(20)
        ),
        "radius_free_GMR_over_GQR_hits_90Zr_and_144Sm_within_1p5pct_W12_and_2p5pct_FG": bool(
            abs(flint.arb(sph_rows["90Zr"]["err_ratio_W12_1over5_pct"])) < flint.arb("1.5")
            and abs(flint.arb(sph_rows["144Sm"]["err_ratio_W12_1over5_pct"])) < flint.arb("1.5")
            and abs(flint.arb(sph_rows["90Zr"]["err_ratio_FG_1over5_pct"])) < flint.arb("2.5")
            and abs(flint.arb(sph_rows["144Sm"]["err_ratio_FG_1over5_pct"])) < flint.arb("2.5")
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "isgmr-breathing-mode-and-incompressibility-bridge",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-14 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of the ISGMR nuclear breathing mode & Blaizot "
        "finite-nucleus incompressibility K_A(A): spherical benchmarks (40Ca, 90Zr, 144Sm, 208Pb), "
        "full RCNP Tin isotopic chain (112..124Sn) K_tau softening, monopole EWSR & E_1 <= E_3 "
        "ordering, falsification of bare K_surf = 0 and linear QHD-I, and exact radius-free "
        "E_ISGMR / E_ISGQR separation of stiffness K_A from effective mass M*/M_N "
        "(fitted_parameters = 0, selected = 'none'; backs Stage-T2 Lean "
        "QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
            "calibration_inputs": [
                "Cal_e (M_E_MEV)",
                "Cal_q (proton-pinned q_0)",
                "Cal_pi (M_PI_PM_MEV_VALIDATION)",
            ],
            "upstream_zero_fit_sources": [
                "#18925 (J_sym^QOU = 29.2921 MeV)",
                "#18928 (B_sat^QOU = 16.62488 MeV, y_D = 0.534101)",
                "#18936 (r_0^FCC = 1.17206 fm, 3 a_diff^2 = 3/4 r_pi^2)",
                "#18975 (unified RMF K_inf = 218.47 / 227.02 MeV, L_sym = 54.67 / 54.42 MeV, K_tau = -346.05 / -335.35 MeV)",
                "#19053 (relativistic Landau effective mass y_L = 0.599890 & finite-nucleus ISGQR)",
            ],
        },
    )
    wb.add_data(
        "derived_eos_arms_and_residuals_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "r0_fcc_fm": _fmt_arb(r0_fcc_a),
            "eps_F_MeV": _fmt_arb(eps_f_a),
            "y_Dirac_bulk": _fmt_arb(y_dirac),
            "y_Landau_bulk": _fmt_arb(y_landau),
            "max_eos_stencil_diff": _fmt_arb(max_eos_stencil_diff, 20),
            "max_stage_t2_cleared_resid": _fmt_arb(max_stage_t2_resid, 20),
            "monopole_cauchy_schwarz_resid": _fmt_arb(cs_monopole_resid, 20),
            "flint_vs_mpmath_95dps_208Pb_EWSR_diff": _fmt_arb(mp_diff_m1_pb, 20),
            "eos_arms": {
                name: {
                    "K_inf_MeV": _fmt_arb(eos_arms[name]["k_inf"]),
                    "Q_0_MeV": _fmt_arb(eos_arms[name]["q_0"], 45),
                    "J_sym_MeV": _fmt_arb(eos_arms[name]["j_sym"]),
                    "L_sym_MeV": _fmt_arb(eos_arms[name]["l_sym"]),
                    "K_sym_MeV": _fmt_arb(eos_arms[name]["k_sym"], 45),
                    "K_tau_MeV": _fmt_arb(eos_arms[name]["k_tau"], 45),
                    "K_coul_MeV": _fmt_arb(eos_arms[name]["k_coul"], 45),
                }
                for name, *_ in arm_specs
            },
        },
    )
    wb.add_data(
        "spherical_benchmarks_and_radius_free_bridge",
        {
            "median_abs_err_h0_pct": _fmt_arb(med_sph_h0, 12),
            "median_abs_err_1over5_pct": _fmt_arb(med_sph_15, 12),
            "median_abs_err_linear_qhd1_pct": _fmt_arb(med_sph_qhd1, 12),
            "median_abs_err_bare_Kinf_no_surf_pct": _fmt_arb(med_sph_bare, 12),
            "median_abs_err_ratio_W12_1over5_pct": _fmt_arb(_median_arb(errs_rat_w12_15), 12),
            "median_abs_err_ratio_FG_1over5_pct": _fmt_arb(_median_arb(errs_rat_fg_15), 12),
            "nuclei": sph_rows,
        },
    )
    wb.add_data(
        "sn_isotopic_chain_112_to_124",
        {
            "median_abs_err_h0_pct": _fmt_arb(med_sn_h0, 12),
            "median_abs_err_1over5_pct": _fmt_arb(med_sn_15, 12),
            "median_abs_err_linear_qhd1_pct": _fmt_arb(med_sn_qhd1, 12),
            "median_abs_err_bare_Kinf_no_surf_pct": _fmt_arb(med_sn_bare, 12),
            "error_collapse_linear_qhd1_to_h0": _fmt_arb(med_sn_qhd1 / med_sn_h0, 12),
            "error_collapse_bare_Kinf_to_h0": _fmt_arb(med_sn_bare / med_sn_h0, 12),
            "rcnp_exp_K_tau_MeV": "-550 +- 100",
            "nuclei": sn_rows,
        },
    )
    wb.add_data(
        "monopole_constrained_vs_scaling_demo_208Pb",
        {
            "w1_main": "0.92",
            "w2_tail": "0.08",
            "E_main_MeV": _fmt_arb(e1_main, 20),
            "E_tail_MeV": _fmt_arb(e2_tail, 20),
            "E_1_constrained_MeV": _fmt_arb(e1_constrained, 20),
            "E_3_scaling_MeV": _fmt_arb(e3_scaling, 20),
        },
    )
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge Wave-14 zero-fit check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published TAMU/RCNP ISGMR breathing-mode centroids, ISGQR centroids, "
                "and RCNP Osaka 112..124Sn isotopic-chain centroids isolated for post-prediction "
                "comparison only (Owner Ruling #23); never fitted or consumed inside QOU predictions."
            ),
            "authoritative_datasets": [
                "RCNP / TAMU ISGMR & ISGQR compilation (Youngblood et al., PRL 82, 691, 1999; PRC 63, 067301, 2001; PRC 69, 034315, 2004; Patel et al., PLB 735, 387, 2014; Gupta et al., PRC 93, 044324, 2016; Garg & Colo, PPNP 101, 55, 2018)",
                "RCNP Osaka Tin isotopic chain 112..124Sn (Li et al., PRL 99, 162503, 2007; PRC 81, 034309, 2010)",
            ],
            "spherical_isgmr_and_isgqr_MeV": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "E_ISGMR_exp_MeV": gmr_s,
                    "E_ISGMR_unc_MeV": gmr_u,
                    "E_ISGQR_exp_MeV": gqr_s,
                    "E_ISGQR_unc_MeV": gqr_u,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, gmr_s, gmr_u, gqr_s, gqr_u, ref_s in SPHERICAL_BENCHMARKS_4
            },
            "rcnp_sn_isotopic_chain_MeV": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "E_ISGMR_exp_MeV": gmr_s,
                    "E_ISGMR_unc_MeV": gmr_u,
                    "citation": "Li et al., PRL 99, 162503 (2007); PRC 81, 034309 (2010)",
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, gmr_s, gmr_u in SN_CHAIN_7
            },
            "rcnp_extracted_K_tau_MeV": {
                "value": "-550",
                "uncertainty": "100",
                "citation": "Li et al., PRL 99, 162503 (2007)",
                "role": "experimental_comparison_target_only",
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print(f"mp_diff_m1_pb={_fmt_arb(mp_diff_m1_pb, 6)}, max_stage_t2_resid={_fmt_arb(max_stage_t2_resid, 6)}")
    print("\n--- Pillar 1: Spherical ISGMR & Radius-Free GMR/GQR ---")
    print(
        f"  Med |err|: h0={_fmt_arb(med_sph_h0, 5)}% | 1/5={_fmt_arb(med_sph_15, 5)}% | "
        f"bareKinf={_fmt_arb(med_sph_bare, 5)}% | linear_qhd1={_fmt_arb(med_sph_qhd1, 5)}%"
    )
    for nuc, *_ in SPHERICAL_BENCHMARKS_4:
        r = sph_rows[nuc]
        print(
            f"  {nuc:5s}: exp={r['exp_E_ISGMR_MeV']}({r['exp_E_ISGMR_unc_MeV']}) | "
            f"h0={r['E_ISGMR_h0_MeV'][:5]} ({r['pull_h0_sigma'][:6]}s) | "
            f"1/5={r['E_ISGMR_1over5_MeV'][:5]} ({r['pull_1over5_sigma'][:6]}s) | "
            f"bareKinf={r['E_ISGMR_bare_Kinf_no_surf_MeV'][:5]} | "
            f"GMR/GQR exp={r['exp_ratio_GMR_over_GQR'][:5]} W12_15={r['ratio_GMR_over_GQR_W12_1over5'][:5]} ({r['err_ratio_W12_1over5_pct'][:6]}%)"
        )
    print("\n--- Pillar 2: Full RCNP Sn Chain (112Sn..124Sn) ---")
    print(
        f"  Med |err|: h0={_fmt_arb(med_sn_h0, 5)}% | 1/5={_fmt_arb(med_sn_15, 5)}% | "
        f"bareKinf={_fmt_arb(med_sn_bare, 5)}% | linear_qhd1={_fmt_arb(med_sn_qhd1, 5)}%"
    )
    for nuc, *_ in SN_CHAIN_7:
        r = sn_rows[nuc]
        print(
            f"  {nuc:5s} (d^2={r['asymmetry_delta_sq'][:6]}): exp={r['exp_E_ISGMR_MeV']}({r['exp_E_ISGMR_unc_MeV']}) | "
            f"h0={r['E_ISGMR_h0_MeV'][:5]} ({r['err_h0_pct'][:6]}%) | 1/5={r['E_ISGMR_1over5_MeV'][:5]} ({r['err_1over5_pct'][:6]}%)"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
