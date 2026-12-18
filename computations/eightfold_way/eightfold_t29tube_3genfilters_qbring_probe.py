#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + symbolic probe evaluating T(2,9) 3-colour-tube harmonic decomposition, [9]_{q^2} = [3]_{q^2}(q^{12}+q^6+1) continuant factorization vs Bezout coprimality, and 3-route meson flux-tube comparison (qou-k4l2); exact 4 / 3 / 2 three-generation filter disagreement across Bring genus <= 4 ({3,5,7,9}), continuant primitivity ({3,5,7}), and S_5-equivariance ({3,5}) vs 3 complex-conjugate branch-point pairs and even-link {2,4,6} (qou-x4qm); and Tier-1 zeta_3/zeta_5 cyclic-stabilizer equivariant phase invariance + Tier-2 closed-form Cardano-radical branch-point tracking of the q-deformed colour cubic across locally varying patches q(x) > 1 (qou-vhv6).
"""95/85-dps zero-fit probe for the Wave-12E Eightfold Way derivation-gap drain
(`qou-k4l2`, `qou-x4qm`, and `qou-vhv6`, Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorryAx`, `0` custom axioms, `0` coordinate-array or linear-space imports, `0` division binders,
`0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/T29ColourTubeThreeGenFilterDisagreementAndQBringOffset.lean`

Strict precision, anti-fit, and varying-q(x) discipline (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(95)` at import).
  - Substrate field semantics: `q(x) > 1` varies locally across cosmic patches, gravitational cusps
    (`q(x) > q_0`), and horizon boundaries (`q(x) -> 1+`); `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`)
    is solely our local solar/galactic ambient patch benchmark (never a universal constant).
  - `fitted_parameters = 0`, `selected = "none"`.
  - Pure closed-form analytic/Cardano-radical evaluations and symbolic polynomial identities
    (`0` float64 literals, `0` numerical quadratures, `0` numerical root-finders, `0` ODE solvers).
"""
from __future__ import annotations

import argparse
import math
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _frac_to_mpf(fr: Fraction) -> Any:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _q_even_sum(n: int, q: Any) -> Any:
    """Cleared even-power quantum integer `[n]_{q^2} = sum_{k=0}^{n-1} q^{2k}`."""
    acc = mp.mpf(0)
    q2 = q * q
    pw = mp.mpf(1)
    for _ in range(n):
        acc += pw
        pw *= q2
    return acc


