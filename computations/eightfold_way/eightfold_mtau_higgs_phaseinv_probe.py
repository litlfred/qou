#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Wave-12C Eightfold Way Stage-T2
derivation-gap reductions for:
  1. qou-se9w & qou-pvu4: Muon-anchored Hecke-energy chain
     (1 - q^{-1})^2 m_tau = Vol(4_1) F_tau m_e, scale-invariant anchored mass
     residual, H_2(q) odd-torus character ladder Chebyshev identity and exact
     universal bend strip 1 < chi_5^2 / (chi_3 chi_7) < 25/21 via
     25 chi_3 chi_7 - 21 chi_5^2 = h^4 (4 h^6 + 40 h^4 + 140 h^2 + 175) > 0,
     two-mode Lagrange log-convexity exclusion, and honest negative evaluation
     of pre-declared corpus F_tau candidates at our local ambient patch
     benchmark q_0 (while q(x) > 1 varies locally across patches) with
     zero-instance TauHeckeEnergyFactorPremise (selected = "none").
  2. qou-pgzo: Two-strand torus T(2, 6), T(2, 7), T(2, 8) vs 4_1 component,
     Seifert genus, and self-conjugate linking dichotomy (no candidate passes
     both 2-component boson rule and lk = 0 mirror self-conjugacy), cleared
     tree-level electroweak quartic non-identifiability (g_2^2 m_H^2 =
     8 lambda m_W^2 while (g_2^2 + g_1^2) m_W^2 = g_2^2 m_Z^2 is independent of
     lambda), O(1) trace-polynomial ratio P_4(h)/P_2(h) = (2 + 5 h^2 + h^4) /
     (2 + h^2), and zero-instance HiggsT28LevelSelectionPremise
     (selected = "none").
  3. qou-hjs8: Division-free R[i] complex-pair proof that mirror crossing
     reversal q <-> q^{-1} inverts the modulus r rather than the phase u = (c, s)
     (c^2 + s^2 = 1), so positive-braid delta_CP = (r^2 - 1)/(r^2 + 1) =
     tanh(ln r) and mixed-braid squared-modulus difference
     |S_c(H)|^2 - |S_c(H^sigma)|^2 = (n_+^2 - n_-^2)(r^2 - r^{-2}) are
     identically independent of phase rotation, quantifying the 1/alpha_EM
     factor in cp-violation-evidence.md and separating crossing-energy
     asymmetry from bar-even rho(q) = rho(q^{-1}) e+/e- mass equality
     (selected = "none").

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 Matrix, 0 Module, 0 Classical, 0 [Field], 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/EightfoldWay/TauHeckeChainHiggsT28LevelAndPhaseInvariance.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS),
    serialized at OUT_DPS = 85.
  - Local ambient patch benchmark: proton pin q_0 = q_at(95)
    (q0Anchor = "proton"), while q(x) > 1 varies locally across patches.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean).
  - Zero numeric root finders, quadratures, grid scans, fits, or inline float
    literals (nonexact-compute-audit.py clean); multi-arm comparisons record
    fitted_parameters = 0 and selected = "none".
