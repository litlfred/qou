#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Named-Choices Wave-2 algebraic reductions for
N50 raw-normalised Thomas spin-orbit candidate D_Thomas(q) = (q - 1)/(4 q^2) inside the
Mayer-Jensen 7-magic chamber (qou-kewy, qou-nk50), N20 Artinian jet-ring slot totality and
exact closed-form Borromean Markov zero in (q_0, 2) (qou-4xi8), and N64 4D hypercubic B_4
isotropy eliminating S_4 bilinear anisotropy and setting the (a/xi)^2 / 12 lattice artefact
(qou-0qdl, Milestone qou-nt00, Epic qou-4iop).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/NilssonThomasChamberAndIsotropicTotality.lean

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

# Strictly isolated prior-art literature comparison constant (Raychev et al. 1998 u_q(3) Nilsson fit)
COMPARISON_BOUNDARY: dict[str, str] = {
    "raychev1998_u_q3_tau_nilsson": "0.021948",
}

# Exact 30 chamber-ordered subshells (n_osc, ell, aligned) matching
# QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow.chamberOrderedSubshell
CHAMBER_SUBSHELLS_30: list[tuple[int, int, bool]] = [
    (0, 0, True),   # 0:  cum =   2 (magic)
    (1, 1, True),   # 1:  cum =   6
    (1, 1, False),  # 2:  cum =   8 (magic)
    (2, 2, True),   # 3:  cum =  14
    (2, 0, True),   # 4:  cum =  16
    (2, 2, False),  # 5:  cum =  20 (magic)
    (3, 3, True),   # 6:  cum =  28 (magic)
    (3, 1, True),   # 7:  cum =  32
    (3, 3, False),  # 8:  cum =  38
    (3, 1, False),  # 9:  cum =  40
    (4, 4, True),   # 10: cum =  50 (magic)
    (4, 2, True),   # 11: cum =  56
    (4, 4, False),  # 12: cum =  64
    (4, 0, True),   # 13: cum =  66
    (4, 2, False),  # 14: cum =  70
    (5, 5, True),   # 15: cum =  82 (magic)
    (5, 3, True),   # 16: cum =  90
    (5, 5, False),  # 17: cum = 100
    (6, 6, True),   # 18: cum = 114
    (5, 1, True),   # 19: cum = 118
    (5, 3, False),  # 20: cum = 124
    (5, 1, False),  # 21: cum = 126 (magic)
    (6, 4, True),   # 22: cum = 136
    (7, 7, True),   # 23: cum = 152
    (6, 6, False),  # 24: cum = 164
    (6, 2, True),   # 25: cum = 170
    (6, 4, False),  # 26: cum = 178
    (6, 0, True),   # 27: cum = 180
    (6, 2, False),  # 28: cum = 184
    (7, 5, True),   # 29: cum = 196
]

MAGIC_CUT_INDICES: set[int] = {0, 2, 5, 6, 10, 15, 21}
MAGIC_CLOSURES_7: list[int] = [2, 8, 20, 28, 50, 82, 126]