def _audit_t29_colour_tube_and_flux_routes(q0: Any) -> dict[str, Any]:
    """Part I (`qou-k4l2`): `G2-opt2` `T(2, 9)` 3-colour-tube harmonic decomposition,
    continuant factorization `[9]_{q^2} = [3]_{q^2}(q^{12}+q^6+1)` vs Bezout unit coprimality
    for `[5]_{q^2}` and `[7]_{q^2}`, cleared 3-tube SU(3) Casimir sum `3 * (4/3) = 4 = g(T(2,9))`,
    and comparison against `G2-opt1` B_3 hyperbolic gluon clasps (`#15234`) and `G2-opt3`
    4-strand gluon-retaining Y-junction (`#15251`)."""
    q_sym = sp.Symbol("q")
    q3_sym = sum(q_sym ** (2 * k) for k in range(3))
    q5_sym = sum(q_sym ** (2 * k) for k in range(5))
    q7_sym = sum(q_sym ** (2 * k) for k in range(7))
    q9_sym = sum(q_sym ** (2 * k) for k in range(9))

    rem_9_div_3 = sp.expand(q9_sym - q3_sym * (q_sym**12 + q_sym**6 + 1))
    bezout_3_5 = sp.expand((q_sym**6 + 1) * q3_sym - q_sym**2 * q5_sym)
    bezout_7_3 = sp.expand(q7_sym - (q_sym**8 + q_sym**2) * q3_sym)
    continuant_symbolic_exact = bool(
        rem_9_div_3 == 0 and bezout_3_5 == 1 and bezout_7_3 == 1
    )

    nc = 3
    crossing_t29 = 9
    seifert_genus_t29 = (crossing_t29 - 1) // 2
    bring_genus = 4
    c2_fund_fr = Fraction(nc * nc - 1, 2 * nc)  # 4/3
    three_tube_casimir_sum_fr = 3 * c2_fund_fr  # 4
    cleared_three_tube_casimir = 3 * 4  # 12
    cleared_singlet_casimir = 0
    cleared_adjoint_octet_casimir = 3 * nc  # 9

    patch_specs: list[tuple[str, Any]] = [
        ("near_horizon_38_37", _frac_to_mpf(Fraction(38, 37))),
        ("sub_ambient_41_37", _frac_to_mpf(Fraction(41, 37))),
        ("local_ambient_q0", q0),
        ("cusp_8_7", _frac_to_mpf(Fraction(8, 7))),
        ("strong_cusp_9_7", _frac_to_mpf(Fraction(9, 7))),
    ]
    patch_table: dict[str, dict[str, str]] = {}
    max_bezout_res = mp.mpf(0)
    ratios: list[Any] = []
    for label, qv in patch_specs:
        s3 = _q_even_sum(3, qv)
        s5 = _q_even_sum(5, qv)
        s7 = _q_even_sum(7, qv)
        s9 = _q_even_sum(9, qv)
        harmonic_factor = qv**12 + qv**6 + mp.mpf(1)
        ratio_9_over_3 = s9 / s3
        ratios.append(ratio_9_over_3)
        res_h9 = abs(s9 - s3 * harmonic_factor)
        res_b5 = abs(((qv**6 + mp.mpf(1)) * s3 - (qv**2) * s5) - mp.mpf(1))
        res_b7 = abs((s7 - (qv**8 + qv**2) * s3) - mp.mpf(1))
        max_bezout_res = max(max_bezout_res, res_h9, res_b5, res_b7)
        patch_table[label] = {
            "q_patch_85dps": fmt(qv, OUT_DPS),
            "q_even_sum_3_85dps": fmt(s3, OUT_DPS),
            "q_even_sum_9_85dps": fmt(s9, OUT_DPS),
            "harmonic_ratio_9_over_3_q12_plus_q6_plus_1_85dps": fmt(ratio_9_over_3, OUT_DPS),
        }

    harmonic_ratio_strictly_increasing = all(
        ratios[i] < ratios[i + 1] for i in range(len(ratios) - 1)
    )

    # Compare against G2-opt1 hyperbolic B_3 clasp SL_2(Z) trace 2*n1*n2 + n1 + n2 + 3 > 2:
    clasp_traces = {
        f"({n1},{n2})": 2 * n1 * n2 + n1 + n2 + 3
        for (n1, n2) in ((1, 1), (1, 2), (2, 2), (2, 3), (3, 3), (3, 5))
    }
    all_clasp_hyperbolic = all(tr > 2 for tr in clasp_traces.values())

    return {
        "crossing_number_t29": crossing_t29,
        "harmonic_factorization_cr": "9 = 3 * 3",
        "seifert_genus_t29": seifert_genus_t29,
        "bring_curve_genus": bring_genus,
        "casimir_fund_su3_exact_fraction": str(c2_fund_fr),
        "three_tube_casimir_sum_exact_fraction": str(three_tube_casimir_sum_fr),
        "cleared_three_tube_casimir_3x4": cleared_three_tube_casimir,
        "cleared_singlet_casimir": cleared_singlet_casimir,
        "cleared_adjoint_octet_casimir": cleared_adjoint_octet_casimir,
        "continuant_symbolic_harmonic_and_bezout_exact": continuant_symbolic_exact,
        "max_95dps_continuant_bezout_residual": fmt(max_bezout_res, 15),
        "harmonic_ratio_strictly_increasing_with_q": harmonic_ratio_strictly_increasing,
        "t29_seifert_fibred_hyperbolic_volume": "0",
        "g2_opt1_b3_clasp_sl2z_traces": clasp_traces,
        "all_g2_opt1_clasps_hyperbolic_tr_gt_2": all_clasp_hyperbolic,
        "varying_patch_t29_harmonic_table_85dps": patch_table,
        "zero_instance_premise": "T29HyperbolicFluxTubeFillingPremise",
        "selected": "none",
    }


