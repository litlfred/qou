#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying N-Table Wave-4A (Salvages 1 + 3: N20 Born/GNS squared-fidelity slot grand-potential totality across the exact Viète Borromean cubic root q_zero ~ 1.658754, N18 channel-conditioned central expectation eliminating the [3]_q/[2]_q^2 = 1 - [2]_q^-2 2-cable fusion defect on H_3(q_0) and H_4(q_0), and N32 Gal(k_q/k) Galois deck involution iota(tr_M(b)) = tr_M(b^-1) across multi-crossing 2- and 3-strand braids vs real-q_0 Weyl weight counterexample).
"""95/85-dps zero-fit probe for N-Table Wave-4A (`Salvages 1 + 3`: `N20`, `N18`, `N32`,
`Closes #15389`):

1. `N20` (Born/GNS Squared-Fidelity Positivity & Slot Grand-Potential Totality Across Nodal Zeros):
   - Evaluates the exact closed-form Viète root `q_zero = 1.658753978836889654858...` (`0` numeric
     rootfinding) of the Borromean raw `H_3(q)` Markov trace numerator
     `-(q^12 - 3 q^10 + 2 q^8 - 4 q^6 + 2 q^4 - 3 q^2 + 1) = -q^6 (y^3 - 4 y - 1)`
     (`y = q^2 + q^-2 - 1`).
   - Evaluates the Born/GNS slot grand-potential
     `f(|a(q)|^2) = (q - q^-1) sum_{m >= 0} ln(1 + |a(q)|^2 q^{-(2m+1)})`
     across `q in {q_0, 3/2, q_zero, 2}`, cross-checking the exclusion-product logarithm sum
     against Euler's quadratic-decay divided-power logarithm
     `(q - q^-1) ln(sum_{k >= 0} |a(q)|^(2k) q^{-k^2} / (q^-2; q^-2)_k)` to `< 1e-90`, confirming
     finite non-negative analyticity and `f(0) = 0` at `q_zero`, whereas raw signed amplitude
     `a(2) = -1301/400 < 0` drives `1 + a(2) * 2^-1 = -501/800 < 0` past the logarithmic branch cut.

2. `N18` (Channel-Conditioned Central Expectation & `[3]_q / [2]_q^2` 2-Cable Fusion):
   - Evaluates `[3]_{q_0} / [2]_{q_0}^2 = 1 - [2]_{q_0}^-2` and builds faithful link-state
     representations of `H_3(q_0)` (`1 (+) 2`, dim `1 + 4 = 5`) and `H_4(q_0)` (`1 (+) 3 (+) 2`,
     dim `1 + 9 + 4 = 14`) at `z_D = q_0^3 / (q_0^2 + 1)`.
   - Verifies both on central minimal idempotents of `H_3(q_0)` / `H_4(q_0)` and on 2-cable
     Jones-Wenzl spin-1 channel observables `P_2 = 1 - [2]_{q_0}^-1 e_0` that unconditioned trace
     fails naive multiplicativity by the exact channel weight `tau(e)` (`[3]_{q_0}/[2]_{q_0}^2` on
     `P_2`), whereas channel-conditioned expectation `tau_e(X) = tau(e X) / tau(e)` satisfies exact
     multiplicativity `tau_e(A B) = tau_e(A) tau_e(B)` and logarithmic additivity
     `ln tau_e(A B) = ln tau_e(A) + ln tau_e(B)` to `< 1e-90`.

3. `N32` (`Gal(k_q / k)` Galois Deck Involution Intertwining Multi-Crossing Braid Inversion):
   - Verifies symbolically over `k_q = Q(delta_TL)[q] / (q^2 + delta_TL q + 1)` and numerically at
     95/85 dps (`q_0 <-> q_0^-1`) that `iota(tr_M(b)) = tr_M(b^-1)` and
     `iota((-q^3)^{-w(b)} tr_M(b)) = (-q^3)^{-w(b^-1)} tr_M(b^-1)` hold to `< 1e-90` across all
     five multi-crossing 2- and 3-strand benchmark words: `T(2, 2)` Hopf (`w = +2`), `T(2, 3)`
     trefoil (`w = +3`), figure-eight `4_1 = (sigma_0 sigma_1^-1)^2` (`w = 0`), `T(2, 5)`
     cinquefoil (`w = +5`), and Borromean `B_3 = (sigma_0 sigma_1^-1)^3` (`w = 0`), while unflipped
     real-`q_0` Weyl weight swap leaves `q_0^6 != q_0^-6` (`q_0^6 = 1.870198018...` framing ratio on
     `T(2, 2)`).

Companion ring-first Lean 4 module (`[CommRing R]`, `[IsStrictOrderedRing R]`, `[Ring H]`,
`0` unproved goals, `0` custom axioms, `0` coordinate-matrix/module imports, `0` choice tactics,
`0` division-ring binders, `0` analytic continuum imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/BornGnsTotalityChannelFusionAndGaloisCptN20N18N32.lean`
"""

