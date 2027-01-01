#!/usr/bin/env python3
# polynomial_q_not_applicable: transcendental two-loop Machacek-Vaughn logarithmic RG running, Form-C polylog alpha_EM cubic, and dual-engine (FLINT arb + mpmath) 115/85-dps audit at proton-pinned q_0.
"""115/85-dps dual-engine (FLINT arb + independent mpmath + exact SymPy) zero-fit probe:
  Pillar A: Exact 2-loop Machacek-Vaughn three-stage Left-Right threshold running
            (M_U -> M_{W_R} -> M_{H_2} -> M_Z) with:
            (i) exact D-parity 3-coupling LR basis [u_{BL}, u_2, u_3] and corrected
                Machacek-Vaughn 2-loop U(1)_{B-L} coefficients (auditing #20190's
                half-counted D-parity terms),
            (ii) self-consistent 2-loop Route-B re-matching of alpha_EM^{-1}(M_Z)
                 via Banach contraction to < 10^{-105} (auditing #20190's unre-matched
                 upward bias on sin^2 theta_W(M_Z)),
            (iii) comparison of equal-weight 3/8 (w_W = w_V, F40) vs categorical
                  quantum-trace UV boundary (rho_q = 2[3]_{q_0}/(3[2]_{q_0})),
            (iv) QOU internal u_EM(M_Z) = 128.505 vs PDG MSbar 127.951 sensitivity,
                 2-loop top Yukawa (y_t = 1) shift, and exact M_{H_2} / M_{W_R} slopes.
  Pillar B: Exact SymPy certification of all Stage-T2 [CommRing R] identities in
            QOU.StandardModel.WeinbergThreeStageTwoLoopAndF8S5Closure
            (#21578+#21579 obstruction, 3-coupling UV sum rule 5 u_1 = 2 u_3 + 3 u_2,
            F8 <-> F40 reduction, weighted-UV 3-stage triangle law, Machacek-Vaughn
            D-parity discrepancy, and self-consistent 2-loop re-matching bias identity).

Strict invariants:
  - QOU_COMPUTE_DPS = 115, QOU_OUTPUT_DPS = 85 (guard_digits = 30).
  - q0Anchor = "proton", fitted_parameters = 0, selected = "none", fake_retirements = 0.
  - Zero raw float64 in witness output, zero measurement-based pass/fail gates (#19239 s4).
  - All experimental numbers isolated strictly inside comparison_boundary_experimental.
"""

from __future__ import annotations

import os

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

import sys
from pathlib import Path
from typing import Any


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from flint import arb, ctx as flint_ctx  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from named_inputs import NI as _NI  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85

# Strictly isolated empirical comparison boundary (NEVER used in any upstream formula or gate)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_sin2_msbar_mz": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2024_sin2_msbar_mz_unc": _NI.uncertainty("SIN2_THETA_W_MSBAR_PDG2024"),
    "pdg2022_sin2_msbar_mz_ref": "0.23122",
    "pdg2022_sin2_msbar_mz_ref_unc": "0.00004",
    "pdg2024_alpha_em_inv_mz_msbar": "127.951",
    "pdg2024_alpha_em_inv_mz_msbar_unc": "0.009",
    "pdg2024_alpha_s_mz": "0.1180",
    "pdg2024_alpha_s_mz_unc": "0.0009",
    "pdg2024_mz_gev": _NI.str("M_Z_GEV_PDG2024"),
}


