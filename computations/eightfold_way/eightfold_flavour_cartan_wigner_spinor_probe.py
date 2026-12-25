#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output verification of 36-state extended Gell-Mann-Nishijima flavour Cartan hypercharge and third-grading orthogonality (qou-yw3v, qou-n6ls), Wigner <=2-row k>=5 self-conjugate exclusion, [3,2,1] SU(N)_q dimensions, and cleared (2,2) vs [5]_q! polynomial ratios across varying q(x) > 1 (qou-wg3c), and D10 SU(2)->SO(3) spinor double-cover vs D11 independence (qou-x0th).
"""95-dps working / 85-dps output zero-fit probe for Wave-11B Eightfold Way
derivation-gap drain (`qou-yw3v`, `qou-n6ls`, `qou-wg3c`, `qou-x0th` under Epic `qou-8lxd`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` array/grid or linear-space imports, `0` choice/field/analytic imports):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FlavourCartanWignerRowCapAndSpinorDoubleCover.lean`

Key structural & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic patches;
    `q_0` (`q_at(WORK_DPS)`) is solely our local solar/galactic ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean), `0` fitted MeV values,
    `0` root-finders/quadratures.
"""
from __future__ import annotations

import argparse
import itertools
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


def _qint_mp(k: int, qv: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [k]_q via Chebyshev recurrence."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    d = qv + mp.mpf(1) / qv
    p0, p1 = mp.mpf(0), mp.mpf(1)
    for _ in range(2, k + 1):
        p0, p1 = p1, d * p1 - p0
    return p1


def _partitions(n: int, max_part: int | None = None) -> list[tuple[int, ...]]:
    if max_part is None:
        max_part = n
    if n == 0:
        return [()]
    out: list[tuple[int, ...]] = []
    for first in range(min(n, max_part), 0, -1):
        for rest in _partitions(n - first, first):
            out.append((first,) + rest)
    return out


def _conjugate_partition(part: tuple[int, ...]) -> tuple[int, ...]:
    if not part:
        return ()
    return tuple(sum(1 for r in part if r > j) for j in range(part[0]))


def _audit_flavour_cartan_and_third_grading() -> dict[str, Any]:
    """Verify qou-yw3v & qou-n6ls across all 36 benchmark quark & hadron states."""
    quarks = {
        "u": (1, 1, 0, 0),
        "d": (-1, 1, 0, 0),
        "s": (0, 1, -1, 0),
        "c": (0, 1, 0, 1),
    }

    def add_st(*states: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
        return (
            sum(x[0] for x in states),
            sum(x[1] for x in states),
            sum(x[2] for x in states),
            sum(x[3] for x in states),
        )

    def conj_st(st: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
        return (-st[0], -st[1], -st[2], -st[3])

    def three_yf(st: tuple[int, int, int, int]) -> int:
        return st[1] + 3 * st[2] + 3 * st[3]

    def six_q(st: tuple[int, int, int, int]) -> int:
        return 3 * st[0] + three_yf(st)

    u, d, s, c = quarks["u"], quarks["d"], quarks["s"], quarks["c"]

    benchmark_36: list[tuple[str, str, tuple[int, int, int, int], int, int]] = [
        # 4 fundamental quarks
        ("quark", "u", u, 1, 4),
        ("quark", "d", d, 1, -2),
        ("quark", "s", s, -2, -2),
        ("quark", "c", c, 4, 4),
        # 8 baryon octet
        ("baryon_octet", "p", add_st(u, u, d), 3, 6),
        ("baryon_octet", "n", add_st(u, d, d), 3, 0),
        ("baryon_octet", "Sigma+", add_st(u, u, s), 0, 6),
        ("baryon_octet", "Sigma0", add_st(u, d, s), 0, 0),
        ("baryon_octet", "Sigma-", add_st(d, d, s), 0, -6),
        ("baryon_octet", "Lambda0", add_st(u, d, s), 0, 0),
        ("baryon_octet", "Xi0", add_st(u, s, s), -3, 0),
        ("baryon_octet", "Xi-", add_st(d, s, s), -3, -6),
        # 10 baryon decuplet
        ("baryon_decuplet", "Delta++", add_st(u, u, u), 3, 12),
        ("baryon_decuplet", "Delta+", add_st(u, u, d), 3, 6),
        ("baryon_decuplet", "Delta0", add_st(u, d, d), 3, 0),
        ("baryon_decuplet", "Delta-", add_st(d, d, d), 3, -6),
        ("baryon_decuplet", "Sigma*+", add_st(u, u, s), 0, 6),
        ("baryon_decuplet", "Sigma*0", add_st(u, d, s), 0, 0),
        ("baryon_decuplet", "Sigma*-", add_st(d, d, s), 0, -6),
        ("baryon_decuplet", "Xi*0", add_st(u, s, s), -3, 0),
        ("baryon_decuplet", "Xi*-", add_st(d, s, s), -3, -6),
        ("baryon_decuplet", "Omega-", add_st(s, s, s), -6, -6),
        # 8 pseudoscalar meson octet
        ("meson_octet", "K+", add_st(u, conj_st(s)), 3, 6),
        ("meson_octet", "K0", add_st(d, conj_st(s)), 3, 0),
        ("meson_octet", "pi+", add_st(u, conj_st(d)), 0, 6),
        ("meson_octet", "pi0", add_st(u, conj_st(u)), 0, 0),
        ("meson_octet", "eta8", add_st(s, conj_st(s)), 0, 0),
        ("meson_octet", "pi-", add_st(d, conj_st(u)), 0, -6),
        ("meson_octet", "Kbar0", add_st(s, conj_st(d)), -3, 0),
        ("meson_octet", "K-", add_st(s, conj_st(u)), -3, -6),
        # 6 charmed baryons
        ("charmed_baryon", "Lambda_c+", add_st(u, d, c), 6, 6),
        ("charmed_baryon", "Sigma_c++", add_st(u, u, c), 6, 12),
        ("charmed_baryon", "Sigma_c+", add_st(u, d, c), 6, 6),
        ("charmed_baryon", "Sigma_c0", add_st(d, d, c), 6, 0),
        ("charmed_baryon", "Xi_cc++", add_st(u, c, c), 9, 12),
        ("charmed_baryon", "Omega_c0", add_st(s, s, c), 0, 0),
    ]

    gmn_36_ok = all(
        three_yf(st) == exp_yf and six_q(st) == exp_6q
        for _, _, st, exp_yf, exp_6q in benchmark_36
    )
    hadrons_integer_q_ok = all(
        six_q(st) % 6 == 0 for fam, _, st, _, _ in benchmark_36 if fam != "quark"
    )

    cartan_mat = sp.Matrix([list(u), list(d), list(s), list(c)])
    det_cartan_4 = int(cartan_mat.det())

    sigma0 = add_st(u, d, s)
    omega_c0 = add_st(s, s, c)
    sc_quark_collision = (s[1] == c[1] and s[0] == c[0] and (s[2], s[3]) != (c[2], c[3]))
    sigma0_omegac0_collision = (
        sigma0[0] == omega_c0[0]
        and sigma0[1] == omega_c0[1]
        and three_yf(sigma0) == three_yf(omega_c0)
        and six_q(sigma0) == six_q(omega_c0)
        and (sigma0[2], sigma0[3]) != (omega_c0[2], omega_c0[3])
    )

    return {
        "total_benchmark_states": len(benchmark_36),
        "family_counts": {
            "quarks": 4,
            "baryon_octet": 8,
            "baryon_decuplet": 10,
            "pseudoscalar_meson_octet": 8,
            "charmed_baryons": 6,
        },
        "all_36_gmn_exact": gmn_36_ok,
        "all_32_colour_singlet_hadrons_integer_Q": hadrons_integer_q_ok,
        "four_quark_cartan_matrix_determinant": det_cartan_4,
        "orthogonality_and_non_determination": {
            "s_and_c_share_threeB_and_twoI3_with_distinct_S_C": sc_quark_collision,
            "Sigma0_and_Omegac0_share_B_I3_Yf_Q_with_distinct_S_C": sigma0_omegac0_collision,
            "premise_carrier": "ThirdKnotFlavourGradingPremise",
            "selected": "none",
        },
        "all_exact": (
            len(benchmark_36) == 36
            and gmn_36_ok
            and hadrons_integer_q_ok
            and abs(det_cartan_4) == 2
            and sc_quark_collision
            and sigma0_omegac0_collision
        ),
    }


def _audit_wigner_row_cap_and_coefficients(q0_local: mp.mpf) -> dict[str, Any]:
    """Verify qou-wg3c <=2-row self-conjugate exclusion, [3,2,1] SU(N)_q, and cleared ratios."""
    two_row_self_conj_by_k: dict[str, list[list[int]]] = {}
    for k_val in range(1, 9):
        sc_two = [
            list(pt)
            for pt in _partitions(k_val)
            if len(pt) <= 2 and pt == _conjugate_partition(pt)
        ]
        two_row_self_conj_by_k[str(k_val)] = sc_two

    two_row_classification_ok = (
        two_row_self_conj_by_k["1"] == [[1]]
        and two_row_self_conj_by_k["2"] == []
        and two_row_self_conj_by_k["3"] == [[2, 1]]
        and two_row_self_conj_by_k["4"] == [[2, 2]]
        and all(two_row_self_conj_by_k[str(k)] == [] for k in range(5, 9))
    )

    # Symbolic polynomial checks over Z[q, q^-1]
    q = sp.Symbol("q", positive=True)
    qi = sp.Integer(1) / q

    def qint_sym(k: int) -> Any:
        if k == 0:
            return sp.Integer(0)
        return sp.simplify((q**k - qi**k) / (q - qi))

    # [3, 2, 1] contents [-2, -1, 0, 0, 1, 2], hooks [5, 3, 3, 1, 1, 1]
    hook_321_sym = qint_sym(5) * (qint_sym(3) ** 2)
    num_321_n2 = qint_sym(0) * qint_sym(1) * (qint_sym(2) ** 2) * qint_sym(3) * qint_sym(4)
    num_321_n3 = qint_sym(1) * qint_sym(2) * (qint_sym(3) ** 2) * qint_sym(4) * qint_sym(5)
    num_321_n4 = qint_sym(2) * qint_sym(3) * (qint_sym(4) ** 2) * qint_sym(5) * qint_sym(6)

    staircase_sym_ok = (
        num_321_n2 == 0
        and sp.simplify(num_321_n3 - (qint_sym(2) * qint_sym(4)) * hook_321_sym) == 0
        and sp.simplify(
            qint_sym(3) * num_321_n4
            - (qint_sym(2) * (qint_sym(4) ** 2) * qint_sym(6)) * hook_321_sym
        )
        == 0
    )

    # Wigner (2, 2) vs [5]_q! symbolic identities
    dim_22_sym = q**2 + qi**2
    hook_22_sym = qint_sym(3) * (qint_sym(2) ** 2)
    qfact4_sym = qint_sym(4) * qint_sym(3) * qint_sym(2)
    qfact5_sym = qint_sym(5) * qfact4_sym
    w_22_sym = (dim_22_sym**2) / qfact4_sym

    wigner_poly_ok = (
        sp.simplify(dim_22_sym * hook_22_sym - qfact4_sym) == 0
        and sp.simplify(qfact5_sym - (qint_sym(5) * dim_22_sym) * hook_22_sym) == 0
        and sp.simplify(w_22_sym - dim_22_sym / hook_22_sym) == 0
    )

    # 85-dps evaluation at local ambient patch benchmark q_0 (0 fitted MeV values, selected='none')
    q0_inv = mp.mpf(1) / q0_local
    hq0 = q0_local - q0_inv
    q2_q0 = _qint_mp(2, q0_local)
    q3_q0 = _qint_mp(3, q0_local)
    q4_q0 = _qint_mp(4, q0_local)
    q5_q0 = _qint_mp(5, q0_local)
    q6_q0 = _qint_mp(6, q0_local)

    dim_22_q0 = q0_local**2 + q0_inv**2
    hook_22_q0 = q3_q0 * (q2_q0**2)
    qfact4_q0 = q4_q0 * q3_q0 * q2_q0
    qfact5_q0 = q5_q0 * qfact4_q0
    ratio_qfact5_to_hook22_q0 = q5_q0 * dim_22_q0
    w_22_q0 = (dim_22_q0**2) / qfact4_q0
    c_22_trace_q0 = w_22_q0 * hq0 / mp.mpf(2)
    ratio_hook22_to_c22_q0 = hook_22_q0 / c_22_trace_q0

    su3_321_qdim_q0 = q2_q0 * q4_q0
    su4_321_qdim_q0 = (q2_q0 * (q4_q0**2) * q6_q0) / q3_q0

    hook4_res = abs(dim_22_q0 * hook_22_q0 - qfact4_q0)
    qfact5_ratio_res = abs(qfact5_q0 - ratio_qfact5_to_hook22_q0 * hook_22_q0)
    plancherel_res = abs(w_22_q0 - dim_22_q0 / hook_22_q0)

    # Varying cosmic patch profile of [5]_q! / H_q(2,2) = [5]_q (q^2 + q^-2) >= 10
    patch_ratios: list[mp.mpf] = []
    patch_ratio_table: dict[str, str] = {"classical_q_eq_1_exact": "10"}
    for label, qv in (
        ("underdense_patch_46_over_43", mp.mpf(46) / mp.mpf(43)),
        ("mild_underdense_patch_67_over_61", mp.mpf(67) / mp.mpf(61)),
        ("local_solar_galactic_patch_q0", q0_local),
        ("overdense_cusp_44_over_37", mp.mpf(44) / mp.mpf(37)),
        ("steep_cusp_49_over_37", mp.mpf(49) / mp.mpf(37)),
    ):
        qvi = mp.mpf(1) / qv
        rv = _qint_mp(5, qv) * (qv**2 + qvi**2)
        patch_ratios.append(rv)
        patch_ratio_table[label] = fmt(rv, OUT_DPS)

    strict_ratio_increasing = all(
        mp.mpf(10) < patch_ratios[i] < patch_ratios[i + 1]
        for i in range(len(patch_ratios) - 1)
    )

    return {
        "two_row_self_conjugate_by_level_k1_to_8": two_row_self_conj_by_k,
        "two_row_self_conjugate_empty_for_k_ge_5": two_row_classification_ok,
        "staircase_321_suN_quantum_dimensions": {
            "symbolic_identities_exact": staircase_sym_ok,
            "SU2_q_N2_exact": "0",
            "SU3_q_N3_at_q1_exact": "8",
            "SU3_q_N3_at_local_patch_q0_85dps": fmt(su3_321_qdim_q0, OUT_DPS),
            "SU4_q_N4_at_q1_exact": "64",
            "SU4_q_N4_at_local_patch_q0_85dps": fmt(su4_321_qdim_q0, OUT_DPS),
        },
        "dimensionless_wigner_22_and_k5_comparison_at_q0_85dps": {
            "symbolic_polynomial_identities_exact": wigner_poly_ok,
            "dim_q_2_2_85dps": fmt(dim_22_q0, OUT_DPS),
            "hook_product_Hq_2_2_85dps": fmt(hook_22_q0, OUT_DPS),
            "qFact4_q0_85dps": fmt(qfact4_q0, OUT_DPS),
            "qFact5_q0_85dps": fmt(qfact5_q0, OUT_DPS),
            "exact_ratio_qFact5_over_Hq22_eq_q5_dim22_85dps": fmt(
                ratio_qfact5_to_hook22_q0, OUT_DPS
            ),
            "plancherel_weight_w_2_2_85dps": fmt(w_22_q0, OUT_DPS),
            "self_conjugate_trace_weight_C_2_2_eq_w_h_over_2_85dps": fmt(
                c_22_trace_q0, OUT_DPS
            ),
            "singular_ratio_Hq22_over_C22_at_q0_85dps": fmt(ratio_hook22_to_c22_q0, OUT_DPS),
            "hook4_identity_residual": fmt(hook4_res, OUT_DPS),
            "qFact5_ratio_identity_residual": fmt(qfact5_ratio_res, OUT_DPS),
            "plancherel_identity_residual": fmt(plancherel_res, OUT_DPS),
            "selected": "none",
            "fitted_parameters": 0,
        },
        "varying_patch_q_x_ratio_qFact5_over_Hq22_85dps": patch_ratio_table,
        "strict_ratio_increasing_above_10": strict_ratio_increasing,
        "all_exact": (
            two_row_classification_ok
            and staircase_sym_ok
            and wigner_poly_ok
            and strict_ratio_increasing
            and hook4_res < mp.mpf("1e-91")
            and qfact5_ratio_res < mp.mpf("1e-90")
            and plancherel_res < mp.mpf("1e-93")
        ),
    }


def _audit_d10_spinor_and_d11_independence() -> dict[str, Any]:
    """Verify qou-x0th D10 SU(2)->SO(3) obstruction, SO(3)->D_3 branching, SL(2,5) perfection, & D11."""
    # 1. Central spinor sign (-1)^{2j}
    central_signs = {f"twice_j={tj}": (-1) ** tj for tj in range(7)}
    half_spin_all_minus_one = all(central_signs[f"twice_j={2*k+1}"] == -1 for k in range(3))
    int_spin_all_plus_one = all(central_signs[f"twice_j={2*l}"] == 1 for l in range(4))

    # 2. Exact SO(3) -> D_3 ~= S_3 character inner-product branching for l = 0..4
    #    D_3 classes: 1A (size 1, theta=0), 3C_2 (size 3, theta=pi), 2C_3 (size 2, theta=2*pi/3)
    d3_sizes = (1, 3, 2)
    d3_irreps = {
        "triv": (1, 1, 1),
        "sign": (1, -1, 1),
        "std": (2, 0, -1),
    }
    # cos(m * pi) = (-1)^m; 2*cos(m * 2*pi/3) = 2 if m%3==0 else -1
    branching_l0_to_4: dict[str, list[int]] = {}
    for ell in range(5):
        chi_1a = 2 * ell + 1
        chi_c2 = 1 + 2 * sum((-1) ** m for m in range(1, ell + 1))
        chi_c3 = 1 + sum(2 if (m % 3 == 0) else -1 for m in range(1, ell + 1))
        chi_l = (chi_1a, chi_c2, chi_c3)
        mults = [
            sum(sz * c_l * c_ir for sz, c_l, c_ir in zip(d3_sizes, chi_l, d3_irreps[name])) // 6
            for name in ("triv", "sign", "std")
        ]
        branching_l0_to_4[f"ell={ell}"] = mults

    branching_pinned_ok = (
        branching_l0_to_4["ell=0"] == [1, 0, 0]
        and branching_l0_to_4["ell=1"] == [0, 1, 1]
        and branching_l0_to_4["ell=2"] == [1, 0, 2]
        and branching_l0_to_4["ell=3"] == [1, 2, 2]
        and branching_l0_to_4["ell=4"] == [2, 1, 3]
    )

    # 3. Exhaustive SL(2, F_5) ~= 2I enumeration (|2I| = 120, |[2I, 2I]| = 120, [A, B] = -I)
    sl2_f5: list[tuple[int, int, int, int]] = []
    for a, b, c, d in itertools.product(range(5), repeat=4):
        if (a * d - b * c) % 5 == 1:
            sl2_f5.append((a, b, c, d))

    def mul5(x: tuple[int, int, int, int], y: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
        return (
            (x[0] * y[0] + x[1] * y[2]) % 5,
            (x[0] * y[1] + x[1] * y[3]) % 5,
            (x[2] * y[0] + x[3] * y[2]) % 5,
            (x[2] * y[1] + x[3] * y[3]) % 5,
        )

    def inv5(x: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
        return (x[3] % 5, (-x[1]) % 5, (-x[2]) % 5, x[0] % 5)

    elem_a = (2, 0, 0, 3)
    elem_b = (0, 1, 4, 0)
    neg_id = (4, 0, 0, 4)
    single_comm_eq_neg_id = mul5(mul5(mul5(elem_a, elem_b), inv5(elem_a)), inv5(elem_b)) == neg_id

    # Generate commutator subgroup [SL(2,5), SL(2,5)] via BFS from pairwise commutators
    gens = {
        mul5(mul5(mul5(x, y), inv5(x)), inv5(y))
        for x in sl2_f5[:25]
        for y in sl2_f5[:25]
    }
    derived_sub = {(1, 0, 0, 1)}
    frontier = list(gens)
    while frontier:
        cur = frontier.pop()
        if cur not in derived_sub:
            derived_sub.add(cur)
            for g in gens:
                prod = mul5(cur, g)
                if prod not in derived_sub:
                    frontier.append(prod)

    # 4. 4-way D10 vs D11 truth-table models
    models_4way = [
        ("not_D10_and_D11", (1, 4, 6, 2, 3)),
        ("D10_and_not_D11", (-1, 2, 6, 2, 3)),
        ("D10_and_D11", (-1, 4, 6, 2, 3)),
        ("not_D10_and_not_D11", (1, 4, 7, 2, 3)),
    ]
    truth_set = {
        (m[0] == -1, m[1] == 4 and m[2] == m[3] * m[4]) for _, m in models_4way
    }
    four_way_complete = len(truth_set) == 4

    return {
        "d10_central_spin_signs": central_signs,
        "so3_to_d3_derived_branching_ell0_to_4": branching_l0_to_4,
        "binary_icosahedral_2I_sl2_f5_perfection": {
            "group_order_SL2_F5": len(sl2_f5),
            "derived_commutator_subgroup_order": len(derived_sub),
            "is_perfect_group": len(derived_sub) == len(sl2_f5) == 120,
            "minus_I_is_single_commutator_AB_Ainv_Binv": single_comm_eq_neg_id,
        },
        "d10_vs_d11_four_way_independence_truth_states": len(truth_set),
        "all_exact": (
            half_spin_all_minus_one
            and int_spin_all_plus_one
            and branching_pinned_ok
            and len(sl2_f5) == 120
            and len(derived_sub) == 120
            and single_comm_eq_neg_id
            and four_way_complete
        ),
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0_local = q_at(WORK_DPS)
    q0_85_str = fmt(q0_local, OUT_DPS)

    cartan_audit = _audit_flavour_cartan_and_third_grading()
    wigner_audit = _audit_wigner_row_cap_and_coefficients(q0_local)
    spinor_audit = _audit_d10_spinor_and_d11_independence()

    data: dict[str, Any] = {
        "calibration_and_patch_scope": {
            "q_field_nature": (
                "q(x) > 1 is a locally varying substrate deformation field across cosmic patches; "
                "q_0 is solely the local ambient patch benchmark in our solar/galactic patch."
            ),
            "q0_anchor": "proton",
            "q0_local_patch_85dps": q0_85_str,
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_yw3v_n6ls_flavour_cartan_36_states_and_third_grading": cartan_audit,
        "qou_wg3c_wigner_row_cap_and_cleared_coefficient_ratios": wigner_audit,
        "qou_x0th_d10_su2_so3_spinor_and_d11_independence": spinor_audit,
    }

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_yw3v_n6ls_36_benchmark_states_gmn_and_rank4_third_grading_necessity_exact",
            "computed": "1" if cartan_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover.thirty_six_flavour_benchmark_states_gmn_exact",
            "passed": bool(cartan_audit["all_exact"]),
        },
        {
            "name": "qou_wg3c_two_row_k5_exclusion_staircase_321_and_cleared_wigner_ratios_exact",
            "computed": "1" if wigner_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover.wigner_22_and_k5_cleared_polynomial_identities",
            "passed": bool(wigner_audit["all_exact"]),
        },
        {
            "name": "qou_x0th_d10_spinor_obstruction_so3_d3_branching_sl2f5_commutator_and_d11_independence_exact",
            "computed": "1" if spinor_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.FlavourCartanWignerRowCapAndSpinorDoubleCover.sl2_mod5_minus_id_is_single_commutator",
            "passed": bool(spinor_audit["all_exact"]),
        },
    ]
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run calculations and assertions without writing witness JSON",
    )
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    wg_q0 = data["qou_wg3c_wigner_row_cap_and_cleared_coefficient_ratios"][
        "dimensionless_wigner_22_and_k5_comparison_at_q0_85dps"
    ]
    print(
        f"q_0 (local ambient patch, 85 dps) : {data['calibration_and_patch_scope']['q0_local_patch_85dps'][:32]}..."
    )
    print(
        f"36/36 flavour GMN & det(Cartan)   : exact=True, det={data['qou_yw3v_n6ls_flavour_cartan_36_states_and_third_grading']['four_quark_cartan_matrix_determinant']}"
    )
    print(
        f"Wigner [5]_q0! / H_q0(2,2) ratio  : {wg_q0['exact_ratio_qFact5_over_Hq22_eq_q5_dim22_85dps'][:32]}..."
    )
    print(
        f"Wigner w_(2,2)(q_0), C_(2,2)(q_0) : {wg_q0['plancherel_weight_w_2_2_85dps'][:22]}..., {wg_q0['self_conjugate_trace_weight_C_2_2_eq_w_h_over_2_85dps'][:22]}..."
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        q0_85_str = data["calibration_and_patch_scope"]["q0_local_patch_85dps"]
        wb = WitnessBuilder(
            "eightfold-flavour-cartan-wigner-spinor",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Wave-11B Eightfold Way derivation gaps: "
            "36-state extended Gell-Mann-Nishijima flavour Cartan hypercharge and third-grading "
            "orthogonality (qou-yw3v, qou-n6ls), <=2-row k>=5 self-conjugate exclusion, [3,2,1] "
            "SU(N)_q dimensions, and cleared (2,2) vs [5]_q! Wigner polynomial ratios across "
            "locally varying q(x) > 1 (qou-wg3c), and D10 SU(2)->SO(3) spinor double-cover, "
            "SO(3)->D_3 branching, SL(2,5) commutator perfection, and D11 independence (qou-x0th)."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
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
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
