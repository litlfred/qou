#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 Bring S_3 subset S_4 subset S_5 fibre-ray overlap Gram and rational Lowdin basis, W(A_2)=S_3 hexagon trap no-go, QuadSixI TM_1 vs TM_2 PMNS rank-1 projectors and solar/atmospheric/Jarlskog laws, and balanced odd-torus [9]_q fission vs [3]_q,[5]_q,[7]_q Bezout comaximality.
"""85-dps proton-pinned zero-fit verification probe for the Standard Model / Eightfold Way
three-generation Bring overlap and PMNS flavour-basis derivation-gap drain (`qou-gen3`, `qou-y0mq`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0 Matrix`, `0` post-transcription module/linear-map types,
`0 Classical`, `0 [Field]`, `0 R/C`, `0` measured literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringThreeGenAndPmnsOverlapBridge.lean`

Audit report:
  - `docs/audits/2026-12-16-bring-ngen3-pmns-overlap-drain.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across patches while `q_0` serves as our
    local patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean), zero numerical root-finders,
    zero quadratures, zero grid scans, and zero pasted CODATA literals (all CODATA 2022 ratios are
    read directly from `qou_substrate.codata` and serialized at their exact table significant figures).
"""

from __future__ import annotations

import argparse
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, fmt_datum, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _dot5_int(x: tuple[int, ...], y: tuple[int, ...]) -> int:
    return sum(a * b for a, b in zip(x, y))


def _mat3_mul_int(a: list[list[int]], b: list[list[int]]) -> list[list[int]]:
    return [
        [sum(a[i][k] * b[k][j] for k in range(3)) for j in range(3)]
        for i in range(3)
    ]


