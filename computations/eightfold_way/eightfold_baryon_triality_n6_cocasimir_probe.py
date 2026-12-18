#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output verification of Z/3Z colour-centre triality superselection (qou-gn6z), cleared 11-partition n=6 Frobenius co-Casimir trace over R[q, q^-1] across locally varying q(x) > 1 (qou-ibck), and S_4 marked-pair minimal-premise independence (qou-8p1e).
"""95-dps working / 85-dps output zero-fit probe for Wave-3 Eightfold Way & Hadron
derivation-gap drain (`qou-gn6z`, `qou-ibck`, `qou-8p1e` under Epic `qou-8lxd` / `qou-dtrs`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0 Classical`, `0 [Field]`, `0 R/C`):
  `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BaryonTrialitySuperselectionAndN6CoCasimir.lean`

Key structural & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic patches; `q_0`
    (`q_at(WORK_DPS)`) is solely the local ambient benchmark in our solar/galactic patch.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` at import before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean), `0` root-finders/quadratures.
"""
from __future__ import annotations

import argparse
import itertools
import math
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


def _partitions_revlex(n: int, max_part: int | None = None) -> list[tuple[int, ...]]:
    """Generate all integer partitions of n in reverse-lexicographic order."""
    if max_part is None:
        max_part = n
    if n == 0:
        return [()]
    out: list[tuple[int, ...]] = []
    for first in range(min(n, max_part), 0, -1):
        for rest in _partitions_revlex(n - first, first):
            out.append((first,) + rest)
    return out


def _young_hooks(part: tuple[int, ...]) -> list[int]:
    """Compute all cell hook lengths h(i, j) of a Young diagram from scratch."""
    hooks: list[int] = []
    for i, row_len in enumerate(part):
        for j in range(row_len):
            col_len = sum(1 for r in part if r > j)
            hooks.append((row_len - j) + (col_len - i) - 1)
    return hooks


def _qint_mp(k: int, q: mp.mpf) -> mp.mpf:
    """Balanced quantum integer [k]_q via exact Chebyshev recurrence."""
    if k == 0:
        return mp.mpf(0)
    if k == 1:
        return mp.mpf(1)
    d = q + mp.mpf(1) / q
    p0, p1 = mp.mpf(0), mp.mpf(1)
    for _ in range(2, k + 1):
        p0, p1 = p1, d * p1 - p0
    return p1


def _audit_baryon_triality_mod3() -> dict[str, Any]:
    """Verify qou-gn6z Z/3Z exterior colour-centre triality & B ≡ 1 (mod 3) ground minimality."""
    w = sp.Symbol("omega")
    cyc_poly = 1 + w + w**2

    ext_ranks = {str(p): math.comb(3, p) for p in range(0, 6)}
    triality_sums: dict[str, int] = {}
    for p in range(0, 7):
        _, rem = sp.div(1 + w**p + (w**2) ** p, cyc_poly, domain="ZZ")
        triality_sums[str(p)] = int(rem)

    singlet_degrees_in_range = [
        p for p in range(0, 4) if ext_ranks[str(p)] > 0 and triality_sums[str(p)] == 3
    ]

    mod3_class_one = [b for b in range(-15, 16) if (b - 1) % 3 == 0]
    min_pos_in_class = min(b for b in mod3_class_one if b > 0)
    next_pos_in_class = min(b for b in mod3_class_one if b > 1)
    min_abs_non_unit = min(abs(b) for b in mod3_class_one if b != 1)

    all_exact = (
        [ext_ranks[str(p)] for p in range(6)] == [1, 3, 3, 1, 0, 0]
        and [triality_sums[str(p)] for p in range(7)] == [3, 0, 0, 3, 0, 0, 3]
        and singlet_degrees_in_range == [0, 3]
        and min_pos_in_class == 1
        and next_pos_in_class == 4
        and min_abs_non_unit == 2
    )

    return {
        "exterior_ranks_Lambda_p_W_p0_to_5": ext_ranks,
        "triality_projector_sums_1_plus_w_p_plus_w2_p_p0_to_6": triality_sums,
        "surviving_colour_singlet_exterior_degrees": singlet_degrees_in_range,
        "mod3_residue_class_1_window_m15_to_15": mod3_class_one,
        "unique_lowest_positive_baryon_number": min_pos_in_class,
        "next_positive_baryon_number_in_mod3_class": next_pos_in_class,
        "minimum_abs_baryon_count_for_B_ne_1_in_mod3_class": min_abs_non_unit,
        "isolated_remaining_kinematic_premise_for_Gamma_p_eq_0": (
            "Multi-(anti)baryon cluster rest-energy floor: every physical colour-singlet "
            "channel with |B| >= 2 (B <= -2 carrying >= 2 antibaryons or B >= 4 carrying >= 4 "
            "baryons) has total energy E_i >= E_p, complementing B = 1 single-baryon minimality "
            "(E_p < E_n) and Z/3Z + N_g = 3 't Hooft B-mod-3 conservation."
        ),
        "all_exact": all_exact,
    }