def _f85(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _subshell_deg(s: tuple[int, int, bool]) -> int:
    _, ell, aligned = s
    if ell == 0:
        return 2
    return 2 * ell + 2 if aligned else 2 * ell


def _twice_nilsson_centroid(
    omega: mp.mpf, c_so: mp.mpf, d_l2: mp.mpf, s: tuple[int, int, bool]
) -> mp.mpf:
    n_osc, ell, aligned = s
    base = mp.mpf(2 * n_osc) * omega
    cent = (mp.mpf(2 * ell * (ell + 1)) - mp.mpf(n_osc * (n_osc + 3))) * d_l2
    if ell == 0:
        so = mp.mpf(0)
    elif aligned:
        so = -mp.mpf(2 * ell) * c_so
    else:
        so = mp.mpf(2 * (ell + 1)) * c_so
    return base - cent + so


def _qbal(k: int, qv: mp.mpf, qinv: mp.mpf) -> mp.mpf:
    return (qv ** k - qinv ** k) / (qv - qinv)


def _end2_mul(
    a: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
    b: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _p12_borromean(qv: mp.mpf) -> mp.mpf:
    return (
        qv ** 12
        - mp.mpf(3) * (qv ** 10)
        + mp.mpf(2) * (qv ** 8)
        - mp.mpf(4) * (qv ** 6)
        + mp.mpf(2) * (qv ** 4)
        - mp.mpf(3) * (qv ** 2)
        + mp.mpf(1)
    )


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    twelve = mp.mpf(12)
    sixteen = mp.mpf(16)
    n100 = mp.mpf(100)

    q0 = q_at(WORK_DPS)
    qi = one / q0
    d0 = q0 + qi
    h0 = q0 - qi

    wb = WitnessBuilder(
        "ntable-n50-n20-n64",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-ntable-n50-n20-n64-drain.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of three Wave-2 Named-Choice reductions "
        "(NilssonThomasChamberAndIsotropicTotality.lean): (1) N50 raw-normalised Thomas "
        "spin-orbit candidate D_Thomas(q_0) = (q_0 - 1)/(4 q_0^2) inside both the Mayer-Jensen "
        "intruder cone and the 7/7 zero-false-positive magic-gap chamber (0.02014, 0.02556) "
        "with |D_Thomas(q_0) - 11/500| < 1/3000; (2) N20 Artinian jet-ring skein nilpotence "
        "h^{N+1} = q^{-(N+1)}(q+1)^{N+1}(q-1)^{N+1} and exact closed-form Viete root q_zero "
        "in (111/100, 2) of the Convention-D Borromean Markov numerator P_12(q) = q^6(y^3 - 4y - 1) "
        "contrasted with strictly positive fidelity energy denominator; (3) N64/N65 4D hypercubic "
        "B_4 signed-permutation isotropy killing b(sum k_mu)^2 and setting the leading quartic "
        "lattice artefact (a/xi)^2 / 12 = (ln q_0)^2 / 12 alongside |Q_bulk(q_0)|."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0_proton_85dps", _f85(q0))

    # =========================================================================
    # 1. N50 (qou-kewy / qou-nk50): D_Thomas(q_0) = (q_0 - 1) / (4 q_0^2)
    # =========================================================================
    rho_q1 = mp.sqrt(_qbal(2, q0, qi) * _qbal(3, q0, qi) / _qbal(4, q0, qi))
    rho_sq_cleared_err = abs((rho_q1 ** 2) * (q0 ** 4 + one) - (q0 ** 4 + q0 ** 2 + one))
    c_kenyon = rho_q1 * (q0 - one) / two
    d_thomas = (q0 - one) / (four * (q0 ** 2))
    d_thomas_cleared_err = abs(four * (q0 ** 2) * d_thomas - (q0 - one))

    d_nilsson_prod = mp.mpf(11) / mp.mpf(500)
    d_raychev_lit = mp.mpf(COMPARISON_BOUNDARY["raychev1998_u_q3_tau_nilsson"])
    d_chamber_lo_rat = mp.mpf(2014) / mp.mpf(100000)
    d_chamber_hi_rat = mp.mpf(2556) / mp.mpf(100000)
    one_over_3000 = one / mp.mpf(3000)

    # Exact D-slice bounds of InZeroFPSevenMagicGapChamber(1, C_K(q_0), D) cap InMayerJensenIntruderCone
    d_slice_lo = max(
        (one - mp.mpf(14) * c_kenyon) / mp.mpf(6),
        (one - mp.mpf(8) * c_kenyon) / mp.mpf(23),
        (one - mp.mpf(5) * c_kenyon) / mp.mpf(33),
        c_kenyon - one / mp.mpf(10),
    )
    d_slice_hi = min(
        (one - mp.mpf(12) * c_kenyon) / mp.mpf(5),
        (one - mp.mpf(8) * c_kenyon) / mp.mpf(18),
        (one + mp.mpf(3) * c_kenyon) / mp.mpf(47),
        (two - mp.mpf(11) * c_kenyon) / mp.mpf(44),
        (two - mp.mpf(9) * c_kenyon) / mp.mpf(54),
        (one + mp.mpf(5) * c_kenyon) / mp.mpf(40),
    )

    in_zero_fp_facets = all(
        [
            mp.mpf(12) * c_kenyon + mp.mpf(5) * d_thomas < one,
            mp.mpf(8) * c_kenyon + mp.mpf(18) * d_thomas < one,
            -mp.mpf(3) * c_kenyon + mp.mpf(47) * d_thomas < one,
            one < mp.mpf(14) * c_kenyon + mp.mpf(6) * d_thomas,
            one < mp.mpf(8) * c_kenyon + mp.mpf(23) * d_thomas,
            one < mp.mpf(5) * c_kenyon + mp.mpf(33) * d_thomas,
        ]
    )
    in_mj_cone_facets = all(
        [
            c_kenyon > zero,
            d_thomas >= zero,
            mp.mpf(10) * c_kenyon - mp.mpf(10) * d_thomas < one,
            mp.mpf(8) * c_kenyon + mp.mpf(8) * d_thomas < one,
            mp.mpf(11) * c_kenyon + mp.mpf(44) * d_thomas < two,
            mp.mpf(9) * c_kenyon + mp.mpf(54) * d_thomas < two,
            -mp.mpf(5) * c_kenyon + mp.mpf(40) * d_thomas < one,
        ]
    )

    energies_30 = [_twice_nilsson_centroid(one, c_kenyon, d_thomas, s) for s in CHAMBER_SUBSHELLS_30]
    step_gaps_29 = [energies_30[i + 1] - energies_30[i] for i in range(29)]
    cum_occ_29: list[int] = []
    running = 0
    for i in range(29):
        running += _subshell_deg(CHAMBER_SUBSHELLS_30[i])
        cum_occ_29.append(running)

    strictly_ordered_30 = all(g > zero for g in step_gaps_29)
    magic_gaps = [step_gaps_29[i] for i in sorted(MAGIC_CUT_INDICES)]
    nonmagic_gaps = [step_gaps_29[i] for i in range(29) if i not in MAGIC_CUT_INDICES]
    min_magic_gap = min(magic_gaps)
    max_nonmagic_gap = max(nonmagic_gaps)
    top7_indices = sorted(range(29), key=lambda idx: step_gaps_29[idx], reverse=True)[:7]
    top7_closures = sorted(cum_occ_29[idx] for idx in top7_indices)

    diff_vs_nilsson = d_thomas - d_nilsson_prod
    rel_pct_vs_nilsson = diff_vs_nilsson / d_nilsson_prod * n100
    rel_pct_vs_raychev = (d_thomas - d_raychev_lit) / d_raychev_lit * n100

    wb.add_data(
        "n50_thomas_candidate_and_seven_magic_chamber",
        {
            "selected": "none",
            "rho_q1_kenyon_85dps": _f85(rho_q1),
            "c_kenyon_q0_85dps": _f85(c_kenyon),
            "d_thomas_raw_normalised_85dps": _f85(d_thomas),
            "d_nilsson_11_over_500": _f85(d_nilsson_prod),
            "d_raychev1998_u_q3_fit": _f85(d_raychev_lit),
            "abs_diff_d_thomas_sub_11_over_500": _f85(abs(diff_vs_nilsson)),
            "bound_one_over_3000": _f85(one_over_3000),
            "rel_pct_vs_11_over_500": _f85(rel_pct_vs_nilsson),
            "rel_pct_vs_raychev1998": _f85(rel_pct_vs_raychev),
            "exact_chamber_d_slice_lower_at_cK": _f85(d_slice_lo),
            "exact_chamber_d_slice_upper_at_cK": _f85(d_slice_hi),
            "min_twice_magic_gap_at_d_thomas": _f85(min_magic_gap),
            "max_twice_nonmagic_gap_at_d_thomas": _f85(max_nonmagic_gap),
            "zero_fp_magic_dominance_margin": _f85(min_magic_gap - max_nonmagic_gap),
            "top7_gap_closures_up_to_184": top7_closures,
            "scope_conclusion": (
                "Proves over [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] that the "
                "zero-parameter raw-normalised Thomas candidate 4 q^2 D_Thomas = q - 1 (from N43 "
                "clauses (b) and (d)) together with 2 C_K = rho (q - 1) lies strictly inside both "
                "InMayerJensenIntruderCone and InZeroFPSevenMagicGapChamber, reproducing all 7 "
                "spherical magic closures [2, 8, 20, 28, 50, 82, 126] with zero false positives "
                "and |D_Thomas(q_0) - 11/500| = 3.1613e-4 < 1/3000 (+1.437%); honest scope note: "
                "this certifies window compatibility and N50->N43 reduction candidate without "
                "deriving N43's raw radial overlap independently."
            ),
        },
    )

    wb.add_assertion(
        name="n50_cleared_algebraic_relations_rho_and_d_thomas",
        computed=_f85(max(rho_sq_cleared_err, d_thomas_cleared_err)),
        expected="0",
        tolerance="1e-80",
        source="NilssonThomasChamberAndIsotropicTotality.n50_thomas_in_seven_magic_chamber",
    )
    wb.add_assertion(
        name="n50_d_thomas_in_both_cones_and_within_1_over_3000_of_11_over_500",
        computed="1"
        if (
            mp.mpf(41) <= mp.mpf(37) * q0
            and n100 * q0 <= mp.mpf(111)
            and d_chamber_lo_rat < d_thomas < d_chamber_hi_rat
            and d_slice_lo < d_thomas < d_slice_hi
            and abs(diff_vs_nilsson) < one_over_3000
            and in_zero_fp_facets
            and in_mj_cone_facets
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NilssonThomasChamberAndIsotropicTotality.n50_thomas_in_seven_magic_chamber",
    )
    wb.add_assertion(
        name="n50_d_thomas_reproduces_all_seven_magic_numbers_zero_fp",
        computed="1"
        if (
            strictly_ordered_30
            and min_magic_gap > max_nonmagic_gap
            and top7_closures == MAGIC_CLOSURES_7
        )
        else "0",
        expected="1",
        tolerance="0",
        source="RibbonTwistSpinOrbitShapeAndWindow.zero_fp_seven_magic_gaps_dominate_all_nonmagic_up_to_184",
    )

    # =========================================================================
    # 2. N20 (qou-4xi8): Jet-ring skein nilpotence & exact Borromean Markov root
    # =========================================================================
    jet_factor_err = max(
        abs(h0 - qi * (q0 + one) * (q0 - one)),
        abs((h0 ** 5) - (qi ** 5) * ((q0 + one) ** 5) * ((q0 - one) ** 5)),
    )

    hs1 = (q0, one, zero, -qi)
    hs2_inv = (-q0, zero, one, qi)
    bor_a = _end2_mul(hs1, hs2_inv)
    bor_a3 = _end2_mul(bor_a, _end2_mul(bor_a, bor_a))
    bor_trace_q0 = bor_a3[0] + bor_a3[3]
    qi4_q0 = q0 ** 3 + q0 + qi + qi ** 3
    omega_num_q0 = qi4_q0 + d0 * bor_trace_q0
    energy_num_q0 = qi4_q0 + d0 * (bor_trace_q0 ** 2) / two
    p12_q0 = _p12_borromean(q0)
    y_q0 = q0 ** 2 + qi ** 2 - one

    borromean_poly_err = max(
        abs((q0 ** 7) * omega_num_q0 - (-p12_q0 * (q0 ** 2 + one))),
        abs(p12_q0 - (q0 ** 6) * (y_q0 ** 3 - four * y_q0 - one)),
    )

    # Exact closed-form Viete root of depressed cubic y^3 - 4 y - 1 = 0 (w = 1 + y = q^2 + q^-2)
    theta_viete = mp.acos(three * mp.sqrt(three) / sixteen) / three
    y_zero = (four / mp.sqrt(three)) * mp.cos(theta_viete)
    w_zero = one + y_zero
    q_zero = (mp.sqrt(w_zero + two) + mp.sqrt(w_zero - two)) / two
    qi_zero = one / q_zero

    p12_at_q_zero = _p12_borromean(q_zero)
    cubic_at_y_zero = y_zero ** 3 - four * y_zero - one
    bor_trace_at_zero = (one - q_zero ** 2 - qi_zero ** 2) ** 3 - three * (
        one - q_zero ** 2 - qi_zero ** 2
    )
    qi4_zero = q_zero ** 3 + q_zero + qi_zero + qi_zero ** 3
    qi2_zero = q_zero + qi_zero
    omega_num_at_zero = qi4_zero + qi2_zero * bor_trace_at_zero
    energy_num_at_zero = qi4_zero + qi2_zero * (bor_trace_at_zero ** 2) / two

    # Channel fidelity x_1(q) = omega(E_Z(W))^2 / (omega(1) * omega(E_Z(W)^dag E_Z(W))) in [0, 1]
    # Note omega_hat_1_denom = [4]_q + 2 [2]_q:
    denom_state_q0 = qi4_q0 + two * d0
    fidelity_x1_q0 = (omega_num_q0 ** 2) / (denom_state_q0 * energy_num_q0)
    denom_state_zero = qi4_zero + two * qi2_zero
    fidelity_x1_at_zero = (omega_num_at_zero ** 2) / (denom_state_zero * energy_num_at_zero)

    # Rational sign-change evaluations of cleared numerator -P12(q)
    q_111_100 = mp.mpf(111) / n100
    q_8_5 = mp.mpf(8) / mp.mpf(5)
    q_83_50 = mp.mpf(83) / mp.mpf(50)
    neg_p12_111_100 = -_p12_borromean(q_111_100)
    neg_p12_8_5 = -_p12_borromean(q_8_5)
    neg_p12_83_50 = -_p12_borromean(q_83_50)
    neg_p12_2 = -_p12_borromean(two)

    wb.add_data(
        "n20_jet_totality_and_borromean_markov_zero",
        {
            "jet_factorisation_max_residual": _f85(jet_factor_err),
            "borromean_p12_and_cubic_reduction_residual": _f85(borromean_poly_err),
            "borromean_omega_num_at_q0": _f85(omega_num_q0),
            "borromean_energy_num_at_q0": _f85(energy_num_q0),
            "borromean_channel_fidelity_x1_at_q0": _f85(fidelity_x1_q0),
            "depressed_cubic_root_y_zero_closed_form": _f85(y_zero),
            "borromean_markov_root_q_zero_closed_form": _f85(q_zero),
            "p12_residual_at_q_zero": _f85(abs(p12_at_q_zero)),
            "omega_num_residual_at_q_zero": _f85(abs(omega_num_at_zero)),
            "energy_num_at_q_zero_strictly_positive": _f85(energy_num_at_zero),
            "fidelity_x1_at_q_zero_bounded": _f85(fidelity_x1_at_zero),
            "neg_p12_at_111_over_100": _f85(neg_p12_111_100),
            "neg_p12_at_8_over_5": _f85(neg_p12_8_5),
            "neg_p12_at_83_over_50": _f85(neg_p12_83_50),
            "neg_p12_at_2": _f85(neg_p12_2),
            "scope_conclusion": (
                "Proves h = q^-1(q + 1)(q - 1) so (q - 1)^{N+1} = 0 forces h^{N+1} = 0 in every "
                "Artinian jet quotient (exact t-adic slot termination without analytic "
                "convergence hypothesis), reduces the palindromic degree-12 Borromean Markov "
                "numerator P_12(q) over [CommRing R] to the depressed cubic y^3 - 4y - 1 in "
                "y = q^2 + q^-2 - 1, certifies the exact closed-form Viete root "
                "q_zero = 1.6587539788... in (8/5, 83/50) subset (111/100, 2) where omega_num "
                "vanishes, and proves the cleared fidelity energy denominator remains strictly "
                "positive for all q > 0."
            ),
        },
    )

    wb.add_assertion(
        name="n20_jet_skein_factorisation_and_commring_borromean_cubic_reduction",
        computed=_f85(max(jet_factor_err, borromean_poly_err)),
        expected="0",
        tolerance="1e-80",
        source="NilssonThomasChamberAndIsotropicTotality.skein_nilpotent_of_jet_nilpotent & borromean_p12_eq_depressed_cubic",
    )
    wb.add_assertion(
        name="n20_viete_closed_form_borromean_root_exact_to_85dps",
        computed=_f85(max(abs(cubic_at_y_zero), abs(p12_at_q_zero), abs(omega_num_at_zero))),
        expected="0",
        tolerance="1e-80",
        source="Closed-form Viete root y = (4/sqrt(3)) cos((1/3) arccos(3 sqrt(3)/16)) of y^3 - 4y - 1 = 0",
    )
    wb.add_assertion(
        name="n20_rational_sign_flip_bracket_and_positive_energy_denominator",
        computed="1"
        if (
            q0 < q_8_5 < q_zero < q_83_50 < two
            and neg_p12_111_100 > zero
            and neg_p12_8_5 > zero
            and neg_p12_83_50 < zero
            and neg_p12_2 == -mp.mpf(1301)
            and energy_num_q0 > zero
            and energy_num_at_zero > zero
            and zero < fidelity_x1_q0 <= one
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NilssonThomasChamberAndIsotropicTotality.borromean_markov_numerator_sign_change_and_energy_pos",
    )

    # =========================================================================
    # 3. N64 / N65 (qou-0qdl): 4D hypercubic B_4 isotropy & (a/xi)^2 / 12 artefact
    # =========================================================================
    k_vec = [mp.mpf(2), -mp.mpf(3), mp.mpf(5), mp.mpf(7)]
    a_coef = mp.mpf(11)
    b_coef = mp.mpf(13)

    norm_sq_k = sum(x ** 2 for x in k_vec)
    sum_k_sq = sum(k_vec) ** 2
    s4_form_val = a_coef * norm_sq_k + b_coef * sum_k_sq

    # Average over all 16 = 2^4 hypercubic sign reflections eps in {-1, +1}^4:
    b4_sign_avg = zero
    for mask in range(16):
        ks = [(-k_vec[j] if ((mask >> j) & 1) else k_vec[j]) for j in range(4)]
        b4_sign_avg += a_coef * sum(x ** 2 for x in ks) + b_coef * (sum(ks) ** 2)
    b4_sign_avg /= sixteen
    b4_expected_isotropic = (a_coef + b_coef) * norm_sq_k
    b4_avg_err = abs(b4_sign_avg - b4_expected_isotropic)

    # Quartic hypercubic invariant sum k_mu^4 vs isotropic (sum k_mu^2)^2
    quartic_z4 = sum(x ** 4 for x in k_vec)
    quartic_iso = norm_sq_k ** 2

    # N64/N65 long-wavelength correlation length and row-34 quantum pressure link at q_0
    lam0 = mp.log(q0)
    xi_over_a = one / lam0
    leading_quartic_artefact = (lam0 ** 2) / twelve
    q_bulk_abs = ((q0 - one) ** 2) / q0
    sinh_form = four * (mp.sinh(lam0 / two) ** 2)
    cleared_laplacian_err = max(
        abs(q0 * (two - (q0 + qi)) - (-((q0 - one) ** 2))),
        abs(q_bulk_abs - sinh_form),
    )
    second_order_approx = (lam0 ** 2) * (one + leading_quartic_artefact)
    sixth_order_remainder = q_bulk_abs - second_order_approx
    sixth_order_leading = (lam0 ** 6) / mp.mpf(360)

    wb.add_data(
        "n64_b4_hypercubic_isotropy_and_lattice_artefact",
        {
            "s4_anisotropic_test_value": _f85(s4_form_val),
            "b4_sign_averaged_isotropic_value": _f85(b4_sign_avg),
            "b4_sign_average_residual": _f85(b4_avg_err),
            "quartic_hypercubic_sum_k4_minus_norm4_on_test_k": _f85(quartic_z4 - quartic_iso),
            "lambda0_ln_q0_85dps": _f85(lam0),
            "correlation_length_xi_over_a_85dps": _f85(xi_over_a),
            "leading_4d_lattice_artefact_a_over_xi_sq_div_12": _f85(leading_quartic_artefact),
            "abs_bulk_quantum_pressure_4sinh2_half_lambda": _f85(q_bulk_abs),
            "second_order_expansion_lam2_mul_1_add_lam2_div_12": _f85(second_order_approx),
            "sixth_order_remainder_exact": _f85(sixth_order_remainder),
            "sixth_order_taylor_term_lam6_div_360": _f85(sixth_order_leading),
            "scope_conclusion": (
                "Proves over [CommRing R] (with 2 regular) that while bare S_4 coordinate "
                "permutation invariance admits the 2-parameter family a sum k_mu^2 + b(sum k_mu)^2, "
                "adding per-axis reflection invariance k_mu -> -k_mu (hypercubic group B_4) "
                "forces every off-diagonal bilinear coefficient to vanish and leaves unique "
                "Euclidean c sum k_mu^2 at quadratic order, pushing anisotropy strictly to "
                "quartic order sum k_mu^4 with leading scale (a/xi)^2 / 12 = 9.0725e-4 at q_0."
            ),
        },
    )

    wb.add_assertion(
        name="n64_b4_reflection_kills_s4_cross_terms_and_cleared_laplacian_identity",
        computed=_f85(max(b4_avg_err, cleared_laplacian_err)),
        expected="0",
        tolerance="1e-80",
        source="NilssonThomasChamberAndIsotropicTotality.b4_forces_isotropic_euclidean_symbol & cleared_imaginary_laplacian_eq_neg_sq",
    )
    wb.add_assertion(
        name="n64_n65_quartic_anisotropy_order_and_sixth_order_sinh_remainder",
        computed="1"
        if (
            s4_form_val != b4_expected_isotropic
            and quartic_z4 != quartic_iso
            and zero < sixth_order_remainder < two * sixth_order_leading
        )
        else "0",
        expected="1",
        tolerance="0",
        source="NilssonThomasChamberAndIsotropicTotality.b4_quartic_anisotropy_witness & N65 4 sinh^2(lambda/2) expansion",
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "raychev1998_u_q3_tau_nilsson": {
                    "value": "0.021948",
                    "citation": "Raychev et al., Phys. Rev. C 57 (1998) 2180; ENSDF / NNDC nuclear magic numbers (2, 8, 20, 28, 50, 82, 126)",
                },
                "m_p_over_m_e": {
                    "value": "1836.152673426",
                    "uncertainty": "0.000000032",
                    "citation": "CODATA 2022 / PDG 2024",
                },
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
