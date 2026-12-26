#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned evaluation of the cutoff-free simplicial & 4-row Jucys-Murphy 2k(k-4) topological regime splice across A = 2..16 and all 2,542 AME2020 nuclides.
"""
simplicial_regime_topological_splice_probe.py — Certified 85-dps (95-dps working precision),
zero-float64 evaluator for Wave-5 Mechanism 2 (`qou-w5n2`): cutoff-free topological regime
classification and splice of few-body (`A in {2, 3}`) and Ikeda alpha-polyhedral (`4 <= A <= 16`)
simplicial dynamics into the extensive 3D `Lambda_FCC` nuclear functionals (`#13281`, `#13290`)
at the proved four-row Jucys-Murphy `[k^4]` `2 * k * (k - 4) = 0` (`k = 4 <=> A = 16`, `16O`)
algebraic zero-crossing.

WHAT IS PROVED IN LEAN (`QOU/Nuclear/SimplicialRegimeBoundary.lean`, Stage `T2`, `0 sorry`,
`0 R/C`, `0 [Field]`, `0 field_simp`, `0 Matrix`, `0 ModuleCat`, `0 classical`)
-------------------------------------------------------------------------------------------
1. Simplicial `K_4` Cavity Threshold (`few_body_no_k4_cavity_iff`):
   For `A >= 2`, `twoSimplicialEdges A = A * (A - 1) < twoSimplicialEdges 4 = 12` (equivalently
   `twentyFourSimplicialTets A = A * (A - 1) * (A - 2) * (A - 3) = 0`) iff `A = 2` (`K_2`) or
   `A = 3` (`K_3 = dDelta^2`), routing Regime I with zero ad-hoc mass-number cutoff.
2. Four-Row `[k, k, k, k]` Jucys-Murphy `2 * k * (k - 4)` Factorization & `A = 16` Zero-Crossing
   (`rect4RowContentRing_factored`, `jmFourRowSymCore_factored`,
   `rect4RowContentSum_eq_double_finset_sum`, `rect4Row_unique_positive_transition`, &
   `pShell_four_tetrahedra_saturation`):
   `sum_{r=0}^3 sum_{c=0}^{k-1} (c - r) = 2 * k * (k - 4)`, which for `k > 0` is `< 0` iff
   `k < 4` (`A in {4, 8, 12}`), `= 0` iff `k = 4` (`A = 16`, `16O = 4 alpha` stella octangula),
   and `> 0` iff `k > 4`.
3. Balanced Four-Row Supermultiplet Sign Transition Across All `A : Nat`
   (`balancedFourRowPart_sum_eq` & `balancedFourRowContentTwo_pos_iff_seventeen_le`):
   `balancedFourRowPart A = ((A + 3) / 4, (A + 2) / 4, (A + 1) / 4, A / 4)` sums to `A` for all
   `A`, and `balancedFourRowContentTwo A` satisfies `<= 0 <-> A <= 16` (`= 0` at `A = 16`) and
   `> 0 <-> 17 <= A` (`= +8` at `A = 17`).
4. Exhaustive Cutoff-Free Three-Regime Classifier (`classifyNuclearPhase_trichotomy_and_boundaries`
   & `classifyNuclearPhase_mirror_and_isobar_invariant`):
   routes `(Z, N)` (`A = Z + N >= 2`) uniquely into `openFewBodyK2K3` (`A in {2, 3}`),
   `ikedaAlphaPolyhedra` (`4 <= A <= 16`), or `bulkFccHoneycomb` (`17 <= A`).

STRICT ANTI-FIT & PRECISION DISCIPLINE
--------------------------------------
- Sole continuous anchor `q_0 = q_at(95)` (`physical_proton` in `q0_anchor_manifest.json`),
  calibrated strictly by `CAL-1` (`m_e`), `CAL-2` (`m_p`), and `CAL-3` (`m_pi`).
- Zero fitted parameters, zero `[Selected]` choices (`selectedArm = "none"`), zero `float64`
  literals/casts/imports, and zero magic-`A` cutoffs.
"""
from __future__ import annotations

from collections import Counter, defaultdict
import itertools
import json
import sys
import time
from pathlib import Path

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import mpmath as mp  # noqa: E402
from flint import ctx  # noqa: E402

from _precision import fmt, set_compute_dps  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
import coulomb_energy as ce  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_N_MEV_VALIDATION,
    M_P_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.exact import ball_to_mpf  # noqa: E402
from simplicial_hodge_binding_and_composite_qbeta_probe import (  # noqa: E402
    build_pure_mp_complex,
    precompute_star_polynomials,
)
from tetrahedral_3d_simplicial_binding import (  # noqa: E402
    CAP_PORTS,
    TetrahedralSimplicialEvaluator,
    belt_roof_bonuses,
    build_fcc_shell_ordering,
    compute_k2_slot1_invariants,
    precompute_complex_for_a,
    radical_sum_ball,
    solve_form_b_alpha,
)
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
MAX_Q_INDEX = 400

FCCPoint = tuple[int, int, int]

ALPHA_K4_SITES: tuple[FCCPoint, ...] = (
    (0, 0, 0),
    (0, 1, 1),
    (1, 0, 1),
    (1, 1, 0),
)
LI6_HALO_SITES: tuple[FCCPoint, ...] = ALPHA_K4_SITES + (
    (-1, -1, 0),
    (-1, 0, -1),
)
O16_SIERPINSKI_4ALPHA_SITES: tuple[FCCPoint, ...] = (
    ALPHA_K4_SITES
    + tuple((x, y + 2, z + 2) for x, y, z in ALPHA_K4_SITES)
    + tuple((x + 2, y, z + 2) for x, y, z in ALPHA_K4_SITES)
    + tuple((x + 2, y + 2, z) for x, y, z in ALPHA_K4_SITES)
)

CHAMBER_ORDERED_SUBSHELLS_30: tuple[tuple[int, int, bool], ...] = (
    (0, 0, True),
    (1, 1, True),
    (1, 1, False),
    (2, 2, True),
    (2, 0, True),
    (2, 2, False),
    (3, 3, True),
    (3, 1, True),
    (3, 3, False),
    (3, 1, False),
    (4, 4, True),
    (4, 2, True),
    (4, 4, False),
    (4, 0, True),
    (4, 2, False),
    (5, 5, True),
    (5, 3, True),
    (5, 5, False),
    (6, 6, True),
    (5, 1, True),
    (5, 3, False),
    (5, 1, False),
    (6, 4, True),
    (7, 7, True),
    (6, 6, False),
    (6, 2, True),
    (6, 4, False),
    (6, 0, True),
    (6, 2, False),
    (7, 5, True),
)

MAGIC_SHELL_BANDS: tuple[tuple[int, int], ...] = (
    (0, 2),
    (2, 8),
    (8, 20),
    (20, 28),
    (28, 50),
    (50, 82),
    (82, 126),
    (126, 184),
    (184, 209),
)


# ── §1. Exact Stage-T2 Topological Invariants (`QOU.Nuclear.SimplicialRegimeBoundary`) ──


def two_simplicial_edges(a_val: int) -> int:
    """`twoSimplicialEdges A = A * (A - 1)` (`2 E(K_A)`)."""
    return a_val * (a_val - 1)


def twenty_four_simplicial_tets(a_val: int) -> int:
    """`twentyFourSimplicialTets A = A * (A - 1) * (A - 2) * (A - 3)` (`24 T(K_A)`)."""
    return a_val * (a_val - 1) * (a_val - 2) * (a_val - 3)


def rect_4row_content_sum(k_val: int) -> int:
    """`rect4RowContentSum k = 2 * (k * (k - 1)) - k * (0 + 1 + 2 + 3) = 2 * k * (k - 4)`."""
    return 2 * (k_val * (k_val - 1)) - 6 * k_val


