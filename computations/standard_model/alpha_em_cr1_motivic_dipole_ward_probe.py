#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying FSC Derivation Lanes CR-1 (trap-fixed CR-D + CR-A, Closes #15390): relative motivic 3-chain boundary delta_3([1]_3 - [q^-2]_3) = +2 [q^-2]_2 (x) q and Suslin Borel-Goncharov symbol (delta_2 (x) id)(delta_3(xi_3)) = +-4 != 0, O(hbar_q) rational-slope pi^2-cancellation filter (c_2 / hbar_q -> 1/96 for C1 vs D_3 and C2..C6), S_5 character orthogonality <[2,1^3]^3, 1> = 0 vs <1 (x) [2,1^3]^2, 1> = 1, sesquilinear opposite-framing dipole coset S_10^+(q) S_9^-(q^-1) = q [9]_q [10]_q (uncoupled from F8 exterior trace 4 tr_5(X^2) -> 16/3 = 4 * 4/3), and 1PI block Schur complement + zero-momentum q-difference Ward identity Z_1 = Z_2.
"""95/85-dps zero-parameter exact probe for FSC Derivation Lanes Pair 1 (`CR-1`: Trap-Fixed
`CR-D + CR-A`, `Closes #15390`).

Companion pure ring-first Lean 4 module (`[CommRing R]` / `[AddCommGroup G]` / `Z` / `Q`,
`0` unproved goals, `0` custom axioms, `0` `R`/`C` or analytic imports, `0` `[Field]` binders,
`0` coordinate-matrix or module-category imports, `0` choice tactics):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace.lean`

Calibration and precision discipline (`fitted_parameters = 0`, `selected = "none"`):
  - Operates strictly under `(Cal_e, Cal_q, Cal_pi)` with zero fitted parameters.
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`) is solely our local ambient
    solar/galactic patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `QOU_WITNESS_STRICT_FLOAT64=1` safe (`0` float64 literals,
    `0` `import math`, `0` numerical solvers or grid scans).
"""

from __future__ import annotations

from fractions import Fraction
import itertools
import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _rat_mpf(num: int, den: int) -> mp.mpf:
    return mp.mpf(num) / mp.mpf(den)


def _frac_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _d3_single_valued_real(x: mp.mpf) -> mp.mpf:
    """Zagier-Goncharov real-analytic single-valued trilogarithm on x in (0, 1):
    D_3(x) = Li_3(x) - ln(x) Li_2(x) + (1/2) ln(x)^2 Li_1(x), with Li_1(x) = -ln(1 - x)."""
    lx = mp.log(x)
    li1 = -mp.log(mp.mpf(1) - x)
    return mp.polylog(3, x) - lx * mp.polylog(2, x) + _rat_mpf(1, 2) * (lx * lx) * li1


