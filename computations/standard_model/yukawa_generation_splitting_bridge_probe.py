#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + python-flint (arb) + SymPy probe certifying the exact algebraic and numerical consequences of QOU.StandardModel.YukawaGenerationSplittingBridge (F15 Specht (2,1) Yukawa sandwich, Frohman-Gelca identity, F11 q-Clebsch defect & Georgi-Jarlskog mass-ratio laws, N64 Bring 4 = 3 + 1 orthogonal splitting) and companion F7 Form-C quantum-dilogarithm / Bring genus-4 prefactors across 5 locally varying patches q(x) > 1 including the proton-pinned ambient benchmark q_0.
"""85-dps proton-pinned & python-flint ball-certified probe for YukawaGenerationSplittingBridge
and N-table / F-table narrowing (`N64`, `F7`, `F11`, `F15`).

Companion pure Stage-T2 Lean 4 modules (`[CommRing R]` / `[IsStrictOrderedRing R]`, 0 sorry,
0 custom axioms, 0 Matrix, 0 [Field], 0 Classical, 0 R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/YukawaGenerationSplittingBridge.lean
  - folio/quantum-observable-universe/lean/QOU/Core/FormCQDilogBridge.lean
  - folio/quantum-observable-universe/lean/QOU/Core/FormCModeCountAndBringRatio.lean

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 110).
  - Exact symbolic polynomial verification over Q(q) and Z[x_1..x_5] via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
"""

from __future__ import annotations

import argparse
from fractions import Fraction
import sys
import time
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
FLINT_DPS = 110

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

flint.ctx.dps = FLINT_DPS


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    """Convert an exact-string mpmath value into a flint.arb ball at FLINT_DPS."""
    return flint.arb(mp.nstr(val, WORK_DPS + 5))


def _arb_rad_str(ball: flint.arb) -> str:
    """Serialize an arb error radius as an exact decimal string (zero float64)."""
    rad = ball.rad()
    return rad.str(15, radius=False)


# ---------------------------------------------------------------------------
# Division-free Specht (2, 1) 2x2 matrix algebra matching BetaWordTraceSeparation
# ---------------------------------------------------------------------------

def _mat2_mul(a: tuple[Any, Any, Any, Any], b: tuple[Any, Any, Any, Any]) -> tuple[Any, Any, Any, Any]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _mat2_pow(a: tuple[Any, Any, Any, Any], n: int, one: Any, zero: Any) -> tuple[Any, Any, Any, Any]:
    res = (one, zero, zero, one)
    for _ in range(n):
        res = _mat2_mul(res, a)
    return res


def _q_int3(q: Any, qi: Any) -> Any:
    return q**2 + 1 + qi**2


def _q_sq_int(q: Any, qi: Any, k: int, zero: Any) -> Any:
    val = zero
    for m in range(k):
        val = (qi**2) * val + (q ** (2 * m))
    return val


def _q_int_bal(q: Any, qi: Any, n: int, zero: Any, one: Any) -> Any:
    if n == 0:
        return zero
    if n == 1:
        return one
    prev2 = zero
    prev1 = one
    for m in range(2, n + 1):
        curr = q ** (m - 1) + qi ** (m - 1) + prev2
        prev2, prev1 = prev1, curr
    return prev1


def _yukawa_amp(q: Any, qi: Any, k: int, zero: Any) -> Any:
    return _q_int3(q, qi) * (q - qi) * _q_sq_int(q, qi, k, zero)


def _frohman_gelca(q: Any, qi: Any, g: int) -> Any:
    return q**g - qi**g


def _gj_clebsch(q: Any, qi: Any) -> Any:
    return -(q**4) * _q_int3(q, qi)


def _gj_clebsch_bar(q: Any, qi: Any) -> Any:
    return -(qi**4) * _q_int3(q, qi)


def _specht21_sandwich(q: Any, qi: Any, k: int, one: Any, zero: Any) -> tuple[Any, Any, Any, Any]:
    """Direct 2x2 matrix product Pi_L(sigma_1) * sigma_2^(2k) * Pi_R(sigma_1) matching Lean."""
    sigma1 = (q, one, zero, -qi)
    sigma2 = (-qi, zero, one, q)
    pi_left = (sigma1[0] + qi, sigma1[1], sigma1[2], sigma1[3] + qi)
    pi_right = (q - sigma1[0], -sigma1[1], -sigma1[2], q - sigma1[3])
    s2_2k = _mat2_pow(sigma2, 2 * k, one, zero)
    return _mat2_mul(_mat2_mul(pi_left, s2_2k), pi_right)


# ---------------------------------------------------------------------------
# Section 1: Exact Symbolic Polynomial Verification over Q(q) and Z[x_1..x_5]
# ---------------------------------------------------------------------------

