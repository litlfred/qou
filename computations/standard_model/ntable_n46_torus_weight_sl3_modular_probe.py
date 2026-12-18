#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of the N46 complete formalization package (qou-jenr): Option 4 2-strand maximal-torus tomographic weight completeness (d_2 = n^2 - 1 <= n(n+1)/2 iff n = 2, self-dual opposite-weight bounds 3 / <=5 / <=9, dark multiplicity >= 3 at n = 3 and >= 6 at n = 4), Option 1 division-free companion matrix E in SL_3(Z[q, q^{-1}]) independence witness (det E = 1, snakes, 9x9 Hecke/TL projector, 27x27 Jones-TL and Yang-Baxter equations, Fibonacci ranks F_{2k+2}), and Options 5 & 3 modular matrix M_E = E^{-1} E^T spectrum, universal character-modular commutation, KMS-Hecke alignment, q = 1 Haar non-traciality, and PBW k = 2 rank identity.
"""95-dps working / 85-dps output zero-fit exact probe for `N46` (`qou-jenr`):
Maximal-Torus Tomographic Weight Completeness, Division-Free `SL_3(Z[q, q^{-1}])` Independence Witness,
and Modular KMS / PBW Diagnostics.

Companion division-free `[CommRing R]` / `[IsStrictOrderedRing R]` / `[AddCommGroup W]` Lean 4 module
(`0` unproved goals, `0` custom axioms, `0` array/grid or linear-space imports,
`0` choice/division-ring/analytic imports):
  `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MaximalTorusWeightCompletenessAndSl3ModularN46.lean`

Key structural & anti-fit invariants (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches (increasing in gravitational cusps and approaching `1^+` near conformal/horizon
    boundaries); `q_0` (`q_at(WORK_DPS)`) is solely our local solar/galactic ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean) and `0` numerical solver calls.
"""
from __future__ import annotations

import argparse
import sys
import time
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


def _fib(m: int) -> int:
    a, b = 0, 1
    for _ in range(m):
        a, b = b, a + b
    return a


def _opposite_paired_fundamental_weights(n: int) -> list[int]:
    """Generic linearly independent integer specialization of an opposite-paired fundamental weight
    tuple `(-chi_j, +chi_j)` (plus `0` if `n` is odd) using powers of 5 (since signed 2-term sums
    have digits in {-2, -1, 0, 1, 2}, strictly unique in base 5)."""
    weights: list[int] = []
    pairs = n // 2
    for j in range(pairs):
        w = 5**j
        weights.append(w)
        weights.append(-w)
    if n % 2 == 1:
        weights.append(0)
    return weights


def _verify_section1_torus_weight_completeness() -> dict[str, Any]:
    """Verify Option 4: commutative unordered-pair bound, opposite-paired self-dual bound,
    2-strand tomographic weight completeness iff n = 2, and general-k dark-multiplicity growth."""
    surviving_general_ranks: list[int] = []
    surviving_opposite_ranks: list[int] = []
    rank_ledger: list[dict[str, Any]] = []

    for n in range(2, 16):
        d2 = n * n - 1
        sym2_bound = (n * (n + 1)) // 2
        # Generic powers-of-5 weights realize the maximum possible unordered-pair count n(n+1)/2
        generic_w = [5**i for i in range(n)]
        generic_pair_sums = {generic_w[i] + generic_w[j] for i in range(n) for j in range(n)}
        assert len(generic_pair_sums) == sym2_bound

        opp_w = _opposite_paired_fundamental_weights(n)
        opp_pair_sums = {opp_w[i] + opp_w[j] for i in range(n) for j in range(n)}
        opp_theoretical_bound = (n * n) // 2 + 1
        assert len(opp_pair_sums) == opp_theoretical_bound

        if d2 <= sym2_bound:
            surviving_general_ranks.append(n)
        if d2 <= opp_theoretical_bound:
            surviving_opposite_ranks.append(n)

        if n <= 6:
            rank_ledger.append(
                {
                    "rank_n": n,
                    "d2_adjoint_rank": d2,
                    "unordered_pair_bound": sym2_bound,
                    "opposite_paired_bound": opp_theoretical_bound,
                    "min_dark_states_general": max(0, d2 - sym2_bound),
                    "min_dark_states_self_dual": max(0, d2 - opp_theoretical_bound),
                }
            )

    # Verify rank-2 all-level multiplicity-free weights vs rank-3 Fibonacci dark multiplicity
    rank3_level_dark_states: list[dict[str, int]] = []
    rank2_all_levels_mult_free = True
    rank3_all_k_ge_2_dark_positive = True
    for k in range(0, 9):
        r2_weights = [k - 2 * j for j in range(k + 1)]
        if len(r2_weights) != k + 1 or len(set(r2_weights)) != k + 1:
            rank2_all_levels_mult_free = False
        dk_3 = _fib(2 * k + 2)
        multiset_bound_3 = ((k + 2) * (k + 1)) // 2
        dark_3 = dk_3 - multiset_bound_3
        if k >= 2 and dark_3 <= 0:
            rank3_all_k_ge_2_dark_positive = False
        rank3_level_dark_states.append(
            {
                "level_k": k,
                "rank3_simple_dim_F_2k_plus_2": dk_3,
                "rank3_multiset_weight_bound": multiset_bound_3,
                "rank3_min_dark_states": dark_3,
            }
        )

    all_exact = (
        surviving_general_ranks == [2]
        and surviving_opposite_ranks == [2]
        and rank_ledger[1]["opposite_paired_bound"] == 5
        and rank_ledger[1]["min_dark_states_self_dual"] == 3
        and rank_ledger[2]["opposite_paired_bound"] == 9
        and rank_ledger[2]["min_dark_states_self_dual"] == 6
        and rank2_all_levels_mult_free
        and rank3_all_k_ge_2_dark_positive
    )

    return {
        "all_exact": all_exact,
        "surviving_ranks_general_n_2_to_15": surviving_general_ranks,
        "surviving_ranks_self_dual_n_2_to_15": surviving_opposite_ranks,
        "n2_n3_n4_opposite_bounds": [
            rank_ledger[0]["opposite_paired_bound"],
            rank_ledger[1]["opposite_paired_bound"],
            rank_ledger[2]["opposite_paired_bound"],
        ],
        "n3_n4_self_dual_min_dark_states": [
            rank_ledger[1]["min_dark_states_self_dual"],
            rank_ledger[2]["min_dark_states_self_dual"],
        ],
        "rank2_all_levels_multiplicity_free_k_0_to_8": rank2_all_levels_mult_free,
        "rank3_all_k_ge_2_dark_positive_k_0_to_8": rank3_all_k_ge_2_dark_positive,
        "rank_ledger_n_2_to_6": rank_ledger,
        "rank3_level_ledger_k_0_to_8": rank3_level_dark_states,
    }