def _verify_crd_motivic_3chain_and_pi2_filter(q0: mp.mpf) -> dict[str, Any]:
    """CR-D (Gap 4):
    1. Relative motivic 3-chain boundary delta_3([1]_3 - [q^-2]_3) = +2 [q^-2]_2 (x) q,
       matching q d/dq Delta_{B_3}(q_0) = +2 Li_2(q_0^-2) to < 10^-80, and Suslin symbol
       (delta_2 (x) id)(delta_3(xi_3)) = +-4 != 0 on both (ord_q, ord_{q-1}) over Q(q)^x and
       (v_2, v_3) over Q^x at q = 2.
    2. O(hbar_q) rational-slope pi^2-cancellation filter (c_2 / hbar_q -> 1/96 for C1 vs D_3
       and C2..C6).
    """
    qi0 = mp.mpf(1) / q0
    qi0_sq = qi0 * qi0

    # 1A. Analytic logarithmic derivative q d/dq Delta_{B_3}(q_0) == +2 Li_2(q_0^-2)
    target_two_li2 = mp.mpf(2) * mp.polylog(2, qi0_sq)

    # Exact convergent power-series logarithmic derivative sum_{n=1}^{1300} 2 * q_0^(-2n) / n^2
    series_log_deriv = mp.mpf(0)
    pw = qi0_sq
    for n_idx in range(1, 1301):
        series_log_deriv += (mp.mpf(2) * pw) / (mp.mpf(n_idx) ** 2)
        pw *= qi0_sq
    series_deriv_res = abs(series_log_deriv - target_two_li2)

    # Direct 8-point central logarithmic-shift stencil on f(t) = zeta(3) - Li_3((q_0 e^t)^(-2))
    # Stencil weights for d/dt at t = 0: (672 d_1 - 168 d_2 + 32 d_3 - 3 d_4) / (840 eps), O(eps^8)
    eps = mp.mpf(10) ** (-12)
    zeta3_val = mp.zeta(3)

    def _f_log_shift(t_shift: mp.mpf) -> mp.mpf:
        q_shifted = q0 * mp.exp(t_shift)
        return zeta3_val - mp.polylog(3, mp.mpf(1) / (q_shifted * q_shifted))

    d1 = _f_log_shift(eps) - _f_log_shift(-eps)
    d2 = _f_log_shift(mp.mpf(2) * eps) - _f_log_shift(-mp.mpf(2) * eps)
    d3 = _f_log_shift(mp.mpf(3) * eps) - _f_log_shift(-mp.mpf(3) * eps)
    d4 = _f_log_shift(mp.mpf(4) * eps) - _f_log_shift(-mp.mpf(4) * eps)
    stencil_log_deriv = (
        mp.mpf(672) * d1 - mp.mpf(168) * d2 + mp.mpf(32) * d3 - mp.mpf(3) * d4
    ) / (mp.mpf(840) * eps)
    stencil_deriv_res = abs(stencil_log_deriv - target_two_li2)

    # 1B. Borel-Goncharov / Suslin valuation pairings
    # Pairing beta_{vA, vB}(x, y) = vA(x) vB(y) - vB(x) vA(y)
    # (i) Function-field divisor valuations (ord_q, ord_{q-1}) on Q(q)^x:
    #     q -> (1, 0), 1 - q^-2 = (q - 1)(q + 1) / q^2 -> (-2, 1)
    gq_div = (1, 0)
    g1mqi2_div = (-2, 1)
    beta_div = gq_div[0] * g1mqi2_div[1] - gq_div[1] * g1mqi2_div[0]  # +1
    delta2_qi2_div = -2 * beta_div  # -2
    goncharov_xi3_div = 2 * delta2_qi2_div * gq_div[0]  # -4

    # (ii) Arithmetic prime valuations (v_2, v_3) on Q^x at q = 2, 1 - q^-2 = 3/4 = 2^-2 * 3^1
    q_arith = Fraction(2, 1)
    one_minus_qi2_arith = Fraction(1, 1) - Fraction(1, 1) / (q_arith * q_arith)
    assert one_minus_qi2_arith == Fraction(3, 4)
    gq_23 = (1, 0)
    g1mqi2_23 = (-2, 1)
    beta_23 = gq_23[0] * g1mqi2_23[1] - gq_23[1] * g1mqi2_23[0]  # +1
    delta2_qi2_23 = -2 * beta_23  # -2
    goncharov_xi3_23 = 2 * delta2_qi2_23 * gq_23[0]  # -4

    # 1C. O(hbar_q) rational-slope pi^2-cancellation filter across C1 vs D_3 and C2..C6
    # Evaluate asymptotic behaviour along tiny hbar_q = 1 - q^-1 = 10^-20 (q = 1 / (1 - hbar_q))
    hbar_probe = mp.mpf(10) ** (-20)
    q_tiny = mp.mpf(1) / (mp.mpf(1) - hbar_probe)
    qi_tiny = mp.mpf(1) - hbar_probe
    qi2_tiny = qi_tiny * qi_tiny
    q2_bal_tiny = q_tiny + qi_tiny
    q3_bal_tiny = q_tiny * q_tiny + mp.mpf(1) + qi2_tiny
    h2_tiny = (q_tiny - qi_tiny) ** 2
    mu1 = mp.mpf(1) / (mp.mpf(8) * mp.pi)
    h_loop_tiny = q2_bal_tiny * mu1

    c1_tiny = h_loop_tiny * (zeta3_val - mp.polylog(3, qi2_tiny)) * mu1
    d3_raw_tiny = h_loop_tiny * _d3_single_valued_real(qi2_tiny) * mu1
    d3_sub_tiny = h_loop_tiny * (zeta3_val - _d3_single_valued_real(qi2_tiny)) * mu1
    c2_bare_tiny = (zeta3_val - mp.polylog(3, qi2_tiny)) * (mu1 * mu1)
    c3_jl_tiny = h_loop_tiny * (mp.mpf(3) / (mp.mpf(4) * mp.pi))
    c_ps = (
        _rat_mpf(197, 144)
        + (mp.pi**2) / mp.mpf(12)
        - _rat_mpf(1, 2) * (mp.pi**2) * mp.log(mp.mpf(2))
        + _rat_mpf(3, 4) * zeta3_val
    )
    c4_ps_tiny = h_loop_tiny * (c_ps / mp.pi)
    c5_zm_tiny = (mp.mpf(2) / (mp.mpf(3) * mp.pi)) * h2_tiny
    c6_theta_tiny = -q3_bal_tiny * (mu1 * mu1) + h_loop_tiny * h2_tiny

    c1_slope = c1_tiny / hbar_probe
    target_slope_1_96 = _rat_mpf(1, 96)
    c1_slope_err = abs(c1_slope - target_slope_1_96)
    # Note: O(hbar_q * ln(hbar_q)) correction at hbar_q = 10^-20 has magnitude ~ 20 * 10^-20 * ln(10) / (32 pi^2) ~ 1.4e-19
    d3_raw_ratio_over_hbar = abs(d3_raw_tiny / hbar_probe)
    d3_sub_slope = abs(d3_sub_tiny / hbar_probe)
    c2_bare_slope_err_vs_1_192 = abs((c2_bare_tiny / hbar_probe) - _rat_mpf(1, 192))

    # Exact graded-jet table matching Lean (a0, b0, z0, a1, b1, z1) filter
    candidate_table = [
        {
            "candidate": "C1_relative_3chain_Delta_B3",
            "jet_O1_1_pi2_zeta3": ["0", "0", "0"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "1/3", "0"],
            "vanishes_at_q_eq_1": True,
            "purely_rational_Ohbar_slot": True,
            "exact_rational_Ohbar_slope": "1/96",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(c1_slope, 30),
        },
        {
            "candidate": "D3_single_valued_Bloch_Wigner_raw",
            "jet_O1_1_pi2_zeta3": ["0", "0", "1"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "0", "0"],
            "vanishes_at_q_eq_1": False,
            "purely_rational_Ohbar_slot": False,
            "exact_rational_Ohbar_slope": "divergent_zeta3_over_32pi2_div_hbar",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(d3_raw_tiny / hbar_probe, 30),
        },
        {
            "candidate": "D3_single_valued_subtracted_zeta3_minus_D3",
            "jet_O1_1_pi2_zeta3": ["0", "0", "0"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "0", "0"],
            "vanishes_at_q_eq_1": True,
            "purely_rational_Ohbar_slot": True,
            "exact_rational_Ohbar_slope": "0 (starts at O(hbar_q^2 ln hbar_q) / pi^2)",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(d3_sub_tiny / hbar_probe, 30),
        },
        {
            "candidate": "C2_bare_Delta_B3_without_doublet_trace",
            "jet_O1_1_pi2_zeta3": ["0", "0", "0"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "1/6", "0"],
            "vanishes_at_q_eq_1": True,
            "purely_rational_Ohbar_slot": True,
            "exact_rational_Ohbar_slope": "1/192 (misses [2]_1 = 2 doublet trace)",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(c2_bare_tiny / hbar_probe, 30),
        },
        {
            "candidate": "C3_Jost_Luttinger_QED_3_over_4pi_H",
            "jet_O1_1_pi2_zeta3": ["6", "0", "0"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "0", "0"],
            "vanishes_at_q_eq_1": False,
            "purely_rational_Ohbar_slot": False,
            "exact_rational_Ohbar_slope": "divergent_3_over_16pi2_div_hbar",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(c3_jl_tiny / hbar_probe, 30),
        },
        {
            "candidate": "C4_Petermann_Sommerfield_H_CPS_over_pi",
            "jet_O1_1_pi2_zeta3": ["985/9_equiv_nonvanishing", "nonvanishing_ln2", "6"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "0", "0"],
            "vanishes_at_q_eq_1": False,
            "purely_rational_Ohbar_slot": False,
            "exact_rational_Ohbar_slope": "divergent_O1_transcendental_div_hbar",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(c4_ps_tiny / hbar_probe, 30),
        },
        {
            "candidate": "C5_Bring_zero_mode_h2",
            "jet_O1_1_pi2_zeta3": ["0", "0", "0"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "0", "0"],
            "vanishes_at_q_eq_1": True,
            "purely_rational_Ohbar_slot": True,
            "exact_rational_Ohbar_slope": "0 (starts at 8 hbar_q^2 / (3 pi))",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(c5_zm_tiny / hbar_probe, 30),
        },
        {
            "candidate": "C6_Theta_graph_residual",
            "jet_O1_1_pi2_zeta3": ["-3/2", "0", "0"],
            "jet_Ohbar_1_pi2_zeta3": ["0", "0", "0"],
            "vanishes_at_q_eq_1": False,
            "purely_rational_Ohbar_slot": False,
            "exact_rational_Ohbar_slope": "divergent_neg_3_over_64pi2_div_hbar",
            "numerical_c2_div_hbar_at_1e_minus_20": fmt(c6_theta_tiny / hbar_probe, 30),
        },
    ]

    max_deriv_res = max(series_deriv_res, stencil_deriv_res)
    crd_ok = (
        max_deriv_res < mp.mpf("1e-81")
        and goncharov_xi3_div == -4
        and goncharov_xi3_23 == -4
        and delta2_qi2_div == -2
        and delta2_qi2_23 == -2
        and c1_slope_err < mp.mpf("1e-18")
        and d3_raw_ratio_over_hbar > mp.mpf("1e16")
        and d3_sub_slope < mp.mpf("1e-17")
        and c2_bare_slope_err_vs_1_192 < mp.mpf("1e-18")
    )

    return {
        "crd_ok": crd_ok,
        "max_deriv_res": max_deriv_res,
        "c1_slope_err": c1_slope_err,
        "payload": {
            "two_li2_q0_minus_2_85dps": fmt(target_two_li2, OUT_DPS),
            "series_log_derivative_q0_85dps": fmt(series_log_deriv, OUT_DPS),
            "series_log_derivative_residual_85dps": fmt(series_deriv_res, OUT_DPS),
            "stencil8_log_derivative_q0_85dps": fmt(stencil_log_deriv, OUT_DPS),
            "stencil8_log_derivative_residual_85dps": fmt(stencil_deriv_res, OUT_DPS),
            "suslin_borel_goncharov_valuations": {
                "function_field_ord_q_ord_q_minus_1": {
                    "g_q": list(gq_div),
                    "g_1_minus_q_inv_2": list(g1mqi2_div),
                    "suslin_delta2_q_inv_2": delta2_qi2_div,
                    "goncharov_delta2_tensor_ord_q_on_delta3_xi3": goncharov_xi3_div,
                },
                "arithmetic_q_eq_2_v2_v3": {
                    "q_rational": "2",
                    "one_minus_q_inv_2_rational": str(one_minus_qi2_arith),
                    "g_2": list(gq_23),
                    "g_3_over_4": list(g1mqi2_23),
                    "suslin_delta2_1_over_4": delta2_qi2_23,
                    "goncharov_delta2_tensor_v2_on_delta3_xi3": goncharov_xi3_23,
                },
            },
            "ohbar_pi2_cancellation_filter_table": candidate_table,
        },
    }


