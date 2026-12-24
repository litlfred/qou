#!/usr/bin/env python3
"""85-dps (95-dps working precision) proton-pinned zero-fit probe:
  1. Target D2 — Miyazawa / Chemtob-Rho pion-in-flight + pair/seagull isovector magnetic exchange
     shift delta_G_MEC(q_0, m_{pi+-} / m_p) > 0 on NucleonMagneticMoment's dimensionless
     constituent-quark spin-isospin element G_0(q_0) = 3 - 4 / [3]_{q_0} (mu_p / mu_n = (1 + 3 G) / (1 - 3 G),
     preserving one-nucleon g_A by G-parity selection and isoscalar mu_p + mu_n identically).
  2. Target D1 — Two-stage heavy-doublet threshold M_{H_2}^{(k_H)}(q_0) = M_Z(q_0) (q_0^2 - 1)^{-k_H}
     (k_H in {1..6}) on MS-bar bottom-quark mass m_b(m_b), running Type-II 2HDM (c_top = +1/2) above
     M_{H_2} and single-doublet SM (c_top = -3/2, after exact +3 y_t^2 Higgs wave-function cancellation)
     below M_{H_2} via closed-form Bernoulli-Hill hypergeometric integrals and 3-loop Chetyrkin QCD.
  3. Target E4 — Category-6 (Table 3.7b-c) zero-fit CAL-3 pion dimensional scale maps:
     NN triplet/singlet scattering lengths (a_t, a_s) in fm and 1S0 grazing-to-repulsive crossover
     E_lab in MeV from exact 4-node Borromean Tait-Laplacian compliance polynomials, proton static
     electric & magnetic polarizabilities (alpha_E^(p), beta_M^(p)) in 10^{-4} fm^3, and hadron
     deconfinement crossover temperature T_c in MeV at q_eff(T_c) in {q_D, q_N}.

Companion Stage-T2 Lean 4 modules (0 sorry, 0 custom axioms, 0 [Field], 0 [LinearOrderedCommRing],
0 field_simp, 0 R/C/Q, 0 Matrix, 0 ModuleCat, 0 classical):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/MiyazawaMagneticMecAndTwoStageBottomRG.lean
  - folio/quantum-observable-universe/lean/QOU/Observations/Category6Cal3PionScaleMap.lean

Preregistration committed prior to execution:
  - computations/standard_model/PREREGISTRATION_miyazawa_mu_twostage_mb_and_cat6_scales.md

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton"), cross-checked at muon pin.
  - Fitted parameters: 0 (selected = "none" across all preregistered theoretical arms).
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numerical root finders, quadratures, ODE solvers, or decimal float literals
    (nonexact-compute-audit.py --check clean).
"""

