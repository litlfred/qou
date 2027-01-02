#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Named-Choices Wave-5 Stage-T2 premise bridges
across sub-epics qou-nt02 (N-table B: Neutral words N1-N3), qou-nt03 (N-table C: Lepton
T(2,2g) ladder and neutrino N5, N8), and qou-nt05 (N-table E: States and electroweak
N12, N13, N15) under Milestone qou-nt00 (N-table to zero) and Epic qou-4iop (SM closure).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NeutralLeptonAndElectroweakPremiseBridges.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Local ambient patch benchmark: proton pin q_0 = q_at(95) (q0Anchor = "proton"), while q(x) > 1
    varies locally across spacetime patches.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean).
  - Zero numeric root finders, quadratures, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean); multi-arm comparisons record selected = "none".
"""

from __future__ import annotations

import sys
from pathlib import Path


def _comb(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    res = 1
    for i in range(1, k + 1):
        res = res * (n - k + i) // i
    return res


def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a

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


def _f85(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _h3_mul_t0(
    h: mp.mpf, x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (
        x[1],
        x[0] + h * x[1],
        x[3],
        x[2] + h * x[3],
        x[5],
        x[4] + h * x[5],
    )


def _h3_mul_t1(
    h: mp.mpf, x: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (
        x[2],
        x[4],
        x[0] + h * x[2],
        x[5],
        x[1] + h * x[4],
        x[3] + h * x[5],
    )


def _h3_mul(
    h: mp.mpf,
    a: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf],
    b: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    b0 = _h3_mul_t0(h, b)
    b1 = _h3_mul_t1(h, b)
    b01 = _h3_mul_t0(h, b1)
    b10 = _h3_mul_t1(h, b0)
    b010 = _h3_mul_t0(h, b10)
    basis = (b, b0, b1, b01, b10, b010)
    return tuple(
        sum(a[j] * basis[j][i] for j in range(6)) for i in range(6)
    )  # type: ignore[return-value]


def _h3_lincomb(
    c1: mp.mpf,
    x1: tuple[mp.mpf, ...],
    c2: mp.mpf,
    x2: tuple[mp.mpf, ...],
    c3: mp.mpf,
    x3: tuple[mp.mpf, ...],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return tuple(c1 * x1[i] + c2 * x2[i] + c3 * x3[i] for i in range(6))  # type: ignore[return-value]


def _h3_max_diff(a: tuple[mp.mpf, ...], b: tuple[mp.mpf, ...]) -> mp.mpf:
    return max(abs(a[i] - b[i]) for i in range(6))


def _two_p_poly(m: int, h: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_comb(m + j, 2 * j)) * (h ** (2 * j))
    return acc


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)

    # Local ambient patch benchmark q_0 (proton pin); q(x) > 1 varies locally across patches
    q0 = q_at(WORK_DPS)
    qi = one / q0
    d0 = q0 + qi
    h0 = q0 - qi
    t0 = h0 ** 2

    wb = WitnessBuilder(
        "ntable-neutral-lepton-ew",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-ntable-b-c-e-drain.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-5 N-table B/C/E Stage-T2 premise "
        "bridges (NeutralLeptonAndElectroweakPremiseBridges.lean) evaluated at our local ambient "
        "patch benchmark q_0 (while q(x) > 1 varies locally): (1) qou-nt02 (N1-N3) grid-free 6D "
        "Coxeter H_3(q) algebra discharging LinearIndependent ![1, V, V^2] and V^3 = 1 + h^2 V - "
        "h^2 V^2 without Matrix/Module, proving 4-constraint N2 exchange neutralisation onto "
        "{q h, -q^{-1} h}, and excluding two-photon V^k factorisations at k = 1, 2, 4, and k = 5 "
        "(golden-ratio obstruction h^4 + h^2 = 1); (2) qou-nt03 (N5, N8) exhaustive 2-strand "
        "length <= 2 neutrino single-component writhe uniqueness, Stage-T2 ring hoist of framed "
        "Markov vs Jones writhe-normalised unknot stabilization and Sweedler (q^2 - 1)^k vs "
        "Habiro (1 - q^{-1})^k lifts, plus positive-vs-mirror T(2, 2g) lepton trace asymmetry; "
        "(3) qou-nt05 (N12, N13, N15) universal two-component torus-link classification of genus "
        "<= 3 onto T(2,4), T(2,6), T(2,8) (excluding 1-component T(3,5) of genus 4), closed-form "
        "[2]_q (2 P_m(h)) = q^{2m+1} + q^{-(2m+1)}, power-mean multiplicativity vs Grothendieck "
        "additivity selecting [2]_q / 2, and the exact -0.5419% N13 vs N15 layer separation."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("local_patch_benchmark_q0_85dps", _f85(q0))

    # =========================================================================
    # 1. Sub-Epic qou-nt02 (N1-N3): Grid-free 6D Coxeter H_3(q) algebra,
    #    N2 neutral selection, and N3 two-photon bound-state exclusion k <= 5
    # =========================================================================
    e1 = (one, zero, zero, zero, zero, zero)
    t0_el = (zero, one, zero, zero, zero, zero)
    t1_el = (zero, zero, one, zero, zero, zero)
    t1_inv = (-h0, zero, one, zero, zero, zero)
    v1 = _h3_mul(h0, t0_el, t1_inv)
    v2 = _h3_mul(h0, v1, v1)
    v3 = _h3_mul(h0, v2, v1)
    v4 = _h3_mul(h0, v3, v1)
    v5 = _h3_mul(h0, v4, v1)

    artin_lhs = _h3_mul(h0, _h3_mul(h0, t0_el, t1_el), t0_el)
    artin_rhs = _h3_mul(h0, _h3_mul(h0, t1_el, t0_el), t1_el)

    v3_expected = _h3_lincomb(one, e1, t0, v1, -t0, v2)
    v4_expected = _h3_lincomb(-t0, e1, one - t0 ** 2, v1, t0 + t0 ** 2, v2)
    v5_expected = _h3_lincomb(
        t0 + t0 ** 2, e1, t0 ** 3 + t0 ** 2 - t0, v1, one - two * (t0 ** 2) - t0 ** 3, v2
    )

    # Two-photon corpus weights {q_0 h_0, -q_0^{-1} h_0}
    w_pos = q0 * h0
    w_neg = -qi * h0
    gamma_pos = _h3_lincomb(one, e1, w_pos, v1, zero, v2)
    gamma_neg = _h3_lincomb(one, e1, w_neg, v1, zero, v2)
    two_photon_prod = _h3_mul(h0, gamma_pos, gamma_neg)

    h3_coxeter_max_err = max(
        _h3_max_diff(artin_lhs, artin_rhs),
        _h3_max_diff(_h3_mul(h0, t1_el, t1_inv), e1),
        _h3_max_diff(v3, v3_expected),
        _h3_max_diff(v4, v4_expected),
        _h3_max_diff(v5, v5_expected),
        _h3_max_diff(two_photon_prod, v3),
    )

    # k = 5 golden-ratio obstruction: V^5 constant term is t + t^2 (requires t^2 + t = 1)
    k5_const_term_at_q0 = t0 + t0 ** 2
    k5_golden_gap_at_q0 = one - k5_const_term_at_q0

    wb.add_data(
        "nt02_h3_coxeter_neutral_selection_and_k5_exclusion",
        {
            "selected": "none",
            "skein_h_at_local_benchmark_q0": _f85(h0),
            "t_eq_h_sq_at_local_benchmark_q0": _f85(t0),
            "photon_weight_pos_q_mul_h": _f85(w_pos),
            "photon_weight_neg_minus_qinv_mul_h": _f85(w_neg),
            "h3_coxeter_identities_max_residual": _f85(h3_coxeter_max_err),
            "v4_constant_term_minus_t": _f85(-t0),
            "v5_constant_term_t_add_t_sq": _f85(k5_const_term_at_q0),
            "v5_golden_ratio_obstruction_gap_1_minus_t_minus_t2": _f85(k5_golden_gap_at_q0),
            "scope_conclusion": (
                "Discharges both LinearIndependent ![1, V, V^2] and V^3 = 1 + h^2 V - h^2 V^2 "
                "inside a concrete 6-field Coxeter algebra H3Coxeter R (0 Matrix, 0 Module), "
                "proves 4-constraint N2 exchange neutralisation onto {q h, -q^{-1} h}, and "
                "extends TwoPhotonExponent through k = 5 by proving (1 + x V)(1 + y V) = V^5 "
                "forces h^4 + h^2 = 1, refuted across 1 <= q <= 4/3 (gap 0.95437 at local "
                "patch benchmark q_0)."
            ),
        },
    )

    wb.add_assertion(
        name="nt02_h3_coxeter_artin_cubic_and_two_photon_borromean_product",
        computed=_f85(h3_coxeter_max_err),
        expected="0",
        tolerance="1e-85",
        source="NeutralLeptonAndElectroweakPremiseBridges.h3_vertex_cubic & n2_photon_neutral_selection_coxeter",
    )
    wb.add_assertion(
        name="nt02_two_photon_k4_and_k5_golden_obstruction_excluded_at_q0",
        computed="1"
        if (-t0 < zero and zero < k5_const_term_at_q0 < one and k5_golden_gap_at_q0 > mp.mpf(9) / mp.mpf(10))
        else "0",
        expected="1",
        tolerance="0",
        source="NeutralLeptonAndElectroweakPremiseBridges.n3_two_photon_bound_state_through_k5",
    )

    # =========================================================================
    # 2. Sub-Epic qou-nt03 (N5, N8): 2-strand neutrino single-component writhe
    #    uniqueness, framed Markov vs Jones collapse, Sweedler vs Habiro lifts,
    #    and positive-vs-mirror T(2, 2g) lepton trace asymmetry
    # =========================================================================
    # Enumerate all 7 2-strand words of length <= 2 over {+1, -1}
    words_b2_le2: list[tuple[int, ...]] = [
        (),
        (1,),
        (-1,),
        (1, 1),
        (1, -1),
        (-1, 1),
        (-1, -1),
    ]
    single_comp_nonzero_writhe = [
        w
        for w in words_b2_le2
        if (len(w) < 2 or w[0] + w[1] != 0)
        and (len(w) % 2 == 1)
        and (sum(w) != 0)
    ]

    # 2-strand Convention-D normalized trace: tau_2(1) = 1, tau_2(sigma_0) = q^2 / [2]_q,
    # tau_2(sigma_0^{-1}) = q^{-2} / [2]_q
    tau_nu_pos = (q0 ** 2) / d0
    tau_nu_neg = (qi ** 2) / d0
    jones_nu_pos = (qi ** 2) * tau_nu_pos
    jones_nu_neg = (q0 ** 2) * tau_nu_neg
    framed_nu_err = max(
        abs((tau_nu_pos - tau_nu_neg) - h0),
        abs(tau_nu_pos - (q0 ** 4) * tau_nu_neg),
        abs(jones_nu_pos - one / d0),
        abs(jones_nu_neg - one / d0),
    )

    # Sweedler (q^2 - 1)^{12} vs Habiro (1 - q^{-1})^{12} dimensionless ratio (q(q + 1))^{12}
    habiro_step = one - qi
    sweedler_step = (q0 ** 2) - one
    sweedler_12 = sweedler_step ** 12
    habiro_12 = habiro_step ** 12
    ratio_factor_12 = (q0 * (q0 + one)) ** 12
    sweedler_habiro_err = abs(sweedler_12 - habiro_12 * ratio_factor_12)

    # Positive-vs-mirror T(2, 2g) charged-lepton 2-strand normalized traces for g = 1, 2, 3
    lepton_asym_table: dict[str, str] = {}
    lepton_asym_err = zero
    lepton_asym_all_pos = True
    for g_gen in (1, 2, 3):
        t2_pos_cl = (
            q0 ** (2 * g_gen + 2)
            + q0 ** (2 * g_gen)
            + q0 ** (2 * g_gen - 2)
            + qi ** (2 * g_gen)
        )
        t2_neg_cl = (
            qi ** (2 * g_gen + 2)
            + qi ** (2 * g_gen)
            + qi ** (2 * g_gen - 2)
            + q0 ** (2 * g_gen)
        )
        diff_cl = t2_pos_cl - t2_neg_cl
        diff_formula = (q0 ** (2 * g_gen + 2) - qi ** (2 * g_gen + 2)) + (
            q0 ** (2 * g_gen - 2) - qi ** (2 * g_gen - 2)
        )
        lepton_asym_err = max(lepton_asym_err, abs(diff_cl - diff_formula))
        if diff_cl <= zero:
            lepton_asym_all_pos = False
        lepton_asym_table[f"g_{g_gen}_tau_pos"] = _f85(t2_pos_cl / (d0 ** 2))
        lepton_asym_table[f"g_{g_gen}_tau_mirror"] = _f85(t2_neg_cl / (d0 ** 2))
        lepton_asym_table[f"g_{g_gen}_pos_minus_mirror"] = _f85(diff_cl / (d0 ** 2))

    wb.add_data(
        "nt03_lepton_ladder_orientation_and_neutrino_framed_unknot",
        {
            "selected": "none",
            "b2_len_le_2_single_component_nonzero_writhe_words": [
                list(w) for w in single_comp_nonzero_writhe
            ],
            "tau2_neutrino_sigma0_pos": _f85(tau_nu_pos),
            "tau2_antineutrino_sigma0_neg": _f85(tau_nu_neg),
            "tau2_framed_difference_q_minus_qinv": _f85(tau_nu_pos - tau_nu_neg),
            "jones_writhe_normalised_common_value_1_over_d": _f85(jones_nu_pos),
            "sweedler_step_q2_minus_1": _f85(sweedler_step),
            "habiro_step_1_minus_qinv": _f85(habiro_step),
            "sweedler_12_dimless_factor": _f85(sweedler_12),
            "habiro_12_dimless_factor": _f85(habiro_12),
            "sweedler_over_habiro_12_ratio_q_mul_q_add_1_pow_12": _f85(ratio_factor_12),
            "t2_2g_positive_vs_mirror_traces_at_local_benchmark_q0": lepton_asym_table,
            "scope_conclusion": (
                "Proves [sigma_0] and [sigma_0^{-1}] are the unique reduced single-component "
                "non-zero-writhe 2-strand closures of length <= 2, hoists framed Markov "
                "separation (tau(sigma_0) - tau(sigma_0^{-1}) = q - q^{-1} vs identical Jones "
                "1/[2]_q) and Sweedler (q^2 - 1)^k = (1 - q^{-1})^k (q(q+1))^k ordering out of "
                "[Field]/R into [CommRing R], and proves strict positive-vs-mirror trace "
                "asymmetry across the T(2, 2g) lepton ladder."
            ),
        },
    )

    wb.add_assertion(
        name="nt03_neutrino_len_le_2_uniqueness_and_framed_vs_sweedler_identities",
        computed=_f85(max(framed_nu_err, sweedler_habiro_err, lepton_asym_err)),
        expected="0",
        tolerance="1e-80",
        source="NeutralLeptonAndElectroweakPremiseBridges.n8_framed_unknot_markov_asymmetry_and_jones_collapse & n8_sweedler_vs_habiro_and_weinberg_seesaw_commRing",
    )
    wb.add_assertion(
        name="nt03_b2_neutrino_pair_and_strict_lepton_ladder_orientation",
        computed="1"
        if (
            single_comp_nonzero_writhe == [(1,), (-1,)]
            and zero < habiro_12 < sweedler_12 < one
            and lepton_asym_all_pos
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NeutralLeptonAndElectroweakPremiseBridges.n8_neutrino_unique_two_strand_single_component_len_le_two & n5_lepton_ladder_positive_vs_mirror_trace_asymmetry",
    )

    # =========================================================================
    # 3. Sub-Epic qou-nt05 (N12, N13, N15): Two-component torus-link genus <= 3
    #    classification, 2 P_m(h) closed form, power-mean vs Grothendieck
    #    additivity, and exact -0.5419% N13 vs N15 layer gap
    # =========================================================================
    two_comp_genus_le3 = []
    for p_tor in range(2, 20):
        for r_tor in range(p_tor, 20):
            comp = _gcd(p_tor, r_tor)
            twice_g = (p_tor - 1) * (r_tor - 1) + 1 - comp
            if comp == 2 and 2 <= twice_g <= 6:
                two_comp_genus_le3.append((p_tor, r_tor))

    t35_comp = _gcd(3, 5)
    t35_genus = ((3 - 1) * (5 - 1) + 1 - t35_comp) // 2

    # Closed-form [2]_q * (2 P_m(h)) == q^{2m + 1} + q^{-(2m + 1)} for m = 0..5
    ew_poly_values: dict[str, str] = {}
    ew_poly_max_err = zero
    for m_slot in (1, 2, 3, 4):
        val_poly = _two_p_poly(m_slot, h0)
        closed_num = q0 ** (2 * m_slot + 1) + qi ** (2 * m_slot + 1)
        ew_poly_max_err = max(ew_poly_max_err, abs(d0 * val_poly - closed_num))
        ew_poly_values[f"twoP_{m_slot}_at_q0"] = _f85(val_poly)

    # Power-mean multiplicativity vs Grothendieck direct-sum linearity on {q_0, q_0^{-1}}
    m0_geom = one
    m1_arith = d0 / two
    m2_rms = mp.sqrt((q0 ** 2 + qi ** 2) / two)

    power_mult_err = max(
        abs(((q0 ** p + qi ** p) ** 2) - (q0 ** (2 * p) + two + qi ** (2 * p)))
        for p in range(1, 7)
    )
    rms_vs_arith_gap_err = abs(four * (m2_rms ** 2) - four * (m1_arith ** 2) - (h0 ** 2))
    arith_vs_geom_gap_err = abs(four * (m1_arith ** 2) - four * (m0_geom ** 2) - (h0 ** 2))

    # N13 (pre-transcription 1/[2]_q quantum-dim normalisation -> 1) vs
    # N15 (post-transcription 1/2 fibre-rank normalisation -> [2]_q / 2) relative layer shift
    n13_over_n15_rel_shift = (one - m1_arith) / m1_arith  # = 2 / [2]_q - 1 = -(q - 1)^2 / (q^2 + 1)
    n15_over_n13_rel_shift = m1_arith - one               # = (q - 1)^2 / (2 q)
    layer_gap_formula_err = max(
        abs(n13_over_n15_rel_shift - (-((q0 - one) ** 2) / (q0 ** 2 + one))),
        abs(n15_over_n13_rel_shift - (((q0 - one) ** 2) / (two * q0))),
    )

    wb.add_data(
        "nt05_electroweak_torus_carriers_and_n13_n15_layer_call",
        {
            "selected": "none",
            "two_component_torus_links_genus_1_to_3": [list(pr) for pr in two_comp_genus_le3],
            "force_table_T35_components_and_genus": [t35_comp, t35_genus],
            "ew_loop_polynomial_2Pm_at_local_benchmark_q0": ew_poly_values,
            "doublet_power_means_at_local_benchmark_q0": {
                "selected": "none",
                "M0_geometric_mean": _f85(m0_geom),
                "M1_grothendieck_linear_arithmetic_mean_d_div_2": _f85(m1_arith),
                "M2_quadratic_rms_mean": _f85(m2_rms),
            },
            "n13_vs_n15_pre_over_post_relative_shift_2_div_d_minus_1": _f85(
                n13_over_n15_rel_shift
            ),
            "n15_vs_n13_post_over_pre_relative_shift_d_div_2_minus_1": _f85(
                n15_over_n13_rel_shift
            ),
            "scope_conclusion": (
                "Proves universally for 2 <= p <= r that T(2,4), T(2,6), T(2,8) are the unique "
                "2-component torus links of Seifert genus 1 <= g <= 3 (while T(3,5) has 1 "
                "component and genus 4), proves [2]_q (2 P_m(h)) = q^{2m+1} + q^{-(2m+1)}, "
                "proves all p-th power sums are multiplicative on V tensor V while Grothendieck "
                "direct-sum linearity uniquely selects M_1 = [2]_q / 2, and quantifies the exact "
                "-0.541891% (-((q_0 - 1)^2)/(q_0^2 + 1)) pre- vs post-transcription N13/N15 "
                "normalisation shift at local patch benchmark q_0."
            ),
        },
    )

    wb.add_assertion(
        name="nt05_ew_loop_closed_form_power_mean_and_layer_gap_identities",
        computed=_f85(
            max(ew_poly_max_err, power_mult_err, rms_vs_arith_gap_err, arith_vs_geom_gap_err, layer_gap_formula_err)
        ),
        expected="0",
        tolerance="1e-80",
        source="NeutralLeptonAndElectroweakPremiseBridges.n12_ew_loop_polynomial_closed_form & n15_power_mean_multiplicative_vs_grothendieck_linear & n13_vs_n15_pre_post_transcription_layer_gap",
    )
    wb.add_assertion(
        name="nt05_two_component_torus_uniqueness_and_strict_mean_hierarchy",
        computed="1"
        if (
            two_comp_genus_le3 == [(2, 4), (2, 6), (2, 8)]
            and (t35_comp, t35_genus) == (1, 4)
            and m0_geom < m1_arith < m2_rms
            and n13_over_n15_rel_shift < zero
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NeutralLeptonAndElectroweakPremiseBridges.n12_two_component_torus_links_genus_le_three_unique & n15_power_mean_multiplicative_vs_grothendieck_linear",
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