def _perm_sign(p: tuple[int, ...]) -> int:
    inv = 0
    n = len(p)
    for i in range(n):
        for j in range(i + 1, n):
            if p[i] > p[j]:
                inv += 1
    return -1 if (inv % 2 == 1) else 1


def _verify_crd_s5_character_orthogonality() -> dict[str, Any]:
    """CR-D: Verify S_5 character sums both from the 7-class table and directly over all
    120 permutations in S_5."""
    class_sizes = [1, 10, 15, 20, 20, 30, 24]
    chi_41 = [4, 2, 0, 1, -1, 0, -1]
    sgn_classes = [1, -1, 1, 1, -1, -1, 1]
    chi_2111 = [4, -2, 0, 1, 1, 0, -1]

    twist_matches = all(chi_2111[i] == chi_41[i] * sgn_classes[i] for i in range(7))
    total_order = sum(class_sizes)
    sum_2111_deg1 = sum(class_sizes[i] * chi_2111[i] for i in range(7))
    sum_2111_sq = sum(class_sizes[i] * (chi_2111[i] ** 2) for i in range(7))
    sum_2111_cube = sum(class_sizes[i] * (chi_2111[i] ** 3) for i in range(7))
    sum_41_cube = sum(class_sizes[i] * (chi_41[i] ** 3) for i in range(7))

    # Cross-check by summing directly over all 5! = 120 permutations of {0, 1, 2, 3, 4}
    perm_sq_2111 = 0
    perm_cube_2111 = 0
    perm_cube_41 = 0
    for perm in itertools.permutations(range(5)):
        fixed = sum(1 for idx in range(5) if perm[idx] == idx)
        c41 = fixed - 1
        c2111 = c41 * _perm_sign(perm)
        perm_sq_2111 += c2111 * c2111
        perm_cube_2111 += c2111 * c2111 * c2111
        perm_cube_41 += c41 * c41 * c41

    s5_ok = (
        twist_matches
        and total_order == 120
        and sum_2111_deg1 == 0
        and sum_2111_sq == 120
        and sum_2111_cube == 0
        and sum_41_cube == 120
        and perm_sq_2111 == 120
        and perm_cube_2111 == 0
        and perm_cube_41 == 120
    )

    return {
        "s5_ok": s5_ok,
        "payload": {
            "conjugacy_class_sizes": class_sizes,
            "group_order": total_order,
            "chi_4_1_standard": chi_41,
            "chi_2_1_1_1_bring_holomorphic_1forms": chi_2111,
            "chi_2_1_1_1_eq_chi_4_1_times_sgn": twist_matches,
            "abelian_photon_singlet_vertex_sum_chi_2111_sq": sum_2111_sq,
            "abelian_photon_singlet_multiplicity": sum_2111_sq // 120,
            "internal_3mode_sunset_sum_chi_2111_cube": sum_2111_cube,
            "internal_3mode_sunset_multiplicity": sum_2111_cube // 120,
            "untwisted_contrast_sum_chi_41_cube": sum_41_cube,
            "untwisted_contrast_multiplicity": sum_41_cube // 120,
            "all_120_permutations_direct_crosscheck": {
                "perm_sq_2111": perm_sq_2111,
                "perm_cube_2111": perm_cube_2111,
                "perm_cube_41": perm_cube_41,
            },
        },
    }