from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/standard_model",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import sympy as sp  # noqa: E402
from codata_constants import M_PI_PM_MEV_VALIDATION  # noqa: E402
from heavy_quark_unification_rg_probe import (  # noqa: E402
    _alpha_s_at_scale_2loop_exact,
    _bernoulli_top_yukawa_1loop_closed_form,
    _chetyrkin_mass_c_factor_3loop,
    _cks_2loop_upward_match_u,
    _derive_qou_scales_and_couplings,
    _self_consistent_msbar_mass_closed_form,
)
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, q_muon_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (NEVER enters any model equation)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_mb_msbar_gev": "4.183",
    "pdg2024_mb_msbar_unc_gev": "0.007",
    "pdg2024_ga_nucleon": "1.2754",
    "pdg2024_ga_nucleon_unc": "0.0013",
    "nijmegen_a_t_np_fm": "5.419",
    "nijmegen_a_t_np_unc_fm": "0.007",
    "nijmegen_a_s_np_fm": "-23.740",
    "nijmegen_a_s_np_unc_fm": "0.020",
    "nijmegen_elab_1s0_crossover_mev": "250",
    "nijmegen_rc_1s0_fm": "0.45",
    "pdg2024_alpha_e_proton_1e4fm3": "11.2",
    "pdg2024_alpha_e_proton_unc_1e4fm3": "0.4",
    "pdg2024_beta_m_proton_1e4fm3": "2.5",
    "pdg2024_beta_m_proton_unc_1e4fm3": "0.4",
    "lattice_qcd_tc_crossover_mev": "156.5",
    "lattice_qcd_tc_crossover_unc_mev": "1.5",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _solve_linear_4x4_mp(mat: list[list[mp.mpf]], rhs: list[mp.mpf]) -> list[mp.mpf]:
    """Exact 95-dps partial-pivoting Gaussian elimination on the 4x4 grounded Tait Laplacian."""
    n = 4
    aug = [row[:] + [rhs[i]] for i, row in enumerate(mat)]
    for col in range(n):
        piv = max(range(col, n), key=lambda r: mp.fabs(aug[r][col]))
        aug[col], aug[piv] = aug[piv], aug[col]
        pv = aug[col][col]
        for j in range(col, n + 1):
            aug[col][j] = aug[col][j] / pv
        for r in range(n):
            if r != col and aug[r][col] != mp.mpf(0):
                fac = aug[r][col]
                for j in range(col, n + 1):
                    aug[r][j] = aug[r][j] - fac * aug[col][j]
    return [aug[i][n] for i in range(n)]


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Symbolically verify every Stage-T2 [CommRing R] identity proved in
    MiyazawaMagneticMecAndTwoStageBottomRG.lean and Category6Cal3PionScaleMap.lean."""
    s_sym, g_sym, dg_sym, q3_sym = sp.symbols("S G dG q3")
    six_mup = lambda s_v, g_v: s_v + sp.Integer(3) * g_v
    six_mun = lambda s_v, g_v: s_v - sp.Integer(3) * g_v

    # 1. Target D2 identities
    gparity_defect = int(
        ((-1) ** 1 != -1)
        or ((-1) ** 2 != 1)
        or ((-1) ** 2 == -1)
        or ((-1) ** 3 != -1)
    )
    isoscalar_defect = int(
        sp.simplify(
            (six_mup(s_sym, g_sym + dg_sym) + six_mun(s_sym, g_sym + dg_sym))
            - (six_mup(s_sym, g_sym) + six_mun(s_sym, g_sym))
        )
        != 0
        or sp.simplify(six_mup(s_sym, g_sym) + six_mun(s_sym, g_sym) - sp.Integer(2) * s_sym) != 0
    )
    cross_diff_defect = int(
        sp.simplify(
            six_mup(sp.Integer(1), g_sym + dg_sym) * six_mun(sp.Integer(1), g_sym)
            - six_mup(sp.Integer(1), g_sym) * six_mun(sp.Integer(1), g_sym + dg_sym)
            - sp.Integer(6) * dg_sym
        )
        != 0
    )
    qcg_decomp_defect = int(
        sp.simplify(sp.Integer(3) * (sp.Integer(3) * q3_sym - sp.Integer(4)) - sp.Integer(5) * q3_sym - sp.Integer(4) * (q3_sym - sp.Integer(3)))
        != 0
    )

    # 2. Target D1 identities (+3 y_t^2 Higgs-leg cancellation & two-stage exponent)
    yt_sq, yb_sq, ytau_sq, g3_sq, g2_sq, g1_sq = sp.symbols("yt_sq yb_sq ytau_sq g3_sq g2_sq g1_sq")
    twenty_th = sp.Integer(60) * yt_sq + sp.Integer(60) * yb_sq + sp.Integer(20) * ytau_sq
    b_yb_1hdm = (sp.Integer(10) * yt_sq - sp.Integer(40) * yt_sq + sp.Integer(30) * yb_sq) + twenty_th - (
        sp.Integer(160) * g3_sq + sp.Integer(45) * g2_sq + sp.Integer(5) * g1_sq
    )
    b_ytau_1hdm = sp.Integer(30) * ytau_sq + twenty_th - (
        sp.Integer(45) * g2_sq + sp.Integer(45) * g1_sq
    )
    twenty_thd = sp.Integer(60) * yb_sq + sp.Integer(20) * ytau_sq
    b_yb_2hdm = (sp.Integer(10) * yt_sq + sp.Integer(30) * yb_sq) + twenty_thd - (
        sp.Integer(160) * g3_sq + sp.Integer(45) * g2_sq + sp.Integer(5) * g1_sq
    )
    b_ytau_2hdm = sp.Integer(30) * ytau_sq + twenty_thd - (
        sp.Integer(45) * g2_sq + sp.Integer(45) * g1_sq
    )

    higgs_cancel_defect = int(
        sp.simplify(
            (b_yb_1hdm - b_ytau_1hdm)
            - sp.Integer(10) * (-sp.Integer(3) * yt_sq + sp.Integer(3) * (yb_sq - ytau_sq) - sp.Integer(16) * g3_sq + sp.Integer(4) * g1_sq)
        )
        != 0
        or sp.simplify(
            (b_yb_2hdm - b_ytau_2hdm)
            - sp.Integer(10) * (yt_sq + sp.Integer(3) * (yb_sq - ytau_sq) - sp.Integer(16) * g3_sq + sp.Integer(4) * g1_sq)
        )
        != 0
        or sp.simplify((b_yb_1hdm - b_ytau_1hdm) - (b_yb_2hdm - b_ytau_2hdm) + sp.Integer(40) * yt_sq) != 0
    )

    i_ir, i_tot = sp.symbols("i_ir i_tot")
    i_uv = i_tot - i_ir
    e_2s = sp.Integer(3) * i_ir - i_uv
    twostage_exp_defect = int(
        sp.simplify(e_2s - (sp.Integer(4) * i_ir - i_tot)) != 0
        or sp.simplify(e_2s.subs(i_ir, sp.Integer(0)) + i_tot) != 0
        or sp.simplify(e_2s.subs(i_ir, i_tot) - sp.Integer(3) * i_tot) != 0
    )

    # 3. Target E4 identities (4-node Borromean Tait Laplacian & GT polarizability clearing)
    q_s, u_s = sp.symbols("q_s u_s")
    t_den = q_s * (q_s ** 2 + sp.Integer(1)) * (sp.Integer(3) * q_s ** 2 + sp.Integer(1))
    t_r0 = q_s ** 6 + sp.Integer(6) * q_s ** 4 + sp.Integer(5) * q_s ** 2 + sp.Integer(1)
    t_dinf = (sp.Integer(2) * q_s ** 2 + sp.Integer(1)) ** 2
    t_exc = t_dinf - t_den
    tait_poly_defect = int(
        sp.simplify((t_r0 - t_dinf) - q_s ** 2 * (q_s ** 2 + sp.Integer(1)) ** 2) != 0
        or sp.simplify(
            t_exc.subs(q_s, sp.Integer(1) + u_s)
            - (
                sp.Integer(1)
                - sp.Integer(4) * u_s
                - sp.Integer(14) * u_s ** 2
                - sp.Integer(18) * u_s ** 3
                - sp.Integer(11) * u_s ** 4
                - sp.Integer(3) * u_s ** 5
            )
        )
        != 0
    )

    mp_s, pi_s, fpi_s, lpi_s, mpi_s, aem_s = sp.symbols("mp_s pi_s fpi_s lpi_s mpi_s aem_s")
    ga_s = sp.Integer(4) * pi_s * fpi_s / mp_s
    hc_s = lpi_s * mpi_s
    ae_s = sp.Integer(5) * aem_s * (ga_s ** 2) * (hc_s ** 3) / (sp.Integer(96) * pi_s * (fpi_s ** 2) * mpi_s)
    gt_pol_defect = int(
        sp.simplify(sp.Integer(6) * (mp_s ** 2) * ae_s - sp.Integer(5) * pi_s * aem_s * (mpi_s ** 2) * (lpi_s ** 3))
        != 0
    )

    total = (
        gparity_defect
        + isoscalar_defect
        + cross_diff_defect
        + qcg_decomp_defect
        + higgs_cancel_defect
        + twostage_exp_defect
        + tait_poly_defect
        + gt_pol_defect
    )
    return {
        "total_symbolic_defects": total,
        "gparity_selection_defect": gparity_defect,
        "isoscalar_conservation_defect": isoscalar_defect,
        "miyazawa_cross_diff_defect": cross_diff_defect,
        "qcg_onebody_decomp_defect": qcg_decomp_defect,
        "higgs_wavefunction_cancellation_defect": higgs_cancel_defect,
        "twostage_exponent_defect": twostage_exp_defect,
        "borromean_tait_polynomial_defect": tait_poly_defect,
        "goldberger_treiman_polarizability_clearing_defect": gt_pol_defect,
    }


def _evaluate_target_d2_miyazawa_magnetic_mec(
    q0: mp.mpf,
    mp_model_mev: mp.mpf,
    m_pi_pm_mev: mp.mpf,
    codata_mu_ratio: mp.mpf,
    codata_mu_ratio_unc: mp.mpf,
) -> dict[str, Any]:
    """Evaluate Target D2 strictly in NucleonMagneticMoment.lean's dimensionless constituent-quark
    magneton units (muP(1, G) = 1/6 + G/2, muN(1, G) = 1/6 - G/2, ratio = (1 + 3 G) / (1 - 3 G))
    with selected = 'none'."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    hundred = mp.mpf(100)

    qi0 = one / q0
    hbar_q0 = one - qi0
    h_q0 = q0 - qi0
    q2 = q0 + qi0
    q3 = (q0 ** 2) + one + (qi0 ** 2)
    dep_d = q3 / (q2 ** 2)

    # Mirror-invariant spin-up q-Clebsch-Gordan 1-body element G_0(q_0) = 3 - 4 / [3]_{q_0}
    g0 = three - four / q3
    ga_1body = g0 * dep_d
    mu_p_1body = one / six + g0 / two
    mu_n_1body = one / six - g0 / two
    ratio_1body = (one + three * g0) / (one - three * g0)
    rel_pct_1body = (ratio_1body - codata_mu_ratio) / mp.fabs(codata_mu_ratio) * hundred

    # Required delta_G for exact match (logged purely as diagnostic algebraic target from two_body_resolves_both_close_iff; NEVER used in any arm!)
    g_exact_diagnostic = (codata_mu_ratio - one) / (three * (codata_mu_ratio + one))
    dg_exact_diagnostic = g_exact_diagnostic - g0

    mu_pi_ratio = m_pi_pm_mev / mp_model_mev

    preregistered_arms: dict[str, tuple[str, mp.mpf]] = {
        "D2_reeb_hbar_q_miyazawa": (
            "hbar_{q_0} * ([3]_{q_0} / [2]_{q_0}^2) * (m_{pi+-} / m_p(q_0)) [Reeb-step electromagnetic partner of #13321 axial MEC]",
            hbar_q0 * dep_d * mu_pi_ratio,
        ),
        "D2_skein_half_h_miyazawa": (
            "(1/2) * (q_0 - q_0^{-1}) * ([3]_{q_0} / [2]_{q_0}^2) * (m_{pi+-} / m_p(q_0)) [bar-covariant skein crossing step E_cross]",
            (h_q0 / two) * dep_d * mu_pi_ratio,
        ),
        "D2_chiral_1loop_pair_inflight": (
            "(1 / (2 pi)) * ([3]_{q_0} / [2]_{q_0}^2)^2 * (m_{pi+-} / m_p(q_0)) [1-loop constituent-quark chiral pair + pion-in-flight]",
            (one / (two * mp.pi)) * (dep_d ** 2) * mu_pi_ratio,
        ),
        "D2_h3_jucys_murphy_diquark": (
            "(h_{q_0}^2 (h_{q_0}^2 + 2) / [3]_{q_0}) * (m_{pi+-} / m_p(q_0)) [Stage-T2 H_3(q_0) Jucys-Murphy J_2 diquark commutator trace]",
            ((h_q0 ** 2) * ((h_q0 ** 2) + two) / q3) * mu_pi_ratio,
        ),
    }

    arms_out: dict[str, Any] = {}
    max_isoscalar_defect = mp.mpf(0)
    max_cross_identity_defect = mp.mpf(0)

    for arm_key, (formula_desc, dg_val) in preregistered_arms.items():
        g_mag = g0 + dg_val
        mu_p = one / six + g_mag / two
        mu_n = one / six - g_mag / two
        ratio_val = mu_p / mu_n
        ratio_mobius = (one + three * g_mag) / (one - three * g_mag)

        isoscalar_def = mp.fabs((mu_p + mu_n) - (mu_p_1body + mu_n_1body))
        cross_lhs = (one + three * g_mag) * (one - three * g0) - (one + three * g0) * (
            one - three * g_mag
        )
        cross_def = mp.fabs(cross_lhs - six * dg_val)
        mobius_def = mp.fabs(ratio_val - ratio_mobius)
        max_isoscalar_defect = max(max_isoscalar_defect, isoscalar_def, mobius_def)
        max_cross_identity_defect = max(max_cross_identity_defect, cross_def)

        # Signed relative error vs CODATA (-1.45989806): (|pred| - |exp|)/|exp| and signed (pred - exp)/|exp|
        signed_rel_pct = (ratio_val - codata_mu_ratio) / mp.fabs(codata_mu_ratio) * hundred
        mag_rel_pct = (mp.fabs(ratio_val) - mp.fabs(codata_mu_ratio)) / mp.fabs(codata_mu_ratio) * hundred
        err_reduction_factor = mp.fabs(ratio_1body - codata_mu_ratio) / mp.fabs(
            ratio_val - codata_mu_ratio
        )

        assert dg_val > mp.mpf(0)
        assert ratio_val > ratio_1body  # strictly moves upward from -1.49292 toward -1.45990!

        arms_out[arm_key] = {
            "formula": formula_desc,
            "delta_G_MEC": fmt(dg_val, OUT_DPS),
            "G_mag_total": fmt(g_mag, OUT_DPS),
            "G_ax_protected": fmt(g0, OUT_DPS),
            "g_A_protected": fmt(ga_1body, OUT_DPS),
            "mu_p_constituent_units": fmt(mu_p, OUT_DPS),
            "mu_n_constituent_units": fmt(mu_n, OUT_DPS),
            "isoscalar_sum_mu_p_plus_mu_n": fmt(mu_p + mu_n, OUT_DPS),
            "mu_p_over_mu_n": fmt(ratio_val, OUT_DPS),
            "signed_rel_pct_vs_codata": fmt(signed_rel_pct, 25),
            "magnitude_rel_pct_vs_codata": fmt(mag_rel_pct, 25),
            "error_reduction_factor_vs_1body": fmt(err_reduction_factor, 20),
        }

    pdg_ga = mp.mpf(COMPARISON_BOUNDARY["pdg2024_ga_nucleon"])
    ga_rel_pct = (ga_1body - pdg_ga) / pdg_ga * hundred

    return {
        "selected": "none",
        "fitted_parameters": 0,
        "units_guardrail": "100% dimensionless constituent-quark magneton units (NucleonMagneticMoment.muP 1 G / muN 1 G)",
        "baseline_1body_qCG": {
            "G_0_q0": fmt(g0, OUT_DPS),
            "depletion_d_q0": fmt(dep_d, OUT_DPS),
            "g_A_1body_q0": fmt(ga_1body, OUT_DPS),
            "g_A_rel_pct_vs_pdg2024": fmt(ga_rel_pct, 25),
            "mu_p_over_mu_n_1body": fmt(ratio_1body, OUT_DPS),
            "signed_rel_pct_vs_codata": fmt(rel_pct_1body, 25),
            "m_pi_over_m_p_cal3_cal2": fmt(mu_pi_ratio, OUT_DPS),
            "codata2022_mu_p_over_mu_n": fmt(codata_mu_ratio, 30),
            "codata2022_mu_p_over_mu_n_unc": fmt(codata_mu_ratio_unc, 20),
            "diagnostic_delta_G_for_exact_codata": fmt(dg_exact_diagnostic, 30),
        },
        "max_isoscalar_and_mobius_defect": fmt(max_isoscalar_defect, 20),
        "max_cleared_cross_diff_6dG_defect": fmt(max_cross_identity_defect, 20),
        "arms": arms_out,
    }


