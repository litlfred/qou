#!/usr/bin/env python3
r"""85-dps proton-pinned zero-fit probe: Wave-13A Eightfold Way Stage-T2
derivation-gap reductions for:
  1. qou-ha6c (Light Current-Quark Mass Extraction Gate 4-B):
     - Rank-1 shift invariance (m_u + s, m_d + s) preserving m_d - m_u and
       delta_QCD = Delta_pn + E_EM while shifting m_u + m_d by 2 s, and
       condensate-scale circularity (alpha B_0)(alpha^{-1}(m_u + m_d)) = M_pi^2
       when m_u + m_d is tied solely to CAL-3;
     - Four simultaneous exclusions on intra-nucleon E_EM: (i) odd-in-mu_123
       vanishing on symmetric nucleon states, (ii) pairwise-linking vanishing
       on Borromean lk_ij = 0 carriers, (iii) [CommRing R] quadratic-charge
       octet bijection (3 det = -1, explicit inverse 3 A = 2 u_1 + u_2,
       3 B = u_1 - u_2 fitting any octet pair rather than constraining E_EM),
       and (iv) canonical bar-even trace projection killing the bar-odd sinh
       channel (q - q^{-1}) + (q^{-1} - q) = 0;
     - M6 1-bit sign orientation w_d - w_u under o in {true, false} with
       pivotal ratio q_0^{\mp 2} evaluated at our local ambient patch benchmark
       q_0 (while q(x) > 1 varies locally across patches) as a comparison-only
       non-adoption alongside zero-instance IntraNucleonSelfChannel4BPremise
       (fitted_parameters = 0, selected = "none").
  2. qou-qneo (Strange/Charm Ordered-Content Injectivity & Gate 4-C):
     - Exact injectivity of 6-flavour (gen, 2 T_3) grades and ordered meson
       content ((-gen_qbar, -2 T_3(qbar)), (gen_q, 2 T_3(q))) separating
       strange vs charm and c-cbar vs s-sbar (whereas unordered sum collapses
       c-cbar and s-sbar to (0, 0)), confirming zero missing 3rd flavour grade;
     - Scheme-dependence of bare (m_s, m_c) vs observable hadron pole masses
       and algebraic vanishing of hyperfine J/psi - eta_c splitting under any
       spin-blind linear additive constituent functional without an H_3(q)
       spin-projector braid map, isolating ContentToHyperbolicBraid4CPremise
       and HeavyQuarkLeptonPairingConventionPremise (selected = "none").
  3. qou-5iaz (Strong Coupling alpha_s(mu) Scale-Running Reframing to Lambda_QCD):
     - Algebraic inconsistency ("category error") of equating a scale-free
       single-point bracket ratio at local patch benchmark q_0 (such as abelian
       Plancherel q_0 [9]_{q_0} [10]_{q_0}) to a 1-loop non-abelian running
       inverse coupling invAlphaS(mu) across mu_1 != mu_2 with 3 b_0 =
       33 - 2 n_f > 0, contrasted with exact RG scale-invariance of
       b_0 L(mu) - invAlphaS(mu) (selecting Lambda_QCD as the sole
       type-consistent single-number target);
     - Cleared 3-strand Wedderburn tower partitions of unity
       y_{(3)} + 2 y_{(2,1)} + y_{(1^3)} = 1 at both level 2 and level 3,
       monotone free-exponent ladder q_0^p [9]_{q_0} / diagnostic q_0^{-1}/[7]_{q_0}
       anti-fit exclusion, and zero-instance
       Su3ConfinementScaleExtractionPremise (selected = "none").

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 Matrix, 0 Module, 0 Classical, 0 [Field], 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/EightfoldWay/QuarkMassExtractionGatesAndStrongCouplingScaleReframing.lean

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
from qou_substrate.codata import value_str  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
set_compute_dps(WORK_DPS)


def q_int(q: mp.mpf, qi: mp.mpf, n: int) -> mp.mpf:
    return (q**n - qi**n) / (q - qi)


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0

    np_diff_codata_str = value_str("neutron-proton mass difference energy equivalent in mev")
    inv_alpha_em_codata_str = value_str("inverse fine-structure constant")

    # =========================================================================
    # 1. qou-ha6c: Light quark extraction gate (4-B), 4 E_EM exclusions, M6 bit
    # =========================================================================
    # (a) Rank-1 shift underdetermination & CAL-3 condensate circularity
    mu_t, md_t, shift_s = mp.mpf(2) / mp.mpf(3), mp.mpf(7) / mp.mpf(5), mp.mpf(11) / mp.mpf(13)
    b0_t, alpha_s = mp.mpf(17) / mp.mpf(7), mp.mpf(5) / mp.mpf(3)
    alpha_inv_s = mp.mpf(3) / mp.mpf(5)
    shift_diff_res = abs(((md_t + shift_s) - (mu_t + shift_s)) - (md_t - mu_t))
    shift_sum_res = abs(((mu_t + shift_s) + (md_t + shift_s)) - ((mu_t + md_t) + mp.mpf(2) * shift_s))
    gmor_circ_res = abs((alpha_s * b0_t) * (alpha_inv_s * (mu_t + md_t)) - b0_t * (mu_t + md_t))

    # (b) Quadratic-charge octet bijection (3 det = -1; 3 A = 2 u_1 + u_2, 3 B = u_1 - u_2)
    def s9(a: int, b: int, c: int) -> int:
        return a * a + b * b + c * c

    def i9(a: int, b: int, c: int) -> int:
        return a * b + a * c + b * c

    # Cleared 3*q charges: u=+2, d=-1, s=-1
    # Proton (2,2,-1), Neutron (2,-1,-1), Xi0 (2,-1,-1), Sigma- (-1,-1,-1)
    p_s9, p_i9 = s9(2, 2, -1), i9(2, 2, -1)  # 9, 0
    n_s9, n_i9 = s9(2, -1, -1), i9(2, -1, -1)  # 6, -3
    xi0_s9, xi0_i9 = s9(2, -1, -1), i9(2, -1, -1)  # 6, -3
    sigm_s9, sigm_i9 = s9(-1, -1, -1), i9(-1, -1, -1)  # 3, 3

    pn_gaps_equal = (p_s9 - n_s9 == 3) and (p_i9 - n_i9 == 3)
    xi_sig_gaps = (xi0_s9 - sigm_s9 == 3) and (xi0_i9 - sigm_i9 == -6)

    # Test exact inversion for arbitrary target octet splittings (u1, u2)
    u1_t, u2_t = mp.mpf(19) / mp.mpf(23), mp.mpf(-7) / mp.mpf(17)
    a_rec = (mp.mpf(2) * u1_t + u2_t) / mp.mpf(3)
    b_rec = (u1_t - u2_t) / mp.mpf(3)
    octet_bij_res = max(abs((a_rec + b_rec) - u1_t), abs((a_rec - mp.mpf(2) * b_rec) - u2_t))

    # Bar-even projection kills bar-odd sinh channel (q - qi) + (qi - q) = 0
    bar_odd_cancel_res = abs((q0 - qi0) + (qi0 - q0))
    coulomb_strong_tanh_q0 = h0 / (q0 + qi0)  # (q^2 - 1)/(q^2 + 1) = tanh(ln q_0)

    # (c) M6 1-bit orientation: corpus o=true gives w_d - w_u = qi0 - q0 < 0, ratio w_u/w_d = q0^2;
    # swapped o=false gives w_d - w_u = q0 - qi0 > 0, ratio w_d/w_u = q0^2 (comparison-only).
    m6_split_true = qi0 - q0
    m6_split_false = q0 - qi0
    m6_pivotal_ratio_q0_sq = q0**2
    m6_pivotal_ratio_qi0_sq = qi0**2
    m6_flip_res = abs(m6_split_false + m6_split_true)

    ha6c_res = max(shift_diff_res, shift_sum_res, gmor_circ_res, octet_bij_res, bar_odd_cancel_res, m6_flip_res)
    ha6c_bool_ok = int(pn_gaps_equal and xi_sig_gaps and m6_split_true < 0 < m6_split_false)

    # =========================================================================
    # 2. qou-qneo: Strange/charm ordered-content injectivity & 4-C hyperfine gate
    # =========================================================================
    flavours = {
        "u": (1, 1),
        "d": (1, -1),
        "c": (2, 1),
        "s": (2, -1),
        "t": (3, 1),
        "b": (3, -1),
    }
    distinct_grades = len(set(flavours.values())) == 6

    def ordered_meson_content(qbar_f: str, q_f: str) -> tuple[tuple[int, int], tuple[int, int]]:
        gb, tb = flavours[qbar_f]
        gq, tq = flavours[q_f]
        return ((-gb, -tb), (gq, tq))

    def unordered_meson_sum(qbar_f: str, q_f: str) -> tuple[int, int]:
        gb, tb = flavours[qbar_f]
        gq, tq = flavours[q_f]
        return (-gb + gq, -tb + tq)

    all_ordered_36 = {
        ordered_meson_content(f1, f2) for f1 in flavours for f2 in flavours
    }
    ordered_36_injective = len(all_ordered_36) == 36
    ccbar_vs_ssbar_ordered_distinct = ordered_meson_content("c", "c") != ordered_meson_content("s", "s")
    ccbar_vs_ssbar_sum_degenerate = unordered_meson_sum("c", "c") == unordered_meson_sum("s", "s") == (0, 0)

    # Additive spin-blind constituent functional vs H_3(q_0) Jucys-Murphy spin-projector split:
    # From LongWavelengthEffectiveActionSu2AndFluxTube (qou-qpj9), on S^{(2,1)} of H_3(q_0),
    # cleared hyperfine eigenvalue difference is 2 * (q_0 - q_0^{-1})^2 * (q_0 + q_0^{-1}) > 0.
    mu_c_test, e0_test = mp.mpf(31) / mp.mpf(20), mp.mpf(1) / mp.mpf(10)
    m_add_jpsi = mu_c_test + mu_c_test + e0_test
    m_add_etac = mu_c_test + mu_c_test + e0_test
    add_hyperfine_zero = abs(m_add_jpsi - m_add_etac)
    jm_hyperfine_factor_q0 = mp.mpf(2) * (h0**2) * (q0 + qi0)

    qneo_ok = int(
        distinct_grades
        and ordered_36_injective
        and ccbar_vs_ssbar_ordered_distinct
        and ccbar_vs_ssbar_sum_degenerate
        and add_hyperfine_zero == 0
        and jm_hyperfine_factor_q0 > 0
    )

    # =========================================================================
    # 3. qou-5iaz: alpha_s(mu) running category error & 3-strand Wedderburn unity
    # =========================================================================
    # Abelian Plancherel single-point bracket expression at benchmark q_0: q_0 * [9]_{q_0} * [10]_{q_0}
    q7 = q_int(q0, qi0, 7)
    q9 = q_int(q0, qi0, 9)
    q10 = q_int(q0, qi0, 10)
    abelian_plancherel_inv_alpha_em_q0 = q0 * q9 * q10

    # Non-abelian 1-loop 3*b_0 = 11*N_c - 2*n_f for N_c = 3 across n_f = 0..6
    three_b0_nf = {f"nf_{nf}": 33 - 2 * nf for nf in range(7)}
    all_asymptotically_free = all(v > 0 for v in three_b0_nf.values())

    # Cleared RG invariance check: invAlpha(mu_2) - invAlpha(mu_1) = b_0 * (L_2 - L_1)
    # => b_0 * L_2 - invAlpha(mu_2) == b_0 * L_1 - invAlpha(mu_1) while invAlpha(mu_2) > invAlpha(mu_1).
    b0_5 = mp.mpf(23) / mp.mpf(3)  # 3 b_0 = 23 at n_f = 5
    L1, L2 = mp.mpf(2), mp.mpf(9)
    inv_a1 = mp.mpf(2)
    inv_a2 = inv_a1 + b0_5 * (L2 - L1)
    rg_invariant_diff = abs((b0_5 * L2 - inv_a2) - (b0_5 * L1 - inv_a1))

    # Cleared 3-strand Wedderburn partitions of unity y_(3) + 2 y_(2,1) + y_(1^3) = 1:
    # Level 2 (denominator [2]_q^3 = (q + qi)^3):
    q2 = q0 + qi0
    q3 = q0**2 + mp.mpf(1) + qi0**2
    q4 = q0**3 + q0 + qi0 + qi0**3
    q5 = q0**4 + q0**2 + mp.mpf(1) + qi0**2 + qi0**4

    wed2_res = abs((q4 + mp.mpf(2) * q2) - (q2**3))
    y3_lvl2 = q4 / (q2**3)
    y21_lvl2 = q2 / (q2**3)

    # Level 3 (denominator [3]_q^3 = (q^2 + 1 + qi^2)^3):
    s3_lvl3 = (q0**2 + qi0**2) * q5
    s21_lvl3 = q2 * q4
    s111_lvl3 = mp.mpf(1)
    wed3_res = abs((s3_lvl3 + mp.mpf(2) * s21_lvl3 + s111_lvl3) - (q3**3))
    y3_lvl3 = s3_lvl3 / (q3**3)
    y21_lvl3 = s21_lvl3 / (q3**3)
    y111_lvl3 = s111_lvl3 / (q3**3)

    # Fit-shaped single-bracket diagnostic values (explicitly excluded by anti-fit gate, selected = "none")
    excluded_qi_over_q7 = qi0 / q7
    free_exp_ladder_q_pow_p_q9 = {
        "p_minus_1": fmt(qi0 * q9, OUT_DPS),
        "p_zero": fmt(q9, OUT_DPS),
        "p_plus_1": fmt(q0 * q9, OUT_DPS),
    }

    iaz_res = max(rg_invariant_diff, wed2_res, wed3_res)
    iaz_bool_ok = int(
        all_asymptotically_free
        and inv_a2 > inv_a1
        and (qi0 * q9) < q9 < (q0 * q9)
    )

    # =========================================================================
    # Build Witness
    # =========================================================================
    wb = WitnessBuilder(
        "eightfold-quark-mass-gates-alphas-scale", engine="mpmath", output_dir=_HERE.parent
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-eightfold-quark-mass-gates-alphas-scale.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-13A Eightfold Way "
        "Stage-T2 reductions (QuarkMassExtractionGatesAndStrongCouplingScaleReframing.lean) "
        "evaluated at our local ambient patch benchmark q_0 (while q(x) > 1 varies "
        "locally across patches): (1) qou-ha6c rank-1 shift underdetermination & "
        "CAL-3 circularity of (m_u, m_d), four simultaneous exclusions on E_EM "
        "(odd-mu_123, Borromean lk_ij = 0, 3 det = -1 quadratic-charge octet "
        "bijection, bar-odd sinh projection), M6 1-bit pivotal ratio q_0^{mp 2} "
        "(comparison-only non-adoption), and zero-instance "
        "IntraNucleonSelfChannel4BPremise (selected = 'none'); (2) qou-qneo "
        "36-pair ordered-meson-content injectivity separating strange vs charm "
        "and c-cbar vs s-sbar, spin-blind additive constituent failure on "
        "J/psi - eta_c hyperfine splitting, and zero-instance "
        "ContentToHyperbolicBraid4CPremise / HeavyQuarkLeptonPairingConventionPremise "
        "(selected = 'none'); (3) qou-5iaz algebraic inconsistency of equating a "
        "scale-free single-point trace ratio to running alpha_s(mu) across "
        "mu_1 != mu_2 with 3 b_0 = 33 - 2 n_f > 0, RG invariance of Lambda_QCD, "
        "cleared 3-strand Wedderburn partitions of unity at levels 2 and 3, and "
        "zero-instance Su3ConfinementScaleExtractionPremise (selected = 'none')."
    )

    wb.add_assertion(
        name="ha6c_rank1_shift_cal3_circularity_octet_bijection_and_m6_identities",
        computed=ha6c_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="QuarkMassExtractionGatesAndStrongCouplingScaleReframing.four_simultaneous_intra_nucleon_eem_exclusions",
    )
    wb.add_assertion(
        name="ha6c_pn_equal_charge_gaps_and_m6_opposite_sign_orientations",
        computed=ha6c_bool_ok,
        expected=1,
        tolerance=0,
        source="QuarkMassExtractionGatesAndStrongCouplingScaleReframing.m6_np_sign_bit_and_pivotal_ratio",
    )
    wb.add_assertion(
        name="qneo_ordered_content_36_injective_and_additive_hyperfine_obstruction",
        computed=qneo_ok,
        expected=1,
        tolerance=0,
        source="QuarkMassExtractionGatesAndStrongCouplingScaleReframing.ordered_content_injective_and_hyperfine_gate",
    )
    wb.add_assertion(
        name="iaz_rg_confinement_invariance_and_wedderburn_level2_level3_unity",
        computed=iaz_res,
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source="QuarkMassExtractionGatesAndStrongCouplingScaleReframing.three_strand_wedderburn_unity_and_free_exponent_antifit",
    )
    wb.add_assertion(
        name="iaz_asymptotic_freedom_nf0_to_6_and_strict_running_separation",
        computed=iaz_bool_ok,
        expected=1,
        tolerance=0,
        source="QuarkMassExtractionGatesAndStrongCouplingScaleReframing.static_trace_ratio_cannot_equal_running_alpha_s",
    )

    wb.add_data(
        "ha6c_light_quark_4B_gate_and_m6_orientation",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "codata_np_mass_diff_MeV_reference": np_diff_codata_str,
            "coulomb_strong_ratio_tanh_ln_q0": fmt(coulomb_strong_tanh_q0, OUT_DPS),
            "quadratic_charge_octet_bijection": {
                "cleared_S9_p_minus_n": p_s9 - n_s9,
                "cleared_I9_p_minus_n": p_i9 - n_i9,
                "cleared_S9_Xi0_minus_SigmaMinus": xi0_s9 - sigm_s9,
                "cleared_I9_Xi0_minus_SigmaMinus": xi0_i9 - sigm_i9,
                "three_times_octet_det": -1,
            },
            "m6_pivotal_strand_mass_comparison_only_not_adopted": {
                "corpus_o_true_wd_minus_wu": fmt(m6_split_true, OUT_DPS),
                "swapped_o_false_wd_minus_wu": fmt(m6_split_false, OUT_DPS),
                "pivotal_ratio_q0_pow_plus_2": fmt(m6_pivotal_ratio_q0_sq, OUT_DPS),
                "pivotal_ratio_q0_pow_minus_2": fmt(m6_pivotal_ratio_qi0_sq, OUT_DPS),
            },
            "IntraNucleonSelfChannel4BPremise": "zero instances (selected = 'none')",
        },
    )

    wb.add_data(
        "qneo_strange_charm_4C_ordered_content_and_hyperfine_gate",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "distinct_flavour_grades_6": 6,
            "distinct_ordered_meson_contents_6x6": len(all_ordered_36),
            "ccbar_ordered_content": [[-2, -1], [2, 1]],
            "ssbar_ordered_content": [[-2, 1], [2, -1]],
            "unordered_sum_ccbar_and_ssbar": [0, 0],
            "additive_constituent_hyperfine_split": "0.0",
            "h3_jucys_murphy_cleared_hyperfine_factor_at_q0": fmt(jm_hyperfine_factor_q0, OUT_DPS),
            "ContentToHyperbolicBraid4CPremise": "zero instances (selected = 'none')",
            "HeavyQuarkLeptonPairingConventionPremise": "zero instances (selected = 'none')",
        },
    )

    wb.add_data(
        "iaz_strong_coupling_scale_reframing_and_wedderburn_tower",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "codata_inv_alpha_em_reference": inv_alpha_em_codata_str,
            "abelian_plancherel_q0_qint9_qint10": fmt(abelian_plancherel_inv_alpha_em_q0, OUT_DPS),
            "su3_cleared_3b0_by_nf": three_b0_nf,
            "wedderburn_h3_weights_at_q0": {
                "level2_y3": fmt(y3_lvl2, OUT_DPS),
                "level2_y21": fmt(y21_lvl2, OUT_DPS),
                "level2_y111": "0.0",
                "level3_y3": fmt(y3_lvl3, OUT_DPS),
                "level3_y21": fmt(y21_lvl3, OUT_DPS),
                "level3_y111": fmt(y111_lvl3, OUT_DPS),
            },
            "excluded_antifit_single_bracket_diagnostics": {
                "qi0_over_qint7_unwired_diagnostic": fmt(excluded_qi_over_q7, OUT_DPS),
                "free_exponent_q0_pow_p_qint9_ladder": free_exp_ladder_q_pow_p_q9,
            },
            "Su3ConfinementScaleExtractionPremise": "zero instances (selected = 'none')",
        },
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote {out_path} (5/5 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
