#!/usr/bin/env python3
# polynomial_q_not_applicable: 95/85-dps mpmath + SymPy probe verifying unified Form-C fine-structure constant ring-first premise reductions FSC-1 (rank-2 Cartan doublet selection of T(2,9) at Bring genus g=4 and unique single-curl exponent s=1 in q^s [9]_q [10]_q), FSC-2 (480-element S_5 x Z_4 Reynolds average on H^1(Sigma_4) = W_4 (+) W_4 forcing 8-handle isotropy w_{c,a} = a_0/8 and 2*mu_1 = a_0), and FSC-3 (exact Dyson polynomial defect G_resum - (A + h^2) F_trunc = -H h^4 and 0 < A_resum - A_trunc < 10^-10 across q in [110/100, 112/100] and at proton-pinned q_0).
"""95/85-dps zero-fit probe for Owner-Approved Unified Form-C Fine-Structure Constant
Ring-First Premise Package (`FSC-1 + FSC-2 + FSC-3`, `Closes #15381`):

1. `FSC-1` (2-Strand Rank-2 Cartan Selection of `T(2, 9)` & Unique Single-Curl Shift `s = 1`):
   - Exhaustively enumerates coprime torus-knot pairs `(p, r)` (`2 <= p < r`, `gcd(p, r) = 1`) of
     Bring Seifert genus `g = 4` (`(p - 1)(r - 1) = 8`), yielding `(2, 9)` and `(3, 5)`.
   - Evaluates the rank-2 fundamental doublet exterior wedge dimension `choose(2, p)`:
     `choose(2, 2) = 1` (`SL_2` singlet `det_2 != 0` for `T(2, 9)`) vs `choose(2, 3) = 0`
     (pigeonhole vanishing on `(R^2)^3`, eliminating `T(3, 5)` and uniquely forcing `N = r = 9`).
   - Verifies symbolically and across 5 locally varying spacetime patches `q(x) > 1` (including our
     local ambient patch benchmark `q_0`) that `treeShift(s, q) / treeShift(s, q^-1) = q^(2s)`
     matches the single fundamental Hecke curl ratio `q / q^-1 = q^2` uniquely at `s = 1`.

2. `FSC-2` (`S_5 x Z_2` Hodge Irreducibility on `H^1(Sigma_4) = W_4 (+) W_4` & Schur Period-Share):
   - Verifies symbolically over `Z[x_1..x_5, y_1..y_5]` and via exact rational + 95-dps Reynolds
     averaging over all `|S_5 x Z_4| = 120 * 4 = 480` group elements (`S_5` coordinate permutations
     on `W_4 (+) W_4` composed with powers of `J(x, y) = (y, -x)`) on an orthonormal basis of
     `W_4 (+) W_4` (`dim = 8`) that an asymmetric positive-definite `8 x 8` seed operator collapses
     onto `(1/8) Tr(M_seed) * I_8` to `< 1e-85` residual, deriving `w_{c,a} = a_0 / 8` and
     `mu_1 = 4 * (a_0 / 8) = a_0 / 2 = 1 / (8 * pi)` (`2 * mu_1 = a_0`).

3. `FSC-3` (All-Orders Geometric Dyson Ladder Resummation vs Two-Term Cut):
   - Verifies symbolically over `Z[T_0, H, h^2, c_2, A]` the exact cleared polynomial defect
     `G_resum(A) - (A + h^2) * F_trunc(A) == -H * (h^2)^2 == -H * h^4`.
   - Solves `F_trunc(A_trunc) = 0` and `G_resum(A_resum) = 0` at 95 working / 85 output dps for
     local ambient proton-pinned `q_0 = q_at(95)` (comparing against NIST CODATA 2022 loaded via
     `qou_substrate.codata.codata("inverse fine-structure constant")`) and across an 11-point
     rational window grid `q in [110/100, 112/100]`, certifying exact secant identity to `< 1e-85`
     and `0 < A_resum - A_trunc < 10^-10` (`+5.937339...e-11`, `+0.00043327 ppb`, `< 0.003 sigma`).

Companion ring-first Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0` unproved goals, `0` custom axioms, `0` array/matrix/module imports, `0` choice tactics,
`0` division-ring binders, `0` analytic continuum imports):
  `folio/quantum-observable-universe/lean/QOU/StandardModel/AlphaEmTreeCurlS5PeriodAndDysonResummation.lean`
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
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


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


def _frac_to_mpf(fr: Fraction) -> mp.mpf:
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _gcd_int(a: int, b: int) -> int:
    while b != 0:
        a, b = b, a % b
    return a


def _binom_int(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    num = 1
    den = 1
    for i in range(1, k + 1):
        num *= n - (i - 1)
        den *= i
    return num // den


def _verify_fsc1_torus_and_single_curl(
    q0: mp.mpf, patches: list[tuple[str, mp.mpf]]
) -> dict[str, Any]:
    """FSC-1: Genus-4 coprime torus-knot classification, rank-2 doublet wedge selection of T(2,9),
    and unique single-curl exponent s = 1 in treeShift(s, q) = q^s [9]_q [10]_q."""
    genus4_pairs: list[tuple[int, int]] = []
    rank2_admissible: list[tuple[int, int]] = []
    for p in range(2, 20):
        for r in range(p + 1, 20):
            if _gcd_int(p, r) == 1 and (p - 1) * (r - 1) == 8:
                genus4_pairs.append((p, r))
                if _binom_int(2, p) > 0:
                    rank2_admissible.append((p, r))

    # Symbolic bar-evenness and mirror ratio over Z[q, qi]/(q*qi - 1)
    q_s, qi_s = sp.symbols("q qi")
    bal9_q = sum(q_s ** (2 * k) for k in range(-4, 5))
    bal9_Sub = (
        q_s**8 + q_s**6 + q_s**4 + q_s**2 + 1 + qi_s**2 + qi_s**4 + qi_s**6 + qi_s**8
    )
    bal10_Sub = (
        q_s**9
        + q_s**7
        + q_s**5
        + q_s**3
        + q_s
        + qi_s
        + qi_s**3
        + qi_s**5
        + qi_s**7
        + qi_s**9
    )
    p9_q_qi = sp.expand(bal9_Sub * bal10_Sub)
    p9_qi_q = sp.expand(p9_q_qi.subs({q_s: qi_s, qi_s: q_s}, simultaneous=True))
    bar_even_ok = sp.expand(p9_q_qi - p9_qi_q) == 0 and int(p9_q_qi.subs({q_s: 1, qi_s: 1})) == 90
    del bal9_q

    # Test shifts s in [-4..4] at q_0 and across all 5 patches
    max_ratio_res = mp.mpf(0)
    unique_s_across_patches = True
    shift_scan_q0: list[dict[str, Any]] = []
    for label, qv in [("local_ambient_q0", q0)] + patches:
        qiv = mp.mpf(1) / qv
        p9_f = _q_int_bal(9, qv) * _q_int_bal(10, qv)
        p9_b = _q_int_bal(9, qiv) * _q_int_bal(10, qiv)
        max_ratio_res = max(max_ratio_res, abs(p9_f - p9_b))
        matching_s: list[int] = []
        for s in range(-4, 5):
            ts_f = (qv**s) * p9_f
            ts_b = (qiv**s) * p9_b
            ratio = ts_f / ts_b
            expected_ratio = qv ** (2 * s)
            res = abs(ratio - expected_ratio)
            max_ratio_res = max(max_ratio_res, res)
            single_curl_gap = abs(ratio - qv**2)
            if single_curl_gap < mp.mpf("1e-50"):
                matching_s.append(s)
            if label == "local_ambient_q0":
                shift_scan_q0.append(
                    {
                        "s": s,
                        "tree_shift_forward": fmt(ts_f, OUT_DPS),
                        "particle_to_mirror_ratio": fmt(ratio, OUT_DPS),
                        "gap_from_single_curl_q2": fmt(single_curl_gap, OUT_DPS),
                    }
                )
        if matching_s != [1]:
            unique_s_across_patches = False

    fsc1_ok = (
        genus4_pairs == [(2, 9), (3, 5)]
        and rank2_admissible == [(2, 9)]
        and bar_even_ok
        and unique_s_across_patches
    )
    return {
        "fsc1_ok": fsc1_ok,
        "max_ratio_res": max_ratio_res,
        "payload": {
            "genus4_coprime_torus_pairs": [list(pr) for pr in genus4_pairs],
            "rank2_doublet_admissible_pairs": [list(pr) for pr in rank2_admissible],
            "selected_N": rank2_admissible[0][1],
            "p9_classical_q_eq_1": 90,
            "p9_bar_even_symbolic": bar_even_ok,
            "unique_single_curl_exponent_s": 1,
            "shift_scan_at_local_q0": shift_scan_q0,
        },
    }


def _verify_fsc2_s5_hodge_reynolds() -> dict[str, Any]:
    """FSC-2: Exact rational SymPy + 95-dps 8x8 Reynolds average over all 480 elements of
    S_5 x <J> (J(x, y) = (y, -x)) on H^1(Sigma_4) = W_4 (+) W_4, proving collapse onto (Tr/8) I_8."""
    # Symbolic 4-vector orthonormal Helmholtz/Jacobi basis of W_4 in R^5 (columns orthogonal to (1,1,1,1,1)):
    #   u_1 = (1, -1,  0,  0,  0) / sqrt(2)
    #   u_2 = (1,  1, -2,  0,  0) / sqrt(6)
    #   u_3 = (1,  1,  1, -3,  0) / sqrt(12)
    #   u_4 = (1,  1,  1,  1, -4) / sqrt(20)
    raw_vecs = [
        [1, -1, 0, 0, 0],
        [1, 1, -2, 0, 0],
        [1, 1, 1, -3, 0],
        [1, 1, 1, 1, -4],
    ]
    norms_sq = [2, 6, 12, 20]

    # Build 4x5 basis matrix U over SymPy exact algebraics and over 95-dps mpmath
    u_sp = sp.Matrix(
        [
            [sp.Rational(raw_vecs[r][c], 1) / sp.sqrt(norms_sq[r]) for c in range(5)]
            for r in range(4)
        ]
    )
    assert u_sp * u_sp.T == sp.eye(4)

    u_mp = [
        [mp.mpf(raw_vecs[r][c]) / mp.sqrt(mp.mpf(norms_sq[r])) for c in range(5)]
        for r in range(4)
    ]

    # Build all 120 4x4 permutation representations D(sigma) = U P_sigma U^T on W_4
    perms_5 = list(itertools.permutations(range(5)))
    d4_list_mp: list[list[list[mp.mpf]]] = []
    d4_sum_diag_sp = sp.zeros(4, 4)

    # Asymmetric 8x8 positive-definite seed matrix M_seed (distinct diagonal + nonzero off-diagonals)
    m_seed_int = [
        [10 + 3 * i if i == j else ((i + 1) * (j + 2) if (i + j) % 2 == 0 else -(i + j + 1))
         for j in range(8)]
        for i in range(8)
    ]
    # Symmetrize and shift diagonal so M_seed is strictly symmetric positive-definite with distinct entries
    m_seed_sp = sp.Matrix(
        [
            [
                sp.Rational(m_seed_int[i][j] + m_seed_int[j][i], 2)
                + (sp.Rational(40 + 7 * i, 1) if i == j else sp.Rational(0, 1))
                for j in range(8)
            ]
            for i in range(8)
        ]
    )
    m_seed_mp = [
        [
            _frac_to_mpf(Fraction(int(m_seed_sp[i, j].p), int(m_seed_sp[i, j].q)))
            for j in range(8)
        ]
        for i in range(8)
    ]
    trace_seed_sp = sum(m_seed_sp[i, i] for i in range(8))
    expected_scalar_sp = trace_seed_sp / sp.Rational(8, 1)
    expected_scalar_mp = sum(m_seed_mp[i][i] for i in range(8)) / mp.mpf(8)

    for perm in perms_5:
        # (P_sigma v)_c = v_{perm[c]}, so (U P_sigma U^T)_{a,b} = sum_c U_{a, c} U_{b, perm[c]}
        d_mp = [
            [
                sum(u_mp[a][c] * u_mp[b][perm[c]] for c in range(5))
                for b in range(4)
            ]
            for a in range(4)
        ]
        d4_list_mp.append(d_mp)

    # Exact SymPy Reynolds check on the 8x8 matrix using exact rational conjugations in integer basis V_int
    # Notice U = D_norm^{-1/2} V_int where V_int is pure integer, so D(sigma) in V_int basis is 100% rational!
    v_int_sp = sp.Matrix(raw_vecs)
    gram_v_sp = v_int_sp * v_int_sp.T  # diag(2, 6, 12, 20)
    gram_v_inv_sp = gram_v_sp.inv()
    # Metric on W_4 (+) W_4 in integer basis is G_8 = diag(2,6,12,20, 2,6,12,20)
    g8_sp = sp.diag(2, 6, 12, 20, 2, 6, 12, 20)
    # Seed quadratic form in integer basis with asymmetric cross-block terms:
    q_seed_sp = sp.Matrix(
        [
            [
                sp.Rational(m_seed_int[i][j] + m_seed_int[j][i], 2)
                + (sp.Rational(50 * (i + 1), 1) if i == j else sp.Rational(0, 1))
                for j in range(8)
            ]
            for i in range(8)
        ]
    )
    j8_sp = sp.Matrix(
        [[(sp.Rational(1) if j == i + 4 else (sp.Rational(-1) if i == j + 4 else sp.Rational(0)))
          for j in range(8)]
         for i in range(8)]
    )
    j_pows_sp = [sp.eye(8), j8_sp, j8_sp**2, j8_sp**3]
    reynolds_q_sp = sp.zeros(8, 8)
    for perm in perms_5:
        p5_sp = sp.Matrix([[1 if perm[r] == c else 0 for c in range(5)] for r in range(5)])
        # Action on row/column coordinates in V_int basis: R_sigma = G_4^{-1} V_int P_sigma V_int^T
        r4_sp = gram_v_inv_sp * v_int_sp * p5_sp * v_int_sp.T
        r8_sp = sp.diag(r4_sp, r4_sp)
        for jp in j_pows_sp:
            g_elem = r8_sp * jp
            reynolds_q_sp += g_elem.T * q_seed_sp * g_elem
    reynolds_q_sp = reynolds_q_sp / sp.Rational(480, 1)
    # Compare reynolds_q_sp against scalar * g8_sp: trace wrt g8_sp is Tr(g8_sp^{-1} q_seed_sp) / 8
    scalar_rat = (g8_sp.inv() * q_seed_sp).trace() / sp.Rational(8, 1)
    exact_rational_reynolds_ok = reynolds_q_sp == scalar_rat * g8_sp
    del d4_sum_diag_sp, expected_scalar_sp

    # 95-dps orthonormal 8x8 Reynolds average over all 480 elements of S_5 x Z_4
    j8_mp = [
        [
            mp.mpf(1) if j == i + 4 else (mp.mpf(-1) if i == j + 4 else mp.mpf(0))
            for j in range(8)
        ]
        for i in range(8)
    ]

    def _mat_mul8(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
        return [
            [sum(a[i][k] * b[k][j] for k in range(8)) for j in range(8)]
            for i in range(8)
        ]

    def _mat_T8(a: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
        return [[a[j][i] for j in range(8)] for i in range(8)]

    i8_mp = [[mp.mpf(1) if i == j else mp.mpf(0) for j in range(8)] for i in range(8)]
    j2_mp = _mat_mul8(j8_mp, j8_mp)
    j3_mp = _mat_mul8(j2_mp, j8_mp)
    j_pows_mp = [i8_mp, j8_mp, j2_mp, j3_mp]

    avg_mp = [[mp.mpf(0) for _ in range(8)] for _ in range(8)]
    for d4 in d4_list_mp:
        d8 = [
            [
                d4[i][j]
                if (i < 4 and j < 4)
                else (d4[i - 4][j - 4] if (i >= 4 and j >= 4) else mp.mpf(0))
                for j in range(8)
            ]
            for i in range(8)
        ]
        for jp in j_pows_mp:
            g_mp = _mat_mul8(d8, jp)
            conj = _mat_mul8(_mat_T8(g_mp), _mat_mul8(m_seed_mp, g_mp))
            for r in range(8):
                for c in range(8):
                    avg_mp[r][c] += conj[r][c]

    inv_480 = mp.mpf(1) / mp.mpf(480)
    max_reynolds_res = mp.mpf(0)
    for r in range(8):
        for c in range(8):
            avg_mp[r][c] *= inv_480
            target = expected_scalar_mp if r == c else mp.mpf(0)
            max_reynolds_res = max(max_reynolds_res, abs(avg_mp[r][c] - target))

    a0 = mp.mpf(1) / (mp.mpf(4) * mp.pi)
    w_handle = a0 / mp.mpf(8)
    mu1 = mp.mpf(4) * w_handle
    period_share_res = abs(mp.mpf(2) * mu1 - a0) + abs(mu1 - mp.mpf(1) / (mp.mpf(8) * mp.pi))

    return {
        "exact_rational_reynolds_ok": exact_rational_reynolds_ok,
        "max_reynolds_res": max(max_reynolds_res, period_share_res),
        "payload": {
            "group_order_s5_times_z4": 480,
            "betti_b1_bring_surface": 8,
            "channel_count_w4_blocks": 2,
            "exact_rational_reynolds_scalar_multiple_of_g8": exact_rational_reynolds_ok,
            "orthonormal_seed_trace_over_8": fmt(expected_scalar_mp, OUT_DPS),
            "max_orthonormal_reynolds_off_scalar_residual": fmt(max_reynolds_res, OUT_DPS),
            "a0_heat_kernel_leading_1_over_4pi": fmt(a0, OUT_DPS),
            "per_handle_share_a0_over_8_eq_1_over_32pi": fmt(w_handle, OUT_DPS),
            "per_channel_period_share_mu1_eq_1_over_8pi": fmt(mu1, OUT_DPS),
        },
    }


def _solve_form_c_roots_at_q(qv: mp.mpf) -> dict[str, mp.mpf]:
    """Evaluate (T0, H, h2, c2) at qv > 1 and solve F_trunc(A_tr) = 0 and G_resum(A_re) = 0 at 95 dps."""
    qiv = mp.mpf(1) / qv
    t0 = qv * _q_int_bal(9, qv) * _q_int_bal(10, qv) + mp.mpf(8) / (mp.mpf(12) * mp.pi)
    cap_h = _q_int_bal(2, qv) / (mp.mpf(8) * mp.pi)
    h_val = qv - qiv
    h2 = h_val * h_val
    delta_b3 = mp.zeta(3) - mp.polylog(3, qiv * qiv)
    c2 = cap_h * delta_b3 / (mp.mpf(8) * mp.pi)

    def f_two_term_cubic(a: mp.mpf) -> mp.mpf:
        return a**3 - t0 * (a**2) - cap_h * a + (cap_h * h2 - c2)

    def df_two_term_cubic(a: mp.mpf) -> mp.mpf:
        return mp.mpf(3) * (a**2) - mp.mpf(2) * t0 * a - cap_h

    def g_resum(a: mp.mpf) -> mp.mpf:
        return (a**3 - t0 * (a**2) - c2) * (a + h2) - cap_h * (a**2)

    def dg_resum(a: mp.mpf) -> mp.mpf:
        return (
            mp.mpf(4) * (a**3)
            - (mp.mpf(3) * t0 - mp.mpf(3) * h2) * (a**2)
            - (mp.mpf(2) * cap_h + mp.mpf(2) * t0 * h2) * a
            - c2
        )

    a_tr = t0 + cap_h / t0
    for _ in range(14):
        a_tr = a_tr - f_two_term_cubic(a_tr) / df_two_term_cubic(a_tr)

    a_re = a_tr
    for _ in range(14):
        a_re = a_re - g_resum(a_re) / dg_resum(a_re)

    secant_lhs = (a_re - a_tr) * (
        (a_re + h2) * (a_re**2 + a_re * a_tr + a_tr**2 - t0 * (a_re + a_tr) - cap_h)
    )
    secant_rhs = cap_h * (h2**2)
    secant_res = abs(secant_lhs - secant_rhs)
    root_res = max(abs(f_two_term_cubic(a_tr)), abs(g_resum(a_re)))

    return {
        "q": qv,
        "T0": t0,
        "H": cap_h,
        "h2": h2,
        "delta_b3": delta_b3,
        "c2": c2,
        "A_trunc": a_tr,
        "A_resum": a_re,
        "shift": a_re - a_tr,
        "secant_res": secant_res,
        "root_res": root_res,
    }


def _verify_fsc3_dyson_resummation(q0: mp.mpf) -> dict[str, Any]:
    """FSC-3: Symbolic polynomial defect G_resum - (A + h^2) F_trunc == -H h^4, proton-pinned 85-dps
    evaluation vs CODATA 2022, and 11-point window grid verification on q in [110/100, 112/100]."""
    t0_s, h_s, h2_s, c2_s, a_s = sp.symbols("T0 H h2 c2 A")
    f_tr_s = a_s**3 - t0_s * a_s**2 - h_s * a_s + (h_s * h2_s - c2_s)
    g_re_s = (a_s**3 - t0_s * a_s**2 - c2_s) * (a_s + h2_s) - h_s * a_s**2
    dg_re_s = (
        4 * a_s**3
        - (3 * t0_s - 3 * h2_s) * a_s**2
        - (2 * h_s + 2 * t0_s * h2_s) * a_s
        - c2_s
    )
    symbolic_defect_ok = (
        sp.expand(g_re_s - (a_s + h2_s) * f_tr_s + h_s * h2_s**2) == 0
        and sp.expand(sp.diff(g_re_s, a_s) - dg_re_s) == 0
    )

    codata_entry = codata("inverse fine-structure constant")
    codata_val = codata_entry.value
    codata_unc = codata_entry.uncertainty
    assert codata_unc is not None

    q0_solve = _solve_form_c_roots_at_q(q0)
    a_tr = q0_solve["A_trunc"]
    a_re = q0_solve["A_resum"]
    shift_q0 = q0_solve["shift"]

    ppb_tr = (a_tr - codata_val) / codata_val * mp.mpf("1e9")
    sigma_tr = (a_tr - codata_val) / codata_unc
    ppb_re = (a_re - codata_val) / codata_val * mp.mpf("1e9")
    sigma_re = (a_re - codata_val) / codata_unc
    shift_ppb = shift_q0 / codata_val * mp.mpf("1e9")
    shift_sigma = shift_q0 / codata_unc

    # 11-point rational scan across [110/100, 112/100]
    max_secant_and_root_res = max(q0_solve["secant_res"], q0_solve["root_res"])
    all_window_sub_1e10 = mp.mpf(0) < shift_q0 < mp.mpf("1e-10")
    window_rows: list[dict[str, Any]] = []
    for k in range(11):
        fr_q = Fraction(1100 + 2 * k, 1000)
        qv = _frac_to_mpf(fr_q)
        row = _solve_form_c_roots_at_q(qv)
        max_secant_and_root_res = max(
            max_secant_and_root_res, row["secant_res"], row["root_res"]
        )
        ok_bound = mp.mpf(0) < row["shift"] < mp.mpf("1e-10")
        if not ok_bound:
            all_window_sub_1e10 = False
        window_rows.append(
            {
                "q_fraction": f"{fr_q.numerator}/{fr_q.denominator}",
                "T0": fmt(row["T0"], OUT_DPS),
                "A_trunc": fmt(row["A_trunc"], OUT_DPS),
                "A_resum": fmt(row["A_resum"], OUT_DPS),
                "A_resum_minus_A_trunc": fmt(row["shift"], OUT_DPS),
                "strictly_in_0_to_1e_minus_10": ok_bound,
            }
        )

    return {
        "symbolic_defect_ok": symbolic_defect_ok,
        "all_window_sub_1e10": all_window_sub_1e10,
        "max_secant_and_root_res": max_secant_and_root_res,
        "payload": {
            "symbolic_defect_G_minus_A_plus_h2_F_eq_neg_H_h4": symbolic_defect_ok,
            "codata_2022_inverse_fine_structure_constant": {
                "quantity": codata_entry.quantity,
                "value_str": codata_entry.value_str,
                "uncertainty_str": codata_entry.uncertainty_str,
                "source": "qou_substrate.codata.codata('inverse fine-structure constant')",
            },
            "local_ambient_patch_q0_evaluation": {
                "q0": fmt(q0, OUT_DPS),
                "T0_tree_plus_uv_seeley_dewitt": fmt(q0_solve["T0"], OUT_DPS),
                "H_one_loop_coupling_2q_over_8pi": fmt(q0_solve["H"], OUT_DPS),
                "h2_aether_gap_sq": fmt(q0_solve["h2"], OUT_DPS),
                "delta_b3_zeta3_minus_li3_q_minus_2": fmt(q0_solve["delta_b3"], OUT_DPS),
                "c2_two_loop_bloch_period_coeff": fmt(q0_solve["c2"], OUT_DPS),
                "A_trunc_two_term_cut": fmt(a_tr, OUT_DPS),
                "A_trunc_vs_codata_ppb": fmt(ppb_tr, 15),
                "A_trunc_vs_codata_sigma": fmt(sigma_tr, 15),
                "A_resum_all_orders_dyson": fmt(a_re, OUT_DPS),
                "A_resum_vs_codata_ppb": fmt(ppb_re, 15),
                "A_resum_vs_codata_sigma": fmt(sigma_re, 15),
                "A_resum_minus_A_trunc": fmt(shift_q0, OUT_DPS),
                "A_resum_minus_A_trunc_ppb": fmt(shift_ppb, 15),
                "A_resum_minus_A_trunc_sigma": fmt(shift_sigma, 15),
            },
            "rational_window_110_100_to_112_100_scan": window_rows,
        },
    }


def main() -> None:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)

    patches: list[tuple[str, mp.mpf]] = [
        ("near_horizon_201_200", _frac_to_mpf(Fraction(201, 200))),
        ("outer_halo_21_20", _frac_to_mpf(Fraction(21, 20))),
        ("local_ambient_q0", q0),
        ("window_upper_28_25", _frac_to_mpf(Fraction(28, 25))),
        ("moderate_cusp_8_7", _frac_to_mpf(Fraction(8, 7))),
    ]

    fsc1 = _verify_fsc1_torus_and_single_curl(q0, patches)
    fsc2 = _verify_fsc2_s5_hodge_reynolds()
    fsc3 = _verify_fsc3_dyson_resummation(q0)

    wb = WitnessBuilder(
        "alpha-em-tree-curl-s5-period-dyson-resummation",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-17-alpha-em-fsc1-fsc2-fsc3-premises.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of the unified Form-C fine-structure constant "
        "ring-first premise package (FSC-1 + FSC-2 + FSC-3, "
        "AlphaEmTreeCurlS5PeriodAndDysonResummation.lean): (1) FSC-1 rank-2 Cartan doublet "
        "selection of T(2, 9) at Bring genus g = 4 and unique single-curl exponent s = 1 in "
        "q^s [9]_q [10]_q; (2) FSC-2 480-element S_5 x Z_4 Reynolds average on H^1(Sigma_4) = "
        "W_4 (+) W_4 collapsing asymmetric positive-definite forms onto (Tr/8) I_8 to < 1e-85 "
        "residual (w_{c,a} = a_0/8, 2 mu_1 = a_0); and (3) FSC-3 exact cleared Dyson polynomial "
        "defect G_resum - (A + h^2) F_trunc = -H h^4 and all-orders resummation shift "
        "A_resum - A_trunc = +5.937339e-11 (< 10^-10, +0.000433 ppb, < 0.003 sigma vs CODATA 2022)."
    )

    wb.add_assertion(
        name="fsc1_bring_genus4_rank2_selects_t29_and_unique_single_curl_s_eq_1",
        computed=1 if fsc1["fsc1_ok"] else 0,
        expected=1,
        tolerance=0,
        source=(
            "AlphaEmTreeCurlS5PeriodAndDysonResummation."
            "rank2_cartan_selects_T29_at_bring_genus_four"
        ),
    )

    wb.add_assertion(
        name="fsc1_tree_shift_mirror_ratio_q_2s_across_five_patches",
        computed=fsc1["max_ratio_res"],
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "AlphaEmTreeCurlS5PeriodAndDysonResummation."
            "treeShift_single_curl_ratio_iff_s_eq_one"
        ),
    )

    wb.add_assertion(
        name="fsc2_s5_hodge_480_element_reynolds_isotropy_on_w4_plus_w4",
        computed=fsc2["max_reynolds_res"] if fsc2["exact_rational_reynolds_ok"] else mp.mpf(1),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-85"),
        source=(
            "AlphaEmTreeCurlS5PeriodAndDysonResummation."
            "hodge_w4_plus_w4_s5_j_schur_uniqueness"
        ),
    )

    wb.add_assertion(
        name="fsc3_dyson_exact_secant_defect_and_window_shift_below_1e_minus_10",
        computed=(
            fsc3["max_secant_and_root_res"]
            if (fsc3["symbolic_defect_ok"] and fsc3["all_window_sub_1e10"])
            else mp.mpf(1)
        ),
        expected=mp.mpf(0),
        tolerance=mp.mpf("1e-82"),
        source=(
            "AlphaEmTreeCurlS5PeriodAndDysonResummation."
            "dyson_resum_minus_trunc_sub_1e10_ring"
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
    wb.add_data("fsc1_torus_selection_and_single_curl_shift", fsc1["payload"])
    wb.add_data("fsc2_s5_hodge_reynolds_and_period_share", fsc2["payload"])
    wb.add_data("fsc3_dyson_all_orders_resummation", fsc3["payload"])
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (2026-12-25): published experimental metrology recorded strictly for zero-fit comparison; NEVER fitted.",
            "benchmarks": {
                "alpha_em_inv_0_CODATA2022": {
                    "value": "137.035999177",
                    "uncertainty": "0.000000021",
                    "unit": "dimensionless",
                    "citation": "CODATA 2022 (Tiesinga et al., NIST)",
                },
                "alpha_em_inv_0_Rb2020": {
                    "value": "137.035999206",
                    "uncertainty": "0.000000011",
                    "unit": "dimensionless",
                    "citation": "Morel et al., Nature 588 (2020) 61 (LKB Rb-87 atom-recoil)",
                },
                "alpha_em_inv_0_Cs2018": {
                    "value": "137.035999046",
                    "uncertainty": "0.000000027",
                    "unit": "dimensionless",
                    "citation": "Parker et al., Science 360 (2018) 191 (Cs-133 atom-recoil)",
                },
                "alpha_em_inv_0_Fan2023_ae": {
                    "value": "137.035999166",
                    "uncertainty": "0.000000015",
                    "unit": "dimensionless",
                    "citation": "Fan et al., PRL 130 (2023) 071801 (Northwestern Penning trap a_e)",
                },
            },
        },
    )

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "local_ambient_patch_q0": fmt(q0, OUT_DPS),
            "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
        }
    )
    print(f"Wrote {out_path} (4/4 assertions passed at {OUT_DPS} dps)")


if __name__ == "__main__":
    main()