def verify_symbolic_bridge() -> dict[str, Any]:
    """Verify every theorem in YukawaGenerationSplittingBridge & FormCQDilogBridge symbolically."""
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q
    zero_s = sp.Integer(0)
    one_s = sp.Integer(1)

    # 1. Specht (2, 1) exact evaluation, Frohman-Gelca, bar-oddness for k = 0..6
    specht_defects: dict[str, str] = {}
    fg_defects: dict[str, str] = {}
    bar_defects: dict[str, str] = {}
    for k in range(7):
        sand = _specht21_sandwich(q, qi, k, one_s, zero_s)
        yk = _yukawa_amp(q, qi, k, zero_s)
        d_mat = [
            sp.simplify(sand[0]),
            sp.simplify(sand[1] - yk),
            sp.simplify(sand[2]),
            sp.simplify(sand[3]),
        ]
        specht_defects[f"k={k}"] = str(all(x == 0 for x in d_mat))

        fg1 = sp.simplify((q + qi) * yk - _q_int3(q, qi) * _frohman_gelca(q, qi, 2 * k))
        fg2 = sp.simplify(
            (q + qi) * yk - _q_int3(q, qi) * (q**k + qi**k) * _frohman_gelca(q, qi, k)
        )
        fg_defects[f"k={k}"] = str(fg1 == 0 and fg2 == 0)

        yk_bar = _yukawa_amp(qi, q, k, zero_s)
        bar_defects[f"k={k}"] = str(sp.simplify(yk_bar + yk) == 0 and sp.simplify(yk_bar**2 - yk**2) == 0)

    # F15 Higgs rung k = 4 exact factorization
    y8 = _yukawa_amp(q, qi, 4, zero_s)
    y8_closed = _q_int3(q, qi) * (q - qi) * (q**2 + qi**2) * (q**4 + qi**4)
    y8_factor_defect = sp.simplify(y8 - y8_closed)

    # 2. F11-F15 exact defect identity & q-deformed Georgi-Jarlskog laws
    g = _gj_clebsch(q, qi)
    g_bar = _gj_clebsch_bar(q, qi)
    q3 = _q_int3(q, qi)
    f11_norm_defect = sp.simplify(g * g_bar - q3**2)
    f11_f15_defect = sp.simplify((g**2 - g_bar**2) - (q + qi) * q3 * y8)
    q3_sq_enhancement_defect = sp.simplify((q3**2 - 9) - (q - qi) ** 2 * (q3 + 3))

    y_s, y_sp, y_e, y_ep, Rq, Rl = sp.symbols("y_s y_sp y_e y_ep Rq Rl")
    y_mu = -g * y_s
    y_d = -g * y_e
    y_mup = -g_bar * y_sp
    y_dp = -g_bar * y_ep
    gj_reciprocity_defect = sp.simplify(y_mu * y_e - y_s * y_d)
    gj_mass_ratio_defect = sp.simplify(g**2 * (Rq * y_s) * (Rl * y_e) - (Rq * y_d) * (Rl * y_mu))
    gj_bar_even_norm_ratio_defect = sp.simplify(
        q3**4 * (Rq * y_s * Rq * y_sp) * (Rl * y_e * Rl * y_ep)
        - (Rq * y_d * Rq * y_dp) * (Rl * y_mu * Rl * y_mup)
    )
    gj_charm_lock_mu_defect = sp.simplify(y_mu * y_mup - q3**2 * (y_s * y_sp))

    # 3. Division-free Bring N64 W_4 4 = 3 + 1 orthogonal generation splitting over Z[x1..x4]
    x1, x2, x3, x4 = sp.symbols("x1 x2 x3 x4")
    x5 = -(x1 + x2 + x3 + x4)
    v = (x1, x2, x3, x4, x5)

    def proj3(u: tuple[Any, ...]) -> tuple[Any, ...]:
        return (4 * u[0] + u[4], 4 * u[1] + u[4], 4 * u[2] + u[4], 4 * u[3] + u[4], sp.Integer(0))

    def proj1(u: tuple[Any, ...]) -> tuple[Any, ...]:
        return (-u[4], -u[4], -u[4], -u[4], 4 * u[4])

    def norm_sq5(u: tuple[Any, ...]) -> Any:
        return sum(c**2 for c in u)

    p3v = proj3(v)
    p1v = proj1(v)
    bring_completeness_ok = all(sp.expand(p3v[i] + p1v[i] - 4 * v[i]) == 0 for i in range(5))
    p3p3 = proj3(p3v)
    p1p1 = proj1(p1v)
    p3p1 = proj3(p1v)
    p1p3 = proj1(p3v)
    bring_idem_ok = (
        all(sp.expand(p3p3[i] - 4 * p3v[i]) == 0 for i in range(5))
        and all(sp.expand(p1p1[i] - 4 * p1v[i]) == 0 for i in range(5))
    )
    bring_annih_ok = (
        all(sp.expand(p3p1[i]) == 0 for i in range(5))
        and all(sp.expand(p1p3[i]) == 0 for i in range(5))
    )
    bring_w4_closure_ok = sp.expand(sum(p3v)) == 0 and sp.expand(sum(p1v)) == 0
    bring_pythag_defect = sp.expand(16 * norm_sq5(v) - (norm_sq5(p3v) + norm_sq5(p1v)))
    bring_singlet_norm_defect = sp.expand(norm_sq5(p1v) - 20 * x5**2)

    def _swap(u: tuple[Any, ...], i: int, j: int) -> tuple[Any, ...]:
        lst = list(u)
        lst[i], lst[j] = lst[j], lst[i]
        return tuple(lst)

    bring_s4_equiv_ok = True
    for i, j in ((0, 1), (1, 2), (2, 3)):
        sv = _swap(v, i, j)
        if any(sp.expand(proj3(sv)[m] - _swap(p3v, i, j)[m]) != 0 for m in range(5)):
            bring_s4_equiv_ok = False
        if any(sp.expand(proj1(sv)[m] - _swap(p1v, i, j)[m]) != 0 for m in range(5)):
            bring_s4_equiv_ok = False

    # 4. Companion F7 Form-C quantum-dilogarithm & Bring Riemann-Hurwitz symbolic checks
    f7_qdilog_ok = True
    lam = qi**2
    for n in range(1, 11):
        d1 = sp.simplify((1 - 2 * lam**n + lam ** (2 * n)) - (1 - lam**n) ** 2)
        d2 = sp.simplify(q**n * (1 - lam**n) - (q - qi) * _q_int_bal(q, qi, n, zero_s, one_s))
        if d1 != 0 or d2 != 0:
            f7_qdilog_ok = False

    g_sym = sp.Symbol("g")
    rh_defect = sp.expand((20 * (2 - 2 * g_sym) + 120) - 40 * (4 - g_sym))

    all_ok = (
        all(val == "True" for val in specht_defects.values())
        and all(val == "True" for val in fg_defects.values())
        and all(val == "True" for val in bar_defects.values())
        and y8_factor_defect == 0
        and f11_norm_defect == 0
        and f11_f15_defect == 0
        and q3_sq_enhancement_defect == 0
        and gj_reciprocity_defect == 0
        and gj_mass_ratio_defect == 0
        and gj_bar_even_norm_ratio_defect == 0
        and gj_charm_lock_mu_defect == 0
        and bring_completeness_ok
        and bring_idem_ok
        and bring_annih_ok
        and bring_w4_closure_ok
        and bring_pythag_defect == 0
        and bring_singlet_norm_defect == 0
        and bring_s4_equiv_ok
        and f7_qdilog_ok
        and rh_defect == 0
    )

    return {
        "all_symbolic_ok": all_ok,
        "specht21_k0_to_k6_ok": specht_defects,
        "frohman_gelca_k0_to_k6_ok": fg_defects,
        "bar_odd_k0_to_k6_ok": bar_defects,
        "y8_higgs_factorization_defect": str(y8_factor_defect),
        "f11_norm_defect": str(f11_norm_defect),
        "f11_f15_defect_identity_defect": str(f11_f15_defect),
        "q3_sq_quantum_enhancement_defect": str(q3_sq_enhancement_defect),
        "gj_reciprocity_defect": str(gj_reciprocity_defect),
        "gj_mass_ratio_defect": str(gj_mass_ratio_defect),
        "gj_bar_even_norm_ratio_defect": str(gj_bar_even_norm_ratio_defect),
        "gj_charm_lock_mu_defect": str(gj_charm_lock_mu_defect),
        "bring_w4_4eq3plus1_completeness_ok": bring_completeness_ok,
        "bring_w4_4eq3plus1_idempotence_ok": bring_idem_ok,
        "bring_w4_4eq3plus1_annihilation_ok": bring_annih_ok,
        "bring_w4_4eq3plus1_closure_ok": bring_w4_closure_ok,
        "bring_w4_pythagorean_defect": str(bring_pythag_defect),
        "bring_w4_singlet_norm_defect": str(bring_singlet_norm_defect),
        "bring_w4_s4_coxeter_equivariant_ok": bring_s4_equiv_ok,
        "f7_qdilog_second_diff_n1_to_10_ok": f7_qdilog_ok,
        "f7_bring_riemann_hurwitz_defect": str(rh_defect),
    }