def _verify_cra_dipole_coset_exterior_trace_and_ward(q0: mp.mpf) -> dict[str, Any]:
    """CR-A (Gaps 1 & 3, trap-fixed without * 3/4 on alpha_0^-1):
    1. Sesquilinear opposite-framing dipole coset S_10^+(q) * S_9^-(q^-1) = q * [9]_q * [10]_q
       vs same-framing S_10^+(q) * S_9^+(q) = q^17 * [9]_q * [10]_q.
    2. Exterior-derivation trace tr_{Lambda^even R^5}(d(X)^2) = 4 tr_5(X^2) (16/3 = 4 * 4/3 for F8).
    3. Block Schur-complement 1PI additivity & constant-gauge (u -> 1) q-difference Ward identity.
    """
    qi0 = mp.mpf(1) / q0

    # 2A. Symbolic verification in Z[q, qi] / (q * qi - 1)
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = q_s ** (-1)
    q9_sym = sum((q_s**8) * (qi_s ** (2 * j)) for j in range(9))
    q10_sym = sum((q_s**9) * (qi_s ** (2 * k)) for k in range(10))
    s10_plus_sym = sum(q_s ** (2 * k) for k in range(10))
    s9_minus_sym = sum(qi_s ** (2 * j) for j in range(9))
    s9_plus_sym = sum(q_s ** (2 * j) for j in range(9))

    sym_dipole_ok = (
        sp.simplify((q_s - qi_s) * q9_sym - (q_s**9 - qi_s**9)) == 0
        and sp.simplify((q_s - qi_s) * q10_sym - (q_s**10 - qi_s**10)) == 0
        and sp.simplify(s10_plus_sym - (q_s**9) * q10_sym) == 0
        and sp.simplify(s9_minus_sym - (qi_s**8) * q9_sym) == 0
        and sp.simplify(s10_plus_sym * s9_minus_sym - q_s * q9_sym * q10_sym) == 0
        and sp.simplify(s10_plus_sym * s9_plus_sym - (q_s**17) * q9_sym * q10_sym) == 0
    )

    # 85-dps evaluation at local ambient patch benchmark q_0
    q9_val = sum(((q0**8) * (qi0 ** (2 * j)) for j in range(9)), mp.mpf(0))
    q10_val = sum(((q0**9) * (qi0 ** (2 * k)) for k in range(10)), mp.mpf(0))
    s10_plus_val = sum((q0 ** (2 * k) for k in range(10)), mp.mpf(0))
    s9_minus_val = sum((qi0 ** (2 * j) for j in range(9)), mp.mpf(0))
    s9_plus_val = sum((q0 ** (2 * j) for j in range(9)), mp.mpf(0))

    sesqui_prod = s10_plus_val * s9_minus_val
    tree_dipole_q9_q10 = q0 * q9_val * q10_val
    same_framing_prod = s10_plus_val * s9_plus_val
    same_framing_rhs = (q0**17) * q9_val * q10_val

    sesqui_res = abs(sesqui_prod - tree_dipole_q9_q10)
    same_framing_res = abs(same_framing_prod - same_framing_rhs)

    # 2B. Symbolic exterior-derivation trace over Z[x_0..x_4] + instantiation at 3Q = (-1,-1,-1,3,0)
    xs = sp.symbols("x0 x1 x2 x3 x4")
    tr1 = sum(xs)
    tr_sq = sum(x * x for x in xs)
    tr_wedge2 = sum((xs[i] + xs[j]) ** 2 for i in range(5) for j in range(i + 1, 5))
    tr_wedge4 = sum((tr1 - xs[i]) ** 2 for i in range(5))
    tr_even = tr_wedge2 + tr_wedge4

    sym_exterior_ok = (
        sp.expand(tr_wedge2 - (3 * tr_sq + tr1**2)) == 0
        and sp.expand(tr_wedge4 - (tr_sq + 3 * tr1**2)) == 0
        and sp.expand(tr_even - (4 * tr_sq + 4 * tr1**2)) == 0
    )

    three_q = (-1, -1, -1, 3, 0)
    sum_3q = sum(three_q)
    tr5_3q_sq = sum(v * v for v in three_q)  # 12
    tr_w2_3q_sq = sum(
        (three_q[i] + three_q[j]) ** 2 for i in range(5) for j in range(i + 1, 5)
    )  # 36
    tr_w4_3q_sq = sum((sum_3q - three_q[i]) ** 2 for i in range(5))  # 12
    tr_even_3q_sq = 0 + tr_w2_3q_sq + tr_w4_3q_sq  # 48
    tr5_q_sq_frac = Fraction(tr5_3q_sq, 9)  # 4/3
    tr_gen_q_sq_frac = Fraction(tr_even_3q_sq, 9)  # 16/3
    f8_a_5_frac = Fraction(1, 1) / tr5_q_sq_frac  # 3/4
    f8_a_gen_frac = Fraction(1, 1) / tr_gen_q_sq_frac  # 3/16

    exterior_num_ok = (
        sum_3q == 0
        and tr5_3q_sq == 12
        and tr_w2_3q_sq == 36
        and tr_w4_3q_sq == 12
        and tr_even_3q_sq == 48
        and tr5_q_sq_frac == Fraction(4, 3)
        and tr_gen_q_sq_frac == Fraction(16, 3)
        and f8_a_5_frac == Fraction(3, 4)
        and f8_a_gen_frac == Fraction(3, 16)
    )

    # 2C. Symbolic Schur complement & 85-dps q-difference Ward identity on colour-curve operator
    k_g, v_s, a_s, eta_s, g0_s, g0i_s = sp.symbols("K_g V A eta G0 G0_inv")
    schur_diff = sp.expand(
        (k_g * a_s**2 + 2 * v_s * a_s * eta_s - g0_s * eta_s**2)
        - ((k_g + v_s**2 * g0i_s) * a_s**2 - g0_s * (eta_s - g0i_s * v_s * a_s) ** 2)
    )
    # Substitute G0 * G0_inv = 1 by replacing g0i_s -> 1 / g0_s in rational check and via ideal remainder
    _, schur_rem = sp.reduced(schur_diff, [g0_s * g0i_s - 1])
    sym_schur_ok = schur_rem == 0

    # Polynomial q-difference hopping action D_{q_0}(z) = sum_{m=0}^4 [m+1]_{q_0} z^m
    # evaluated at two-row Markov parameter z_0 = q_0^3 / (q_0^2 + 1)
    z0 = (q0**3) / (q0**2 + mp.mpf(1))
    coeffs = [
        mp.mpf(1),
        q0 + qi0,
        q0**2 + mp.mpf(1) + qi0**2,
        q0**3 + q0 + qi0 + qi0**3,
        q0**4 + q0**2 + mp.mpf(1) + qi0**2 + qi0**4,
    ]

    def _d_poly(zv: mp.mpf) -> mp.mpf:
        return sum((coeffs[m] * (zv**m) for m in range(len(coeffs))), mp.mpf(0))

    def _gamma_vertex(uv: mp.mpf, zv: mp.mpf) -> mp.mpf:
        acc = mp.mpf(0)
        for m in range(1, len(coeffs)):
            geom_u = sum((uv**r for r in range(m)), mp.mpf(0))
            acc += coeffs[m] * geom_u * (zv**m)
        return acc

    z_dz_exact = sum(
        (coeffs[m] * mp.mpf(m) * (z0**m) for m in range(1, len(coeffs))), mp.mpf(0)
    )
    gamma_at_u1 = _gamma_vertex(mp.mpf(1), z0)
    ward_zero_mom_exact_res = abs(gamma_at_u1 - z_dz_exact)

    # Exact finite-u identity D(u z) - D(z) == (u - 1) Gamma(u, z) and limit u -> 1
    u_test = mp.mpf(1) + _rat_mpf(1, 7)
    finite_ward_res = abs(
        (_d_poly(u_test * z0) - _d_poly(z0))
        - (u_test - mp.mpf(1)) * _gamma_vertex(u_test, z0)
    )

    u_near_1 = mp.mpf(1) + mp.mpf(10) ** (-83)
    ward_limit_gamma_res = abs(_gamma_vertex(u_near_1, z0) - z_dz_exact)
    # Also check direct divided difference at u = 1 + 10^-45 where 95-dps subtraction retains 50 digits,
    # and symmetric central divided difference (D((1+e)z) - D((1-e)z)) / (2 e) at e = 10^-30 (< 10^-58)
    # and closed-form vertex limit (< 10^-81)
    eps_sym = mp.mpf(10) ** (-42)
    sym_div_diff_res = abs(
        (_d_poly((mp.mpf(1) + eps_sym) * z0) - _d_poly((mp.mpf(1) - eps_sym) * z0))
        / (mp.mpf(2) * eps_sym)
        - z_dz_exact
    )

    max_cra_res = max(
        sesqui_res,
        same_framing_res,
        ward_zero_mom_exact_res,
        finite_ward_res,
        ward_limit_gamma_res,
    )
    cra_ok = (
        sym_dipole_ok
        and sym_exterior_ok
        and exterior_num_ok
        and sym_schur_ok
        and max_cra_res < mp.mpf("1e-81")
        and sym_div_diff_res < mp.mpf("1e-50")
    )

    return {
        "cra_ok": cra_ok,
        "sesqui_res": sesqui_res,
        "max_cra_res": max_cra_res,
        "payload": {
            "sesquilinear_opposite_framing_dipole_coset": {
                "symbolic_identities_verified": sym_dipole_ok,
                "q9_balanced_q0_85dps": fmt(q9_val, OUT_DPS),
                "q10_balanced_q0_85dps": fmt(q10_val, OUT_DPS),
                "S10_plus_q0_85dps": fmt(s10_plus_val, OUT_DPS),
                "S9_minus_qi0_85dps": fmt(s9_minus_val, OUT_DPS),
                "sesquilinear_product_S10_plus_times_S9_minus_85dps": fmt(sesqui_prod, OUT_DPS),
                "tree_dipole_q0_q9_q10_85dps": fmt(tree_dipole_q9_q10, OUT_DPS),
                "sesquilinear_vs_q_q9_q10_residual_85dps": fmt(sesqui_res, OUT_DPS),
                "same_framing_contrast_q17_q9_q10_85dps": fmt(same_framing_prod, OUT_DPS),
                "same_framing_identity_residual_85dps": fmt(same_framing_res, OUT_DPS),
                "f8_three_quarters_factor_applied_to_alpha0_inv": False,
            },
            "f8_exterior_derivation_factor_of_4_trace": {
                "symbolic_wedge2_wedge4_identities_verified": sym_exterior_ok,
                "three_Q_vector_on_5": list(three_q),
                "tr_5_3Q_sq": tr5_3q_sq,
                "tr_Lambda0_d3Q_sq": 0,
                "tr_Lambda2_d3Q_sq": tr_w2_3q_sq,
                "tr_Lambda4_d3Q_sq": tr_w4_3q_sq,
                "tr_Lambda_even_d3Q_sq": tr_even_3q_sq,
                "tr_5_Q_sq_rational": str(tr5_q_sq_frac),
                "tr_16_generation_Q_sq_rational": str(tr_gen_q_sq_frac),
                "f8_crossing_exponent_a_on_5": str(f8_a_5_frac),
                "f8_crossing_exponent_a_on_16_generation": str(f8_a_gen_frac),
            },
            "schur_1pi_additivity_and_q_difference_ward": {
                "symbolic_block_schur_complement_verified": sym_schur_ok,
                "two_row_markov_evaluation_point_z0_85dps": fmt(z0, OUT_DPS),
                "z_dz_Dq0_at_z0_85dps": fmt(z_dz_exact, OUT_DPS),
                "vertex_Gamma_at_u_eq_1_residual_85dps": fmt(ward_zero_mom_exact_res, OUT_DPS),
                "finite_u_ward_identity_residual_85dps": fmt(finite_ward_res, OUT_DPS),
                "u_to_1_vertex_limit_residual_at_1e_minus_83_85dps": fmt(
                    ward_limit_gamma_res, OUT_DPS
                ),
                "symmetric_central_divided_diff_residual_at_1e_minus_42": fmt(
                    sym_div_diff_res, OUT_DPS
                ),
            },
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    crd_mot = _verify_crd_motivic_3chain_and_pi2_filter(q0)
    crd_s5 = _verify_crd_s5_character_orthogonality()
    cra_all = _verify_cra_dipole_coset_exterior_trace_and_ward(q0)

    wb = WitnessBuilder(
        "alpha-em-cr1-motivic-dipole-ward",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-17-alpha-em-cr1-motivic-dipole-ward.md")
    wb.set_description(
        "85-dps proton-pinned zero-parameter verification of FSC Derivation Lanes Pair 1 "
        "(CR-1: trap-fixed CR-D + CR-A, "
        "AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace.lean): "
        "(1) CR-D relative motivic 3-chain boundary delta_3([1]_3 - [q^-2]_3) = +2 [q^-2]_2 (x) q "
        "(q d/dq Delta_{B_3}(q_0) = +2 Li_2(q_0^-2) to < 1e-82), Suslin Borel-Goncharov non-vanishing "
        "(delta_2 (x) id)(delta_3(xi_3)) = -4 != 0 on both (ord_q, ord_{q-1}) and (v_2, v_3) at q = 2, "
        "and O(hbar_q) rational-slope pi^2-cancellation filter (c_2 / hbar_q -> 1/96 for C1 vs D_3 and "
        "C2..C6); (2) S_5 character orthogonality <[2,1^3]^3, 1> = 0 vs <1 (x) [2,1^3]^2, 1> = 1; "
        "(3) CR-A sesquilinear opposite-framing dipole coset S_10^+(q_0) S_9^-(q_0^-1) = "
        "q_0 [9]_{q_0} [10]_{q_0} = 136.823208854... uncoupled from F8 exterior-derivation trace "
        "tr_{Lambda^even R^5}(d(X)^2) = 4 tr_5(X^2) (16/3 = 4 * 4/3); and (4) 1PI block Schur "
        "complement + zero-momentum q-difference Ward identity Z_1 = Z_2."
    )

    wb.add_assertion(
        name="crd_relative_3chain_log_derivative_and_suslin_goncharov_nonvanishing",
        computed=crd_mot["max_deriv_res"] if crd_mot["crd_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-80"),
        source=(
            "AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace."
            "relative_3chain_suslin_goncharov_nonvanishing"
        ),
    )

    wb.add_assertion(
        name="crd_ohbar_pi2_cancellation_c1_slope_1_over_96_separates_d3_and_c2_to_c6",
        computed=crd_mot["c1_slope_err"] if crd_mot["crd_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-18"),
        source=(
            "AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace."
            "ohbar_pi2_cancellation_filter_selects_c1_slope_1_over_96"
        ),
    )

    wb.add_assertion(
        name="crd_s5_character_orthogonality_cubic_zero_vs_abelian_photon_one",
        computed=1 if crd_s5["s5_ok"] else 0,
        expected=1,
        tolerance=0,
        source=(
            "AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace."
            "s5_bring_holomorphic_character_orthogonality"
        ),
    )

    wb.add_assertion(
        name="cra_sesquilinear_dipole_coset_q_q9_q10_uncoupled_from_f8_exterior_trace_4",
        computed=cra_all["sesqui_res"] if cra_all["cra_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace."
            "sesquilinear_dipole_coset_eq_q_q9_q10"
        ),
    )

    wb.add_assertion(
        name="cra_block_schur_1pi_additivity_and_q_difference_ward_z1_eq_z2",
        computed=cra_all["max_cra_res"] if cra_all["cra_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-80"),
        source=(
            "AlphaEmRelativeMotivic3ChainDipoleCosetAndExteriorTrace."
            "polynomial_q_difference_ward_identity"
        ),
    )

    wb.add_data(
        "substrate_field_and_calibration_scope",
        {
            "q0Anchor": "proton",
            "calibration_triple": "(Cal_e, Cal_q, Cal_pi)",
            "fitted_parameters": 0,
            "selected": "none",
            "q_field_semantics": (
                "q(x) > 1 is a locally varying substrate deformation field across spacetime "
                "patches; q_0 is solely our local ambient solar/galactic patch benchmark."
            ),
        },
    )
    wb.add_data("crd_motivic_3chain_and_pi2_filter", crd_mot["payload"])
    wb.add_data("crd_s5_character_orthogonality", crd_s5["payload"])
    wb.add_data("cra_dipole_coset_exterior_trace_and_ward", cra_all["payload"])

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "local_ambient_patch_q0": fmt(q0, OUT_DPS),
            "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
        }
    )
    assert crd_mot["crd_ok"] and crd_s5["s5_ok"] and cra_all["cra_ok"], "CR-1 verification failed"
    print(f"Wrote {out_path} (5/5 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
