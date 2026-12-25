#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Wave-11C Eightfold Way Stage-T2
derivation-gap reductions for:
  1. qou-ni4b & qou-pa2f: H_3(q) Wedderburn / regular-commutant derived Lie
     dimension bound (1^2 + 2^2 + 1^2 = 6, derived commutant 0 + 3 + 0 = 3 < 8 =
     dim su(3)), exact distinction between K0 (1_c (x) R_f fixed-strand 3-label
     colour index whose Lambda^3(R^3) antisymmetric sector preserves the z_D
     nucleon trace while failing strand-transported colour holonomy) and K4
     (s_c (x) X + a_c (x) Y transported colour (x) flavour R-matrix), proving on
     the 4x4 irreducible tensor block V_(2,1)^(c)(p) (x) V_(2,1)^(f)(q) that the
     Yang-Baxter residual entries D_{0,2} = (q - q^{-1})^2 [2]_q [3]_p and
     D_{1,2} = 2 ((p - p^{-1})^2 - (q - q^{-1})^2) vanish iff p^2 = 1 and
     q^2 = 1, isolating zero-instance FrameworkNativeSu3ColourActionPremise
     (fitted_parameters = 0, selected = "none").
  2. qou-lxh5: Zero-freedom level-3 U_q(sl_3) Ocneanu Markov parameter
     z_3 = q^3 / [3]_q = q^5 / (q^4 + q^2 + 1) alongside level-2
     z_D = q^3 / (q^2 + 1), exact difference z_D - z_3 = 1 / ([2]_q [3]_q) =
     q^3 / ((q^2 + 1)(q^4 + q^2 + 1)) > 0, exact level-3 Borromean Markov trace
     1 - (q - q^{-1})^4 [2]_q [4]_q / [3]_q^2 and O((q - q^{-1})^4) separation
     from level 2 at local ambient patch benchmark q_0 (and secondary CAL-2
     muon-pin proton-ratio diagnostic R_3 vs R_2 from canonical registry
     constants with zero tuning or proximity claims, selected = "none").
  3. tqcp: Strong-CP framing route — single T(2, 9) chiral gluon-tube writhe
     +9 != 0 and strict bar-asymmetry q^9 != q^{-9} for local patch q(x) > 1
     (plus H_3 Specht ribbon framing phases (3) -> q^12, (2,1) -> q^6,
     (1^3) -> 1), balanced 3 x 3 tube/anti-tube colour-singlet writhe
     cancellation (3*(+3) + 3*(-3) = 0 -> q^0 = 1), and explicit zero-instance
     ColorSectorCPEvenPremise and StrongCpSmallnessResidualPremise
     (selected = "none", zero laundering of theta = 0).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 Matrix, 0 Module, 0 Classical, 0 [Field], 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/EightfoldWay/Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS),
    serialized at OUT_DPS = 85.
  - Local ambient patch benchmark: proton pin q_0 = q_at(95)
    (q0Anchor = "proton"), while q(x) > 1 varies locally across patches.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean).
  - Zero numeric root finders, quadratures, grid scans, fits, half-powers, or
    inline float literals (nonexact-compute-audit.py & half-power clean);
    multi-arm comparisons record fitted_parameters = 0 and selected = "none".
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
from qou_substrate.constants import (  # noqa: E402
    MASS_RATIO_P_E_STR,
    q_at,
    q_muon_at,
    vol_4_1_at,
)
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def _f85(x: Any) -> str:
    return fmt(x, OUT_DPS)