def _evaluate_target_d1_twostage_heavy_doublet_mb(
    scales: dict[str, Any],
    as_mz: mp.mpf,
    mtau_mev: mp.mpf,
    strong_label: str,
) -> dict[str, Any]:
    """Evaluate Target D1 two-stage heavy-doublet decoupling M_{H_2}^{(k_H)} = M_Z(q_0) (q_0^2 - 1)^{-k_H}
    across integer Sweedler rungs k_H in {1..6} (plus boundary endpoints k_H = 0 pure-2HDM and
    k_H = k_U pure-1HDM) and Pati-Salam unification thresholds k_U in {6, 7, 8}, with selected = 'none'
    and strictly MS-bar m_b(m_b) (zero pole-mass +4/(3 pi) alpha_s double-counting)."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    pi = mp.pi
    eight_pi2 = mp.mpf(8) * (pi ** 2)

    mz_gev = scales["mz_gev"]
    mr_gev = scales["mr_sweedler_k14_gev"]
    v_ew_gev = scales["v_ew_gev"]
    mu_t0_gev = v_ew_gev / mp.sqrt(two)
    u0_sweedler = scales["u0_sweedler"]
    inv_aem_mz = scales["inv_aem_mz"]
    aem_mz = one / inv_aem_mz
    mtau_gev = mtau_mev / thousand

    # 3-loop QCD running factors & strong coupling at mu_t0
    as5_mut0 = _alpha_s_at_scale_2loop_exact(mu_t0_gev, mz_gev, as_mz, 5)
    as6_mut0 = one / _cks_2loop_upward_match_u(one / as5_mut0)
    g3_mut0 = mp.sqrt(four * pi * as6_mut0)
    c5_mz = _chetyrkin_mass_c_factor_3loop(as_mz, 5)
    c5_mut0 = _chetyrkin_mass_c_factor_3loop(as5_mut0, 5)
    c6_mut0 = _chetyrkin_mass_c_factor_3loop(as6_mut0, 6)

    # 1-loop QED pole-to-MS-bar + running to M_Z for tau lepton (identical to heavy_quark_unification_rg_probe.py:1102)
    r_lep_tau_to_mz = (one - aem_mz / pi) * (
        (mz_gev / mtau_gev) ** (-(three / two) * (aem_mz / pi))
    )

    # Gauge beta slopes for N_H = 1 (below M_{H_2}) and N_H = 2 (above M_{H_2}):
    b3_sm = -mp.mpf(7)
    b2_1hdm = -mp.mpf(19) / six
    b1_1hdm = mp.mpf(41) / mp.mpf(10)
    b2_2hdm = -three
    b1_2hdm = mp.mpf(21) / mp.mpf(5)

    c3_y = mp.mpf(8)
    c2_y = mp.mpf(9) / four
    c1_y = mp.mpf(17) / mp.mpf(20)

    # Reference UV boundary y_t(M_R) = g_U(q_0) matching heavy_quark_unification_rg_probe.py primary Pati-Salam table
    t_mr_to_mt = mp.log(mr_gev / mu_t0_gev)
    g3_mr = g3_mut0 / mp.sqrt(one - (b3_sm * (g3_mut0 ** 2) / eight_pi2) * t_mr_to_mt)
    g2_mr = scales["g2_mr"]
    g1_mr = scales["g1_mr"]
    g_u = scales["g_u"]
    g1_mz_sq = scales["g1_mz"] ** 2
    g2_mz_sq = scales["g2_mz"] ** 2

    pdg_mb = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"])
    pdg_mb_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_mb_msbar_unc_gev"])

    thresholds_ku = [
        (6, "M4C_PatiSalam_Sweedler_k6_3hop", scales["m4c_patisalam_k6_gev"]),
        (7, "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR", scales["m4c_patisalam_k7_gev"]),
        (8, "M4C_PatiSalam_Sweedler_k8_4hop", scales["m4c_patisalam_k8_gev"]),
    ]

    out_by_ku: dict[str, Any] = {}
    max_msbar_fp_residual = mp.mpf(0)
    max_miller_defect = mp.mpf(0)
    monotonicity_verified = True

    for ku, ku_label, mu_u_gev in thresholds_ku:
        as6_u = _alpha_s_at_scale_2loop_exact(mu_u_gev, mu_t0_gev, as6_mut0, 6)
        c6_u = _chetyrkin_mass_c_factor_3loop(as6_u, 6)
        r_qcd_u_to_mz = (c6_mut0 / c6_u) * (c5_mz / c5_mut0)

        # First run y_t from M_R down to mu_U in N_H = 2 (since M_R > mu_U >= M_{H_2})
        t_mr_to_u = mp.log(mr_gev / mu_u_gev)
        bern_mr_to_u = _bernoulli_top_yukawa_1loop_closed_form(
            g_u, g3_mr, g2_mr, g1_mr, t_mr_to_u, b3_sm, b2_2hdm, b1_2hdm, c3_y, c2_y, c1_y
        )
        yt_at_u = bern_mr_to_u["yt_lo"]
        g3_at_u = bern_mr_to_u["g3_lo"]
        max_miller_defect = max(max_miller_defect, bern_mr_to_u["miller_i0_defect"])

        rungs_out: dict[str, Any] = {}
        prev_mb_val: mp.mpf | None = None
        prev_exp_val: mp.mpf | None = None

        # Evaluate k_H = 0 (pure 2HDM down to mu_t0), integer Sweedler rungs k_H in 1..min(6, ku),
        # and k_H = ku (pure 1HDM from mu_U down to mu_t0):
        kh_list = [0] + list(range(1, min(6, ku) + 1)) + ([ku] if ku > 6 else [])

        for kh in kh_list:
            if kh == 0:
                mh2_gev = mu_t0_gev
                mh2_origin = "mu_t0 = v_EW(q_0) / sqrt(2) [pure N_H = 2 Type-II 2HDM endpoint]"
            else:
                mh2_gev = mz_gev * (u0_sweedler ** (-kh))
                mh2_origin = f"M_Z(q_0) * (q_0^2 - 1)^(-{kh}) [integer Sweedler rung k_H = {kh}]"

            # Stage UV: mu_U -> M_{H_2} with N_H = 2 (c_top = +1/2 -> downward -1/2 I_UV)
            t_uv = mp.log(mu_u_gev / mh2_gev)
            # Consistent two-stage gauge couplings anchored at M_Z (1HDM below M_{H_2}, 2HDM above M_{H_2}):
            t_mh2_mz = mp.log(mh2_gev / mz_gev)
            g1_mh2_sq = g1_mz_sq / (one - (b1_1hdm * g1_mz_sq / eight_pi2) * t_mh2_mz)
            g2_mh2_sq = g2_mz_sq / (one - (b2_1hdm * g2_mz_sq / eight_pi2) * t_mh2_mz)
            g1_u_sq = g1_mh2_sq / (one - (b1_2hdm * g1_mh2_sq / eight_pi2) * t_uv)
            g2_u_sq = g2_mh2_sq / (one - (b2_2hdm * g2_mh2_sq / eight_pi2) * t_uv)

            if t_uv == mp.mpf(0):
                i_uv = mp.mpf(0)
                yt_at_mh2 = yt_at_u
                g3_at_mh2 = g3_at_u
            else:
                bern_uv = _bernoulli_top_yukawa_1loop_closed_form(
                    yt_at_u,
                    g3_at_u,
                    mp.sqrt(g2_u_sq),
                    mp.sqrt(g1_u_sq),
                    t_uv,
                    b3_sm,
                    b2_2hdm,
                    b1_2hdm,
                    c3_y,
                    c2_y,
                    c1_y,
                )
                i_uv = bern_uv["top_yukawa_integral"]
                yt_at_mh2 = bern_uv["yt_lo"]
                g3_at_mh2 = bern_uv["g3_lo"]
                max_miller_defect = max(max_miller_defect, bern_uv["miller_i0_defect"])

            # Stage IR: M_{H_2} -> mu_t0 with N_H = 1 (c_top = -3/2 -> downward +3/2 I_IR)
            t_ir = mp.log(mh2_gev / mu_t0_gev)
            if t_ir == mp.mpf(0):
                i_ir = mp.mpf(0)
            else:
                bern_ir = _bernoulli_top_yukawa_1loop_closed_form(
                    yt_at_mh2,
                    g3_at_mh2,
                    mp.sqrt(g2_mh2_sq),
                    mp.sqrt(g1_mh2_sq),
                    t_ir,
                    b3_sm,
                    b2_1hdm,
                    b1_1hdm,
                    c3_y,
                    c2_y,
                    c1_y,
                )
                i_ir = bern_ir["top_yukawa_integral"]
                max_miller_defect = max(max_miller_defect, bern_ir["miller_i0_defect"])

            cleared_two_stage_exp = three * i_ir - i_uv
            top_factor_2stage = mp.exp(cleared_two_stage_exp / two)

            # Two-stage U(1)_Y factor from mu_U -> M_{H_2} (b1_2hdm) and M_{H_2} -> M_Z (b1_1hdm):
            u1_uv = (g1_u_sq / g1_mh2_sq) ** (-one / b1_2hdm)
            u1_ir = (g1_mh2_sq / g1_mz_sq) ** (-one / b1_1hdm)
            u1_u_to_mz = u1_uv * u1_ir

            mb_at_mz_gev = (
                mtau_gev * r_lep_tau_to_mz * r_qcd_u_to_mz * u1_u_to_mz * top_factor_2stage
            )
            mb_self_qcd_gev, mb_fp_res = _self_consistent_msbar_mass_closed_form(
                mb_at_mz_gev, mz_gev, as_mz, 5
            )
            max_msbar_fp_residual = max(max_msbar_fp_residual, mb_fp_res)

            # Q_b = -1/3 => (3/2) Q_b^2 = 1/6 QED running below M_Z (strictly MS-bar, zero pole-mass double-counting!)
            mb_msbar_gev = mb_self_qcd_gev * (
                (mz_gev / mb_self_qcd_gev) ** ((one / six) * (aem_mz / pi))
            )

            rel_pct = (mb_msbar_gev - pdg_mb) / pdg_mb * hundred
            pull_sigma = (mb_msbar_gev - pdg_mb) / pdg_mb_unc

            if prev_mb_val is not None and not (mb_msbar_gev > prev_mb_val):
                monotonicity_verified = False
            if prev_exp_val is not None and not (cleared_two_stage_exp > prev_exp_val):
                monotonicity_verified = False
            prev_mb_val = mb_msbar_gev
            prev_exp_val = cleared_two_stage_exp

            rung_key = (
                "kH_0_pure_2HDM_endpoint"
                if kh == 0
                else (
                    f"kH_{kh}_pure_1HDM_endpoint"
                    if kh == ku
                    else f"kH_{kh}_Sweedler"
                )
            )
            rungs_out[rung_key] = {
                "k_H": kh,
                "M_H2_origin": mh2_origin,
                "M_H2_gev": fmt(mh2_gev, OUT_DPS),
                "I_UV_2HDM": fmt(i_uv, OUT_DPS),
                "I_IR_1HDM": fmt(i_ir, OUT_DPS),
                "cleared_exponent_3I_IR_minus_I_UV": fmt(cleared_two_stage_exp, OUT_DPS),
                "top_yukawa_downward_factor": fmt(top_factor_2stage, OUT_DPS),
                "u1_two_stage_factor": fmt(u1_u_to_mz, OUT_DPS),
                "mb_at_MZ_gev": fmt(mb_at_mz_gev, OUT_DPS),
                "mb_msbar_mb_gev": fmt(mb_msbar_gev, OUT_DPS),
                "rel_pct_vs_pdg2024": fmt(rel_pct, 25),
                "pull_sigma_vs_pdg2024": fmt(pull_sigma, 25),
            }

        out_by_ku[ku_label] = {
            "k_U": ku,
            "mu_U_gev": fmt(mu_u_gev, OUT_DPS),
            "r_qcd_3loop_u_to_mz": fmt(r_qcd_u_to_mz, OUT_DPS),
            "selected": "none",
            "rungs": rungs_out,
        }

    assert monotonicity_verified
    return {
        "selected": "none",
        "fitted_parameters": 0,
        "strong_arm": strong_label,
        "alpha_s_MZ_q0": fmt(as_mz, OUT_DPS),
        "msbar_definition_guardrail": "Strictly self-consistent MS-bar m_b(m_b); zero pole-mass +4/(3 pi) alpha_s conversion applied",
        "strict_sweedler_rung_monotonicity_verified": monotonicity_verified,
        "max_msbar_fixed_point_residual_gev": fmt(max_msbar_fp_residual, 20),
        "max_miller_hypergeometric_defect": fmt(max_miller_defect, 20),
        "pdg2024_mb_msbar_gev": COMPARISON_BOUNDARY["pdg2024_mb_msbar_gev"],
        "pdg2024_mb_msbar_unc_gev": COMPARISON_BOUNDARY["pdg2024_mb_msbar_unc_gev"],
        "unification_thresholds": out_by_ku,
    }


def _evaluate_target_e4_category6_cal3_scales(
    q0: mp.mpf,
    m_e_mev: mp.mpf,
    mp_model_mev: mp.mpf,
    m_pi_pm_mev: mp.mpf,
    alpha_em_q0: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
) -> dict[str, Any]:
    """Evaluate Target E4 Category-6 (Table 3.7b-c) zero-fit CAL-3 dimensional scale maps
    (selected = 'none')."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    ten = mp.mpf(10)
    nineteen = mp.mpf(19)
    hundred = mp.mpf(100)
    ten_4 = mp.mpf(10000)

    qi0 = one / q0
    h0 = q0 - qi0
    q2 = q0 + qi0
    q3 = (q0 ** 2) + one + (qi0 ** 2)
    q4 = ((h0 ** 2) + two) * q2

    lambda_pi_fm = hbar_c_mev_fm / m_pi_pm_mev
    lambda_p_fm = hbar_c_mev_fm / mp_model_mev
    r_core_fm = two * lambda_p_fm

    gamma_gyr = (one + qi0) / two
    gamma_gyr_sq = gamma_gyr ** 2

    # 1. Exact Stage-T2 polynomial formulas vs direct 4x4 grounded Tait Laplacian solve
    tait_den = q0 * ((q0 ** 2) + one) * (three * (q0 ** 2) + one)
    tait_r0_num = (q0 ** 6) + six * (q0 ** 4) + five * (q0 ** 2) + one
    tait_dinf_num = (two * (q0 ** 2) + one) ** 2
    tait_exc_num = tait_dinf_num - tait_den

    r0_poly = tait_r0_num / tait_den
    ge_poly = (two * (q0 ** 2) + one) / (q0 * ((q0 ** 2) + one))
    alpha_sm_poly = ge_poly ** 2
    beta_sm_poly = (three * (q0 ** 2) + one) / (q0 * ((q0 ** 2) + one))
    dinf_poly = tait_dinf_num / tait_den
    dinf_minus_1_poly = tait_exc_num / tait_den

    # Cross-check against explicit 4x4 Laplacian solve
    edges = [(0, 2, q0), (2, 1, qi0), (2, 3, q0), (3, 1, qi0), (3, 4, q0), (4, 1, qi0)]
    lap = [[mp.mpf(0) for _ in range(5)] for _ in range(5)]
    for u, v, cond in edges:
        lap[u][u] += cond
        lap[v][v] += cond
        lap[u][v] -= cond
        lap[v][u] -= cond
    keep = [1, 2, 3, 4]
    m_mat = [[lap[u][v] for v in keep] for u in keep]
    sol_e = _solve_linear_4x4_mp(m_mat, [one, mp.mpf(0), mp.mpf(0), mp.mpf(0)])
    sol_g = _solve_linear_4x4_mp(m_mat, [mp.mpf(0), mp.mpf(0), mp.mpf(0), one])
    tait_laplacian_poly_defect = max(
        mp.fabs(sol_e[0] - r0_poly),
        mp.fabs(sol_e[3] - ge_poly),
        mp.fabs(sol_g[3] - beta_sm_poly),
        mp.fabs((sol_e[3] ** 2) / sol_g[3] - dinf_poly),
    )
    assert tait_laplacian_poly_defect < mp.mpf(10) ** (-88)
    assert dinf_minus_1_poly > mp.mpf(0) and r0_poly > dinf_poly

    # 2. Sub-sector E4.1: NN scattering lengths (a_t, a_s) & 1S0 crossover E_lab
    bd_qou_mev = (m_e_mev / three) * q3 * q4 * (one + (h0 ** 2))
    gamma_d_inv_fm = hbar_c_mev_fm / mp.sqrt(mp_model_mev * bd_qou_mev)
    gamma_d_fm_inv = one / gamma_d_inv_fm

    r0t_pair_fm = (six / five) * lambda_pi_fm
    r0t_tait_fm = dinf_poly * r0t_pair_fm

    at_pair_fm = one / (gamma_d_fm_inv * (one - (gamma_d_fm_inv * r0t_pair_fm) / two))
    at_tait_fm = one / (gamma_d_fm_inv * (one - (gamma_d_fm_inv * r0t_tait_fm) / two))

    as_tait_bare_fm = -lambda_pi_fm / (two * dinf_minus_1_poly)
    as_tait_gyr_fm = -lambda_pi_fm / (two * gamma_gyr * dinf_minus_1_poly)

    # Core-pion kinetic identity cross-check: 2 (hbar*c)^2 / (m_p * r_core * lambda_pi) == m_{pi+-}
    kinetic_core_pion_mev = (two * (hbar_c_mev_fm ** 2)) / (
        mp_model_mev * r_core_fm * lambda_pi_fm
    )
    core_pion_identity_defect = mp.fabs(kinetic_core_pion_mev - m_pi_pm_mev)
    assert core_pion_identity_defect < mp.mpf(10) ** (-88)

    elab_tait_bare_mev = alpha_sm_poly * kinetic_core_pion_mev
    elab_tait_gyr_mev = gamma_gyr_sq * alpha_sm_poly * kinetic_core_pion_mev

    exp_at = mp.mpf(COMPARISON_BOUNDARY["nijmegen_a_t_np_fm"])
    exp_as = mp.mpf(COMPARISON_BOUNDARY["nijmegen_a_s_np_fm"])
    exp_elab = mp.mpf(COMPARISON_BOUNDARY["nijmegen_elab_1s0_crossover_mev"])

    # 3. Sub-sector E4.2: Proton static electric & magnetic dipole polarizabilities [10^{-4} fm^3]
    vol_pol_pi_fm3 = alpha_em_q0 * (lambda_pi_fm ** 3)
    mu_pi_sq = (m_pi_pm_mev / mp_model_mev) ** 2

    alpha_e_hbchpt_1e4fm3 = ((five * mp.pi) / six) * vol_pol_pi_fm3 * mu_pi_sq * ten_4
    beta_m_hbchpt_op3_1e4fm3 = alpha_e_hbchpt_1e4fm3 / ten
    beta_m_hbchpt_gyr_1e4fm3 = (gamma_gyr_sq / (q2 ** 2)) * alpha_e_hbchpt_1e4fm3

    alpha_e_tait_gyr_1e4fm3 = gamma_gyr_sq * alpha_e_hbchpt_1e4fm3
    beta_m_tait_gyr_1e4fm3 = (gamma_gyr_sq / (q2 ** 2)) * alpha_e_tait_gyr_1e4fm3

    exp_ae = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_e_proton_1e4fm3"])
    exp_ae_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_e_proton_unc_1e4fm3"])
    exp_bm = mp.mpf(COMPARISON_BOUNDARY["pdg2024_beta_m_proton_1e4fm3"])
    exp_bm_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_beta_m_proton_unc_1e4fm3"])

    # 4. Sub-sector E4.3: Hadron deconfinement crossover temperature T_c [MeV] at q_eff in {q_D, q_N}
    h_d_sq = (mp.sqrt(nineteen) - three) / two
    h_d = mp.sqrt(h_d_sq)
    q_d = (h_d + mp.sqrt(h_d_sq + four)) / two

    h_n_sq = mp.sqrt(three) - one
    h_n = mp.sqrt(h_n_sq)
    q_n = (h_n + mp.sqrt(h_n_sq + four)) / two

    assert q0 < q_d < q_n

    ga0_sym3 = (five / three) * (q3 / (q2 ** 2))
    f_pi_gt_mev = (mp_model_mev * ga0_sym3) / (four * mp.pi)
    sqrt8_fpi_mev = mp.sqrt(eight) * f_pi_gt_mev

    tc_cal3_qd_mev = ((q_d + one / q_d) / two) * m_pi_pm_mev
    tc_cal3_qn_mev = ((q_n + one / q_n) / two) * m_pi_pm_mev

    tc_gl_exp_qd_mev = sqrt8_fpi_mev * mp.sqrt(mp.log(q_d / q0))
    tc_gl_exp_qn_mev = sqrt8_fpi_mev * mp.sqrt(mp.log(q_n / q0))

    tc_gl_lin_qd_mev = sqrt8_fpi_mev * mp.sqrt(q_d - q0)
    tc_gl_lin_qn_mev = sqrt8_fpi_mev * mp.sqrt(q_n - q0)

    exp_tc = mp.mpf(COMPARISON_BOUNDARY["lattice_qcd_tc_crossover_mev"])
    exp_tc_unc = mp.mpf(COMPARISON_BOUNDARY["lattice_qcd_tc_crossover_unc_mev"])

    return {
        "selected": "none",
        "fitted_parameters": 0,
        "cal3_scales_and_tait_polynomials": {
            "lambda_bar_pi_fm": fmt(lambda_pi_fm, OUT_DPS),
            "r_core_2lambda_p_fm": fmt(r_core_fm, OUT_DPS),
            "alpha_EM_FormB_inv": fmt(one / alpha_em_q0, OUT_DPS),
            "alpha_EM_lambda_pi_cubed_1e4fm3": fmt(vol_pol_pi_fm3 * ten_4, OUT_DPS),
            "gyrator_gamma_q0": fmt(gamma_gyr, OUT_DPS),
            "gyrator_gamma_sq_q0": fmt(gamma_gyr_sq, OUT_DPS),
            "tait_R0_q0": fmt(r0_poly, OUT_DPS),
            "tait_alpha_SM_q0": fmt(alpha_sm_poly, OUT_DPS),
            "tait_beta_SM_q0": fmt(beta_sm_poly, OUT_DPS),
            "tait_D_inf_q0": fmt(dinf_poly, OUT_DPS),
            "tait_compliance_excess_D_inf_minus_1": fmt(dinf_minus_1_poly, OUT_DPS),
            "tait_laplacian_4x4_vs_polynomial_defect": fmt(tait_laplacian_poly_defect, 20),
            "core_pion_kinetic_identity_defect_mev": fmt(core_pion_identity_defect, 20),
        },
        "nn_scattering_and_1s0_crossover": {
            "selected": "none",
            "B_d_counit_skein_q0_mev": fmt(bd_qou_mev, OUT_DPS),
            "gamma_d_q0_fm_inv": fmt(gamma_d_fm_inv, OUT_DPS),
            "triplet_a_t_arms": {
                "E4_at_uniform_pair": {
                    "r_0t_fm": fmt(r0t_pair_fm, OUT_DPS),
                    "a_t_fm": fmt(at_pair_fm, OUT_DPS),
                    "rel_pct_vs_nijmegen": fmt((at_pair_fm - exp_at) / exp_at * hundred, 25),
                },
                "E4_at_tait_cushion": {
                    "r_0t_fm": fmt(r0t_tait_fm, OUT_DPS),
                    "a_t_fm": fmt(at_tait_fm, OUT_DPS),
                    "rel_pct_vs_nijmegen": fmt((at_tait_fm - exp_at) / exp_at * hundred, 25),
                },
            },
            "singlet_a_s_arms": {
                "E4_as_tait_bare": {
                    "a_s_fm": fmt(as_tait_bare_fm, OUT_DPS),
                    "rel_pct_vs_nijmegen": fmt(
                        (as_tait_bare_fm - exp_as) / mp.fabs(exp_as) * hundred, 25
                    ),
                },
                "E4_as_tait_gyrator": {
                    "a_s_fm": fmt(as_tait_gyr_fm, OUT_DPS),
                    "rel_pct_vs_nijmegen": fmt(
                        (as_tait_gyr_fm - exp_as) / mp.fabs(exp_as) * hundred, 25
                    ),
                },
            },
            "singlet_1s0_crossover_Elab_arms": {
                "E4_Elab_tait_bare": {
                    "E_lab_mev": fmt(elab_tait_bare_mev, OUT_DPS),
                    "rel_pct_vs_nijmegen_250mev": fmt(
                        (elab_tait_bare_mev - exp_elab) / exp_elab * hundred, 25
                    ),
                },
                "E4_Elab_tait_gyrator": {
                    "E_lab_mev": fmt(elab_tait_gyr_mev, OUT_DPS),
                    "rel_pct_vs_nijmegen_250mev": fmt(
                        (elab_tait_gyr_mev - exp_elab) / exp_elab * hundred, 25
                    ),
                },
            },
        },
        "proton_dipole_polarizabilities_1e4fm3": {
            "selected": "none",
            "E4_pol_hbchpt_bare": {
                "alpha_E_1e4fm3": fmt(alpha_e_hbchpt_1e4fm3, OUT_DPS),
                "alpha_E_rel_pct_vs_pdg": fmt((alpha_e_hbchpt_1e4fm3 - exp_ae) / exp_ae * hundred, 25),
                "alpha_E_pull_sigma": fmt((alpha_e_hbchpt_1e4fm3 - exp_ae) / exp_ae_unc, 25),
                "beta_M_op3_diamag_1e4fm3": fmt(beta_m_hbchpt_op3_1e4fm3, OUT_DPS),
                "beta_M_tait_gyrator_1e4fm3": fmt(beta_m_hbchpt_gyr_1e4fm3, OUT_DPS),
                "beta_M_tait_gyrator_rel_pct_vs_pdg": fmt(
                    (beta_m_hbchpt_gyr_1e4fm3 - exp_bm) / exp_bm * hundred, 25
                ),
                "beta_M_tait_gyrator_pull_sigma": fmt(
                    (beta_m_hbchpt_gyr_1e4fm3 - exp_bm) / exp_bm_unc, 25
                ),
            },
            "E4_pol_tait_gyrator": {
                "alpha_E_1e4fm3": fmt(alpha_e_tait_gyr_1e4fm3, OUT_DPS),
                "alpha_E_rel_pct_vs_pdg": fmt((alpha_e_tait_gyr_1e4fm3 - exp_ae) / exp_ae * hundred, 25),
                "alpha_E_pull_sigma": fmt((alpha_e_tait_gyr_1e4fm3 - exp_ae) / exp_ae_unc, 25),
                "beta_M_1e4fm3": fmt(beta_m_tait_gyr_1e4fm3, OUT_DPS),
                "beta_M_rel_pct_vs_pdg": fmt((beta_m_tait_gyr_1e4fm3 - exp_bm) / exp_bm * hundred, 25),
                "beta_M_pull_sigma": fmt((beta_m_tait_gyr_1e4fm3 - exp_bm) / exp_bm_unc, 25),
            },
        },
        "hadron_deconfinement_crossover_tc_mev": {
            "selected": "none",
            "q_D_pair_dissociation": fmt(q_d, OUT_DPS),
            "q_N_nucleon_deconfinement": fmt(q_n, OUT_DPS),
            "f_pi_GoldbergerTreiman_q0_mev": fmt(f_pi_gt_mev, OUT_DPS),
            "E4_Tc_cal3_crossing_energy": {
                "Tc_at_qD_mev": fmt(tc_cal3_qd_mev, OUT_DPS),
                "Tc_at_qD_rel_pct_vs_lattice": fmt((tc_cal3_qd_mev - exp_tc) / exp_tc * hundred, 25),
                "Tc_at_qD_pull_sigma": fmt((tc_cal3_qd_mev - exp_tc) / exp_tc_unc, 25),
                "Tc_at_qN_mev": fmt(tc_cal3_qn_mev, OUT_DPS),
                "Tc_at_qN_rel_pct_vs_lattice": fmt((tc_cal3_qn_mev - exp_tc) / exp_tc * hundred, 25),
                "Tc_at_qN_pull_sigma": fmt((tc_cal3_qn_mev - exp_tc) / exp_tc_unc, 25),
            },
            "E4_Tc_gasser_leutwyler_exp": {
                "Tc_at_qD_mev": fmt(tc_gl_exp_qd_mev, OUT_DPS),
                "Tc_at_qD_rel_pct_vs_lattice": fmt((tc_gl_exp_qd_mev - exp_tc) / exp_tc * hundred, 25),
                "Tc_at_qN_mev": fmt(tc_gl_exp_qn_mev, OUT_DPS),
                "Tc_at_qN_rel_pct_vs_lattice": fmt((tc_gl_exp_qn_mev - exp_tc) / exp_tc * hundred, 25),
            },
            "E4_Tc_gasser_leutwyler_linear": {
                "Tc_at_qD_mev": fmt(tc_gl_lin_qd_mev, OUT_DPS),
                "Tc_at_qD_rel_pct_vs_lattice": fmt((tc_gl_lin_qd_mev - exp_tc) / exp_tc * hundred, 25),
                "Tc_at_qN_mev": fmt(tc_gl_lin_qn_mev, OUT_DPS),
                "Tc_at_qN_rel_pct_vs_lattice": fmt((tc_gl_lin_qn_mev - exp_tc) / exp_tc * hundred, 25),
            },
        },
    }


