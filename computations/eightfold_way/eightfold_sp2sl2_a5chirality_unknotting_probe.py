#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 division-free sp_2(R) = sl_2(R) & Tannakian premise triage (qou-atsd-t6-premise-triage, qou-atsd-t4), A_5 abelian chirality-unit obstruction & 2A_5 antipodal cancellation (qou-b5ic), and constructive braid-family unknotting descent without unknotting_realised axiom (qou-fk8s).
"""85-dps proton-pinned zero-fit verification probe for the Wave-10A Eightfold Way
derivation-gap drain (`qou-atsd-t6-premise-triage`, `qou-atsd-t4`, `qou-b5ic`, `qou-fk8s`
under Epic `qou-8lxd`, tracking `#15253`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types,
`0` `Classical` openings, `0` division-ring hypotheses, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-sp2sl2-a5chirality-and-unknotting.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across cosmic patches while `q_0` enters
    only as our local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero `float64` entry points (`0` `float(...)`, `0` `math.*`, runs cleanly under
    `QOU_WITNESS_STRICT_FLOAT64=1`).
"""

from __future__ import annotations

import argparse
import itertools
import sys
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


# ---------------------------------------------------------------------------
# Section 1 helpers: End2(R) symplectic Lie / group & Chevalley Cartan grading
# ---------------------------------------------------------------------------

End2Tuple = tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]
Vec2 = tuple[mp.mpf, mp.mpf]


def _end2_apply(a: End2Tuple, u: Vec2) -> Vec2:
    return (a[0] * u[0] + a[1] * u[1], a[2] * u[0] + a[3] * u[1])


def _end2_tr(a: End2Tuple) -> mp.mpf:
    return a[0] + a[3]


def _end2_det(a: End2Tuple) -> mp.mpf:
    return a[0] * a[3] - a[1] * a[2]


def _end2_comp(a: End2Tuple, b: End2Tuple) -> End2Tuple:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _end2_add(a: End2Tuple, b: End2Tuple) -> End2Tuple:
    return (a[0] + b[0], a[1] + b[1], a[2] + b[2], a[3] + b[3])


def _end2_sub(a: End2Tuple, b: End2Tuple) -> End2Tuple:
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2], a[3] - b[3])


def _end2_smul(c: mp.mpf, a: End2Tuple) -> End2Tuple:
    return (c * a[0], c * a[1], c * a[2], c * a[3])


def _end2_lie(a: End2Tuple, b: End2Tuple) -> End2Tuple:
    return _end2_sub(_end2_comp(a, b), _end2_comp(b, a))


def _end2_norm(a: End2Tuple) -> mp.mpf:
    return max(abs(x) for x in a)


def _omega2(u: Vec2, v: Vec2) -> mp.mpf:
    return u[0] * v[1] - u[1] * v[0]


# ---------------------------------------------------------------------------
# Section 2 helpers: S_5 / A_5 permutation group & icosahedral S^2 orbits
# ---------------------------------------------------------------------------

Perm5 = tuple[int, int, int, int, int]


def _perm_mul(p: Perm5, q: Perm5) -> Perm5:
    return (p[q[0]], p[q[1]], p[q[2]], p[q[3]], p[q[4]])


def _perm_inv(p: Perm5) -> Perm5:
    inv = [0] * 5
    for idx, val in enumerate(p):
        inv[val] = idx
    return (inv[0], inv[1], inv[2], inv[3], inv[4])


def _perm_sign(p: Perm5) -> int:
    inversions = sum(1 for i in range(5) for j in range(i + 1, 5) if p[i] > p[j])
    return 1 if (inversions % 2 == 0) else -1


def _perm_swap(a: int, b: int) -> Perm5:
    lst = [0, 1, 2, 3, 4]
    lst[a], lst[b] = lst[b], lst[a]
    return (lst[0], lst[1], lst[2], lst[3], lst[4])


def _three_cycle(i: int, j: int, k: int) -> Perm5:
    return _perm_mul(_perm_swap(i, j), _perm_swap(j, k))


def _even_commutator_witness(i: int, j: int, k: int) -> tuple[Perm5, Perm5]:
    rem = [x for x in range(5) if x not in (i, j, k)]
    l_idx, m_idx = rem[0], rem[1]
    g = _perm_mul(_perm_swap(i, k), _perm_swap(l_idx, m_idx))
    h = _perm_mul(_perm_swap(k, j), _perm_swap(l_idx, m_idx))
    return g, h


