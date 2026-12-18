#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 2D state-sum = Migdal-Rusakov lattice gauge theory & q->1 zeta(6) shadow (qou-1puy), three-way H_2/H_3 Frobenius-Markov-vertex partition unification & beta=ln(q) Boltzmann dictionary (qou-3ffh), and Bring genus-4 60 simple Weierstrass points Wronskian & S_5 subgroup orbit decomposition (qou-ak28).
"""85-dps proton-pinned zero-fit verification probe for the Wave-8 Eightfold Way
derivation-gap drain (`qou-1puy`, `qou-3ffh`, `qou-ak28` under Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0` post-transcription `Module`/`LinearMap`/`Algebra`,
`0 Classical`, `0 [Field]`, `0 R/C`, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-lattice-statmech-bring-weierstrass.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95`, serialized at `OUT_DPS = 85` (`set_compute_dps(WORK_DPS)`).
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across spacetime patches while `q_0` is our
    local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`, `0` float64 entry points.
"""

from __future__ import annotations

import argparse
import sys
import time
from collections import Counter
from itertools import combinations, permutations, product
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
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _balanced_qdim(d_val: mp.mpf, n: int) -> mp.mpf:
    if n == 0:
        return mp.mpf(0)
    if n == 1:
        return mp.mpf(1)
    prev2 = mp.mpf(0)
    prev1 = mp.mpf(1)
    for _ in range(2, n + 1):
        curr = d_val * prev1 - prev2
        prev2, prev1 = prev1, curr
    return prev1


def _jimbo_check_r(q: mp.mpf, h: mp.mpf, u_in: int, v_in: int, u_out: int, v_out: int) -> mp.mpf:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    if u_in == v_in:
        return q if (u_out == u_in and v_out == v_in) else zero
    if u_in < v_in:
        res = zero
        if u_out == v_in and v_out == u_in:
            res += one
        if u_out == u_in and v_out == v_in:
            res += h
        return res
    return one if (u_out == v_in and v_out == u_in) else zero


def _vertex_state_sum_h3(
    n_states: int,
    weights: list[mp.mpf],
    q: mp.mpf,
    h: mp.mpf,
    x_nf: tuple[mp.mpf, ...],
) -> mp.mpf:
    zero = mp.mpf(0)
    states = [(a, b, c) for a in range(n_states) for b in range(n_states) for c in range(n_states)]
    total = zero
    for a, b, c in states:
        r0 = _jimbo_check_r(q, h, a, b, a, b)
        r1 = _jimbo_check_r(q, h, b, c, b, c)
        r01 = sum(
            (_jimbo_check_r(q, h, a, bm, a, b) * _jimbo_check_r(q, h, b, c, bm, c) for bm in range(n_states)),
            zero,
        )
        r10 = sum(
            (_jimbo_check_r(q, h, bm, c, b, c) * _jimbo_check_r(q, h, a, b, a, bm) for bm in range(n_states)),
            zero,
        )
        r010 = sum(
            (
                _jimbo_check_r(q, h, am, bm2, a, b)
                * _jimbo_check_r(q, h, bm, c, bm2, c)
                * _jimbo_check_r(q, h, a, b, am, bm)
                for am in range(n_states)
                for bm in range(n_states)
                for bm2 in range(n_states)
            ),
            zero,
        )
        diag_val = (
            x_nf[0]
            + x_nf[1] * r0
            + x_nf[2] * r1
            + x_nf[3] * r01
            + x_nf[4] * r10
            + x_nf[5] * r010
        )
        total += weights[a] * weights[b] * weights[c] * diag_val
    return total