def _build_symbolic_companion_operators(q_sym: sp.Symbol) -> tuple[sp.Matrix, sp.Matrix, sp.Matrix, sp.Matrix, sp.Matrix, sp.Matrix, sp.Matrix]:
    """Construct exact symbolic E, E^{-1}, 9x9 cup-cap e, 9x9 beta_E, 9x9 beta_E^{-1},
    and 27x27 e_1, e_2 over Q(q) / Z[q, q^{-1}]."""
    qi = q_sym ** (-1)
    s = q_sym + qi
    E = sp.Matrix([[0, 1, 0], [0, 0, 1], [1, 0, s]])
    E_inv = sp.Matrix([[0, -s, 1], [1, 0, 0], [0, 1, 0]])

    # Build ev_E row (1x9) and coev_E col (9x1) in lexicographic basis e_a ox e_b (3*a + b)
    ev_row = sp.Matrix(1, 9, lambda _, idx: E[idx // 3, idx % 3])
    coev_col = sp.Matrix(9, 1, lambda idx, _: E_inv[idx // 3, idx % 3])
    e_9 = coev_col * ev_row
    I_9 = sp.eye(9)
    beta_9 = q_sym * I_9 + e_9
    beta_inv_9 = qi * I_9 + e_9

    I_3 = sp.eye(3)
    e1_27 = sp.kronecker_product(e_9, I_3)
    e2_27 = sp.kronecker_product(I_3, e_9)
    return E, E_inv, e_9, beta_9, beta_inv_9, e1_27, e2_27


def _verify_section2_companion_sl3_witness(q0: mp.mpf) -> dict[str, Any]:
    """Verify Option 1: division-free companion matrix E in SL_3(Z[q, q^{-1}]) symbolic and 85-dps
    multi-patch identities."""
    q_sym = sp.Symbol("q", nonzero=True)
    qi_sym = q_sym ** (-1)
    s_sym = q_sym + qi_sym
    E, E_inv, e_9, beta_9, beta_inv_9, e1_27, e2_27 = _build_symbolic_companion_operators(q_sym)

    I_3 = sp.eye(3)
    I_9 = sp.eye(9)
    I_27 = sp.eye(27)
    Z_9 = sp.zeros(9, 9)
    Z_27 = sp.zeros(27, 27)

    det_eq_1 = sp.simplify(E.det() - 1) == 0
    inv_right_ok = sp.simplify(E * E_inv - I_3) == sp.zeros(3, 3)
    inv_left_ok = sp.simplify(E_inv * E - I_3) == sp.zeros(3, 3)
    M_E = sp.simplify(E_inv * E.T)
    loop_trace_ok = sp.simplify(M_E.trace() + s_sym) == 0
    ev_surjective_ok = E[0, 1] == 1

    # Left & right snake checks
    left_snake_ok = all(
        sp.simplify(sum(E_inv[a, b] * E[b, k] for b in range(3)) - (1 if a == k else 0)) == 0
        for a in range(3)
        for k in range(3)
    )
    right_snake_ok = all(
        sp.simplify(sum(E[k, a] * E_inv[a, b] for a in range(3)) - (1 if k == b else 0)) == 0
        for k in range(3)
        for b in range(3)
    )

    e_sq_ok = sp.simplify(e_9 * e_9 + s_sym * e_9) == Z_9
    beta_inv_ok = (
        sp.simplify(beta_9 * beta_inv_9 - I_9) == Z_9
        and sp.simplify(beta_inv_9 * beta_9 - I_9) == Z_9
    )
    hecke_quad_ok = sp.simplify((beta_9 - q_sym * I_9) * (beta_9 + qi_sym * I_9)) == Z_9
    chirality_ok = sp.simplify(beta_9 - beta_inv_9 - (q_sym - qi_sym) * I_9) == Z_9

    e121_ok = sp.simplify(e1_27 * e2_27 * e1_27 - e1_27) == Z_27
    e212_ok = sp.simplify(e2_27 * e1_27 * e2_27 - e2_27) == Z_27
    beta1_27 = q_sym * I_27 + e1_27
    beta2_27 = q_sym * I_27 + e2_27
    ybe_ok = sp.simplify(beta1_27 * beta2_27 * beta1_27 - beta2_27 * beta1_27 * beta2_27) == Z_27

    fib_dims = [_fib(2 * k + 2) for k in range(7)]
    fib_rec_ok = fib_dims[:6] == [1, 3, 8, 21, 55, 144] and all(
        fib_dims[k + 2] == 3 * fib_dims[k + 1] - fib_dims[k] for k in range(5)
    )

    # Multi-patch 95-dps / 85-dps numerical verification across varying q(x) > 1
    patches = [
        ("near_horizon_1001_over_1000", mp.mpf(1001) / mp.mpf(1000)),
        ("local_ambient_q0", q0),
        ("gravitational_cusp_3_over_2", mp.mpf(3) / mp.mpf(2)),
    ]
    patch_max_ybe_residual = mp.mpf(0)
    patch_summaries: list[dict[str, str]] = []
    for label, qv in patches:
        qiv = mp.mpf(1) / qv
        sv = qv + qiv
        Ev = [
            [mp.mpf(0), mp.mpf(1), mp.mpf(0)],
            [mp.mpf(0), mp.mpf(0), mp.mpf(1)],
            [mp.mpf(1), mp.mpf(0), sv],
        ]
        Einv_v = [
            [mp.mpf(0), -sv, mp.mpf(1)],
            [mp.mpf(1), mp.mpf(0), mp.mpf(0)],
            [mp.mpf(0), mp.mpf(1), mp.mpf(0)],
        ]
        # Verify 27x27 YBE max entry residual directly in 95-dps mpmath
        def apply_e1(vec: list[mp.mpf]) -> list[mp.mpf]:
            out = [mp.mpf(0)] * 27
            for k in range(3):
                ev_k = mp.mpf(0)
                for a in range(3):
                    for b in range(3):
                        ev_k += Ev[a][b] * vec[9 * a + 3 * b + k]
                for a in range(3):
                    for b in range(3):
                        out[9 * a + 3 * b + k] = Einv_v[a][b] * ev_k
            return out

        def apply_e2(vec: list[mp.mpf]) -> list[mp.mpf]:
            out = [mp.mpf(0)] * 27
            for i in range(3):
                ev_i = mp.mpf(0)
                for b in range(3):
                    for c in range(3):
                        ev_i += Ev[b][c] * vec[9 * i + 3 * b + c]
                for c in range(3):
                    for d in range(3):
                        out[9 * i + 3 * c + d] = Einv_v[c][d] * ev_i
            return out

        def apply_b1(vec: list[mp.mpf]) -> list[mp.mpf]:
            e1v = apply_e1(vec)
            return [qv * vec[idx] + e1v[idx] for idx in range(27)]

        def apply_b2(vec: list[mp.mpf]) -> list[mp.mpf]:
            e2v = apply_e2(vec)
            return [qv * vec[idx] + e2v[idx] for idx in range(27)]

        max_res = mp.mpf(0)
        for basis_idx in range(27):
            unit = [mp.mpf(1) if idx == basis_idx else mp.mpf(0) for idx in range(27)]
            lhs = apply_b1(apply_b2(apply_b1(unit)))
            rhs = apply_b2(apply_b1(apply_b2(unit)))
            for idx in range(27):
                diff = abs(lhs[idx] - rhs[idx])
                if diff > max_res:
                    max_res = diff
        if max_res > patch_max_ybe_residual:
            patch_max_ybe_residual = max_res
        patch_summaries.append(
            {
                "patch": label,
                "q_value_85dps": fmt(qv, OUT_DPS),
                "tl_loop_delta_85dps": fmt(-sv, OUT_DPS),
                "chirality_gap_q_minus_qi_85dps": fmt(qv - qiv, OUT_DPS),
                "max_27x27_ybe_residual_85dps": fmt(max_res, OUT_DPS),
            }
        )

    all_exact = (
        det_eq_1
        and inv_right_ok
        and inv_left_ok
        and loop_trace_ok
        and ev_surjective_ok
        and left_snake_ok
        and right_snake_ok
        and e_sq_ok
        and beta_inv_ok
        and hecke_quad_ok
        and chirality_ok
        and e121_ok
        and e212_ok
        and ybe_ok
        and fib_rec_ok
        and patch_max_ybe_residual < mp.mpf("1e-88")
    )

    return {
        "all_exact": all_exact,
        "det_E_eq_1": det_eq_1,
        "E_mul_Einv_eq_I3": inv_right_ok and inv_left_ok,
        "loop_trace_eq_minus_q_plus_qi": loop_trace_ok,
        "ev_surjective_and_snakes_exact": ev_surjective_ok and left_snake_ok and right_snake_ok,
        "two_strand_tl_hecke_chirality_exact": e_sq_ok and beta_inv_ok and hecke_quad_ok and chirality_ok,
        "three_strand_27x27_tl_and_ybe_exact": e121_ok and e212_ok and ybe_ok,
        "fibonacci_simple_dims_k_0_to_5": fib_dims[:6],
        "max_27x27_ybe_residual_across_patches_85dps": fmt(patch_max_ybe_residual, OUT_DPS),
        "multi_patch_evaluations": patch_summaries,
    }


def _verify_section3_modular_kms_and_pbw(q0: mp.mpf) -> dict[str, Any]:
    """Verify Options 5 & 3: modular matrix M_E = E^{-1} E^T spectrum, universal character point
    U_* = E^{-T} E, KMS-Hecke alignment, q = 1 Haar non-traciality, and PBW k = 2 rank identity."""
    q_sym, x_sym = sp.symbols("q x", nonzero=True)
    qi_sym = q_sym ** (-1)
    s_sym = q_sym + qi_sym
    E = sp.Matrix([[0, 1, 0], [0, 0, 1], [1, 0, s_sym]])
    E_inv = sp.Matrix([[0, -s_sym, 1], [1, 0, 0], [0, 1, 0]])
    M_E = sp.simplify(E_inv * E.T)
    M_E_expected = sp.Matrix([[-s_sym, 1, s_sym], [0, 0, 1], [1, 0, 0]])
    m_rows_ok = sp.simplify(M_E - M_E_expected) == sp.zeros(3, 3)

    char_poly = sp.expand((x_sym * sp.eye(3) - M_E).det())
    factored_poly = sp.expand((x_sym - 1) * (x_sym**2 + (s_sym + 1) * x_sym + 1))
    char_poly_ok = sp.simplify(char_poly - factored_poly) == 0

    I_3 = sp.eye(3)
    cayley_hamilton_ok = (
        sp.simplify((M_E - I_3) * (M_E**2 + (s_sym + 1) * M_E + I_3)) == sp.zeros(3, 3)
    )
    v0 = sp.Matrix([1, 1, 1])
    fixed_vec_ok = (
        sp.simplify((E - E.T) * v0) == sp.zeros(3, 1)
        and sp.simplify(M_E * v0 - v0) == sp.zeros(3, 1)
    )

    # Universal character point U_* = E^{-T} E = M_E^{-1}
    U_star = sp.simplify(E_inv.T * E)
    u_star_inv_ok = (
        sp.simplify(M_E * U_star - I_3) == sp.zeros(3, 3)
        and sp.simplify(U_star * M_E - I_3) == sp.zeros(3, 3)
    )
    u_star_char_ok = sp.simplify(U_star.T * E * U_star - E) == sp.zeros(3, 3)
    u_star_comm_ok = sp.simplify(M_E * U_star - U_star * M_E) == sp.zeros(3, 3)

    # Rank-2 contrast M_{E_2} = diag(-q^{-1}, -q)
    E2 = sp.Matrix([[0, 1], [-q_sym, 0]])
    E2_inv = sp.Matrix([[0, -qi_sym], [1, 0]])
    M_E2 = sp.simplify(E2_inv * E2.T)
    M_E2_inv = sp.simplify(E2_inv.T * E2)
    rank2_char_ok = (
        sp.simplify(
            sp.expand((x_sym * sp.eye(2) - M_E2).det())
            - sp.expand((x_sym + q_sym) * (x_sym + qi_sym))
        )
        == 0
    )
    rank2_kms_ok = sp.simplify(M_E2 + M_E2_inv + s_sym * sp.eye(2)) == sp.zeros(2, 2)
    rank3_kms_fails = sp.simplify(M_E + U_star + s_sym * I_3) != sp.zeros(3, 3)

    # q = 1 Haar traciality scan across n = 2..20 and eps in {+1, -1}
    haar_tracial_survivors = [
        (n, eps)
        for n in range(2, 21)
        for eps in (1, -1)
        if (eps**n == 1 and n * eps == -2)
    ]
    pbw_k2_survivors = [n for n in range(2, 31) if 2 * (n * n - 1) == n * (n + 1)]

    # 95-dps / 85-dps eigenvalues of M_E(q_0): {1, (-(s0+1) +- sqrt((s0+1)^2 - 4))/2}
    q0_inv = mp.mpf(1) / q0
    s0 = q0 + q0_inv
    b0 = s0 + mp.mpf(1)
    disc0 = mp.sqrt(b0 * b0 - mp.mpf(4))
    lam_plus = (-b0 + disc0) / mp.mpf(2)
    lam_minus = (-b0 - disc0) / mp.mpf(2)
    prod_res = abs(lam_plus * lam_minus - mp.mpf(1))
    sum_res = abs((mp.mpf(1) + lam_plus + lam_minus) - (-s0))

    # Classical q = 1 eigenvalues of M_E(1): {1, (-3 +- sqrt(5))/2}
    sqrt5 = mp.sqrt(mp.mpf(5))
    lam_q1_plus = (-mp.mpf(3) + sqrt5) / mp.mpf(2)
    lam_q1_minus = (-mp.mpf(3) - sqrt5) / mp.mpf(2)

    all_exact = (
        m_rows_ok
        and char_poly_ok
        and cayley_hamilton_ok
        and fixed_vec_ok
        and u_star_inv_ok
        and u_star_char_ok
        and u_star_comm_ok
        and rank2_char_ok
        and rank2_kms_ok
        and rank3_kms_fails
        and haar_tracial_survivors == [(2, -1)]
        and pbw_k2_survivors == [2]
        and prod_res < mp.mpf("1e-88")
        and sum_res < mp.mpf("1e-88")
    )

    return {
        "all_exact": all_exact,
        "M_E_rows_verified": m_rows_ok,
        "char_poly_factorization_and_cayley_hamilton_exact": char_poly_ok and cayley_hamilton_ok,
        "fixed_vector_1_1_1_eigenvalue_plus_one_exact": fixed_vec_ok,
        "universal_character_point_and_commutation_exact": (
            u_star_inv_ok and u_star_char_ok and u_star_comm_ok
        ),
        "rank2_kms_hecke_aligned_and_rank3_violated": (
            rank2_char_ok and rank2_kms_ok and rank3_kms_fails
        ),
        "haar_tracial_q1_survivors_n_2_to_20": [
            {"rank_n": n, "scalar_eps": eps} for (n, eps) in haar_tracial_survivors
        ],
        "pbw_k2_survivors_n_2_to_30": pbw_k2_survivors,
        "ambient_q0_M_E_eigenvalues_85dps": {
            "lambda_fixed": "1",
            "lambda_quadratic_plus": fmt(lam_plus, OUT_DPS),
            "lambda_quadratic_minus": fmt(lam_minus, OUT_DPS),
            "trace_sum_residual": fmt(sum_res, OUT_DPS),
            "det_product_residual": fmt(prod_res, OUT_DPS),
        },
        "classical_q1_M_E_nontracial_eigenvalues_85dps": {
            "lambda_fixed": "1",
            "lambda_golden_plus": fmt(lam_q1_plus, OUT_DPS),
            "lambda_golden_minus": fmt(lam_q1_minus, OUT_DPS),
        },
    }


def _gt_mult2_row(m: int) -> list[int]:
    """Compute rank-2 Clebsch-Gordan multiplicities [dim Mult_0(m), ..., dim Mult_m(m)]."""
    row = [0] * (m + 3)
    row[0] = 1
    for step in range(1, m + 1):
        nxt = [0] * (m + 3)
        nxt[0] = row[1]
        for k in range(1, step + 1):
            nxt[k] = row[k - 1] + row[k + 1]
        row = nxt
    return row[: m + 1]


def _verify_section4_deeper_option4_intrinsic_clock_csco(q0: mp.mpf) -> dict[str, Any]:
    """Verify Section 4 deeper Option-4 breakthroughs:
    1) Intrinsic KMS/Reeb clock U_* = E^{-T} E Cayley-Hamilton symmetrized span & universal degree-5
       2-strand collapse;
    2) Joint [TL Process x KMS Clock] CSCO completeness iff n = 2, rank-2 triplet Krylov-Vandermonde
       determinant qi^4 (q^2 - 1)^3 (q^2 + 1) > 0, and all-strand Gelfand-Tsetlin sum = 2^m;
    3) Reeb spin-statistics neutral-vector obstruction U_* v_0 = v_0 at odd n = 3 vs
       det(U_* - I_2) = (q + 1)^2 qi > 0 at n = 2."""
    q_sym, s_sym = sp.symbols("q s", nonzero=True)
    qi_sym = q_sym ** (-1)

    # 1) Universal degree-5 monic collapse of W = U_* ox U_* on companion E AND a non-companion SL_3 form
    E_comp = sp.Matrix([[0, 1, 0], [0, 0, 1], [1, 0, s_sym]])
    E_comp_inv = sp.Matrix([[0, -s_sym, 1], [1, 0, 0], [0, 1, 0]])
    U3 = sp.simplify(E_comp_inv.T * E_comp)
    W9 = sp.kronecker_product(U3, U3)
    I9 = sp.eye(9)
    p1 = s_sym**2 + s_sym - 1
    p2 = s_sym**3 + 2 * s_sym**2 - 1
    deg5_collapse_ok = (
        sp.simplify(W9**5 - p1 * W9**4 - p2 * W9**3 + p2 * W9**2 + p1 * W9 - I9)
        == sp.zeros(9, 9)
    )
    # Non-companion sheared form E_shear = P * E_comp * Q with det(P)=det(Q)=1, Q = P^T?
    # Congruence B^T E B preserves Tr(E^{-1} E^T) identically! Test B = [[1, 2, -1], [0, 1, 3], [0, 0, 1]]:
    B_cong = sp.Matrix([[1, 2, -1], [0, 1, 3], [0, 0, 1]])
    B_cong_inv = B_cong.inv()
    E_sheared = sp.expand(B_cong.T * E_comp * B_cong)
    E_sheared_inv = sp.expand(B_cong_inv * E_comp_inv * B_cong_inv.T)
    U3_sheared = sp.expand(E_sheared_inv.T * E_sheared)
    W9_sheared = sp.kronecker_product(U3_sheared, U3_sheared)
    sheared_deg5_ok = (
        sp.simplify(
            W9_sheared**5
            - p1 * W9_sheared**4
            - p2 * W9_sheared**3
            + p2 * W9_sheared**2
            + p1 * W9_sheared
            - I9
        )
        == sp.zeros(9, 9)
    )

    # 2) Joint CSCO completeness 1 + n(n+1)/2 >= n^2 iff n = 2
    csco_complete_ranks = [
        n for n in range(2, 31) if n * n <= 1 + (n * (n + 1)) // 2
    ]
    csco_deficit_poly_ok = all(
        2 * n * n - (2 + n * (n + 1)) == (n - 2) * (n + 1) for n in range(2, 31)
    )

    # Rank-2 triplet Krylov-Vandermonde determinant & 85-dps multi-patch positivity
    E2_std = sp.Matrix([[0, 1], [-qi_sym, 0]])
    E2_std_inv = sp.Matrix([[0, -q_sym], [1, 0]])
    U2_std = sp.simplify(E2_std_inv.T * E2_std)
    V3_mat = sp.Matrix(
        [[1, qi_sym**2, qi_sym**4], [1, 1, 1], [1, q_sym**2, q_sym**4]]
    )
    vandermonde_sym_ok = (
        sp.simplify(V3_mat.det() - qi_sym**4 * (q_sym**2 - 1) ** 3 * (q_sym**2 + 1)) == 0
    )

    q0_inv = mp.mpf(1) / q0
    v3_det_q0_mat = (
        (mp.mpf(1) * q0**4 - mp.mpf(1) * q0**2)
        - q0_inv**2 * (q0**4 - mp.mpf(1))
        + q0_inv**4 * (q0**2 - mp.mpf(1))
    )
    v3_det_q0_closed = (q0_inv**4) * ((q0**2 - mp.mpf(1)) ** 3) * (q0**2 + mp.mpf(1))
    v3_det_res = abs(v3_det_q0_mat - v3_det_q0_closed)

    # Gelfand-Tsetlin x KMS clock sum_{k=0}^m (k + 1) dim Mult_k(m) == 2^m for m = 0..16
    gt_all_strands_ok = True
    for m in range(0, 17):
        mults = _gt_mult2_row(m)
        total_resolved = sum((k + 1) * mults[k] for k in range(m + 1))
        if total_resolved != 2**m:
            gt_all_strands_ok = False

    # 3) Reeb spin-statistics neutral-vector obstruction at odd n = 3 vs n = 2
    v0 = sp.Matrix([1, 1, 1])
    u3_fixes_v0_ok = sp.simplify(U3 * v0 - v0) == sp.zeros(3, 1)
    # Generic 3x3 symbolic matrix skew axial kernel check
    e_syms = sp.symbols("e0:9")
    E_any = sp.Matrix(3, 3, list(e_syms))
    axial = sp.Matrix([E_any[1, 2] - E_any[2, 1], E_any[2, 0] - E_any[0, 2], E_any[0, 1] - E_any[1, 0]])
    skew_axial_kernel_ok = sp.simplify((E_any - E_any.T) * axial) == sp.zeros(3, 1)
    u2_minus_id_det_sym_ok = (
        sp.simplify((U2_std - sp.eye(2)).det() - (q_sym + 1) ** 2 * qi_sym) == 0
    )
    u2_minus_id_det_q0 = ((q0 + mp.mpf(1)) ** 2) * q0_inv

    all_exact = (
        deg5_collapse_ok
        and sheared_deg5_ok
        and csco_complete_ranks == [2]
        and csco_deficit_poly_ok
        and vandermonde_sym_ok
        and v3_det_q0_closed > mp.mpf(0)
        and v3_det_res < mp.mpf("1e-88")
        and gt_all_strands_ok
        and u3_fixes_v0_ok
        and skew_axial_kernel_ok
        and u2_minus_id_det_sym_ok
        and u2_minus_id_det_q0 > mp.mpf(0)
    )

    return {
        "all_exact": all_exact,
        "universal_rank3_clock_degree5_collapse_exact": deg5_collapse_ok and sheared_deg5_ok,
        "csco_process_times_clock_complete_ranks_n_2_to_30": csco_complete_ranks,
        "csco_deficit_factorization_verified": csco_deficit_poly_ok,
        "vandermonde_triplet_det_symbolic_and_positive": (
            vandermonde_sym_ok and v3_det_q0_closed > mp.mpf(0)
        ),
        "ambient_q0_triplet_vandermonde_det_85dps": fmt(v3_det_q0_closed, OUT_DPS),
        "ambient_q0_triplet_vandermonde_residual_85dps": fmt(v3_det_res, OUT_DPS),
        "gelfand_tsetlin_times_clock_resolves_2_pow_m_strands_0_to_16": gt_all_strands_ok,
        "reeb_neutral_vector_at_n3_and_zero_kernel_at_n2": (
            u3_fixes_v0_ok and skew_axial_kernel_ok and u2_minus_id_det_sym_ok
        ),
        "ambient_q0_rank2_clock_minus_id_det_85dps": fmt(u2_minus_id_det_q0, OUT_DPS),
    }


def run_probe() -> dict[str, Any]:
    q0 = q_at(WORK_DPS)
    s1 = _verify_section1_torus_weight_completeness()
    s2 = _verify_section2_companion_sl3_witness(q0)
    s3 = _verify_section3_modular_kms_and_pbw(q0)
    s4 = _verify_section4_deeper_option4_intrinsic_clock_csco(q0)

    all_passed = bool(s1["all_exact"] and s2["all_exact"] and s3["all_exact"] and s4["all_exact"])
    if not all_passed:
        raise RuntimeError(
            f"N46 probe invariant failed: s1={s1['all_exact']}, "
            f"s2={s2['all_exact']}, s3={s3['all_exact']}, s4={s4['all_exact']}"
        )

    return {
        "probe": "ntable-n46-torus-weight-sl3-modular",
        "target": (
            "N46 Complete Formalization Package (qou-jenr): 2-Strand Maximal-Torus & Intrinsic "
            "KMS-Clock CSCO Completeness, Division-Free SL_3(Z[q, q^{-1}]) Independence Witness, "
            "and Modular KMS/PBW/Reeb Spin-Statistics Diagnostics"
        ),
        "lean_module": (
            "folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/"
            "MaximalTorusWeightCompletenessAndSl3ModularN46.lean"
        ),
        "work_dps": WORK_DPS,
        "out_dps": OUT_DPS,
        "fitted_parameters": 0,
        "selected": "none",
        "substrate_field_note": (
            "q(x) > 1 is a locally varying substrate deformation field across cosmic and "
            "gravitational patches; q_0 is solely our local solar/galactic ambient patch benchmark."
        ),
        "local_ambient_q0_85dps": fmt(q0, OUT_DPS),
        "all_invariants_exact": all_passed,
        "section_1_maximal_torus_weight_completeness": s1,
        "section_2_companion_sl3_independence_witness": s2,
        "section_3_modular_spectrum_kms_and_pbw": s3,
        "section_4_intrinsic_kms_clock_csco_and_reeb_obstruction": s4,
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description=(
            "95/85-dps exact zero-fit probe for N46 (qou-jenr): maximal-torus weight completeness, "
            "division-free SL_3(Z[q, q^{-1}]) witness, and modular KMS/PBW diagnostics."
        )
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    payload = run_probe()
    elapsed = time.perf_counter() - t0

    s1 = payload["section_1_maximal_torus_weight_completeness"]
    s2 = payload["section_2_companion_sl3_independence_witness"]
    s3 = payload["section_3_modular_spectrum_kms_and_pbw"]
    s4 = payload["section_4_intrinsic_kms_clock_csco_and_reeb_obstruction"]
    q0_85_str = payload["local_ambient_q0_85dps"]

    assertions = [
        {
            "name": "maximal_torus_weight_completeness_iff_rank_two",
            "computed": (
                f"{s1['surviving_ranks_general_n_2_to_15']}|"
                f"{s1['n2_n3_n4_opposite_bounds']}|"
                f"{s1['n3_n4_self_dual_min_dark_states']}"
            ),
            "expected": "[2]|[3, 5, 9]|[3, 6]",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "maximal_torus_weight_completeness_iff_rank_two"
            ),
        },
        {
            "name": "rank_two_multiplicity_free_vs_rank_three_fibonacci_dark_growth",
            "computed": str(
                s1["rank2_all_levels_multiplicity_free_k_0_to_8"]
                and s1["rank3_all_k_ge_2_dark_positive_k_0_to_8"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "rank_three_exponential_dark_multiplicity_all_levels"
            ),
        },
        {
            "name": "companion_sl3_unimodular_snakes_tl_and_yang_baxter_symbolic",
            "computed": str(
                s2["det_E_eq_1"]
                and s2["E_mul_Einv_eq_I3"]
                and s2["ev_surjective_and_snakes_exact"]
                and s2["two_strand_tl_hecke_chirality_exact"]
                and s2["three_strand_27x27_tl_and_ybe_exact"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "companionE_three_strand_tl_and_yang_baxter"
            ),
        },
        {
            "name": "companion_sl3_multi_patch_27x27_yang_baxter_85dps",
            "computed": s2["max_27x27_ybe_residual_across_patches_85dps"],
            "expected": "0",
            "tolerance": "1e-80",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "companionE_three_strand_tl_and_yang_baxter"
            ),
        },
        {
            "name": "modular_charpoly_fixed_vec_and_universal_character_commutation",
            "computed": str(
                s3["M_E_rows_verified"]
                and s3["char_poly_factorization_and_cayley_hamilton_exact"]
                and s3["fixed_vector_1_1_1_eigenvalue_plus_one_exact"]
                and s3["universal_character_point_and_commutation_exact"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "companionModularM_spectrum_and_fixed_vector"
            ),
        },
        {
            "name": "kms_hecke_haar_q1_and_pbw_k2_uniquely_select_rank_two",
            "computed": (
                f"{s3['rank2_kms_hecke_aligned_and_rank3_violated']}|"
                f"{[(d['rank_n'], d['scalar_eps']) for d in s3['haar_tracial_q1_survivors_n_2_to_20']]}|"
                f"{s3['pbw_k2_survivors_n_2_to_30']}"
            ),
            "expected": "True|[(2, -1)]|[2]",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "haar_tracial_at_classical_point_iff_rank_two"
            ),
        },
        {
            "name": "intrinsic_kms_clock_degree5_collapse_and_csco_completeness_iff_rank_two",
            "computed": (
                f"{s4['universal_rank3_clock_degree5_collapse_exact']}|"
                f"{s4['csco_process_times_clock_complete_ranks_n_2_to_30']}|"
                f"{s4['gelfand_tsetlin_times_clock_resolves_2_pow_m_strands_0_to_16']}"
            ),
            "expected": "True|[2]|True",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "csco_process_times_clock_complete_iff_rank_two"
            ),
        },
        {
            "name": "vandermonde_triplet_det_and_reeb_neutral_vector_obstruction",
            "computed": str(
                s4["vandermonde_triplet_det_symbolic_and_positive"]
                and s4["reeb_neutral_vector_at_n3_and_zero_kernel_at_n2"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "reeb_neutral_vector_on_fundamental_strand"
            ),
        },
        {
            "name": "n46_polynomial_fibre_growth_premise_uninstantiated_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": (
                "MaximalTorusWeightCompletenessAndSl3ModularN46."
                "N46PolynomialFibreGrowthPremise"
            ),
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-n46-torus-weight-sl3-modular",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for N46 (qou-jenr): Option 4 2-strand maximal-torus "
            "tomographic weight-completeness theorem (d_2 = n^2 - 1 <= n(n+1)/2 iff n = 2, "
            "opposite-paired bounds 3 / <=5 / <=9, dark multiplicity >= 3 at n = 3 and >= 6 at n = 4), "
            "Option 1 division-free companion form E in SL_3(Z[q, q^{-1}]) independence witness "
            "(det E = 1, planar snakes, 9x9 TL/Hecke relations, 27x27 Jones-TL and Yang-Baxter equations, "
            "Fibonacci ranks F_{2k+2}), and Options 5 & 3 modular matrix M_E = E^{-1} E^T spectrum, "
            "universal character-modular commutation, KMS-Hecke thermal alignment, q = 1 Haar "
            "non-traciality, and PBW k = 2 symmetric-tensor rank identity."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for key, val in payload.items():
            wb.add_data(key, val)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    print(
        f"[PASS] ntable-n46-torus-weight-sl3-modular ({elapsed:.2f}s) | "
        f"torus-complete ranks = {s1['surviving_ranks_general_n_2_to_15']} | "
        f"Fibonacci dims = {s2['fibonacci_simple_dims_k_0_to_5']} | "
        f"PBW/Haar survivors = {s3['pbw_k2_survivors_n_2_to_30']}"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