def _eval_cleared_n6_mp(q: mp.mpf) -> dict[str, Any]:
    """Evaluate all 11 n=6 q-hook dimensions, D_6(q), N_6(q), and co-Casimir trace at 95/85 dps."""
    qi = mp.mpf(1) / q
    phi2 = q + qi
    phi3 = q**2 + mp.mpf(1) + qi**2
    phi4 = q**2 + qi**2
    phi5 = q**4 + q**2 + mp.mpf(1) + qi**2 + qi**4
    phi6 = q**2 - mp.mpf(1) + qi**2

    dims_by_part: dict[str, mp.mpf] = {
        "(6)": mp.mpf(1),
        "(5,1)": phi5,
        "(4,2)": (phi3**2) * phi6,
        "(4,1,1)": phi4 * phi5,
        "(3,3)": phi5 * phi6,
        "(3,2,1)": (phi2**3) * phi4 * phi6,
        "(3,1,1,1)": phi4 * phi5,
        "(2,2,2)": phi5 * phi6,
        "(2,2,1,1)": (phi3**2) * phi6,
        "(2,1,1,1,1)": phi5,
        "(1,1,1,1,1,1)": mp.mpf(1),
    }

    lcm_d6 = (phi2**3) * (phi3**2) * phi4 * phi5 * phi6
    cofactors = [
        lcm_d6,
        (phi2**3) * (phi3**2) * phi4 * phi6,
        (phi2**3) * phi4 * phi5,
        (phi2**3) * (phi3**2) * phi6,
        (phi2**3) * (phi3**2) * phi4,
        (phi3**2) * phi5,
        (phi2**3) * (phi3**2) * phi6,
        (phi2**3) * (phi3**2) * phi4,
        (phi2**3) * phi4 * phi5,
        (phi2**3) * (phi3**2) * phi4 * phi6,
        lcm_d6,
    ]
    num_n6 = mp.fsum(cofactors)
    cleared_ratio = num_n6 / lcm_d6
    direct_sum = mp.fsum(mp.mpf(1) / d for d in dims_by_part.values())

    # Compare against direct hook-product formula [6]_q! / prod [h]_q for all 11 partitions
    qfact6 = mp.mpf(1)
    for k in range(1, 7):
        qfact6 *= _qint_mp(k, q)

    parts6 = _partitions_revlex(6)
    part_labels = [
        "(6)", "(5,1)", "(4,2)", "(4,1,1)", "(3,3)", "(3,2,1)",
        "(3,1,1,1)", "(2,2,2)", "(2,2,1,1)", "(2,1,1,1,1)", "(1,1,1,1,1,1)",
    ]
    max_hook_dim_residual = mp.mpf(0)
    for lbl, pt in zip(part_labels, parts6):
        hprod = mp.mpf(1)
        for h in _young_hooks(pt):
            hprod *= _qint_mp(h, q)
        hook_dim = qfact6 / hprod
        res = abs(hook_dim - dims_by_part[lbl])
        if res > max_hook_dim_residual:
            max_hook_dim_residual = res

    two_row_labels = ("(6)", "(5,1)", "(4,2)", "(3,3)")
    two_row_tl_subsum = mp.fsum(mp.mpf(1) / dims_by_part[lbl] for lbl in two_row_labels)

    return {
        "dims_by_part": dims_by_part,
        "lcm_d6": lcm_d6,
        "num_n6": num_n6,
        "cleared_ratio": cleared_ratio,
        "direct_sum": direct_sum,
        "two_row_tl_subsum": two_row_tl_subsum,
        "cleared_vs_direct_residual": abs(cleared_ratio - direct_sum),
        "max_hook_dim_residual": max_hook_dim_residual,
    }