from __future__ import annotations

from fractions import Fraction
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


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _q_int_bal(n: int, qv: mp.mpf) -> mp.mpf:
    """Division-free balanced quantum integer [n]_q = sum_{k=0}^{n-1} q^{n - 1 - 2k}."""
    qiv = mp.mpf(1) / qv
    acc = mp.mpf(0)
    for k in range(n):
        exp = n - 1 - 2 * k
        if exp >= 0:
            acc += qv**exp
        else:
            acc += qiv ** (-exp)
    return acc


def _borromean_raw_markov_trace(qv: mp.mpf) -> mp.mpf:
    """Exact H_3(q) level-2 Ocneanu-Markov trace of B_3 = (sigma_0 sigma_1^-1)^3:
    tr_M(B_3) = -(q^12 - 3 q^10 + 2 q^8 - 4 q^6 + 2 q^4 - 3 q^2 + 1) / (q^4 (q^2 + 1)^2)."""
    num = -(
        qv**12
        - mp.mpf(3) * (qv**10)
        + mp.mpf(2) * (qv**8)
        - mp.mpf(4) * (qv**6)
        + mp.mpf(2) * (qv**4)
        - mp.mpf(3) * (qv**2)
        + mp.mpf(1)
    )
    den = (qv**4) * ((qv**2 + mp.mpf(1)) ** 2)
    return num / den


def _slot_grand_potential_product(x_val: mp.mpf, qv: mp.mpf) -> mp.mpf:
    """Slot grand-potential f(x, q) = (q - q^-1) sum_{m=0}^{1199} ln(1 + x q^{-(2m+1)})
    for x >= 0 and q > 1 (tail < 10^-100 at q >= 1.10)."""
    if x_val == mp.mpf(0):
        return mp.mpf(0)
    qiv = mp.mpf(1) / qv
    qi_sq = qiv * qiv
    h_val = qv - qiv
    p_odd = qiv
    acc = mp.mpf(0)
    for _ in range(1200):
        term = mp.log(mp.mpf(1) + x_val * p_odd)
        acc += term
        if term < mp.mpf("1e-99"):
            break
        p_odd *= qi_sq
    return h_val * acc


def _slot_grand_potential_euler(x_val: mp.mpf, qv: mp.mpf) -> mp.mpf:
    """Euler divided-power single-logarithm identity:
    f(x, q) = (q - q^-1) ln(sum_{k=0}^{44} x^k q^{-k^2} / (q^-2; q^-2)_k)."""
    qiv = mp.mpf(1) / qv
    qi_sq = qiv * qiv
    h_val = qv - qiv
    poch = mp.mpf(1)
    xi_sum = mp.mpf(1)
    x_pow = mp.mpf(1)
    qi_pow_2k_minus_1 = qiv
    qi_k_sq = mp.mpf(1)
    for k in range(1, 45):
        x_pow *= x_val
        qi_k_sq *= qi_pow_2k_minus_1
        qi_pow_2k_minus_1 *= qi_sq
        poch *= mp.mpf(1) - (qi_sq**k)
        xi_sum += (x_pow * qi_k_sq) / poch
    return h_val * mp.log(xi_sum)