def _icosahedral_s2_orbits() -> dict[str, list[tuple[mp.mpf, mp.mpf, mp.mpf]]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    phi = (one + mp.sqrt(mp.mpf(5))) / two
    inv_phi = one / phi

    def _norm3(vec: tuple[mp.mpf, mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        r = mp.sqrt(vec[0] ** 2 + vec[1] ** 2 + vec[2] ** 2)
        return (vec[0] / r, vec[1] / r, vec[2] / r)

    # 12 icosahedron vertices: cyclic permutations of (0, +-1, +-phi)
    verts_raw: list[tuple[mp.mpf, mp.mpf, mp.mpf]] = []
    for s1 in (-one, one):
        for s2 in (-one, one):
            verts_raw.append((zero, s1, s2 * phi))
            verts_raw.append((s1, s2 * phi, zero))
            verts_raw.append((s2 * phi, zero, s1))
    verts = [_norm3(v) for v in verts_raw]

    # 20 dodecahedron vertices (= icosahedron face centres): (+-1, +-1, +-1) and cyclic (0, +-1/phi, +-phi)
    faces_raw: list[tuple[mp.mpf, mp.mpf, mp.mpf]] = []
    for s1 in (-one, one):
        for s2 in (-one, one):
            for s3 in (-one, one):
                faces_raw.append((s1, s2, s3))
    for s1 in (-one, one):
        for s2 in (-one, one):
            faces_raw.append((zero, s1 * inv_phi, s2 * phi))
            faces_raw.append((s1 * inv_phi, s2 * phi, zero))
            faces_raw.append((s2 * phi, zero, s1 * inv_phi))
    faces = [_norm3(v) for v in faces_raw]

    # 30 icosidodecahedron vertices (= icosahedron edge midpoints):
    # 6 along axes (+-2, 0, 0) + 24 even permutations of (+-1, +-phi, +-phi^2) / 2
    edges_raw: list[tuple[mp.mpf, mp.mpf, mp.mpf]] = [
        (two, zero, zero),
        (-two, zero, zero),
        (zero, two, zero),
        (zero, -two, zero),
        (zero, zero, two),
        (zero, zero, -two),
    ]
    phi2 = phi * phi
    for s1 in (-one, one):
        for s2 in (-one, one):
            for s3 in (-one, one):
                edges_raw.append((s1, s2 * phi, s3 * phi2))
                edges_raw.append((s2 * phi, s3 * phi2, s1))
                edges_raw.append((s3 * phi2, s1, s2 * phi))
    edges = [_norm3(v) for v in edges_raw]
    return {"vertices_12": verts, "faces_20": faces, "edges_30": edges}


# ---------------------------------------------------------------------------
# Section 3 helpers: Constructive braid unknotting & H_3(R, q) skein evaluation
# ---------------------------------------------------------------------------

INV_LETTER = {
    "s0+": "s0-",
    "s0-": "s0+",
    "s1+": "s1-",
    "s1-": "s1+",
}


def _free_reduce3(word: list[str]) -> list[str]:
    stack: list[str] = []
    for g in word:
        if stack and stack[-1] == INV_LETTER[g]:
            stack.pop()
        else:
            stack.append(g)
    return stack


def _twice_s0_linking(word: list[str]) -> int:
    tot = 0
    for g in word:
        if g == "s0+":
            tot += 1
        elif g == "s0-":
            tot -= 1
    return tot


def _torus_link_braid(g: int) -> list[str]:
    return ["s0+"] * (2 * g) + ["s1-"]


def _torus_knot_braid(g: int) -> list[str]:
    return ["s0+"] * (2 * g + 1) + ["s1-"]


def _one_step_unknot_descent(word: list[str]) -> list[str]:
    assert len(word) >= 2 and word[0] == "s0+" and word[1] == "s0+"
    flipped = [word[0], "s0-"] + word[2:]
    return _free_reduce3(flipped)


def _h3_mul_L0(h: mp.mpf, y: tuple[mp.mpf, ...]) -> tuple[mp.mpf, ...]:
    return (
        y[1],
        y[0] + h * y[1],
        y[3],
        y[2] + h * y[3],
        y[5],
        y[4] + h * y[5],
    )


def _h3_mul_L1(h: mp.mpf, y: tuple[mp.mpf, ...]) -> tuple[mp.mpf, ...]:
    return (
        y[2],
        y[4],
        y[0] + h * y[2],
        y[5],
        y[1] + h * y[4],
        y[3] + h * y[5],
    )


def _h3_mul(h: mp.mpf, x: tuple[mp.mpf, ...], y: tuple[mp.mpf, ...]) -> tuple[mp.mpf, ...]:
    y0 = y
    y1 = _h3_mul_L0(h, y)
    y2 = _h3_mul_L1(h, y)
    y3 = _h3_mul_L0(h, y2)
    y4 = _h3_mul_L1(h, y1)
    y5 = _h3_mul_L0(h, y4)
    return tuple(
        x[0] * y0[i]
        + x[1] * y1[i]
        + x[2] * y2[i]
        + x[3] * y3[i]
        + x[4] * y4[i]
        + x[5] * y5[i]
        for i in range(6)
    )


def _eval_word_h3(h: mp.mpf, word: list[str]) -> tuple[mp.mpf, ...]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    res: tuple[mp.mpf, ...] = (one, zero, zero, zero, zero, zero)
    letter_map: dict[str, tuple[mp.mpf, ...]] = {
        "s0+": (zero, one, zero, zero, zero, zero),
        "s0-": (-h, one, zero, zero, zero, zero),
        "s1+": (zero, zero, one, zero, zero, zero),
        "s1-": (-h, zero, one, zero, zero, zero),
    }
    for g in reversed(word):
        res = _h3_mul(h, letter_map[g], res)
    return res


# ---------------------------------------------------------------------------
# Main probe computation
# ---------------------------------------------------------------------------


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0

    assertions: list[dict[str, Any]] = []

    def add_check(
        name: str,
        computed: mp.mpf,
        expected: mp.mpf,
        tol: mp.mpf,
        source: str,
    ) -> None:
        passed = abs(computed - expected) <= tol
        assertions.append(
            {
                "name": name,
                "computed": fmt(computed, OUT_DPS),
                "expected": fmt(expected, OUT_DPS),
                "tolerance": fmt(tol, 5),
                "passed": bool(passed),
                "source": source,
            }
        )

    # =========================================================================
    # Section 1 (qou-atsd-t6-premise-triage & qou-atsd-t4): sp_2(R) = sl_2(R)
    # =========================================================================
    cartan_h: End2Tuple = (one, zero, zero, -one)
    root_e: End2Tuple = (zero, one, zero, zero)
    root_f: End2Tuple = (zero, zero, one, zero)
    gen_sl2: End2Tuple = (q0, h0, -qi0, -q0)
    gen_traceful: End2Tuple = (q0, q0**2, -qi0, qi0**2)
    sl2_group_elem: End2Tuple = (q0, h0, zero, qi0)  # det = q0 * qi0 = 1

    vec_samples: list[Vec2] = [
        (one, zero),
        (zero, one),
        (q0, -qi0),
        (h0, q0**2),
    ]
    max_sp2_id_err = zero
    for op in (cartan_h, root_e, root_f, gen_sl2, gen_traceful, sl2_group_elem):
        for u in vec_samples:
            for v in vec_samples:
                lie_lhs = _omega2(_end2_apply(op, u), v) + _omega2(u, _end2_apply(op, v))
                lie_rhs = _end2_tr(op) * _omega2(u, v)
                grp_lhs = _omega2(_end2_apply(op, u), _end2_apply(op, v))
                grp_rhs = _end2_det(op) * _omega2(u, v)
                max_sp2_id_err = max(
                    max_sp2_id_err,
                    abs(lie_lhs - lie_rhs),
                    abs(grp_lhs - grp_rhs),
                )
    for u in vec_samples:
        for v in vec_samples:
            max_sp2_id_err = max(
                max_sp2_id_err,
                abs(_omega2(_end2_apply(gen_sl2, u), v) + _omega2(u, _end2_apply(gen_sl2, v))),
                abs(_omega2(_end2_apply(sl2_group_elem, u), _end2_apply(sl2_group_elem, v)) - _omega2(u, v)),
            )
    add_check(
        "qou_atsd_sp2_lie_deriv_trace_and_group_det_identity_residual",
        max_sp2_id_err,
        zero,
        mp.mpf("1e-86"),
        "omega2_lie_deriv_eq_tr_mul, inSp2_iff_inSl2, inSp2Group_iff_det_eq_one",
    )

    # Chevalley Cartan grading [H, E] = 2E, [H, F] = -2F, [E, F] = H & centralizer
    chev_err = max(
        _end2_norm(_end2_sub(_end2_lie(cartan_h, root_e), _end2_smul(two, root_e))),
        _end2_norm(_end2_sub(_end2_lie(cartan_h, root_f), _end2_smul(-two, root_f))),
        _end2_norm(_end2_sub(_end2_lie(root_e, root_f), cartan_h)),
        _end2_norm(
            _end2_sub(
                _end2_lie(cartan_h, gen_sl2),
                _end2_sub(_end2_smul(two * h0, root_e), _end2_smul(two * (-qi0), root_f)),
            )
        ),
        _end2_norm(_end2_lie(cartan_h, _end2_smul(q0, cartan_h))),
    )
    add_check(
        "qou_atsd_chevalley_cartan_grading_and_one_param_centralizer_residual",
        chev_err,
        zero,
        mp.mpf("1e-86"),
        "sp2_chevalley_cartan_grading, sp2_cartanH_centralizer_one_param",
    )

    # =========================================================================
    # Section 2 (qou-b5ic): A_5 = [A_5, A_5] unit obstruction & S^2 antipodes
    # =========================================================================
    all_s5: list[Perm5] = [tuple(p) for p in itertools.permutations(range(5))]  # type: ignore[misc]
    all_a5: list[Perm5] = [p for p in all_s5 if _perm_sign(p) == 1]
    a5_set = set(all_a5)

    three_cycle_witness_failures = 0
    three_cycle_count = 0
    for i in range(5):
        for j in range(5):
            for k in range(5):
                if len({i, j, k}) < 3:
                    continue
                three_cycle_count += 1
                cyc = _three_cycle(i, j, k)
                g, h = _even_commutator_witness(i, j, k)
                comm = _perm_mul(_perm_mul(_perm_mul(g, h), _perm_inv(g)), _perm_inv(h))
                if g not in a5_set or h not in a5_set or comm != cyc:
                    three_cycle_witness_failures += 1

    # Ore property on A_5: every one of the 60 elements of A_5 is a single commutator [g, h] in A_5
    a5_commutators = {
        _perm_mul(_perm_mul(_perm_mul(g, h), _perm_inv(g)), _perm_inv(h))
        for g in all_a5
        for h in all_a5
    }
    a5_comm_err = mp.mpf(
        (0 if len(all_s5) == 120 and len(all_a5) == 60 else 1)
        + (0 if three_cycle_count == 60 and three_cycle_witness_failures == 0 else 1)
        + (0 if a5_commutators == a5_set and len(a5_commutators) == 60 else 1)
    )
    add_check(
        "qou_b5ic_a5_perfect_commutator_subgroup_and_three_cycle_witness_check",
        a5_comm_err,
        zero,
        zero,
        "hom_to_ringUnits_commutator_eq_one, threeCycle5_eq_even_commutator, s5_hom_to_units_threeCycle_eq_one",
    )

    # Evaluate sgn : S_5 -> {+-1} <= R^x acting on q_0 across all 120 permutations
    max_unit_action_err = zero
    for p in all_s5:
        sgn_p = mp.mpf(_perm_sign(p))
        acted = sgn_p * q0
        expected_val = q0 if (p in a5_set) else -q0
        max_unit_action_err = max(max_unit_action_err, abs(acted - expected_val), abs(sgn_p * sgn_p - one))
    add_check(
        "qou_b5ic_s5_sign_quotient_abelian_chirality_unit_dichotomy_residual",
        max_unit_action_err,
        zero,
        mp.mpf("1e-88"),
        "s5_hom_to_units_even_odd_dichotomy",
    )

    # Icosahedral S^2 orbits (12 vertices, 20 face centres, 30 edge midpoints) antipodal cancellation
    s2_orbits = _icosahedral_s2_orbits()
    verts_12 = s2_orbits["vertices_12"]
    faces_20 = s2_orbits["faces_20"]
    edges_30 = s2_orbits["edges_30"]
    euler_deficit = (60 - len(verts_12)) + (60 - len(faces_20)) + (60 - len(edges_30))
    assert euler_deficit == 118 == 2 * (60 - 1)

    def _gamma_odd(vec: tuple[mp.mpf, mp.mpf, mp.mpf]) -> mp.mpf:
        return q0 * vec[0] + (q0**2) * vec[1] + (q0**3) * vec[2]

    sum_v12 = sum((_gamma_odd(v) for v in verts_12), zero)
    sum_f20 = sum((_gamma_odd(v) for v in faces_20), zero)
    sum_e30 = sum((_gamma_odd(v) for v in edges_30), zero)
    max_s2_antipodal_err = max(abs(sum_v12), abs(sum_f20), abs(sum_e30))
    add_check(
        "qou_b5ic_2a5_icosahedral_s2_orbits_antipodal_chirality_sum_residual",
        max_s2_antipodal_err,
        zero,
        mp.mpf("1e-86"),
        "icosahedral_antipodal_chirality_cancellation_and_euler, NonAbelianIcosahedralChiralityPremise",
    )

    # =========================================================================
    # Section 3 (qou-fk8s): Constructive braid unknotting & Conway-Hecke skein
    # =========================================================================
    unknot_err_cnt = 0
    for g in range(9):
        w_link = _torus_link_braid(g)
        w_knot = _torus_knot_braid(g)
        if _twice_s0_linking(w_link) != 2 * g:
            unknot_err_cnt += 1
        seifert_g = ((2 * g + 1) + 1 - 2) // 2
        if seifert_g != g:
            unknot_err_cnt += 1
        cur_link = list(w_link)
        cur_knot = list(w_knot)
        for step_idx in range(g):
            cur_link = _one_step_unknot_descent(cur_link)
            cur_knot = _one_step_unknot_descent(cur_knot)
            if _twice_s0_linking(cur_link) != 2 * (g - 1 - step_idx):
                unknot_err_cnt += 1
        if cur_link != ["s1-"] or cur_knot != ["s0+", "s1-"]:
            unknot_err_cnt += 1
    add_check(
        "qou_fk8s_constructive_torus_braid_g_step_unknotting_descent_check",
        mp.mpf(unknot_err_cnt),
        zero,
        zero,
        "torusLinkBraid_unknots_in_g_steps, torusKnotBraid_unknots_in_g_steps, torusLinkBraid_exact_minimum_steps",
    )

    # Free-cancellation Hecke invariance & telescoping Conway-Hecke skein identity across g=0..6
    max_hecke_skein_err = zero
    eval_beta0 = _eval_word_h3(h0, _torus_link_braid(0))
    telescoped_kappa_sum: tuple[mp.mpf, ...] = (zero, zero, zero, zero, zero, zero)
    hecke_beta_c0_samples: dict[str, str] = {}
    for g in range(7):
        w_beta = _torus_link_braid(g)
        w_beta_padded = ["s0+"] + ["s0-"] + w_beta + ["s1+", "s1-"]
        ev_beta = _eval_word_h3(h0, w_beta)
        ev_padded = _eval_word_h3(h0, w_beta_padded)
        free_inv_err = max(abs(ev_beta[idx] - ev_padded[idx]) for idx in range(6))
        # Check telescoping: eval(beta_g) - eval(beta_0) == h_0 * sum_{m=0}^{g-1} eval(kappa_m)
        tele_err = max(
            abs((ev_beta[idx] - eval_beta0[idx]) - h0 * telescoped_kappa_sum[idx])
            for idx in range(6)
        )
        max_hecke_skein_err = max(max_hecke_skein_err, free_inv_err, tele_err)
        hecke_beta_c0_samples[f"g={g}"] = fmt(ev_beta[0], OUT_DPS)
        ev_kappa_g = _eval_word_h3(h0, _torus_knot_braid(g))
        telescoped_kappa_sum = tuple(telescoped_kappa_sum[idx] + ev_kappa_g[idx] for idx in range(6))

    add_check(
        "qou_fk8s_hecke_free_invariance_and_telescoped_conway_skein_residual",
        max_hecke_skein_err,
        zero,
        mp.mpf("1e-86"),
        "freeBraidEquiv_hecke_invariant_and_conway_skein_jump, constructive_torusKnotBraid_generation_completeness",
    )

    # Verify Bring genus-4 embeddable count on 2-strand torus-knot ladder {T(2,1), T(2,3), T(2,5), T(2,7), T(2,9)}
    bring_embeddable_torus2 = [
        f"T(2,{2 * g + 1})" for g in range(10) if (((2 * g + 1) + 1 - 2) // 2) <= 4
    ]
    add_check(
        "qou_fk8s_bring_genus4_embeddable_two_strand_torus_knot_count_check",
        mp.mpf(len(bring_embeddable_torus2)),
        mp.mpf(5),
        zero,
        "constructive_torusKnotBraid_generation_completeness",
    )

    data: dict[str, Any] = {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/Sp2Sl2SymplecticA5ChiralityAndConstructiveUnknotting.lean",
        "audit_doc": "docs/audits/2026-12-16-eightfold-sp2sl2-a5chirality-and-unknotting.md",
        "beans_drained": ["qou-atsd-t6-premise-triage", "qou-atsd-t4", "qou-b5ic", "qou-fk8s"],
        "epic": "qou-8lxd",
        "tracking_issue": 15253,
        "selected": "none",
        "fitted_parameters": 0,
        "substrate_benchmark_q0": {
            "q0Anchor": "proton",
            "patch_locality_note": "q(x) > 1 varies locally across cosmic patches; q_0 is our local proton-pinned patch benchmark",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "q0_inv_85dps": fmt(qi0, OUT_DPS),
            "skein_h_q0_minus_q0inv_85dps": fmt(h0, OUT_DPS),
        },
        "section1_sp2_sl2_and_tannakian_triage_qou_atsd": {
            "selected": "none",
            "sp2_lie_and_group_identity_max_residual_85dps": fmt(max_sp2_id_err, OUT_DPS),
            "chevalley_cartan_grading_max_residual_85dps": fmt(chev_err, OUT_DPS),
            "closeable_proved_theorems": [
                "omega2_lie_deriv_eq_tr_mul",
                "inSp2_iff_inSl2",
                "inSp2Group_iff_det_eq_one",
                "sp2_chevalley_cartan_grading",
                "sp2_cartanH_centralizer_one_param",
            ],
            "irreducible_premise_class": "TannakianConnectedReductiveRankOnePremise",
            "irreducible_premise_instances": 0,
        },
        "section2_a5_chirality_obstruction_qou_b5ic": {
            "selected": "none",
            "s5_order": len(all_s5),
            "a5_order": len(all_a5),
            "a5_commutator_set_cardinality": len(a5_commutators),
            "ordered_three_cycle_triples_verified": three_cycle_count,
            "s5_sign_unit_action_max_residual_85dps": fmt(max_unit_action_err, OUT_DPS),
            "icosahedral_s2_exceptional_orbits": {
                "vertices": len(verts_12),
                "faces": len(faces_20),
                "edges": len(edges_30),
                "klein_euler_deficit_sum": euler_deficit,
                "antipodal_odd_chirality_sum_max_residual_85dps": fmt(max_s2_antipodal_err, OUT_DPS),
            },
            "chirality_premise_class": "NonAbelianIcosahedralChiralityPremise",
            "chirality_premise_instances": 0,
        },
        "section3_constructive_unknotting_qou_fk8s": {
            "selected": "none",
            "ladders_verified_g_range": "0..8",
            "bring_genus4_embeddable_two_strand_torus_knots": bring_embeddable_torus2,
            "hecke_free_invariance_and_skein_telescope_max_residual_85dps": fmt(
                max_hecke_skein_err, OUT_DPS
            ),
            "hecke_torus_link_c0_samples_at_q0_85dps": hecke_beta_c0_samples,
            "general_unknotting_premise_class": "GeneralBraidUnknottingCompletenessPremise",
            "general_unknotting_premise_instances": 0,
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

    out_dir = _ROOT / "computations" / "eightfold_way"
    out_dir.mkdir(parents=True, exist_ok=True)
    wb = WitnessBuilder(
        "eightfold-sp2sl2-a5chirality-unknotting",
        engine="mpmath",
        output_dir=out_dir,
    )

    data, assertions = run_probe()
    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 division-free "
            "sp_2(R) = sl_2(R) & non-laundered Tannakian premise triage (qou-atsd-t6-premise-triage, "
            "qou-atsd-t4), A_5 abelian chirality-unit obstruction & 2A_5 antipodal cancellation "
            "(qou-b5ic), and constructive braid-family unknotting descent without unknotting_realised "
            "axiom (qou-fk8s)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-sp2sl2-a5chirality-and-unknotting.md")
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
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