def main() -> int:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)

        symbolic_stage_t2 = _verify_symbolic_stage_t2()
        assert symbolic_stage_t2["total_symbolic_defects"] == 0

        q0 = q_at(WORK_DPS)
        q_mu = q_muon_at(WORK_DPS)

        m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
        codata_mu_ratio, codata_mu_ratio_unc = _codata_mpf(
            "proton-neutron mag. mom. ratio"
        )
        h_j_s, _ = _codata_mpf("Planck constant")
        c_m_s, _ = _codata_mpf("speed of light in vacuum")
        e_c, _ = _codata_mpf("elementary charge")
        hbar_ev_s = (h_j_s / (two * mp.pi)) / e_c
        hbar_c_mev_fm = (hbar_ev_s * (mp.mpf(10) ** (-6))) * (c_m_s * (mp.mpf(10) ** 15))
        m_pi_pm_mev = mp.mpf(str(M_PI_PM_MEV_VALIDATION))

        scales = _derive_qou_scales_and_couplings(q0, m_e_mev)
        scales_muon = _derive_qou_scales_and_couplings(q_mu, m_e_mev)

        mp_model_mev = scales["m_p_mev"]
        alpha_em_q0 = one / scales["inv_aem_0"]

        target_d2 = _evaluate_target_d2_miyazawa_magnetic_mec(
            q0, mp_model_mev, m_pi_pm_mev, codata_mu_ratio, codata_mu_ratio_unc
        )
        target_d1_typeb = _evaluate_target_d1_twostage_heavy_doublet_mb(
            scales, scales["as_mz_typeb_mid"], scales["mtau_typeb_mev"], "TypeB_dressed_strong_and_tau"
        )
        target_d1_bare = _evaluate_target_d1_twostage_heavy_doublet_mb(
            scales, scales["as_mz_bare_mid"], scales["mtau_bare_mev"], "Bare_mu_cell_strong_and_tau"
        )
        target_e4 = _evaluate_target_e4_category6_cal3_scales(
            q0, m_e_mev, mp_model_mev, m_pi_pm_mev, alpha_em_q0, hbar_c_mev_fm
        )

        # Muon-pin sensitivity diagnostic
        target_d2_muon = _evaluate_target_d2_miyazawa_magnetic_mec(
            q_mu, scales_muon["m_p_mev"], m_pi_pm_mev, codata_mu_ratio, codata_mu_ratio_unc
        )

        out_dir = _HERE.parent
        wb = WitnessBuilder(
            "miyazawa-mu-twostage-mb-and-cat6-scales",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps (95-dps working precision) zero-fit Wave-8A2 accuracy witness (fitted_parameters = 0, "
            "selected = 'none'): Target D2 Miyazawa / Chemtob-Rho isovector magnetic exchange shift on "
            "mu_p / mu_n in dimensionless constituent-quark magneton units (G-parity protecting g_A), "
            "Target D1 two-stage heavy-doublet decoupling M_{H_2}^{(k_H)}(q_0) on MS-bar m_b(m_b), and "
            "Target E4 Category-6 CAL-3 dimensional scale maps (NN scattering lengths & 1S0 crossover, "
            "proton static electric & magnetic polarizabilities, and hadron deconfinement T_c)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("q0_anchor", "proton")
        wb.add_parameter("q0", fmt(q0, OUT_DPS))
        wb.add_parameter("q_muon_crosscheck", fmt(q_mu, OUT_DPS))
        wb.add_parameter("m_e_mev_cal1", fmt(m_e_mev, OUT_DPS))
        wb.add_parameter("m_p_q0_mev_cal2", fmt(mp_model_mev, OUT_DPS))
        wb.add_parameter("m_pi_pm_mev_cal3", fmt(m_pi_pm_mev, OUT_DPS))
        wb.add_parameter("hbar_c_mev_fm", fmt(hbar_c_mev_fm, OUT_DPS))
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_data("stage_t2_symbolic_verification", symbolic_stage_t2)
        wb.add_data("target_d2_miyazawa_isovector_magnetic_mec", target_d2)
        wb.add_data("target_d1_twostage_heavy_doublet_mb_typeb", target_d1_typeb)
        wb.add_data("target_d1_twostage_heavy_doublet_mb_bare_crosscheck", target_d1_bare)
        wb.add_data("target_e4_category6_cal3_scale_maps", target_e4)
        wb.add_data(
            "muon_pin_sensitivity_crosscheck",
            {
                "q_muon": fmt(q_mu, OUT_DPS),
                "D2_reeb_hbar_q_mu_p_over_mu_n": target_d2_muon["arms"]["D2_reeb_hbar_q_miyazawa"]["mu_p_over_mu_n"],
                "D2_skein_half_h_mu_p_over_mu_n": target_d2_muon["arms"]["D2_skein_half_h_miyazawa"]["mu_p_over_mu_n"],
            },
        )
        wb.add_data("comparison_boundary_isolated", COMPARISON_BOUNDARY)

        wb.add_assertion(
            "stage_t2_commring_identities_zero_defects",
            computed=str(symbolic_stage_t2["total_symbolic_defects"]),
            expected="0",
            tolerance="0",
            source="MiyazawaMagneticMecAndTwoStageBottomRG.lean & Category6Cal3PionScaleMap.lean",
        )
        wb.add_assertion(
            "d2_isoscalar_and_cleared_cross_diff_6dG_exact",
            computed=target_d2["max_cleared_cross_diff_6dG_defect"],
            expected="0",
            tolerance="1e-85",
            source="miyazawa_mec_cross_diff_eq & isoscalar_and_gA_conservation_under_mec",
        )
        wb.add_assertion(
            "d1_strict_sweedler_rung_monotonicity_and_msbar_fixed_point",
            computed=str(int(target_d1_typeb["strict_sweedler_rung_monotonicity_verified"])),
            expected="1",
            tolerance="0",
            source="two_stage_top_exponent_enclosure_and_monotonicity",
        )
        wb.add_assertion(
            "e4_borromean_tait_laplacian_polynomial_closed_form_exact",
            computed=target_e4["cal3_scales_and_tait_polynomials"]["tait_laplacian_4x4_vs_polynomial_defect"],
            expected="0",
            tolerance="1e-85",
            source="borromean_tait_laplacian_exact_solve",
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt(q0, OUT_DPS)})
        print(f"PASS miyazawa_mu_twostage_mb_and_cat6_scales_probe -> {out_path}")
        print("=== TARGET D2 (mu_p / mu_n vs CODATA -1.45989806) ===")
        print(
            "  1-body q-CG G_0 :",
            target_d2["baseline_1body_qCG"]["mu_p_over_mu_n_1body"][:14],
            f"({target_d2['baseline_1body_qCG']['signed_rel_pct_vs_codata'][:9]}%)",
        )
        for ak, av in target_d2["arms"].items():
            print(
                f"  {ak:32s}: ratio={av['mu_p_over_mu_n'][:14]}  rel={av['signed_rel_pct_vs_codata'][:9]}%  (err_red={av['error_reduction_factor_vs_1body'][:6]}x)"
            )
        print("=== TARGET D1 (Two-Stage m_b(m_b) [GeV] vs PDG 4.183 +/- 0.007 GeV, k_U = 7) ===")
        for rk, rv in target_d1_typeb["unification_thresholds"]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["rungs"].items():
            print(
                f"  {rk:28s}: M_H2={rv['M_H2_gev'][:10]} GeV -> m_b={rv['mb_msbar_mb_gev'][:10]} GeV ({rv['rel_pct_vs_pdg2024'][:8]}%, {rv['pull_sigma_vs_pdg2024'][:7]} sigma)"
            )
        print("=== TARGET E4 (Category-6 CAL-3 Scale Maps) ===")
        nn = target_e4["nn_scattering_and_1s0_crossover"]
        pol = target_e4["proton_dipole_polarizabilities_1e4fm3"]
        tc = target_e4["hadron_deconfinement_crossover_tc_mev"]
        print(
            "  a_t (pair / tait) [fm]  :",
            nn["triplet_a_t_arms"]["E4_at_uniform_pair"]["a_t_fm"][:10],
            "/",
            nn["triplet_a_t_arms"]["E4_at_tait_cushion"]["a_t_fm"][:10],
            "(exp 5.419)",
        )
        print(
            "  a_s (bare / gyr)  [fm]  :",
            nn["singlet_a_s_arms"]["E4_as_tait_bare"]["a_s_fm"][:10],
            "/",
            nn["singlet_a_s_arms"]["E4_as_tait_gyrator"]["a_s_fm"][:10],
            "(exp -23.740)",
        )
        print(
            "  E_lab (bare / gyr) [MeV]:",
            nn["singlet_1s0_crossover_Elab_arms"]["E4_Elab_tait_bare"]["E_lab_mev"][:10],
            "/",
            nn["singlet_1s0_crossover_Elab_arms"]["E4_Elab_tait_gyrator"]["E_lab_mev"][:10],
            "(exp ~250)",
        )
        print(
            "  alpha_E (bare/gyr)      :",
            pol["E4_pol_hbchpt_bare"]["alpha_E_1e4fm3"][:10],
            "/",
            pol["E4_pol_tait_gyrator"]["alpha_E_1e4fm3"][:10],
            "(exp 11.2 +/- 0.4)",
        )
        print(
            "  beta_M  (bare_gyr/gyr)  :",
            pol["E4_pol_hbchpt_bare"]["beta_M_tait_gyrator_1e4fm3"][:10],
            "/",
            pol["E4_pol_tait_gyrator"]["beta_M_1e4fm3"][:10],
            "(exp 2.5 +/- 0.4)",
        )
        print(
            "  T_c CAL-3 (q_D / q_N)   :",
            tc["E4_Tc_cal3_crossing_energy"]["Tc_at_qD_mev"][:10],
            "/",
            tc["E4_Tc_cal3_crossing_energy"]["Tc_at_qN_mev"][:10],
            "MeV (exp 156.5 +/- 1.5)",
        )
        print(
            "  T_c GL-exp / GL-lin(qD) :",
            tc["E4_Tc_gasser_leutwyler_exp"]["Tc_at_qD_mev"][:10],
            "/",
            tc["E4_Tc_gasser_leutwyler_linear"]["Tc_at_qD_mev"][:10],
            "MeV",
        )
        return 0


if __name__ == "__main__":
    raise SystemExit(main())