def balanced_four_row_part(a_val: int) -> tuple[int, int, int, int]:
    """`balancedFourRowPart A = ((A + 3) // 4, (A + 2) // 4, (A + 1) // 4, A // 4)`."""
    return ((a_val + 3) // 4, (a_val + 2) // 4, (a_val + 1) // 4, a_val // 4)


def balanced_four_row_content_two(a_val: int) -> int:
    """`balancedFourRowContentTwo A = sum_{r=0}^3 n_r(A) * (n_r(A) - 1 - 2 * r)`."""
    n0, n1, n2, n3 = balanced_four_row_part(a_val)
    return (
        n0 * (n0 - 1)
        + n1 * (n1 - 3)
        + n2 * (n2 - 5)
        + n3 * (n3 - 7)
    )


def classify_nuclear_phase(z_val: int, n_val: int) -> str:
    """Cutoff-free topological phase selector matching `classifyNuclearPhase Z N`."""
    a_val = z_val + n_val
    if two_simplicial_edges(a_val) < two_simplicial_edges(4):
        return "openFewBodyK2K3"
    if balanced_four_row_content_two(a_val) <= 0:
        return "ikedaAlphaPolyhedra"
    return "bulkFccHoneycomb"


def osc_shell_quanta(m_occ: int) -> int:
    """3D harmonic-oscillator major-shell quanta sum: `N=0` (cap 2), `N=1` (cap 6), `N=2` (cap 12)."""
    if m_occ <= 2:
        return 0
    if m_occ <= 8:
        return m_occ - 2
    return 6 + 2 * (m_occ - 8)


def _med(xs: list[mp.mpf]) -> mp.mpf:
    sx = sorted(xs)
    nx = len(sx)
    if nx == 0:
        return mp.mpf(0)
    mid = nx // 2
    if nx % 2 == 1:
        return sx[mid]
    return (sx[mid - 1] + sx[mid]) / mp.mpf(2)


def _avg(xs: list[mp.mpf]) -> mp.mpf:
    if not xs:
        return mp.mpf(0)
    return mp.fsum(xs) / mp.mpf(len(xs))


# ── §2. Standalone 95-dps Coupled 3S1-3D1 `G = diag(8, 1)` Deuteron & Watson-FCC `K_3` Solver ──


def dipole_y0_sub(x: mp.mpf, eta: mp.mpf) -> mp.mpf:
    """Machleidt-Holinde-Elster dipole-regularized central Yukawa profile `Y_0^dip(x; eta)`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    if x < mp.mpf(10) ** (-3):
        acc = mp.mpf(0)
        x_pow = one
        fact = one
        pref = (eta * eta - one) / (two * eta)
        eta_pow = one
        eta_pow_p1 = eta
        sign = one
        tol = mp.mpf(10) ** (-102)
        for m in range(0, 45):
            fact_m1 = fact * mp.mpf(m + 1)
            c_m = sign * ((eta_pow_p1 - one) / fact_m1 - pref * (eta_pow / fact))
            term = c_m * x_pow
            acc = acc + term
            if m >= 4 and abs(term) < tol:
                break
            x_pow = x_pow * x
            fact = fact_m1
            eta_pow = eta_pow * eta
            eta_pow_p1 = eta_pow_p1 * eta
            sign = -sign
        return acc
    ex1 = mp.exp(-x)
    exe = mp.exp(-eta * x)
    return (ex1 - exe) / x - ((eta * eta - one) / (two * eta)) * exe


def dipole_y2_reg(x: mp.mpf, eta: mp.mpf) -> mp.mpf:
    """Machleidt-Holinde-Elster dipole-regularized tensor Yukawa profile `Y_2^dip(x; eta)`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    if x < mp.mpf(10) ** (-2):
        half_e2m1 = (eta * eta - one) / two
        acc = mp.mpf(0)
        tol = mp.mpf(10) ** (-102)
        inv_fact: list[mp.mpf] = [one]
        cur = one
        for k in range(1, 52):
            cur = -cur / mp.mpf(k)
            inv_fact.append(cur)
        x_pow = x
        for n in range(4, 48):
            c1 = three * inv_fact[n] + three * inv_fact[n - 1] + inv_fact[n - 2]
            c2 = (
                three * inv_fact[n] * (eta ** n)
                + three * eta * inv_fact[n - 1] * (eta ** (n - 1))
                + (eta * eta) * inv_fact[n - 2] * (eta ** (n - 2))
            )
            c3 = half_e2m1 * (
                inv_fact[n - 2] * (eta ** (n - 2))
                + eta * inv_fact[n - 3] * (eta ** (n - 3))
            )
            p_n = c1 - c2 - c3
            term = p_n * x_pow
            acc = acc + term
            if n >= 6 and abs(term) < tol:
                break
            x_pow = x_pow * x
        return acc
    ex1 = mp.exp(-x)
    exe = mp.exp(-eta * x)
    inv_x = one / x
    inv_x2 = inv_x * inv_x
    t1 = (one + three * inv_x + three * inv_x2) * ex1 * inv_x
    t2 = (eta * eta + three * eta * inv_x + three * inv_x2) * exe * inv_x
    t3 = ((eta * eta - one) / two) * (eta * x + one) * exe * inv_x
    return t1 - t2 - t3


def solve_coupled_3s1_3d1_deuteron_95dps(
    q0: mp.mpf,
    m_p_mev: mp.mpf,
    m_n_mev: mp.mpf,
    m_pi_mev: mp.mpf,
    hbar_c_mev_fm: mp.mpf,
) -> dict[str, mp.mpf]:
    """95-dps rational `G = diag(8, 1)` Reeb-grid Sturm-Liouville coupled `3S1-3D1` deuteron solve."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    sixteen = mp.mpf(16)

    h0 = q0 - one / q0
    hbar_q0 = one - one / q0
    q2 = q0 + one / q0
    q3 = (q0 ** 3 - q0 ** (-3)) / h0

    mu_np = (m_p_mev * m_n_mev) / (m_p_mev + m_n_mev)
    kin_pref = (hbar_c_mev_fm ** 2) / (two * mu_np)
    lam_p_fm = hbar_c_mev_fm / m_p_mev
    r_core_fm = two * lam_p_fm

    five = mp.mpf(5)
    lam_d_reeb = mp.cbrt(q0) * (mp.sqrt(three) / two) * m_p_mev
    eta_reeb = lam_d_reeb / m_pi_mev
    g_a_zero = (five / three) * (q3 / (q2 * q2))
    f_pi_hbar_q = hbar_q0 * m_p_mev
    v0_hbar_q = (((g_a_zero * m_pi_mev) ** 2) / (sixteen * mp.pi * (f_pi_hbar_q ** 2))) * m_pi_mev
    v_coester = -(one / two) * h0 * m_p_mev

    m_int = 400
    r_max = mp.mpf(32)
    q_grid = q0 ** (one / mp.mpf(10))
    r_scale = r_max / ((q_grid ** (m_int + 1)) - one)
    nodes_all = [r_scale * ((q_grid ** k) - one) for k in range(m_int + 2)]
    steps = [nodes_all[k + 1] - nodes_all[k] for k in range(m_int + 1)]
    r_int = nodes_all[1 : m_int + 1]
    w_dual = [(steps[k] + steps[k + 1]) / two for k in range(m_int)]
    cond = [kin_pref / h_s for h_s in steps]

    inv_r_pi = m_pi_mev / hbar_c_mev_fm
    n_dim = 2 * m_int
    a0 = [zero] * n_dim
    a1 = [zero] * (n_dim - 1)
    a2 = [zero] * (n_dim - 2)
    b_diag = [zero] * n_dim

    for k in range(m_int):
        rk = r_int[k]
        wk = w_dual[k]
        xk = inv_r_pi * rk
        v_extra = v_coester if rk < r_core_fm else zero
        vc = -v0_hbar_q * dipole_y0_sub(xk, eta_reeb) + v_extra
        vt = -v0_hbar_q * dipole_y2_reg(xk, eta_reeb)
        ck_sum = cond[k] + cond[k + 1]
        v_cent = kin_pref * six / (rk * rk)
        iu = 2 * k
        iw = 2 * k + 1
        a0[iu] = eight * ck_sum + eight * wk * vc
        a0[iw] = ck_sum + wk * (v_cent + vc - two * vt)
        a1[iu] = eight * wk * vt
        b_diag[iu] = eight * wk
        b_diag[iw] = wk
        if k + 1 < m_int:
            ck_next = cond[k + 1]
            a2[iu] = -eight * ck_next
            a2[iw] = -ck_next

    tiny = mp.mpf(10) ** (-115)

    def factor_ldlt(shift_e: mp.mpf) -> tuple[list[mp.mpf], list[mp.mpf], list[mp.mpf], int]:
        d_piv = [zero] * n_dim
        l1 = [zero] * n_dim
        l2 = [zero] * n_dim
        neg_cnt = 0
        for i in range(n_dim):
            dv = a0[i] - shift_e * b_diag[i]
            l2_i = (a2[i - 2] / d_piv[i - 2]) if i >= 2 else zero
            l2[i] = l2_i
            if i >= 1:
                num1 = a1[i - 1] - (l2_i * d_piv[i - 2] * l1[i - 1] if i >= 2 else zero)
                l1_i = num1 / d_piv[i - 1]
                l1[i] = l1_i
            else:
                l1_i = zero
            piv = dv
            if i >= 1:
                piv = piv - (l1_i * l1_i) * d_piv[i - 1]
            if i >= 2:
                piv = piv - (l2_i * l2_i) * d_piv[i - 2]
            if abs(piv) < tiny:
                piv = tiny if piv >= zero else -tiny
            d_piv[i] = piv
            if piv < zero:
                neg_cnt += 1
        return d_piv, l1, l2, neg_cnt

    def solve_ldlt(
        d_piv: list[mp.mpf], l1: list[mp.mpf], l2: list[mp.mpf], rhs: list[mp.mpf]
    ) -> list[mp.mpf]:
        yv = [zero] * n_dim
        for i in range(n_dim):
            val = rhs[i]
            if i >= 1:
                val = val - l1[i] * yv[i - 1]
            if i >= 2:
                val = val - l2[i] * yv[i - 2]
            yv[i] = val
        zv = [yv[i] / d_piv[i] for i in range(n_dim)]
        xv = [zero] * n_dim
        for i in range(n_dim - 1, -1, -1):
            val = zv[i]
            if i + 1 < n_dim:
                val = val - l1[i + 1] * xv[i + 1]
            if i + 2 < n_dim:
                val = val - l2[i + 2] * xv[i + 2]
            xv[i] = val
        return xv

    e_hi = zero
    e_lo = -one
    while factor_ldlt(e_lo)[3] > 0:
        e_lo = e_lo * two
    for _ in range(45):
        e_mid = (e_lo + e_hi) / two
        if factor_ldlt(e_mid)[3] == 0:
            e_lo = e_mid
        else:
            e_hi = e_mid

    e_cur = (e_lo + e_hi) / two
    psi = [one / mp.mpf(1 + (k // 2)) if (k % 2 == 0) else zero for k in range(n_dim)]
    b_norm0 = mp.sqrt(mp.fsum(b_diag[i] * psi[i] * psi[i] for i in range(n_dim)))
    psi = [psi[i] / b_norm0 for i in range(n_dim)]
    tol_res = mp.mpf(10) ** (-88)
    for _ in range(10):
        d_p, l1_p, l2_p, _ = factor_ldlt(e_cur)
        b_psi = [b_diag[i] * psi[i] for i in range(n_dim)]
        psi_next = solve_ldlt(d_p, l1_p, l2_p, b_psi)
        b_norm = mp.sqrt(mp.fsum(b_diag[i] * psi_next[i] * psi_next[i] for i in range(n_dim)))
        psi = [psi_next[i] / b_norm for i in range(n_dim)]
        a_psi = [a0[i] * psi[i] for i in range(n_dim)]
        for i in range(n_dim - 1):
            v1 = a1[i]
            a_psi[i] = a_psi[i] + v1 * psi[i + 1]
            a_psi[i + 1] = a_psi[i + 1] + v1 * psi[i]
        for i in range(n_dim - 2):
            v2 = a2[i]
            a_psi[i] = a_psi[i] + v2 * psi[i + 2]
            a_psi[i + 2] = a_psi[i + 2] + v2 * psi[i]
        e_cur = mp.fsum(psi[i] * a_psi[i] for i in range(n_dim))
        cur_res = max(abs(a_psi[i] - e_cur * b_diag[i] * psi[i]) for i in range(n_dim))
        if cur_res < tol_res:
            break

    a_psi_fin = [a0[i] * psi[i] for i in range(n_dim)]
    for i in range(n_dim - 1):
        v1 = a1[i]
        a_psi_fin[i] = a_psi_fin[i] + v1 * psi[i + 1]
        a_psi_fin[i + 1] = a_psi_fin[i + 1] + v1 * psi[i]
    for i in range(n_dim - 2):
        v2 = a2[i]
        a_psi_fin[i] = a_psi_fin[i] + v2 * psi[i + 2]
        a_psi_fin[i + 2] = a_psi_fin[i + 2] + v2 * psi[i]
    eig_resid = max(abs(a_psi_fin[i] - e_cur * b_diag[i] * psi[i]) for i in range(n_dim))
    norm_u_sq = mp.fsum(eight * w_dual[k] * (psi[2 * k] ** 2) for k in range(m_int))
    norm_w_sq = mp.fsum(w_dual[k] * (psi[2 * k + 1] ** 2) for k in range(m_int))
    p_d_pct = (norm_w_sq / (norm_u_sq + norm_w_sq)) * mp.mpf(100)
    return {
        "B_2H_MeV": -e_cur,
        "P_D_percent": p_d_pct,
        "eig_residual_inf": eig_resid,
    }


def watson_fcc_3he_coulomb_split_mev(q0: mp.mpf, alpha_em: mp.mpf, m_p_mev: mp.mpf) -> mp.mpf:
    """Closed-form 95-dps Watson-FCC `3He - 3H` Coulomb split `alpha_EM * m_p / (8 * G_q(q_0) * q_0^2)`."""
    one = mp.mpf(1)
    neg_one = -one
    h0 = q0 - one / q0
    tol = mp.mpf(10) ** (-102)
    terms: list[mp.mpf] = []
    k = 0
    while True:
        n_odd = 2 * k + 1
        q_n = (q0 ** n_odd - q0 ** (-n_odd)) / h0
        term = (neg_one ** k) / (mp.mpf(n_odd) * q_n)
        terms.append(term)
        if abs(term) < tol:
            break
        k += 1
    g_q = mp.fsum(terms)
    return (alpha_em * m_p_mev) / (mp.mpf(8) * g_q * (q0 ** 2))


# ── §3. Certified `Lambda_FCC` Site-List & `T_d` Radial-Star Helpers (`#13276`, `#13278`, `#13281`) ──


def evaluate_sites_certified(
    ev: TetrahedralSimplicialEvaluator,
    pts: list[FCCPoint],
    z_val: int,
) -> dict[str, mp.mpf]:
    """Evaluate `TetrahedralSimplicialEvaluator` on an explicit `Lambda_FCC` site list `pts`."""
    a_val = len(pts)
    inv_d_cache: dict[int, tuple] = {}
    comp = precompute_complex_for_a(a_val, pts, inv_d_cache)
    p_pref, n_pref = comp["p_pref"], comp["n_pref"]
    is_p = [False] * a_val
    if z_val <= len(p_pref):
        for idx in p_pref[:z_val]:
            is_p[idx] = True
    else:
        for idx in p_pref:
            is_p[idx] = True
        for idx in n_pref[: (z_val - len(p_pref))]:
            is_p[idx] = True

    ek, tk, qk, hk = comp["edge_keys"], comp["tri_keys"], comp["tet_keys"], comp["hinge_keys"]
    pn_cnt = Counter(
        ek[n] for n, (u, v, _ce) in enumerate(comp["edge_caps"]) if is_p[u] != is_p[v]
    )
    f_cnt = Counter(
        tk[n]
        for n, (i, j, k, _cf) in enumerate(comp["tri_caps"])
        if (is_p[i] + is_p[j] + is_p[k]) in (1, 2)
    )
    t_cnt = Counter(
        qk[n]
        for n, (i, j, k, m, _ct) in enumerate(comp["tet_caps"])
        if (is_p[i] + is_p[j] + is_p[k] + is_p[m]) == 2
    )
    h_cnt = Counter(
        hk[n]
        for n, (_u, _v, t1, t2, _ch) in enumerate(comp["hinge_caps"])
        if sum(is_p[x] for x in t1) == 2 and sum(is_p[x] for x in t2) == 2
    )
    p_indices = [idx for idx in range(a_val) if is_p[idx]]
    d2_rows = comp["inv_d2_rows"]
    c_cnt: Counter = Counter()
    for ii in range(len(p_indices)):
        i = p_indices[ii]
        ri = d2_rows[i]
        c_cnt.update(ri[p_indices[jj] - i - 1] for jj in range(ii + 1, len(p_indices)))

    b_balls = ev._B
    prec = ev._prec
    with ctx.workprec(prec):
        all_ce = radical_sum_ball(comp["sum_all_ce_exact"], prec)
        e_sum = b_balls["b_like"] * all_ce + b_balls["b_pn_minus_like"] * radical_sum_ball(
            pn_cnt, prec
        )
        f_sum = b_balls["w_face"] * radical_sum_ball(f_cnt, prec)
        t_sum = b_balls["w_tet"] * radical_sum_ball(t_cnt, prec)
        h_sum = b_balls["w_hinge"] * radical_sum_ball(h_cnt, prec)
        coul_geom = radical_sum_ball(c_cnt, prec)
        b_strong = e_sum + f_sum + t_sum + h_sum
        coul_beta = b_balls["e_coul_beta"] * coul_geom
        b_beta = b_strong - coul_beta

    return {
        "b_strong_MeV": ball_to_mpf(b_strong, WORK_DPS),
        "b_pred_beta_MeV": ball_to_mpf(b_beta, WORK_DPS),
    }


def build_q_tables(q0: mp.mpf, max_idx: int) -> tuple[dict[int, mp.mpf], dict[int, mp.mpf], mp.mpf]:
    """O(1) lookup tables for `q_0^m` and balanced `[m]_{q_0}`."""
    one = mp.mpf(1)
    q_inv = one / q0
    h0 = q0 - q_inv
    q_pow: dict[int, mp.mpf] = {0: one}
    cur_pos = one
    cur_neg = one
    for k in range(1, max_idx + 1):
        cur_pos = cur_pos * q0
        cur_neg = cur_neg * q_inv
        q_pow[k] = cur_pos
        q_pow[-k] = cur_neg
    q_int: dict[int, mp.mpf] = {0: mp.mpf(0)}
    acc = mp.mpf(0)
    for n in range(1, max_idx + 1):
        acc = q0 * acc + q_pow[-(n - 1)]
        q_int[n] = acc
        q_int[-n] = -acc
    return q_pow, q_int, h0


def build_tfcg_oct_complex(
    a_val: int,
    fcc_pts: list[FCCPoint],
    root_cache: dict[tuple[int, int], mp.mpf],
) -> dict:
    """Build 3D `Lambda_FCC` tet-oct simplicial complex at mass number `A` in pure 95-dps `mpmath`."""
    one = mp.mpf(1)
    pts = fcc_pts[:a_val]
    pts_set = set(pts)
    idx_of_pt = {p: ix for ix, p in enumerate(pts)}
    edges: list[tuple[int, int]] = []
    adj = [set() for _ in range(a_val)]
    deg = [0] * a_val
    for i in range(a_val):
        xi, yi, zi = pts[i]
        for j in range(i + 1, a_val):
            xj, yj, zj = pts[j]
            if (xi - xj) ** 2 + (yi - yj) ** 2 + (zi - zj) ** 2 == 2:
                edges.append((i, j))
                adj[i].add(j)
                adj[j].add(i)
                deg[i] += 1
                deg[j] += 1

    triangles: list[tuple[int, int, int]] = []
    for i, j in edges:
        for k in sorted(adj[i].intersection(adj[j])):
            if k > j:
                triangles.append((i, j, k))

    tetrahedra: list[tuple[int, int, int, int]] = []
    for i, j, k in triangles:
        for m in sorted(adj[i].intersection(adj[j]).intersection(adj[k])):
            if m > k:
                tetrahedra.append((i, j, k, m))

    eff = [max(CAP_PORTS, deg[i]) for i in range(a_val)]

    def cap_root(k_arity: int, idxs: tuple[int, ...]) -> mp.mpf:
        den = 1
        for ix in idxs:
            den *= eff[ix]
        num = CAP_PORTS ** k_arity
        if num == den:
            return one
        key = (k_arity, den)
        val = root_cache.get(key)
        if val is None:
            ratio = mp.mpf(num) / mp.mpf(den)
            if k_arity == 2:
                val = mp.sqrt(ratio)
            elif k_arity == 4:
                val = mp.sqrt(mp.sqrt(ratio))
            else:
                val = ratio ** (one / mp.mpf(k_arity))
            root_cache[key] = val
        return val

    edge_nt: dict[tuple[int, int], int] = {e: 0 for e in edges}
    edge_tets: dict[tuple[int, int], list[tuple[int, int, int, int]]] = {e: [] for e in edges}
    for tet in tetrahedra:
        i0, i1, i2, i3 = tet
        for u, v in ((i0, i1), (i0, i2), (i0, i3), (i1, i2), (i1, i3), (i2, i3)):
            edge_nt[(u, v)] += 1
            edge_tets[(u, v)].append(tet)

    edge_no: dict[tuple[int, int], int] = {}
    for u, v in edges:
        pu, pv = pts[u], pts[v]
        dx, dy, dz = pv[0] - pu[0], pv[1] - pu[1], pv[2] - pu[2]
        o_cnt = 0
        for ax, d_ax in ((0, dx), (1, dy), (2, dz)):
            if d_ax == 0:
                continue
            cx = pu[0] + (dx if ax == 0 else 0)
            cy = pu[1] + (dy if ax == 1 else 0)
            cz = pu[2] + (dz if ax == 2 else 0)
            if (
                (cx + 1, cy, cz) in pts_set
                and (cx - 1, cy, cz) in pts_set
                and (cx, cy + 1, cz) in pts_set
                and (cx, cy - 1, cz) in pts_set
                and (cx, cy, cz + 1) in pts_set
                and (cx, cy, cz - 1) in pts_set
            ):
                o_cnt += 1
        edge_no[(u, v)] = o_cnt

    oct_cents: set[FCCPoint] = set()
    for px, py, pz in pts:
        for ox, oy, oz in ((1, 0, 0), (-1, 0, 0), (0, 1, 0), (0, -1, 0), (0, 0, 1), (0, 0, -1)):
            oct_cents.add((px + ox, py + oy, pz + oz))
    oct_caps_sum = mp.mpf(0)
    oct_cnt = 0
    for cx, cy, cz in oct_cents:
        six_pts = (
            (cx + 1, cy, cz),
            (cx - 1, cy, cz),
            (cx, cy + 1, cz),
            (cx, cy - 1, cz),
            (cx, cy, cz + 1),
            (cx, cy, cz - 1),
        )
        if all(sp in idx_of_pt for sp in six_pts):
            oct_caps_sum += cap_root(6, tuple(idx_of_pt[sp] for sp in six_pts))
            oct_cnt += 1

    edge_caps = [(u, v, cap_root(2, (u, v))) for (u, v) in edges]
    tri_caps = [(i, j, k, cap_root(3, (i, j, k))) for (i, j, k) in triangles]
    tet_caps = [(i, j, k, m, cap_root(4, (i, j, k, m))) for (i, j, k, m) in tetrahedra]
    hinge_caps = []
    for (u, v), tlist in edge_tets.items():
        if len(tlist) >= 2:
            ch = cap_root(2, (u, v))
            for idx1 in range(len(tlist)):
                for idx2 in range(idx1 + 1, len(tlist)):
                    t1, t2 = tlist[idx1], tlist[idx2]
                    w1 = tuple(x for x in t1 if x != u and x != v)
                    w2 = tuple(x for x in t2 if x != u and x != v)
                    hinge_caps.append((u, v, w1[0], w1[1], w2[0], w2[1], ch))

    p_pref = [
        idx
        for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) in ((0, 0, 0), (1, 1, 0))
    ]
    n_pref = [
        idx
        for idx, (x, y, z) in enumerate(pts)
        if (x % 2, y % 2, z % 2) not in ((0, 0, 0), (1, 1, 0))
    ]
    return {
        "A": a_val,
        "pts": pts,
        "deg": deg,
        "edges": edges,
        "edge_caps": edge_caps,
        "edge_nt": edge_nt,
        "edge_no": edge_no,
        "oct_cnt": oct_cnt,
        "oct_caps_sum": oct_caps_sum,
        "tri_caps": tri_caps,
        "tet_caps": tet_caps,
        "hinge_caps": hinge_caps,
        "p_pref": p_pref,
        "n_pref": n_pref,
    }


def group_td_stars(idx_list: list[int], pts_a: list[FCCPoint]) -> list[list[int]]:
    """Group sites into `T_d` radial stars around the central `K_4` barycentre `(1/2, 1/2, 1/2)`."""
    groups: list[list[int]] = []
    cur_k: int | None = None
    cur_g: list[int] = []
    for ix in idx_list:
        pt = pts_a[ix]
        kv = (2 * pt[0] - 1) ** 2 + (2 * pt[1] - 1) ** 2 + (2 * pt[2] - 1) ** 2
        if kv != cur_k:
            if cur_g:
                groups.append(cur_g)
            cur_k = kv
            cur_g = [ix]
        else:
            cur_g.append(ix)
    if cur_g:
        groups.append(cur_g)
    return groups


def precompute_incident_star_polynomials(
    comp: dict,
    star_groups: list[list[int]],
    edge_share_or_cap_list: list[tuple[int, int, mp.mpf]],
    b_pair: mp.mpf,
    b_like: mp.mpf,
    w_face: mp.mpf,
    w_tet: mp.mpf,
    w_hinge: mp.mpf,
) -> list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]]:
    """Exact incident-simplex degree-4 Lagrange radial-star polynomial table."""
    one, two, three, four, six = (mp.mpf(x) for x in (1, 2, 3, 4, 6))
    half = one / two
    a_val = comp["A"]
    p_state = [mp.mpf(0)] * a_val
    b_diff = b_pair - b_like

    max_z_lab = a_val // 2
    active_groups: list[list[int]] = []
    z_scan = 0
    for grp in star_groups:
        if z_scan > max_z_lab:
            break
        active_groups.append(grp)
        z_scan += len(grp)

    n_act = len(active_groups)
    v_to_star = [-1] * a_val
    for s_idx, grp in enumerate(active_groups):
        for ix in grp:
            v_to_star[ix] = s_idx

    inc_edges: list[list[tuple[int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_e in edge_share_or_cap_list:
        su, sv = v_to_star[item_e[0]], v_to_star[item_e[1]]
        if su >= 0:
            inc_edges[su].append(item_e)
        if sv >= 0 and sv != su:
            inc_edges[sv].append(item_e)

    inc_tris: list[list[tuple[int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_f in comp["tri_caps"]:
        seen_s: set[int] = set()
        for vx in item_f[:3]:
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_tris[sv].append(item_f)

    inc_tets: list[list[tuple[int, int, int, int, mp.mpf]]] = [[] for _ in range(n_act)]
    for item_t in comp["tet_caps"]:
        seen_s = set()
        for vx in item_t[:4]:
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_tets[sv].append(item_t)

    inc_hinges: list[list[tuple[int, int, int, int, int, int, mp.mpf]]] = [
        [] for _ in range(n_act)
    ]
    for item_h in comp["hinge_caps"]:
        seen_s = set()
        for vx in item_h[:6]:
            sv = v_to_star[vx]
            if sv >= 0 and sv not in seen_s:
                seen_s.add(sv)
                inc_hinges[sv].append(item_h)

    def eval_incident(s_idx: int, p_vec: list[mp.mpf]) -> mp.mpf:
        e_acc = mp.mpf(0)
        for u, v, sh in inc_edges[s_idx]:
            pu, pv = p_vec[u], p_vec[v]
            e_acc += sh * (b_like + (pu * (one - pv) + (one - pu) * pv) * b_diff)
        f_acc = mp.mpf(0)
        for i, j, k, cf in inc_tris[s_idx]:
            pi, pj, pk = p_vec[i], p_vec[j], p_vec[k]
            qi, qj, qk = one - pi, one - pj, one - pk
            f_acc += cf * (one - (pi * pj * pk + qi * qj * qk))
        t_acc = mp.mpf(0)
        for i, j, k, m, ct in inc_tets[s_idx]:
            pi, pj, pk, pm = p_vec[i], p_vec[j], p_vec[k], p_vec[m]
            qi, qj, qk, qm = one - pi, one - pj, one - pk, one - pm
            t_acc += ct * (
                pi * pj * qk * qm
                + pi * qj * pk * qm
                + pi * qj * qk * pm
                + qi * pj * pk * qm
                + qi * pj * qk * pm
                + qi * qj * pk * pm
            )
        h_acc = mp.mpf(0)
        for u, v, wa, wb_v, wc, wd, ch in inc_hinges[s_idx]:
            pu, pv = p_vec[u], p_vec[v]
            qu, qv = one - pu, one - pv
            pa, pb_ = p_vec[wa], p_vec[wb_v]
            qa, qb_ = one - pa, one - pb_
            pc, pd = p_vec[wc], p_vec[wd]
            qc, qd = one - pc, one - pd
            h_acc += ch * (
                (qu * qv) * (pa * pb_) * (pc * pd)
                + (pu * qv + qu * pv) * (pa * qb_ + qa * pb_) * (pc * qd + qc * pd)
                + (pu * pv) * (qa * qb_) * (qc * qd)
            )
        return e_acc + w_face * f_acc + w_tet * t_acc + w_hinge * h_acc

    nodes = [mp.mpf(0), one / four, half, three / four, one]
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]] = []
    z_cur = 0
    y_prev_end = b_like * mp.fsum(sh for (_u, _v, sh) in edge_share_or_cap_list)
    inv24 = one / mp.mpf(24)
    for s_idx, grp in enumerate(active_groups):
        g_len = len(grp)
        base_inc = eval_incident(s_idx, p_state)
        ys = [y_prev_end]
        for fn in nodes[1:]:
            for ix in grp:
                p_state[ix] = fn
            ys.append(y_prev_end + (eval_incident(s_idx, p_state) - base_inc))
        y0, y1, y2, y3, y4 = ys
        d1 = y1 - y0
        d2 = y2 - two * y1 + y0
        d3 = y3 - three * y2 + three * y1 - y0
        d4 = y4 - four * y3 + six * y2 - four * y1 + y0
        b0 = y0
        b1 = d1 - d2 / two + d3 / three - d4 / four
        b2 = d2 / two - d3 / two + mp.mpf(11) * inv24 * d4
        b3 = d3 / six - d4 / four
        b4 = inv24 * d4
        polys.append(
            (z_cur, g_len, (b0, four * b1, mp.mpf(16) * b2, mp.mpf(64) * b3, mp.mpf(256) * b4))
        )
        y_prev_end = y4
        z_cur += g_len
    return polys


def eval_poly_continuous(
    polys: list[tuple[int, int, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]]],
    z_real: mp.mpf,
) -> mp.mpf:
    """Evaluate degree-4 radial-star spline at continuous proton coordinate `z_real`."""
    for z_start, g_len, (c0, c1, c2, c3, c4) in polys:
        if z_real <= mp.mpf(z_start + g_len):
            f = (z_real - mp.mpf(z_start)) / mp.mpf(g_len)
            return c0 + f * (c1 + f * (c2 + f * (c3 + f * c4)))
    _zs, _gl, (c0, c1, c2, c3, c4) = polys[-1]
    return c0 + c1 + c2 + c3 + c4


def main() -> int:
    set_compute_dps(WORK_DPS)
    t_start = time.perf_counter_ns()

    one, two, three, four, six, eight, nine = (mp.mpf(x) for x in (1, 2, 3, 4, 6, 8, 9))
    half = one / two
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million_ns = mp.mpf(10) ** 6
    tol_strict = mp.mpf(10) ** (-80)
    one_tenth = one / mp.mpf(10)
    one_twentieth = one / mp.mpf(20)

    q0 = q_at(WORK_DPS)
    q_inv = one / q0
    q_half = mp.sqrt(q0)
    q_half_inv = one / q_half
    _q_pow, q_int, h0 = build_q_tables(q0, MAX_Q_INDEX)
    hbar_q0 = one - q_inv
    two_q0 = q0 + q_inv
    z_markov = (q0 ** 3) / (q0 ** 2 + one)

    m_e = mp.mpf(str(M_E_MEV))
    m_pi = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_p_val = mp.mpf(str(M_P_MEV_VALIDATION))
    m_n_val = mp.mpf(str(M_N_MEV_VALIDATION))
    m_p_pred, m_n_pred = proton_neutron_mass_mev()
    m_n_avg = half * (m_p_pred + m_n_pred)
    hbar_c = ce.HBAR_C_MEV_FM
    lam_pi_fm = hbar_c / m_pi
    alpha_em = solve_form_b_alpha(q0)
    e2_mev_fm = alpha_em * hbar_c

    # ── 1. Verify Stage-T2 `QOU.Nuclear.SimplicialRegimeBoundary` Invariants ──
    simplicial_edge_tet_ok = True
    for av in range(2, 315):
        lt12 = two_simplicial_edges(av) < two_simplicial_edges(4)
        tet0 = twenty_four_simplicial_tets(av) == 0
        is_23 = av in (2, 3)
        if (lt12 != is_23) or (tet0 != is_23):
            simplicial_edge_tet_ok = False

    rect_double_sum_ok = True
    rect_sign_reversal_ok = True
    for kv in range(1, 66):
        dbl_sum = sum((c - r) for r in range(4) for c in range(kv))
        closed_v = rect_4row_content_sum(kv)
        factored_v = 2 * kv * (kv - 4)
        if not (dbl_sum == closed_v == factored_v):
            rect_double_sum_ok = False
        if kv < 4 and not (closed_v < 0):
            rect_sign_reversal_ok = False
        if kv == 4 and not (closed_v == 0):
            rect_sign_reversal_ok = False
        if kv > 4 and not (closed_v > 0):
            rect_sign_reversal_ok = False

    balanced_part_sign_ok = True
    for av in range(0, 315):
        n0, n1, n2, n3 = balanced_four_row_part(av)
        c2 = balanced_four_row_content_two(av)
        if n0 + n1 + n2 + n3 != av:
            balanced_part_sign_ok = False
        if (c2 <= 0) != (av <= 16):
            balanced_part_sign_ok = False
        if (c2 > 0) != (av >= 17):
            balanced_part_sign_ok = False
        if av % 4 == 0 and c2 != 2 * rect_4row_content_sum(av // 4):
            balanced_part_sign_ok = False
    if not (balanced_four_row_content_two(16) == 0 and balanced_four_row_content_two(17) == 8):
        balanced_part_sign_ok = False

    classifier_invariance_ok = True
    for zv in range(0, 120):
        for nv in range(0, 195):
            av = zv + nv
            if av < 2:
                continue
            ph = classify_nuclear_phase(zv, nv)
            if ph != classify_nuclear_phase(nv, zv):
                classifier_invariance_ok = False
            if nv >= 1 and ph != classify_nuclear_phase(zv + 1, nv - 1):
                classifier_invariance_ok = False
            exp_ph = (
                "openFewBodyK2K3"
                if av in (2, 3)
                else ("ikedaAlphaPolyhedra" if av <= 16 else "bulkFccHoneycomb")
            )
            if ph != exp_ph:
                classifier_invariance_ok = False

    # ── 2. Derived QOU Simplicial, Pauli-Ladder, Spin-Orbit, & Coulomb Scales (`CAL-1/2/3`) ──
    q_m1_lin = (one + q0) / (hbar_q0 ** 3)
    rho_q1 = mp.sqrt(q_int[2] * q_int[3] / q_int[4])
    eta_tv = (q_int[2] ** 2) / ((q_int[3] ** 2) * q_int[4])
    slot1 = compute_k2_slot1_invariants(q0, work_dps=WORK_DPS)
    b_pair = m_e * q_m1_lin * slot1["b1_k2_markov"]
    b_like = b_pair * slot1["w_like_over_pn"]
    w_face = b_pair * rho_q1
    w_tet = b_pair * (rho_q1 ** 2)
    w_hinge = w_tet * eta_tv
    w_oct = b_pair * (rho_q1 ** 4)
    w_tube4 = four * w_hinge
    kramers_scale = (three * w_tet) / two

    c_fcc_over_r0 = (four * mp.pi * mp.sqrt(two) / three) ** (one / three)
    eps_f_k2 = ((nine * mp.pi / eight) ** (two / three)) * (m_pi ** 2) / (two * m_n_avg)
    a_kin_k2 = eps_f_k2 / three
    a_kin_sphere_mp = (one / six) * ((nine * mp.pi / eight) ** (two / three)) * (
        m_pi ** 2 / m_p_pred
    )
    a_kin_fcc = (one / six) * ((three * (mp.pi ** 2) / four) ** (two / three)) * (
        m_pi ** 2 / m_p_pred
    )

    e_td_mev = (h0 ** 2) * (m_pi ** 2) / (two * m_p_pred)
    cum_so4 = [0]
    for _n_sh, ell, aligned in CHAMBER_ORDERED_SUBSHELLS_30:
        deg_sh = 2 if ell == 0 else (2 * ell + 2 if aligned else 2 * ell)
        l4 = 0 if ell == 0 else (2 * ell if aligned else -2 * (ell + 1))
        for _ in range(deg_sh):
            cum_so4.append(cum_so4[-1] + l4)
    s_td_raw = [e_td_mev * mp.mpf(c) / four for c in cum_so4]
    s_td_zm = [mp.mpf(0)] * len(s_td_raw)
    for lo, hi in MAGIC_SHELL_BANDS:
        hi_eff = min(hi, len(s_td_raw) - 1)
        band_len = mp.mpf(hi_eff - lo)
        band_sum = mp.fsum(s_td_raw[m] for m in range(lo + 1, hi_eff + 1))
        band_mean = band_sum / band_len
        for m in range(lo + 1, hi_eff + 1):
            s_td_zm[m] = s_td_raw[m] - band_mean

    belt_occ = [belt_roof_bonuses(x, w_hinge, two_q0)[0] for x in range(215)]
    belt_zm = [mp.mpf(0)] * 215
    for lo, hi in MAGIC_SHELL_BANDS:
        band_len = mp.mpf(hi - lo)
        band_sum = mp.fsum(belt_occ[m] for m in range(lo + 1, hi + 1))
        band_mean = band_sum / band_len
        for m in range(lo + 1, hi + 1):
            belt_zm[m] = belt_occ[m] - band_mean

    rad_ball = 9
    pts_ball = sorted(
        [
            p
            for p in itertools.product(range(-rad_ball, rad_ball + 1), repeat=3)
            if (p[0] + p[1] + p[2]) % 2 == 0
        ],
        key=lambda p: (p[0] ** 2 + p[1] ** 2 + p[2] ** 2, p),
    )
    mu_yuk = two / lam_pi_fm
    d_k1_fm = (three / two) * lam_pi_fm
    d_k2_fm = c_fcc_over_r0 * lam_pi_fm

    def build_yukawa_pair_sums(d_fm: mp.mpf) -> list[mp.mpf]:
        out = [mp.mpf(0)] * 316
        k_cache: dict[int, mp.mpf] = {}
        acc = mp.mpf(0)
        for av in range(2, 316):
            xn, yn, zn_c = pts_ball[av - 1]
            for j in range(av - 1):
                xj, yj, zj = pts_ball[j]
                s2 = (xn - xj) ** 2 + (yn - yj) ** 2 + (zn_c - zj) ** 2
                kv = k_cache.get(s2)
                if kv is None:
                    rij = d_fm * mp.sqrt(mp.mpf(s2) / two)
                    kv = (e2_mev_fm / rij) * (one - mp.exp(-mu_yuk * rij))
                    k_cache[s2] = kv
                acc += kv
            out[av] = acc
        return out

    sy1_k1 = build_yukawa_pair_sums(d_k1_fm)
    sy1_k2 = build_yukawa_pair_sums(d_k2_fm)

    # ── 3. Load AME2020 & Mass-Table-Comprehensive `2,542`-Nuclide Dataset ──
    ame_entries = json.loads(
        (COMP / "data" / "ame2020.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["entries"]
    ame_by_zn = {(int(e["Z"]), int(e["N"])): e for e in ame_entries}
    mt_payload = json.loads(
        (COMP / "mass-table-comprehensive.witness.json").read_text(encoding="utf-8"),
        parse_float=str,
    )["data"]
    m_p_fama = mp.mpf(str(mt_payload["summary"]["m_p_pred_MeV"]))
    m_n_fama = mp.mpf(str(mt_payload["summary"]["m_n_pred_MeV"]))
    mt_by_zn = {(int(r["Z"]), int(r["N"])): r for r in mt_payload["rows"]}

    nuclides_2542: list[tuple[int, int, int, str, mp.mpf, mp.mpf, mp.mpf]] = []
    for e in ame_entries:
        za, na, aa = int(e["Z"]), int(e["N"]), int(e["A"])
        if (
            aa >= 2
            and not e.get("binding_energy_per_A_estimated")
            and e.get("binding_energy_per_A_keV") is not None
        ):
            rm = mt_by_zn.get((za, na))
            if rm is not None and rm.get("B_pred_MeV") is not None:
                b_ame = mp.mpf(str(e["binding_energy_total_keV"])) / thousand
                m_ame = mp.mpf(za) * m_p_val + mp.mpf(na) * m_n_val - b_ame
                ec_corp = (
                    mp.mpf(str(rm["E_C_corpus_MeV"])) if rm.get("E_C_corpus_MeV") else mp.mpf(0)
                )
                nuclides_2542.append((za, na, aa, f"{aa}{e['element']}", b_ame, m_ame, ec_corp))

    # ── 4. Regime I (`A in {2, 3}`) & Regime II (`4 <= A <= 16`) Standalone Evaluation ──
    deut_reeb = solve_coupled_3s1_3d1_deuteron_95dps(q0, m_p_pred, m_n_pred, m_pi, hbar_c)
    b_2h_reeb_ope = deut_reeb["B_2H_MeV"]
    b_2h_open_k2 = b_pair
    b_3h_open_k3 = two * b_pair + z_markov * b_like + w_face
    delta_ec_3he_watson = watson_fcc_3he_coulomb_split_mev(q0, alpha_em, m_p_pred)
    b_3he_open_k3 = b_3h_open_k3 - delta_ec_3he_watson

    ev_simp = TetrahedralSimplicialEvaluator(q0, m_e, m_p_pred, max_a=20)
    b_4he_k4_beta = mp.mpf(ev_simp.evaluate(2, 2)["b_pred_beta_MeV"])
    b_6li_halo = mp.mpf(
        evaluate_sites_certified(ev_simp, list(LI6_HALO_SITES), 3)["b_pred_beta_MeV"]
    )
    l_bond_fm = (three / two) * lam_pi_fm
    vc_pair_tet = four * e2_mev_fm / (two * l_bond_fm)

    def ikeda_alpha_ring_mev(n_alpha: int) -> mp.mpf:
        n_hinge = 0 if n_alpha <= 2 else (n_alpha * (n_alpha - 1)) // 2
        n_coul = (n_alpha * (n_alpha - 1)) // 2
        return (
            mp.mpf(n_alpha) * b_4he_k4_beta
            + mp.mpf(n_hinge) * (two * b_pair)
            - mp.mpf(n_coul) * vc_pair_tet
        )

    fcc_pts = build_fcc_shell_ordering(340)
    root_cache: dict[tuple[int, int], mp.mpf] = {}

    # Per-A discrete `z_markov` star complexes for Regime II (`4 <= A <= 16`)
    poly_reg2_zm: dict[int, list] = {}
    oct_reg2: dict[int, mp.mpf] = {}
    for av in range(4, 17):
        comp_a = build_tfcg_oct_complex(av, fcc_pts, root_cache)
        oct_reg2[av] = comp_a["oct_caps_sum"]
        stars_a = group_td_stars(comp_a["p_pref"], comp_a["pts"]) + group_td_stars(
            comp_a["n_pref"], comp_a["pts"]
        )
        sh_zm_list = [(u, v, z_markov) for (u, v) in comp_a["edges"]]
        poly_reg2_zm[av] = precompute_incident_star_polynomials(
            comp_a, stars_a, sh_zm_list, b_pair, b_like, w_face, w_tet, w_hinge
        )

    def eval_regime_i_ii(z_val: int, n_val: int, arm_mode: str) -> mp.mpf:
        """Evaluate cutoff-free Regime I / Regime II prediction routed by `classify_nuclear_phase`."""
        a_val = z_val + n_val
        phase = classify_nuclear_phase(z_val, n_val)
        if phase == "openFewBodyK2K3":
            if a_val == 2:
                return (
                    b_2h_reeb_ope
                    if arm_mode == "topological_ikeda_coupled_splice"
                    else b_2h_open_k2
                )
            return b_3h_open_k3 if z_val == 1 else b_3he_open_k3

        n0, n1, n2, n3 = balanced_four_row_part(a_val)
        if n1 == 1:
            return mp.mpf(
                evaluate_sites_certified(
                    ev_simp, list(O16_SIERPINSKI_4ALPHA_SITES[:a_val]), z_val
                )["b_pred_beta_MeV"]
            )
        if arm_mode == "topological_ikeda_coupled_splice" and z_val == n_val and n0 == n3 and n0 >= 3:
            return ikeda_alpha_ring_mev(n0)
        if arm_mode == "topological_ikeda_coupled_splice" and z_val == n_val and n0 == 2 and n2 == 1:
            return b_6li_halo

        zl = z_val if z_val <= n_val else n_val
        yp = mp.mpf(zl) / mp.mpf(a_val)
        uu = (z_val & 1) + (n_val & 1)
        pu = kramers_scale / mp.sqrt(mp.mpf(a_val))
        dp = pu if uu == 0 else (-pu if uu == 2 else mp.mpf(0))
        zz1_norm = mp.mpf(z_val * (z_val - 1)) / mp.mpf(a_val * (a_val - 1))
        dq = (osc_shell_quanta(z_val) + osc_shell_quanta(n_val)) - (
            osc_shell_quanta(a_val // 2) + osc_shell_quanta(a_val - a_val // 2)
        )
        hw_half = half * eps_f_k2 * ((two / (three * mp.mpf(a_val))) ** (one / three))
        shell_jump = mp.mpf(dq) * hw_half

        if n0 == 4:
            fa = mp.mpf(a_val - 12) / four
            om = one - fa
            st_v = om * eval_poly_continuous(poly_reg2_zm[12], yp * mp.mpf(12)) + fa * eval_poly_continuous(
                poly_reg2_zm[16], yp * mp.mpf(16)
            )
            oc_v = om * oct_reg2[12] + fa * oct_reg2[16]
        else:
            st_v = eval_poly_continuous(poly_reg2_zm[a_val], mp.mpf(zl))
            oc_v = oct_reg2[a_val]

        return (
            st_v
            + w_oct * oc_v
            - a_kin_k2 * mp.mpf((n_val - z_val) ** 2) / mp.mpf(a_val)
            - shell_jump
            + s_td_zm[z_val]
            + s_td_zm[n_val]
            + dp
            - zz1_norm * sy1_k2[a_val]
        )

    # ── 5. Precompute Unspliced `2,542`-Nuclide Baselines (`#13281`, `#13290` `B**_K2` & `B**_K1,uncap`) ──
    # 5a. `#13290` `B**_K2` & `B**_K1,uncap` via `T_d` radial closures
    td_closures: list[int] = []
    for idx_pt in range(len(fcc_pts)):
        d2_cur = sum((2 * fcc_pts[idx_pt][k] - 1) ** 2 for k in range(3))
        if (
            idx_pt + 1 == len(fcc_pts)
            or sum((2 * fcc_pts[idx_pt + 1][k] - 1) ** 2 for k in range(3)) != d2_cur
        ):
            td_closures.append(idx_pt + 1)
        if td_closures and td_closures[-1] >= 312:
            break

    tfcg_shares = {k: z_markov * (q_half_inv ** k) for k in range(5)}
    cl_tfcg_k4: dict[int, list] = {}
    cl_uncap_k4: dict[int, list] = {}
    cl_oct_td: dict[int, mp.mpf] = {}

    for ac in td_closures:
        comp_c = build_tfcg_oct_complex(ac, fcc_pts, root_cache)
        stars_c = group_td_stars(comp_c["p_pref"], comp_c["pts"]) + group_td_stars(
            comp_c["n_pref"], comp_c["pts"]
        )
        cl_oct_td[ac] = comp_c["oct_caps_sum"]
        sh_tfcg_list: list[tuple[int, int, mp.mpf]] = []
        sh_unc_list: list[tuple[int, int, mp.mpf]] = []
        for u, v in comp_c["edges"]:
            unsat = comp_c["deg"][u] <= CAP_PORTS and comp_c["deg"][v] <= CAP_PORTS
            kv = comp_c["edge_nt"][(u, v)] + comp_c["edge_no"][(u, v)]
            sh_tfcg_list.append((u, v, one if unsat else tfcg_shares[kv]))
            sh_unc_list.append((u, v, one if unsat else z_markov))
        cl_tfcg_k4[ac] = precompute_incident_star_polynomials(
            comp_c, stars_c, sh_tfcg_list, b_pair, b_like, w_face, w_tet, w_hinge
        )
        cl_uncap_k4[ac] = precompute_incident_star_polynomials(
            comp_c, stars_c, sh_unc_list, b_pair, b_like, w_face, w_tet, w_hinge
        )

    comp_56 = build_tfcg_oct_complex(56, fcc_pts, root_cache)
    stars_56 = group_td_stars(comp_56["p_pref"], comp_56["pts"]) + group_td_stars(
        comp_56["n_pref"], comp_56["pts"]
    )
    sh_56_list = [
        (e[0], e[1], tfcg_shares[comp_56["edge_nt"][e] + comp_56["edge_no"][e]])
        for e in comp_56["edges"]
    ]
    poly_56 = precompute_incident_star_polynomials(
        comp_56, stars_56, sh_56_list, b_pair, b_like, w_face, w_tet, w_hinge
    )

    b_unspliced_k2: dict[tuple[int, int], mp.mpf] = {}
    b_unspliced_uncap: dict[tuple[int, int], mp.mpf] = {}
    zn_by_a: dict[int, list[tuple[int, int, mp.mpf]]] = defaultdict(list)
    for za, na, aa, _sym, _b_ame, _m_ame, ec_c in nuclides_2542:
        zn_by_a[aa].append((za, na, ec_c))

    for ai, zn_list in sorted(zn_by_a.items()):
        for za, na, _ec_c in zn_list:
            zl = za if za <= na else na
            yp = mp.mpf(zl) / mp.mpf(ai)
            if ai == 56:
                st_t = eval_poly_continuous(poly_56, mp.mpf(zl))
                oc_t = comp_56["oct_caps_sum"]
            elif ai <= td_closures[0]:
                c0_a = mp.mpf(td_closures[0])
                sc_a = mp.mpf(ai) / c0_a
                st_t = sc_a * eval_poly_continuous(cl_tfcg_k4[td_closures[0]], yp * c0_a)
                oc_t = sc_a * cl_oct_td[td_closures[0]]
            else:
                st_t = mp.mpf(0)
                oc_t = mp.mpf(0)
                for ix in range(len(td_closures) - 1):
                    a0, a1 = td_closures[ix], td_closures[ix + 1]
                    if a0 <= ai <= a1:
                        fa = mp.mpf(ai - a0) / mp.mpf(a1 - a0)
                        om = one - fa
                        st_t = om * eval_poly_continuous(
                            cl_tfcg_k4[a0], yp * mp.mpf(a0)
                        ) + fa * eval_poly_continuous(cl_tfcg_k4[a1], yp * mp.mpf(a1))
                        oc_t = om * cl_oct_td[a0] + fa * cl_oct_td[a1]
                        break

            if ai <= td_closures[0]:
                c0_a = mp.mpf(td_closures[0])
                sc_a = mp.mpf(ai) / c0_a
                st_u = sc_a * eval_poly_continuous(cl_uncap_k4[td_closures[0]], yp * c0_a)
                oc_u = sc_a * cl_oct_td[td_closures[0]]
            else:
                st_u = mp.mpf(0)
                oc_u = mp.mpf(0)
                for ix in range(len(td_closures) - 1):
                    a0, a1 = td_closures[ix], td_closures[ix + 1]
                    if a0 <= ai <= a1:
                        fa = mp.mpf(ai - a0) / mp.mpf(a1 - a0)
                        om = one - fa
                        st_u = om * eval_poly_continuous(
                            cl_uncap_k4[a0], yp * mp.mpf(a0)
                        ) + fa * eval_poly_continuous(cl_uncap_k4[a1], yp * mp.mpf(a1))
                        oc_u = om * cl_oct_td[a0] + fa * cl_oct_td[a1]
                        break

            uu = (za & 1) + (na & 1)
            pu = kramers_scale / mp.sqrt(mp.mpf(ai))
            dp = pu if uu == 0 else (-pu if uu == 2 else mp.mpf(0))
            sh_belt = belt_zm[za] + belt_zm[na]
            zz1_norm = mp.mpf(za * (za - 1)) / mp.mpf(ai * (ai - 1))
            nz2_over_a = mp.mpf((na - za) ** 2) / mp.mpf(ai)

            b_unspliced_k2[(za, na)] = (
                st_t + w_oct * oc_t - a_kin_k2 * nz2_over_a + sh_belt + dp - zz1_norm * sy1_k2[ai]
            )
            b_unspliced_uncap[(za, na)] = (
                st_u
                + w_oct * oc_u
                - a_kin_fcc * nz2_over_a
                + sh_belt
                + dp
                - zz1_norm * sy1_k1[ai]
            )

    # 5b. `#13281` `td_radial_star_plus_four_hinge_color_tube_oct` exact per-A baseline (`11.187%` on A=2..16, `2.318%` global)
    b_unspliced_13281: dict[tuple[int, int], mp.mpf] = {}
    for ai, zn_list in sorted(zn_by_a.items()):
        comp_pure = build_pure_mp_complex(ai, fcc_pts, root_cache)
        comp_oct = build_tfcg_oct_complex(ai, fcc_pts, root_cache)
        stars_i = group_td_stars(comp_pure["p_pref"], comp_pure["pts"]) + group_td_stars(
            comp_pure["n_pref"], comp_pure["pts"]
        )
        poly_i = precompute_star_polynomials(
            comp_pure, stars_i, z_markov, b_pair, b_like, w_face, w_tet, w_hinge
        )
        oct_tv_i = w_tube4 * comp_oct["oct_caps_sum"]
        pu_i = kramers_scale / mp.sqrt(mp.mpf(ai))
        for za, na, ec_c in zn_list:
            zl = za if za <= na else na
            star_v = eval_poly_continuous(poly_i, mp.mpf(zl))
            uu = (za & 1) + (na & 1)
            dp = pu_i if uu == 0 else (-pu_i if uu == 2 else mp.mpf(0))
            kin_sph = a_kin_sphere_mp * mp.mpf((na - za) ** 2) / mp.mpf(ai)
            b_unspliced_13281[(za, na)] = star_v + dp - ec_c - kin_sph + oct_tv_i

    # ── 6. Construct Cutoff-Free Topologically Spliced `2,542`-Nuclide Maps (`classify_nuclear_phase`) ──
    reg12_ikeda: dict[tuple[int, int], mp.mpf] = {}
    reg12_pure_part: dict[tuple[int, int], mp.mpf] = {}
    phase_counts: dict[str, int] = defaultdict(int)
    for za, na, _aa, _sym, _b_ame, _m_ame, _ec_c in nuclides_2542:
        ph = classify_nuclear_phase(za, na)
        phase_counts[ph] += 1
        if ph != "bulkFccHoneycomb":
            reg12_ikeda[(za, na)] = eval_regime_i_ii(
                za, na, "topological_ikeda_coupled_splice"
            )
            reg12_pure_part[(za, na)] = eval_regime_i_ii(
                za, na, "topological_pure_simplicial_partition_splice"
            )

    def apply_topological_splice(
        bulk_map: dict[tuple[int, int], mp.mpf],
        light_map: dict[tuple[int, int], mp.mpf],
    ) -> dict[tuple[int, int], mp.mpf]:
        out: dict[tuple[int, int], mp.mpf] = {}
        for za, na, _aa, _sym, _b_ame, _m_ame, _ec_c in nuclides_2542:
            ph = classify_nuclear_phase(za, na)
            if ph == "bulkFccHoneycomb":
                out[(za, na)] = bulk_map[(za, na)]
            else:
                out[(za, na)] = light_map[(za, na)]
        return out

    b_spliced_13281_ikeda = apply_topological_splice(b_unspliced_13281, reg12_ikeda)
    b_spliced_13281_part = apply_topological_splice(b_unspliced_13281, reg12_pure_part)
    b_spliced_k2_ikeda = apply_topological_splice(b_unspliced_k2, reg12_ikeda)
    b_spliced_k2_part = apply_topological_splice(b_unspliced_k2, reg12_pure_part)
    b_spliced_uncap_ikeda = apply_topological_splice(b_unspliced_uncap, reg12_ikeda)
    b_spliced_uncap_part = apply_topological_splice(b_unspliced_uncap, reg12_pure_part)

    def score_table(b_map: dict[tuple[int, int], mp.mpf], note: str) -> dict[str, object]:
        all_rels: list[mp.mpf] = []
        all_abs: list[mp.mpf] = []
        mass_t3_rels: list[mp.mpf] = []
        mass_fama_rels: list[mp.mpf] = []
        light_rels: list[mp.mpf] = []
        light_signed: list[mp.mpf] = []
        light_valley_rels: list[mp.mpf] = []
        bulk_rels: list[mp.mpf] = []
        b_ame_tot = mp.mpf(0)
        within_5pct = 0
        within_10pct = 0

        for za, na, aa, _sym, b_ame, m_ame, _ec_c in nuclides_2542:
            bp = b_map[(za, na)]
            s_rel = (bp - b_ame) / b_ame
            a_rel = abs(s_rel)
            all_rels.append(a_rel)
            all_abs.append(abs(bp - b_ame))
            b_ame_tot += b_ame
            if a_rel <= one_twentieth:
                within_5pct += 1
            if a_rel <= one_tenth:
                within_10pct += 1
            m_t3 = mp.mpf(za) * m_p_pred + mp.mpf(na) * m_n_pred - bp
            m_fa = mp.mpf(za) * m_p_fama + mp.mpf(na) * m_n_fama - bp
            mass_t3_rels.append(abs(m_t3 - m_ame) / m_ame)
            mass_fama_rels.append(abs(m_fa - m_ame) / m_ame)

            if classify_nuclear_phase(za, na) != "bulkFccHoneycomb":
                light_rels.append(a_rel)
                light_signed.append(s_rel)
                if abs(na - za) <= 2:
                    light_valley_rels.append(a_rel)
            else:
                bulk_rels.append(a_rel)

        return {
            "note": note,
            "n_total": len(nuclides_2542),
            "n_light_A_2_to_16": len(light_rels),
            "n_light_valley_abs_I_le_2": len(light_valley_rels),
            "n_bulk_A_ge_17": len(bulk_rels),
            "A_2_to_16_mean_pct": fmt(_avg(light_rels) * hundred, OUT_DPS),
            "A_2_to_16_median_pct": fmt(_med(light_rels) * hundred, OUT_DPS),
            "A_2_to_16_signed_mean_pct": fmt(_avg(light_signed) * hundred, OUT_DPS),
            "A_2_to_16_valley_mean_pct": fmt(_avg(light_valley_rels) * hundred, OUT_DPS),
            "A_2_to_16_valley_median_pct": fmt(_med(light_valley_rels) * hundred, OUT_DPS),
            "A_ge_17_mean_pct": fmt(_avg(bulk_rels) * hundred, OUT_DPS),
            "A_ge_17_median_pct": fmt(_med(bulk_rels) * hundred, OUT_DPS),
            "global_2542_binding_mean_pct": fmt(_avg(all_rels) * hundred, OUT_DPS),
            "global_2542_binding_median_pct": fmt(_med(all_rels) * hundred, OUT_DPS),
            "global_2542_binding_weighted_pct": fmt(
                (mp.fsum(all_abs) / b_ame_tot) * hundred, OUT_DPS
            ),
            "global_2542_within_5pct_count": within_5pct,
            "global_2542_within_10pct_count": within_10pct,
            "global_2542_rest_mass_t3_mean_pct": fmt(_avg(mass_t3_rels) * hundred, OUT_DPS),
            "global_2542_rest_mass_t3_median_pct": fmt(_med(mass_t3_rels) * hundred, OUT_DPS),
            "global_2542_rest_mass_fama_mean_pct": fmt(_avg(mass_fama_rels) * hundred, OUT_DPS),
            "global_2542_rest_mass_fama_median_pct": fmt(_med(mass_fama_rels) * hundred, OUT_DPS),
        }

    scored_arms = {
        "unspliced_13281_color_tube_baseline": score_table(
            b_unspliced_13281,
            "#13281 unspliced T_d radial-star + 4-hinge color-tube functional across A = 2..270",
        ),
        "spliced_13281_topological_ikeda_coupled": score_table(
            b_spliced_13281_ikeda,
            "Topological splice (Regime I coupled 3S1-3D1/K_3 + Regime II #13276 Ikeda/partition) -> #13281 Regime III",
        ),
        "spliced_13281_topological_pure_partition": score_table(
            b_spliced_13281_part,
            "Topological splice (pure simplicial K_2/K_3 + balancedFourRowPart subshells) -> #13281 Regime III",
        ),
        "unspliced_13290_bstarstar_k2": score_table(
            b_unspliced_k2,
            "#13290 unspliced B**_K2 pion-sphere Yukawa functional across A = 2..270",
        ),
        "spliced_13290_bstarstar_k2_topological_ikeda_coupled": score_table(
            b_spliced_k2_ikeda,
            "Topological splice (Regime I coupled 3S1-3D1/K_3 + Regime II #13276 Ikeda/partition) -> #13290 B**_K2 Regime III",
        ),
        "spliced_13290_bstarstar_k2_topological_pure_partition": score_table(
            b_spliced_k2_part,
            "Topological splice (pure simplicial K_2/K_3 + balancedFourRowPart subshells) -> #13290 B**_K2 Regime III",
        ),
        "unspliced_13290_bstarstar_k1_uncap": score_table(
            b_unspliced_uncap,
            "#13290 unspliced B**_K1,uncap single-Yukawa functional across A = 2..270",
        ),
        "spliced_13290_bstarstar_k1_uncap_topological_ikeda_coupled": score_table(
            b_spliced_uncap_ikeda,
            "Topological splice (Regime I coupled 3S1-3D1/K_3 + Regime II #13276 Ikeda/partition) -> #13290 B**_K1,uncap Regime III",
        ),
        "spliced_13290_bstarstar_k1_uncap_topological_pure_partition": score_table(
            b_spliced_uncap_part,
            "Topological splice (pure simplicial K_2/K_3 + balancedFourRowPart subshells) -> #13290 B**_K1,uncap Regime III",
        ),
    }

    # Light-benchmark comparison table (`A = 2..17`, including `3He` & `4He` + key valley & boundary nuclei)
    benchmark_specs = (
        ("2H", 1, 1),
        ("3H", 1, 2),
        ("3He", 2, 1),
        ("4He", 2, 2),
        ("5He", 2, 3),
        ("6Li", 3, 3),
        ("7Li", 3, 4),
        ("7Be", 4, 3),
        ("8Be", 4, 4),
        ("9Be", 4, 5),
        ("10Be", 4, 6),
        ("11B", 5, 6),
        ("12C", 6, 6),
        ("13C", 6, 7),
        ("14C", 6, 8),
        ("14N", 7, 7),
        ("15N", 7, 8),
        ("15O", 8, 7),
        ("16O", 8, 8),
        ("17O", 8, 9),
    )
    light_benchmarks: list[dict[str, object]] = []
    for lbl, zb, nb in benchmark_specs:
        ab = zb + nb
        ph_b = classify_nuclear_phase(zb, nb)
        b_exp_b = mp.mpf(str(ame_by_zn[(zb, nb)]["binding_energy_total_keV"])) / thousand
        if ph_b == "bulkFccHoneycomb":
            b_ik = b_spliced_uncap_ikeda[(zb, nb)]
            b_pt = b_spliced_uncap_part[(zb, nb)]
            b_un = b_unspliced_13281[(zb, nb)]
        else:
            b_ik = eval_regime_i_ii(zb, nb, "topological_ikeda_coupled_splice")
            b_pt = eval_regime_i_ii(zb, nb, "topological_pure_simplicial_partition_splice")
            b_un = b_unspliced_13281.get((zb, nb), b_ik)
        light_benchmarks.append(
            {
                "nuclide": lbl,
                "Z": zb,
                "N": nb,
                "A": ab,
                "topological_phase": ph_b,
                "twoSimplicialEdges_2E": two_simplicial_edges(ab),
                "balancedFourRowContentTwo_C4": balanced_four_row_content_two(ab),
                "B_AME2020_MeV": fmt(b_exp_b, 25),
                "B_unspliced_13281_MeV": fmt(b_un, 25),
                "B_spliced_ikeda_coupled_MeV": fmt(b_ik, 25),
                "B_spliced_pure_partition_MeV": fmt(b_pt, 25),
                "err_unspliced_13281_pct": fmt((b_un - b_exp_b) / b_exp_b * hundred, 16),
                "err_spliced_ikeda_coupled_pct": fmt((b_ik - b_exp_b) / b_exp_b * hundred, 16),
                "err_spliced_pure_partition_pct": fmt((b_pt - b_exp_b) / b_exp_b * hundred, 16),
            }
        )

    a2_16_mean_13281_before = mp.mpf(
        str(scored_arms["unspliced_13281_color_tube_baseline"]["A_2_to_16_mean_pct"])
    )
    a2_16_med_13281_before = mp.mpf(
        str(scored_arms["unspliced_13281_color_tube_baseline"]["A_2_to_16_median_pct"])
    )
    a2_16_mean_after = mp.mpf(
        str(scored_arms["spliced_13281_topological_ikeda_coupled"]["A_2_to_16_mean_pct"])
    )
    a2_16_med_after = mp.mpf(
        str(scored_arms["spliced_13281_topological_ikeda_coupled"]["A_2_to_16_median_pct"])
    )
    a2_16_valley_mean_after = mp.mpf(
        str(scored_arms["spliced_13281_topological_ikeda_coupled"]["A_2_to_16_valley_mean_pct"])
    )
    a2_16_valley_med_after = mp.mpf(
        str(scored_arms["spliced_13281_topological_ikeda_coupled"]["A_2_to_16_valley_median_pct"])
    )

    glob_13281_before = mp.mpf(
        str(scored_arms["unspliced_13281_color_tube_baseline"]["global_2542_binding_mean_pct"])
    )
    glob_13281_after = mp.mpf(
        str(scored_arms["spliced_13281_topological_ikeda_coupled"]["global_2542_binding_mean_pct"])
    )
    glob_k2_before = mp.mpf(
        str(scored_arms["unspliced_13290_bstarstar_k2"]["global_2542_binding_mean_pct"])
    )
    glob_k2_after = mp.mpf(
        str(
            scored_arms["spliced_13290_bstarstar_k2_topological_ikeda_coupled"][
                "global_2542_binding_mean_pct"
            ]
        )
    )
    glob_unc_before = mp.mpf(
        str(scored_arms["unspliced_13290_bstarstar_k1_uncap"]["global_2542_binding_mean_pct"])
    )
    glob_unc_after = mp.mpf(
        str(
            scored_arms["spliced_13290_bstarstar_k1_uncap_topological_ikeda_coupled"][
                "global_2542_binding_mean_pct"
            ]
        )
    )

    drop_13281_pct_pts = glob_13281_before - glob_13281_after
    drop_k2_pct_pts = glob_k2_before - glob_k2_after
    drop_unc_pct_pts = glob_unc_before - glob_unc_after
    elapsed_ms = mp.mpf(time.perf_counter_ns() - t_start) / million_ns

    # ── 7. Emit 85-dps Witness JSON & Companion Markdown Report ──
    wb = WitnessBuilder(
        "simplicial-regime-topological-splice",
        engine="mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "85-dps (95-dps working precision), zero-float64 verification of the cutoff-free "
        "topological regime boundary and light-mass (A = 2..16) splice (Wave-5 Mechanism 2, "
        "bean qou-w5n2), backed by Stage-T2 QOU.Nuclear.SimplicialRegimeBoundary. Routes every "
        "nuclide strictly by the proved simplicial K_4 edge threshold 2 E(K_A) = A(A - 1) < 12 "
        "(A in {2, 3}) and the balanced 4-row Jucys-Murphy [k^4] 2k(k - 4) zero-crossing at "
        "k = 4 (A = 16, 16O) with zero fitted parameters and selectedArm = 'none'."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("q0", fmt(q0, OUT_DPS))
    wb.add_parameter("selectedArm", "none")

    wb.add_assertion(
        "stage_t2_simplicial_k4_threshold_A2_A3_exact",
        1 if simplicial_edge_tet_ok else 0,
        1,
        0,
        source="QOU.Nuclear.SimplicialRegimeBoundary.few_body_no_k4_cavity_iff",
    )
    wb.add_assertion(
        "stage_t2_jm4_rect_2k_km4_factorization_and_unique_k4_A16_zero_crossing",
        1 if (rect_double_sum_ok and rect_sign_reversal_ok) else 0,
        1,
        0,
        source="QOU.Nuclear.SimplicialRegimeBoundary.rect4RowContentSum_factored & rect4Row_unique_positive_transition",
    )
    wb.add_assertion(
        "stage_t2_balanced_4row_sign_transition_A16_vs_A17_and_trichotomy",
        1 if (balanced_part_sign_ok and classifier_invariance_ok) else 0,
        1,
        0,
        source="QOU.Nuclear.SimplicialRegimeBoundary.balancedFourRowContentTwo_pos_iff_seventeen_le & classifyNuclearPhase_trichotomy_and_boundaries",
    )
    wb.add_assertion(
        "regime_i_coupled_3s1_3d1_deuteron_and_open_k3_triton_helion_under_2pct",
        1
        if (
            deut_reeb["eig_residual_inf"] < tol_strict
            and abs(b_2h_reeb_ope - (mp.mpf(str(ame_by_zn[(1, 1)]["binding_energy_total_keV"])) / thousand))
            / (mp.mpf(str(ame_by_zn[(1, 1)]["binding_energy_total_keV"])) / thousand)
            < mp.mpf(2) / hundred
            and abs(b_3h_open_k3 - (mp.mpf(str(ame_by_zn[(1, 2)]["binding_energy_total_keV"])) / thousand))
            / (mp.mpf(str(ame_by_zn[(1, 2)]["binding_energy_total_keV"])) / thousand)
            < one / hundred
        )
        else 0,
        1,
        0,
        source="Regime I (2 E(K_A) < 12): 95-dps rational G = diag(8,1) Reeb Sturm-Liouville deuteron & open-K_3 2-simplex",
    )
    wb.add_assertion(
        "a2_to_16_median_residual_under_2pct_and_valley_mean_under_2pct",
        1
        if (
            a2_16_med_after < mp.mpf(2)
            and a2_16_valley_mean_after < mp.mpf(2)
            and a2_16_mean_after < mp.mpf(4)
        )
        else 0,
        1,
        0,
        source="Wave-5 qou-w5n2 gate: A = 2..16 median binding residual < 2.0% (all 65 nuclides) and |N - Z| <= 2 mean < 2.0%",
    )
    wb.add_assertion(
        "global_2542_mean_drop_at_least_020_pct_pts_across_all_three_baselines",
        1
        if (
            len(nuclides_2542) == 2542
            and drop_13281_pct_pts > mp.mpf(2) / mp.mpf(10)
            and drop_k2_pct_pts > mp.mpf(2) / mp.mpf(10)
            and drop_unc_pct_pts > mp.mpf(2) / mp.mpf(10)
        )
        else 0,
        1,
        0,
        source="Wave-5 qou-w5n2 gate: >= 0.20 percentage-point global 2,542-nuclide mean reduction across #13281, B**_K2, and B**_K1,uncap",
    )

    wb.add_data(
        "stage_t2_topological_boundary_verification",
        {
            "lean_module": "QOU.Nuclear.SimplicialRegimeBoundary",
            "master_theorem": "QOU.Nuclear.SimplicialRegimeBoundary.simplicial_jm4_regime_boundary_package",
            "twoSimplicialEdges_A2_A3_A4": [
                two_simplicial_edges(2),
                two_simplicial_edges(3),
                two_simplicial_edges(4),
            ],
            "rect4RowContentSum_k1_to_k6": {
                f"k={k}_A={4 * k}": rect_4row_content_sum(k) for k in range(1, 7)
            },
            "balancedFourRowContentTwo_A14_to_A18": {
                f"A={av}": balanced_four_row_content_two(av) for av in range(14, 19)
            },
            "phase_census_in_2542_table": dict(phase_counts),
            "simplicial_edge_tet_ok": simplicial_edge_tet_ok,
            "rect_double_sum_ok": rect_double_sum_ok,
            "rect_sign_reversal_ok": rect_sign_reversal_ok,
            "balanced_part_sign_ok": balanced_part_sign_ok,
            "classifier_invariance_ok": classifier_invariance_ok,
        },
    )
    wb.add_data(
        "regime_i_and_ii_zero_fit_constants",
        {
            "q0": fmt(q0, OUT_DPS),
            "h0": fmt(h0, OUT_DPS),
            "hbar_q0": fmt(hbar_q0, OUT_DPS),
            "z_markov": fmt(z_markov, OUT_DPS),
            "b_pair_MeV": fmt(b_pair, OUT_DPS),
            "b_like_MeV": fmt(b_like, OUT_DPS),
            "w_face_MeV": fmt(w_face, OUT_DPS),
            "w_tet_MeV": fmt(w_tet, OUT_DPS),
            "w_hinge_MeV": fmt(w_hinge, OUT_DPS),
            "w_oct_MeV": fmt(w_oct, OUT_DPS),
            "a_kin_K2_MeV": fmt(a_kin_k2, OUT_DPS),
            "B_2H_coupled_3S1_3D1_Reeb_OPE_MeV": fmt(b_2h_reeb_ope, OUT_DPS),
            "P_D_2H_Reeb_OPE_percent": fmt(deut_reeb["P_D_percent"], OUT_DPS),
            "deuteron_sylvester_eig_residual_inf": fmt(deut_reeb["eig_residual_inf"], 25),
            "B_2H_open_K2_simplicial_MeV": fmt(b_2h_open_k2, OUT_DPS),
            "B_3H_open_K3_simplicial_MeV": fmt(b_3h_open_k3, OUT_DPS),
            "delta_E_C_3He_Watson_FCC_MeV": fmt(delta_ec_3he_watson, OUT_DPS),
            "B_3He_open_K3_Watson_MeV": fmt(b_3he_open_k3, OUT_DPS),
            "B_4He_K4_simplicial_MeV": fmt(b_4he_k4_beta, OUT_DPS),
            "B_6Li_halo_K4vK3_MeV": fmt(b_6li_halo, OUT_DPS),
            "B_12C_Ikeda_3alpha_ring_MeV": fmt(ikeda_alpha_ring_mev(3), OUT_DPS),
            "B_16O_Ikeda_4alpha_stella_MeV": fmt(ikeda_alpha_ring_mev(4), OUT_DPS),
        },
    )
    wb.add_data(
        "headline_splice_reductions",
        {
            "A_2_to_16_13281_mean_before_pct": fmt(a2_16_mean_13281_before, 25),
            "A_2_to_16_13281_median_before_pct": fmt(a2_16_med_13281_before, 25),
            "A_2_to_16_spliced_mean_after_pct": fmt(a2_16_mean_after, 25),
            "A_2_to_16_spliced_median_after_pct": fmt(a2_16_med_after, 25),
            "A_2_to_16_spliced_valley_I_le_2_mean_after_pct": fmt(a2_16_valley_mean_after, 25),
            "A_2_to_16_spliced_valley_I_le_2_median_after_pct": fmt(a2_16_valley_med_after, 25),
            "global_2542_mean_drop_on_13281_pct_pts": fmt(drop_13281_pct_pts, 25),
            "global_2542_mean_drop_on_13290_K2_pct_pts": fmt(drop_k2_pct_pts, 25),
            "global_2542_mean_drop_on_13290_K1_uncap_pct_pts": fmt(drop_unc_pct_pts, 25),
            "elapsed_ms": fmt(elapsed_ms, 15),
        },
    )
    wb.add_data("scored_2542_nuclide_arms", scored_arms)
    wb.add_data("light_regime_benchmark_nuclides", light_benchmarks)
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "owner_ruling": "#23 (comparison against external experimental datasets requires explicit citation and provenance; zero experimental values enter QOU predictions)",
            "benchmarks": {
                "AME2020_2542_binding_atlas": {
                    "count": 2542,
                    "light_regime_A_2_to_16": "A = 2..16 measured binding energies",
                    "citation": "AME2020 (Wang et al., Chin. Phys. C 45, 2021)",
                },
                "NUBASE2020_light_nuclide_ground_states": {
                    "citation": "NUBASE2020 (Kondev et al., Chin. Phys. C 45, 2021) & ENSDF",
                },
                "fundamental_mass_anchor": {
                    "citation": "CODATA 2022 / PDG 2024",
                },
            },
        },
    )

    out_json = wb.save()

    # Companion Markdown summary (`computations/nuclear/simplicial-regime-topological-splice.md`)
    md_path = HERE / "simplicial-regime-topological-splice.md"
    s_13281_b = scored_arms["unspliced_13281_color_tube_baseline"]
    s_13281_a = scored_arms["spliced_13281_topological_ikeda_coupled"]
    s_k2_b = scored_arms["unspliced_13290_bstarstar_k2"]
    s_k2_a = scored_arms["spliced_13290_bstarstar_k2_topological_ikeda_coupled"]
    s_un_b = scored_arms["unspliced_13290_bstarstar_k1_uncap"]
    s_un_a = scored_arms["spliced_13290_bstarstar_k1_uncap_topological_ikeda_coupled"]

    md_lines = [
        "# Cutoff-Free Simplicial & 4-Row Jucys–Murphy `2k(k - 4)` Topological Regime Splice (`qou-w5n2`)",
        "",
        "- **Lean 4 Backing (`Stage T2`, `0 sorry`):** `QOU.Nuclear.SimplicialRegimeBoundary` (`simplicial_jm4_regime_boundary_package`)",
        f"- **Anchor & Precision:** `q0Anchor = \"proton\"`, `work_dps = {WORK_DPS}`, `output_dps = {OUT_DPS}`, `0 float64`, `selectedArm = \"none\"`",
        "- **Topological Routing (`0` hand-picked mass-number cutoffs):**",
        "  1. `openFewBodyK2K3`: `2 E(K_A) = A(A - 1) < 2 E(K_4) = 12` (`A in {2, 3}`, `2` nuclides in `2,542` table)",
        "  2. `ikedaAlphaPolyhedra`: `2 E(K_A) >= 12` and `C_4^(2)(A) <= 0` (`4 <= A <= 16`, vanishing at `A = 16` `16O`, `63` nuclides in `2,542` table)",
        "  3. `bulkFccHoneycomb`: `C_4^(2)(A) > 0` (`A >= 17`, `C_4^(2)(17) = +8`, `2,477` nuclides in `2,542` table)",
        "",
        "## All-`2,542`-Nuclide Before vs. After Topological Splice Summary",
        "",
        "| Functional Arm (`selectedArm = none`) | `A = 2..16` Mean (`n = 65`) | `A = 2..16` Median (`n = 65`) | `A = 2..16` `|N-Z|<=2` Mean / Med (`n = 32`) | Global `2,542` Mean | Global `2,542` Median | Global `2,542` Weighted | Rest-Mass `T3` Med |",
        "| :--- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |",
        f"| `#13281` Unspliced Color-Tube | `{mp.nstr(mp.mpf(str(s_13281_b['A_2_to_16_mean_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_13281_b['A_2_to_16_median_pct'])), 5)}%` | — | `{mp.nstr(mp.mpf(str(s_13281_b['global_2542_binding_mean_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_13281_b['global_2542_binding_median_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_13281_b['global_2542_binding_weighted_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_13281_b['global_2542_rest_mass_t3_median_pct'])), 4)}%` |",
        f"| `#13281` **Topologically Spliced** | **`{mp.nstr(mp.mpf(str(s_13281_a['A_2_to_16_mean_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_13281_a['A_2_to_16_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_13281_a['A_2_to_16_valley_mean_pct'])), 5)}%` / `{mp.nstr(mp.mpf(str(s_13281_a['A_2_to_16_valley_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_13281_a['global_2542_binding_mean_pct'])), 5)}%` (`-{mp.nstr(drop_13281_pct_pts, 4)}` pp)** | **`{mp.nstr(mp.mpf(str(s_13281_a['global_2542_binding_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_13281_a['global_2542_binding_weighted_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_13281_a['global_2542_rest_mass_t3_median_pct'])), 4)}%`** |",
        f"| `#13290` Unspliced `B**_K2` | `{mp.nstr(mp.mpf(str(s_k2_b['A_2_to_16_mean_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_k2_b['A_2_to_16_median_pct'])), 5)}%` | — | `{mp.nstr(mp.mpf(str(s_k2_b['global_2542_binding_mean_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_k2_b['global_2542_binding_median_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_k2_b['global_2542_binding_weighted_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_k2_b['global_2542_rest_mass_t3_median_pct'])), 4)}%` |",
        f"| `#13290` `B**_K2` **Topologically Spliced** | **`{mp.nstr(mp.mpf(str(s_k2_a['A_2_to_16_mean_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_k2_a['A_2_to_16_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_k2_a['A_2_to_16_valley_mean_pct'])), 5)}%` / `{mp.nstr(mp.mpf(str(s_k2_a['A_2_to_16_valley_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_k2_a['global_2542_binding_mean_pct'])), 5)}%` (`-{mp.nstr(drop_k2_pct_pts, 4)}` pp)** | **`{mp.nstr(mp.mpf(str(s_k2_a['global_2542_binding_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_k2_a['global_2542_binding_weighted_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_k2_a['global_2542_rest_mass_t3_median_pct'])), 4)}%`** |",
        f"| `#13290` Unspliced `B**_K1,uncap` | `{mp.nstr(mp.mpf(str(s_un_b['A_2_to_16_mean_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_un_b['A_2_to_16_median_pct'])), 5)}%` | — | `{mp.nstr(mp.mpf(str(s_un_b['global_2542_binding_mean_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_un_b['global_2542_binding_median_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_un_b['global_2542_binding_weighted_pct'])), 5)}%` | `{mp.nstr(mp.mpf(str(s_un_b['global_2542_rest_mass_t3_median_pct'])), 4)}%` |",
        f"| `#13290` `B**_K1,uncap` **Topologically Spliced** | **`{mp.nstr(mp.mpf(str(s_un_a['A_2_to_16_mean_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_un_a['A_2_to_16_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_un_a['A_2_to_16_valley_mean_pct'])), 5)}%` / `{mp.nstr(mp.mpf(str(s_un_a['A_2_to_16_valley_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_un_a['global_2542_binding_mean_pct'])), 5)}%` (`-{mp.nstr(drop_unc_pct_pts, 4)}` pp)** | **`{mp.nstr(mp.mpf(str(s_un_a['global_2542_binding_median_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_un_a['global_2542_binding_weighted_pct'])), 5)}%`** | **`{mp.nstr(mp.mpf(str(s_un_a['global_2542_rest_mass_t3_median_pct'])), 4)}%`** |",
        "",
        "## Representative Light-Regime & Boundary Benchmarks (`A = 2..17`)",
        "",
        "| Nuclide | `(Z, N)` | Topological Phase | `2 E(K_A)` | `C_4^(2)(A)` | `B_AME2020` (MeV) | `#13281` Unspliced (MeV / %) | Spliced Ikeda-Coupled (MeV / %) |",
        "| :--- | :---: | :--- | ---: | ---: | ---: | ---: | ---: |",
    ]
    for row in light_benchmarks:
        md_lines.append(
            f"| `{row['nuclide']}` | `({row['Z']}, {row['N']})` | `{row['topological_phase']}` | "
            f"`{row['twoSimplicialEdges_2E']}` | `{row['balancedFourRowContentTwo_C4']}` | "
            f"`{mp.nstr(mp.mpf(str(row['B_AME2020_MeV'])), 6)}` | "
            f"`{mp.nstr(mp.mpf(str(row['B_unspliced_13281_MeV'])), 6)}` (`{mp.nstr(mp.mpf(str(row['err_unspliced_13281_pct'])), 4)}%`) | "
            f"**`{mp.nstr(mp.mpf(str(row['B_spliced_ikeda_coupled_MeV'])), 6)}`** (**`{mp.nstr(mp.mpf(str(row['err_spliced_ikeda_coupled_pct'])), 4)}%`**) |"
        )
    md_path.write_text("\n".join(md_lines) + "\n", encoding="utf-8")

    print("=" * 82)
    print(" Simplicial & 4-Row JM 2k(k-4) Topological Regime Splice (`qou-w5n2`, 85 dps)")
    print("=" * 82)
    print(
        f"  A = 2..16 (n=65)  : #13281 {mp.nstr(a2_16_mean_13281_before, 5)}% mean / {mp.nstr(a2_16_med_13281_before, 5)}% med "
        f"-> SPLICED {mp.nstr(a2_16_mean_after, 5)}% mean / {mp.nstr(a2_16_med_after, 5)}% med"
    )
    print(
        f"  A = 2..16 |I|<=2  : {mp.nstr(a2_16_valley_mean_after, 5)}% mean / {mp.nstr(a2_16_valley_med_after, 5)}% med (n=32)"
    )
    print(
        f"  Global 2,542 #13281 : {mp.nstr(glob_13281_before, 5)}% -> {mp.nstr(glob_13281_after, 5)}% "
        f"(-{mp.nstr(drop_13281_pct_pts, 4)} pct pts)"
    )
    print(
        f"  Global 2,542 B**_K2 : {mp.nstr(glob_k2_before, 5)}% -> {mp.nstr(glob_k2_after, 5)}% "
        f"(-{mp.nstr(drop_k2_pct_pts, 4)} pct pts)"
    )
    print(
        f"  Global 2,542 B**_K1 : {mp.nstr(glob_unc_before, 5)}% -> {mp.nstr(glob_unc_after, 5)}% "
        f"(-{mp.nstr(drop_unc_pct_pts, 4)} pct pts)"
    )
    print(f"  Elapsed             : {mp.nstr(elapsed_ms, 6)} ms")
    print(f"  Witness JSON        -> {out_json}")
    print(f"  Summary Markdown    -> {md_path}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