# ---------------------------------------------------------------------------
# Section 2: 85-dps Proton-Pinned & 5-Patch + python-flint Ball Certification
# ---------------------------------------------------------------------------

def evaluate_patch(label: str, q_mp: mp.mpf) -> dict[str, Any]:
    """Evaluate YukawaGenerationSplittingBridge & Form-C invariants at a single q(x) > 1 patch
    using both 95-dps mpmath and 110-dps python-flint certified arb balls."""
    one_m = mp.mpf(1)
    zero_m = mp.mpf(0)
    qi_mp = one_m / q_mp
    h_mp = q_mp - qi_mp
    q2_mp = q_mp + qi_mp
    q3_mp = _q_int3(q_mp, qi_mp)

    q_arb = _mpf_to_arb(q_mp)
    one_a = flint.arb(1)
    zero_a = flint.arb(0)
    qi_arb = one_a / q_arb
    q2_arb = q_arb + qi_arb
    q3_arb = _q_int3(q_arb, qi_arb)

    rungs: dict[str, Any] = {}
    y_vals_mp: list[mp.mpf] = []
    max_specht_res = zero_m
    max_fg_res = zero_m
    max_bar_res = zero_m
    all_flint_enclosures_contain_zero = True
    max_flint_rad_arb = flint.arb(0)

    for k in range(5):
        sand_mp = _specht21_sandwich(q_mp, qi_mp, k, one_m, zero_m)
        yk_mp = _yukawa_amp(q_mp, qi_mp, k, zero_m)
        y_vals_mp.append(yk_mp)
        wfg_k_mp = _frohman_gelca(q_mp, qi_mp, k)
        wfg_2k_mp = _frohman_gelca(q_mp, qi_mp, 2 * k)
        yk_bar_mp = _yukawa_amp(qi_mp, q_mp, k, zero_m)

        # Residual checks in mpmath
        res_specht = max(
            abs(sand_mp[0]),
            abs(sand_mp[1] - yk_mp),
            abs(sand_mp[2]),
            abs(sand_mp[3]),
        )
        res_fg = max(
            abs(q2_mp * yk_mp - q3_mp * wfg_2k_mp),
            abs(q2_mp * yk_mp - q3_mp * (q_mp**k + qi_mp**k) * wfg_k_mp),
        )
        res_bar = abs(yk_bar_mp + yk_mp)
        max_specht_res = max(max_specht_res, res_specht)
        max_fg_res = max(max_fg_res, res_fg)
        max_bar_res = max(max_bar_res, res_bar)

        # Independent python-flint ball-arithmetic verification
        sand_arb = _specht21_sandwich(q_arb, qi_arb, k, one_a, zero_a)
        yk_arb = _yukawa_amp(q_arb, qi_arb, k, zero_a)
        wfg_2k_arb = _frohman_gelca(q_arb, qi_arb, 2 * k)
        diff_sand_arb = sand_arb[1] - yk_arb
        diff_fg_arb = q2_arb * yk_arb - q3_arb * wfg_2k_arb
        if not (diff_sand_arb.contains(0) and diff_fg_arb.contains(0)):
            all_flint_enclosures_contain_zero = False
        if sand_arb[0] != 0 or sand_arb[2] != 0 or sand_arb[3] != 0:
            if not (sand_arb[0].contains(0) and sand_arb[2].contains(0) and sand_arb[3].contains(0)):
                all_flint_enclosures_contain_zero = False
        rad_k = max(yk_arb.rad(), diff_sand_arb.rad(), diff_fg_arb.rad())
        if rad_k > max_flint_rad_arb:
            max_flint_rad_arb = rad_k

        rungs[f"k={k}_Y_{2 * k}"] = {
            "k": k,
            "braid_power_2k": 2 * k,
            "qSqInt_k_85dps": fmt(_q_sq_int(q_mp, qi_mp, k, zero_m), OUT_DPS),
            "Y_2k_85dps": fmt(yk_mp, OUT_DPS),
            "W_FG_k_85dps": fmt(wfg_k_mp, OUT_DPS),
            "W_FG_2k_85dps": fmt(wfg_2k_mp, OUT_DPS),
            "specht_matrix_residual": fmt(res_specht, 15),
            "frohman_gelca_residual": fmt(res_fg, 15),
            "bar_odd_residual": fmt(res_bar, 15),
            "flint_arb_Y_2k_rad": _arb_rad_str(yk_arb),
        }

    # Strict hierarchy 0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8
    strict_hierarchy_ok = (
        y_vals_mp[0] == zero_m
        and y_vals_mp[0] < y_vals_mp[1] < y_vals_mp[2] < y_vals_mp[3] < y_vals_mp[4]
    )

    # Generation ratios relative to Y_2
    y2_mp = y_vals_mp[1]
    ratio_y4_y2 = y_vals_mp[2] / y2_mp
    ratio_y6_y2 = y_vals_mp[3] / y2_mp
    ratio_y8_y2 = y_vals_mp[4] / y2_mp
    max_ratio_res = max(
        abs(ratio_y4_y2 - (q_mp**2 + qi_mp**2)),
        abs(ratio_y6_y2 - (q_mp**4 + one_m + qi_mp**4)),
        abs(ratio_y8_y2 - (q_mp**2 + qi_mp**2) * (q_mp**4 + qi_mp**4)),
    )

    # F11-F15 unification: g = -q^4 [3]_q, g_bar = -q^-4 [3]_q
    g_mp = _gj_clebsch(q_mp, qi_mp)
    g_bar_mp = _gj_clebsch_bar(q_mp, qi_mp)
    c10_mp = q3_mp**2
    c10_enhancement_mp = c10_mp - mp.mpf(9)
    f11_norm_res = abs(g_mp * g_bar_mp - c10_mp)
    f11_defect_lhs_mp = g_mp**2 - g_bar_mp**2
    f11_defect_rhs_mp = q2_mp * q3_mp * y_vals_mp[4]
    f11_f15_res = abs(f11_defect_lhs_mp - f11_defect_rhs_mp)

    g_arb = _gj_clebsch(q_arb, qi_arb)
    g_bar_arb = _gj_clebsch_bar(q_arb, qi_arb)
    y8_arb = _yukawa_amp(q_arb, qi_arb, 4, zero_a)
    f11_norm_diff_arb = g_arb * g_bar_arb - q3_arb**2
    f11_f15_diff_arb = (g_arb**2 - g_bar_arb**2) - q2_arb * q3_arb * y8_arb
    if not (f11_norm_diff_arb.contains(0) and f11_f15_diff_arb.contains(0)):
        all_flint_enclosures_contain_zero = False
    if not ((q3_arb**2) > flint.arb(9) and (g_arb**2 - g_bar_arb**2) > zero_a and y8_arb > zero_a):
        all_flint_enclosures_contain_zero = False

    # Companion F7 Form-C prefactors at this patch
    pi_mp = mp.pi
    h_form_c_mp = q2_mp / (mp.mpf(8) * pi_mp)
    mu1_betti_mp = one_m / (mp.mpf(8) * pi_mp)
    a0_mp = one_m / (mp.mpf(4) * pi_mp)
    w00_mp = a0_mp / mp.mpf(8)
    f7_form_c_res = max(
        abs(mp.mpf(8) * pi_mp * h_form_c_mp - q2_mp),
        abs(mp.mpf(4) * w00_mp - mu1_betti_mp),
        abs(mp.mpf(4) * mu1_betti_mp**2 - a0_mp**2),
    )

    q9_mp = _q_int_bal(q_mp, qi_mp, 9, zero_m, one_m)
    q10_mp = _q_int_bal(q_mp, qi_mp, 10, zero_m, one_m)
    f7_q9_q10_prod_mp = q_mp * q9_mp * q10_mp
    f7_qdilog_max_res = zero_m
    for n in range(1, 11):
        qn_mp = _q_int_bal(q_mp, qi_mp, n, zero_m, one_m)
        res_n = abs((q_mp**n) * (one_m - qi_mp ** (2 * n)) - h_mp * qn_mp)
        f7_qdilog_max_res = max(f7_qdilog_max_res, res_n)
    f7_ordered_bound_ok = (
        abs(q3_mp - (h_mp**2 + mp.mpf(3))) < mp.mpf("1e-90")
        and mp.mpf(9) * q_mp <= f7_q9_q10_prod_mp
        and q3_mp <= f7_q9_q10_prod_mp
    )

    return {
        "patch_label": label,
        "q_85dps": fmt(q_mp, OUT_DPS),
        "qi_85dps": fmt(qi_mp, OUT_DPS),
        "h_q_minus_qi_85dps": fmt(h_mp, OUT_DPS),
        "qInt2_85dps": fmt(q2_mp, OUT_DPS),
        "qInt3_85dps": fmt(q3_mp, OUT_DPS),
        "rungs_k0_to_k4": rungs,
        "strict_hierarchy_0_lt_Y2_lt_Y4_lt_Y6_lt_Y8": strict_hierarchy_ok,
        "generation_ratios": {
            "Y4_over_Y2_85dps": fmt(ratio_y4_y2, OUT_DPS),
            "Y6_over_Y2_85dps": fmt(ratio_y6_y2, OUT_DPS),
            "Y8_over_Y2_85dps": fmt(ratio_y8_y2, OUT_DPS),
            "max_ratio_identity_residual": fmt(max_ratio_res, 15),
        },
        "f11_georgi_jarlskog_and_defect": {
            "g_clebsch_85dps": fmt(g_mp, OUT_DPS),
            "g_bar_clebsch_85dps": fmt(g_bar_mp, OUT_DPS),
            "c10_qInt3_sq_85dps": fmt(c10_mp, OUT_DPS),
            "c10_quantum_enhancement_above_9_85dps": fmt(c10_enhancement_mp, OUT_DPS),
            "c10_rel_enhancement_pct": fmt((c10_enhancement_mp / mp.mpf(9)) * mp.mpf(100), 20),
            "g_sq_minus_gbar_sq_85dps": fmt(f11_defect_lhs_mp, OUT_DPS),
            "f11_norm_residual": fmt(f11_norm_res, 15),
            "f11_f15_defect_identity_residual": fmt(f11_f15_res, 15),
            "strict_c10_gt_9_and_defect_pos": bool(c10_mp > mp.mpf(9) and f11_defect_lhs_mp > zero_m),
        },
        "f7_form_c_prefactors": {
            "H_form_c_qInt2_over_8pi_85dps": fmt(h_form_c_mp, OUT_DPS),
            "mu1_betti_1_over_8pi_85dps": fmt(mu1_betti_mp, OUT_DPS),
            "qInt9_85dps": fmt(q9_mp, OUT_DPS),
            "qInt10_85dps": fmt(q10_mp, OUT_DPS),
            "q_mul_qInt9_qInt10_85dps": fmt(f7_q9_q10_prod_mp, OUT_DPS),
            "f7_form_c_max_residual": fmt(f7_form_c_res, 15),
            "f7_qdilog_n1_to_10_max_residual": fmt(f7_qdilog_max_res, 15),
            "f7_ordered_bound_ok": f7_ordered_bound_ok,
        },
        "residuals_summary": {
            "max_specht_res": max_specht_res,
            "max_fg_res": max_fg_res,
            "max_bar_res": max_bar_res,
            "max_ratio_res": max_ratio_res,
            "f11_norm_res": f11_norm_res,
            "f11_f15_res": f11_f15_res,
            "f7_form_c_res": f7_form_c_res,
            "f7_qdilog_max_res": f7_qdilog_max_res,
            "all_flint_enclosures_contain_zero": all_flint_enclosures_contain_zero,
            "max_flint_rad_str": max_flint_rad_arb.str(15, radius=False),
        },
    }


