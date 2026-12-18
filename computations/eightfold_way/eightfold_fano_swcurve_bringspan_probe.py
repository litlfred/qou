#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 Fano/octonion genus-3 restriction obstruction (qou-ys29), colour elliptic curve E_q cleared degree-12 Seiberg-Witten discriminant positivity and non-real root spectrum (qou-swqq), and Bring Gamma_4 End_2 spanning determinant, (2,5,4) commutator unit 1 - phi, and SL_2 reduced-norm state-carrier obstruction (qou-pu2x).
"""85-dps proton-pinned zero-fit verification probe for the Wave-11D Eightfold Way
derivation-gap drain (`qou-ys29`, `qou-swqq`, `qou-pu2x` under Epic `qou-8lxd`, tracking `#15270`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types,
`0` `Classical` openings, `0` division-ring hypotheses, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/FanoOctonionRestrictionSeibergWittenDiscAndBringSpan.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-fano-swcurve-bringspan.md`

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
import sys
from fractions import Fraction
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
# Section 1 helpers: Directed cyclic Fano plane PG(2, 2) & Octonion8(R)
# ---------------------------------------------------------------------------

FANO_DIRECTED_LINES: list[tuple[int, int, int]] = [
    (0, 1, 3),
    (1, 2, 4),
    (2, 3, 5),
    (3, 4, 6),
    (4, 5, 0),
    (5, 6, 1),
    (6, 0, 2),
]

Oct8 = tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf, mp.mpf]


def _oct_mul(x: Oct8, y: Oct8) -> Oct8:
    return (
        x[0] * y[0]
        - x[1] * y[1]
        - x[2] * y[2]
        - x[3] * y[3]
        - x[4] * y[4]
        - x[5] * y[5]
        - x[6] * y[6]
        - x[7] * y[7],
        x[0] * y[1]
        + x[1] * y[0]
        + (x[2] * y[4] - x[4] * y[2])
        + (x[5] * y[6] - x[6] * y[5])
        + (x[3] * y[7] - x[7] * y[3]),
        x[0] * y[2]
        + x[2] * y[0]
        + (x[3] * y[5] - x[5] * y[3])
        + (x[6] * y[7] - x[7] * y[6])
        + (x[4] * y[1] - x[1] * y[4]),
        x[0] * y[3]
        + x[3] * y[0]
        + (x[4] * y[6] - x[6] * y[4])
        + (x[7] * y[1] - x[1] * y[7])
        + (x[5] * y[2] - x[2] * y[5]),
        x[0] * y[4]
        + x[4] * y[0]
        + (x[5] * y[7] - x[7] * y[5])
        + (x[1] * y[2] - x[2] * y[1])
        + (x[6] * y[3] - x[3] * y[6]),
        x[0] * y[5]
        + x[5] * y[0]
        + (x[6] * y[1] - x[1] * y[6])
        + (x[2] * y[3] - x[3] * y[2])
        + (x[7] * y[4] - x[4] * y[7]),
        x[0] * y[6]
        + x[6] * y[0]
        + (x[7] * y[2] - x[2] * y[7])
        + (x[3] * y[4] - x[4] * y[3])
        + (x[1] * y[5] - x[5] * y[1]),
        x[0] * y[7]
        + x[7] * y[0]
        + (x[1] * y[3] - x[3] * y[1])
        + (x[4] * y[5] - x[5] * y[4])
        + (x[2] * y[6] - x[6] * y[2]),
    )


def _oct_sub(x: Oct8, y: Oct8) -> Oct8:
    return tuple(x[idx] - y[idx] for idx in range(8))  # type: ignore[return-value]


def _oct_assoc(x: Oct8, y: Oct8, z: Oct8) -> Oct8:
    return _oct_sub(_oct_mul(_oct_mul(x, y), z), _oct_mul(x, _oct_mul(y, z)))


def _oct_imag(i: int) -> Oct8:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    return tuple(one if idx == i + 1 else zero for idx in range(8))  # type: ignore[return-value]


def _gcd_int(a: int, b: int) -> int:
    while b:
        a, b = b, a % b
    return a


# ---------------------------------------------------------------------------
# Section 2 helpers: Colour elliptic curve E_q degree-12 discriminant N(s)
# ---------------------------------------------------------------------------

DISC_NUM12_COEFFS: list[int] = [
    16,
    24,
    -61,
    -70,
    135,
    114,
    -164,
    -114,
    135,
    70,
    -61,
    -24,
    16,
]


def _colour_p4(s: Any) -> Any:
    return 2 * (s**4) + (s**3) - 2 * (s**2) - s + 2


def _colour_r6(s: Any) -> Any:
    return 5 * ((s**2) + s - 1) * (4 * (s**4) - (s**3) - 4 * (s**2) + s + 4)


def _colour_disc_num12(s: Any) -> Any:
    acc = mp.mpf(0)
    for coeff in DISC_NUM12_COEFFS:
        acc = acc * s + mp.mpf(coeff)
    return acc


def _colour_disc_core6(s: Any) -> Any:
    return 4 * (s**6) + 3 * (s**5) - 9 * (s**4) - 2 * (s**3) + 9 * (s**2) + 3 * s - 4


def _exact_sturm_real_root_certificate(coeffs_desc: list[int]) -> tuple[int, int, int, bool]:
    """Exact Q[s] Sturm-sequence certificate (zero numerical rootfinding):
    returns (chain_len, v_neg_inf, v_pos_inf, squarefree_over_Q)."""

    def _trim(p: list[Fraction]) -> list[Fraction]:
        out = list(p)
        while len(out) > 1 and out[-1] == 0:
            out.pop()
        return out

    def _deriv(p: list[Fraction]) -> list[Fraction]:
        if len(p) <= 1:
            return [Fraction(0)]
        return _trim([idx * p[idx] for idx in range(1, len(p))])

    def _rem(a_in: list[Fraction], b_in: list[Fraction]) -> list[Fraction]:
        a = _trim(a_in)
        b = _trim(b_in)
        db = len(b) - 1
        while len(a) - 1 >= db and not (len(a) == 1 and a[0] == 0):
            da = len(a) - 1
            fac = a[-1] / b[-1]
            shift = da - db
            for idx in range(db + 1):
                a[idx + shift] -= fac * b[idx]
            a = _trim(a)
        return a

    p0 = [Fraction(c) for c in reversed(coeffs_desc)]
    chain: list[list[Fraction]] = [p0, _deriv(p0)]
    while len(chain[-1]) > 1:
        r = _rem(chain[-2], chain[-1])
        neg_r = [-c for c in r]
        if len(neg_r) == 1 and neg_r[0] == 0:
            break
        chain.append(neg_r)

    def _var_count(signs: list[int]) -> int:
        nz = [x for x in signs if x != 0]
        return sum(1 for idx in range(len(nz) - 1) if (nz[idx] > 0) != (nz[idx + 1] > 0))

    signs_pos = [1 if poly[-1] > 0 else -1 for poly in chain]
    signs_neg = [
        (1 if poly[-1] > 0 else -1) * (-1 if ((len(poly) - 1) % 2 == 1) else 1)
        for poly in chain
    ]
    squarefree = len(chain[-1]) == 1 and chain[-1][0] != 0
    return len(chain), _var_count(signs_neg), _var_count(signs_pos), squarefree


# ---------------------------------------------------------------------------
# Section 3 helpers: End2(R) 4-element determinant, Cramer span, (2,5,4) group
# ---------------------------------------------------------------------------

End2Tuple = tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]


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


def _end2_comm(a: End2Tuple, b: End2Tuple) -> End2Tuple:
    return _end2_sub(_end2_comp(a, b), _end2_comp(b, a))


def _end2_tr(a: End2Tuple) -> mp.mpf:
    return a[0] + a[3]


def _end2_det(a: End2Tuple) -> mp.mpf:
    return a[0] * a[3] - a[1] * a[2]


def _det3_poly(
    x0: mp.mpf,
    x1: mp.mpf,
    x2: mp.mpf,
    y0: mp.mpf,
    y1: mp.mpf,
    y2: mp.mpf,
    z0: mp.mpf,
    z1: mp.mpf,
    z2: mp.mpf,
) -> mp.mpf:
    return x0 * (y1 * z2 - y2 * z1) - x1 * (y0 * z2 - y2 * z0) + x2 * (y0 * z1 - y1 * z0)


def _det4_end2(v0: End2Tuple, v1: End2Tuple, v2: End2Tuple, v3: End2Tuple) -> mp.mpf:
    return (
        v0[0] * _det3_poly(v1[2], v1[1], v1[3], v2[2], v2[1], v2[3], v3[2], v3[1], v3[3])
        - v0[2] * _det3_poly(v1[0], v1[1], v1[3], v2[0], v2[1], v2[3], v3[0], v3[1], v3[3])
        + v0[1] * _det3_poly(v1[0], v1[2], v1[3], v2[0], v2[2], v2[3], v3[0], v3[2], v3[3])
        - v0[3] * _det3_poly(v1[0], v1[2], v1[1], v2[0], v2[2], v2[1], v3[0], v3[2], v3[1])
    )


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
    s0 = mp.sqrt(q0)
    si0 = one / s0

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
    # Section 1 (qou-ys29): Directed Fano plane, Octonion8(R), 168 non-dvd 120
    # =========================================================================
    fano_sets = [set(line) for line in FANO_DIRECTED_LINES]
    pair_ok = all(
        sum(1 for ls in fano_sets if i in ls and j in ls) == 1
        for i in range(7)
        for j in range(7)
        if i != j
    )
    pt_deg_ok = all(sum(1 for ls in fano_sets if p in ls) == 3 for p in range(7))

    collinear_zero_cnt = 0
    noncollinear_pm2_cnt = 0
    basis_err = zero
    for i in range(7):
        ei = _oct_imag(i)
        sq_i = _oct_mul(ei, ei)
        basis_err = max(
            basis_err,
            abs(sq_i[0] + one),
            max(abs(sq_i[m]) for m in range(1, 8)),
        )
        for j in range(7):
            if i == j:
                continue
            ej = _oct_imag(j)
            p_ij = _oct_mul(ei, ej)
            p_ji = _oct_mul(ej, ei)
            basis_err = max(basis_err, max(abs(p_ij[m] + p_ji[m]) for m in range(8)))
            for k in range(7):
                if k in (i, j):
                    continue
                ek = _oct_imag(k)
                assoc = _oct_assoc(ei, ej, ek)
                is_col = any({i, j, k} == ls for ls in fano_sets)
                if is_col:
                    if all(assoc[m] == zero for m in range(8)):
                        collinear_zero_cnt += 1
                else:
                    nz = [m for m in range(1, 8) if assoc[m] != zero]
                    if assoc[0] == zero and len(nz) == 1 and abs(assoc[nz[0]]) == two:
                        noncollinear_pm2_cnt += 1

    # Left & right alternative laws at 85-dps q_0-weighted octonions
    oct_x: Oct8 = tuple(q0**idx for idx in range(8))  # type: ignore[assignment]
    oct_y: Oct8 = tuple((qi0**idx) + mp.mpf(idx) * h0 for idx in range(8))  # type: ignore[assignment]
    alt_left = _oct_sub(_oct_mul(_oct_mul(oct_x, oct_x), oct_y), _oct_mul(oct_x, _oct_mul(oct_x, oct_y)))
    alt_right = _oct_sub(_oct_mul(_oct_mul(oct_y, oct_x), oct_x), _oct_mul(oct_y, _oct_mul(oct_x, oct_x)))
    alt_err = max(max(abs(v) for v in alt_left), max(abs(v) for v in alt_right))

    fano_comb_err = mp.mpf(
        (0 if pair_ok and pt_deg_ok else 1)
        + (0 if collinear_zero_cnt == 42 and noncollinear_pm2_cnt == 168 else 1)
    )
    add_check(
        "qou_ys29_fano_pg22_octonion_associator_dichotomy_and_alternativity_residual",
        fano_comb_err + basis_err + alt_err,
        zero,
        mp.mpf("1e-84"),
        "fanoPlane_incidence_and_gl3f2_order, Octonion8.imagUnit_sq_and_anticomm, Octonion8.octonion_left_and_right_alternative, Octonion8.fano_associator_dichotomy",
    )

    s5_ord = 120
    psl27_ord = (2**3 - 1) * (2**3 - 2) * (2**3 - 4)
    gcd_bridge = _gcd_int(s5_ord, psl27_ord)
    seifert_t27 = (7 - 1) // 2
    chi_bring = 2 - 2 * 4
    chi_klein = 2 - 2 * 3
    sym_obs_err = mp.mpf(
        (0 if psl27_ord == 168 and (s5_ord % psl27_ord) != 0 else 1)
        + (0 if gcd_bridge == 24 and s5_ord // gcd_bridge == 5 and psl27_ord // gcd_bridge == 7 else 1)
        + (0 if seifert_t27 == 3 and chi_bring == -6 and chi_klein == -4 else 1)
    )
    add_check(
        "qou_ys29_bring_genus4_to_fano_genus3_s4_bridge_and_168_nondvd_120_check",
        sym_obs_err,
        zero,
        zero,
        "bring_to_fano_genus_and_symmetry_obstruction, BringToFanoOctonionRestrictionPremise",
    )

    # =========================================================================
    # Section 2 (qou-swqq): Colour elliptic curve E_q degree-12 discriminant
    # =========================================================================
    p4_s0 = _colour_p4(s0)
    r6_s0 = _colour_r6(s0)
    n12_s0 = _colour_disc_num12(s0)
    n12_si0 = _colour_disc_num12(si0)
    n12_neg_s0 = _colour_disc_num12(-s0)
    j_eq_q0 = mp.mpf(256) * (p4_s0**3) / n12_s0

    weier_disc_err = abs(4 * (p4_s0**3) + (r6_s0**2) - 27 * n12_s0)
    bar_flip_err = abs((s0**12) * n12_si0 - n12_neg_s0)
    add_check(
        "qou_swqq_colour_curve_cleared_weierstrass_disc_and_bar_flip_residual",
        max(weier_disc_err, bar_flip_err),
        zero,
        mp.mpf("1e-82"),
        "colourCurve_cleared_weierstrass_disc, colourDiscNum12_bar_branch_symmetry",
    )

    # Sum-of-squares positivity & exact Q[s] Sturm certificate: 12 distinct complex roots, 0 real roots
    core6_s0 = _colour_disc_core6(s0)
    sos_rhs = 2 * (core6_s0**2) + (s0**2) * ((s0**2 - one) ** 2) * (((2 * (s0**2) - one) ** 2) + 3)
    sos_err = abs(2 * n12_s0 - sos_rhs)

    sturm_len, v_neg_inf, v_pos_inf, is_squarefree = _exact_sturm_real_root_certificate(
        DISC_NUM12_COEFFS
    )
    sturm_real_roots = v_neg_inf - v_pos_inf
    assert (
        sturm_len == 13 and is_squarefree and v_neg_inf == 6 and v_pos_inf == 6 and sturm_real_roots == 0
    ), "Expected full 13-term squarefree Sturm chain with 6 - 6 = 0 real roots"
    sturm_err = mp.mpf(0 if (sturm_len == 13 and is_squarefree and sturm_real_roots == 0) else 1)

    # Classical SU(2) Seiberg-Witten discriminant vanishes at real monopole/dyon u = +-Lambda^2
    sw_monopole = 16 * (q0**2) * ((q0 - q0) ** 2) * ((q0 + q0) ** 2)
    sw_dyon = 16 * (q0**2) * ((-q0 - q0) ** 2) * ((-q0 + q0) ** 2)
    add_check(
        "qou_swqq_degree12_sum_of_squares_and_exact_sturm_zero_real_roots_residual",
        max(sos_err, sturm_err, abs(sw_monopole), abs(sw_dyon)),
        zero,
        mp.mpf("1e-82"),
        "twice_colourDiscNum12_sum_of_squares, colourDiscNum12_pos_and_no_real_roots, not_colourCurveSwPremise_over_strictOrderedRing",
    )

    # =========================================================================
    # Section 3 (qou-pu2x): End_2 spanning det, (2,5,4) unit 1-phi, SL_2 norm
    # =========================================================================
    phi = (one + mp.sqrt(mp.mpf(5))) / two
    r_sqrt2 = mp.sqrt(two)
    # Explicit real SL_2(R) realization of Delta(2,5,4):
    # s = [[0, -1], [1, 0]], u = [[phi/2, (r + sqrt(phi-1))/2], [(-r + sqrt(phi-1))/2, phi/2]]
    end2_id: End2Tuple = (one, zero, zero, one)
    s_gen: End2Tuple = (zero, -one, one, zero)
    rad_c = mp.sqrt(phi - one)
    u_gen: End2Tuple = (phi / two, (r_sqrt2 + rad_c) / two, (-r_sqrt2 + rad_c) / two, phi / two)

    u2_gen = _end2_comp(u_gen, u_gen)
    x_hyp = _end2_comp(s_gen, u2_gen)
    y_hyp = _end2_comp(u2_gen, s_gen)
    xy_hyp = _end2_comp(x_hyp, y_hyp)
    comm_xy = _end2_comm(x_hyp, y_hyp)

    det4_val = _det4_end2(end2_id, x_hyp, y_hyp, xy_hyp)
    det_comm_val = _end2_det(comm_xy)

    # Cramer reconstruction of target Z = [[q_0, q_0^2], [-q_0^{-1}, h_0]]
    z_target: End2Tuple = (q0, q0**2, -qi0, h0)
    c0_z = _det4_end2(z_target, x_hyp, y_hyp, xy_hyp)
    c1_z = _det4_end2(end2_id, z_target, y_hyp, xy_hyp)
    c2_z = _det4_end2(end2_id, x_hyp, z_target, xy_hyp)
    c3_z = _det4_end2(end2_id, x_hyp, y_hyp, z_target)
    lhs_cramer = _end2_smul(det4_val, z_target)
    rhs_cramer = _end2_add(
        _end2_add(_end2_smul(c0_z, end2_id), _end2_smul(c1_z, x_hyp)),
        _end2_add(_end2_smul(c2_z, y_hyp), _end2_smul(c3_z, xy_hyp)),
    )
    cramer_err = max(abs(lhs_cramer[idx] - rhs_cramer[idx]) for idx in range(4))
    add_check(
        "qou_pu2x_end2_det4_eq_neg_det_comm_and_cramer_universal_span_residual",
        max(abs(det4_val + det_comm_val), cramer_err),
        zero,
        mp.mpf("1e-84"),
        "det4End2_id_x_y_xy_eq_neg_det_comm, end2_cramer_universal_span, end2_schur_scalar_commutant_of_comm_det_unit",
    )

    # Verify (2,5,4) trace data, det(xy - yx) == 1 - phi, and explicit inverse (1 - phi)*(-phi) == 1
    tri_254_err = max(
        abs(_end2_det(s_gen) - one),
        abs(_end2_det(u_gen) - one),
        abs(_end2_tr(s_gen)),
        abs(_end2_tr(u_gen) - phi),
        abs(_end2_tr(_end2_comp(s_gen, u_gen)) - r_sqrt2),
        abs(_end2_tr(x_hyp) - phi * r_sqrt2),
        abs(_end2_tr(y_hyp) - phi * r_sqrt2),
        abs(_end2_tr(xy_hyp) - phi),
        abs(det_comm_val - (one - phi)),
        abs((one - phi) * (-phi) - one),
    )
    add_check(
        "qou_pu2x_bring_254_commutator_det_one_sub_phi_and_unit_inverse_residual",
        tri_254_err,
        zero,
        mp.mpf("1e-85"),
        "bring_254_triangle_commutator_det_is_unit",
    )

    # Verify Chebyshev hyperbolic power expansion x^m = -b_{m-1} * 1 + b_m * x & det([x^m, y^m]) = b_m^4 * (1 - phi)
    tr_hyp = phi * r_sqrt2  # > 2
    b_prev = zero
    b_cur = one
    x_pow = x_hyp
    y_pow = y_hyp
    max_cheb_err = zero
    b_seq_samples: dict[str, str] = {}
    for m in range(1, 9):
        lin_xm = _end2_add(_end2_smul(-b_prev, end2_id), _end2_smul(b_cur, x_hyp))
        xm_err = max(abs(x_pow[idx] - lin_xm[idx]) for idx in range(4))
        comm_pow_det = _end2_det(_end2_comm(x_pow, y_pow))
        aff_det_err = abs(comm_pow_det - (b_cur**4) * (one - phi))
        max_cheb_err = max(max_cheb_err, xm_err, aff_det_err)
        assert b_cur > zero, "Hyperbolic Chebyshev sequence must stay strictly positive"
        if m in (1, 2, 4, 8):
            b_seq_samples[f"m={m}"] = fmt(b_cur, OUT_DPS)
        b_prev, b_cur = b_cur, tr_hyp * b_cur - b_prev
        x_pow = _end2_comp(x_pow, x_hyp)
        y_pow = _end2_comp(y_pow, y_hyp)

    add_check(
        "qou_pu2x_hyperbolic_chebyshev_power_commutator_scaling_residual",
        max_cheb_err,
        zero,
        mp.mpf("1e-76"),
        "end2_fricke_cayley_hamilton_and_affine_comm",
    )

    # Reduced-norm SL_2 state-carrier obstruction: det(p * I) = +1 vs det(p * J) = -1
    split_i: End2Tuple = (zero, -one, one, zero)
    split_j: End2Tuple = (zero, one, one, zero)
    det_pi = _end2_det(_end2_comp(x_hyp, split_i))
    det_pj = _end2_det(_end2_comp(x_hyp, split_j))
    norm_obs_err = max(
        abs(_end2_det(split_i) - one),
        abs(_end2_det(split_j) + one),
        abs(det_pi - one),
        abs(det_pj + one),
    )
    add_check(
        "qou_pu2x_split_reeb_sl2_norm_mi_plus1_vs_mj_minus1_obstruction_residual",
        norm_obs_err,
        zero,
        mp.mpf("1e-86"),
        "split_reeb_sl2_norm_obstruction, not_bringConeCarrierPremise_of_sl2_points_with_Mj",
    )

    data: dict[str, Any] = {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/FanoOctonionRestrictionSeibergWittenDiscAndBringSpan.lean",
        "audit_doc": "docs/audits/2026-12-16-eightfold-fano-swcurve-bringspan.md",
        "beans_drained": ["qou-ys29", "qou-swqq", "qou-pu2x"],
        "epic": "qou-8lxd",
        "tracking_issue": 15270,
        "selected": "none",
        "fitted_parameters": 0,
        "substrate_benchmark_q0": {
            "q0Anchor": "proton",
            "patch_locality_note": "q(x) > 1 varies locally across cosmic patches; q_0 is our local proton-pinned patch benchmark",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "sqrt_q0_85dps": fmt(s0, OUT_DPS),
            "skein_h_q0_minus_q0inv_85dps": fmt(h0, OUT_DPS),
        },
        "section1_fano_octonion_restriction_qou_ys29": {
            "selected": "none",
            "fano_points": 7,
            "fano_lines": 7,
            "gl3_f2_psl27_order": psl27_ord,
            "bring_s5_order": s5_ord,
            "maximal_shared_bridge_s4_order": gcd_bridge,
            "psl27_divides_s5": False,
            "ordered_distinct_imag_triples_collinear_associative": collinear_zero_cnt,
            "ordered_distinct_imag_triples_noncollinear_antiassociative": noncollinear_pm2_cnt,
            "seifert_genus_t27": seifert_t27,
            "handle_pinch_euler_shift": f"{chi_bring} -> {chi_klein}",
            "premise_class": "BringToFanoOctonionRestrictionPremise",
            "premise_instances": 0,
        },
        "section2_colour_curve_sw_discriminant_qou_swqq": {
            "selected": "none",
            "disc_num12_degree": 12,
            "disc_num12_squarefree_over_Q": is_squarefree,
            "sturm_chain_length": sturm_len,
            "sturm_sign_variations_neg_inf": v_neg_inf,
            "sturm_sign_variations_pos_inf": v_pos_inf,
            "disc_num12_real_root_count": sturm_real_roots,
            "sw_su2_real_singular_fibre_count": 2,
            "N_at_sqrt_q0_85dps": fmt(n12_s0, OUT_DPS),
            "j_invariant_E_q0_85dps": fmt(j_eq_q0, OUT_DPS),
            "premise_class": "ColourCurveSeibergWittenIdentificationPremise",
            "premise_instances": 0,
        },
        "section3_bring_span_and_state_carrier_qou_pu2x": {
            "selected": "none",
            "golden_ratio_phi_85dps": fmt(phi, OUT_DPS),
            "hyperbolic_trace_phi_sqrt2_85dps": fmt(tr_hyp, OUT_DPS),
            "commutator_det_one_minus_phi_85dps": fmt(det_comm_val, OUT_DPS),
            "commutator_det_inverse_neg_phi_85dps": fmt(-phi, OUT_DPS),
            "chebyshev_b_m_samples_85dps": b_seq_samples,
            "det_rightMul_Mi_on_SL2": "1",
            "det_rightMul_Mj_on_SL2": "-1",
            "premise_class": "BringConeChiralityStateCarrierPremise",
            "premise_instances": 0,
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
        "eightfold-fano-swcurve-bringspan",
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
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 Fano/octonion "
            "genus-3 restriction obstruction (qou-ys29), colour elliptic curve E_q degree-12 "
            "Seiberg-Witten discriminant positivity and 12 non-real roots (qou-swqq), and Bring "
            "Gamma_4 End_2 spanning determinant, (2,5,4) commutator unit 1-phi, and SL_2 "
            "reduced-norm state-carrier obstruction (qou-pu2x)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-fano-swcurve-bringspan.md")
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