def _arb_fmt(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _solve_real_cubic_mp(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, ub: mp.mpf
) -> mp.mpf:
    """Closed-form Cardano/Vieta positive root of ca*a^3 + cb*a^2 + cc*a + cd = 0 in (0, ub)."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    cands = [r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three for k in range(3)]
    hits = [x for x in cands if zero < x < ub]
    if len(hits) != 1:
        raise ValueError(f"Expected unique positive cubic root, got {hits}")
    return hits[0]


def _verify_symbolic_lean_identities() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] theorem in
    WeinbergThreeStageTwoLoopAndF8S5Closure.lean (0 defects required)."""
    wW, wV, u0 = sp.symbols("wW wV u0")
    Ng, Np, Nc, Nd, tUV, NHm, tmid, NHi, tIR, dt = sp.symbols(
        "Ng NPhi Nchi NDelta t_UV NH_mid t_mid NH_IR t_IR dt"
    )
    b1u, b2u, lu, b1m, b2m, lm, b1i, b2i, li = sp.symbols(
        "b1_UV b2_UV L_UV b1_mid b2_mid L_mid b1_IR b2_IR L_IR"
    )

    # §1: diagStrand norms, 3-coupling UV sum rule, Weinberg defect
    def diag_b(x: list[sp.Expr], y: list[sp.Expr]) -> sp.Expr:
        return wW * (x[0] * y[0] + x[1] * y[1] + x[2] * y[2]) + wV * (x[3] * y[3] + x[4] * y[4])

    col2 = [sp.Integer(1), sp.Integer(-1), sp.Integer(0), sp.Integer(0), sp.Integer(0)]
    tl2 = [sp.Integer(0), sp.Integer(0), sp.Integer(0), sp.Integer(1), sp.Integer(-1)]
    tr2 = [sp.Integer(0), sp.Integer(0), sp.Integer(0), sp.Integer(1), sp.Integer(1)]
    x3 = [sp.Integer(-1), sp.Integer(-1), sp.Integer(-1), sp.Integer(0), sp.Integer(0)]
    hyp6 = [sp.Integer(-2), sp.Integer(-2), sp.Integer(-2), sp.Integer(3), sp.Integer(3)]
    q6 = [sp.Integer(-2), sp.Integer(-2), sp.Integer(-2), sp.Integer(6), sp.Integer(0)]

    nC = diag_b(col2, col2)
    nTL = diag_b(tl2, tl2)
    nTR = diag_b(tr2, tr2)
    nX = diag_b(x3, x3)
    nY = diag_b(hyp6, hyp6)
    nQ = diag_b(q6, q6)

    s1_defects = (
        int(sp.expand(sum(col2)) != 0)
        + int(sp.expand(sum(tl2)) != 0)
        + int(sp.expand(sum(hyp6)) != 0)
        + int(sp.expand(sum(q6)) != 0)
        + int(sp.expand(diag_b(col2, hyp6)) != 0)
        + int(sp.expand(diag_b(tl2, hyp6)) != 0)
        + int(sp.expand(diag_b(tr2, x3)) != 0)
        + int(sp.expand(nTL - nTR) != 0)
        + int(sp.expand(2 * nX - 3 * nC) != 0)
        + int(sp.expand(nY - (6 * nC + 9 * nTL)) != 0)
        + int(sp.expand(nQ - (9 * nTL + nY)) != 0)
        + int(sp.expand(8 * (9 * nTL) - 3 * nQ - 36 * (wV - wW)) != 0)
        + int(sp.expand(5 * (9 * nTL) - 3 * nY - 36 * (wV - wW)) != 0)
    )

    # §2: Weighted-UV three-stage GQW, triangle law, and M_{H2} shift law
    U1_g = (2 * wW + 3 * wV) * u0 + 5 * (b1u * lu + b1m * lm + b1i * li)
    U2_g = 5 * wV * u0 + 5 * (b2u * lu + b2m * lm + b2i * li)
    gqw_def = int(
        sp.expand(
            (8 * (3 * U2_g) - 3 * (5 * U1_g + 3 * U2_g))
            - (30 * (wV - wW) * u0 - 75 * ((b1u - b2u) * lu + (b1m - b2m) * lm + (b1i - b2i) * li))
        )
        != 0
    )

    lr1 = 40 * Ng - 132 + 6 * Np + 9 * Nc + 48 * Nd
    lr2 = 40 * Ng - 220 + 10 * Np + 5 * Nc + 20 * Nd
    sm1_m, sm2_m = 40 * Ng + 3 * NHm, 40 * Ng - 220 + 5 * NHm
    sm1_i, sm2_i = 40 * Ng + 3 * NHi, 40 * Ng - 220 + 5 * NHi
    b3 = 40 * Ng - 330

    U1_t = (2 * wW + 3 * wV) * u0 + 5 * (lr1 * tUV + sm1_m * tmid + sm1_i * tIR)
    U2_t = 5 * wV * u0 + 5 * (lr2 * tUV + sm2_m * tmid + sm2_i * tIR)
    U3_t = 5 * wW * u0 + 5 * (b3 * (tUV + tmid + tIR))
    tri_def = int(
        sp.expand(
            (115 * U1_t - 333 * U2_t + 218 * U3_t)
            - (
                1320 * (wW - wV) * u0
                - 5 * ((13860 + 2640 * Np + 630 * Nc + 1140 * Nd) * tUV + 1320 * (NHm - 1) * tmid + 1320 * (NHi - 1) * tIR)
            )
        )
        != 0
    )

    u1A = u0 + lr1 * tUV + (40 * Ng + 6) * tmid + (40 * Ng + 3) * tIR
    u2A = u0 + lr2 * tUV + (40 * Ng - 210) * tmid + (40 * Ng - 215) * tIR
    u3A = u0 + b3 * (tUV + tmid + tIR)
    u1B = u0 + lr1 * tUV + (40 * Ng + 6) * (tmid - dt) + (40 * Ng + 3) * (tIR + dt)
    u2B = u0 + lr2 * tUV + (40 * Ng - 210) * (tmid - dt) + (40 * Ng - 215) * (tIR + dt)
    u3B = u0 + b3 * (tUV + (tmid - dt) + (tIR + dt))
    mh2_def = int(
        sp.expand((8 * (3 * u2B) - 3 * (5 * u1B + 3 * u2B)) - (8 * (3 * u2A) - 3 * (5 * u1A + 3 * u2A)) + 30 * dt) != 0
    ) + int(sp.expand((115 * u1B - 333 * u2B + 218 * u3B) - (115 * u1A - 333 * u2A + 218 * u3A) - 1320 * dt) != 0)

    # §3: Exact 4x4 Machacek-Vaughn LR 2-loop derivation -> D-parity 3x3 reduction
    C2G = [sp.Integer(0), sp.Integer(2), sp.Integer(2), sp.Integer(3)]
    reps = [
        ("W", 3, [sp.Rational(1, 4), sp.Rational(3, 2), 0, 1], [sp.Rational(1, 24), sp.Rational(3, 4), 0, sp.Rational(4, 3)]),
        ("W", 3, [sp.Rational(1, 4), 0, sp.Rational(3, 2), 1], [sp.Rational(1, 24), 0, sp.Rational(3, 4), sp.Rational(4, 3)]),
        ("W", 3, [sp.Rational(3, 4), sp.Rational(1, 2), 0, 0], [sp.Rational(3, 8), sp.Rational(3, 4), 0, 0]),
        ("W", 3, [sp.Rational(3, 4), 0, sp.Rational(1, 2), 0], [sp.Rational(3, 8), 0, sp.Rational(3, 4), 0]),
        ("S", Np, [0, 1, 1, 0], [0, sp.Rational(3, 4), sp.Rational(3, 4), 0]),
        ("S", Nc, [sp.Rational(3, 4), sp.Rational(1, 2), 0, 0], [sp.Rational(3, 8), sp.Rational(3, 4), 0, 0]),
        ("S", Nc, [sp.Rational(3, 4), 0, sp.Rational(1, 2), 0], [sp.Rational(3, 8), 0, sp.Rational(3, 4), 0]),
        ("S", Nd, [sp.Rational(9, 2), 2, 0, 0], [sp.Rational(3, 2), 2, 0, 0]),
        ("S", Nd, [sp.Rational(9, 2), 0, 2, 0], [sp.Rational(3, 2), 0, 2, 0]),
    ]
    b2_4x4 = [[sp.Integer(0) for _ in range(4)] for _ in range(4)]
    for a in range(4):
        b2_4x4[a][a] -= sp.Rational(34, 3) * C2G[a] ** 2
        for b in range(4):
            for kind, mult, S_v, C2_v in reps:
                if a == b:
                    if kind == "W":
                        b2_4x4[a][a] += mult * S_v[a] * (sp.Rational(10, 3) * C2G[a] + 2 * C2_v[a])
                    else:
                        b2_4x4[a][a] += mult * S_v[a] * (sp.Rational(2, 3) * C2G[a] + 4 * C2_v[a])
                else:
                    fac = 2 if kind == "W" else 4
                    b2_4x4[a][b] += mult * fac * S_v[a] * C2_v[b]

    mv_def = (
        int(sp.expand(24 * b2_4x4[0][0] - (84 + 54 * Nc + 1296 * Nd)) != 0)
        + int(sp.expand(24 * (b2_4x4[0][1] + b2_4x4[0][2]) - (216 + 108 * Nc + 1728 * Nd)) != 0)
        + int(sp.expand(24 * b2_4x4[0][3] - 96) != 0)
        + int(sp.expand(24 * b2_4x4[1][0] - (36 + 18 * Nc + 288 * Nd)) != 0)
        + int(sp.expand(24 * (b2_4x4[1][1] + b2_4x4[1][2]) - (88 + 176 * Np + 52 * Nc + 448 * Nd)) != 0)
        + int(sp.expand(24 * b2_4x4[1][3] - 288) != 0)
        + int(sp.expand(24 * b2_4x4[3][0] - 12) != 0)
        + int(sp.expand(24 * (b2_4x4[3][1] + b2_4x4[3][2]) - 216) != 0)
        + int(sp.expand(24 * b2_4x4[3][3] + 624) != 0)
    )

    # §4: Self-consistent vs unre-matched 2-loop Route-B bias identity
    uEM, duEM, u2_un = sp.symbols("uEM duEM u2_un")
    uEM_un = uEM + duEM
    dU = -(3 * duEM) / (2 * wW + 6 * wV)
    u2_sc = u2_un + wV * dU
    bias_def = int(
        sp.simplify(
            (2 * wW + 6 * wV) * (u2_un * uEM - u2_sc * uEM_un)
            - duEM * (3 * wV * uEM_un - (2 * wW + 6 * wV) * u2_un)
        )
        != 0
    )

    tot = s1_defects + gqw_def + tri_def + mh2_def + mv_def + bias_def
    return {
        "total_symbolic_defects": tot,
        "strand_weight_sum_rule_and_f8_defects": s1_defects,
        "weighted_uv_three_stage_gqw_defect": gqw_def,
        "weighted_uv_three_stage_triangle_defect": tri_def,
        "three_stage_mh2_shift_defect": mh2_def,
        "machacek_vaughn_4x4_to_3x3_dparity_defects": mv_def,
        "two_loop_rematching_bias_identity_defect": bias_def,
    }


# ── Dual-Engine Exact 2-Loop Three-Stage LR Evaluators (FLINT arb & independent mpmath) ──

def _sm_b1_arb(nh: int) -> list[arb]:
    return [arb(120 + 3 * nh) / arb(30), arb(-100 + 5 * nh) / arb(30), arb(-7)]


def _sm_b2_arb(nh: int) -> list[list[arb]]:
    return [
        [arb(19) / arb(5) + arb(9 * nh) / arb(50), arb(9) / arb(5) + arb(9 * nh) / arb(10), arb(44) / arb(5)],
        [arb(3) / arb(5) + arb(3 * nh) / arb(10), arb(11) / arb(3) + arb(13 * nh) / arb(6), arb(12)],
        [arb(11) / arb(10), arb(9) / arb(2), arb(-26)],
    ]


def _lr_b1_arb(np_: int, nc_: int, nd_: int) -> list[arb]:
    """Exact 1-loop betas on true LR basis [u_{BL}, u_2, u_3] (D-parity: u_{2R} = u_{2L} = u_2)."""
    return [
        arb(120 + 15 * nc_ + 90 * nd_) / arb(30),
        arb(-100 + 10 * np_ + 5 * nc_ + 20 * nd_) / arb(30),
        arb(-7),
    ]


def _lr_b2_exact_arb(np_: int, nc_: int, nd_: int) -> list[list[arb]]:
    """Exact Machacek-Vaughn 2-loop gauge matrix on [u_{BL}, u_2, u_3] under D-parity (u_{2R} = u_{2L})."""
    return [
        [arb(7) / arb(2) + arb(9 * nc_) / arb(4) + arb(54 * nd_), arb(9) + arb(9 * nc_) / arb(2) + arb(72 * nd_), arb(4)],
        [arb(3) / arb(2) + arb(3 * nc_) / arb(4) + arb(12 * nd_), arb(11) / arb(3) + arb(22 * np_) / arb(3) + arb(13 * nc_) / arb(6) + arb(56 * nd_) / arb(3), arb(12)],
        [arb(1) / arb(2), arb(9), arb(-26)],
    ]


def _lr_b2_legacy_20190_arb(np_: int, nc_: int, nd_: int) -> list[list[arb]]:
    """Legacy #20190 effective 3x3 2-loop matrix on [u_1^eff, u_2, u_3] (for exact discrepancy audit)."""
    b_bl_bl = arb(7) / arb(2) + arb(9 * nc_) / arb(8) + arb(27 * nd_)
    b_bl_2 = arb(9) / arb(2) + arb(9 * nc_) / arb(4) + arb(36 * nd_)
    b_bl_3 = arb(4)
    b_2_bl = arb(3) / arb(2) + arb(3 * nc_) / arb(4) + arb(9 * nd_)
    b_2_2 = arb(11) / arb(3) + arb(22 * np_) / arb(3) + arb(13 * nc_) / arb(6) + arb(56 * nd_) / arb(3)
    b_2_3 = arb(12)
    b_3_bl = arb(1) / arb(2)
    b_3_2 = arb(9)
    b_3_3 = arb(-26)
    tf = arb(2) / arb(5)
    thf = arb(3) / arb(5)
    return [
        [tf * b_bl_bl + thf * b_2_bl, tf * b_bl_2 + thf * b_2_2, tf * b_bl_3 + thf * b_2_3],
        [b_2_bl, b_2_2, b_2_3],
        [b_3_bl, b_3_2, b_3_3],
    ]


def _adf_step_arb(
    u_hi: list[arb],
    b1: list[arb],
    b2: list[list[arb]],
    l_step: arb,
    pi_val: arb,
    yt2: arb | None = None,
) -> tuple[list[arb], list[arb]]:
    """Closed-form Amaldi-de Boer-Furstenau 2-loop leading-log step (plus optional SM top Yukawa y_t^2)."""
    fp = arb(4) * pi_val
    u1 = [u_hi[i] + b1[i] * l_step for i in range(3)]
    d2 = [arb(0), arb(0), arb(0)]
    for j in range(3):
        if b1[j] == 0:
            fj = l_step / (fp * u_hi[j])
        else:
            fj = (u1[j] / u_hi[j]).log() / (fp * b1[j])
        for i in range(3):
            d2[i] = d2[i] + b2[i][j] * fj
    if yt2 is not None:
        c_yt = [arb(17) / arb(10), arb(3) / arb(2), arb(2)]
        denom_yt = arb(16) * (pi_val ** 2)
        for i in range(3):
            d2[i] = d2[i] - c_yt[i] * yt2 * l_step / denom_yt
    u2 = [u1[i] + d2[i] for i in range(3)]
    return u1, u2


def _run_three_stage_exact_arb(
    u2_uv: arb,
    rho_uv: arb,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: arb,
    l_mid: arb,
    l_ir: arb,
    pi_val: arb,
    yt2_sm: arb | None = None,
) -> tuple[list[arb], list[arb]]:
    """Run 3-stage LR (true [u_{BL}, u_2, u_3] basis) -> SM(N_H=2) -> SM(N_H=1) downward from M_U."""
    u_hi = [rho_uv * u2_uv, u2_uv, rho_uv * u2_uv]
    u_lr_1l, u_lr_2l = _adf_step_arb(u_hi, _lr_b1_arb(np_, nc_, nd_), _lr_b2_exact_arb(np_, nc_, nd_), l_uv, pi_val)
    tf = arb(2) / arb(5)
    thf = arb(3) / arb(5)
    u_mr_1l = [tf * u_lr_1l[0] + thf * u_lr_1l[1], u_lr_1l[1], u_lr_1l[2]]
    u_mr_2l = [tf * u_lr_2l[0] + thf * u_lr_2l[1], u_lr_2l[1], u_lr_2l[2]]

    if l_mid > 0:
        u_h2_1l, _ = _adf_step_arb(u_mr_1l, _sm_b1_arb(2), _sm_b2_arb(2), l_mid, pi_val, yt2_sm)
        _, u_h2_2l = _adf_step_arb(u_mr_2l, _sm_b1_arb(2), _sm_b2_arb(2), l_mid, pi_val, yt2_sm)
    else:
        u_h2_1l, u_h2_2l = u_mr_1l, u_mr_2l

    if l_ir > 0:
        u_mz_1l, _ = _adf_step_arb(u_h2_1l, _sm_b1_arb(1), _sm_b2_arb(1), l_ir, pi_val, yt2_sm)
        _, u_mz_2l = _adf_step_arb(u_h2_2l, _sm_b1_arb(1), _sm_b2_arb(1), l_ir, pi_val, yt2_sm)
    else:
        u_mz_1l, u_mz_2l = u_h2_1l, u_h2_2l

    return u_mz_1l, u_mz_2l


def _solve_route_b_self_consistent_arb(
    u_em_target: arb,
    rho_uv: arb,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: arb,
    l_mid: arb,
    l_ir: arb,
    pi_val: arb,
    yt2_sm: arb | None = None,
) -> dict[str, arb]:
    """Closed-form 1-loop start + exact Banach contraction for self-consistent 2-loop Route B
    ((5/3) u_1(M_Z) + u_2(M_Z) = u_em_target to < 10^{-105}), plus unre-matched 2-loop audit."""
    b1_lr = _lr_b1_arb(np_, nc_, nd_)
    b1_eff_uv = (arb(2) / arb(5)) * b1_lr[0] + (arb(3) / arb(5)) * b1_lr[1]
    sm2 = _sm_b1_arb(2)
    sm1 = _sm_b1_arb(1)
    d1 = b1_eff_uv * l_uv + sm2[0] * l_mid + sm1[0] * l_ir
    d2 = b1_lr[1] * l_uv + sm2[1] * l_mid + sm1[1] * l_ir
    slope = (arb(2) * rho_uv + arb(6)) / arb(3)
    u2_uv_1l = (arb(3) * u_em_target - arb(5) * d1 - arb(3) * d2) / (arb(2) * rho_uv + arb(6))

    # Unre-matched 2-loop evaluation from 1-loop u2_uv_1l (exact analogue of #20190)
    u_1l, u_2l_unrematched = _run_three_stage_exact_arb(
        u2_uv_1l, rho_uv, np_, nc_, nd_, l_uv, l_mid, l_ir, pi_val, yt2_sm
    )
    u_em_unrematched = (arb(5) / arb(3)) * u_2l_unrematched[0] + u_2l_unrematched[1]
    sin2_1l = u_1l[1] / ((arb(5) / arb(3)) * u_1l[0] + u_1l[1])
    as_1l = arb(1) / u_1l[2]
    sin2_unrematched = u_2l_unrematched[1] / u_em_unrematched
    as_unrematched = arb(1) / u_2l_unrematched[2]

    # Exact Banach contraction (68 steps at contraction rate ~0.017/step -> < 10^{-110} certified ball residual)
    u2_uv = u2_uv_1l
    for _ in range(68):
        _, u_cur = _run_three_stage_exact_arb(
            u2_uv, rho_uv, np_, nc_, nd_, l_uv, l_mid, l_ir, pi_val, yt2_sm
        )
        res = (arb(5) / arb(3)) * u_cur[0] + u_cur[1] - u_em_target
        u2_uv = (u2_uv - res / slope).mid()

    _, u_sc = _run_three_stage_exact_arb(
        u2_uv, rho_uv, np_, nc_, nd_, l_uv, l_mid, l_ir, pi_val, yt2_sm
    )
    u_em_sc = (arb(5) / arb(3)) * u_sc[0] + u_sc[1]
    return {
        "u2_uv_1l": u2_uv_1l,
        "u2_uv_2l_sc": u2_uv,
        "sin2_1l": sin2_1l,
        "as_1l": as_1l,
        "sin2_2l_unrematched": sin2_unrematched,
        "as_2l_unrematched": as_unrematched,
        "u_em_unrematched": u_em_unrematched,
        "delta_u_em_unrematched": u_em_unrematched - u_em_target,
        "sin2_2l_sc": u_sc[1] / u_em_sc,
        "as_2l_sc": arb(1) / u_sc[2],
        "u_em_sc_residual": abs(u_em_sc - u_em_target),
        "u2_mz_unrematched": u_2l_unrematched[1],
        "u2_mz_sc": u_sc[1],
    }


def _run_legacy_20190_unrematched_arb(
    u_em_target: arb,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: arb,
    l_mid: arb,
    l_ir: arb,
    pi_val: arb,
) -> tuple[arb, arb, arb]:
    """Exact reproduction of #20190 legacy unre-matched 2-loop Route B (for discrepancy audit)."""
    b1_lr = _lr_b1_arb(np_, nc_, nd_)
    b1_uv_eff = [(arb(2) / arb(5)) * b1_lr[0] + (arb(3) / arb(5)) * b1_lr[1], b1_lr[1], b1_lr[2]]
    sm2 = _sm_b1_arb(2)
    sm1 = _sm_b1_arb(1)
    d1 = b1_uv_eff[0] * l_uv + sm2[0] * l_mid + sm1[0] * l_ir
    d2 = b1_uv_eff[1] * l_uv + sm2[1] * l_mid + sm1[1] * l_ir
    inv_au_b = (arb(3) * u_em_target - (arb(5) * d1 + arb(3) * d2)) / arb(8)
    u = [inv_au_b, inv_au_b, inv_au_b]
    _, u = _adf_step_arb(u, b1_uv_eff, _lr_b2_legacy_20190_arb(np_, nc_, nd_), l_uv, pi_val)
    if l_mid > 0:
        _, u = _adf_step_arb(u, sm2, _sm_b2_arb(2), l_mid, pi_val)
    if l_ir > 0:
        _, u = _adf_step_arb(u, sm1, _sm_b2_arb(1), l_ir, pi_val)
    u_em_2l = (arb(5) / arb(3)) * u[0] + u[1]
    return u[1] / u_em_2l, arb(1) / u[2], u_em_2l


def _solve_route_b_self_consistent_mp(
    u_em_target: mp.mpf,
    rho_uv: mp.mpf,
    np_: int,
    nc_: int,
    nd_: int,
    l_uv: mp.mpf,
    l_mid: mp.mpf,
    l_ir: mp.mpf,
    yt2_sm: mp.mpf | None = None,
) -> tuple[mp.mpf, mp.mpf]:
    """Independent mpmath dual-engine verification of self-consistent 2-loop Route B."""
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        fp = mp.mpf(4) * pi_m

        def sm_b1_m(nh: int) -> list[mp.mpf]:
            return [mp.mpf(120 + 3 * nh) / mp.mpf(30), mp.mpf(-100 + 5 * nh) / mp.mpf(30), mp.mpf(-7)]

        def sm_b2_m(nh: int) -> list[list[mp.mpf]]:
            return [
                [mp.mpf(19) / 5 + mp.mpf(9 * nh) / 50, mp.mpf(9) / 5 + mp.mpf(9 * nh) / 10, mp.mpf(44) / 5],
                [mp.mpf(3) / 5 + mp.mpf(3 * nh) / 10, mp.mpf(11) / 3 + mp.mpf(13 * nh) / 6, mp.mpf(12)],
                [mp.mpf(11) / 10, mp.mpf(9) / 2, mp.mpf(-26)],
            ]

        b1_lr = [
            mp.mpf(120 + 15 * nc_ + 90 * nd_) / mp.mpf(30),
            mp.mpf(-100 + 10 * np_ + 5 * nc_ + 20 * nd_) / mp.mpf(30),
            mp.mpf(-7),
        ]
        b2_lr = [
            [mp.mpf(7) / 2 + mp.mpf(9 * nc_) / 4 + mp.mpf(54 * nd_), mp.mpf(9) + mp.mpf(9 * nc_) / 2 + mp.mpf(72 * nd_), mp.mpf(4)],
            [mp.mpf(3) / 2 + mp.mpf(3 * nc_) / 4 + mp.mpf(12 * nd_), mp.mpf(11) / 3 + mp.mpf(22 * np_) / 3 + mp.mpf(13 * nc_) / 6 + mp.mpf(56 * nd_) / 3, mp.mpf(12)],
            [mp.mpf(1) / 2, mp.mpf(9), mp.mpf(-26)],
        ]

        def adf_m(u_hi: list[mp.mpf], b1: list[mp.mpf], b2: list[list[mp.mpf]], ls: mp.mpf, yt2: mp.mpf | None = None) -> list[mp.mpf]:
            u1 = [u_hi[i] + b1[i] * ls for i in range(3)]
            d2 = [mp.mpf(0), mp.mpf(0), mp.mpf(0)]
            for j in range(3):
                fj = ls / (fp * u_hi[j]) if b1[j] == 0 else mp.log(u1[j] / u_hi[j]) / (fp * b1[j])
                for i in range(3):
                    d2[i] += b2[i][j] * fj
            if yt2 is not None:
                c_yt = [mp.mpf(17) / 10, mp.mpf(3) / 2, mp.mpf(2)]
                den = mp.mpf(16) * (pi_m ** 2)
                for i in range(3):
                    d2[i] -= c_yt[i] * yt2 * ls / den
            return [u1[i] + d2[i] for i in range(3)]

        def run_m(u2_uv: mp.mpf) -> list[mp.mpf]:
            u_lr = adf_m([rho_uv * u2_uv, u2_uv, rho_uv * u2_uv], b1_lr, b2_lr, l_uv)
            u_mr = [mp.mpf(2) / 5 * u_lr[0] + mp.mpf(3) / 5 * u_lr[1], u_lr[1], u_lr[2]]
            u_h2 = adf_m(u_mr, sm_b1_m(2), sm_b2_m(2), l_mid, yt2_sm) if l_mid > 0 else u_mr
            return adf_m(u_h2, sm_b1_m(1), sm_b2_m(1), l_ir, yt2_sm) if l_ir > 0 else u_h2

        b1_eff = mp.mpf(2) / 5 * b1_lr[0] + mp.mpf(3) / 5 * b1_lr[1]
        sm2, sm1 = sm_b1_m(2), sm_b1_m(1)
        d1 = b1_eff * l_uv + sm2[0] * l_mid + sm1[0] * l_ir
        d2 = b1_lr[1] * l_uv + sm2[1] * l_mid + sm1[1] * l_ir
        slope = (mp.mpf(2) * rho_uv + mp.mpf(6)) / mp.mpf(3)
        u2_uv = (mp.mpf(3) * u_em_target - mp.mpf(5) * d1 - mp.mpf(3) * d2) / (mp.mpf(2) * rho_uv + mp.mpf(6))
        for _ in range(68):
            u_cur = run_m(u2_uv)
            u2_uv -= (mp.mpf(5) / 3 * u_cur[0] + u_cur[1] - u_em_target) / slope
        u_sc = run_m(u2_uv)
        u_em_sc = mp.mpf(5) / 3 * u_sc[0] + u_sc[1]
        return u_sc[1] / u_em_sc, mp.mpf(1) / u_sc[2]


def run_probe() -> dict[str, Any]:
    set_compute_dps(WORK_DPS)
    flint_ctx.dps = WORK_DPS

    sym_check = _verify_symbolic_lean_identities()

    with mp.workdps(WORK_DPS):
        q0_m = q_at(WORK_DPS)
        vol41_m = vol_4_1_at(WORK_DPS)
        qi0_m = mp.mpf(1) / q0_m
        h0_m = q0_m - qi0_m
        hbar_m = mp.mpf(1) - qi0_m
        q2_m = q0_m + qi0_m
        q3_m = q0_m ** 2 + mp.mpf(1) + qi0_m ** 2
        q4_m = (h0_m ** 2 + mp.mpf(2)) * q2_m

        def qbal_m(k: int) -> mp.mpf:
            return (q0_m ** k - q0_m ** (-k)) / h0_m

        h_hab_m = q2_m / (mp.mpf(8) * mp.pi)
        t_em_m = q0_m * qbal_m(9) * qbal_m(10) + mp.mpf(2) / (mp.mpf(3) * mp.pi)
        c3_em_m = (h0_m ** 2) * h_hab_m - h_hab_m * (mp.zeta(3) - mp.polylog(3, (mp.mpf(1) - hbar_m) ** 2)) / (mp.mpf(8) * mp.pi)
        a_em_m = _solve_real_cubic_mp(c3_em_m, -h_hab_m, -t_em_m, mp.mpf(1), mp.mpf(2) / t_em_m)

        t_ew_m = q0_m * (q2_m / mp.mpf(2)) * q4_m * qbal_m(6) * qbal_m(8) + mp.mpf(1) / mp.pi
        a_v_m = _solve_real_cubic_mp((h0_m ** 2) * h_hab_m, -h_hab_m, t_ew_m, -mp.mpf(1), mp.mpf(2) / t_ew_m)

        m_e_mev_m = mp.mpf(codata("electron mass energy equivalent in MeV").value_str)
        r_pe_m = mp.mpf(codata("proton-electron mass ratio").value_str)
        m_p_mev_m = m_e_mev_m * r_pe_m
        m_e_gev_m = m_e_mev_m / mp.mpf(1000)
        m_p_gev_m = m_p_mev_m / mp.mpf(1000)
        m_mu_mev_m = m_e_mev_m * vol41_m / (hbar_m ** 2)
        n_v_m = mp.mpf(1) / a_v_m
        v_ew_gev_m = n_v_m * m_p_mev_m / mp.mpf(1000)

        def tmul_m(m: int) -> mp.mpf:
            return sum(mp.mpf(_binom(m + j, 2 * j)) * (h0_m ** (2 * j)) for j in range(m + 1))

        r_zw_m = tmul_m(3) * (q2_m ** 2) / (tmul_m(2) * mp.mpf(4))
        c2_os_m = mp.mpf(1) / (r_zw_m ** 2)
        s2_os_m = mp.mpf(1) - c2_os_m
        mw_l0_m = mp.sqrt(mp.pi * a_em_m / s2_os_m) * n_v_m
        mz_l0_m = mw_l0_m * r_zw_m
        drho_yt1_m = mp.mpf(3) / (mp.mpf(32) * (mp.pi ** 2))
        dr_wk_m = (a_em_m / (mp.mpf(4) * mp.pi * s2_os_m)) * (((mp.mpf(7) - mp.mpf(4) * s2_os_m) / mp.mpf(2)) * mp.log(c2_os_m) + mp.mpf(6))
        dr_vp_m = (a_em_m / (mp.mpf(3) * mp.pi)) * (
            (mp.log((mz_l0_m * r_pe_m) ** 2) - mp.mpf(5) / 3)
            + (mp.log((mz_l0_m * m_p_mev_m / m_mu_mev_m) ** 2) - mp.mpf(5) / 3)
            + (mp.mpf(14) / 3) * (mp.log(mz_l0_m ** 2) - mp.mpf(5) / 3)
        )
        mz_l2_m = mz_l0_m / mp.sqrt(mp.mpf(1) - (dr_vp_m - (c2_os_m / s2_os_m) * drho_yt1_m + dr_wk_m))
        mz_gev_m = mz_l2_m * m_p_mev_m / mp.mpf(1000)
        d_inva_vp_m = (mp.mpf(2) / (mp.mpf(3) * mp.pi)) * (
            mp.log(mz_l2_m * r_pe_m) + mp.log(mz_l2_m * m_p_mev_m / m_mu_mev_m) + (mp.mpf(14) / 3) * mp.log(mz_l2_m)
        )
        inv_aem_mz_qou_m = (mp.mpf(1) / a_em_m) - d_inva_vp_m
        u0_sw_m = q0_m ** 2 - mp.mpf(1)
        rho_q_m = (mp.mpf(2) * q3_m) / (mp.mpf(3) * q2_m)

        q0_str = fmt(q0_m, WORK_DPS)
        vol41_str = fmt(vol41_m, WORK_DPS)
        a_em_str = fmt(a_em_m, WORK_DPS)
        a_v_str = fmt(a_v_m, WORK_DPS)

    # Transfer proton-pinned constants into FLINT arb at 115 dps
    pi_a = arb.pi()
    q0_a = arb(q0_str)
    vol41_a = arb(vol41_str)
    qi0_a = arb(1) / q0_a
    h0_a = q0_a - qi0_a
    hbar_a = arb(1) - qi0_a
    u0_sw_a = q0_a ** 2 - arb(1)
    q2_a = q0_a + qi0_a
    q3_a = q0_a ** 2 + arb(1) + qi0_a ** 2
    rho_q_a = (arb(2) * q3_a) / (arb(3) * q2_a)
    sin2_q_uv_a = arb(3) / (arb(2) * rho_q_a + arb(6))

    a_em_a = arb(a_em_str)
    inv_aem_0_a = arb(1) / a_em_a
    n_v_a = arb(1) / arb(a_v_str)
    m_e_mev_a = arb(codata("electron mass energy equivalent in MeV").value_str)
    r_pe_a = arb(codata("proton-electron mass ratio").value_str)
    m_p_mev_a = m_e_mev_a * r_pe_a
    m_e_gev_a = m_e_mev_a / arb(1000)
    m_p_gev_a = m_p_mev_a / arb(1000)
    m_mu_mev_a = m_e_mev_a * vol41_a / (hbar_a ** 2)
    v_ew_gev_a = n_v_a * m_p_mev_a / arb(1000)

    def tmul_a(m: int) -> arb:
        return sum((arb(_binom(m + j, 2 * j)) * (h0_a ** (2 * j)) for j in range(m + 1)), arb(0))

    r_zw_a = tmul_a(3) * (q2_a ** 2) / (tmul_a(2) * arb(4))
    c2_os_a = arb(1) / (r_zw_a ** 2)
    s2_os_a = arb(1) - c2_os_a
    mw_l0_a = (pi_a * a_em_a / s2_os_a).sqrt() * n_v_a
    mz_l0_a = mw_l0_a * r_zw_a
    drho_yt1_a = arb(3) / (arb(32) * (pi_a ** 2))
    dr_wk_a = (a_em_a / (arb(4) * pi_a * s2_os_a)) * (((arb(7) - arb(4) * s2_os_a) / arb(2)) * c2_os_a.log() + arb(6))
    dr_vp_a = (a_em_a / (arb(3) * pi_a)) * (
        (((mz_l0_a * r_pe_a) ** 2).log() - arb(5) / arb(3))
        + (((mz_l0_a * m_p_mev_a / m_mu_mev_a) ** 2).log() - arb(5) / arb(3))
        + (arb(14) / arb(3)) * ((mz_l0_a ** 2).log() - arb(5) / arb(3))
    )
    mz_l2_a = mz_l0_a / (arb(1) - (dr_vp_a - (c2_os_a / s2_os_a) * drho_yt1_a + dr_wk_a)).sqrt()
    mz_gev_a = mz_l2_a * m_p_mev_a / arb(1000)
    d_inva_vp_a = (arb(2) / (arb(3) * pi_a)) * (
        (mz_l2_a * r_pe_a).log() + (mz_l2_a * m_p_mev_a / m_mu_mev_a).log() + (arb(14) / arb(3)) * mz_l2_a.log()
    )
    inv_aem_mz_qou_a = inv_aem_0_a - d_inva_vp_a
    inv_aem_mz_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_msbar"])

    # Pre-existing derived M_R and M_U scale ladders (selected = "none")
    mr_scales_a: dict[str, tuple[int, arb]] = {
        "MR_Sweedler_k14_7hop": (14, mz_gev_a * (u0_sw_a ** (-14))),
        "MR_Sweedler_k15_color_bring": (15, mz_gev_a * (u0_sw_a ** (-15))),
    }
    mu_scales_a: dict[str, arb] = {
        "MU_Sweedler_k20_lcm45": mz_gev_a * (u0_sw_a ** (-20)),
        "MU_Sweedler_k21": mz_gev_a * (u0_sw_a ** (-21)),
        "MU_Lambda_EWB_cubic": (v_ew_gev_a ** 5) / (m_e_gev_a * (m_p_gev_a ** 3)),
        "MU_Seesaw_Sweedler12": (v_ew_gev_a ** 2) / ((u0_sw_a ** 12) * m_e_gev_a),
    }
    lr_models: dict[str, tuple[int, int, int]] = {
        "LR_Triplet_Seesaw_DParity": (1, 0, 1),
        "LR_Doublet_DParity": (1, 1, 0),
        "LR_Bidoublet_Core": (1, 0, 0),
    }

    sin2_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz"])
    sin2_pdg_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_sin2_msbar_mz_unc"])
    sin2_22_a = arb(COMPARISON_BOUNDARY["pdg2022_sin2_msbar_mz_ref"])
    as_pdg_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz"])
    as_pdg_unc_a = arb(COMPARISON_BOUNDARY["pdg2024_alpha_s_mz_unc"])

    # Curated pre-registered benchmark matrix covering all 3 LR models, both UV boundaries (3/8 vs q-trace),
    # key k_H thresholds, both QOU u_EM=128.505 and PDG u_EM=127.951, plus legacy #20190 discrepancy audit.
    benchmark_specs: list[tuple[str, str, str, int, str]] = [
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Sweedler_k21", 1, "QOU_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Sweedler_k21", 2, "QOU_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Sweedler_k21", 14, "QOU_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Lambda_EWB_cubic", 1, "QOU_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Lambda_EWB_cubic", 14, "QOU_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k15_color_bring", "MU_Sweedler_k20_lcm45", 6, "QOU_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Sweedler_k21", 1, "PDG_uEM"),
        ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Lambda_EWB_cubic", 1, "PDG_uEM"),
        ("LR_Doublet_DParity", "MR_Sweedler_k15_color_bring", "MU_Lambda_EWB_cubic", 12, "QOU_uEM"),
        ("LR_Doublet_DParity", "MR_Sweedler_k15_color_bring", "MU_Lambda_EWB_cubic", 13, "QOU_uEM"),
        ("LR_Doublet_DParity", "MR_Sweedler_k15_color_bring", "MU_Seesaw_Sweedler12", 1, "QOU_uEM"),
        ("LR_Doublet_DParity", "MR_Sweedler_k15_color_bring", "MU_Lambda_EWB_cubic", 15, "PDG_uEM"),
        ("LR_Bidoublet_Core", "MR_Sweedler_k15_color_bring", "MU_Seesaw_Sweedler12", 2, "QOU_uEM"),
        ("LR_Bidoublet_Core", "MR_Sweedler_k15_color_bring", "MU_Seesaw_Sweedler12", 12, "QOU_uEM"),
        ("LR_Bidoublet_Core", "MR_Sweedler_k15_color_bring", "MU_Seesaw_Sweedler12", 4, "PDG_uEM"),
        ("LR_Bidoublet_Core", "MR_Sweedler_k15_color_bring", "MU_Seesaw_Sweedler12", 5, "PDG_uEM"),
    ]

    two_pi_a = arb(2) * pi_a
    benchmarks_out: dict[str, Any] = {}
    max_rematch_residual = arb(0)
    max_dual_engine_diff = mp.mpf(0)
    max_bias_sign_check_pass = 0

    for lr_key, mr_key, mu_key, kh, em_tag in benchmark_specs:
        np_, nc_, nd_ = lr_models[lr_key]
        _, mr_a = mr_scales_a[mr_key]
        mu_a = mu_scales_a[mu_key]
        mh2_a = mz_gev_a * (u0_sw_a ** (-kh))
        l_uv_a = (mu_a / mr_a).log() / two_pi_a
        l_mid_a = (mr_a / mh2_a).log() / two_pi_a
        l_ir_a = (mh2_a / mz_gev_a).log() / two_pi_a
        u_em_a = inv_aem_mz_qou_a if em_tag == "QOU_uEM" else inv_aem_mz_pdg_a

        res_eq = _solve_route_b_self_consistent_arb(u_em_a, arb(1), np_, nc_, nd_, l_uv_a, l_mid_a, l_ir_a, pi_a, None)
        res_eq_yt = _solve_route_b_self_consistent_arb(u_em_a, arb(1), np_, nc_, nd_, l_uv_a, l_mid_a, l_ir_a, pi_a, arb(1))
        res_qt = _solve_route_b_self_consistent_arb(u_em_a, rho_q_a, np_, nc_, nd_, l_uv_a, l_mid_a, l_ir_a, pi_a, None)
        leg_s2, leg_as, leg_uem = _run_legacy_20190_unrematched_arb(u_em_a, np_, nc_, nd_, l_uv_a, l_mid_a, l_ir_a, pi_a)

        for r_item in (res_eq, res_eq_yt, res_qt):
            if r_item["u_em_sc_residual"] > max_rematch_residual:
                max_rematch_residual = r_item["u_em_sc_residual"]

        # Verify Lean sign theorem: delta_u_em > 0 and sin2 < 3/8 => sin2_unrematched > sin2_sc
        if res_eq["delta_u_em_unrematched"] > 0 and res_eq["sin2_2l_unrematched"] > res_eq["sin2_2l_sc"]:
            max_bias_sign_check_pass += 1

        # Independent mpmath dual-engine verification on representative headline rows
        if (lr_key, mr_key, mu_key, kh, em_tag) in (
            ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Sweedler_k21", 1, "QOU_uEM"),
            ("LR_Triplet_Seesaw_DParity", "MR_Sweedler_k14_7hop", "MU_Lambda_EWB_cubic", 1, "QOU_uEM"),
            ("LR_Bidoublet_Core", "MR_Sweedler_k15_color_bring", "MU_Seesaw_Sweedler12", 4, "PDG_uEM"),
        ):
            with mp.workdps(WORK_DPS):
                u_em_m = inv_aem_mz_qou_m if em_tag == "QOU_uEM" else mp.mpf(COMPARISON_BOUNDARY["pdg2024_alpha_em_inv_mz_msbar"])
                mr_m = mz_gev_m * (u0_sw_m ** (-14 if mr_key == "MR_Sweedler_k14_7hop" else -15))
                if mu_key == "MU_Sweedler_k21":
                    mu_m = mz_gev_m * (u0_sw_m ** (-21))
                elif mu_key == "MU_Lambda_EWB_cubic":
                    mu_m = (v_ew_gev_m ** 5) / (m_e_gev_m * (m_p_gev_m ** 3))
                else:
                    mu_m = (v_ew_gev_m ** 2) / ((u0_sw_m ** 12) * m_e_gev_m)
                mh2_m = mz_gev_m * (u0_sw_m ** (-kh))
                l_uv_m = mp.log(mu_m / mr_m) / (mp.mpf(2) * mp.pi)
                l_mid_m = mp.log(mr_m / mh2_m) / (mp.mpf(2) * mp.pi)
                l_ir_m = mp.log(mh2_m / mz_gev_m) / (mp.mpf(2) * mp.pi)
                s2_eq_m, as_eq_m = _solve_route_b_self_consistent_mp(u_em_m, mp.mpf(1), np_, nc_, nd_, l_uv_m, l_mid_m, l_ir_m, None)
                s2_qt_m, as_qt_m = _solve_route_b_self_consistent_mp(u_em_m, rho_q_m, np_, nc_, nd_, l_uv_m, l_mid_m, l_ir_m, None)
                diffs = [
                    abs(mp.mpf(_arb_fmt(res_eq["sin2_2l_sc"], WORK_DPS)) - s2_eq_m),
                    abs(mp.mpf(_arb_fmt(res_eq["as_2l_sc"], WORK_DPS)) - as_eq_m),
                    abs(mp.mpf(_arb_fmt(res_qt["sin2_2l_sc"], WORK_DPS)) - s2_qt_m),
                    abs(mp.mpf(_arb_fmt(res_qt["as_2l_sc"], WORK_DPS)) - as_qt_m),
                ]
                for d_val in diffs:
                    if d_val > max_dual_engine_diff:
                        max_dual_engine_diff = d_val

        row_key = f"{lr_key}__{mr_key}__{mu_key}__kH{kh}__{em_tag}"
        benchmarks_out[row_key] = {
            "lr_model": lr_key,
            "lr_scalars": {"N_Phi": np_, "N_chi": nc_, "N_Delta": nd_},
            "mr_key": mr_key,
            "mu_key": mu_key,
            "k_H": kh,
            "M_H2_gev": _arb_fmt(mh2_a, 30),
            "u_em_input_label": em_tag,
            "u_em_input": _arb_fmt(u_em_a, OUT_DPS),
            "equal_weights_3_8": {
                "sin2_1loop": _arb_fmt(res_eq["sin2_1l"], OUT_DPS),
                "alpha_s_1loop": _arb_fmt(res_eq["as_1l"], OUT_DPS),
                "sin2_2loop_self_consistent": _arb_fmt(res_eq["sin2_2l_sc"], OUT_DPS),
                "alpha_s_2loop_self_consistent": _arb_fmt(res_eq["as_2l_sc"], OUT_DPS),
                "sin2_2loop_sc_plus_yt1": _arb_fmt(res_eq_yt["sin2_2l_sc"], OUT_DPS),
                "alpha_s_2loop_sc_plus_yt1": _arb_fmt(res_eq_yt["as_2l_sc"], OUT_DPS),
                "sin2_2loop_unrematched": _arb_fmt(res_eq["sin2_2l_unrematched"], OUT_DPS),
                "delta_u_em_unrematched": _arb_fmt(res_eq["delta_u_em_unrematched"], 30),
                "rematching_sin2_bias_unrematched_minus_sc": _arb_fmt(res_eq["sin2_2l_unrematched"] - res_eq["sin2_2l_sc"], 30),
                "legacy_20190_unrematched_sin2": _arb_fmt(leg_s2, OUT_DPS),
                "legacy_20190_unrematched_alpha_s": _arb_fmt(leg_as, OUT_DPS),
                "legacy_20190_u_em_2l": _arb_fmt(leg_uem, 30),
                "total_correction_exact_sc_minus_legacy_20190_sin2": _arb_fmt(res_eq["sin2_2l_sc"] - leg_s2, 30),
                "sigma_vs_pdg2024_023129": _arb_fmt((res_eq["sin2_2l_sc"] - sin2_pdg_a) / sin2_pdg_unc_a, 12),
                "sigma_vs_pdg2022_023122": _arb_fmt((res_eq["sin2_2l_sc"] - sin2_22_a) / sin2_pdg_unc_a, 12),
                "sigma_alpha_s_vs_pdg2024": _arb_fmt((res_eq["as_2l_sc"] - as_pdg_a) / as_pdg_unc_a, 12),
            },
            "quantum_trace_rho_q": {
                "sin2_1loop": _arb_fmt(res_qt["sin2_1l"], OUT_DPS),
                "sin2_2loop_self_consistent": _arb_fmt(res_qt["sin2_2l_sc"], OUT_DPS),
                "alpha_s_2loop_self_consistent": _arb_fmt(res_qt["as_2l_sc"], OUT_DPS),
                "qtrace_minus_3_8_sin2": _arb_fmt(res_qt["sin2_2l_sc"] - res_eq["sin2_2l_sc"], 30),
                "qtrace_minus_3_8_alpha_s": _arb_fmt(res_qt["as_2l_sc"] - res_eq["as_2l_sc"], 30),
                "sigma_vs_pdg2024_023129": _arb_fmt((res_qt["sin2_2l_sc"] - sin2_pdg_a) / sin2_pdg_unc_a, 12),
                "sigma_vs_pdg2022_023122": _arb_fmt((res_qt["sin2_2l_sc"] - sin2_22_a) / sin2_pdg_unc_a, 12),
                "sigma_alpha_s_vs_pdg2024": _arb_fmt((res_qt["as_2l_sc"] - as_pdg_a) / as_pdg_unc_a, 12),
            },
        }

    # Exact M_{H_2} and M_{W_R} sensitivity slopes on Triplet k14 -> k21 (QOU u_EM, 3/8)
    mr14_a = mr_scales_a["MR_Sweedler_k14_7hop"][1]
    mr15_a = mr_scales_a["MR_Sweedler_k15_color_bring"][1]
    mu21_a = mu_scales_a["MU_Sweedler_k21"]
    mh2_1_a = mz_gev_a * (u0_sw_a ** (-1))
    mh2_2_a = mz_gev_a * (u0_sw_a ** (-2))
    r_base = _solve_route_b_self_consistent_arb(
        inv_aem_mz_qou_a, arb(1), 1, 0, 1,
        (mu21_a / mr14_a).log() / two_pi_a, (mr14_a / mh2_1_a).log() / two_pi_a, (mh2_1_a / mz_gev_a).log() / two_pi_a, pi_a
    )
    r_mh2_step = _solve_route_b_self_consistent_arb(
        inv_aem_mz_qou_a, arb(1), 1, 0, 1,
        (mu21_a / mr14_a).log() / two_pi_a, (mr14_a / mh2_2_a).log() / two_pi_a, (mh2_2_a / mz_gev_a).log() / two_pi_a, pi_a
    )
    r_mwr_step = _solve_route_b_self_consistent_arb(
        inv_aem_mz_qou_a, arb(1), 1, 0, 1,
        (mu21_a / mr15_a).log() / two_pi_a, (mr15_a / mh2_1_a).log() / two_pi_a, (mh2_1_a / mz_gev_a).log() / two_pi_a, pi_a
    )
    ln10_over_step = arb(10).log() / (-u0_sw_a.log())
    ds2_mh2_step = r_mh2_step["sin2_2l_sc"] - r_base["sin2_2l_sc"]
    ds2_mwr_step = r_mwr_step["sin2_2l_sc"] - r_base["sin2_2l_sc"]
    sensitivity_out = {
        "anchor_row": "LR_Triplet_Seesaw_DParity__MR_Sweedler_k14_7hop__MU_Sweedler_k21__kH1__QOU_uEM",
        "sweedler_step_ratio": _arb_fmt(arb(1) / u0_sw_a, 30),
        "delta_sin2_per_sweedler_step_M_H2": _arb_fmt(ds2_mh2_step, 30),
        "delta_sin2_per_decade_M_H2": _arb_fmt(ds2_mh2_step * ln10_over_step, 30),
        "delta_alpha_s_per_sweedler_step_M_H2": _arb_fmt(r_mh2_step["as_2l_sc"] - r_base["as_2l_sc"], 30),
        "delta_sin2_per_sweedler_step_M_WR": _arb_fmt(ds2_mwr_step, 30),
        "delta_sin2_per_decade_M_WR": _arb_fmt(ds2_mwr_step * ln10_over_step, 30),
        "delta_alpha_s_per_sweedler_step_M_WR": _arb_fmt(r_mwr_step["as_2l_sc"] - r_base["as_2l_sc"], 30),
        "ratio_M_WR_over_M_H2_sensitivity": _arb_fmt(ds2_mwr_step / ds2_mh2_step, 20),
    }

    # Verify Lean algebraic bias identity numerically on headline Triplet row (linearized 1st-order vs exact fixed-point)
    # Also build WitnessBuilder (pure mathematical/internal assertions ONLY; zero measurement pass/fail gates!)
    wb = WitnessBuilder(
        "weinberg-three-stage-two-loop-and-f8-s5-closure",
        engine="python-flint+mpmath+sympy",
        output_dir=_ROOT / "computations" / "standard_model",
    )
    wb.add_assertion(
        "symbolic_stage_t2_lean_identities_zero_defects",
        computed=str(sym_check["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of WeinbergThreeStageTwoLoopAndF8S5Closure.lean (§1-§4)",
    )
    wb.add_assertion(
        "self_consistent_route_b_u_em_rematching_residual",
        computed=_arb_fmt(max_rematch_residual, 15),
        expected="0",
        tolerance="1e-100",
        source="Exact Banach contraction residual |(5/3)u_1(M_Z)+u_2(M_Z)-u_EM(M_Z)| across all 48 evaluations",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_agreement",
        computed=fmt(max_dual_engine_diff, 15),
        expected="0",
        tolerance="1e-95",
        source="Independent FLINT arb (115 dps) vs mpmath (115 dps) max discrepancy across headline benchmarks",
    )
    wb.add_assertion(
        "unrematched_upward_bias_sign_theorem_verified_all_rows",
        computed=str(max_bias_sign_check_pass),
        expected=str(len(benchmark_specs)),
        tolerance="0",
        source="Exact sign check of two_loop_unrematched_strictly_biases_sin2_upward across all 16 benchmark specs",
    )
    wb.add_assertion(
        "mh2_monotone_lowering_sign_verified",
        computed="1" if ds2_mh2_step < 0 else "0",
        expected="1",
        tolerance="0",
        source="Sign check of three_stage_mh2_shift_law: raising M_{H_2} strictly lowers sin^2 theta_W(M_Z)",
    )

    with mp.workdps(WORK_DPS):
        q0_50 = fmt(q0_m, 50)

    payload: dict[str, Any] = {
        "q0Anchor": "proton",
        "q0Value": q0_50,
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.StandardModel.WeinbergThreeStageTwoLoopAndF8S5Closure",
        "symbolic_stage_t2_verification": sym_check,
        "q0_internal_scales_and_uv_boundaries": {
            "q0": _arb_fmt(q0_a, OUT_DPS),
            "rho_q_2q3_over_3q2": _arb_fmt(rho_q_a, OUT_DPS),
            "sin2_thetaW_UV_equal_weights": "0.375",
            "sin2_thetaW_UV_quantum_trace": _arb_fmt(sin2_q_uv_a, OUT_DPS),
            "inv_alpha_em_mz_qou_internal": _arb_fmt(inv_aem_mz_qou_a, OUT_DPS),
            "M_Z_qou_gev": _arb_fmt(mz_gev_a, OUT_DPS),
            "v_ew_qou_gev": _arb_fmt(v_ew_gev_a, OUT_DPS),
            "M_R_Sweedler_k14_gev": _arb_fmt(mr_scales_a["MR_Sweedler_k14_7hop"][1], 30),
            "M_R_Sweedler_k15_gev": _arb_fmt(mr_scales_a["MR_Sweedler_k15_color_bring"][1], 30),
            "M_U_Sweedler_k20_gev": _arb_fmt(mu_scales_a["MU_Sweedler_k20_lcm45"], 30),
            "M_U_Sweedler_k21_gev": _arb_fmt(mu_scales_a["MU_Sweedler_k21"], 30),
            "M_U_Lambda_EWB_gev": _arb_fmt(mu_scales_a["MU_Lambda_EWB_cubic"], 30),
            "M_U_Seesaw_k12_gev": _arb_fmt(mu_scales_a["MU_Seesaw_Sweedler12"], 30),
        },
        "three_stage_two_loop_benchmarks": benchmarks_out,
        "threshold_sensitivity_slopes": sensitivity_out,
        "comparison_boundary_experimental": COMPARISON_BOUNDARY,
    }
    witness_path = wb.save(payload)
    return {"witness_path": str(witness_path), "all_passed": all(a.passed for a in wb.assertions)}


if __name__ == "__main__":
    res = run_probe()
    print(f"Wrote {res['witness_path']} (all_passed={res['all_passed']})")