def _s5_element_orders() -> list[int]:
    """Exact element orders in S_5 from cycle-partition lcms of 5."""
    partitions_of_5 = [
        (5,),
        (4, 1),
        (3, 2),
        (3, 1, 1),
        (2, 2, 1),
        (2, 1, 1, 1),
        (1, 1, 1, 1, 1),
    ]
    orders: set[int] = set()
    for part in partitions_of_5:
        lcm_val = 1
        for length in part:
            lcm_val = math.lcm(lcm_val, length)
        orders.add(lcm_val)
    return sorted(orders)


def _audit_three_generation_4_3_2_filters() -> dict[str, Any]:
    """Part II (`qou-x4qm`): Exact `4 / 3 / 2` three-filter disagreement on odd torus knots
    `T(2, n)`, comparison against Bring's `3` complex-conjugate branch-point pairs (Candidate 4)
    and the even lepton link ladder `{2, 4, 6}`."""
    s5_order = 120
    s5_orders = _s5_element_orders()  # [1, 2, 3, 4, 5, 6]

    odd_window = list(range(3, 21, 2))
    filter1_genus_le_4 = [n for n in odd_window if (n - 1) // 2 <= 4]
    filter2_continuant_primitive = [
        n
        for n in filter1_genus_le_4
        if not any(1 < d < n and n % d == 0 for d in range(2, n))
    ]
    filter3_s5_equivariant = [
        n for n in filter1_genus_le_4 if (s5_order % n == 0 and n in s5_orders)
    ]

    even_genus_le_4 = [2 * k for k in range(1, 6)]  # [2, 4, 6, 8, 10]
    even_s5_element_order = [m for m in even_genus_le_4 if m in s5_orders]  # [2, 4, 6]
    even_lagrange_divides_120 = [m for m in even_genus_le_4 if s5_order % m == 0]  # [2, 4, 6, 8, 10]

    counts = (
        len(filter1_genus_le_4),
        len(filter2_continuant_primitive),
        len(filter3_s5_equivariant),
    )
    strict_nesting = (
        set(filter3_s5_equivariant) < set(filter2_continuant_primitive)
        and set(filter2_continuant_primitive) < set(filter1_genus_le_4)
    )
    branch_point_conjugate_pairs = 6 // 2  # 3

    return {
        "s5_group_order": s5_order,
        "s5_cycle_element_orders": s5_orders,
        "filter_1_bring_seifert_genus_le_4": filter1_genus_le_4,
        "filter_2_continuant_primitive": filter2_continuant_primitive,
        "filter_3_s5_equivariant_odd_knots": filter3_s5_equivariant,
        "counts_4_3_2": list(counts),
        "strict_subset_nesting_S3_sub_S2_sub_S1": strict_nesting,
        "seven_divides_120": (s5_order % 7 == 0),
        "nine_divides_120": (s5_order % 9 == 0),
        "candidate_4_branch_point_conjugate_pairs": branch_point_conjugate_pairs,
        "bijection_possible_filter1_to_branch_pairs": (
            len(filter1_genus_le_4) == branch_point_conjugate_pairs
        ),
        "bijection_possible_filter3_to_branch_pairs": (
            len(filter3_s5_equivariant) == branch_point_conjugate_pairs
        ),
        "even_link_genus_le_4_candidates": even_genus_le_4,
        "even_link_lagrange_divides_120": even_lagrange_divides_120,
        "even_link_s5_element_order_rungs": even_s5_element_order,
        "zero_instance_premise": "PhysicalGenerationFilterSelectionPremise",
        "selected": "none",
    }


def _closed_form_colour_sextic_roots() -> tuple[list[Any], list[Any], Any]:
    """Closed-form Cardano + quadratic radical roots of the palindromic colour-cubic discriminant
    sextic `P(z) = 16 z^6 + 24 z^5 + 35 z^4 + 50 z^3 + 35 z^2 + 24 z + 16 = 0` at 95 dps
    (`0` numerical root-finders).

    Reduction:
      `P(z) / z^3 = 16 w^3 + 24 w^2 - 13 w + 2` with `w = z + 1/z`,
      `2 (16 w^3 + 24 w^2 - 13 w + 2) = 4 u^3 - 25 u + 25` with `u = 2 w + 1`,
      i.e. `u^3 - (25/4) u + 25/4 = 0`, Cardano discriminant
      `(25/8)^2 - (25/12)^3 = 625 / 864 = (25 / (12 * sqrt(6)))^2 > 0`.
    """
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    twenty_five = mp.mpf(25)

    half_q = twenty_five / eight
    delta_sqrt = twenty_five / (twelve * mp.sqrt(six))
    # Both -half_q + delta_sqrt and -half_q - delta_sqrt are real and strictly negative;
    # take exact negative real cube roots on the positive magnitudes:
    a_real = -((half_q - delta_sqrt) ** (one / three))
    b_real = -((half_q + delta_sqrt) ** (one / three))

    zeta3 = mp.exp(mp.mpc(0, 1) * two * mp.pi / three)
    u_roots = [
        mp.mpc(a_real + b_real, 0),
        zeta3 * a_real + (zeta3**2) * b_real,
        (zeta3**2) * a_real + zeta3 * b_real,
    ]
    w_roots = [(u_val - one) / two for u_val in u_roots]

    z_roots: list[Any] = []
    for w_val in w_roots:
        rad = mp.sqrt(w_val * w_val - four)
        z_plus = (w_val + rad) / two
        z_minus = (w_val - rad) / two
        z_roots.append(z_plus)
        z_roots.append(z_minus)

    # Sort deterministically by (|z|, arg(z))
    z_roots.sort(key=lambda zc: (abs(zc), mp.arg(zc)))

    max_res = mp.mpf(0)
    for zc in z_roots:
        pz = (
            mp.mpf(16) * zc**6
            + mp.mpf(24) * zc**5
            + mp.mpf(35) * zc**4
            + mp.mpf(50) * zc**3
            + mp.mpf(35) * zc**2
            + mp.mpf(24) * zc
            + mp.mpf(16)
        )
        max_res = max(max_res, abs(pz))
    return z_roots, w_roots, max_res


def _audit_qbring_embedding_offset(q0: Any) -> dict[str, Any]:
    """Part III (`qou-vhv6`): Tier-1 `zeta_3 / zeta_5` cyclic-stabilizer equivariant phase
    invariance (`omega = zeta_3 * zeta_5` of order `15`) and Tier-2 closed-form radical tracking
    of the 6 complex branch/saddle points of the `q`-deformed colour cubic across locally varying
    patches `q(x) > 1`."""
    # Symbolic verification of discriminant, SOS, depressed cubic, and q-covariance
    x_s, z_s, q_s, w_s = sp.symbols("X z q w")
    b_s = z_s + 1
    c_s = z_s**2 + z_s + 1
    d_s = z_s**3 + z_s**2 + z_s + 1
    disc_sym = sp.expand(
        b_s**2 * c_s**2
        - 4 * c_s**3
        - 4 * b_s**3 * d_s
        - 27 * d_s**2
        + 18 * b_s * c_s * d_s
    )
    sextic_sym = (
        16 * z_s**6
        + 24 * z_s**5
        + 35 * z_s**4
        + 50 * z_s**3
        + 35 * z_s**2
        + 24 * z_s
        + 16
    )
    sos_sym = sp.expand(
        (4 * z_s**3 + 3 * z_s**2 + 3 * z_s + 4) ** 2 + 2 * z_s**4 + 2 * z_s**2
    )
    depressed_lhs = sp.expand(2 * (16 * w_s**3 + 24 * w_s**2 - 13 * w_s + 2))
    depressed_rhs = sp.expand(4 * (2 * w_s + 1) ** 3 - 25 * (2 * w_s + 1) + 25)

    # q-deformed cubic C(X; q*z) discriminant covariance
    bq_s = q_s * z_s + 1
    cq_s = (q_s * z_s) ** 2 + q_s * z_s + 1
    dq_s = (q_s * z_s) ** 3 + (q_s * z_s) ** 2 + q_s * z_s + 1
    disc_q_sym = sp.expand(
        bq_s**2 * cq_s**2
        - 4 * cq_s**3
        - 4 * bq_s**3 * dq_s
        - 27 * dq_s**2
        + 18 * bq_s * cq_s * dq_s
    )
    symbolic_identities_exact = bool(
        sp.expand(disc_sym + sextic_sym) == 0
        and sp.expand(sextic_sym - sos_sym) == 0
        and sp.expand(depressed_lhs - depressed_rhs) == 0
        and sp.expand(disc_q_sym - disc_sym.subs(z_s, q_s * z_s)) == 0
    )

    # Tier 1: 95-dps cyclic-stabilizer equivariance check for zeta_3, zeta_5, and omega = zeta_3*zeta_5
    two_pi = mp.mpf(2) * mp.pi
    zeta3 = mp.exp(mp.mpc(0, 1) * two_pi / mp.mpf(3))
    zeta5 = mp.exp(mp.mpc(0, 1) * two_pi / mp.mpf(5))
    omega15 = zeta3 * zeta5
    phase_res = max(
        abs(zeta3**3 - mp.mpf(1)),
        abs(zeta5**5 - mp.mpf(1)),
        abs(omega15**15 - mp.mpf(1)),
        abs(omega15**6 - zeta5),
        abs(omega15**10 - zeta3),
    )
    tier1_phase_exact = bool(phase_res < mp.mpf("1e-88"))

    # Tier 2: Closed-form Cardano radical roots z*_1..z*_6 and radial displacement -hbar_q * z*
    z_roots, w_roots, max_sextic_res = _closed_form_colour_sextic_roots()
    one_fifth = mp.mpf(1) / mp.mpf(5)
    all_strictly_off_real_axis = all(abs(mp.im(zc)) > one_fifth for zc in z_roots)
    moduli_85dps = [fmt(abs(zc), OUT_DPS) for zc in z_roots]
    distinct_three_moduli = [
        fmt(abs(z_roots[0]), OUT_DPS),  # inner pair |z*| ~ 0.94339357...
        fmt(abs(z_roots[2]), OUT_DPS),  # unit-circle pair |z*| = 1
        fmt(abs(z_roots[4]), OUT_DPS),  # outer reciprocal pair |z*| ~ 1.06000297...
    ]
    reciprocal_product_res = max(
        abs(abs(z_roots[0]) * abs(z_roots[4]) - mp.mpf(1)),
        abs(abs(z_roots[2]) - mp.mpf(1)),
    )

    hbar_q0 = mp.mpf(1) - (mp.mpf(1) / q0)
    branch_table_at_q0: list[dict[str, Any]] = []
    max_shifted_disc_res = mp.mpf(0)
    for idx, zc in enumerate(z_roots, start=1):
        zq = zc / q0
        disp = zq - zc  # = -hbar_q0 * zc
        disp_formula_res = abs(disp - (-hbar_q0 * zc))
        # Verify C(X; q0 * zq) discriminant vanishes at 95 dps:
        uz = q0 * zq
        pz_q = (
            mp.mpf(16) * uz**6
            + mp.mpf(24) * uz**5
            + mp.mpf(35) * uz**4
            + mp.mpf(50) * uz**3
            + mp.mpf(35) * uz**2
            + mp.mpf(24) * uz
            + mp.mpf(16)
        )
        max_shifted_disc_res = max(max_shifted_disc_res, abs(pz_q), disp_formula_res)
        branch_table_at_q0.append(
            {
                "branch_index": idx,
                "re_z_star_q1_85dps": fmt(mp.re(zc), OUT_DPS),
                "im_z_star_q1_85dps": fmt(mp.im(zc), OUT_DPS),
                "modulus_z_star_q1_85dps": fmt(abs(zc), OUT_DPS),
                "arg_z_star_radians_85dps": fmt(mp.arg(zc), OUT_DPS),
                "offset_magnitude_at_local_q0_85dps": fmt(abs(disp), OUT_DPS),
            }
        )

    # Monotonicity of hbar_q = 1 - 1/q(x) across strictly ordered locally varying patches
    patch_specs: list[tuple[str, Any]] = [
        ("classical_horizon_q_eq_1", mp.mpf(1)),
        ("near_horizon_38_37", _frac_to_mpf(Fraction(38, 37))),
        ("sub_ambient_41_37", _frac_to_mpf(Fraction(41, 37))),
        ("local_ambient_q0", q0),
        ("cusp_8_7", _frac_to_mpf(Fraction(8, 7))),
        ("strong_cusp_9_7", _frac_to_mpf(Fraction(9, 7))),
    ]
    hbar_list: list[Any] = []
    patch_offset_table: dict[str, dict[str, str]] = {}
    r_inner = abs(z_roots[0])
    r_unit = abs(z_roots[2])
    r_outer = abs(z_roots[4])
    for label, qv in patch_specs:
        hb = mp.mpf(1) - (mp.mpf(1) / qv)
        hbar_list.append(hb)
        patch_offset_table[label] = {
            "q_patch_85dps": fmt(qv, OUT_DPS),
            "hbar_q_1_minus_q_inv_85dps": fmt(hb, OUT_DPS),
            "inner_pair_offset_mag_85dps": fmt(r_inner * hb, OUT_DPS),
            "unit_circle_pair_offset_mag_85dps": fmt(r_unit * hb, OUT_DPS),
            "outer_pair_offset_mag_85dps": fmt(r_outer * hb, OUT_DPS),
        }

    hbar_strictly_increasing = all(
        hbar_list[i] < hbar_list[i + 1] for i in range(len(hbar_list) - 1)
    )
    riemann_hurwitz_ramification = (2 * 4 - 2) - 4 * (2 * 0 - 2)  # 14

    return {
        "riemann_hurwitz_total_ramification_deg4_bring": riemann_hurwitz_ramification,
        "branch_point_count": len(z_roots),
        "branch_conjugate_pair_count": len(z_roots) // 2,
        "symbolic_discriminant_sos_depressed_and_q_covariance_exact": symbolic_identities_exact,
        "tier1_trefoil_phase_angle_radians_2pi_over_3_85dps": fmt(
            two_pi / mp.mpf(3), OUT_DPS
        ),
        "tier1_cinquefoil_phase_angle_radians_2pi_over_5_85dps": fmt(
            two_pi / mp.mpf(5), OUT_DPS
        ),
        "tier1_joint_stabilizer_step_radians_2pi_over_15_85dps": fmt(
            two_pi / mp.mpf(15), OUT_DPS
        ),
        "tier1_cyclic_equivariant_phase_identities_verified": tier1_phase_exact,
        "all_six_branch_points_strictly_off_real_axis": all_strictly_off_real_axis,
        "max_95dps_cardano_sextic_root_residual": fmt(max_sextic_res, 15),
        "max_95dps_shifted_discriminant_and_offset_residual": fmt(
            max_shifted_disc_res, 15
        ),
        "max_95dps_reciprocal_modulus_residual": fmt(reciprocal_product_res, 15),
        "real_w_root_unit_circle_pair_85dps": fmt(mp.re(w_roots[0]), OUT_DPS),
        "three_distinct_saddle_moduli_85dps": distinct_three_moduli,
        "all_six_saddle_moduli_85dps": moduli_85dps,
        "hbar_q0_local_ambient_patch_85dps": fmt(hbar_q0, OUT_DPS),
        "offset_strictly_increasing_across_varying_q_patches": hbar_strictly_increasing,
        "six_branch_points_and_q0_offsets_85dps": branch_table_at_q0,
        "varying_patch_radial_offset_table_85dps": patch_offset_table,
        "zero_instance_premise": "QBringOffsetToHeckeTransferPremise",
        "selected": "none",
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    q0_str = fmt(q0, OUT_DPS)

    t29 = _audit_t29_colour_tube_and_flux_routes(q0)
    gen = _audit_three_generation_4_3_2_filters()
    qbr = _audit_qbring_embedding_offset(q0)

    tol_strict = mp.mpf("1e-88")
    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_k4l2_t29_three_colour_tube_harmonic_continuant_and_route_comparison",
            "passed": bool(
                t29["crossing_number_t29"] == 9
                and t29["seifert_genus_t29"] == 4
                and t29["bring_curve_genus"] == 4
                and t29["three_tube_casimir_sum_exact_fraction"] == "4"
                and t29["cleared_three_tube_casimir_3x4"] == 12
                and t29["continuant_symbolic_harmonic_and_bezout_exact"]
                and mp.mpf(t29["max_95dps_continuant_bezout_residual"]) < tol_strict
                and t29["harmonic_ratio_strictly_increasing_with_q"]
                and t29["all_g2_opt1_clasps_hyperbolic_tr_gt_2"]
            ),
            "computed": (
                f"cr={t29['crossing_number_t29']}, "
                f"g_T29={t29['seifert_genus_t29']}, "
                f"3x3C2={t29['cleared_three_tube_casimir_3x4']}, "
                f"continuant_bezout={t29['continuant_symbolic_harmonic_and_bezout_exact']}, "
                f"ratio_monotone={t29['harmonic_ratio_strictly_increasing_with_q']}, "
                f"b3_clasp_hyp={t29['all_g2_opt1_clasps_hyperbolic_tr_gt_2']}"
            ),
            "expected": (
                "cr=9, g_T29=4, 3x3C2=12, continuant_bezout=True, "
                "ratio_monotone=True, b3_clasp_hyp=True"
            ),
            "tolerance": "0",
            "source": "QOU.EightfoldWay.T29ColourTubeThreeGenFilterDisagreementAndQBringOffset (qou-k4l2)",
        },
        {
            "name": "qou_x4qm_three_generation_4_3_2_filter_disagreement_and_branch_pigeonhole",
            "passed": bool(
                gen["filter_1_bring_seifert_genus_le_4"] == [3, 5, 7, 9]
                and gen["filter_2_continuant_primitive"] == [3, 5, 7]
                and gen["filter_3_s5_equivariant_odd_knots"] == [3, 5]
                and gen["counts_4_3_2"] == [4, 3, 2]
                and gen["strict_subset_nesting_S3_sub_S2_sub_S1"]
                and not gen["seven_divides_120"]
                and not gen["nine_divides_120"]
                and not gen["bijection_possible_filter1_to_branch_pairs"]
                and not gen["bijection_possible_filter3_to_branch_pairs"]
                and gen["even_link_s5_element_order_rungs"] == [2, 4, 6]
            ),
            "computed": (
                f"counts={gen['counts_4_3_2']}, "
                f"S1={gen['filter_1_bring_seifert_genus_le_4']}, "
                f"S2={gen['filter_2_continuant_primitive']}, "
                f"S3={gen['filter_3_s5_equivariant_odd_knots']}, "
                f"even_S5={gen['even_link_s5_element_order_rungs']}, "
                f"bij_F1={gen['bijection_possible_filter1_to_branch_pairs']}, "
                f"bij_F3={gen['bijection_possible_filter3_to_branch_pairs']}"
            ),
            "expected": (
                "counts=[4, 3, 2], S1=[3, 5, 7, 9], S2=[3, 5, 7], S3=[3, 5], "
                "even_S5=[2, 4, 6], bij_F1=False, bij_F3=False"
            ),
            "tolerance": "0",
            "source": "QOU.EightfoldWay.T29ColourTubeThreeGenFilterDisagreementAndQBringOffset (qou-x4qm)",
        },
        {
            "name": "qou_vhv6_qbring_equivariant_phase_and_closed_form_cardano_branch_shift",
            "passed": bool(
                qbr["riemann_hurwitz_total_ramification_deg4_bring"] == 14
                and qbr["branch_point_count"] == 6
                and qbr["symbolic_discriminant_sos_depressed_and_q_covariance_exact"]
                and qbr["tier1_cyclic_equivariant_phase_identities_verified"]
                and qbr["all_six_branch_points_strictly_off_real_axis"]
                and mp.mpf(qbr["max_95dps_cardano_sextic_root_residual"]) < tol_strict
                and mp.mpf(qbr["max_95dps_shifted_discriminant_and_offset_residual"])
                < tol_strict
                and mp.mpf(qbr["max_95dps_reciprocal_modulus_residual"]) < tol_strict
                and qbr["offset_strictly_increasing_across_varying_q_patches"]
            ),
            "computed": (
                f"RH={qbr['riemann_hurwitz_total_ramification_deg4_bring']}, "
                f"branches={qbr['branch_point_count']}, "
                f"symbolic_exact={qbr['symbolic_discriminant_sos_depressed_and_q_covariance_exact']}, "
                f"tier1_phase={qbr['tier1_cyclic_equivariant_phase_identities_verified']}, "
                f"off_real={qbr['all_six_branch_points_strictly_off_real_axis']}, "
                f"offset_monotone={qbr['offset_strictly_increasing_across_varying_q_patches']}"
            ),
            "expected": (
                "RH=14, branches=6, symbolic_exact=True, tier1_phase=True, "
                "off_real=True, offset_monotone=True"
            ),
            "tolerance": "0",
            "source": "QOU.EightfoldWay.T29ColourTubeThreeGenFilterDisagreementAndQBringOffset (qou-vhv6)",
        },
    ]

    data: dict[str, Any] = {
        "substrate_field_and_anchor_scope": {
            "q0_anchor": "proton",
            "q0_local_patch_85dps": q0_str,
            "varying_field_semantics": (
                "q(x) > 1 varies locally across patches, gravitational cusps (q(x) > q_0), "
                "and horizon boundaries (q(x) -> 1+); q_0 is solely our local ambient patch benchmark."
            ),
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_k4l2_t29_three_colour_tube_and_flux_routes": t29,
        "qou_x4qm_three_generation_4_3_2_filter_disagreement": gen,
        "qou_vhv6_qbring_equivariant_phase_and_saddle_offset": qbr,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description=(
            "95/85-dps probe for Wave-12E Eightfold Way derivation-gap drain "
            "(qou-k4l2, qou-x4qm, qou-vhv6)."
        )
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing the witness JSON.",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    q0_str = data["substrate_field_and_anchor_scope"]["q0_local_patch_85dps"]
    t29 = data["qou_k4l2_t29_three_colour_tube_and_flux_routes"]
    gen = data["qou_x4qm_three_generation_4_3_2_filter_disagreement"]
    qbr = data["qou_vhv6_qbring_equivariant_phase_and_saddle_offset"]
    q0_offsets = qbr["varying_patch_radial_offset_table_85dps"]["local_ambient_q0"]

    print(f"q_0 (local ambient patch, 85 dps)   : {q0_str[:32]}...")
    print(
        f"T(2,9) 3-colour tube (qou-k4l2)     : cr={t29['crossing_number_t29']}=3*3, "
        f"g={t29['seifert_genus_t29']}=g(Bring), [9]/[3]@q_0="
        f"{t29['varying_patch_t29_harmonic_table_85dps']['local_ambient_q0']['harmonic_ratio_9_over_3_q12_plus_q6_plus_1_85dps'][:20]}..."
    )
    print(
        f"3-gen filters 4/3/2 (qou-x4qm)      : {gen['counts_4_3_2']} -> "
        f"S1={gen['filter_1_bring_seifert_genus_le_4']}, "
        f"S2={gen['filter_2_continuant_primitive']}, "
        f"S3={gen['filter_3_s5_equivariant_odd_knots']} (even S5={gen['even_link_s5_element_order_rungs']})"
    )
    print(
        f"q-Bring saddle offsets @ q_0        : hbar_q0={qbr['hbar_q0_local_ambient_patch_85dps'][:18]}..., "
        f"r_in={q0_offsets['inner_pair_offset_mag_85dps'][:16]}..., "
        f"r_unit={q0_offsets['unit_circle_pair_offset_mag_85dps'][:16]}..., "
        f"r_out={q0_offsets['outer_pair_offset_mag_85dps'][:16]}..."
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "eightfold-t29tube-3genfilters-qbring",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Wave-12E Eightfold Way derivation-gap "
            "beans qou-k4l2 (T(2,9) 3-colour-tube cr=9=3*3, Seifert genus g=4=g(Bring), "
            "[9]_{q^2}=[3]_{q^2}(q^12+q^6+1) continuant factorization vs Bezout unit coprimality, "
            "and 3-route comparison against B_3 hyperbolic clasps and H_4 Y-junctions), qou-x4qm "
            "(exact 4 / 3 / 2 three-generation filter disagreement across Bring genus <= 4, "
            "continuant primitivity, and S_5-equivariance vs 3 branch-point conjugate pairs and "
            "even-link {2,4,6}), and qou-vhv6 (Tier-1 zeta_3/zeta_5 cyclic-stabilizer equivariant "
            "phase invariance and Tier-2 closed-form Cardano-radical branch-point tracking of the "
            "q-deformed colour-cubic discriminant across locally varying patches q(x) > 1)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