def _mat3_mul_mp(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    zero = mp.mpc(0, 0)
    return [
        [sum((a[i][k] * b[k][j] for k in range(3)), zero) for j in range(3)]
        for i in range(3)
    ]


def _mat3_dagger_mp(a: list[list[Any]]) -> list[list[Any]]:
    return [[mp.conj(a[j][i]) for j in range(3)] for i in range(3)]


def _det3_int(a: list[list[int]]) -> int:
    return (
        a[0][0] * (a[1][1] * a[2][2] - a[1][2] * a[2][1])
        - a[0][1] * (a[1][0] * a[2][2] - a[1][2] * a[2][0])
        + a[0][2] * (a[1][0] * a[2][1] - a[1][1] * a[2][0])
    )


def _quad_six_i_mul(
    x: tuple[Any, Any, Any, Any], y: tuple[Any, Any, Any, Any]
) -> tuple[Any, Any, Any, Any]:
    """Exact multiplication in QuadSixI R = R[sigma, i]/(sigma^2 - 6, i^2 + 1)."""
    xr1, xrs, xii, xis = x
    yr1, yrs, yii, yis = y
    return (
        xr1 * yr1 + 6 * xrs * yrs - xii * yii - 6 * xis * yis,
        xr1 * yrs + xrs * yr1 - xii * yis - xis * yii,
        xr1 * yii + 6 * xrs * yis + xii * yr1 + 6 * xis * yrs,
        xr1 * yis + xrs * yii + xii * yrs + xis * yr1,
    )


def _quad_six_i_to_mpc(z: tuple[Any, Any, Any, Any], sqrt6: mp.mpf) -> mp.mpc:
    r1, rs, ii, isi = z
    return mp.mpc(mp.mpf(r1) + sqrt6 * mp.mpf(rs), mp.mpf(ii) + sqrt6 * mp.mpf(isi))


def _tm1_projectors_quad_six_i(t1: Any, t2: Any) -> tuple[
    list[list[tuple[Any, Any, Any, Any]]],
    list[list[tuple[Any, Any, Any, Any]]],
    list[list[tuple[Any, Any, Any, Any]]],
    Any,
]:
    """Exact 6*D^2-cleared TM_1 projectors matching BringThreeGenAndPmnsOverlapBridge.lean."""
    z2 = t1 * t1 + t2 * t2
    d = 1 + z2
    n = 1 - z2
    d2 = d * d
    s_scale = 6 * d2

    def ob(v: Any) -> tuple[Any, Any, Any, Any]:
        return (v, 0, 0, 0)

    p1 = [
        [ob(4 * d2), ob(-2 * d2), ob(-2 * d2)],
        [ob(-2 * d2), ob(d2), ob(d2)],
        [ob(-2 * d2), ob(d2), ob(d2)],
    ]
    p2 = [
        [(2 * n * n, 0, 0, 0), (2 * n * n, 2 * n * t1, 0, 2 * n * t2), (2 * n * n, -2 * n * t1, 0, -2 * n * t2)],
        [(2 * n * n, 2 * n * t1, 0, -2 * n * t2), (2 * n * n + 12 * z2, 4 * n * t1, 0, 0), (2 * n * n - 12 * z2, 0, 0, -4 * n * t2)],
        [(2 * n * n, -2 * n * t1, 0, 2 * n * t2), (2 * n * n - 12 * z2, 0, 0, 4 * n * t2), (2 * n * n + 12 * z2, -4 * n * t1, 0, 0)],
    ]
    p3 = [
        [(8 * z2, 0, 0, 0), (8 * z2, -2 * n * t1, 0, -2 * n * t2), (8 * z2, 2 * n * t1, 0, 2 * n * t2)],
        [(8 * z2, -2 * n * t1, 0, 2 * n * t2), (8 * z2 + 3 * n * n, -4 * n * t1, 0, 0), (8 * z2 - 3 * n * n, 0, 0, 4 * n * t2)],
        [(8 * z2, 2 * n * t1, 0, -2 * n * t2), (8 * z2 - 3 * n * n, 0, 0, -4 * n * t2), (8 * z2 + 3 * n * n, 4 * n * t1, 0, 0)],
    ]
    return p1, p2, p3, s_scale


def _tm1_unitary_direct_mpc(t1: mp.mpf, t2: mp.mpf) -> list[list[mp.mpc]]:
    """Direct 95-dps complex unitary U_{TM1}(t1, t2) = U_{TBM} * R_{23}(t1 + i t2)
    via skew-Cayley transform on columns (2, 3), completely independent of QuadSixI."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    six = mp.mpf(6)
    inv_s6 = one / mp.sqrt(six)
    inv_s3 = one / mp.sqrt(three)
    inv_s2 = one / mp.sqrt(two)

    u_tbm = [
        [mp.mpc(two * inv_s6, 0), mp.mpc(inv_s3, 0), mp.mpc(0, 0)],
        [mp.mpc(-inv_s6, 0), mp.mpc(inv_s3, 0), mp.mpc(-inv_s2, 0)],
        [mp.mpc(-inv_s6, 0), mp.mpc(inv_s3, 0), mp.mpc(inv_s2, 0)],
    ]
    z = mp.mpc(t1, t2)
    z_conj = mp.conj(z)
    z2 = t1 * t1 + t2 * t2
    d = one + z2
    n = one - z2
    r_23 = [
        [mp.mpc(one, 0), mp.mpc(0, 0), mp.mpc(0, 0)],
        [mp.mpc(0, 0), mp.mpc(n / d, 0), (two * z) / d],
        [mp.mpc(0, 0), -(two * z_conj) / d, mp.mpc(n / d, 0)],
    ]
    return _mat3_mul_mp(u_tbm, r_23)


def _sig_digits_str(dec_str: str) -> int:
    cleaned = dec_str.strip().lstrip("+-")
    if "e" in cleaned.lower():
        cleaned = cleaned.lower().split("e")[0]
    digits = cleaned.replace(".", "").lstrip("0")
    return max(len(digits), 1)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    six = mp.mpf(6)
    sqrt6 = mp.sqrt(six)
    tol_str = "1e-80"
    exact_tol_str = "0"
    tol_mp = mp.mpf(tol_str)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    h0_sq = h0 * h0
    d0 = q0 + qi0

    # ── Part I: Tetrahedral S_3 subset S_4 fibre rays, Gram operator & rational Lowdin basis ──
    sing4 = (1, 1, 1, 1, -4)
    tetra_rays = [
        (3, -1, -1, -1, 0),
        (-1, 3, -1, -1, 0),
        (-1, -1, 3, -1, 0),
        (-1, -1, -1, 3, 0),
    ]
    lowdin_rays = [
        (5, -1, -1, -3, 0),
        (-1, 5, -1, -3, 0),
        (-1, -1, 5, -3, 0),
    ]
    lowdin_sheet3_rays = [
        (5, -1, -1, 0, -3),
        (-1, 5, -1, 0, -3),
        (-1, -1, 5, 0, -3),
    ]

    # Cleared 4 = 3 + 1 projector verification on general zero-sum 5-vectors
    sample_vstd = [(7, -2, -4, 3, -4), (5, 1, -9, 0, 3), (-3, 8, 2, -1, -6)]
    proj4_split_ok = True
    for xv in sample_vstd:
        p1 = tuple((-xv[4]) * s_i for s_i in sing4)
        p3 = tuple(4 * xv[i] - p1[i] for i in range(5))
        p1_sq = tuple((-p1[4]) * s_i for s_i in sing4)
        p3_p1 = tuple((-p3[4]) * s_i for s_i in sing4)
        p3_sq = tuple(4 * p3[i] - p3_p1[i] for i in range(5))
        if (
            tuple(p3[i] + p1[i] for i in range(5)) != tuple(4 * x_i for x_i in xv)
            or p1_sq != tuple(4 * y_i for y_i in p1)
            or p3_sq != tuple(4 * y_i for y_i in p3)
            or p3_p1 != (0, 0, 0, 0, 0)
            or p3[4] != 0
            or sum(p3[:4]) != 0
            or _dot5_int(p3, sing4) != 0
        ):
            proj4_split_ok = False

    gram_s3 = [[_dot5_int(tetra_rays[a], tetra_rays[b]) for b in range(3)] for a in range(3)]
    sqrt3_gram = [[10 if i == j else -2 for j in range(3)] for i in range(3)]
    inv12_sqrt_gram = [[4 if i == j else 1 for j in range(3)] for i in range(3)]
    id36 = [[36 if i == j else 0 for j in range(3)] for i in range(3)]
    id144 = [[144 if i == j else 0 for j in range(3)] for i in range(3)]

    sqrt3_sq = _mat3_mul_int(sqrt3_gram, sqrt3_gram)
    nine_gram = [[9 * gram_s3[i][j] for j in range(3)] for i in range(3)]
    inv12_mul_sqrt3 = _mat3_mul_int(inv12_sqrt_gram, sqrt3_gram)
    whiten_144 = _mat3_mul_int(_mat3_mul_int(inv12_sqrt_gram, gram_s3), inv12_sqrt_gram)

    lowdin_gram_36 = [[_dot5_int(lowdin_rays[a], lowdin_rays[b]) for b in range(3)] for a in range(3)]
    lowdin_in_v31 = all(
        sum(r) == 0 and r[4] == 0 and _dot5_int(r, sing4) == 0 for r in lowdin_rays
    )

    # Independent 95-dps spectral G^{-1/2} check on V_3 = span(v_0, v_1, v_2):
    # G = 16 P_doublet + 4 P_singlet => G^{-1/2} = (1/4) P_doublet + (1/2) P_singlet = (3 I + J) / 12
    max_lowdin_mp_err = zero
    for a in range(3):
        for i in range(5):
            # e_a^{unit} = sum_{b=0}^2 (G^{-1/2})_{ab} v_b
            unit_coord = sum(
                (mp.mpf(inv12_sqrt_gram[a][b]) / mp.mpf(12)) * mp.mpf(tetra_rays[b][i])
                for b in range(3)
            )
            diff = mp.fabs(mp.mpf(6) * unit_coord - mp.mpf(lowdin_rays[a][i]))
            if diff > max_lowdin_mp_err:
                max_lowdin_mp_err = diff

    # ── Part II: Cross-sheet S_4(4) vs S_4(3) overlap & W(A_2) = S_3 hexagon trap no-go ──
    cross_overlap_36 = [
        [_dot5_int(lowdin_rays[a], lowdin_sheet3_rays[b]) for b in range(3)]
        for a in range(3)
    ]
    det_gram_s3 = _det3_int(gram_s3)
    det_cross_36 = _det3_int(cross_overlap_36)
    singlet_ratio_frac = Fraction(9, 36)
    singlet_leakage_frac = Fraction(1, 1) - singlet_ratio_frac * singlet_ratio_frac

    # W(A_2) = S_3 hexagon trap numeric check at q_0-dependent couplings a_1 = [3]_{q_0}, b_1 = h_0,
    # a_2 = d_0, b_2 = h_0^2
    q3_0 = h0_sq + three
    m1_s3 = [[(q3_0 + h0) if i == j else h0 for j in range(3)] for i in range(3)]
    m2_s3 = [[(d0 + h0_sq) if i == j else h0_sq for j in range(3)] for i in range(3)]
    max_s3_comm_err = zero
    for i in range(3):
        for j in range(3):
            ab_ij = sum(m1_s3[i][k] * m2_s3[k][j] for k in range(3))
            ba_ij = sum(m2_s3[i][k] * m1_s3[k][j] for k in range(3))
            err = mp.fabs(ab_ij - ba_ij)
            if err > max_s3_comm_err:
                max_s3_comm_err = err
    # Doublet degeneracy & zero reactor coupling under unbroken S_3
    u_doublet_1 = [one, -one, zero]
    u_doublet_2 = [one, one, -two]
    m1_u1 = [sum(m1_s3[i][j] * u_doublet_1[j] for j in range(3)) for i in range(3)]
    m1_u2 = [sum(m1_s3[i][j] * u_doublet_2[j] for j in range(3)) for i in range(3)]
    max_s3_doublet_split_err = max(
        max(mp.fabs(m1_u1[i] - q3_0 * u_doublet_1[i]) for i in range(3)),
        max(mp.fabs(m1_u2[i] - q3_0 * u_doublet_2[i]) for i in range(3)),
    )
    s3_reactor_leak_abs = mp.fabs(sum(one * m1_u1[i] for i in range(3)))

    # ── Part III: QuadSixI TM_1 rank-1 projectors & TM_1 vs TM_2 local q(x)-step discriminator ──
    # 1. Exact integer checks on constructive Z witnesses (0, 2) and (1, 2)
    _, p2_w1, p3_w1, _ = _tm1_projectors_quad_six_i(0, 2)
    j_trace_w1 = _quad_six_i_mul(p2_w1[0][1], p3_w1[1][0])
    _, p2_w2, p3_w2, _ = _tm1_projectors_quad_six_i(1, 2)
    j_trace_w2 = _quad_six_i_mul(p2_w2[0][1], p3_w2[1][0])
    octant_w2_resigma = p3_w2[2][2][1] - p3_w2[1][1][1]

    # 2. Closed-form local patch benchmark evaluation at s_{13}^2(q_0) = h_0^2 / 2
    s13_sq_q0 = h0_sq / two
    s13_q0 = mp.sqrt(s13_sq_q0)
    # Exact closed-form root r in (0, 1) of 4 r^2 / (3 (1 + r^2)^2) = s_{13}^2:
    # r = sqrt(3) * s_{13} / (1 + sqrt(1 - 3 s_{13}^2))
    r_cayley_q0 = (mp.sqrt(three) * s13_q0) / (one + mp.sqrt(one - three * s13_sq_q0))

    s12_sq_tm1_q0 = (two - three * h0_sq) / (three * (two - h0_sq))
    s12_sq_tm2_q0 = two / (three * (two - h0_sq))
    one_third = one / three
    tm2_minus_tm1_q0 = s12_sq_tm2_q0 - s12_sq_tm1_q0
    tm2_minus_tm1_formula = h0_sq / (two - h0_sq)

    # Evaluate two zero-fit (t1, t2) points with |z| = r_cayley_q0 (selected = "none"):
    #   Point A: mu-tau reflection point (t1 = 0, t2 = r_cayley_q0) -> exact s_{23}^2 = 1/2, maximal CP
    #   Point B: O(h_0) octant-shifted point (t1 = r * h_0 / sqrt(1 + h_0^2), t2 = r / sqrt(1 + h_0^2))
    inv_hypot_h0 = one / mp.sqrt(one + h0_sq)
    benchmark_points = [
        ("mu_tau_reflection_t1_zero", zero, r_cayley_q0),
        ("h0_octant_perturbed_phase", r_cayley_q0 * h0 * inv_hypot_h0, r_cayley_q0 * inv_hypot_h0),
    ]

    max_tm1_unitarity_err = zero
    max_tm1_proj_match_err = zero
    max_tm1_idem_orth_err = zero
    max_tm1_solar_lock_err = zero
    max_tm1_octant_law_err = zero
    max_tm1_jarlskog_err = zero
    tm1_points_report: dict[str, Any] = {}

    for label, t1_val, t2_val in benchmark_points:
        u_mp = _tm1_unitary_direct_mpc(t1_val, t2_val)
        u_dag = _mat3_dagger_mp(u_mp)
        uu_dag = _mat3_mul_mp(u_mp, u_dag)
        for i in range(3):
            for j in range(3):
                target = mp.mpc(one, 0) if i == j else mp.mpc(0, 0)
                err = abs(uu_dag[i][j] - target)
                if err > max_tm1_unitarity_err:
                    max_tm1_unitarity_err = err

        p1_q, p2_q, p3_q, s_scale = _tm1_projectors_quad_six_i(t1_val, t2_val)
        projs_mpc = [
            [[_quad_six_i_to_mpc(pk[i][j], sqrt6) for j in range(3)] for i in range(3)]
            for pk in (p1_q, p2_q, p3_q)
        ]

        # Compare QuadSixI rank-1 projectors / (6 D^2) against direct |u_k><u_k|
        for k_idx in range(3):
            for i in range(3):
                for j in range(3):
                    direct_ij = u_mp[i][k_idx] * mp.conj(u_mp[j][k_idx])
                    quad_ij = projs_mpc[k_idx][i][j] / s_scale
                    err = abs(direct_ij - quad_ij)
                    if err > max_tm1_proj_match_err:
                        max_tm1_proj_match_err = err

        # Check completeness, idempotency, orthogonality of QuadSixI projectors in mpc
        for a_idx in range(3):
            for b_idx in range(3):
                prod_ab = _mat3_mul_mp(projs_mpc[a_idx], projs_mpc[b_idx])
                for i in range(3):
                    for j in range(3):
                        target = (
                            s_scale * projs_mpc[a_idx][i][j]
                            if a_idx == b_idx
                            else mp.mpc(0, 0)
                        )
                        err = abs(prod_ab[i][j] - target)
                        if err > max_tm1_idem_orth_err:
                            max_tm1_idem_orth_err = err

        s13_sq_pt = mp.re(projs_mpc[2][0][0]) / s_scale
        c13_sq_pt = one - s13_sq_pt
        s12_sq_pt = (mp.re(projs_mpc[1][0][0]) / s_scale) / c13_sq_pt
        s23_sq_pt = (mp.re(projs_mpc[2][1][1]) / s_scale) / c13_sq_pt

        solar_err = mp.fabs(three * c13_sq_pt * s12_sq_pt - (one - three * s13_sq_pt))
        if solar_err > max_tm1_solar_lock_err:
            max_tm1_solar_lock_err = solar_err

        octant_lhs = mp.re(projs_mpc[2][2][2] - projs_mpc[2][1][1])
        octant_rhs = mp.mpf(8) * sqrt6 * t1_val * (one - t1_val * t1_val - t2_val * t2_val)
        octant_err = mp.fabs(octant_lhs - octant_rhs)
        if octant_err > max_tm1_octant_law_err:
            max_tm1_octant_law_err = octant_err

        # Direct Jarlskog invariant Im(U_{e2} U_{mu3} U_{e3}^* U_{mu2}^*) vs QuadSixI formula
        # Note (Pi_2)_{e,mu} (Pi_3)_{mu,e} = 36 D^4 (U_{e2} U_{mu2}^*) (U_{mu3} U_{e3}^*)
        j_direct = mp.im(
            u_mp[0][1] * u_mp[1][2] * mp.conj(u_mp[0][2]) * mp.conj(u_mp[1][1])
        )
        d_pt = one + t1_val * t1_val + t2_val * t2_val
        j_formula = (
            sqrt6 * t2_val * (one - t1_val * t1_val - t2_val * t2_val)
        ) / (mp.mpf(9) * d_pt * d_pt)
        j_err = mp.fabs(j_direct - j_formula)
        if j_err > max_tm1_jarlskog_err:
            max_tm1_jarlskog_err = j_err

        tm1_points_report[label] = {
            "t1_85dps": fmt(t1_val, OUT_DPS),
            "t2_85dps": fmt(t2_val, OUT_DPS),
            "sin2_theta13_85dps": fmt(s13_sq_pt, OUT_DPS),
            "sin2_theta12_TM1_85dps": fmt(s12_sq_pt, OUT_DPS),
            "sin2_theta23_TM1_85dps": fmt(s23_sq_pt, OUT_DPS),
            "jarlskog_J_CP_85dps": fmt(j_direct, OUT_DPS),
            "abs_jarlskog_J_CP_85dps": fmt(mp.fabs(j_direct), OUT_DPS),
        }

    # Check closed-form |J_CP(t1=0)| = sqrt(2 s_{13}^2 (1 - 3 s_{13}^2)) / 6 at Point A
    j_max_closed_q0 = mp.sqrt(two * s13_sq_q0 * (one - three * s13_sq_q0)) / six
    j_pt_a_abs = mp.mpf(tm1_points_report["mu_tau_reflection_t1_zero"]["abs_jarlskog_J_CP_85dps"])
    j_max_closed_err = mp.fabs(j_pt_a_abs - j_max_closed_q0)

    # Compare H_3(q_0) 2D (2,1)-sector Hecke Cabibbo perturbation against q_0-step reactor angle
    # From BringGenerationSplitAndCKMTexture: sin^2(2 theta_12) = 4 h_0^2 / ([3]_{q_0}^2 + 4 h_0^2)
    sin2_2theta_c_q0 = (mp.mpf(4) * h0_sq) / (q3_0 * q3_0 + mp.mpf(4) * h0_sq)
    cos_2tc_exact = q3_0 / mp.sqrt(q3_0 * q3_0 + mp.mpf(4) * h0_sq)
    sin_theta_c_q0 = mp.sqrt((one - cos_2tc_exact) / two)

    # ── Part IV: Balanced odd-torus Bezout comaximality, [9]_q fission, & CODATA tau/muon ratios ──
    q3_laurent = (q0**3 - qi0**3) / h0
    q5_laurent = (q0**5 - qi0**5) / h0
    q7_laurent = (q0**7 - qi0**7) / h0
    q9_laurent = (q0**9 - qi0**9) / h0

    q3_poly = h0_sq + three
    q5_poly = h0_sq * h0_sq + mp.mpf(5) * h0_sq + mp.mpf(5)
    q7_poly = (h0_sq**3) + mp.mpf(7) * (h0_sq**2) + mp.mpf(14) * h0_sq + mp.mpf(7)
    q9_poly = (
        (h0_sq**4)
        + mp.mpf(9) * (h0_sq**3)
        + mp.mpf(27) * (h0_sq**2)
        + mp.mpf(30) * h0_sq
        + mp.mpf(9)
    )
    q3_q3cubed_poly = (h0_sq**3) + mp.mpf(6) * (h0_sq**2) + mp.mpf(9) * h0_sq + three

    max_qodd_laurent_err = max(
        mp.fabs(q3_laurent - q3_poly),
        mp.fabs(q5_laurent - q5_poly),
        mp.fabs(q7_laurent - q7_poly),
        mp.fabs(q9_laurent - q9_poly),
    )
    bezout_35_val = q3_poly * (h0_sq + two) - q5_poly
    bezout_37_val = q7_poly - q3_poly * ((h0_sq**2) + mp.mpf(4) * h0_sq + two)
    fission_9_err = mp.fabs(q9_laurent - q3_poly * q3_q3cubed_poly)

    # Read CODATA 2022 lepton mass ratios directly from authoritative in-tree NIST table (0 pasted literals)
    tau_e_entry = codata("tau-electron mass ratio")
    mu_e_entry = codata("muon-electron mass ratio")
    p_e_entry = codata("proton-electron mass ratio")
    tau_mu_ratio_mp = tau_e_entry.value / mu_e_entry.value
    tau_p_ratio_mp = tau_e_entry.value / p_e_entry.value
    tau_sig = min(_sig_digits_str(tau_e_entry.value_str), _sig_digits_str(mu_e_entry.value_str))

    cyclic_trace_3_sq_minus_1 = q3_poly * q3_poly - one

    assertions: list[dict[str, Any]] = [
        {
            "name": "qou_gen3_cleared4_3plus1_projector_algebra_exact",
            "computed": "1" if proj4_split_ok else "0",
            "expected": "1",
            "tolerance": exact_tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.projGen3Cleared4_projSing1Cleared4_algebra",
            "passed": proj4_split_ok,
        },
        {
            "name": "qou_gen3_s3_gram_det_1024_and_integer_sqrt_factorization",
            "computed": str(det_gram_s3),
            "expected": "1024",
            "tolerance": exact_tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.s3_overlap_gram_square_root_and_inverse",
            "passed": (
                det_gram_s3 == 1024
                and sqrt3_sq == nine_gram
                and inv12_mul_sqrt3 == id36
                and whiten_144 == id144
            ),
        },
        {
            "name": "qou_gen3_rational_lowdin_3gen_basis_orthonormal_cleared36",
            "computed": str(
                sum(abs(lowdin_gram_36[i][j] - id36[i][j]) for i in range(3) for j in range(3))
            ),
            "expected": "0",
            "tolerance": exact_tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.lowdin_three_gen_basis_orthonormal_cleared36",
            "passed": lowdin_gram_36 == id36 and lowdin_in_v31,
        },
        {
            "name": "qou_gen3_lowdin_95dps_spectral_whitening_agreement",
            "computed": fmt(max_lowdin_mp_err, OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.lowdin_three_gen_basis_orthonormal_cleared36",
            "passed": max_lowdin_mp_err <= tol_mp,
        },
        {
            "name": "qou_gen3_cross_sheet_overlap_det_11664_and_singlet_quarter",
            "computed": str(det_cross_36),
            "expected": "11664",
            "tolerance": exact_tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.cross_sheet_lowdin_overlap_operator",
            "passed": (
                det_cross_36 == 11664
                and singlet_ratio_frac == Fraction(1, 4)
                and singlet_leakage_frac == Fraction(15, 16)
            ),
        },
        {
            "name": "qou_y0mq_wA2_s3_hexagon_trap_doublet_degeneracy_and_zero_reactor",
            "computed": fmt(
                max(max_s3_comm_err, max_s3_doublet_split_err, s3_reactor_leak_abs), OUT_DPS
            ),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.s3_invariant_overlap_doublet_degeneracy_no_go",
            "passed": (
                max_s3_comm_err <= tol_mp
                and max_s3_doublet_split_err <= tol_mp
                and s3_reactor_leak_abs <= tol_mp
            ),
        },
        {
            "name": "qou_y0mq_quadSixI_constructive_integer_witnesses_jarlskog_and_octant",
            "computed": f"{j_trace_w1[3]},{j_trace_w2[3]},{octant_w2_resigma}",
            "expected": "-600,-1152,-32",
            "tolerance": exact_tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.tm1_witnesses_distinct_and_nontrivial",
            "passed": (
                j_trace_w1[3] == -600
                and j_trace_w2[3] == -1152
                and octant_w2_resigma == -32
            ),
        },
        {
            "name": "qou_y0mq_tm1_quadSixI_projectors_match_direct_unitary_95dps",
            "computed": fmt(
                max(max_tm1_unitarity_err, max_tm1_proj_match_err, max_tm1_idem_orth_err),
                OUT_DPS,
            ),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.tm1_projectors_complete_hermitian_idempotent_orthogonal",
            "passed": (
                max_tm1_unitarity_err <= tol_mp
                and max_tm1_proj_match_err <= tol_mp
                and max_tm1_idem_orth_err <= tol_mp
            ),
        },
        {
            "name": "qou_y0mq_tm1_solar_octant_and_jarlskog_laws_95dps",
            "computed": fmt(
                max(
                    max_tm1_solar_lock_err,
                    max_tm1_octant_law_err,
                    max_tm1_jarlskog_err,
                    j_max_closed_err,
                ),
                OUT_DPS,
            ),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.tm1_reactor_atmospheric_octant_and_jarlskog_laws",
            "passed": (
                max_tm1_solar_lock_err <= tol_mp
                and max_tm1_octant_law_err <= tol_mp
                and max_tm1_jarlskog_err <= tol_mp
                and j_max_closed_err <= tol_mp
            ),
        },
        {
            "name": "qou_y0mq_tm1_vs_tm2_q_step_solar_split_and_strict_ordering",
            "computed": fmt(tm2_minus_tm1_q0, OUT_DPS),
            "expected": fmt(tm2_minus_tm1_formula, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.tm1_vs_tm2_q_step_solar_discriminator",
            "passed": (
                mp.fabs(tm2_minus_tm1_q0 - tm2_minus_tm1_formula) <= tol_mp
                and zero < s12_sq_tm1_q0 < one_third < s12_sq_tm2_q0
            ),
        },
        {
            "name": "qou_gen3_odd_torus_bezout_3_5_and_3_7_equal_one",
            "computed": fmt(
                max(mp.fabs(bezout_35_val - one), mp.fabs(bezout_37_val - one)), OUT_DPS
            ),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.balanced_q_odd_torus_fission_and_coprimality",
            "passed": (
                mp.fabs(bezout_35_val - one) <= tol_mp
                and mp.fabs(bezout_37_val - one) <= tol_mp
            ),
        },
        {
            "name": "qou_gen3_qOdd9_composite_fission_and_laurent_equivalence",
            "computed": fmt(max(max_qodd_laurent_err, fission_9_err), OUT_DPS),
            "expected": fmt(zero, OUT_DPS),
            "tolerance": tol_str,
            "source": "BringThreeGenAndPmnsOverlapBridge.balanced_q_odd_torus_fission_and_coprimality",
            "passed": max_qodd_laurent_err <= tol_mp and fission_9_err <= tol_mp,
        },
    ]

    data: dict[str, Any] = {
        "beans_addressed": ["qou-gen3", "qou-y0mq"],
        "epics": ["qou-8lxd", "qou-4iop"],
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/BringThreeGenAndPmnsOverlapBridge.lean",
        "audit_report": "docs/audits/2026-12-16-bring-ngen3-pmns-overlap-drain.md",
        "anti_fit_declaration": {
            "policy": "NO FITTING, EXCEPT CAL-1/2/3",
            "fitted_parameters": 0,
            "selected": "none",
            "local_q_patch_note": (
                "q(x) > 1 varies locally across spacetime patches; q_0 = q_at(95) is evaluated "
                "strictly as our local proton-pinned patch benchmark."
            ),
        },
        "substrate_benchmark_q0": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "qi0_inv_85dps": fmt(qi0, OUT_DPS),
            "h0_step_85dps": fmt(h0, OUT_DPS),
            "h0_sq_85dps": fmt(h0_sq, OUT_DPS),
            "d0_trace_85dps": fmt(d0, OUT_DPS),
        },
        "part1_tetrahedral_s3_gram_and_rational_lowdin": {
            "sing4_ray": list(sing4),
            "sing4_norm_sq": _dot5_int(sing4, sing4),
            "tetra_rays_v0_to_v3": [list(r) for r in tetra_rays],
            "gram_s3_matrix": gram_s3,
            "gram_s3_trace": sum(gram_s3[i][i] for i in range(3)),
            "gram_s3_det": det_gram_s3,
            "sqrt3_gram_matrix": sqrt3_gram,
            "inv12_sqrt_gram_matrix": inv12_sqrt_gram,
            "lowdin_cleared6_rays_e0_to_e2": [list(r) for r in lowdin_rays],
            "lowdin_gram_matrix_cleared36": lowdin_gram_36,
            "max_95dps_spectral_whitening_residual_85dps": fmt(max_lowdin_mp_err, OUT_DPS),
        },
        "part2_cross_sheet_overlap_and_wA2_hexagon_no_go": {
            "lowdin_sheet3_rays": [list(r) for r in lowdin_sheet3_rays],
            "cross_overlap_cleared36_matrix": cross_overlap_36,
            "cross_overlap_det": det_cross_36,
            "doublet_2_1_overlap_ratio": "1",
            "singlet_democratic_overlap_ratio": f"{singlet_ratio_frac.numerator}/{singlet_ratio_frac.denominator}",
            "singlet_cross_sheet_leakage_fraction": f"{singlet_leakage_frac.numerator}/{singlet_leakage_frac.denominator}",
            "wA2_s3_commutant_max_commutator_error_85dps": fmt(max_s3_comm_err, OUT_DPS),
            "wA2_s3_doublet_degeneracy_residual_85dps": fmt(max_s3_doublet_split_err, OUT_DPS),
            "wA2_s3_reactor_coupling_residual_85dps": fmt(s3_reactor_leak_abs, OUT_DPS),
        },
        "part3_quadSixI_tm1_projectors_and_tm1_vs_tm2_discriminator": {
            "selected": "none",
            "constructive_integer_witnesses": {
                "tm1MaximalCpWitness_0_2": {
                    "t1": 0,
                    "t2": 2,
                    "jarlskog_imSigmaI": j_trace_w1[3],
                    "octant_reSigma": 0,
                },
                "tm1OctantShiftedWitness_1_2": {
                    "t1": 1,
                    "t2": 2,
                    "jarlskog_imSigmaI": j_trace_w2[3],
                    "octant_reSigma": octant_w2_resigma,
                },
            },
            "q0_benchmark_angles": {
                "sin2_theta13_h0sq_over_2_85dps": fmt(s13_sq_q0, OUT_DPS),
                "sin_theta13_q0_85dps": fmt(s13_q0, OUT_DPS),
                "closed_form_cayley_radius_r_q0_85dps": fmt(r_cayley_q0, OUT_DPS),
                "sin2_theta12_TM1_q0_85dps": fmt(s12_sq_tm1_q0, OUT_DPS),
                "sin2_theta12_TBM_exact_85dps": fmt(one_third, OUT_DPS),
                "sin2_theta12_TM2_q0_85dps": fmt(s12_sq_tm2_q0, OUT_DPS),
                "tm2_minus_tm1_solar_gap_85dps": fmt(tm2_minus_tm1_q0, OUT_DPS),
                "abs_J_CP_TM1_at_t1_zero_85dps": fmt(j_max_closed_q0, OUT_DPS),
                "hecke_H3_sin2_2thetaC_q0_85dps": fmt(sin2_2theta_c_q0, OUT_DPS),
                "hecke_H3_sin_thetaC_q0_85dps": fmt(sin_theta_c_q0, OUT_DPS),
                "cabibbo_to_reactor_sine_ratio_q0_85dps": fmt(sin_theta_c_q0 / s13_q0, OUT_DPS),
            },
            "evaluated_tm1_points": tm1_points_report,
            "max_unitarity_residual_85dps": fmt(max_tm1_unitarity_err, OUT_DPS),
            "max_quadSixI_vs_direct_projector_residual_85dps": fmt(
                max_tm1_proj_match_err, OUT_DPS
            ),
            "max_idempotency_orthogonality_residual_85dps": fmt(
                max_tm1_idem_orth_err, OUT_DPS
            ),
        },
        "part4_odd_torus_fission_and_tau_carrier_census": {
            "selected": "none",
            "qOdd3_q0_85dps": fmt(q3_poly, OUT_DPS),
            "qOdd5_q0_85dps": fmt(q5_poly, OUT_DPS),
            "qOdd7_q0_85dps": fmt(q7_poly, OUT_DPS),
            "qOdd9_q0_85dps": fmt(q9_poly, OUT_DPS),
            "qOdd3_at_q0_cubed_companion_85dps": fmt(q3_q3cubed_poly, OUT_DPS),
            "bezout_qOdd3_qOdd5_value_85dps": fmt(bezout_35_val, OUT_DPS),
            "bezout_qOdd3_qOdd7_value_85dps": fmt(bezout_37_val, OUT_DPS),
            "fission_qOdd9_residual_85dps": fmt(fission_9_err, OUT_DPS),
            "cyclic_trace_qOdd3_sq_minus_1_85dps": fmt(cyclic_trace_3_sq_minus_1, OUT_DPS),
            "codata_2022_reference_ratios": {
                "source": "qou_substrate.codata (NIST CODATA 2022 allascii.txt)",
                "tau_electron_mass_ratio": tau_e_entry.value_str,
                "tau_electron_mass_ratio_unc": tau_e_entry.uncertainty_str,
                "muon_electron_mass_ratio": mu_e_entry.value_str,
                "muon_electron_mass_ratio_unc": mu_e_entry.uncertainty_str,
                "proton_electron_mass_ratio": p_e_entry.value_str,
                "proton_electron_mass_ratio_unc": p_e_entry.uncertainty_str,
                "derived_tau_muon_mass_ratio": fmt_datum(tau_mu_ratio_mp, tau_sig),
                "derived_tau_proton_mass_ratio": fmt_datum(tau_p_ratio_mp, tau_sig),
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
            "bring-ngen3-pmns-overlap",
            engine="mpmath",
            output_dir=out_dir,
            start_time=t0,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 Bring S_3 subset "
            "S_4 subset S_5 tetrahedral fibre-ray overlap Gram & rational Lowdin 3-generation "
            "basis, cross-sheet S_4(4) vs S_4(3) overlap & W(A_2)=S_3 hexagon trap no-go, "
            "QuadSixI TM_1 rank-1 PMNS projectors & TM_1 vs TM_2 local q(x)-step solar "
            "discriminator, and balanced odd-torus [9]_q fission vs [3]_q,[5]_q,[7]_q Bezout "
            "comaximality (qou-gen3, qou-y0mq)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-bring-ngen3-pmns-overlap-drain.md")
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