def _mat_mul(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    n = len(a)
    zero = mp.mpf(0)
    out = [[zero] * n for _ in range(n)]
    for i in range(n):
        for k in range(n):
            aik = a[i][k]
            if aik == zero:
                continue
            for j in range(n):
                out[i][j] = out[i][j] + aik * b[k][j]
    return out


def _mat_add(
    a: list[list[Any]], b: list[list[Any]], scale_b: Any
) -> list[list[Any]]:
    n = len(a)
    return [
        [a[i][j] + scale_b * b[i][j] for j in range(n)] for i in range(n)
    ]


def _kron2(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    out = [[mp.mpf(0)] * 4 for _ in range(4)]
    for i in range(2):
        for j in range(2):
            for k in range(2):
                for m in range(2):
                    out[2 * i + k][2 * j + m] = a[i][j] * b[k][m]
    return out


def _r0_2x2(x: Any, xi: Any) -> list[list[Any]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    return [[x, one], [zero, -xi]]


def _r1_2x2(x: Any, xi: Any) -> list[list[Any]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    return [[-xi, zero], [one, x]]


def _r0i_2x2(x: Any, xi: Any) -> list[list[Any]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    return [[xi, one], [zero, -x]]


def _r1i_2x2(x: Any, xi: Any) -> list[list[Any]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    return [[-x, zero], [one, xi]]


def _k4_yb_defect_4x4(p: Any, pi: Any, q: Any, qi: Any) -> list[list[Any]]:
    """Cleared (p + p^{-1}) * (s_c (x) R_f + a_c (x) (-R_f^{-1})) Yang-Baxter
    residual S_0 S_1 S_0 - S_1 S_0 S_1 on V_(2,1)^(c)(p) (x) V_(2,1)^(f)(q)."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    id2 = [[one, zero], [zero, one]]
    rc0, rc1 = _r0_2x2(p, pi), _r1_2x2(p, pi)
    sc0 = _mat_add(rc0, id2, pi)
    ac0 = _mat_add([[p, zero], [zero, p]], rc0, -one)
    sc1 = _mat_add(rc1, id2, pi)
    ac1 = _mat_add([[p, zero], [zero, p]], rc1, -one)

    rf0, rf1 = _r0_2x2(q, qi), _r1_2x2(q, qi)
    mrf0i = [[-x for x in row] for row in _r0i_2x2(q, qi)]
    mrf1i = [[-x for x in row] for row in _r1i_2x2(q, qi)]

    s0 = _mat_add(_kron2(sc0, rf0), _kron2(ac0, mrf0i), one)
    s1 = _mat_add(_kron2(sc1, rf1), _kron2(ac1, mrf1i), one)
    lhs = _mat_mul(_mat_mul(s0, s1), s0)
    rhs = _mat_mul(_mat_mul(s1, s0), s1)
    return _mat_add(lhs, rhs, -one)


def main() -> int:
    set_compute_dps(WORK_DPS)
    wb = WitnessBuilder(
        "eightfold-su3-k0k4-level3-thetaqcd",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only(
        "docs/audits/2026-12-16-eightfold-su3-k0k4-level3-thetaqcd.md"
    )
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of Wave-11C Eightfold Way Stage-T2 reductions "
        "(Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.lean) evaluated at our local ambient "
        "patch benchmark q_0 (while q(x) > 1 varies locally across patches): (1) qou-ni4b & "
        "qou-pa2f H_3(q) derived-commutant bound 3 < 8, K0 fixed-strand colour label vs K4 "
        "4x4 V_(2,1)^(c)(p) (x) V_(2,1)^(f)(q) Yang-Baxter obstruction forcing p^2 = 1 and "
        "q^2 = 1 (selected = 'none'); (2) qou-lxh5 forced level-3 Ocneanu parameter z_3 = "
        "q^3/[3]_q = q^5/(q^4+q^2+1), z_D - z_3 = 1/([2]_q[3]_q) > 0, and level-3 vs level-2 "
        "Borromean Markov trace O((q - q^{-1})^4) separation (selected = 'none'); (3) tqcp "
        "single T(2, 9) writhe +9 bar-asymmetry q^9 != q^{-9} vs balanced 3x3 singlet writhe "
        "cancellation and uninstantiated ColorSectorCPEvenPremise / "
        "StrongCpSmallnessResidualPremise (selected = 'none')."
    )

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)

    # Local ambient patch benchmark q_0 (proton pin); q(x) > 1 varies locally across patches.
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    q2_0 = q0 + qi0
    h0 = q0 - qi0
    q3_0 = q0 ** 2 + one + qi0 ** 2
    q4_0 = q0 ** 3 + q0 + qi0 + qi0 ** 3
    q5_0 = q0 ** 4 + q0 ** 2 + one + qi0 ** 2 + qi0 ** 4

    # =========================================================================
    # Section 1 (qou-ni4b & qou-pa2f): Commutant Bound & K0 vs K4 Yang-Baxter
    # =========================================================================
    wedderburn_dim_h3 = 1 ** 2 + 2 ** 2 + 1 ** 2
    derived_commutant_dim_h3 = (1 ** 2 - 1) + (2 ** 2 - 1) + (1 ** 2 - 1)
    dim_su3 = 3 ** 2 - 1

    # Arm K4(p = 1, q = q_0): classical colour, quantum flavour
    d_p1_q0 = _k4_yb_defect_4x4(one, one, q0, qi0)
    d02_p1_formula = (h0 ** 2) * q2_0 * mp.mpf(3)
    d12_p1_formula = two * (zero - (h0 ** 2))
    # Note: divide by 2^3 = 8 to match un-cleared projector (s_c = (1 + P_c)/2) witness in RESULT.md
    d02_p1_uncleared = d_p1_q0[0][2] / mp.mpf(8)
    result_md_p1_witness = (
        ((q0 - one) ** 2) * ((q0 + one) ** 2) * (q0 ** 2 + one) * mp.mpf(3)
    ) / (mp.mpf(8) * (q0 ** 3))

    # Arm K4(p = q_0, q = q_0): U_q(gl_3) Jimbo colour, quantum flavour
    d_pq0_q0 = _k4_yb_defect_4x4(q0, qi0, q0, qi0)
    d02_pq0_formula = (h0 ** 2) * q2_0 * q3_0
    d12_pq0_formula = zero

    # Arm K4(p = 3/2, q = q_0): distinct non-unit p != q_0 testing both D_{0,2} and D_{1,2}
    p_test = mp.mpf(3) / two
    pi_test = two / mp.mpf(3)
    hp_test = p_test - pi_test
    q3_ptest = p_test ** 2 + one + pi_test ** 2
    d_ptest_q0 = _k4_yb_defect_4x4(p_test, pi_test, q0, qi0)
    d02_ptest_formula = (h0 ** 2) * q2_0 * q3_ptest
    d12_ptest_formula = two * ((hp_test ** 2) - (h0 ** 2))

    # Degenerate classical points (p = +-1, q = +-1): all 16 entries vanish identically
    classical_max_err = zero
    for pv in (one, -one):
        for qv in (one, -one):
            d_cl = _k4_yb_defect_4x4(pv, pv, qv, qv)
            for r_i in range(4):
                for c_j in range(4):
                    classical_max_err = max(classical_max_err, abs(d_cl[r_i][c_j]))

    k4_formula_err = (
        abs(d_p1_q0[0][2] - d02_p1_formula)
        + abs(d_p1_q0[1][2] - d12_p1_formula)
        + abs(d02_p1_uncleared - result_md_p1_witness)
        + abs(d_pq0_q0[0][2] - d02_pq0_formula)
        + abs(d_pq0_q0[1][2] - d12_pq0_formula)
        + abs(d_ptest_q0[0][2] - d02_ptest_formula)
        + abs(d_ptest_q0[1][2] - d12_ptest_formula)
        + classical_max_err
    )

    wb.add_data(
        "ni4b_pa2f_commutant_bound_and_k0_k4_classification",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "h3_wedderburn_dim": wedderburn_dim_h3,
            "h3_derived_commutant_lie_dim": derived_commutant_dim_h3,
            "su3_lie_dim": dim_su3,
            "k4_4x4_block_yb_witnesses_at_q0": {
                "p1_classical_colour_D02_cleared": _f85(d_p1_q0[0][2]),
                "p1_classical_colour_D02_uncleared_div8": _f85(d02_p1_uncleared),
                "p1_classical_colour_D12_cleared": _f85(d_p1_q0[1][2]),
                "p_eq_q0_jimbo_colour_D02_cleared": _f85(d_pq0_q0[0][2]),
                "p_3_2_distinct_colour_D02_cleared": _f85(d_ptest_q0[0][2]),
                "p_3_2_distinct_colour_D12_cleared": _f85(d_ptest_q0[1][2]),
                "degenerate_pm1_all16_max_residual": _f85(classical_max_err),
                "closed_form_laurent_identity_residual": _f85(k4_formula_err),
            },
            "k0_vs_k4_verdict_summary": {
                "K0_fixed_position_1c_tensor_Rf": "passes (a)-(e) with z_D = q^3/(q^2+1), fails (f) strand transport",
                "K4_transported_sc_X_plus_ac_Y": "4x4 block (2,1)_c (x) (2,1)_f forces q^2 = 1 via D_{0,2} and p^2 = 1 via D_{1,2}",
                "FrameworkNativeSu3ColourActionPremise": "zero instances (selected = 'none')",
            },
        },
    )

    wb.add_assertion(
        name="ni4b_k4_4x4_yang_baxter_laurent_identities_and_pm1_vanishing",
        computed=_f85(k4_formula_err),
        expected="0",
        tolerance="1e-85",
        source="Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.k4_transported_4x4_yang_baxter_iff_p2_q2_eq_one",
    )
    wb.add_assertion(
        name="ni4b_pa2f_derived_commutant_lt_su3_and_k4_strict_obstruction_at_q0",
        computed="1"
        if (
            wedderburn_dim_h3 == 6
            and derived_commutant_dim_h3 == 3 < dim_su3 == 8
            and d_p1_q0[0][2] > zero
            and d_pq0_q0[0][2] > zero
            and abs(d_ptest_q0[1][2]) > zero
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.h3_commutant_and_k0_vs_k4_obstruction",
    )

    # =========================================================================
    # Section 2 (qou-lxh5): Level-3 SU(3) Ocneanu Channel z_3 vs Level-2 z_D
    # =========================================================================
    z_d0 = (q0 ** 3) / (q0 ** 2 + one)
    z_3_0 = (q0 ** 3) / q3_0
    z_3_poly_0 = (q0 ** 5) / (q0 ** 4 + q0 ** 2 + one)
    z_diff_0 = z_d0 - z_3_0
    z_diff_exact_0 = one / (q2_0 * q3_0)
    z_diff_cleared_0 = (q0 ** 3) / ((q0 ** 2 + one) * (q0 ** 4 + q0 ** 2 + one))

    # Normalised level-3 Schur-Weyl weights on H_3(q_0)
    y3_lvl3 = ((q0 ** 2 + qi0 ** 2) * q5_0) / (q3_0 ** 3)
    y21_lvl3 = (q2_0 * q4_0) / (q3_0 ** 3)
    y111_lvl3 = one / (q3_0 ** 3)

    tr_lvl3_id = y3_lvl3 + two * y21_lvl3 + y111_lvl3
    tr_lvl3_sigma = y3_lvl3 * q0 + y21_lvl3 * h0 + y111_lvl3 * (-qi0)

    chi21_bor_0 = (one - q0 ** 2 - qi0 ** 2) ** 3 - mp.mpf(3) * (
        one - q0 ** 2 - qi0 ** 2
    )
    tr_lvl2_bor_0 = one - ((h0 ** 4) * q3_0) / (q2_0 ** 2)
    tr_lvl3_bor_0 = y3_lvl3 * one + y21_lvl3 * chi21_bor_0 + y111_lvl3 * one
    tr_lvl3_bor_skein_0 = one - ((h0 ** 4) * q2_0 * q4_0) / (q3_0 ** 2)
    tr_lvl2_minus_lvl3_bor_0 = tr_lvl2_bor_0 - tr_lvl3_bor_0

    lxh5_identity_err = (
        abs(z_3_0 - z_3_poly_0)
        + abs(z_diff_0 - z_diff_exact_0)
        + abs(z_diff_0 - z_diff_cleared_0)
        + abs(tr_lvl3_id - one)
        + abs(tr_lvl3_sigma - z_3_0)
        + abs(tr_lvl3_bor_0 - tr_lvl3_bor_skein_0)
    )

    # Secondary CAL-2-only muon-pin diagnostic from qou-lxh5 (using registry constants only)
    q_mu = q_muon_at(WORK_DPS)
    qi_mu = one / q_mu
    q2_mu = q_mu + qi_mu
    h_mu = q_mu - qi_mu
    q3_mu = q_mu ** 2 + one + qi_mu ** 2
    q4_mu = q_mu ** 3 + q_mu + qi_mu + qi_mu ** 3
    hbar_q_mu = one - qi_mu
    vol41 = vol_4_1_at(WORK_DPS)
    fact3_over_q3_mu = (q2_mu * q3_mu) / (q_mu ** 3)
    tr_lvl2_bor_mu = one - ((h_mu ** 4) * q3_mu) / (q2_mu ** 2)
    tr_lvl3_bor_mu = one - ((h_mu ** 4) * q2_mu * q4_mu) / (q3_mu ** 2)
    r2_mp_me_cal2 = (
        two * (vol41 / (hbar_q_mu ** 2)) * (tr_lvl2_bor_mu * fact3_over_q3_mu)
        - mp.mpf(12)
    )
    r3_mp_me_cal2 = (
        two * (vol41 / (hbar_q_mu ** 2)) * (tr_lvl3_bor_mu * fact3_over_q3_mu)
        - mp.mpf(12)
    )
    mp_me_codata = mp.mpf(MASS_RATIO_P_E_STR)

    wb.add_data(
        "lxh5_level3_su3_ocneanu_channel_observables",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "z_D_level2_at_q0": _f85(z_d0),
            "z_3_level3_at_q0": _f85(z_3_0),
            "z_D_minus_z_3_exact_1_over_fact3_q0": _f85(z_diff_0),
            "level3_h3_weights_at_q0": {
                "y_3": _f85(y3_lvl3),
                "y_21": _f85(y21_lvl3),
                "y_111_three_row_kept": _f85(y111_lvl3),
                "dim_weighted_sum": _f85(tr_lvl3_id),
            },
            "borromean_markov_trace_at_q0": {
                "level2_tr_M": _f85(tr_lvl2_bor_0),
                "level3_tr_M": _f85(tr_lvl3_bor_0),
                "level2_minus_level3_O_h4_shift": _f85(tr_lvl2_minus_lvl3_bor_0),
            },
            "cal2_muon_pin_proton_ratio_diagnostic": {
                "R2_level2_mp_over_me": _f85(r2_mp_me_cal2),
                "R3_level3_mp_over_me": _f85(r3_mp_me_cal2),
                "codata_mp_over_me_comparison": MASS_RATIO_P_E_STR,
                "abs_err_R2": _f85(abs(r2_mp_me_cal2 - mp_me_codata)),
                "abs_err_R3": _f85(abs(r3_mp_me_cal2 - mp_me_codata)),
            },
            "identity_residual": _f85(lxh5_identity_err),
        },
    )

    wb.add_assertion(
        name="lxh5_level3_ocneanu_parameter_and_borromean_skein_identities",
        computed=_f85(lxh5_identity_err),
        expected="0",
        tolerance="1e-85",
        source="Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.level3_ocneanu_z3_and_borromean_trace_exact",
    )
    wb.add_assertion(
        name="lxh5_zD_strictly_exceeds_z3_and_level3_keeps_three_row_block",
        computed="1"
        if (
            zero < z_3_0 < z_d0 < one
            and y111_lvl3 > zero
            and tr_lvl2_minus_lvl3_bor_0 > zero
            and abs(r3_mp_me_cal2 - mp_me_codata) > abs(r2_mp_me_cal2 - mp_me_codata)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.level2_zD_gt_level3_z3",
    )

    # =========================================================================
    # Section 3 (tqcp): Strong-CP Framing Asymmetry vs Balanced 3x3 Singlet
    # =========================================================================
    writhe_t29_single = 9
    phase_t29_single = q0 ** writhe_t29_single
    phase_t29_single_bar = qi0 ** writhe_t29_single
    t29_bar_asymmetry = phase_t29_single - phase_t29_single_bar

    # Ribbon-normalised H_3(q_0) Specht framing phases (nu = q^6):
    # decuplet (3) -> q^12, octet (2,1) -> q^6, singlet (1^3) -> 1
    phase_decuplet_3 = q0 ** 12
    phase_octet_21 = q0 ** 6
    phase_singlet_111 = (q0 ** 6) * (qi0 ** 6)

    # Balanced 3x3 tube/anti-tube configuration: 3 tubes of writhe +3 and 3 anti-tubes of writhe -3
    balanced_3x3_writhe = 3 * 3 + 3 * (-3)
    phase_balanced_3x3 = q0 ** balanced_3x3_writhe
    phase_balanced_3x3_bar = qi0 ** balanced_3x3_writhe

    tqcp_identity_err = abs(phase_singlet_111 - one) + abs(
        phase_balanced_3x3 - phase_balanced_3x3_bar
    )

    wb.add_data(
        "tqcp_strong_cp_framing_asymmetry_and_balanced_singlet_dichotomy",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "single_t29_gluon_tube_writhe": writhe_t29_single,
            "single_t29_framing_q0_pow_9": _f85(phase_t29_single),
            "single_t29_bar_q0_pow_minus_9": _f85(phase_t29_single_bar),
            "single_t29_bar_asymmetry_diff": _f85(t29_bar_asymmetry),
            "h3_ribbon_normalised_specht_framing_phases_at_q0": {
                "decuplet_3_q12": _f85(phase_decuplet_3),
                "octet_21_q6": _f85(phase_octet_21),
                "singlet_111_exact_1": _f85(phase_singlet_111),
            },
            "balanced_3x3_tube_antitube_summed_writhe": balanced_3x3_writhe,
            "balanced_3x3_framing_phase": _f85(phase_balanced_3x3),
            "uninstantiated_premises": {
                "ColorSectorCPEvenPremise": "zero instances (selected = 'none')",
                "StrongCpSmallnessResidualPremise": "zero instances (|theta_bar| < 10^{-10} quark-mass phase open)",
            },
        },
    )

    wb.add_assertion(
        name="tqcp_single_t29_bar_asymmetry_and_balanced_3x3_singlet_cancellation",
        computed="1"
        if (
            t29_bar_asymmetry > one
            and phase_decuplet_3 > phase_octet_21 > one
            and balanced_3x3_writhe == 0
            and tqcp_identity_err < mp.mpf("1e-90")
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Su3ColourK0K4LevelThreeChannelAndStrongCpFraming.single_t29_bar_asymmetric_vs_balanced_3x3_singlet_cp_even",
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