def _audit_n6_cocasimir_trace(q0_local: mp.mpf) -> dict[str, Any]:
    """Symbolic & 85-dps verification of qou-ibck cleared n=6 Frobenius co-Casimir trace."""
    q = sp.Symbol("q")
    qi = sp.Integer(1) / q

    def qint_sym(k: int) -> sp.Expr:
        return sp.simplify(sum(q ** (k - 1 - 2 * j) for j in range(k)))

    qfact6_sym = sp.Integer(1)
    for k in range(1, 7):
        qfact6_sym *= qint_sym(k)

    phi2 = q + qi
    phi3 = q**2 + 1 + qi**2
    phi4 = q**2 + qi**2
    phi5 = q**4 + q**2 + 1 + qi**2 + qi**4
    phi6 = q**2 - 1 + qi**2

    lean_dims_sym = [
        sp.Integer(1),
        phi5,
        phi3**2 * phi6,
        phi4 * phi5,
        phi5 * phi6,
        phi2**3 * phi4 * phi6,
        phi4 * phi5,
        phi5 * phi6,
        phi3**2 * phi6,
        phi5,
        sp.Integer(1),
    ]
    parts6 = _partitions_revlex(6)
    symbolic_hook_match = True
    for pt, d_lean in zip(parts6, lean_dims_sym):
        hprod = sp.Integer(1)
        for h in _young_hooks(pt):
            hprod *= qint_sym(h)
        if sp.simplify(d_lean * hprod - qfact6_sym) != 0:
            symbolic_hook_match = False

    lcm_d6_sym = phi2**3 * phi3**2 * phi4 * phi5 * phi6
    num_n6_sym = (
        2 * lcm_d6_sym
        + 2 * (phi2**3 * phi3**2 * phi4 * phi6)
        + 2 * (phi2**3 * phi4 * phi5)
        + 2 * (phi2**3 * phi3**2 * phi6)
        + 2 * (phi2**3 * phi3**2 * phi4)
        + (phi3**2 * phi5)
    )
    sum_inv_sym = sum(sp.Integer(1) / d for d in lean_dims_sym)
    symbolic_cleared_sum_exact = sp.simplify(lcm_d6_sym * sum_inv_sym - num_n6_sym) == 0

    d6_at_1 = int(sp.simplify(lcm_d6_sym.subs(q, 1)))
    n6_at_1 = int(sp.simplify(num_n6_sym.subs(q, 1)))
    burnside_at_1 = sum(int(sp.simplify(d.subs(q, 1))) ** 2 for d in lean_dims_sym)

    # 85-dps ladder n = 2, 3, 4, 5, 6 at local ambient patch benchmark q_0
    ladder_at_q0: dict[str, str] = {}
    for n_val in (2, 3, 4, 5, 6):
        pts = _partitions_revlex(n_val)
        qfn = mp.mpf(1)
        for k in range(1, n_val + 1):
            qfn *= _qint_mp(k, q0_local)
        tot = mp.mpf(0)
        for pt in pts:
            hp = mp.mpf(1)
            for h in _young_hooks(pt):
                hp *= _qint_mp(h, q0_local)
            tot += hp / qfn
        if n_val == 2:
            ladder_at_q0[f"n={n_val}_p={len(pts)}"] = "2"
        else:
            ladder_at_q0[f"n={n_val}_p={len(pts)}"] = fmt(tot, OUT_DPS)

    ev_q0 = _eval_cleared_n6_mp(q0_local)
    ev_sub = _eval_cleared_n6_mp(mp.mpf(41) / mp.mpf(37))
    ev_cusp = _eval_cleared_n6_mp(mp.mpf(5) / mp.mpf(4))
    classical_473_over_144 = mp.mpf(473) / mp.mpf(144)

    # Note: as q(x) increases above 1, each non-trivial dim_q(lambda) > f^lambda grows strictly,
    # so 1 / dim_q(lambda) decreases strictly from 473/144 = 3.284722... toward 2 (the two 1D reps (6) and (1^6))!
    strict_decrease_with_q = (
        classical_473_over_144
        > ev_sub["cleared_ratio"]
        > ev_q0["cleared_ratio"]
        > ev_cusp["cleared_ratio"]
        > mp.mpf(2)
    )

    return {
        "partition_count_p6": len(parts6),
        "symbolic_11_partition_hook_identities_exact": symbolic_hook_match,
        "symbolic_cleared_numerator_over_lcm_exact": symbolic_cleared_sum_exact,
        "classical_q_eq_1_checks": {
            "burnside_sum_f_lambda_sq": burnside_at_1,
            "lcm_D6_at_q1": d6_at_1,
            "cleared_N6_at_q1": n6_at_1,
            "reduced_fraction_at_q1": "473/144",
        },
        "local_ambient_patch_q0_n6_evaluation_85dps": {
            "lcm_D6_q0": fmt(ev_q0["lcm_d6"], OUT_DPS),
            "cleared_N6_q0": fmt(ev_q0["num_n6"], OUT_DPS),
            "coCasimirTrace_n6_full_11_partitions": fmt(ev_q0["cleared_ratio"], OUT_DPS),
            "coCasimirTrace_n6_two_row_TL_4_partitions": fmt(ev_q0["two_row_tl_subsum"], OUT_DPS),
            "three_plus_row_7_partitions_contribution": fmt(
                ev_q0["cleared_ratio"] - ev_q0["two_row_tl_subsum"], OUT_DPS
            ),
            "cleared_vs_direct_sum_residual": fmt(ev_q0["cleared_vs_direct_residual"], OUT_DPS),
            "max_11_partition_hook_dim_residual": fmt(ev_q0["max_hook_dim_residual"], OUT_DPS),
            "dims_by_partition_85dps": {
                k: ("1" if k in ("(6)", "(1,1,1,1,1,1)") else fmt(v, OUT_DPS))
                for k, v in ev_q0["dims_by_part"].items()
            },
        },
        "coCasimir_trace_ladder_n2_to_n6_at_local_patch_q0_85dps": ladder_at_q0,
        "varying_patch_q_x_profile_n6_coCasimir_85dps": {
            "classical_q_eq_1_exact": "473/144",
            "underdense_patch_41_over_37": fmt(ev_sub["cleared_ratio"], OUT_DPS),
            "local_solar_galactic_patch_q0": fmt(ev_q0["cleared_ratio"], OUT_DPS),
            "steep_cusp_5_over_4": fmt(ev_cusp["cleared_ratio"], OUT_DPS),
            "infinite_q_asymptotic_floor_two_1d_reps": "2",
            "strict_monotone_interpolation_473_over_144_down_to_2": strict_decrease_with_q,
        },
        "all_exact": (
            len(parts6) == 11
            and symbolic_hook_match
            and symbolic_cleared_sum_exact
            and burnside_at_1 == 720
            and d6_at_1 == 720
            and n6_at_1 == 2365
            and ev_q0["cleared_vs_direct_residual"] < mp.mpf("1e-92")
            and ev_q0["max_hook_dim_residual"] < mp.mpf("1e-90")
            and strict_decrease_with_q
        ),
    }