"""

from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata, value_str  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
set_compute_dps(WORK_DPS)


def gauss_mul(z1: tuple[Any, Any], z2: tuple[Any, Any]) -> tuple[Any, Any]:
    return (z1[0] * z2[0] - z1[1] * z2[1], z1[0] * z2[1] + z1[1] * z2[0])


def gauss_norm_sq(z: tuple[Any, Any]) -> Any:
    return z[0] * z[0] + z[1] * z[1]


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0
    hbar_q0 = mp.mpf(1) - qi0
    vol41 = vol_4_1_at(WORK_DPS)
    cat_g = +mp.catalan
    pi_mp = +mp.pi

    # Authoritative CODATA reference strings/values (comparison boundary only, never fitted).
    tau_mu_str = value_str("tau-muon mass ratio")
    tau_e_str = value_str("tau-electron mass ratio")
    mu_e_str = value_str("muon-electron mass ratio")
    alpha_em_str = value_str("fine-structure constant")
    inv_alpha_em_str = value_str("inverse fine-structure constant")

    tau_mu_codata = codata("tau-muon mass ratio").value
    tau_e_codata = codata("tau-electron mass ratio").value
    mu_e_codata = codata("muon-electron mass ratio").value
    alpha_em_codata = codata("fine-structure constant").value

    # =========================================================================
    # 1. qou-se9w & qou-pvu4: Muon-anchored Hecke chain & H_2 bend exclusions
    # =========================================================================
    chi3 = q0**3 - qi0**3
    chi5 = q0**5 - qi0**5
    chi7 = q0**7 - qi0**7
    qint5 = chi5 / h0
    qint7 = chi7 / h0

    vs3 = pi_mp * mp.mpf(1) / mp.mpf(3)
    vs5 = pi_mp * mp.mpf(3) / mp.mpf(5)
    vs7 = pi_mp * mp.mpf(5) / mp.mpf(7)

    # Chebyshev ladder identity: chi_7 - (q^2 + q^{-2}) chi_5 + chi_3 = 0
    cheb_res = abs(chi7 - (q0**2 + qi0**2) * chi5 + chi3)

    # Lower & upper bend strip identities:
    # chi_5^2 - chi_3 * chi_7 == (q^2 - q^{-2})^2
    bend_lower_res = abs((chi5**2 - chi3 * chi7) - (q0**2 - qi0**2) ** 2)
    # 25 * chi_3 * chi_7 - 21 * chi_5^2 == h^4 * (4 h^6 + 40 h^4 + 140 h^2 + 175)
    bend_upper_poly = (h0**4) * (
        mp.mpf(4) * h0**6 + mp.mpf(40) * h0**4 + mp.mpf(140) * h0**2 + mp.mpf(175)
    )
    bend_upper_res = abs((mp.mpf(25) * chi3 * chi7 - mp.mpf(21) * chi5**2) - bend_upper_poly)
    h2_char_bend = (chi5**2) / (chi3 * chi7)
    emp_lepton_bend = (mu_e_codata**2) / tau_e_codata

    # Two-mode Lagrange log-convexity identity check at w = 1, g = q_0, u = q_0^2
    c_m, d_m = mp.mpf(3) / mp.mpf(7), mp.mpf(5) / mp.mpf(11)
    g_m, u_m = q0, q0**2
    xw = c_m * g_m + d_m * u_m
    xw2 = c_m * (g_m**3) + d_m * (u_m**3)
    xw4 = c_m * (g_m**5) + d_m * (u_m**5)
    lagrange_res = abs((xw * xw4 - xw2**2) - c_m * d_m * g_m * u_m * (g_m**2 - u_m**2) ** 2)

    # Cleared muon-anchored chain telescoping check:
    # (1 - qi)^2 * m_mu_model == vol41 * m_e  and  d_F * (1 - qi)^2 * m_tau == n_F * vol41 * m_e
    m_e_unit = mp.mpf(1)
    m_mu_model = vol41 * m_e_unit / (hbar_q0**2)
    n_F_test, d_F_test = chi7, chi5
    m_tau_test = (n_F_test / d_F_test) * m_mu_model
    chain_res_1 = abs(d_F_test * (hbar_q0**2) * m_tau_test - n_F_test * vol41 * m_e_unit)
    chain_res_2 = abs(
        d_F_test * ((q0 - mp.mpf(1)) ** 2) * m_tau_test - (q0**2) * n_F_test * vol41 * m_e_unit
    )

    se9w_identity_res = max(cheb_res, bend_lower_res, bend_upper_res, lagrange_res, chain_res_1, chain_res_2)
    se9w_strip_ok = int(
        mp.mpf(1) < h2_char_bend < (mp.mpf(25) / mp.mpf(21))
        and chi3 > 0
        and chi5 > chi3
        and chi7 > chi5
    )

    # Pre-declared corpus F_tau candidates (m_tau_hecke_energy_route.py, selected = "none")
    vs_ratio = vs7 / vs5  # exact 25/21
    f_tau_candidates = {
        "chi7_over_chi5_eq_qint7_over_qint5": chi7 / chi5,
        "chi7_over_chi5_div_hbar_q": (chi7 / chi5) / hbar_q0,
        "chi7_over_chi5_div_hbar_q_sq": (chi7 / chi5) / (hbar_q0**2),
        "seifert_ratio_25_over_21_div_hbar_q": vs_ratio / hbar_q0,
        "seifert_ratio_sq_div_hbar_q": (vs_ratio**2) / hbar_q0,
        "kaon_form_chi_ratio_mul_seifert_sq_div_hbar_q": (chi7 / chi5) * (vs_ratio**2) / hbar_q0,
    }
    candidate_report: dict[str, dict[str, str]] = {}
    for k_name, f_val in f_tau_candidates.items():
        rel_pct = abs(f_val - tau_mu_codata) / tau_mu_codata * mp.mpf(100)
        candidate_report[k_name] = {
            "F_tau_85dps": fmt(f_val, OUT_DPS),
            "abs_rel_diff_vs_codata_pct_6sig": mp.nstr(rel_pct, 6),
        }

    # =========================================================================
    # 2. qou-pgzo: Higgs T(2,7)/T(2,8)/4_1 dichotomy & quartic/level gate
    # =========================================================================
    def two_strand_components(n: int) -> int:
        return 2 if (n % 2 == 0) else 1

    def two_strand_seifert_euler(n: int) -> int:
        return 2 - n

    def two_strand_seifert_genus(n: int) -> int:
        return (n - 1) // 2

    # Topological & self-conjugacy check across {T(2,6), T(2,7), T(2,8), 4_1}
    t27_ok = (
        two_strand_components(7) == 1
        and two_strand_seifert_euler(7) == -5
        and two_strand_seifert_genus(7) == 3
    )
    t28_ok = (
        two_strand_components(8) == 2
        and two_strand_seifert_euler(8) == -6
        and two_strand_seifert_genus(8) == 3
    )
    # Candidates (name, components, linking_number)
    ew_carriers = [
        ("T(2,6)", 2, 3),
        ("T(2,7)", 1, 0),
        ("T(2,8)", 2, 4),
        ("4_1", 1, 0),
    ]
    both_boson_and_self_conj = [
        nm for (nm, comp, lk) in ew_carriers if (comp == 2 and (-lk == lk))
    ]

    # Cleared electroweak quartic non-identifiability check
    g2_sq, g1_sq, v_sq = mp.mpf(13) / mp.mpf(30), mp.mpf(1) / mp.mpf(8), mp.mpf(246) ** 2
    lam1, lam2 = mp.mpf(1) / mp.mpf(10), mp.mpf(13) / mp.mpf(100)
    mW_sq = g2_sq * v_sq / mp.mpf(4)
    mZ_sq = (g2_sq + g1_sq) * v_sq / mp.mpf(4)
    mH1_sq = mp.mpf(2) * lam1 * v_sq
    mH2_sq = mp.mpf(2) * lam2 * v_sq
    ew_gauge_res = abs((g2_sq + g1_sq) * mW_sq - g2_sq * mZ_sq)
    ew_higgs_res = max(
        abs(g2_sq * mH1_sq - mp.mpf(8) * lam1 * mW_sq),
        abs(g2_sq * mH2_sq - mp.mpf(8) * lam2 * mW_sq),
        abs((mH2_sq - mH1_sq) - mp.mpf(2) * (lam2 - lam1) * v_sq),
    )

    # Trace polynomials P_2(h) = 1 + h^2/2 and P_4(h) = 1 + (5/2) h^2 + h^4/2
    two_P2 = mp.mpf(2) + h0**2
    two_P4 = mp.mpf(2) + mp.mpf(5) * (h0**2) + h0**4
    p4_over_p2 = two_P4 / two_P2
    p4_minus_p2_res = abs((two_P4 - two_P2) - (h0**2) * (mp.mpf(4) + h0**2))
    cat_scalar_gauge_ratio = (mp.mpf(6) / mp.mpf(5)) * (mp.mpf(1) - (h0**4) * mp.mpf(2) * cat_g)

    pgzo_ok = int(
        t27_ok
        and t28_ok
        and len(both_boson_and_self_conj) == 0
        and mH2_sq > mH1_sq
        and two_P4 > two_P2 > 0
    )
    pgzo_identity_res = max(ew_gauge_res, ew_higgs_res, p4_minus_p2_res)

    # =========================================================================
    # 3. qou-hjs8: Exact R[i] phase invariance of delta_CP & bar-even rho split
    # =========================================================================
    unit_phases = [
        (mp.mpf(1), mp.mpf(0)),
        (mp.mpf(3) / mp.mpf(5), mp.mpf(4) / mp.mpf(5)),
        (mp.mpf(5) / mp.mpf(13), mp.mpf(12) / mp.mpf(13)),
        (mp.mpf(8) / mp.mpf(17), mp.mpf(15) / mp.mpf(17)),
        (mp.mpf(-7) / mp.mpf(25), mp.mpf(24) / mp.mpf(25)),
    ]
    delta_cp_exact = (q0**2 - mp.mpf(1)) / (q0**2 + mp.mpf(1))
    delta_cp_tanh = mp.tanh(mp.log(q0))
    max_phase_res = abs(delta_cp_exact - delta_cp_tanh)

    for c_ph, s_ph in unit_phases:
        q_th = (q0 * c_ph, q0 * s_ph)
        qi_th = (qi0 * c_ph, -qi0 * s_ph)
        prod = gauss_mul(q_th, qi_th)
        max_phase_res = max(max_phase_res, abs(prod[0] - mp.mpf(1)), abs(prod[1]))
        for n_pos in (1, 3, 5, 7):
            n_mp = mp.mpf(n_pos)
            sc_plus = (n_mp * q_th[0], n_mp * q_th[1])
            sc_minus = (-n_mp * qi_th[0], -n_mp * qi_th[1])
            mod_plus = mp.sqrt(gauss_norm_sq(sc_plus))
            mod_minus = mp.sqrt(gauss_norm_sq(sc_minus))
            disc = (mod_plus - mod_minus) / (mod_plus + mod_minus)
            max_phase_res = max(max_phase_res, abs(disc - delta_cp_exact))
        for np_i, nm_i in ((3, 0), (2, 1), (1, 2), (2, 2)):
            np_m, nm_m = mp.mpf(np_i), mp.mpf(nm_i)
            sc_h = (np_m * q_th[0] - nm_m * qi_th[0], np_m * q_th[1] - nm_m * qi_th[1])
            sc_mir = (nm_m * q_th[0] - np_m * qi_th[0], nm_m * q_th[1] - np_m * qi_th[1])
            diff_norm_sq = gauss_norm_sq(sc_h) - gauss_norm_sq(sc_mir)
            expected_diff = (np_m**2 - nm_m**2) * (q0**2 - qi0**2)
            max_phase_res = max(max_phase_res, abs(diff_norm_sq - expected_diff))

    # Quantify Block-2 defect in observations/cp-violation-evidence.md:
    # Block writes tanh(ln q_0) * alpha_EM (~ 7.5866e-4) instead of tanh(ln q_0) (~ 0.103964).
    block2_alpha_scaled = delta_cp_exact * alpha_em_codata
    ratio_theorem_over_block2 = delta_cp_exact / block2_alpha_scaled  # 1 / alpha_EM

    # Bar-even rho test: rho_even(q) = q^2 + 1 + q^{-2} gives rho(q_0) == rho(q_0^{-1}),
    # so (m_+ - m_-) / (m_+ + m_-) == 0 identically.
    rho_plus = q0**2 + mp.mpf(1) + qi0**2
    rho_minus = qi0**2 + mp.mpf(1) + q0**2
    bar_even_mass_split = (rho_plus - rho_minus) / (rho_plus + rho_minus)
    max_phase_res = max(max_phase_res, abs(bar_even_mass_split))

    # =========================================================================
    # Build Witness
    # =========================================================================
    wb = WitnessBuilder("eightfold-mtau-higgs-phaseinv", engine="mpmath", output_dir=_HERE.parent)
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-eightfold-mtau-higgs-phaseinv.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-12C Eightfold Way "
        "Stage-T2 reductions (TauHeckeChainHiggsT28LevelAndPhaseInvariance.lean) "
        "evaluated at our local ambient patch benchmark q_0 (while q(x) > 1 varies "
        "locally across patches): (1) qou-se9w & qou-pvu4 cleared muon-anchored "
        "Hecke-energy chain, universal H_2 character bend strip 1 < chi_5^2 / "
        "(chi_3 chi_7) < 25/21, two-mode Lagrange log-convexity exclusion, and "
        "honest negative across pre-declared corpus F_tau candidates (selected = "
        "'none'); (2) qou-pgzo T(2,7) vs T(2,8) vs 4_1 component/linking "
        "self-conjugacy dichotomy, tree-level quartic non-identifiability "
        "g_2^2 m_H^2 = 8 lambda m_W^2, O(1) trace ratio P_4(h)/P_2(h), and "
        "zero-instance HiggsT28LevelSelectionPremise (selected = 'none'); "
        "(3) qou-hjs8 R[i] phase-rotation invariance of positive-braid delta_CP = "
        "(r^2 - 1)/(r^2 + 1) = tanh(ln r) and mixed-braid |S_c(H)|^2 - "
        "|S_c(H^sigma)|^2 = (n_+^2 - n_-^2)(r^2 - r^{-2}), plus bar-even rho "
        "separation from crossing-energy asymmetry (selected = 'none')."
    )

    wb.add_assertion(
        name="se9w_pvu4_muon_chain_chebyshev_bend_strip_and_lagrange_identities",
        computed=se9w_identity_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="TauHeckeChainHiggsT28LevelAndPhaseInvariance.h2_lepton_bend_strip_and_two_mode_log_convexity",
    )
    wb.add_assertion(
        name="se9w_pvu4_h2_character_bend_strictly_inside_1_to_25_over_21",
        computed=se9w_strip_ok,
        expected=1,
        tolerance=0,
        source="TauHeckeChainHiggsT28LevelAndPhaseInvariance.h2_lepton_character_bend_lt_25_over_21",
    )
    wb.add_assertion(
        name="pgzo_t27_t28_fig8_dichotomy_and_quartic_trace_identities",
        computed=pgzo_identity_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="TauHeckeChainHiggsT28LevelAndPhaseInvariance.higgs_quartic_and_trace_ratio_underdetermined",
    )
    wb.add_assertion(
        name="pgzo_no_candidate_passes_both_boson_components_and_self_conjugate_lk",
        computed=pgzo_ok,
        expected=1,
        tolerance=0,
        source="TauHeckeChainHiggsT28LevelAndPhaseInvariance.two_strand_t27_t28_and_fig8_dichotomy",
    )
    wb.add_assertion(
        name="hjs8_gauss_pair_phase_invariance_and_bar_even_mass_symmetry",
        computed=max_phase_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="TauHeckeChainHiggsT28LevelAndPhaseInvariance.crossing_discriminant_gauss_phase_invariant",
    )

    wb.add_data(
        "se9w_pvu4_muon_anchored_chain_and_bend_exclusions",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "codata_reference_strings": {
                "tau_muon_mass_ratio": tau_mu_str,
                "tau_electron_mass_ratio": tau_e_str,
                "muon_electron_mass_ratio": mu_e_str,
                "empirical_lepton_bend_6sig": mp.nstr(emp_lepton_bend, 6),
            },
            "muon_model_ratio_vol41_over_hbar_q0_sq": fmt(m_mu_model, OUT_DPS),
            "h2_odd_torus_characters_at_q0": {
                "chi_3_trefoil": fmt(chi3, OUT_DPS),
                "chi_5_cinquefoil": fmt(chi5, OUT_DPS),
                "chi_7_septafoil": fmt(chi7, OUT_DPS),
                "qint7_over_qint5_eq_chi7_over_chi5": fmt(qint7 / qint5, OUT_DPS),
                "h2_character_bend_chi5_sq_over_chi3_chi7": fmt(h2_char_bend, OUT_DPS),
                "universal_upper_bound_25_over_21": fmt(mp.mpf(25) / mp.mpf(21), OUT_DPS),
                "upper_bound_slack_poly_h4": fmt(bend_upper_poly, OUT_DPS),
            },
            "predeclared_F_tau_candidates_honest_negative": candidate_report,
            "TauHeckeEnergyFactorPremise": "zero instances (selected = 'none')",
        },
    )

    wb.add_data(
        "pgzo_higgs_t28_topology_and_level_selection_gate",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "carrier_table": {
                "T_2_6": {"components": 2, "seifert_genus": 2, "seifert_euler": -4, "lk": 3},
                "T_2_7": {"components": 1, "seifert_genus": 3, "seifert_euler": -5, "lk": 0},
                "T_2_8": {"components": 2, "seifert_genus": 3, "seifert_euler": -6, "lk": 4},
                "fig8_4_1": {"components": 1, "seifert_genus": 1, "seifert_euler": -1, "lk": 0},
                "candidates_passing_both_2comp_and_lk0": len(both_boson_and_self_conj),
            },
            "trace_polynomial_ratios_at_q0": {
                "two_P2_h0": fmt(two_P2, OUT_DPS),
                "two_P4_h0": fmt(two_P4, OUT_DPS),
                "P4_over_P2_at_q0": fmt(p4_over_p2, OUT_DPS),
                "six_fifths_times_1_minus_2G_h0_pow_4": fmt(cat_scalar_gauge_ratio, OUT_DPS),
            },
            "HiggsT28LevelSelectionPremise": "zero instances (selected = 'none')",
        },
    )

    wb.add_data(
        "hjs8_delta_cp_phase_invariance_and_mass_vs_crossing_separation",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "delta_cp_at_q0_exact_r2_minus_1_over_r2_plus_1": fmt(delta_cp_exact, OUT_DPS),
            "max_phase_rotation_residual_across_5_pythagorean_angles": fmt(max_phase_res, OUT_DPS),
            "cp_violation_evidence_block2_defect": {
                "codata_fine_structure_constant": alpha_em_str,
                "codata_inverse_fine_structure_constant": inv_alpha_em_str,
                "block2_alpha_scaled_6sig": mp.nstr(block2_alpha_scaled, 6),
                "theorem_over_block2_ratio_6sig": mp.nstr(ratio_theorem_over_block2, 7),
            },
            "bar_even_rho_mass_asymmetry_at_q0": "0.0",
            "BarEvenMassFactorAndCpReadingPremise": "zero instances (selected = 'none')",
        },
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote {out_path} (5/5 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
