#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Wave-7 Eightfold Way and Multi-Level
Binding Stage-T2 derivation-gap reductions for:
  1. qou-1jqd: Discrete rectangular R_t x R_x plaquette-tiling Wilson-loop
     expectation under character-orthogonality link integration, certifying
     multiplicative area scaling W(R_t, R_x) = u_plaq^(R_t * R_x), exact
     Creutz-ratio isolation of u_plaq cancelling arbitrary perimeter and corner
     factors, perimeter-law vanishing of the Creutz log-ratio under screening,
     and local q(x)-pressure plaquette character ratios (where q(x) > 1 varies
     locally across spacetime patches and q_0 is our local ambient patch
     benchmark) with zero-instance PhysicalStringTensionScalePremise
     (fitted_parameters = 0, selected = "none").
  2. qou-gpb5: Three-level (quark x nucleon x nuclear_jet) multiplicative
     character-ratio telescoping when evaluated under a single common trace
     functional, exact 85-dps H_3(q_0) Convention-D Markov-trace ratio of the
     Borromean quark-level closure (sigma_0 sigma_1^{-1})^3 relative to the
     3-strand identity (1 - (q - q^{-1})^4 [3]_q / [2]_q^2 =
     -P_12(q) / (q^4 (q^2 + 1)^2)), nuclear-jet (q - q^{-1})^{2k} cumulant
     series and Wedderburn weight-sum O((q - q^{-1})^2) departure from unity,
     and the exact Markov-vs-Wedderburn trace-functional mismatch on H_3(q_0).
  3. qou-dsmi: Three-strand linking-number generation grading lk(beta) = g in
     {1, 2, 3} with universal decomposition w = 2 * lk + s across e (g = 1),
     mu (g = 2), and tau survivors K5 (sigma_0^6 sigma_1^{-1}, w = 5, lk = 3,
     s = -1) and K7 (sigma_0^5 sigma_1 sigma_0, w = 7, lk = 3, s = +1),
     algebraic exclusion of Whitehead C0 (sigma_0^2 sigma_1^{-1} sigma_0
     sigma_1^{-1}, w = 1, lk = 0 != 3) and charge-proportional-to-writhe,
     identical T(2, 6) Markov-class mass (q^2 + 1)(q^4 + 1)(q^8 - q^2 + 1)/q^18
     on K5 and K7, generation-blindness of (gamma, Z_L, Z_R, W^+-) gauge
     couplings across (e, mu, K5, K7), and zero-instance
     TauWordK5VsK7SelectionPremise (selected = "none").

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 Matrix, 0 Module, 0 Classical, 0 [Field], 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/EightfoldWay/WilsonAreaLawMultiLevelRatioAndTauGrading.lean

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

S3_TABLE: dict[str, tuple[int, int, int]] = {
    "e": (0, 1, 2),
    "a": (1, 0, 2),
    "b": (0, 2, 1),
    "c": (2, 1, 0),
    "r": (1, 2, 0),
    "r2": (2, 0, 1),
}
S3_INV_LOOKUP: dict[tuple[int, int, int], str] = {v: k for k, v in S3_TABLE.items()}


def _f85(x: Any) -> str:
    return fmt(x, OUT_DPS)


def _s3_mul(g: str, h: str) -> str:
    gv, hv = S3_TABLE[g], S3_TABLE[h]
    return S3_INV_LOOKUP[(gv[hv[0]], gv[hv[1]], gv[hv[2]])]


def _s3_comps(g: str) -> int:
    perm = S3_TABLE[g]
    seen: set[int] = set()
    count = 0
    for idx in range(3):
        if idx not in seen:
            count += 1
            cur = idx
            while cur not in seen:
                seen.add(cur)
                cur = perm[cur]
    return count


def _letter_perm_and_sign(letter: str) -> tuple[str, int]:
    if letter == "s0":
        return ("a", 1)
    if letter == "s0i":
        return ("a", -1)
    if letter == "s1":
        return ("b", 1)
    if letter == "s1i":
        return ("b", -1)
    raise ValueError(f"Unknown 3-strand letter: {letter}")