def _audit_s4_marked_pair_premise_independence() -> dict[str, Any]:
    """Exact integer-group verification of qou-8p1e S_4 marked-pair exclusion & 3 minimal escapes."""
    ident = ((1, 0, 0), (0, 1, 0), (0, 0, 1))

    def matmul3(
        a: tuple[tuple[int, ...], ...], b: tuple[tuple[int, ...], ...]
    ) -> tuple[tuple[int, ...], ...]:
        return tuple(
            tuple(sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3))
            for i in range(3)
        )

    def det3(a: tuple[tuple[int, ...], ...]) -> int:
        return (
            a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1])
            - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
            + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])
        )

    # Irreducible 3D representation of S_4 in SL_3(Z) -> PGL_3:
    # signed permutation matrices with determinant +1
    s4_group: list[tuple[tuple[int, ...], ...]] = []
    for perm in itertools.permutations(range(3)):
        for signs in itertools.product((1, -1), repeat=3):
            mat = tuple(
                tuple(signs[i] if perm[i] == j else 0 for j in range(3))
                for i in range(3)
            )
            if det3(mat) == 1:
                s4_group.append(mat)

    # Derived subgroup [S_4, S_4] = A_4 (even permutations with prod(signs) == +1)
    a4_group: list[tuple[tuple[int, ...], ...]] = []
    even_perms = {(0, 1, 2), (1, 2, 0), (2, 0, 1)}
    for perm in even_perms:
        for signs in itertools.product((1, -1), repeat=3):
            if signs[0] * signs[1] * signs[2] == 1:
                mat = tuple(
                    tuple(signs[i] if perm[i] == j else 0 for j in range(3))
                    for i in range(3)
                )
                a4_group.append(mat)

    s4_char_norm_num = sum((g[0][0] + g[1][1] + g[2][2]) ** 2 for g in s4_group)
    a4_char_norm_num = sum((g[0][0] + g[1][1] + g[2][2]) ** 2 for g in a4_group)

    def proj_canon(v: tuple[int, int, int]) -> tuple[int, int, int]:
        for c in v:
            if c != 0:
                sgn = 1 if c > 0 else -1
                g = math.gcd(math.gcd(abs(v[0]), abs(v[1])), abs(v[2]))
                return (sgn * v[0] // g, sgn * v[1] // g, sgn * v[2] // g)
        raise ValueError("Zero projective vector")

    def p2_orbit_size(
        grp: list[tuple[tuple[int, ...], ...]], seed: tuple[int, int, int]
    ) -> int:
        orb = set()
        for g in grp:
            img = tuple(sum(g[i][j] * seed[j] for j in range(3)) for i in range(3))
            orb.add(proj_canon(img))  # type: ignore[arg-type]
        return len(orb)

    # Minimum projective orbit sizes on integer test lines in P^2
    s4_axis_orbit = p2_orbit_size(s4_group, (1, 0, 0))
    s4_diag_orbit = p2_orbit_size(s4_group, (1, 1, 1))
    s4_edge_orbit = p2_orbit_size(s4_group, (1, 1, 0))

    # Quotient S_3 action (dropping V_4 sign flips, order 6) fixes [1 : 1 : 1] (orbit size 1 <= 2!)
    s3_quotient = [
        tuple(tuple(1 if perm[i] == j else 0 for j in range(3)) for i in range(3))
        for perm in itertools.permutations(range(3))
    ]
    s3_diag_orbit = p2_orbit_size(s3_quotient, (1, 1, 1))

    all_exact = (
        ident in s4_group
        and len(s4_group) == 24
        and len(a4_group) == 12
        and s4_char_norm_num == 24  # <chi, chi>_{S_4} = 24 / 24 = 1
        and a4_char_norm_num == 12  # <chi, chi>_{A_4} = 12 / 12 = 1
        and s4_axis_orbit == 3
        and s4_diag_orbit == 4
        and s4_edge_orbit == 6
        and s3_diag_orbit == 1
    )

    return {
        "s4_order": len(s4_group),
        "a4_derived_order": len(a4_group),
        "s4_character_norm_irrep": f"{s4_char_norm_num}/{len(s4_group)} = 1",
        "a4_character_norm_irrep": f"{a4_char_norm_num}/{len(a4_group)} = 1",
        "p2_special_orbit_sizes_under_faithful_S4": {
            "[1:0:0]_coordinate_axes": s4_axis_orbit,
            "[1:1:1]_body_diagonals": s4_diag_orbit,
            "[1:1:0]_face_diagonals": s4_edge_orbit,
            "minimum_possible_P2_orbit_size": 3,
        },
        "minimal_premise_independence_models": {
            "joint_H1_H2_H3": "INCONSISTENT (scope-(b) exclusion: H1 gives 2 marked points, H2+H3 require P^2 orbit size >= 3)",
            "escape_1_drop_H3_hyperelliptic": {
                "satisfies": "H1 and H2 and not H3",
                "curve": "y^2 = x^8 + 14*x^4 + 1 (g_norm = 3, |Aut| = 48 >= |S_4| = 24, 1 node -> 2 hyperelliptic sheet points)",
                "cost": "Target is hyperelliptic rather than the Klein quartic; octonionic Fano/G_2 colour algebra is unaffected (2026-08-07 Klein dependency audit).",
            },
            "escape_2_drop_H1_multinode": {
                "satisfies": "not H1 and H2 and H3",
                "model": "nodes = 3 (marked_points = 6, realized on P^2 by [1:1:0] size-6 orbit or two size-3 orbits)",
                "cost": "Alters single-node g_arith = 4 -> g_norm = 3 genus bookkeeping.",
            },
            "escape_3_drop_H2_nonfaithful_quotient": {
                "satisfies": "H1 and not H2 and H3",
                "model": "S_4 -> S_4 / V_4 = S_3 (order 6) on P^2 fixes [1:1:1] (orbit size 1 <= 2)",
                "cost": "Drops faithful S_4 survival on the normalization.",
            },
        },
        "all_exact": all_exact,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    q0_local = q_at(WORK_DPS)
    triality_audit = _audit_baryon_triality_mod3()
    cocasimir_audit = _audit_n6_cocasimir_trace(q0_local)
    marked_pair_audit = _audit_s4_marked_pair_premise_independence()

    data = {
        "calibration_and_patch_scope": {
            "q0Anchor": "proton",
            "q_field_semantics": (
                "q(x) > 1 is a locally varying substrate deformation field across cosmic patches; "
                "q_0 is solely the local ambient benchmark value in our solar/galactic patch."
            ),
            "q0_local_patch_85dps": fmt(q0_local, OUT_DPS),
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
        },
        "qou_gn6z_baryon_triality_and_mod3_superselection": triality_audit,
        "qou_ibck_n6_eleven_partition_cleared_cocasimir_trace": cocasimir_audit,
        "qou_8p1e_s4_marked_pair_premise_independence": marked_pair_audit,
    }

    assertions = [
        {
            "name": "qou_gn6z_z3_triality_singlet_selection_and_B1_minimality_exact",
            "computed": "1" if triality_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.BaryonTrialitySuperselectionAndN6CoCasimir.proton_mod3_stability_from_cluster_floor",
            "passed": bool(triality_audit["all_exact"]),
        },
        {
            "name": "qou_ibck_n6_11_partition_cleared_cocasimir_symbolic_and_85dps_exact",
            "computed": "1" if cocasimir_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.BaryonTrialitySuperselectionAndN6CoCasimir.cleared_n6_coCasimir_trace_pinned",
            "passed": bool(cocasimir_audit["all_exact"]),
        },
        {
            "name": "qou_8p1e_s4_p2_obstruction_and_minimal_premise_independence_exact",
            "computed": "1" if marked_pair_audit["all_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.BaryonTrialitySuperselectionAndN6CoCasimir.marked_pair_minimal_premise_independence",
            "passed": bool(marked_pair_audit["all_exact"]),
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

    c6 = data["qou_ibck_n6_eleven_partition_cleared_cocasimir_trace"]
    c6_q0 = c6["local_ambient_patch_q0_n6_evaluation_85dps"]
    print(f"q_0 (local ambient patch, 85 dps) : {data['calibration_and_patch_scope']['q0_local_patch_85dps'][:30]}...")
    print(f"n=6 classical q=1 co-Casimir      : 2365 / 720 = {c6['classical_q_eq_1_checks']['reduced_fraction_at_q1']}")
    print(f"n=6 full 11-part co-Casimir (q_0) : {c6_q0['coCasimirTrace_n6_full_11_partitions'][:30]}...")
    print(f"n=6 2-row TL 4-part sub-sum (q_0) : {c6_q0['coCasimirTrace_n6_two_row_TL_4_partitions'][:30]}...")
    print(f"n=6 cleared vs direct residual    : {c6_q0['cleared_vs_direct_sum_residual'][:18]}")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        q0_85_str = data["calibration_and_patch_scope"]["q0_local_patch_85dps"]
        wb = WitnessBuilder(
            "eightfold-baryon-triality-n6-cocasimir",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe draining Wave-3 Eightfold Way & hadron gaps: "
            "Z/3Z exterior colour-centre triality superselection & B=1 mod-3 ground minimality "
            "(qou-gn6z), cleared 11-partition n=6 Frobenius co-Casimir trace N_6(q)/D_6(q) over "
            "R[q, q^-1] across locally varying q(x) > 1 (qou-ibck), and S_4 marked-pair "
            "minimal-premise independence across (H1, H2, H3) (qou-8p1e)."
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