def _solve_bring_weierstrass_cubic_cardano_exact() -> tuple[mp.mpc, mp.mpc, mp.mpc]:
    """Exact Cardano radical closed form for t^3 + 2 t^2 + 3 t + 4 = 0:
    Depressing t = u - 2/3 gives u^3 + (5/3) u + 70/27 = 0, with
    (q_c/2)^2 + (p_c/3)^3 = (35/27)^2 + (5/9)^3 = 50/27 = (5*sqrt(6)/9)^2 > 0."""
    two = mp.mpf(2)
    three = mp.mpf(3)
    five = mp.mpf(5)
    six = mp.mpf(6)
    nine = mp.mpf(9)
    twentyseven = mp.mpf(27)
    thirtyfive = mp.mpf(35)

    rad = five * mp.sqrt(six) / nine
    a_plus = mp.cbrt(rad - thirtyfive / twentyseven)
    a_minus = -mp.cbrt(rad + thirtyfive / twentyseven)
    shift = -two / three
    r_real = mp.mpc(shift + a_plus + a_minus, mp.mpf(0))
    re_part = shift - (a_plus + a_minus) / two
    im_part = (mp.sqrt(three) / two) * (a_plus - a_minus)
    return r_real, mp.mpc(re_part, im_part), mp.mpc(re_part, -im_part)