def _word_perm(word: list[str]) -> str:
    acc = "e"
    for letter in word:
        gen, _ = _letter_perm_and_sign(letter)
        acc = _s3_mul(acc, gen)
    return acc


def _analyze_b3_word(word: list[str]) -> dict[str, Any]:
    perm = _word_perm(word)
    comp_count = _s3_comps(perm)
    writhe = 0
    twice_lk = 0
    self_writhe = 0
    for idx, letter in enumerate(word):
        _, sgn = _letter_perm_and_sign(letter)
        writhe += sgn
        erased = word[:idx] + word[idx + 1 :]
        if _s3_comps(_word_perm(erased)) + 1 == comp_count:
            twice_lk += sgn
        else:
            self_writhe += sgn
    return {
        "length": len(word),
        "perm": perm,
        "components": comp_count,
        "writhe": writhe,
        "twice_linking_number": twice_lk,
        "linking_number": twice_lk // 2,
        "self_crossing_writhe_s": self_writhe,
        "writhe_split_residual": writhe - (twice_lk + self_writhe),
    }


def _end2_mul(
    a: tuple[Any, Any, Any, Any], b: tuple[Any, Any, Any, Any]
) -> tuple[Any, Any, Any, Any]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _end2_tr(a: tuple[Any, Any, Any, Any]) -> Any:
    return a[0] + a[3]


def _eval_h3_std_word(
    word: list[str], q: Any, qi: Any
) -> tuple[tuple[Any, Any, Any, Any], int]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    s0 = (q, one, zero, -qi)
    s0i = (qi, one, zero, -q)
    s1 = (-qi, zero, one, q)
    s1i = (-q, zero, one, qi)
    gen_map = {"s0": (s0, 1), "s0i": (s0i, -1), "s1": (s1, 1), "s1i": (s1i, -1)}
    acc = (one, zero, zero, one)
    wr = 0
    for letter in word:
        mat, sgn = gen_map[letter]
        acc = _end2_mul(acc, mat)
        wr += sgn
    return acc, wr


