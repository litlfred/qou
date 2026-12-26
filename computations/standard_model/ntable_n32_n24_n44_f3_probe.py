#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Named Choices (N-table & F-table) algebraic reductions
for N32 negative-kink twist inversion (qou-051k), N24 KMS ground-state passivity sign bit
(qou-u5ud), N44 K_4-to-bulk bond edge-share crossover bounds (qou-4mo9), and F3 balanced
two-hop factor-4 identity (Milestone qou-nt00, Epic qou-4iop).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NegativeKinkAndNTableDerivations.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean).
  - Zero numeric root finders, quadratures, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean); multi-arm comparisons record selected = "none".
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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (NuFIT 6.0 [Esteban et al. 2024], normal ordering)
COMPARISON_BOUNDARY: dict[str, str] = {
    "nufit60_dm31_sq_no_ev2": "0.002513",
    "nufit60_dm31_sq_no_unc_ev2": "0.000021",
    "nufit60_dm21_sq_ev2": "0.0000749",
    "nufit60_dm21_sq_unc_ev2": "0.0000019",
}


def _f85(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _tl2_mul(
    x: tuple[mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf], loop_val: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    """Rank-2 Temperley-Lieb product (c1*1 + ce*e)(d1*1 + de*e) with e^2 = loop_val * e."""
    c1, ce = x
    d1, de = y
    return (c1 * d1, c1 * de + ce * d1 + loop_val * ce * de)


def _tl2_ptr_right(x: tuple[mp.mpf, mp.mpf], loop_val: mp.mpf) -> mp.mpf:
    """Planar right-strand partial trace ptr_R(c1*1_2 + ce*e) = c1 * loop_val + ce."""
    return x[0] * loop_val + x[1]


def _qbal(k: int, qv: mp.mpf, qinv: mp.mpf) -> mp.mpf:
    return (qv ** k - qinv ** k) / (qv - qinv)


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    seven = mp.mpf(7)
    sixteen = mp.mpf(16)
    n27 = mp.mpf(27)
    n100 = mp.mpf(100)
    n125 = mp.mpf(125)

    q0 = q_at(WORK_DPS)
    qi = one / q0
    d0 = q0 + qi
    h0 = q0 - qi

    wb = WitnessBuilder(
        "ntable-n32-n24-n44-f3",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-ntable-n32-n24-n44-f3-drain.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of four ring-first Named-Choice and "
        "Free-Factor reductions (NegativeKinkAndNTableDerivations.lean): (1) N32 Kauffman "
        "and Convention-D Hecke negative-kink twist inversion ptr(beta^-1) = theta^-1 and "
        "writhe-normalised single-kink parity vs chiral multi-crossing CP link ratios; "
        "(2) N24 equivalence between attractive slot sign lambda > 0 and Pusz-Woronowicz "
        "KMS ground-state vacuum passivity aligned with negative bulk quantum pressure "
        "Q_bulk(q_0) = -(q_0 - 1)^2 / q_0 < 0; (3) N44 K_4 3-port unit saturation vs bulk "
        "FCC D_3 Markov edge share 1/4 < z_D(q_0) < 1 and convex crossover envelope; "
        "(4) F3 exact ring identity [2]_q^2 - h^2 = 4 and two-hop factor-4 origin "
        "([2]_q h)^2 = 4 h^2 + h^4 against NuFIT 6.0 solar/atmospheric squared splitting ratio."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_proton_85dps", _f85(q0))

    # =========================================================================
    # 1. N32 (qou-051k): Kauffman & Convention-D Hecke negative-kink partial trace
    # =========================================================================
    delta_k = -(q0 ** 2 + qi ** 2)
    beta_k = (q0, qi)
    beta_k_inv = (qi, q0)
    prod_k_lr = _tl2_mul(beta_k, beta_k_inv, delta_k)
    prod_k_rl = _tl2_mul(beta_k_inv, beta_k, delta_k)
    ptr_beta_k = _tl2_ptr_right(beta_k, delta_k)
    ptr_beta_k_inv = _tl2_ptr_right(beta_k_inv, delta_k)
    theta_k = -(q0 ** 3)
    theta_k_inv = -(qi ** 3)

    sigma_h = (q0, -one)
    sigma_h_inv = (qi, -one)
    prod_h_lr = _tl2_mul(sigma_h, sigma_h_inv, d0)
    sigma_h_sq = _tl2_mul(sigma_h, sigma_h, d0)
    sigma_h_quad = (one + h0 * sigma_h[0], h0 * sigma_h[1])
    ptr_sigma_unnorm = _tl2_ptr_right(sigma_h, d0)
    ptr_sigma_inv_unnorm = _tl2_ptr_right(sigma_h_inv, d0)

    z_d = (q0 ** 3) / (q0 ** 2 + one)
    z_d_bar = qi ** 3 / (qi ** 2 + one)
    tau_sigma = ptr_sigma_unnorm / d0
    tau_sigma_inv = ptr_sigma_inv_unnorm / d0

    # Writhe-normalised single kink vs chiral closed links at fixed real q0 > 1
    kink_pos_writhe_norm = (qi ** 2) * ptr_sigma_unnorm
    kink_neg_writhe_norm = (q0 ** 2) * ptr_sigma_inv_unnorm

    # Two-strand Hopf link closure sigma_0^2 vs mirror sigma_0^{-2}
    hopf_pos_cleared = q0 ** 3 + qi
    hopf_neg_cleared = qi ** 3 + q0
    hopf_writhe_pos = (qi ** 4) * hopf_pos_cleared
    hopf_writhe_neg = (q0 ** 4) * hopf_neg_cleared
    hopf_mirror_gap = hopf_writhe_neg - hopf_writhe_pos

    # Three-strand electron and muon CP ratios (AntiparticleCPImageMass)
    electron_cp_ratio = q0 ** 6
    muon_cp_num = (q0 ** 14) * (q0 ** 8 - q0 ** 6 + q0 ** 4 + one)
    muon_cp_den = q0 ** 8 + q0 ** 4 - q0 ** 2 + one
    muon_cp_ratio = muon_cp_num / muon_cp_den

    kauffman_inv_err = max(
        abs(prod_k_lr[0] - one),
        abs(prod_k_lr[1]),
        abs(prod_k_rl[0] - one),
        abs(prod_k_rl[1]),
    )
    kauffman_kink_err = max(
        abs(ptr_beta_k - theta_k),
        abs(ptr_beta_k_inv - theta_k_inv),
        abs(ptr_beta_k * ptr_beta_k_inv - one),
    )
    hecke_kink_err = max(
        abs(prod_h_lr[0] - one),
        abs(prod_h_lr[1]),
        abs(sigma_h_sq[0] - sigma_h_quad[0]),
        abs(sigma_h_sq[1] - sigma_h_quad[1]),
        abs(ptr_sigma_unnorm - q0 ** 2),
        abs(ptr_sigma_inv_unnorm - qi ** 2),
        abs(ptr_sigma_unnorm * ptr_sigma_inv_unnorm - one),
        abs(tau_sigma - z_d),
        abs(tau_sigma_inv - z_d_bar),
        abs(kink_pos_writhe_norm - kink_neg_writhe_norm),
    )

    wb.add_data(
        "n32_negative_kink_and_cp_obstruction",
        {
            "kauffman_loop_delta": _f85(delta_k),
            "kauffman_ptr_positive_kink_theta": _f85(ptr_beta_k),
            "kauffman_ptr_negative_kink_theta_inv": _f85(ptr_beta_k_inv),
            "kauffman_theta_mul_theta_inv": _f85(ptr_beta_k * ptr_beta_k_inv),
            "kauffman_inverse_and_kink_max_residual": _f85(max(kauffman_inv_err, kauffman_kink_err)),
            "hecke_ptr_positive_kink_q_sq": _f85(ptr_sigma_unnorm),
            "hecke_ptr_negative_kink_q_inv_sq": _f85(ptr_sigma_inv_unnorm),
            "hecke_normalised_tau_positive_kink_zD": _f85(tau_sigma),
            "hecke_normalised_tau_negative_kink_zD_bar": _f85(tau_sigma_inv),
            "hecke_kink_ratio_q_fourth": _f85(tau_sigma / tau_sigma_inv),
            "writhe_normalised_single_kink_pos": _f85(kink_pos_writhe_norm),
            "writhe_normalised_single_kink_neg": _f85(kink_neg_writhe_norm),
            "hopf_writhe_normalised_mirror_gap_at_q0": _f85(hopf_mirror_gap),
            "electron_3strand_cp_mass_ratio_q6": _f85(electron_cp_ratio),
            "muon_3strand_cp_mass_ratio": _f85(muon_cp_ratio),
            "scope_conclusion": (
                "Discharges the owner-tapped N32 negative-kink lemma ptr(beta^-1) = theta^-1 "
                "(theta * theta^-1 = 1) and writhe-normalised Type-I single-kink mirror parity "
                "over any CommRing R; confirms chiral multi-crossing links (Hopf sigma_0^2, "
                "electron q^6, muon non-monomial ratio) remain non-bar-invariant at fixed real "
                "q_0 > 1, so N32's q -> q^-1 antiparticle readout remains load-bearing beyond kinks."
            ),
        },
    )

    wb.add_assertion(
        name="n32_kauffman_negative_kink_ptr_eq_theta_inv",
        computed=_f85(max(kauffman_inv_err, kauffman_kink_err)),
        expected="0",
        tolerance="1e-80",
        source="NegativeKinkAndNTableDerivations.kauffman_ptr_negative_kink & ptr_positive_kink_mul_negative_kink_eq_one",
    )
    wb.add_assertion(
        name="n32_hecke_convention_d_kink_inversion_and_writhe_parity",
        computed=_f85(hecke_kink_err),
        expected="0",
        tolerance="1e-80",
        source="NegativeKinkAndNTableDerivations.hecke_tower_positive_and_negative_kink_cleared",
    )
    wb.add_assertion(
        name="n32_chiral_links_non_invariant_at_fixed_real_q0",
        computed="1"
        if (hopf_mirror_gap > zero and electron_cp_ratio > one and muon_cp_ratio > one)
        else "0",
        expected="1",
        tolerance="0",
        source="NegativeKinkAndNTableDerivations.hopf_writhe_normalised_mirror_gap & AntiparticleCPImageMass",
    )

    # =========================================================================
    # 2. N24 (qou-u5ud): KMS ground-state passivity sign equivalence & Q_bulk < 0
    # =========================================================================
    q_bulk = two - q0 - qi
    q_bulk_bar = two - qi - q0
    cleared_q_bulk = two * q0 - (q0 ** 2 + one)
    cleared_q_bulk_identity_err = max(
        abs(q0 * q_bulk - cleared_q_bulk),
        abs(cleared_q_bulk + (q0 - one) ** 2),
        abs(q_bulk - q_bulk_bar),
    )

    # Canonical rank-2 Ocneanu-Jones slot weights w_k = [k+1]_q / [2]_q^k > 0 (k = 1, 2, 3)
    slot_weights = [_qbal(k + 1, q0, qi) / (d0 ** k) for k in (1, 2, 3)]
    # Exact rational non-trivial defect fugacities 0 < x_k < 1 and monotone log slot profile
    slot_fugacities = [four / five, three / four, two / three]
    f_vac = h0 * mp.log(one + qi)
    f_slots = [h0 * mp.log(one + xk * qi) for xk in slot_fugacities]
    defect_sum = sum(wk * (fxk - f_vac) for wk, fxk in zip(slot_weights, f_slots))

    exc_energy_plus = -(one * defect_sum)
    exc_energy_minus = -((-one) * defect_sum)

    wb.add_data(
        "n24_kms_ground_state_passivity_and_quantum_pressure",
        {
            "bulk_quantum_pressure_Q_bulk": _f85(q_bulk),
            "cleared_bulk_quantum_pressure_q0_Q_bulk": _f85(cleared_q_bulk),
            "cleared_identity_residual": _f85(cleared_q_bulk_identity_err),
            "slot_weights_k1_k2_k3": [_f85(w) for w in slot_weights],
            "defect_tower_sum_at_rational_fugacities": _f85(defect_sum),
            "vacuum_excitation_energy_lambda_plus1": _f85(exc_energy_plus),
            "vacuum_excitation_energy_lambda_minus1": _f85(exc_energy_minus),
            "scope_conclusion": (
                "Proves lambda > 0 iff every non-trivial defect word has strictly positive "
                "excitation energy Delta E_lambda(W) = -M_lambda(W) > 0 above the N18 unknot "
                "vacuum (Pusz-Woronowicz KMS ground-state passivity), matching the strictly "
                "negative cleared bulk quantum pressure q_0 * Q_bulk(q_0) = -(q_0 - 1)^2 < 0."
            ),
        },
    )

    wb.add_assertion(
        name="n24_cleared_bulk_quantum_pressure_eq_neg_sq",
        computed=_f85(cleared_q_bulk_identity_err),
        expected="0",
        tolerance="1e-80",
        source="NegativeKinkAndNTableDerivations.clearedBulkQuantumPressure_eq_neg_sq",
    )
    wb.add_assertion(
        name="n24_kms_passivity_selects_positive_lambda_uniquely",
        computed="1"
        if (q_bulk < zero and defect_sum < zero and exc_energy_plus > zero and exc_energy_minus < zero)
        else "0",
        expected="1",
        tolerance="0",
        source="NegativeKinkAndNTableDerivations.n24_sign_iff_kms_ground_state_passivity",
    )

    # =========================================================================
    # 3. N44 (qou-4mo9): K_4 port saturation vs bulk FCC D_3 Markov share z_D
    # =========================================================================
    s_k4 = three / three
    s_fcc_static_cap = three / mp.mpf(12)
    cert_lower_quarter = (q0 - one) * (four * (q0 ** 2) + three * q0 + three) + two
    cert_lower_err = abs((four * (q0 ** 3) - (q0 ** 2 + one)) - cert_lower_quarter)

    cert_upper_one = (seven - five * q0) * (mp.mpf(25) * (q0 ** 2) + mp.mpf(10) * q0 + mp.mpf(14)) + n27
    cert_upper_err = abs(n125 * (q0 ** 2 + one - q0 ** 3) - cert_upper_one)

    alpha_grid = [zero, one / four, one / two, three / four, one]
    interp_values = [(one - a) * s_k4 + a * z_d for a in alpha_grid]
    strictly_antitone = all(
        interp_values[i] > interp_values[i + 1] for i in range(len(interp_values) - 1)
    )
    in_envelope = all(z_d <= v <= s_k4 for v in interp_values)

    wb.add_data(
        "n44_k4_to_bulk_markov_edge_share_crossover",
        {
            "k4_isolated_alpha_edge_share": _f85(s_k4),
            "fcc_12_neighbour_static_port_cap": _f85(s_fcc_static_cap),
            "bulk_convention_d_markov_share_zD": _f85(z_d),
            "attenuation_below_k4_one_minus_zD": _f85(one - z_d),
            "lower_bound_4q3_sub_q2_add_1": _f85(cert_lower_quarter),
            "upper_bound_125_mul_q2_add_1_sub_q3": _f85(cert_upper_one),
            "convex_interpolant_profile_quarters": [_f85(v) for v in interp_values],
            "scope_conclusion": (
                "Both endpoints are uniquely fixed without free choices: s_{K_4} = 1 from "
                "3-port vertex saturation on K_4 (degree 3) and z_D(q_0) = q_0^3 / (q_0^2 + 1) "
                "in (1/4, 1) from Convention-D planar ribbon contraction; N44 reduces strictly "
                "to the finite-cell multiplicity weight map alpha_A in [0, 1] with alpha_4 = 0."
            ),
        },
    )

    wb.add_assertion(
        name="n44_polynomial_certificates_quarter_lt_zD_lt_one",
        computed=_f85(max(cert_lower_err, cert_upper_err)),
        expected="0",
        tolerance="1e-80",
        source="NegativeKinkAndNTableDerivations.n44_bulk_markov_share_bounds",
    )
    wb.add_assertion(
        name="n44_zD_strict_ordering_and_antitone_convex_envelope",
        computed="1"
        if (
            five * q0 <= seven
            and s_fcc_static_cap < z_d < s_k4
            and strictly_antitone
            and in_envelope
            and interp_values[0] == s_k4
            and interp_values[-1] == z_d
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NegativeKinkAndNTableDerivations.n44_convex_interpolant_envelope_and_antitone",
    )

    # =========================================================================
    # 4. F3 (Free Factor F3): [2]_q^2 - h^2 = 4 and ([2]_q h)^2 = 4 h^2 + h^4
    # =========================================================================
    f3_ring_err = max(
        abs((d0 ** 2 - h0 ** 2) - four),
        abs((q0 ** 2 - qi ** 2) - (d0 * h0)),
        abs(((d0 * h0) ** 2) - (four * (h0 ** 2) + h0 ** 4)),
        abs((four * ((d0 * h0) ** 2)) - ((d0 ** 2) * (four * (h0 ** 2)))),
    )

    dm21_nufit = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm21_sq_ev2"])
    dm21_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm21_sq_unc_ev2"])
    dm31_nufit = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_ev2"])
    dm31_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_unc_ev2"])
    ratio_nufit = dm21_nufit / dm31_nufit
    ratio_nufit_unc = ratio_nufit * mp.sqrt(
        (dm21_unc / dm21_nufit) ** 2 + (dm31_unc / dm31_nufit) ** 2
    )

    f3_arms_raw = [
        ("Arm_F3A_leading_4h0_sq", four * (h0 ** 2), "4 h_0^2 = [2]_1^2 h_0^2 (leading O(h^2) term)"),
        (
            "Arm_F3B_full_two_hop_qTwo_mul_h0_sq",
            (d0 * h0) ** 2,
            "([2]_{q_0} h_0)^2 = (q_0^2 - q_0^{-2})^2 = 4 h_0^2 + h_0^4",
        ),
        (
            "Arm_F3C_doublet_mean_normalised_16_P_coll",
            sixteen * (h0 ** 2) / (d0 ** 2),
            "4 (h_0 / ([2]_{q_0}/2))^2 = 16 h_0^2 / [2]_{q_0}^2 = 16 P_{q_0}^{coll}",
        ),
    ]
    f3_arms: dict[str, Any] = {}
    for arm_id, m2_over_m3, formula_str in f3_arms_raw:
        dm_ratio = m2_over_m3 ** 2
        rel_pct = (dm_ratio - ratio_nufit) / ratio_nufit * n100
        pull_sigma = (dm_ratio - ratio_nufit) / ratio_nufit_unc
        f3_arms[arm_id] = {
            "formula": formula_str,
            "m_nu2_over_m_nu3_85dps": _f85(m2_over_m3),
            "dm21_over_dm31_sq_ratio_85dps": _f85(dm_ratio),
            "rel_pct_vs_nufit60": _f85(rel_pct),
            "pull_sigma_vs_nufit60": _f85(pull_sigma),
        }

    dressing_qtwo_sq_over_four = (d0 ** 2) / four

    wb.add_data(
        "f3_two_hop_factor_four_derivation",
        {
            "qTwo_85dps": _f85(d0),
            "hSkein_85dps": _f85(h0),
            "qTwo_sq_sub_hSkein_sq": _f85(d0 ** 2 - h0 ** 2),
            "higher_order_dressing_qTwo_sq_over_4": _f85(dressing_qtwo_sq_over_four),
            "higher_order_fractional_shift_h0_sq_over_4": _f85((h0 ** 2) / four),
            "nufit60_dm21_over_dm31_ratio": _f85(ratio_nufit),
            "nufit60_dm21_over_dm31_ratio_unc": _f85(ratio_nufit_unc),
            "selected": "none",
            "arms": f3_arms,
            "scope_conclusion": (
                "Over any CommRing R with q * q^-1 = 1, [2]_q^2 - h^2 = 4 forces "
                "([2]_q h)^2 = (q^2 - q^-2)^2 = 4 h^2 + h^4, identifying F3's factor 4 as "
                "[2]_1^2 = (dim V)^2 = 4 with zero free integer choices and an exact "
                "h_0^2 / 4 = 1.0927% higher-order dressing; all three parameter-free forms "
                "(Arm_F3A +0.95 sigma, Arm_F3B +1.80 sigma, Arm_F3C +0.13 sigma) span "
                "0.02991 .. 0.03124 within +0.13 .. +1.80 sigma of NuFIT 6.0 0.02981(80) "
                "without selection."
            ),
        },
    )

    wb.add_assertion(
        name="f3_commring_identities_qTwo_sq_sub_h_sq_eq_four",
        computed=_f85(f3_ring_err),
        expected="0",
        tolerance="1e-80",
        source="NegativeKinkAndNTableDerivations.qTwo_sq_sub_hSkein_sq_eq_four & two_hop_hecke_factor_four_leading",
    )
    wb.add_assertion(
        name="f3_all_three_zero_fit_arms_within_two_sigma_of_nufit60",
        computed="1"
        if all(
            abs(mp.mpf(v["pull_sigma_vs_nufit60"])) < two for v in f3_arms.values()
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NuFIT 6.0 normal-ordering comparison boundary (selected = none)",
    )

    _nufit60_cit = (
        "I. Esteban, M. C. Gonzalez-Garcia, M. Maltoni, I. Martinez-Soler, "
        "J. P. Pinheiro, and T. Schwetz, NuFIT-6.0: updated global analysis of "
        "three-flavor neutrino oscillations, JHEP 12 (2024) 216, arXiv:2410.05380, "
        "DOI:10.1007/JHEP12(2024)216"
    )
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": "Owner Ruling #23: NuFIT 6.0 neutrino mass-squared splittings are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
            "role": "experimental_comparison_target_only",
            "references": {
                "dm31_sq_NO_ev2": {
                    "value": COMPARISON_BOUNDARY["nufit60_dm31_sq_no_ev2"],
                    "uncertainty": COMPARISON_BOUNDARY["nufit60_dm31_sq_no_unc_ev2"],
                    "units": "eV^2",
                    "dataset": "NuFIT 6.0 (2024, Normal Ordering)",
                    "citation": _nufit60_cit,
                    "role": "experimental_comparison_target_only",
                },
                "dm21_sq_ev2": {
                    "value": COMPARISON_BOUNDARY["nufit60_dm21_sq_ev2"],
                    "uncertainty": COMPARISON_BOUNDARY["nufit60_dm21_sq_unc_ev2"],
                    "units": "eV^2",
                    "dataset": "NuFIT 6.0 (2024, Normal Ordering)",
                    "citation": _nufit60_cit,
                    "role": "experimental_comparison_target_only",
                },
                "dm21_sq_over_dm31_sq_NO": {
                    "value": _f85(ratio_nufit)[:12],
                    "uncertainty": _f85(ratio_nufit_unc)[:10],
                    "units": "dimensionless",
                    "dataset": "NuFIT 6.0 (2024, Normal Ordering)",
                    "citation": _nufit60_cit,
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