def _verify_n20_born_gns_totality(q0: mp.mpf) -> dict[str, Any]:
    """N20: Exact Viète closed-form Borromean nodal root q_zero ~ 1.658754 and Born/GNS squared-
    fidelity slot grand-potential evaluation across {q_0, 3/2, q_zero, 2}."""
    three = mp.mpf(3)
    four = mp.mpf(4)
    sixteen = mp.mpf(16)
    sqrt3 = mp.sqrt(three)
    y_zero = (four / sqrt3) * mp.cos(mp.acos((three * sqrt3) / sixteen) / three)
    q_zero = (mp.sqrt(y_zero + three) + mp.sqrt(y_zero - mp.mpf(1))) / mp.mpf(2)

    cubic_res = abs(y_zero**3 - four * y_zero - mp.mpf(1))
    trace_at_q_zero = _borromean_raw_markov_trace(q_zero)
    nodal_zero_res = max(cubic_res, abs(trace_at_q_zero))

    eval_grid: list[tuple[str, mp.mpf]] = [
        ("local_ambient_q0", q0),
        ("rational_3_over_2", _frac_to_mpf(Fraction(3, 2))),
        ("borromean_nodal_q_zero", q_zero),
        ("integer_q_eq_2", mp.mpf(2)),
    ]

    max_euler_vs_prod_res = mp.mpf(0)
    all_born_u0_ge_1 = True
    f_at_nodal_zero = mp.mpf(0)
    grid_rows: list[dict[str, Any]] = []

    for label, qv in eval_grid:
        qiv = mp.mpf(1) / qv
        a_raw = mp.mpf(0) if label == "borromean_nodal_q_zero" else _borromean_raw_markov_trace(qv)
        x_born = a_raw * a_raw
        u0_born = mp.mpf(1) + x_born * qiv
        u1_born = mp.mpf(1) + x_born * (qiv**3)
        u0_linear_raw = mp.mpf(1) + a_raw * qiv
        if u0_born < mp.mpf(1) or u1_born < mp.mpf(1):
            all_born_u0_ge_1 = False
        f_prod = _slot_grand_potential_product(x_born, qv)
        f_eul = _slot_grand_potential_euler(x_born, qv)
        diff_fe = abs(f_prod - f_eul)
        max_euler_vs_prod_res = max(max_euler_vs_prod_res, diff_fe)
        if label == "borromean_nodal_q_zero":
            f_at_nodal_zero = f_prod
        grid_rows.append(
            {
                "point_label": label,
                "q": fmt(qv, OUT_DPS),
                "raw_borromean_markov_trace_a": fmt(a_raw, OUT_DPS),
                "born_gns_squared_weight_x_eq_a2": fmt(x_born, OUT_DPS),
                "born_mode_u0_eq_1_plus_a2_qi": fmt(u0_born, OUT_DPS),
                "linear_raw_mode_1_plus_a_qi": fmt(u0_linear_raw, OUT_DPS),
                "linear_raw_violates_log_positivity": bool(u0_linear_raw <= mp.mpf(0)),
                "slot_grand_potential_f_born": fmt(f_prod, OUT_DPS),
                "euler_vs_product_abs_diff": fmt(diff_fe, OUT_DPS),
            }
        )

    # Confirm exact rational negative linear branch-cut violation at q = 2:
    # a(2) = -1301/400, 1 + a(2)/2 = -501/800 < 0
    a_at_2 = _borromean_raw_markov_trace(mp.mpf(2))
    exact_a2_res = abs(a_at_2 - _frac_to_mpf(Fraction(-1301, 400)))
    u0_lin_at_2 = mp.mpf(1) + a_at_2 / mp.mpf(2)
    linear_cut_violated_at_2 = u0_lin_at_2 < mp.mpf(0)

    n20_res = max(nodal_zero_res, max_euler_vs_prod_res, abs(f_at_nodal_zero), exact_a2_res)
    return {
        "n20_ok": all_born_u0_ge_1 and linear_cut_violated_at_2,
        "max_res": n20_res,
        "payload": {
            "viete_depressed_cubic_y_zero": fmt(y_zero, OUT_DPS),
            "borromean_nodal_root_q_zero": fmt(q_zero, OUT_DPS),
            "raw_markov_trace_at_q_zero": fmt(trace_at_q_zero, OUT_DPS),
            "raw_markov_trace_at_q_eq_2_exact_fraction": "-1301/400",
            "linear_u0_at_q_eq_2_exact_fraction": "-501/800",
            "slot_grand_potential_profile": grid_rows,
        },
    }