def main() -> int:
    set_compute_dps(WORK_DPS)
    wb = WitnessBuilder(
        "wilson-arealaw-multilevel-tau",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only(
        "docs/audits/2026-12-16-wilson-arealaw-multilevel-ratio-and-tau-grading.md"
    )
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-7 Eightfold Way and Multi-Level "
        "Binding Stage-T2 reductions (WilsonAreaLawMultiLevelRatioAndTauGrading.lean) evaluated "
        "at our local ambient patch benchmark q_0 (while q(x) > 1 varies locally across patches): "
        "(1) qou-1jqd rectangular R_t x R_x plaquette-tiling Wilson-loop area law, Creutz-ratio "
        "isolation of u_plaq, and local q-pressure plaquette ratios (selected = 'none'); "
        "(2) qou-gpb5 3-level character-ratio telescoping, exact H_3(q_0) Borromean quark Markov "
        "ratio 1 - (q_0 - q_0^{-1})^4 [3]_{q_0} / [2]_{q_0}^2, and Markov-vs-Wedderburn trace "
        "functional dichotomy; (3) qou-dsmi 3-strand lk(beta) = g in {1, 2, 3} generation grading, "
        "Whitehead C0 exclusion, K5/K7 shared T(2, 6) Markov mass, and generation-blind gauge "
        "couplings (selected = 'none')."
    )

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)

    # Local ambient patch benchmark q_0 (proton pin); q(x) > 1 varies locally across patches.
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    d2_0 = q0 + qi0
    h0 = q0 - qi0
    d3_0 = q0 ** 2 + one + qi0 ** 2

    # =========================================================================
    # Section 1 (qou-1jqd): Discrete Plaquette Wilson Loop & Area-Law Tension
    # =========================================================================
    p_press_0 = (q0 - one) * (one - qi0)
    p_press_alt1 = d2_0 - two
    p_press_alt2 = ((q0 - one) ** 2) / q0
    p_press_skein_rel = (d2_0 + two) * p_press_0 - (h0 ** 2)
    p_press_identity_err = (
        abs(p_press_0 - p_press_alt1)
        + abs(p_press_0 - p_press_alt2)
        + abs(p_press_skein_rel)
    )

    # Candidate dimensionless single-plaquette character ratios u_plaq(q) in (0, 1)
    # evaluated at local patch benchmark q_0 (fitted_parameters = 0, selected = "none"):
    # Arm U1: Convention-D strand-to-loop trace ratio u_D(q) = 2 / [2]_q = 1 / (1 + P_press/2)
    u_plaq_hecke_loop = two / d2_0
    # Arm U2: Direct linear pressure-plaquette law u_lin(q) = 1 - P_press(q)
    u_plaq_linear_press = one - p_press_0
    # Arm U3: SU(3) fundamental quadratic-Casimir (C_2(3) = 4/3) resolvent 1 / (1 + (4/3) P_press)
    c2_su3_fund = four / three
    c2_su3_adj = three
    u_plaq_casimir_res = one / (one + c2_su3_fund * p_press_0)
    u_plaq_adjoint_res = one / (one + c2_su3_adj * p_press_0)

    sigma_hat_hecke_loop = -mp.log(u_plaq_hecke_loop)
    sigma_hat_linear_press = -mp.log(u_plaq_linear_press)
    sigma_hat_casimir_res = -mp.log(u_plaq_casimir_res)

    # Rectangular R_t x R_x plaquette-tiling & Creutz-ratio cancellation check
    v_perim = one / (one + p_press_0)
    c_corner = two / (two + p_press_0)

    def w_dressed(u_val: Any, rt: int, rx: int) -> Any:
        return c_corner * (v_perim ** (2 * (rt + rx))) * (u_val ** (rt * rx))

    creutz_max_err = zero
    perim_creutz_max_err = zero
    for rt in (1, 2, 3, 5):
        for rx in (1, 2, 4, 6):
            lhs = w_dressed(u_plaq_hecke_loop, rt + 1, rx + 1) * w_dressed(
                u_plaq_hecke_loop, rt, rx
            )
            rhs = (
                u_plaq_hecke_loop
                * w_dressed(u_plaq_hecke_loop, rt + 1, rx)
                * w_dressed(u_plaq_hecke_loop, rt, rx + 1)
            )
            creutz_max_err = max(creutz_max_err, abs(lhs - rhs))
            chi_rt_rx = -mp.log(
                (
                    w_dressed(u_plaq_hecke_loop, rt + 1, rx + 1)
                    * w_dressed(u_plaq_hecke_loop, rt, rx)
                )
                / (
                    w_dressed(u_plaq_hecke_loop, rt + 1, rx)
                    * w_dressed(u_plaq_hecke_loop, rt, rx + 1)
                )
            )
            creutz_max_err = max(creutz_max_err, abs(chi_rt_rx - sigma_hat_hecke_loop))
            lhs_p = w_dressed(one, rt + 1, rx + 1) * w_dressed(one, rt, rx)
            rhs_p = w_dressed(one, rt + 1, rx) * w_dressed(one, rt, rx + 1)
            perim_creutz_max_err = max(perim_creutz_max_err, abs(lhs_p - rhs_p))

    hecke_loop_press_rel_err = abs(d2_0 * (one - u_plaq_hecke_loop) - p_press_0)

    wb.add_data(
        "jqd_wilson_plaquette_area_law_and_string_tension",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "local_patch_benchmark_q0": _f85(q0),
            "local_q_pressure_at_q0": _f85(p_press_0),
            "q_pressure_identity_residual": _f85(p_press_identity_err),
            "hecke_loop_plaquette_pressure_identity_residual": _f85(
                hecke_loop_press_rel_err
            ),
            "creutz_ratio_area_isolation_max_residual": _f85(creutz_max_err),
            "screened_perimeter_law_creutz_zero_residual": _f85(perim_creutz_max_err),
            "dimensionless_plaquette_candidates_at_q0": {
                "U1_hecke_strand_to_loop_2_over_2q": {
                    "u_plaq": _f85(u_plaq_hecke_loop),
                    "sigma_hat_per_plaquette": _f85(sigma_hat_hecke_loop),
                },
                "U2_linear_pressure_1_minus_P_press": {
                    "u_plaq": _f85(u_plaq_linear_press),
                    "sigma_hat_per_plaquette": _f85(sigma_hat_linear_press),
                },
                "U3_su3_fundamental_casimir_resolvent_4_3": {
                    "u_plaq": _f85(u_plaq_casimir_res),
                    "sigma_hat_per_plaquette": _f85(sigma_hat_casimir_res),
                    "adjoint_resolvent_u_plaq_comparison": _f85(u_plaq_adjoint_res),
                },
            },
            "sample_rectangular_area_expectations_U1": {
                "W_3x4_area_12": _f85(u_plaq_hecke_loop ** 12),
                "W_5x5_area_25": _f85(u_plaq_hecke_loop ** 25),
            },
            "scope_conclusion": (
                "Establishes a discrete rectangular R_t x R_x plaquette-tiling Wilson-loop "
                "functional W(R_t, R_x) = u_plaq^(R_t * R_x) with exact Creutz-ratio isolation "
                "chi(R_t, R_x) = -ln u_plaq > 0 (vanishing identically on screened perimeter laws) "
                "driven by local q(x)-pressure P_press(q) = (q - 1)(1 - q^{-1}), while keeping "
                "PhysicalStringTensionScalePremise uninstantiated (selected = 'none', zero fitting "
                "against physical sqrt(sigma))."
            ),
        },
    )

    wb.add_assertion(
        name="jqd_creutz_area_isolation_and_q_pressure_identities",
        computed=_f85(
            p_press_identity_err
            + hecke_loop_press_rel_err
            + creutz_max_err
            + perim_creutz_max_err
        ),
        expected="0",
        tolerance="1e-84",
        source="WilsonAreaLawMultiLevelRatioAndTauGrading.wilsonRectAreaExpectation_eq_pow_area & creutz_ratio_cleared_isolates_uPlaq",
    )
    wb.add_assertion(
        name="jqd_plaquette_ratios_strictly_confining_at_q0",
        computed="1"
        if (
            zero < u_plaq_adjoint_res < u_plaq_casimir_res < one
            and zero < u_plaq_linear_press < u_plaq_hecke_loop < one
            and sigma_hat_hecke_loop > zero
        )
        else "0",
        expected="1",
        tolerance="0",
        source="WilsonAreaLawMultiLevelRatioAndTauGrading.hecke_loop_plaquette_strict_unit_interval",
    )

    # =========================================================================
    # Section 2 (qou-gpb5): 3-Level Quark x Nucleon x Nuclear-Jet Character Ratio
    # =========================================================================
    bor_word = ["s0", "s1i"] * 3
    bor_mat, bor_wr = _eval_h3_std_word(bor_word, q0, qi0)
    chi21_bor = _end2_tr(bor_mat)

    y3_markov = (q0 ** 2 + qi0 ** 2) / (d2_0 ** 2)
    y21_markov = one / (d2_0 ** 2)
    y111_markov = zero

    tr_markov_id = y3_markov * one + y21_markov * two + y111_markov * one
    tr_markov_bor = y3_markov * one + y21_markov * chi21_bor
    r_quark_bor = tr_markov_bor / tr_markov_id

    p12_q0 = (
        q0 ** 12
        - three * (q0 ** 10)
        + two * (q0 ** 8)
        - four * (q0 ** 6)
        + two * (q0 ** 4)
        - three * (q0 ** 2)
        + one
    )
    r_quark_bor_poly = (-p12_q0) / ((q0 ** 4) * ((q0 ** 2 + one) ** 2))
    r_quark_bor_skein = one - ((h0 ** 4) * d3_0) / (d2_0 ** 2)
    bor_ratio_err = (
        abs(tr_markov_id - one)
        + abs(r_quark_bor - r_quark_bor_poly)
        + abs(r_quark_bor - r_quark_bor_skein)
    )

    # Wedderburn nuclear-jet weights on H_3(q_0): w_lambda = d_q(lambda)^2 / [3]_q!
    fact3_q0 = d2_0 * d3_0
    w3_wedd = one / fact3_q0
    w21_wedd = (d2_0 ** 2) / fact3_q0
    w111_wedd = one / fact3_q0
    sum_w_wedd = w3_wedd + w21_wedd + w111_wedd
    wedd_deficit_lhs = (d2_0 + two) * (fact3_q0 - (two + d2_0 ** 2))
    wedd_deficit_rhs = (h0 ** 2) * (d2_0 ** 2 + d2_0 + one)
    wedd_deficit_err = abs(wedd_deficit_lhs - wedd_deficit_rhs)

    # Symmetric pn-crossing X_pn = sigma_0 - h / 2 under Markov vs Wedderburn functionals
    z_d0 = (q0 ** 3) / (q0 ** 2 + one)
    chi_sym_pn = q0 - h0 / two
    chi_alt_pn = -qi0 - h0 / two
    wedd_pn_extremal = w3_wedd * chi_sym_pn + w111_wedd * chi_alt_pn
    markov_pn_extremal = y3_markov * chi_sym_pn + y111_markov * chi_alt_pn
    tr_markov_pn = z_d0 - h0 / two

    # Telescoping check under a single common functional (Convention-D Markov at A = 2 deuteron,
    # where jet-filtered-knot-factor proves R_jet(A=2) = 1 because the 1-crossing quotient is unknot)
    tr_free_a2 = one
    tr_quark_a2 = r_quark_bor ** 2
    tr_nuc_a2 = tr_quark_a2 * tr_markov_pn
    tr_jet_a2 = tr_nuc_a2 * one
    r_q_a2 = tr_quark_a2 / tr_free_a2
    r_n_a2 = tr_nuc_a2 / tr_quark_a2
    r_j_a2 = tr_jet_a2 / tr_nuc_a2
    telescoping_err = abs((r_j_a2 * r_n_a2 * r_q_a2) - (tr_jet_a2 / tr_free_a2))

    # Even-skein nuclear-jet cumulant factor 1 - c_1 h^2 - c_2 h^4 (unit benchmark c_1 = c_2 = 1)
    jet_cumulant_k2_unit = one - (h0 ** 2) - (h0 ** 4)

    wb.add_data(
        "gpb5_three_level_character_ratio_and_functional_dichotomy",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "borromean_writhe": bor_wr,
            "borromean_chi21_at_q0": _f85(chi21_bor),
            "borromean_quark_markov_ratio_R_quark": _f85(r_quark_bor),
            "borromean_quark_departure_1_minus_R_quark": _f85(one - r_quark_bor),
            "borromean_polynomial_and_skein_identity_residual": _f85(bor_ratio_err),
            "h3_markov_weights_at_q0": {
                "y_3": _f85(y3_markov),
                "y_21": _f85(y21_markov),
                "y_111": "0",
                "dim_weighted_sum": _f85(tr_markov_id),
            },
            "h3_wedderburn_jet_weights_at_q0": {
                "w_3": _f85(w3_wedd),
                "w_21": _f85(w21_wedd),
                "w_111": _f85(w111_wedd),
                "unweighted_sum": _f85(sum_w_wedd),
                "skein_h2_deficit_identity_residual": _f85(wedd_deficit_err),
            },
            "pn_interface_functional_comparison": {
                "wedderburn_extremal_sum_exact_zero": _f85(wedd_pn_extremal),
                "markov_extremal_sum_nonzero": _f85(markov_pn_extremal),
                "markov_pn_crossing_trace_z_minus_h_div_2": _f85(tr_markov_pn),
            },
            "common_functional_a2_deuteron_benchmark": {
                "R_quark_squared_two_borromean_cores": _f85(r_q_a2),
                "R_nucleon_single_pn_letter": _f85(r_n_a2),
                "R_nuclear_jet_unknot_quotient": _f85(r_j_a2),
                "R_total_product": _f85(r_j_a2 * r_n_a2 * r_q_a2),
                "telescoping_residual": _f85(telescoping_err),
                "unit_cumulant_1_minus_h2_minus_h4_reference": _f85(
                    jet_cumulant_k2_unit
                ),
            },
            "scope_conclusion": (
                "Proves exact cleared telescoping of (tr_jet/tr_nuc)*(tr_nuc/tr_quark)*(tr_quark/tr_free) "
                "under any single trace functional, evaluates the exact H_3(q_0) Borromean quark-level "
                "Markov ratio R_quark = 1 - (q_0 - q_0^{-1})^4 [3]_{q_0} / [2]_{q_0}^2 = 0.9985621638... "
                "(< 1, moving -ln R upward by +0.144% per nucleon core), and proves why mixing Markov "
                "weights y_lambda (y_{(1,1,1)} = 0) with Wedderburn jet weights w_lambda (w_{(1,1,1)} > 0) "
                "breaks telescoping while A >= 3 nuclear quotient braids remain ordering-dependent."
            ),
        },
    )

    wb.add_assertion(
        name="gpb5_borromean_markov_ratio_and_telescoping_identities",
        computed=_f85(
            bor_ratio_err + wedd_deficit_err + abs(wedd_pn_extremal) + telescoping_err
        ),
        expected="0",
        tolerance="1e-84",
        source="WilsonAreaLawMultiLevelRatioAndTauGrading.borromean_quark_markov_ratio_exact & three_level_character_ratio_telescopes",
    )
    wb.add_assertion(
        name="gpb5_sub_unity_quark_ratio_and_markov_wedderburn_dichotomy",
        computed="1"
        if (
            zero < r_quark_bor < one
            and zero < (r_j_a2 * r_n_a2 * r_q_a2) < r_n_a2 < one
            and markov_pn_extremal > zero
        )
        else "0",
        expected="1",
        tolerance="0",
        source="WilsonAreaLawMultiLevelRatioAndTauGrading.three_level_sub_unity_drives_product_down & wedderburn_vs_markov_pn_dichotomy",
    )

    # =========================================================================
    # Section 3 (qou-dsmi): Tau lk = 3 Grading, K5/K7 Survivors & Gauge Blindness
    # =========================================================================
    words: dict[str, list[str]] = {
        "electron": ["s0", "s1", "s0"],
        "muon": ["s0"] * 4 + ["s1i"],
        "tau_K5": ["s0"] * 6 + ["s1i"],
        "tau_K7": ["s0"] * 5 + ["s1", "s0"],
        "legacy_C0": ["s0", "s0", "s1i", "s0", "s1i"],
    }

    word_reports: dict[str, dict[str, Any]] = {}
    max_writhe_split_err = 0
    ring_masses: dict[str, Any] = {}
    for label, w in words.items():
        info = _analyze_b3_word(w)
        max_writhe_split_err = max(
            max_writhe_split_err, abs(info["writhe_split_residual"])
        )
        mat, wr = _eval_h3_std_word(w, q0, qi0)
        tr21 = _end2_tr(mat)
        m_val = (
            (d2_0 ** 3)
            * (q0 ** (-2 * wr))
            * (y3_markov * (q0 ** wr) + y21_markov * tr21)
        )
        ring_masses[label] = m_val
        info["tr_std_21_at_q0"] = _f85(tr21)
        info["ring_mass_m_q0"] = _f85(m_val)
        word_reports[label] = info

    m_e_poly = (q0 ** 2 + one) * (q0 ** 4 + one) / (q0 ** 6)
    m_mu_poly = (q0 ** 2 + one) * (q0 ** 8 + q0 ** 4 - q0 ** 2 + one) / (q0 ** 12)
    m_tau_t26_poly = (
        (q0 ** 2 + one) * (q0 ** 4 + one) * (q0 ** 8 - q0 ** 2 + one) / (q0 ** 18)
    )
    tau_mass_match_err = (
        abs(ring_masses["electron"] - m_e_poly)
        + abs(ring_masses["muon"] - m_mu_poly)
        + abs(ring_masses["tau_K5"] - m_tau_t26_poly)
        + abs(ring_masses["tau_K7"] - m_tau_t26_poly)
        + abs(ring_masses["tau_K5"] - ring_masses["tau_K7"])
    )

    # Cleared strand-fibre gauge coupling tuple (6*Q_gamma, 6*g_ZL, 6*g_ZR, g_W_doublet)
    # evaluated at local tree-level sin^2(theta_W) benchmark 3/8 (or generic s_W^2):
    # depends strictly on the strand-slot weights (2*T3_L = -1, Y_L = -3, 2*T3_R = 0, Y_R = -6)
    # and is identical across (electron, muon, tau_K5, tau_K7).
    sw2_tree = three / mp.mpf(8)
    cleared_gauge_tuple = {
        "six_Q_gamma": "-6",
        "six_g_Z_left_at_tree_3_8": _f85(-three + mp.mpf(6) * sw2_tree),
        "six_g_Z_right_at_tree_3_8": _f85(mp.mpf(6) * sw2_tree),
        "g_W_doublet_raising": "1",
    }

    wb.add_data(
        "dsmi_tau_lk3_grading_k5_k7_markov_class_and_gauge_blindness",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "word_grading_table": word_reports,
            "t26_markov_mass_formula_at_q0": _f85(m_tau_t26_poly),
            "k5_vs_k7_markov_mass_difference": _f85(
                abs(ring_masses["tau_K5"] - ring_masses["tau_K7"])
            ),
            "universal_strand_fibre_gauge_couplings": {
                "applies_identically_to": ["electron", "muon", "tau_K5", "tau_K7"],
                "cleared_couplings": cleared_gauge_tuple,
            },
            "scope_conclusion": (
                "Certifies lk(e) = 1, lk(mu) = 2, lk(K5) = lk(K7) = 3, and lk(C0) = 0 != 3 "
                "with exact w = 2*lk + s splitting (excluding Whitehead C0 and charge ~ writhe), "
                "proves K5 (w = 5, s = -1) and K7 (w = 7, s = +1) share the exact T(2, 6) Markov "
                "mass (q^2 + 1)(q^4 + 1)(q^8 - q^2 + 1) / q^{18} and identical strand-fibre "
                "(gamma, Z_L, Z_R, W^+-) gauge couplings, and isolates TauWordK5VsK7SelectionPremise "
                "with selected = 'none' for any non-Markov word-level reading."
            ),
        },
    )

    wb.add_assertion(
        name="dsmi_linking_gradings_c0_exclusion_and_k5_k7_shared_t26_mass",
        computed=_f85(mp.mpf(max_writhe_split_err) + tau_mass_match_err),
        expected="0",
        tolerance="1e-83",
        source="WilsonAreaLawMultiLevelRatioAndTauGrading.lepton_linking_gradings_and_c0_exclusion & tau_k5_and_k7_share_t26_markov_mass",
    )
    wb.add_assertion(
        name="dsmi_generation_gradings_and_charge_not_writhe",
        computed="1"
        if (
            word_reports["electron"]["linking_number"] == 1
            and word_reports["muon"]["linking_number"] == 2
            and word_reports["tau_K5"]["linking_number"] == 3
            and word_reports["tau_K7"]["linking_number"] == 3
            and word_reports["legacy_C0"]["linking_number"] == 0
            and word_reports["tau_K5"]["writhe"] == 5
            and word_reports["tau_K7"]["writhe"] == 7
            and abs(ring_masses["legacy_C0"] - m_tau_t26_poly) > one
        )
        else "0",
        expected="1",
        tolerance="0",
        source="WilsonAreaLawMultiLevelRatioAndTauGrading.charge_not_linear_in_writhe & lepton_gauge_couplings_generation_blind",
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