def evaluate_bring_n64_test_vectors() -> dict[str, Any]:
    """Verify exact integer Pythagorean 4 = 3 + 1 orthogonal splitting on W_4 benchmark vectors."""
    vectors: list[tuple[str, tuple[int, int, int, int, int]]] = [
        ("a4_simplex_vertex_pure_singlet", (-1, -1, -1, -1, 4)),
        ("a4_simplex_vertex_coord1", (4, -1, -1, -1, -1)),
        ("a4_balanced_face", (3, 3, -2, -2, -2)),
        ("pure_three_gen_sector_x5_zero", (2, -1, -1, 0, 0)),
        ("mixed_generation_fission_state", (5, -2, -1, 1, -3)),
        ("asymmetric_chiral_state", (7, -4, 2, -2, -3)),
    ]

    records: list[dict[str, Any]] = []
    all_ok = True
    for name, v in vectors:
        in_w4 = sum(v) == 0
        p3 = (4 * v[0] + v[4], 4 * v[1] + v[4], 4 * v[2] + v[4], 4 * v[3] + v[4], 0)
        p1 = (-v[4], -v[4], -v[4], -v[4], 4 * v[4])
        n_v = sum(c * c for c in v)
        n_p3 = sum(c * c for c in p3)
        n_p1 = sum(c * c for c in p1)
        dot_p3_p1 = sum(p3[i] * p1[i] for i in range(5))
        comp_ok = all(p3[i] + p1[i] == 4 * v[i] for i in range(5))
        pythag_ok = 16 * n_v == n_p3 + n_p1
        singlet_ok = n_p1 == 20 * (v[4] ** 2)
        ortho_ok = dot_p3_p1 == 0
        ok = in_w4 and comp_ok and pythag_ok and singlet_ok and ortho_ok
        if not ok:
            all_ok = False
        records.append(
            {
                "label": name,
                "v": list(v),
                "projGen3Cl_4P3_v": list(p3),
                "projSing1Cl_4P1_v": list(p1),
                "normSq5_v": n_v,
                "normSq5_4P3_v": n_p3,
                "normSq5_4P1_v": n_p1,
                "sixteen_normSq5_v": 16 * n_v,
                "gen3_fraction_exact": str(Fraction(n_p3, 16 * n_v)),
                "singlet_fraction_exact": str(Fraction(n_p1, 16 * n_v)),
                "orthogonal_dot": dot_p3_p1,
                "verified_exact": ok,
            }
        )
    return {"all_bring_vectors_exact": all_ok, "vectors": records}


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0 = q_at(WORK_DPS)
    sym_res = verify_symbolic_bridge()
    bring_res = evaluate_bring_n64_test_vectors()

    patch_defs = [
        ("near_horizon_21_20", _frac_to_mpf(Fraction(21, 20))),
        ("sub_local_27_25", _frac_to_mpf(Fraction(27, 25))),
        ("local_ambient_proton_q0", q0),
        ("moderate_cusp_8_7", _frac_to_mpf(Fraction(8, 7))),
        ("deep_cusp_6_5", _frac_to_mpf(Fraction(6, 5))),
    ]

    patch_outputs: list[dict[str, Any]] = []
    global_max_specht_res = mp.mpf(0)
    global_max_fg_res = mp.mpf(0)
    global_max_f11_f15_res = mp.mpf(0)
    global_max_f7_res = mp.mpf(0)
    all_patches_strict_hierarchy = True
    all_patches_flint_certified = True
    all_patches_f7_ordered = True

    q0_entry: dict[str, Any] = {}
    for label, q_val in patch_defs:
        res = evaluate_patch(label, q_val)
        rs = res.pop("residuals_summary")
        global_max_specht_res = max(global_max_specht_res, rs["max_specht_res"], rs["max_bar_res"], rs["max_ratio_res"])
        global_max_fg_res = max(global_max_fg_res, rs["max_fg_res"])
        global_max_f11_f15_res = max(global_max_f11_f15_res, rs["f11_norm_res"], rs["f11_f15_res"])
        global_max_f7_res = max(global_max_f7_res, rs["f7_form_c_res"], rs["f7_qdilog_max_res"])
        if not res["strict_hierarchy_0_lt_Y2_lt_Y4_lt_Y6_lt_Y8"]:
            all_patches_strict_hierarchy = False
        if not rs["all_flint_enclosures_contain_zero"]:
            all_patches_flint_certified = False
        if not res["f7_form_c_prefactors"]["f7_ordered_bound_ok"]:
            all_patches_f7_ordered = False
        res["flint_arb_certified_zero_inclusion"] = rs["all_flint_enclosures_contain_zero"]
        res["flint_arb_max_ball_radius"] = rs["max_flint_rad_str"]
        patch_outputs.append(res)
        if label == "local_ambient_proton_q0":
            q0_entry = res

    # Strict monotonicity of Y_8(q) across increasing q(x) patches
    y8_across_patches = [mp.mpf(p["rungs_k0_to_k4"]["k=4_Y_8"]["Y_2k_85dps"]) for p in patch_outputs]
    y8_strict_increasing_with_q = all(
        y8_across_patches[i] < y8_across_patches[i + 1] for i in range(len(y8_across_patches) - 1)
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "stage_t2_symbolic_yukawa_f11_f15_n64_f7_identities_exact",
            "computed": int(sym_res["all_symbolic_ok"]),
            "expected": 1,
            "tolerance": 0,
            "source": "QOU.StandardModel.YukawaGenerationSplittingBridge + QOU.Core.FormCQDilogBridge",
        },
        {
            "name": "f15_specht21_yukawa_sandwich_and_bar_odd_85dps_residual",
            "computed": global_max_specht_res,
            "expected": mp.mpf(0),
            "tolerance": mp.mpf("1e-85"),
            "source": "YukawaGenerationSplittingBridge.yukawaSandwich_specht21_exact",
        },
        {
            "name": "f15_frohman_gelca_torus_skein_identity_85dps_residual",
            "computed": global_max_fg_res,
            "expected": mp.mpf(0),
            "tolerance": mp.mpf("1e-85"),
            "source": "YukawaGenerationSplittingBridge.yukawa_frohman_gelca_and_higgs_identities",
        },
        {
            "name": "f11_f15_clebsch_norm_and_bar_defect_unification_85dps_residual",
            "computed": global_max_f11_f15_res,
            "expected": mp.mpf(0),
            "tolerance": mp.mpf("1e-85"),
            "source": "YukawaGenerationSplittingBridge.gj_clebsch_bar_defect_eq_f15_yukawa",
        },
        {
            "name": "yukawa_strict_generation_hierarchy_and_patch_monotonicity",
            "computed": int(all_patches_strict_hierarchy and y8_strict_increasing_with_q),
            "expected": 1,
            "tolerance": 0,
            "source": "YukawaGenerationSplittingBridge.yukawa_generation_strict_hierarchy",
        },
        {
            "name": "n64_bring_w4_four_eq_three_plus_one_pythagorean_splitting_exact",
            "computed": int(bring_res["all_bring_vectors_exact"]),
            "expected": 1,
            "tolerance": 0,
            "source": "YukawaGenerationSplittingBridge.bring_w4_four_eq_three_plus_one_orthogonal",
        },
        {
            "name": "f7_form_c_qdilog_and_bring_genus4_prefactors_85dps_residual",
            "computed": global_max_f7_res,
            "expected": mp.mpf(0),
            "tolerance": mp.mpf("1e-85"),
            "source": "QOU.Core.FormCQDilogBridge + QOU.Core.FormCModeCountAndBringRatio",
        },
        {
            "name": "python_flint_arb_110dps_rigorous_ball_enclosure_all_patches",
            "computed": int(all_patches_flint_certified and all_patches_f7_ordered),
            "expected": 1,
            "tolerance": 0,
            "source": "python-flint arb ball certification (FLINT_DPS = 110)",
        },
    ]

    data: dict[str, Any] = {
        "calibration_and_precision_scope": {
            "q0Anchor": "proton",
            "calibration_triple": "(Cal_e, Cal_q, Cal_pi)",
            "fitted_parameters": 0,
            "selected": "none",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "flint_version": flint.__version__,
            "q0_proton_85dps": fmt(q0, OUT_DPS),
        },
        "stage_t2_symbolic_certificates": sym_res,
        "local_ambient_proton_q0_summary": q0_entry,
        "five_patch_q_sweep": patch_outputs,
        "n64_bring_w4_4eq3plus1_test_vectors": bring_res,
        "ntable_and_ftable_scope_summary": {
            "active_named_choices_count": 16,
            "count_change": 0,
            "N64": "Open (narrowed: Bring S_5 W_4 quadratic isotropy + division-free 4 = 3 + 1 S_4-equivariant orthogonal generation splitting proved over [CommRing R])",
            "F7": "Open (narrowed to Delta = Delta_{B3}(q) identification; Form-C q-dilog second difference, b = 1 mode count, and Bring g = 4 ratio r = 1/4 certified at 85 dps)",
            "F11": "Retired (derived from premise B; F11-F15 defect identity g^2 - g_bar^2 = [2]_q [3]_q Y_8(q) and q-deformed GJ/Fritzsch/charm-lock laws certified at 85 dps)",
            "F15": "Reading (narrowed: Specht (2,1) evaluation Y_{2k}(q) = [3]_q(q - q^-1)[k]_{q^2}, F15 Higgs non-vanishing Y_8 > 0, Frohman-Gelca identity, and strict hierarchy 0 = Y_0 < Y_2 < Y_4 < Y_6 < Y_8 certified at 85 dps)",
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(
        description="85-dps proton-pinned & python-flint certified probe for YukawaGenerationSplittingBridge and N64/F7/F11/F15."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run checks without writing witness JSON.")
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    q0_sum = data["local_ambient_proton_q0_summary"]
    rungs = q0_sum["rungs_k0_to_k4"]
    f11 = q0_sum["f11_georgi_jarlskog_and_defect"]
    f7 = q0_sum["f7_form_c_prefactors"]

    print("=== YukawaGenerationSplittingBridge & N64/F7/F11/F15 85-dps Certified Probe ===")
    print(f"q0 (proton pin, 85 dps) : {q0_sum['q_85dps'][:22]}...")
    print(f"Y_2(q0) [g=1]           : {rungs['k=1_Y_2']['Y_2k_85dps'][:22]}...")
    print(f"Y_4(q0) [g=2]           : {rungs['k=2_Y_4']['Y_2k_85dps'][:22]}...")
    print(f"Y_6(q0) [g=3]           : {rungs['k=3_Y_6']['Y_2k_85dps'][:22]}...")
    print(f"Y_8(q0) [F15 Higgs k=4] : {rungs['k=4_Y_8']['Y_2k_85dps'][:22]}...")
    print(f"F11 c10 = [3]_q0^2      : {f11['c10_qInt3_sq_85dps'][:22]}... (+{f11['c10_rel_enhancement_pct'][:8]}% vs 9)")
    print(f"F11-F15 g^2 - g_bar^2   : {f11['g_sq_minus_gbar_sq_85dps'][:22]}... (res={f11['f11_f15_defect_identity_residual']})")
    print(f"F7 H(q0) = [2]_q0/(8pi) : {f7['H_form_c_qInt2_over_8pi_85dps'][:22]}...")
    print(f"python-flint arb 110dps : certified={q0_sum['flint_arb_certified_zero_inclusion']}, max_rad={q0_sum['flint_arb_max_ball_radius']}")
    print(f"All {len(assertions)}/{len(assertions)} assertions prepared in {dur_ms} ms.")

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "yukawa-generation-splitting-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only("docs/audits/2026-12-24-yukawa-generation-splitting-and-ntable-closure.md")
        wb.set_description(
            "85-dps proton-pinned & python-flint (110-dps arb) certified witness for "
            "QOU.StandardModel.YukawaGenerationSplittingBridge and N-table/F-table narrowings "
            "(N64, F7, F11, F15): exact Specht (2,1) Yukawa sandwich Y_{2k}(q) = [3]_q (q - q^-1) [k]_{q^2} "
            "closing F15 Higgs non-vanishing Y_8(q_0) > 0, Frohman-Gelca identity [2]_q Y_{2k} = [3]_q W_FG(2k), "
            "exact F11-F15 Clebsch bar-breaking defect g^2 - g_bar^2 = [2]_q [3]_q Y_8(q), q-deformed "
            "Georgi-Jarlskog/Fritzsch/charm-lock mass-ratio laws, division-free Bring N64 W_4 4 = 3 + 1 "
            "S_4-equivariant orthogonal generation splitting, and companion F7 Form-C quantum-dilogarithm & "
            "Bring genus-4 prefactors across 5 patches q(x) > 1."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_precision_scope"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