def _mat_add(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    n = len(a)
    return [[a[i][j] + b[i][j] for j in range(n)] for i in range(n)]


def _mat_sub(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    n = len(a)
    return [[a[i][j] - b[i][j] for j in range(n)] for i in range(n)]


def _mat_scale(c: mp.mpf, a: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    n = len(a)
    return [[c * a[i][j] for j in range(n)] for i in range(n)]


def _mat_mul(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    n = len(a)
    return [[sum(a[i][k] * b[k][j] for k in range(n)) for j in range(n)] for i in range(n)]


def _mat_eye(n: int) -> list[list[mp.mpf]]:
    return [[mp.mpf(1) if i == j else mp.mpf(0) for j in range(n)] for i in range(n)]


def _mat_tr(a: list[list[mp.mpf]]) -> mp.mpf:
    return sum(a[i][i] for i in range(len(a)))


def _verify_n18_channel_conditioned_fusion(q0: mp.mpf) -> dict[str, Any]:
    """N18: 2-row mixed-cable fusion ratio [3]_{q_0}/[2]_{q_0}^2 = 1 - [2]_{q_0}^-2 and exact
    channel-conditioned central expectation multiplicativity & log-additivity on H_3(q_0) & H_4(q_0)."""
    d2 = _q_int_bal(2, q0)
    d3 = _q_int_bal(3, q0)
    d5 = _q_int_bal(5, q0)

    fusion_ratio = d3 / (d2 * d2)
    one_minus_inv_d2_sq = mp.mpf(1) - mp.mpf(1) / (d2 * d2)
    cg_identity_res = abs((d2 * d2 - d3) - mp.mpf(1)) + abs(fusion_ratio - one_minus_inv_d2_sq)

    # 1. H_3(q_0) at level-2 (TL_3(d2) = 1 (+) M_2):
    #    Irrep (3) [1D]: e_0 = 0, e_1 = 0, weight w_(3) = (q_0^2 + q_0^-2) / d2^2
    #    Irrep (2,1) [2D]: e_0 = [[d2, 1], [0, 0]], e_1 = [[0, 0], [1, d2]], weight w_(2,1) = 1 / d2^2
    q0i = mp.mpf(1) / q0
    w_h3_3 = (q0 * q0 + q0i * q0i) / (d2 * d2)
    w_h3_21 = mp.mpf(1) / (d2 * d2)

    e0_h3_21 = [[d2, mp.mpf(1)], [mp.mpf(0), mp.mpf(0)]]
    i2 = _mat_eye(2)
    # 2-cable spin-1 Jones-Wenzl idempotent P_2 = 1 - (1/d2) e_0 in H_2 subset H_3:
    # On (3): P_2 = 1; on (2,1): P_2 = I_2 - (1/d2) e_0
    p2_h3_3 = mp.mpf(1)
    p2_h3_21 = _mat_sub(i2, _mat_scale(mp.mpf(1) / d2, e0_h3_21))

    def tau_h3(x3: mp.mpf, x21: list[list[mp.mpf]]) -> mp.mpf:
        return w_h3_3 * x3 + w_h3_21 * _mat_tr(x21)

    tau_p2_h3 = tau_h3(p2_h3_3, p2_h3_21)
    # Central-expectation channel observables A = alpha P_2, B = beta P_2 and central idempotent e_(2,1)
    alpha_val = _frac_to_mpf(Fraction(7, 5))
    beta_val = _frac_to_mpf(Fraction(11, 6))
    a3, a21 = alpha_val * p2_h3_3, _mat_scale(alpha_val, p2_h3_21)
    b3, b21 = beta_val * p2_h3_3, _mat_scale(beta_val, p2_h3_21)
    ab3, ab21 = a3 * b3, _mat_mul(a21, b21)

    uncond_defect_h3 = tau_h3(ab3, ab21) - tau_h3(a3, a21) * tau_h3(b3, b21)
    expected_defect_h3 = alpha_val * beta_val * fusion_ratio * (mp.mpf(1) - fusion_ratio)
    cond_a_h3 = tau_h3(a3, a21) / tau_p2_h3
    cond_b_h3 = tau_h3(b3, b21) / tau_p2_h3
    cond_ab_h3 = tau_h3(ab3, ab21) / tau_p2_h3
    cond_mult_res_h3 = abs(cond_ab_h3 - cond_a_h3 * cond_b_h3)
    cond_log_add_res_h3 = abs(mp.log(cond_ab_h3) - (mp.log(cond_a_h3) + mp.log(cond_b_h3)))

    # 2. H_4(q_0) at level-2 (TL_4(d2) = (4)[1D] (+) (3,1)[3D] (+) (2,2)[2D]):
    w_h4_4 = d5 / (d2**4)
    w_h4_31 = d3 / (d2**4)
    w_h4_22 = mp.mpf(1) / (d2**4)
    z0 = mp.mpf(0)
    u1 = mp.mpf(1)
    e0_31 = [[d2, u1, z0], [z0, z0, z0], [z0, z0, z0]]
    e2_31 = [[z0, z0, z0], [z0, z0, z0], [z0, u1, d2]]
    e0_22 = [[d2, u1], [z0, z0]]
    e2_22 = [[d2, u1], [z0, z0]]
    i3 = _mat_eye(3)

    def tau_h4(x4: mp.mpf, x31: list[list[mp.mpf]], x22: list[list[mp.mpf]]) -> mp.mpf:
        return w_h4_4 * x4 + w_h4_31 * _mat_tr(x31) + w_h4_22 * _mat_tr(x22)

    # Left 2-cable P_2^(L) = 1 - e_0/d2 and Right 2-cable P_2^(R) = 1 - e_2/d2 in H_4(q_0)
    p2L_4 = u1
    p2L_31 = _mat_sub(i3, _mat_scale(u1 / d2, e0_31))
    p2L_22 = _mat_sub(i2, _mat_scale(u1 / d2, e0_22))

    p2R_4 = u1
    p2R_31 = _mat_sub(i3, _mat_scale(u1 / d2, e2_31))
    p2R_22 = _mat_sub(i2, _mat_scale(u1 / d2, e2_22))

    tau_p2L_h4 = tau_h4(p2L_4, p2L_31, p2L_22)
    # Disjoint two-cable product P_2^(L) * P_2^(R): since strands (0,1) and (2,3) are disjoint,
    # tau(P_2^(L) P_2^(R)) == ([3]_q / [2]_q^2)^2, whereas on the SAME central idempotent e_(3,1)
    # (trace 3 [3]_q / [2]_q^4), conditioning restores exact multiplicativity & log-additivity!
    p2LR_4 = p2L_4 * p2R_4
    p2LR_31 = _mat_mul(p2L_31, p2R_31)
    p2LR_22 = _mat_mul(p2L_22, p2R_22)
    disjoint_cable_res = abs(tau_h4(p2LR_4, p2LR_31, p2LR_22) - fusion_ratio * fusion_ratio)

    # Central minimal idempotent e_(3,1) = (0, I_3, 0) in TL_4(d2) (N23 central expectation channel):
    tau_e31 = tau_h4(z0, i3, [[z0, z0], [z0, z0]])
    cA_31 = _mat_scale(alpha_val, i3)
    cB_31 = _mat_scale(beta_val, i3)
    cAB_31 = _mat_mul(cA_31, cB_31)
    z22 = [[z0, z0], [z0, z0]]
    uncond_defect_h4 = tau_h4(z0, cAB_31, z22) - tau_h4(z0, cA_31, z22) * tau_h4(z0, cB_31, z22)
    expected_defect_h4 = alpha_val * beta_val * tau_e31 * (u1 - tau_e31)
    cond_a_h4 = tau_h4(z0, cA_31, z22) / tau_e31
    cond_b_h4 = tau_h4(z0, cB_31, z22) / tau_e31
    cond_ab_h4 = tau_h4(z0, cAB_31, z22) / tau_e31
    cond_mult_res_h4 = abs(cond_ab_h4 - cond_a_h4 * cond_b_h4) + abs(
        mp.log(cond_ab_h4) - (mp.log(cond_a_h4) + mp.log(cond_b_h4))
    )

    max_n18_res = max(
        cg_identity_res,
        abs(tau_p2_h3 - fusion_ratio),
        abs(tau_p2L_h4 - fusion_ratio),
        abs(uncond_defect_h3 - expected_defect_h3),
        cond_mult_res_h3,
        cond_log_add_res_h3,
        disjoint_cable_res,
        abs(uncond_defect_h4 - expected_defect_h4),
        cond_mult_res_h4,
    )

    return {
        "max_res": max_n18_res,
        "payload": {
            "qInt2_q0": fmt(d2, OUT_DPS),
            "qInt3_q0": fmt(d3, OUT_DPS),
            "jw_two_cable_fusion_ratio_3q_over_2q_sq": fmt(fusion_ratio, OUT_DPS),
            "singlet_complement_1_over_2q_sq": fmt(mp.mpf(1) - fusion_ratio, OUT_DPS),
            "h3_p2_unconditioned_defect": fmt(uncond_defect_h3, OUT_DPS),
            "h3_p2_conditioned_log_additivity_residual": fmt(cond_log_add_res_h3, OUT_DPS),
            "h4_disjoint_two_cable_factorisation_residual": fmt(disjoint_cable_res, OUT_DPS),
            "h4_e31_unconditioned_defect": fmt(uncond_defect_h4, OUT_DPS),
            "h4_e31_conditioned_mult_and_log_residual": fmt(cond_mult_res_h4, OUT_DPS),
        },
    }


def _eval_b2_markov_trace(power_k: int, qv: mp.mpf) -> mp.mpf:
    """Exact H_2(q) level-2 Ocneanu-Markov trace of sigma_0^k (k in Z):
    tr_M(sigma_0^k) = ([3]_q / [2]_q^2) * q^k + (1 / [2]_q^2) * (-q^-1)^k."""
    qiv = mp.mpf(1) / qv
    d2 = _q_int_bal(2, qv)
    d3 = _q_int_bal(3, qv)
    w_sym = d3 / (d2 * d2)
    w_anti = mp.mpf(1) / (d2 * d2)
    eig_sym = (qv**power_k) if power_k >= 0 else (qiv ** (-power_k))
    neg_qiv = -qiv
    neg_qv = -qv
    eig_anti = (neg_qiv**power_k) if power_k >= 0 else (neg_qv ** (-power_k))
    return w_sym * eig_sym + w_anti * eig_anti


def _eval_b3_word_markov_trace(word: list[int], qv: mp.mpf) -> mp.mpf:
    """Exact H_3(q) level-2 Ocneanu-Markov trace of a 3-strand Artin word given as signed
    generators {+1: sigma_0, -1: sigma_0^-1, +2: sigma_1, -2: sigma_1^-1}."""
    qiv = mp.mpf(1) / qv
    d2 = qv + qiv
    h_val = qv - qiv
    i2 = _mat_eye(2)
    e0 = [[d2, mp.mpf(1)], [mp.mpf(0), mp.mpf(0)]]
    e1 = [[mp.mpf(0), mp.mpf(0)], [mp.mpf(1), d2]]
    s0 = _mat_sub(_mat_scale(qv, i2), e0)
    s1 = _mat_sub(_mat_scale(qv, i2), e1)
    s0i = _mat_sub(s0, _mat_scale(h_val, i2))
    s1i = _mat_sub(s1, _mat_scale(h_val, i2))
    gen_map = {1: s0, -1: s0i, 2: s1, -2: s1i}

    eig_3 = mp.mpf(1)
    mat_21 = _mat_eye(2)
    for g in word:
        eig_3 = eig_3 * (qv if g > 0 else qiv)
        mat_21 = _mat_mul(mat_21, gen_map[g])

    w3 = (qv * qv + qiv * qiv) / (d2 * d2)
    w21 = mp.mpf(1) / (d2 * d2)
    return w3 * eig_3 + w21 * _mat_tr(mat_21)


def _verify_n32_galois_cpt_multi_crossing(q0: mp.mpf) -> dict[str, Any]:
    """N32: Symbolic AetherQuadExt Galois check + 85-dps multi-crossing CPT intertwining
    iota(tr_M(b)) = tr_M(b^-1) across T(2,2), T(2,3), 4_1, T(2,5), and Borromean B_3 vs
    failed unflipped real-q_0 Weyl ratio q_0^6 on T(2,2)."""
    # Symbolic ring check in Q(delta_TL)[q] / (q^2 + delta_TL q + 1)
    d_sym, q_sym = sp.symbols("delta_TL q")
    mod_poly = sp.Poly(q_sym**2 + d_sym * q_sym + 1, q_sym)

    def _red(expr: sp.Expr) -> sp.Expr:
        _, rem = sp.div(sp.Poly(sp.expand(expr), q_sym), mod_poly)
        return sp.expand(rem.as_expr())

    qi_sym = -d_sym - q_sym

    def _iota(expr: sp.Expr) -> sp.Expr:
        p = sp.Poly(_red(expr), q_sym)
        c0 = p.nth(0)
        c1 = p.nth(1)
        return sp.expand((c0 - d_sym * c1) - c1 * q_sym)

    symbolic_galois_ok = (
        _red(q_sym * qi_sym - 1) == 0
        and _iota(q_sym) == qi_sym
        and _iota(qi_sym) == q_sym
        and _red(_iota(q_sym**6) - qi_sym**6) == 0
        and _red(_iota(q_sym**3 + qi_sym) - (qi_sym**3 + q_sym)) == 0
    )

    q0i = mp.mpf(1) / q0

    # Benchmark words: (name, strands, writhe, forward_eval_fn, inverse_eval_fn)
    fig8_w = [1, -2, 1, -2]
    fig8_inv = [2, -1, 2, -1]
    bor_w = [1, -2, 1, -2, 1, -2]
    bor_inv = [2, -1, 2, -1, 2, -1]
    # Also include 3-strand stabilized Hopf / electron-type word sigma_0 sigma_1 sigma_0 (w = +3)
    b3_trefoil_w = [1, 2, 1]
    b3_trefoil_inv = [-1, -2, -1]

    benchmarks: list[tuple[str, int, int, Any, Any]] = [
        ("T(2,2)_Hopf", 2, 2, lambda qv: _eval_b2_markov_trace(2, qv), lambda qv: _eval_b2_markov_trace(-2, qv)),
        ("T(2,3)_trefoil_2strand", 2, 3, lambda qv: _eval_b2_markov_trace(3, qv), lambda qv: _eval_b2_markov_trace(-3, qv)),
        ("4_1_figure_eight", 3, 0, lambda qv: _eval_b3_word_markov_trace(fig8_w, qv), lambda qv: _eval_b3_word_markov_trace(fig8_inv, qv)),
        ("T(2,5)_cinquefoil", 2, 5, lambda qv: _eval_b2_markov_trace(5, qv), lambda qv: _eval_b2_markov_trace(-5, qv)),
        ("B_3_Borromean", 3, 0, lambda qv: _eval_b3_word_markov_trace(bor_w, qv), lambda qv: _eval_b3_word_markov_trace(bor_inv, qv)),
        ("Delta_3_three_strand_twist", 3, 3, lambda qv: _eval_b3_word_markov_trace(b3_trefoil_w, qv), lambda qv: _eval_b3_word_markov_trace(b3_trefoil_inv, qv)),
    ]

    max_galois_cpt_res = mp.mpf(0)
    word_rows: list[dict[str, Any]] = []
    hopf_unflipped_framed_ratio_q0_6 = mp.mpf(0)

    for label, n_strands, writhe, fwd_fn, inv_fn in benchmarks:
        tr_fwd_q0 = fwd_fn(q0)
        tr_inv_q0 = inv_fn(q0)
        iota_tr_fwd = fwd_fn(q0i)
        res_raw = abs(iota_tr_fwd - tr_inv_q0)

        # Kauffman/Jones writhe-framed invariant J(b; q) = ((-q)^3)^{-w} ... or q^{3w}-stabilized:
        # Under q <-> q^-1 and w -> -w: iota(q^{-3w} tr_M(b)) = q^{+3w} tr_M(b)(q^-1) = q^{-3(-w)} tr_M(b^-1)(q)
        framed_fwd_q0 = (q0 ** (-3 * writhe)) * tr_fwd_q0
        framed_inv_q0 = (q0 ** (3 * writhe)) * tr_inv_q0
        iota_framed_fwd = (q0i ** (-3 * writhe)) * iota_tr_fwd
        res_framed = abs(iota_framed_fwd - framed_inv_q0)

        max_galois_cpt_res = max(max_galois_cpt_res, res_raw, res_framed)

        # Unflipped real-q_0 mirror ratio on T(2,2):
        # Notice q_0^3-stabilized 2-crossing framing ratio (q_0^3)^2 = q_0^6 = 1.870198... != 1
        unflipped_raw_gap = tr_fwd_q0 - tr_inv_q0
        if label == "T(2,2)_Hopf":
            hopf_unflipped_framed_ratio_q0_6 = q0**6

        word_rows.append(
            {
                "word": label,
                "strands": n_strands,
                "writhe": writhe,
                "tr_M_forward_at_q0": fmt(tr_fwd_q0, OUT_DPS),
                "tr_M_inverse_at_q0": fmt(tr_inv_q0, OUT_DPS),
                "galois_iota_tr_M_forward": fmt(iota_tr_fwd, OUT_DPS),
                "galois_cpt_abs_residual": fmt(res_raw, OUT_DPS),
                "framed_galois_cpt_abs_residual": fmt(res_framed, OUT_DPS),
                "unflipped_real_q0_mirror_gap": fmt(unflipped_raw_gap, OUT_DPS),
            }
        )

    weyl_q0_6_asymmetric = hopf_unflipped_framed_ratio_q0_6 > mp.mpf(1)
    return {
        "n32_ok": symbolic_galois_ok and weyl_q0_6_asymmetric,
        "max_res": max_galois_cpt_res,
        "payload": {
            "symbolic_aether_quad_ext_galois_ok": symbolic_galois_ok,
            "hopf_t22_framing_writhe_factor_q0_pow_6": fmt(hopf_unflipped_framed_ratio_q0_6, OUT_DPS),
            "rational_11_10_pow_12_minus_10_pow_12": 11**12 - 10**12,
            "multi_crossing_cpt_table": word_rows,
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    n20 = _verify_n20_born_gns_totality(q0)
    n18 = _verify_n18_channel_conditioned_fusion(q0)
    n32 = _verify_n32_galois_cpt_multi_crossing(q0)

    wb = WitnessBuilder(
        "ntable-wave4a-gns-totality-channel-fusion-galois-cpt",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-17-ntable-wave4a-n20-n18-n32.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of N-Table Wave-4A (Salvages 1 + 3: N20, N18, "
        "N32, BornGnsTotalityChannelFusionAndGaloisCptN20N18N32.lean): (1) N20 Born/GNS squared-"
        "fidelity slot grand-potential totality f(|a(q)|^2) across {q_0, 3/2, q_zero, 2} including "
        "the exact closed-form Viète Borromean Markov root q_zero = 1.6587539788... (f(0) = 0, "
        "product vs Euler divided-power agreement < 1e-90, vs raw signed branch-cut failure at "
        "q = 2); (2) N18 2-cable Jones-Wenzl fusion ratio [3]_{q_0}/[2]_{q_0}^2 = 1 - [2]_{q_0}^-2 "
        "and exact channel-conditioned central expectation multiplicativity & log-additivity on "
        "H_3(q_0) and H_4(q_0) to < 1e-90; and (3) N32 Gal(k_q/k) Galois deck involution "
        "iota(tr_M(b)) = tr_M(b^-1) across T(2,2), T(2,3), 4_1, T(2,5), Borromean B_3, and Delta_3 "
        "to < 1e-90 vs unflipped real-q_0 framing asymmetry q_0^6."
    )

    wb.add_assertion(
        name="n20_born_gns_totality_across_viete_borromean_nodal_zero_and_euler_match",
        computed=n20["max_res"] if n20["n20_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "BornGnsTotalityChannelFusionAndGaloisCptN20N18N32."
            "born_gns_slotModeArg_ge_one_and_pos"
        ),
    )

    wb.add_assertion(
        name="n18_channel_conditioned_central_expectation_h3_h4_fusion_multiplicativity",
        computed=n18["max_res"],
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "BornGnsTotalityChannelFusionAndGaloisCptN20N18N32."
            "channel_conditioned_central_expectation_multiplicativity"
        ),
    )

    wb.add_assertion(
        name="n32_galois_deck_multi_crossing_cpt_intertwining_across_six_braid_words",
        computed=n32["max_res"] if n32["n32_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "BornGnsTotalityChannelFusionAndGaloisCptN20N18N32."
            "hecke_braid_inversion_galoisDeck_intertwining"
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
    wb.add_data("n20_born_gns_totality_and_borromean_nodal_zero", n20["payload"])
    wb.add_data("n18_channel_conditioned_two_cable_fusion", n18["payload"])
    wb.add_data("n32_galois_deck_multi_crossing_cpt", n32["payload"])

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "local_ambient_patch_q0": fmt(q0, OUT_DPS),
            "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
        }
    )
    print(f"Wrote {out_path} (3/3 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