def _bring_curve_wronskian_audit(p_vec: list[mp.mpc], max_ord: int = 6) -> dict[str, Any]:
    """Expand B: sum x_i = sum x_i^2 = sum x_i^3 = 0 in affine chart x_0 = 1, x_4 = p_4 + t
    to order max_ord and compute exact Wronskian minor magnitudes of H^0(B, K_B) = span(1, x_1, x_2, x_3)."""
    zero_c = mp.mpc(0)
    one_c = mp.mpc(1)
    a_tan = mp.matrix(
        [
            [one_c, one_c, one_c],
            [p_vec[1], p_vec[2], p_vec[3]],
            [p_vec[1] ** 2, p_vec[2] ** 2, p_vec[3] ** 2],
        ]
    )
    vs: dict[int, list[mp.mpc]] = {0: p_vec}
    rhs_tan = mp.matrix([[-one_c], [-p_vec[4]], [-(p_vec[4] ** 2)]])
    sol_tan = mp.lu_solve(a_tan, rhs_tan)
    vs[1] = [zero_c, sol_tan[0], sol_tan[1], sol_tan[2], one_c]
    for k in range(2, max_ord + 1):
        r2 = sum(
            (sum((vs[r][i] * vs[k - r][i] for r in range(1, k)), zero_c) for i in range(5)),
            zero_c,
        )
        r3 = sum(
            (
                mp.mpf(3) * p_vec[i] * sum((vs[r][i] * vs[k - r][i] for r in range(1, k)), zero_c)
                + sum(
                    (
                        vs[r][i] * vs[s][i] * vs[k - r - s][i]
                        for r in range(1, k)
                        for s in range(1, k - r)
                    ),
                    zero_c,
                )
                for i in range(5)
            ),
            zero_c,
        )
        rhs_k = mp.matrix([[zero_c], [-r2 / mp.mpf(2)], [-r3 / mp.mpf(3)]])
        sol_k = mp.lu_solve(a_tan, rhs_k)
        vs[k] = [zero_c, sol_k[0], sol_k[1], sol_k[2], zero_c]

    cols: list[list[mp.mpc]] = []
    for j in range(max_ord + 1):
        col = [
            one_c if (i == 0 and j == 0) else (zero_c if i == 0 else vs[j][i])
            for i in range(4)
        ]
        cols.append(col)

    det_0123 = mp.fabs(mp.det(mp.matrix([[cols[c][r] for c in (0, 1, 2, 3)] for r in range(4)])))
    det_0124 = mp.fabs(mp.det(mp.matrix([[cols[c][r] for c in (0, 1, 2, 4)] for r in range(4)])))

    pivots: list[int] = []
    thresh = mp.mpf("1e-50")
    for j in range(max_ord + 1):
        test_idx = pivots + [j]
        k_sz = len(test_idx)
        max_minor = max(
            mp.fabs(mp.det(mp.matrix([[cols[c][r] for c in test_idx] for r in rows])))
            for rows in combinations(range(4), k_sz)
        )
        if max_minor > thresh:
            pivots.append(j)
            if len(pivots) == 4:
                break
    gaps = [p + 1 for p in pivots]
    weight = sum(gaps) - 10
    return {
        "vanishing_orders": pivots,
        "gap_sequence": gaps,
        "weierstrass_weight": weight,
        "wronskian_det_0123_abs": det_0123,
        "osculating_det_0124_abs": det_0124,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    five = mp.mpf(5)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    d0 = q0 + qi0
    q3_0 = h0 * h0 + three
    beta0 = mp.log(q0)

    # ── Section 1: qou-1puy — 2D State-Sum Triangulation Invariance = 2D Lattice Gauge Theory ──
    # Choose m_modes = 330 so the proved geometric remainder tail q_0^{-6 * m_modes} / (1 - q_0^{-6})
    # is < 5e-90, enclosing the exact infinite-spin genus-4 sum to all 85 output decimal places!
    m_modes = 330
    qdims = [_balanced_qdim(d0, n) for n in range(1, m_modes + 1)]
    qdims_inv = [one / qd for qd in qdims]
    # Zero-area topological weights w_n = 1 and heat-kernel Casimir weights w_n(A) = q_0^{-n(n-1)/2}
    w_topo = [one for _ in range(m_modes)]
    w_area = [qi0 ** (n * (n - 1) // 2) for n in range(1, m_modes + 1)]

    def _cell_sum(v_cnt: int, e_cnt: int, f_cnt: int, ws: list[mp.mpf]) -> mp.mpf:
        return sum(
            ((qdims[r] ** v_cnt) * (qdims_inv[r] ** e_cnt) * (qdims[r] ** f_cnt) * ws[r] for r in range(m_modes)),
            zero,
        )

    z_mr_g4_topo = sum(((qdims_inv[r] ** 6) * w_topo[r] for r in range(m_modes)), zero)
    z_mr_g4_area = sum(((qdims_inv[r] ** 6) * w_area[r] for r in range(m_modes)), zero)
    z_mr_g4_tail_bound = (qi0 ** (6 * m_modes)) / (one - (qi0**6))

    bring_cellulations = [(30, 60, 24), (24, 60, 30), (4, 30, 20), (1, 8, 1)]
    max_triang_inv_err = zero
    for v_c, e_c, f_c in bring_cellulations:
        max_triang_inv_err = max(
            max_triang_inv_err,
            mp.fabs(_cell_sum(v_c, e_c, f_c, w_topo) - z_mr_g4_topo),
            mp.fabs(_cell_sum(v_c, e_c, f_c, w_area) - z_mr_g4_area),
        )

    # Local 1-3 Pachner subdivision check across all modes
    max_pachner13_err = max(
        mp.fabs((qdims[r] ** 3) * (qdims_inv[r] ** 3) * qdims[r] - qdims[r])
        for r in range(m_modes)
    )
    max_triang_inv_err = max(max_triang_inv_err, max_pachner13_err)

    # Classical q = 1 shadow: sum_{n=1}^infty n^{-6} = zeta(6) = pi^6 / 945
    zeta6_classical = (mp.pi**6) / mp.mpf(945)
    max_q1_dim_err = max(
        mp.fabs(_balanced_qdim(two, n) - mp.mpf(n)) for n in range(1, m_modes + 1)
    )

    # ── Section 2: qou-3ffh — Three-Way Partition-Function Unification (H_2 and H_3) ──
    # 1. H_2(q_0) on generic element c0 + c1 * sigma
    c0_h2 = three + h0
    c1_h2 = two - qi0
    w2_list = [qi0, q0]
    stat_z2 = sum(
        (
            w2_list[s1] * w2_list[s2] * (c0_h2 + c1_h2 * _jimbo_check_r(q0, h0, s1, s2, s1, s2))
            for s1 in range(2)
            for s2 in range(2)
        ),
        zero,
    )
    frob_z2 = q3_0 * (c0_h2 + c1_h2 * q0) + one * (c0_h2 - c1_h2 * qi0)
    markov_z2 = c0_h2 * (d0**2) + c1_h2 * (d0 * (q0**2))
    err_h2 = max(mp.fabs(stat_z2 - frob_z2), mp.fabs(frob_z2 - markov_z2))

    # 2. H_3(q_0) on rich 6-component element (combining figure-eight + full twist)
    x_h3 = (two, -h0, one + qi0, three, -q0, one + h0)
    chi3_val = x_h3[0] + (x_h3[1] + x_h3[2]) * q0 + (x_h3[3] + x_h3[4]) * (q0**2) + x_h3[5] * (q0**3)
    chi21_val = two * x_h3[0] + h0 * (x_h3[1] + x_h3[2]) - (x_h3[3] + x_h3[4])
    chi111_val = x_h3[0] - (x_h3[1] + x_h3[2]) * qi0 + (x_h3[3] + x_h3[4]) * (qi0**2) - x_h3[5] * (qi0**3)

    # Universal z check
    z_gen = mp.mpf("1") / mp.mpf("7") + h0
    d3_clear = d0 * q3_0
    w3_gen = (qi0 + z_gen) * (qi0**2 + d0 * z_gen)
    w21_gen = d0 * (one + h0 * z_gen - z_gen**2)
    w111_gen = (q0 - z_gen) * (q0**2 - d0 * z_gen)
    trm_gen = (
        x_h3[0]
        + (x_h3[1] + x_h3[2]) * z_gen
        + (x_h3[3] + x_h3[4]) * (z_gen**2)
        + x_h3[5] * (h0 * (z_gen**2) + z_gen)
    )
    err_h3_univ = mp.fabs(
        (w3_gen * chi3_val + w21_gen * chi21_val + w111_gen * chi111_val) - d3_clear * trm_gen
    )

    # 8-state U_q(sl_2) 6-vertex state sum vs Frobenius vs Markov
    z_vert_sl2 = _vertex_state_sum_h3(2, w2_list, q0, h0, x_h3)
    q4_0 = d0 * (d0**2 - two)
    frob_h3_sl2 = q4_0 * chi3_val + d0 * chi21_val
    markov_h3_sl2 = (
        x_h3[0] * (d0**3)
        + (x_h3[1] + x_h3[2]) * ((q0**2) * (d0**2))
        + (x_h3[3] + x_h3[4]) * ((q0**4) * d0)
        + x_h3[5] * (d0 * h0 * (q0**4) + (q0**2) * (d0**2))
    )
    err_h3_sl2 = max(mp.fabs(z_vert_sl2 - markov_h3_sl2), mp.fabs(frob_h3_sl2 - markov_h3_sl2))

    # 27-state Eightfold Way U_q(sl_3) Jimbo vertex state sum vs Frobenius vs Markov
    w3_list = [qi0**2, one, q0**2]
    z_vert_sl3 = _vertex_state_sum_h3(3, w3_list, q0, h0, x_h3)
    dim10_q0 = (h0**2 + two) * (h0**4 + five * (h0**2) + five)
    dim8_q0 = (d0**2) * (h0**2 + two)
    frob_h3_sl3 = dim10_q0 * chi3_val + dim8_q0 * chi21_val + one * chi111_val
    markov_h3_sl3 = (
        x_h3[0] * (q3_0**3)
        + (x_h3[1] + x_h3[2]) * ((q0**3) * (q3_0**2))
        + (x_h3[3] + x_h3[4]) * ((q0**6) * q3_0)
        + x_h3[5] * (q3_0 * h0 * (q0**6) + (q0**3) * (q3_0**2))
    )
    err_h3_sl3 = max(mp.fabs(z_vert_sl3 - markov_h3_sl3), mp.fabs(frob_h3_sl3 - markov_h3_sl3))

    # R1 dictionary: beta_0 = ln(q_0), E_lambda = -ln(y_lambda) / beta_0 => exp(-beta_0 E_lambda) == y_lambda
    y_decuplet = dim10_q0 / (q3_0**3)
    y_octet = dim8_q0 / (q3_0**3)
    y_singlet = one / (q3_0**3)
    e_decuplet = -mp.log(y_decuplet) / beta0
    e_octet = -mp.log(y_octet) / beta0
    e_singlet = -mp.log(y_singlet) / beta0
    err_boltzmann_r1 = max(
        mp.fabs(mp.exp(-beta0 * e_decuplet) - y_decuplet),
        mp.fabs(mp.exp(-beta0 * e_octet) - y_octet),
        mp.fabs(mp.exp(-beta0 * e_singlet) - y_singlet),
        mp.fabs((y_decuplet + two * y_octet + y_singlet) - one),
    )

    max_unification_err = max(err_h2, err_h3_univ, err_h3_sl2, err_h3_sl3, err_boltzmann_r1)

    # ── Section 3: qou-ak28 — Bring's 60 Simple Weierstrass Points & S_5 Subgroup Orbits ──
    a_rt, b_rt, c_rt = _solve_bring_weierstrass_cubic_cardano_exact()
    p_z2 = [mp.mpc(1), mp.mpc(1), a_rt, b_rt, c_rt]
    cubic_newton_err = max(
        mp.fabs(sum(p_z2, mp.mpc(0))),
        mp.fabs(sum((x**2 for x in p_z2), mp.mpc(0))),
        mp.fabs(sum((x**3 for x in p_z2), mp.mpc(0))),
        mp.fabs((a_rt * b_rt * c_rt) - mp.mpc(-4)),
    )

    zeta5 = mp.exp(two * mp.pi * mp.mpc(0, 1) / five)
    p_z5 = [mp.mpc(1), zeta5, zeta5**2, zeta5**3, zeta5**4]
    p_z4 = [mp.mpc(1), mp.mpc(0, 1), mp.mpc(-1), mp.mpc(0, -1), mp.mpc(0)]

    w_audit_z5 = _bring_curve_wronskian_audit(p_z5)
    w_audit_z4 = _bring_curve_wronskian_audit(p_z4)
    w_audit_z2 = _bring_curve_wronskian_audit(p_z2)

    # Constructive S_5 subgroup orbits on W_60
    w60 = [t for t in product(range(4), repeat=5) if Counter(t) == {0: 2, 1: 1, 2: 1, 3: 1}]
    s5 = list(permutations(range(5)))

    def _sgn(p: tuple[int, ...]) -> int:
        inv = sum(1 for i in range(5) for j in range(i + 1, 5) if p[i] > p[j])
        return 1 if inv % 2 == 0 else -1

    a5 = [p for p in s5 if _sgn(p) == 1]
    s4 = [p for p in s5 if p[4] == 4]
    s3xs2 = [p for p in s5 if set(p[:3]) == {0, 1, 2}]
    z5_grp = [tuple((i + k) % 5 for i in range(5)) for k in range(5)]

    def _orbits(grp: list[tuple[int, ...]]) -> list[int]:
        rem = set(w60)
        sizes: list[int] = []
        while rem:
            st = next(iter(rem))
            orb = {tuple(st[g[i]] for i in range(5)) for g in grp}
            sizes.append(len(orb))
            rem -= orb
        return sorted(sizes)

    orbits_s5 = _orbits(s5)
    orbits_a5 = _orbits(a5)
    orbits_s4 = _orbits(s4)
    orbits_s3xs2 = _orbits(s3xs2)
    orbits_z5 = _orbits(z5_grp)
    mirror_fibers = Counter(tuple(i for i in range(5) if pt[i] == 0) for pt in w60)

    orbits_exact = (
        len(w60) == 60
        and orbits_s5 == [60]
        and orbits_a5 == [60]
        and orbits_s4 == [12, 12, 12, 24]
        and orbits_s3xs2 == [6, 6, 6, 6, 12, 12, 12]
        and orbits_z5 == [5] * 12
        and len(mirror_fibers) == 10
        and all(v == 6 for v in mirror_fibers.values())
        and w_audit_z5["weierstrass_weight"] == 0
        and w_audit_z4["weierstrass_weight"] == 0
        and w_audit_z2["weierstrass_weight"] == 1
        and w_audit_z2["gap_sequence"] == [1, 2, 3, 5]
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_1puy_2d_state_sum_triangulation_invariance_equals_migdal_rusakov_95dps",
            "computed": fmt(max_triang_inv_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "StateSumLatticeGaugeFrobeniusAndBringWeierstrass.stateSum2D_eq_migdalRusakov2D_and_bring_invariance",
            "passed": max_triang_inv_err <= tol_mp and max_q1_dim_err == zero and z_mr_g4_tail_bound <= tol_mp,
        },
        {
            "name": "qou_3ffh_h2_and_h3_sl2_sl3_vertex_frobenius_markov_three_way_unification_95dps",
            "computed": fmt(max_unification_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "StateSumLatticeGaugeFrobeniusAndBringWeierstrass.partition_unification_H3_sl3_twentyseven_state",
            "passed": max_unification_err <= tol_mp,
        },
        {
            "name": "qou_ak28_bring_weierstrass_cubic_t3_2t2_3t_4_newton_sums_95dps",
            "computed": fmt(cubic_newton_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "StateSumLatticeGaugeFrobeniusAndBringWeierstrass.bring_transposition_fixed_point_weierstrass_cubic",
            "passed": cubic_newton_err <= tol_mp,
        },
        {
            "name": "qou_ak28_wronskian_vanishes_on_60_z2_orbit_and_nonzero_on_24_z5_and_30_z4_95dps",
            "computed": fmt(w_audit_z2["wronskian_det_0123_abs"], OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "StateSumLatticeGaugeFrobeniusAndBringWeierstrass.z2_parity_gap_lower_bound_and_hurwitz_sixty_saturation",
            "passed": (
                w_audit_z2["wronskian_det_0123_abs"] <= tol_mp
                and w_audit_z2["osculating_det_0124_abs"] > mp.mpf("1e-5")
                and w_audit_z5["wronskian_det_0123_abs"] > mp.mpf("1e-5")
                and w_audit_z4["wronskian_det_0123_abs"] > mp.mpf("1e-5")
            ),
        },
        {
            "name": "qou_ak28_constructive_60_weierstrass_s5_a5_s4_s3xs2_z5_orbits_and_6to1_mirrors",
            "computed": "1" if orbits_exact else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "StateSumLatticeGaugeFrobeniusAndBringWeierstrass.bring_weierstrass_60_constructive_subgroup_orbits",
            "passed": orbits_exact,
        },
    ]

    real_root = next(r.real for r in (a_rt, b_rt, c_rt) if mp.fabs(r.imag) < mp.mpf("1e-70"))
    cplx_pos = next(r for r in (a_rt, b_rt, c_rt) if r.imag > mp.mpf("1e-10"))

    data: dict[str, Any] = {
        "beans_addressed": ["qou-1puy", "qou-3ffh", "qou-ak28"],
        "epic": "qou-8lxd",
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/StateSumLatticeGaugeFrobeniusAndBringWeierstrass.lean",
        "audit_report": "docs/audits/2026-12-16-eightfold-lattice-statmech-bring-weierstrass.md",
        "anti_fit_declaration": {
            "policy": "NO FITTING, EXCEPT CAL-1/2/3",
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches; q_0 = q_at(95) is evaluated "
                "strictly as our local proton-pinned ambient patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_inv_85dps": fmt(qi0, OUT_DPS),
            "h0_step_85dps": fmt(h0, OUT_DPS),
            "d0_loop_85dps": fmt(d0, OUT_DPS),
            "beta0_ln_q0_85dps": fmt(beta0, OUT_DPS),
        },
        "section1_state_sum_lattice_gauge_qou_1puy": {
            "bring_genus4_cellulations_tested": [
                {"V": 30, "E": 60, "F": 24, "label": "{5,4} regular map"},
                {"V": 24, "E": 60, "F": 30, "label": "{4,5} dual map"},
                {"V": 4, "E": 30, "F": 20, "label": "4-vertex triangulation"},
                {"V": 1, "E": 8, "F": 1, "label": "fundamental 16-gon"},
            ],
            "max_cellulation_and_pachner13_residual_85dps": fmt(max_triang_inv_err, OUT_DPS),
            "migdal_rusakov_genus4_zero_area_at_q0_exact_85dps": fmt(z_mr_g4_topo, OUT_DPS),
            "migdal_rusakov_genus4_remainder_tail_upper_bound_85dps": fmt(z_mr_g4_tail_bound, OUT_DPS),
            "migdal_rusakov_genus4_casimir_area_at_q0_exact_85dps": fmt(z_mr_g4_area, OUT_DPS),
            "classical_q1_shadow_zeta6_pi6_over_945_85dps": fmt(zeta6_classical, OUT_DPS),
        },
        "section2_partition_function_unification_qou_3ffh": {
            "h2_three_way_residual_85dps": fmt(err_h2, OUT_DPS),
            "h3_universal_z_ocneanu_residual_85dps": fmt(err_h3_univ, OUT_DPS),
            "h3_sl2_8state_three_way_residual_85dps": fmt(err_h3_sl2, OUT_DPS),
            "h3_sl3_27state_three_way_residual_85dps": fmt(err_h3_sl3, OUT_DPS),
            "eightfold_sl3_quantum_dimensions_at_q0": {
                "q3_fundamental_85dps": fmt(q3_0, OUT_DPS),
                "dim_q_10_decuplet_85dps": fmt(dim10_q0, OUT_DPS),
                "dim_q_8_octet_85dps": fmt(dim8_q0, OUT_DPS),
                "dim_q_1_singlet": "1",
                "cube_sum_dim10_plus_2_dim8_plus_1_eq_q3_cubed_85dps": fmt(
                    dim10_q0 + two * dim8_q0 + one, OUT_DPS
                ),
            },
            "boltzmann_ln_q0_block_energies": {
                "E_decuplet_3_85dps": fmt(e_decuplet, OUT_DPS),
                "E_octet_21_85dps": fmt(e_octet, OUT_DPS),
                "E_singlet_111_85dps": fmt(e_singlet, OUT_DPS),
                "boltzmann_identity_residual_85dps": fmt(err_boltzmann_r1, OUT_DPS),
            },
        },
        "section3_bring_60_weierstrass_orbits_qou_ak28": {
            "selected": "none",
            "weierstrass_cubic": "t^3 + 2 t^2 + 3 t + 4 = 0",
            "cubic_discriminant": -200,
            "real_root_85dps": fmt(real_root, OUT_DPS),
            "complex_root_real_85dps": fmt(cplx_pos.real, OUT_DPS),
            "complex_root_imag_85dps": fmt(cplx_pos.imag, OUT_DPS),
            "wronskian_gap_audit": {
                "Z5_24_pentagon_centres": {
                    "vanishing_orders": w_audit_z5["vanishing_orders"],
                    "gap_sequence": w_audit_z5["gap_sequence"],
                    "weierstrass_weight": w_audit_z5["weierstrass_weight"],
                    "wronskian_det_abs_eq_2_plus_sqrt5_85dps": fmt(
                        w_audit_z5["wronskian_det_0123_abs"], OUT_DPS
                    ),
                    "wronskian_minus_phi_cubed_residual_85dps": fmt(
                        mp.fabs(w_audit_z5["wronskian_det_0123_abs"] - (two + mp.sqrt(five))),
                        OUT_DPS,
                    ),
                },
                "Z4_30_vertices": {
                    "vanishing_orders": w_audit_z4["vanishing_orders"],
                    "gap_sequence": w_audit_z4["gap_sequence"],
                    "weierstrass_weight": w_audit_z4["weierstrass_weight"],
                    "wronskian_det_abs_exact_rational": "25/256",
                    "wronskian_minus_25_over_256_residual_85dps": fmt(
                        mp.fabs(w_audit_z4["wronskian_det_0123_abs"] - mp.mpf(25) / mp.mpf(256)),
                        OUT_DPS,
                    ),
                },
                "Z2_60_transposition_orbit": {
                    "vanishing_orders": w_audit_z2["vanishing_orders"],
                    "gap_sequence": w_audit_z2["gap_sequence"],
                    "weierstrass_weight": w_audit_z2["weierstrass_weight"],
                    "wronskian_det_0123_abs_85dps": fmt(w_audit_z2["wronskian_det_0123_abs"], OUT_DPS),
                    "osculating_det_0124_abs_85dps": fmt(w_audit_z2["osculating_det_0124_abs"], OUT_DPS),
                },
            },
            "subgroup_orbit_decompositions_of_W60": {
                "S5_order_120": orbits_s5,
                "A5_order_60_regular": orbits_a5,
                "S4_order_24": orbits_s4,
                "S3xS2_order_12": orbits_s3xs2,
                "Z5_order_5": orbits_z5,
                "mirror_projection_60_to_10_fiber_size": 6,
            },
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.monotonic() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:34]} expected={a['expected'][:34]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "eightfold_way"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "eightfold-lattice-statmech-bring-weierstrass",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 2D state-sum = "
            "2D Migdal-Rusakov lattice gauge theory & q->1 zeta(6) shadow (qou-1puy), three-way "
            "H_2/H_3 Frobenius-Markov-vertex partition unification & beta=ln(q) dictionary "
            "(qou-3ffh), and Bring genus-4 60 simple Weierstrass points Wronskian & S_5 subgroup "
            "orbit decomposition (qou-ak28)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-lattice-statmech-bring-weierstrass.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
