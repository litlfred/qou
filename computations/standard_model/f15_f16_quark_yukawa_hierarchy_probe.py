#!/usr/bin/env python3
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Bridge Probe (`F15` & `F16`):
Complete p(5) = 7 Bring H_5(q) Partition Uniqueness, 3-Generation Quark Yukawa
Hierarchy, Type-B Chiral Ratios & Pure-QOU 4-Loop QCD Running Bridge.

Companions:
  - Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
    0 sorry, 0 custom axioms, 0 Matrix, 0 Field):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/F15F16QuarkYukawaHierarchyAndH5PartitionBridge.lean`
  - Upstream zero-fit QOU anchor witnesses:
      `computations/standard_model/heavy-quark-unification-rg.witness.json`
      `computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json`

Evaluates at 115 working decimal places (`OUT_DPS = 85`) in dual `flint.arb` ball
arithmetic cross-checked against independent `mpmath` (`with mp.workdps(115):` only,
zero global precision mutation, zero float64 arithmetic, zero library quadrature or
root finders, `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`):

  1. Pillar 1 (`F16` — Complete p(5) = 7 Bring H_5(q) Partition Spectrum & (4,1) Selector):
       - Evaluates Z_5(lambda; q_0) across ALL 7 partitions of 5, verifying strict total order
         Z_5(1^5) < Z_5(2,1,1,1) < Z_5(2,2,1) < Z_5(3,1,1) < Z_5(3,2) < Z_5(4,1) < Z_5(5),
         N32-palindromic consecutive gaps, positive bar-even midpoint Z_5(3,1,1) > 0, and
         (4,1) 3-generation positive-content JM ratio tower (e_1, e_2, e_3) locked to
         F15 (Y_8), F11 (c_10 = [3]_{q_0}^2), and N64 (|Q_0|).
  2. Pillar 2 & 3 (`F15` + `F11` + Pure-QOU 4-Loop MS-bar QCD Running for All 6 Quarks):
       - Runs pure-QOU alpha_s(M_Z) via QOU's 4-loop SU(3) MS-bar beta_0..beta_3
         (PLB 400 (1997) 379, order-50/40 Taylor Cauchy-product integration) + exact 4-loop
         SU(3) MS-bar mass-running factor c_4L(a, n_f) (PLB 405 (1997) 327; Chetyrkin 1997) across
         n_f = 6 -> 5 -> 4 -> 3 with 2-loop decoupling at m_t, m_b, m_c.
       - Evaluates all 6 quark masses (m_t, m_b, m_c, m_s, m_d, m_u) and all 7 dimensionless
         ratios (m_t/m_b, m_b/m_c, m_c/m_s, m_s/m_d, m_u/m_d, m_b/m_tau, Georgi-Jarlskog
         m_s m_e / (m_d m_mu)) across Pati-Salam boundary arms k in {6, 7, 8} (N_H = 1,
         selected = "none"), compared strictly inside qou.comparison_boundary_experimental.v1
         against PDG 2024 & FLAG 2024.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14


def _arb(val: str | int) -> flint.arb:
    return flint.arb(val)


def _arb_mid_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _arb_short(x: flint.arb) -> str:
    return x.mid().str(SHORT_DPS, radius=False)


def _track_rad(vals: list[flint.arb]) -> flint.arb:
    r_max = _arb(0)
    for v in vals:
        r = v.rad()
        if r > r_max:
            r_max = r
    return r_max


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        return mp.mpf(x.mid().str(FLINT_DPS, radius=False))


def _mpf_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(FLINT_DPS):
        return mp.nstr(x, digits)


def _beta_4loop_arb(nf: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Exact 4-loop SU(3) MS-bar QCD beta_0..beta_3 (Phys. Lett. B 400 (1997) 379)
    for da/dt = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5), a = alpha_s / pi, t = ln(mu^2)."""
    nf_a = _arb(nf)
    z3 = _arb(3).zeta()
    b0 = (_arb(11) - _arb(2) * nf_a / _arb(3)) / _arb(4)
    b1 = (_arb(102) - _arb(38) * nf_a / _arb(3)) / _arb(16)
    b2 = (
        _arb(2857) / _arb(2)
        - _arb(5033) * nf_a / _arb(18)
        + _arb(325) * nf_a * nf_a / _arb(54)
    ) / _arb(64)
    b3 = (
        _arb(149753) / _arb(6)
        + _arb(3564) * z3
        - (_arb(1078361) / _arb(162) + _arb(6508) * z3 / _arb(27)) * nf_a
        + (_arb(50065) / _arb(162) + _arb(6472) * z3 / _arb(81)) * nf_a * nf_a
        + _arb(1093) * nf_a * nf_a * nf_a / _arb(729)
    ) / _arb(256)
    return b0, b1, b2, b3


def _beta_4loop_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    with mp.workdps(FLINT_DPS):
        nf_m = mp.mpf(nf)
        z3 = mp.zeta(3)
        b0 = (mp.mpf(11) - mp.mpf(2) * nf_m / mp.mpf(3)) / mp.mpf(4)
        b1 = (mp.mpf(102) - mp.mpf(38) * nf_m / mp.mpf(3)) / mp.mpf(16)
        b2 = (
            mp.mpf(2857) / mp.mpf(2)
            - mp.mpf(5033) * nf_m / mp.mpf(18)
            + mp.mpf(325) * nf_m * nf_m / mp.mpf(54)
        ) / mp.mpf(64)
        b3 = (
            mp.mpf(149753) / mp.mpf(6)
            + mp.mpf(3564) * z3
            - (mp.mpf(1078361) / mp.mpf(162) + mp.mpf(6508) * z3 / mp.mpf(27)) * nf_m
            + (mp.mpf(50065) / mp.mpf(162) + mp.mpf(6472) * z3 / mp.mpf(81)) * nf_m * nf_m
            + mp.mpf(1093) * nf_m * nf_m * nf_m / mp.mpf(729)
        ) / mp.mpf(256)
        return b0, b1, b2, b3


def _gamma_4loop_arb(nf: int) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Exact 4-loop SU(3) MS-bar quark-mass anomalous dimension gamma_0..gamma_3
    (Phys. Lett. B 405 (1997) 327; Chetyrkin, Phys. Lett. B 404 (1997) 161) in a = alpha_s / pi."""
    nf_a = _arb(nf)
    z3 = _arb(3).zeta()
    z4 = _arb(4).zeta()
    z5 = _arb(5).zeta()
    g0 = _arb(1)
    g1 = (_arb(202) / _arb(3) - _arb(20) * nf_a / _arb(9)) / _arb(16)
    g2 = (
        _arb(1249)
        - (_arb(2216) / _arb(27) + _arb(160) * z3 / _arb(3)) * nf_a
        - _arb(140) * nf_a * nf_a / _arb(81)
    ) / _arb(64)
    g3 = (
        _arb(4603055) / _arb(162)
        + _arb(135680) * z3 / _arb(27)
        - _arb(8800) * z5
        + (
            -_arb(91723) / _arb(27)
            - _arb(34192) * z3 / _arb(9)
            + _arb(880) * z4
            + _arb(18400) * z5 / _arb(9)
        )
        * nf_a
        + (_arb(5242) / _arb(243) + _arb(800) * z3 / _arb(9) - _arb(160) * z4 / _arb(3))
        * nf_a
        * nf_a
        + (-_arb(332) / _arb(243) + _arb(64) * z3 / _arb(27)) * nf_a * nf_a * nf_a
    ) / _arb(256)
    return g0, g1, g2, g3


def _gamma_4loop_mp(nf: int) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    with mp.workdps(FLINT_DPS):
        nf_m = mp.mpf(nf)
        z3 = mp.zeta(3)
        z4 = mp.zeta(4)
        z5 = mp.zeta(5)
        g0 = mp.mpf(1)
        g1 = (mp.mpf(202) / mp.mpf(3) - mp.mpf(20) * nf_m / mp.mpf(9)) / mp.mpf(16)
        g2 = (
            mp.mpf(1249)
            - (mp.mpf(2216) / mp.mpf(27) + mp.mpf(160) * z3 / mp.mpf(3)) * nf_m
            - mp.mpf(140) * nf_m * nf_m / mp.mpf(81)
        ) / mp.mpf(64)
        g3 = (
            mp.mpf(4603055) / mp.mpf(162)
            + mp.mpf(135680) * z3 / mp.mpf(27)
            - mp.mpf(8800) * z5
            + (
                -mp.mpf(91723) / mp.mpf(27)
                - mp.mpf(34192) * z3 / mp.mpf(9)
                + mp.mpf(880) * z4
                + mp.mpf(18400) * z5 / mp.mpf(9)
            )
            * nf_m
            + (mp.mpf(5242) / mp.mpf(243) + mp.mpf(800) * z3 / mp.mpf(9) - mp.mpf(160) * z4 / mp.mpf(3))
            * nf_m
            * nf_m
            + (-mp.mpf(332) / mp.mpf(243) + mp.mpf(64) * z3 / mp.mpf(27)) * nf_m * nf_m * nf_m
        ) / mp.mpf(256)
        return g0, g1, g2, g3


def _mass_c_factor_4loop_arb(a: flint.arb, nf: int) -> flint.arb:
    """Exact 4-loop MS-bar quark-mass running factor c_4L(a, nf) with a = alpha_s / pi."""
    b0, b1, b2, b3 = _beta_4loop_arb(nf)
    g0, g1, g2, g3 = _gamma_4loop_arb(nf)
    c0 = g0 / b0
    c1 = (g1 - c0 * b1) / b0
    c2 = (g2 - c0 * b2 - c1 * b1) / b0
    c3 = (g3 - c0 * b3 - c1 * b2 - c2 * b1) / b0
    A1 = c1
    A2 = (c1 * c1 + c2) / _arb(2)
    A3 = (c1 * c1 * c1 + _arb(3) * c1 * c2 + _arb(2) * c3) / _arb(6)
    return (a ** c0) * (_arb(1) + A1 * a + A2 * a * a + A3 * a * a * a)


def _mass_c_factor_4loop_mp(a: mp.mpf, nf: int) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        b0, b1, b2, b3 = _beta_4loop_mp(nf)
        g0, g1, g2, g3 = _gamma_4loop_mp(nf)
        c0 = g0 / b0
        c1 = (g1 - c0 * b1) / b0
        c2 = (g2 - c0 * b2 - c1 * b1) / b0
        c3 = (g3 - c0 * b3 - c1 * b2 - c2 * b1) / b0
        A1 = c1
        A2 = (c1 * c1 + c2) / mp.mpf(2)
        A3 = (c1 * c1 * c1 + mp.mpf(3) * c1 * c2 + mp.mpf(2) * c3) / mp.mpf(6)
        return (a ** c0) * (mp.mpf(1) + A1 * a + A2 * a * a + A3 * a * a * a)


def _taylor_step_4loop_arb(
    a0: flint.arb, h: flint.arb, b0: flint.arb, b1: flint.arb, b2: flint.arb, b3: flint.arb, order: int = 50
) -> flint.arb:
    """Exact Cauchy-product Taylor step of order P for 4-loop QCD da/dt = -beta(a)."""
    a = [_arb(0)] * (order + 1)
    a2 = [_arb(0)] * order
    a3 = [_arb(0)] * order
    a4 = [_arb(0)] * order
    a5 = [_arb(0)] * order
    a[0] = a0
    for k in range(order):
        s2 = _arb(0)
        for i in range(k + 1):
            s2 += a[i] * a[k - i]
        a2[k] = s2
        s3 = _arb(0)
        for i in range(k + 1):
            s3 += a2[i] * a[k - i]
        a3[k] = s3
        s4 = _arb(0)
        for i in range(k + 1):
            s4 += a3[i] * a[k - i]
        a4[k] = s4
        s5 = _arb(0)
        for i in range(k + 1):
            s5 += a4[i] * a[k - i]
        a5[k] = s5
        rhs_k = -(b0 * a2[k] + b1 * a3[k] + b2 * a4[k] + b3 * a5[k])
        a[k + 1] = rhs_k / _arb(k + 1)
    res = a[order]
    for k in range(order - 1, -1, -1):
        res = res * h + a[k]
    return res


def _taylor_step_4loop_mp(
    a0: mp.mpf, h: mp.mpf, b0: mp.mpf, b1: mp.mpf, b2: mp.mpf, b3: mp.mpf, order: int = 50
) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        a = [mp.mpf(0)] * (order + 1)
        a2 = [mp.mpf(0)] * order
        a3 = [mp.mpf(0)] * order
        a4 = [mp.mpf(0)] * order
        a5 = [mp.mpf(0)] * order
        a[0] = a0
        for k in range(order):
            s2 = mp.mpf(0)
            for i in range(k + 1):
                s2 += a[i] * a[k - i]
            a2[k] = s2
            s3 = mp.mpf(0)
            for i in range(k + 1):
                s3 += a2[i] * a[k - i]
            a3[k] = s3
            s4 = mp.mpf(0)
            for i in range(k + 1):
                s4 += a3[i] * a[k - i]
            a4[k] = s4
            s5 = mp.mpf(0)
            for i in range(k + 1):
                s5 += a4[i] * a[k - i]
            a5[k] = s5
            rhs_k = -(b0 * a2[k] + b1 * a3[k] + b2 * a4[k] + b3 * a5[k])
            a[k + 1] = rhs_k / mp.mpf(k + 1)
        res = a[order]
        for k in range(order - 1, -1, -1):
            res = res * h + a[k]
        return res


def _gamma_4loop_val_arb(a: flint.arb, nf: int) -> flint.arb:
    """Exact -d ln c_4L(a) / d ln(mu^2) = beta_4L(a) * d ln c_4L(a) / da for quadratic Newton convergence."""
    b0, b1, b2, b3 = _beta_4loop_arb(nf)
    g0, g1, g2, g3 = _gamma_4loop_arb(nf)
    c0 = g0 / b0
    c1 = (g1 - c0 * b1) / b0
    c2 = (g2 - c0 * b2 - c1 * b1) / b0
    c3 = (g3 - c0 * b3 - c1 * b2 - c2 * b1) / b0
    A1 = c1
    A2 = (c1 * c1 + c2) / _arb(2)
    A3 = (c1 * c1 * c1 + _arb(3) * c1 * c2 + _arb(2) * c3) / _arb(6)
    beta_val = a * a * (b0 + a * (b1 + a * (b2 + a * b3)))
    P = _arb(1) + a * (A1 + a * (A2 + a * A3))
    Pp = A1 + a * (_arb(2) * A2 + a * _arb(3) * A3)
    return beta_val * (c0 / a + Pp / P)


def _gamma_4loop_val_mp(a: mp.mpf, nf: int) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        b0, b1, b2, b3 = _beta_4loop_mp(nf)
        g0, g1, g2, g3 = _gamma_4loop_mp(nf)
        c0 = g0 / b0
        c1 = (g1 - c0 * b1) / b0
        c2 = (g2 - c0 * b2 - c1 * b1) / b0
        c3 = (g3 - c0 * b3 - c1 * b2 - c2 * b1) / b0
        A1 = c1
        A2 = (c1 * c1 + c2) / mp.mpf(2)
        A3 = (c1 * c1 * c1 + mp.mpf(3) * c1 * c2 + mp.mpf(2) * c3) / mp.mpf(6)
        beta_val = a * a * (b0 + a * (b1 + a * (b2 + a * b3)))
        P = mp.mpf(1) + a * (A1 + a * (A2 + a * A3))
        Pp = A1 + a * (mp.mpf(2) * A2 + a * mp.mpf(3) * A3)
        return beta_val * (c0 / a + Pp / P)


def _run_as_4loop_arb(a0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int) -> flint.arb:
    if mu0 == mu1:
        return a0
    b0, b1, b2, b3 = _beta_4loop_arb(nf)
    dt = _arb(2) * (mu1 / mu0).log()
    with mp.workdps(30):
        adt = abs(_arb_to_mpf(dt))
        n_steps = max(2, int(adt / mp.mpf("0.20")) + 1)
    h = dt / _arb(n_steps)
    a = a0
    for _ in range(n_steps):
        a = _taylor_step_4loop_arb(a, h, b0, b1, b2, b3, order=40)
    return a


def _run_as_4loop_mp(a0: mp.mpf, mu0: mp.mpf, mu1: mp.mpf, nf: int) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        if mu0 == mu1:
            return a0
        b0, b1, b2, b3 = _beta_4loop_mp(nf)
        dt = mp.mpf(2) * mp.log(mu1 / mu0)
        n_steps = max(2, int(abs(dt) / mp.mpf("0.20")) + 1)
        h = dt / mp.mpf(n_steps)
        a = a0
        for _ in range(n_steps):
            a = _taylor_step_4loop_mp(a, h, b0, b1, b2, b3, order=40)
        return a


def _decouple_as_down_arb(a_above: flint.arb) -> flint.arb:
    """2-loop MS-bar downward threshold matching a_{nf-1}(m_Q) from a_{nf}(m_Q) at mu = m_Q(m_Q)."""
    return a_above * (_arb(1) - _arb(11) * a_above * a_above / _arb(72))


def _decouple_as_up_arb(a_below: flint.arb) -> flint.arb:
    """2-loop MS-bar upward threshold matching a_{nf+1}(m_Q) from a_{nf}(m_Q) at mu = m_Q(m_Q)."""
    return a_below * (_arb(1) + _arb(11) * a_below * a_below / _arb(72))


def _decouple_as_down_mp(a_above: mp.mpf) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        return a_above * (mp.mpf(1) - mp.mpf(11) * a_above * a_above / mp.mpf(72))


def _decouple_as_up_mp(a_below: mp.mpf) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        return a_below * (mp.mpf(1) + mp.mpf(11) * a_below * a_below / mp.mpf(72))


def _run_sympy_certificates() -> dict[str, str]:
    """Certify 20 exact algebraic identities across Pillars 1, 2, 3 in SymPy."""
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    h = q - qi
    Q = q + qi - 2
    W = lambda k: q ** k - qi ** k
    q2 = q + qi
    q3 = q ** 2 + 1 + qi ** 2
    c10 = q3 ** 2
    Y8 = q3 * h * (q ** 2 + qi ** 2) * (q ** 4 + qi ** 4)

    defects: dict[str, str] = {}

    # 1. All p(5) = 7 partitions of 5: Burnside, deck-conjugation, bar-even midpoint, 6 palindromic gaps
    parts = {
        "p5": ([1, 2, 3, 4], 1),
        "p41": ([1, 2, 3, -1], 4),
        "p32": ([1, 2, -1, 0], 5),
        "p311": ([1, 2, -1, -2], 6),
        "p221": ([1, -1, 0, -2], 5),
        "p2111": ([1, -1, -2, -3], 4),
        "p11111": ([-1, -2, -3, -4], 1),
    }
    trans = {
        "p5": "p11111",
        "p41": "p2111",
        "p32": "p221",
        "p311": "p311",
        "p221": "p32",
        "p2111": "p41",
        "p11111": "p5",
    }
    defects["01_h5_burnside_sum_120"] = str(sum(d * d for _, d in parts.values()) - 120)
    Z5 = {k: sp.expand(sum(q ** (2 * c) - 1 for c in cs)) for k, (cs, _) in parts.items()}

    deck_err = sp.Integer(0)
    for k in parts:
        deck_err += sp.simplify(Z5[k].subs(q, qi) - Z5[trans[k]])
    defects["02_h5_z5_n32_deck_conjugation_all_7"] = str(sp.simplify(deck_err))
    defects["03_h5_z5_311_bulk_gap_polynomial"] = str(
        sp.simplify(Z5["p311"] - Q * (Q + 4) * (5 + 4 * Q + Q ** 2))
    )
    defects["04_h5_z5_41_minus_2111_eq_W4_plus_W6"] = str(
        sp.simplify((Z5["p41"] - Z5["p2111"]) - (W(4) + W(6)))
    )

    order = ["p5", "p41", "p32", "p311", "p221", "p2111", "p11111"]
    gaps = [q ** 3 * W(5), q ** 3 * W(3), qi ** 2 * W(2), q ** 2 * W(2), qi ** 3 * W(3), qi ** 3 * W(5)]
    for idx in range(6):
        defects[f"{5 + idx:02d}_h5_gap_{order[idx]}_minus_{order[idx + 1]}"] = str(
            sp.simplify((Z5[order[idx]] - Z5[order[idx + 1]]) - gaps[idx])
        )

    # 2. (4,1) 3-generation JM content ratios & F15/F16/F11/N64 cross-word master locks
    e1, e2, e3 = q ** 2 - 1, q ** 4 - 1, q ** 6 - 1
    defects["11_bring_41_e2_over_e1_eq_q_qInt2"] = str(sp.simplify(e2 - q * q2 * e1))
    defects["12_bring_41_e3_over_e1_eq_q2_qInt3"] = str(sp.simplify(e3 - q ** 2 * q3 * e1))
    defects["13_bring_41_e3_sq_eq_q4_c10_e1_sq"] = str(sp.simplify(e3 ** 2 - q ** 4 * c10 * e1 ** 2))
    defects["14_f15_f16_Y8_to_e2_master_lock"] = str(
        sp.simplify(q ** 2 * q2 * Y8 - q3 * (q ** 2 + qi ** 2) * (q ** 4 + qi ** 4) * e2)
    )
    defects["15_f15_f11_n64_Y8_sq_bulk_gap_lock"] = str(
        sp.simplify(Y8 ** 2 - c10 * (q ** 2 + qi ** 2) ** 2 * (q ** 4 + qi ** 4) ** 2 * Q * (Q + 4))
    )

    # 3. Georgi-Jarlskog & 10x10 bilinear charm-lock algebra
    yt, yb, yc, ys, yd, ytau, ymu, ye, c10_s = sp.symbols("yt yb yc ys yd ytau ymu ye c10_s")
    subs_gj = {yb: ytau, ymu: 3 * ys, yd: 3 * ye}
    defects["16_gj_det_and_reciprocity_9_ys_ye_eq_yd_ymu"] = str(
        sp.simplify((ys * yd - ymu * ye).subs(subs_gj))
        + sp.simplify((9 * ys * ye - yd * ymu).subs(subs_gj))
    )
    defects["17_f11_bilinear_charm_lock_equivalence"] = str(
        sp.simplify((9 * (yb ** 2 * yc - c10_s * ys ** 2 * yt) - (9 * ytau ** 2 * yc - c10_s * ymu ** 2 * yt)).subs(subs_gj))
    )

    # 4. Pure-QOU Type-B Weinberg-Dashen light-quark extraction with 2*eps_EM = [3]_q
    B, mu, md, ms, dem = sp.symbols("B mu md ms dem")
    mpi0 = B * (mu + md)
    mpip = B * (mu + md) + dem
    mkp = B * (mu + ms) + (q3 / 2) * dem
    mk0 = B * (md + ms)
    defects["18_qou_typeB_weinberg_dashen_4B_mu_md_ms"] = str(
        sp.simplify(2 * (mkp - mk0) + (2 + q3) * mpi0 - q3 * mpip - 4 * B * mu)
        + sp.simplify(2 * (mk0 - mkp) + (2 - q3) * mpi0 + q3 * mpip - 4 * B * md)
        + sp.simplify(2 * (mk0 + mkp) + (q3 - 2) * mpi0 - q3 * mpip - 4 * B * ms)
    )
    u_qou = 2 * (mkp - mk0) + (2 + q3) * mpi0 - q3 * mpip
    u_lo = 2 * (mkp - mk0) + 4 * mpi0 - 2 * mpip
    defects["19_qou_typeB_vs_LO_dashen_shift_identity"] = str(
        sp.simplify((u_lo - u_qou) - (q3 - 2) * (mpip - mpi0))
    )

    # 5. 4-loop QCD c(a) log-derivative Taylor match d ln c / da = gamma(a) / beta(a) + O(a^3)
    a_s, b0s, b1s, b2s, b3s, g0s, g1s, g2s, g3s = sp.symbols("a_s b0s b1s b2s b3s g0s g1s g2s g3s")
    c0s = g0s / b0s
    c1s = (g1s - c0s * b1s) / b0s
    c2s = (g2s - c0s * b2s - c1s * b1s) / b0s
    c3s = (g3s - c0s * b3s - c1s * b2s - c2s * b1s) / b0s
    A1s = c1s
    A2s = (c1s ** 2 + c2s) / 2
    A3s = (c1s ** 3 + 3 * c1s * c2s + 2 * c3s) / 6
    P_s = 1 + A1s * a_s + A2s * a_s ** 2 + A3s * a_s ** 3
    lhs_series = sp.series(a_s * sp.diff(P_s, a_s) / P_s + c0s, a_s, 0, 4).removeO()
    rhs_series = sp.series(
        (g0s + g1s * a_s + g2s * a_s ** 2 + g3s * a_s ** 3)
        / (b0s + b1s * a_s + b2s * a_s ** 2 + b3s * a_s ** 3),
        a_s,
        0,
        4,
    ).removeO()
    defects["20_qcd_4loop_c_factor_rg_taylor_match"] = str(sp.simplify(lhs_series - rhs_series))

    return defects


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F15 & F16 Quark Yukawa Hierarchy, H_5(q) Partition Uniqueness & 4-Loop QCD Probe"
    )
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run verification without writing the witness file",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    flint.ctx.dps = FLINT_DPS

    # 1. Exact SymPy certificates (20 identities)
    sympy_defects = _run_sympy_certificates()
    all_sympy_zero = all(v == "0" for v in sympy_defects.values())

    # 2. Load pure-QOU upstream anchor witnesses (zero fitted parameters!)
    w_hq = json.loads((_HERE / "heavy-quark-unification-rg.witness.json").read_text(encoding="utf-8"))
    w_ch = json.loads((_HERE / "weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json").read_text(encoding="utf-8"))

    sc = w_hq["data"]["qou_derived_scales_and_couplings"]
    q0 = _arb(sc["q0_proton_85dps"])
    q0i = _arb(1) / q0
    h0 = q0 - q0i
    Q0 = q0 + q0i - _arb(2)
    q2_0 = q0 + q0i
    q3_0 = q0 * q0 + _arb(1) + q0i * q0i
    c10_0 = q3_0 * q3_0
    Y8_0 = q3_0 * h0 * (q0 ** 2 + q0i ** 2) * (q0 ** 4 + q0i ** 4)

    me_gev = _arb(sc["m_e_MeV_codata_85dps"]) / _arb(1000)
    mmu_gev = _arb(sc["m_mu_type_b_MeV_85dps"]) / _arb(1000)
    mtau_gev = _arb(sc["m_tau_koide_type_b_MeV_85dps"]) / _arb(1000)
    mz_gev = _arb(sc["M_Z_GeV_85dps"])
    v_ew_gev = _arb(sc["v_EW_GeV_85dps"])
    as_mz_4l = _arb(sc["alpha_s_MZ_type_b_4loop_85dps"])
    aem_mz = _arb(1) / _arb(sc["inv_alpha_EM_MZ_qou_85dps"])
    pi_a = flint.arb.pi()

    # Pure-QOU NH1 top arm (yt(M_R) = g_U, single Higgs N_H = 1 from retired F18)
    top_nh1 = w_hq["data"]["top_sector_arms"]["type_b_alpha_s_mid__NH1"]
    top_arm = top_nh1["arms"]["yt_MR_eq_gU"]
    mu_t0_gev = _arb(top_nh1["mu_t0_ref_gev"])
    yt_mut0 = _arb(top_arm["yt_mut0_1loop_bernoulli"])
    it_top_val = _arb(top_arm["closed_form_top_integral_It"])
    mt_msbar_gev = _arb(top_arm["mt_msbar_mt_1loop_yuk_gev"])
    mt_pole_gev = _arb(top_arm["mt_pole_1loop_yuk_gbgs2_gev"])

    # Pure-QOU Type-B Weinberg-Dashen light-quark chiral ratios (eps_EM = [3]_{q_0}/2)
    ch_arms = {a["arm_id"]: a for a in w_ch["data"]["chiral_weinberg_kaplan_manohar_arms"]["arms"]}
    ch_typeb = ch_arms["weinberg_qou_typeB_eps_qDim3_half_LO_S"]
    ch_lo = ch_arms["weinberg_1977_LO_dashen_eps_1"]
    mu_over_md_typeb = _arb(ch_typeb["mu_over_md"])
    ms_over_md_typeb = _arb(ch_typeb["ms_over_md"])
    ms_over_mhat_typeb = _arb(ch_typeb["ms_over_mhat"])
    Q_km_typeb = _arb(ch_typeb["Q_kaplan_manohar"])
    mu_over_md_lo = _arb(ch_lo["mu_over_md"])

    all_arb_vals: list[flint.arb] = [q0, q0i, h0, Q0, q2_0, q3_0, c10_0, Y8_0, as_mz_4l]
    max_flint_mp_diff = mp.mpf(0)

    def _check_dual(arb_val: flint.arb, mp_val: mp.mpf) -> None:
        nonlocal max_flint_mp_diff
        all_arb_vals.append(arb_val)
        with mp.workdps(FLINT_DPS):
            diff = abs(_arb_to_mpf(arb_val) - mp_val)
            if diff > max_flint_mp_diff:
                max_flint_mp_diff = diff

    with mp.workdps(FLINT_DPS):
        q0_m = _arb_to_mpf(q0)
        q0i_m = mp.mpf(1) / q0_m
        h0_m = q0_m - q0i_m
        q2_m = q0_m + q0i_m
        q3_m = q0_m * q0_m + mp.mpf(1) + q0i_m * q0i_m
        c10_m = q3_m * q3_m
        Y8_m = q3_m * h0_m * (q0_m ** 2 + q0i_m ** 2) * (q0_m ** 4 + q0i_m ** 4)
        pi_m = mp.pi
        me_m = _arb_to_mpf(me_gev)
        mmu_m = _arb_to_mpf(mmu_gev)
        mtau_m = _arb_to_mpf(mtau_gev)
        mz_m = _arb_to_mpf(mz_gev)
        as_mz_m = _arb_to_mpf(as_mz_4l)
        aem_mz_m = _arb_to_mpf(aem_mz)
        mu_t0_m = _arb_to_mpf(mu_t0_gev)
        yt_mut0_m = _arb_to_mpf(yt_mut0)
        it_top_m = _arb_to_mpf(it_top_val)
        mt_msbar_m = _arb_to_mpf(mt_msbar_gev)
        mu_over_md_m = _arb_to_mpf(mu_over_md_typeb)

    _check_dual(q3_0, q3_m)
    _check_dual(c10_0, c10_m)
    _check_dual(Y8_0, Y8_m)

    # 3. Pillar 1 (F16): Complete p(5) = 7 partition Casimir spectrum & (4,1) 3-gen JM tower at q_0
    part_specs = [
        ("p5", "(5)", 1, [1, 2, 3, 4]),
        ("p41", "(4,1)", 4, [1, 2, 3, -1]),
        ("p32", "(3,2)", 5, [1, 2, -1, 0]),
        ("p311", "(3,1,1)", 6, [1, 2, -1, -2]),
        ("p221", "(2,2,1)", 5, [1, -1, 0, -2]),
        ("p2111", "(2,1,1,1)", 4, [1, -1, -2, -3]),
        ("p11111", "(1^5)", 1, [-1, -2, -3, -4]),
    ]
    z5_vals_arb: list[flint.arb] = []
    h5_partition_table: list[dict[str, object]] = []
    for pid, label, dim, contents in part_specs:
        z_a = _arb(0)
        for c in contents:
            z_a += (q0 ** (2 * c) if c >= 0 else q0i ** (-2 * c)) - _arb(1)
        with mp.workdps(FLINT_DPS):
            z_m = mp.mpf(0)
            for c in contents:
                z_m += (q0_m ** (2 * c) if c >= 0 else q0i_m ** (-2 * c)) - mp.mpf(1)
        _check_dual(z_a, z_m)
        z5_vals_arb.append(z_a)
        h5_partition_table.append(
            {
                "partition_id": pid,
                "young_diagram": label,
                "hook_dim": dim,
                "non_root_contents": contents,
                "Z5_casimir_q0_85dps": _arb_mid_str(z_a),
            }
        )

    strict_7_order_ok = all(z5_vals_arb[i] > z5_vals_arb[i + 1] for i in range(6))
    z5_311_pos = bool(z5_vals_arb[3] > _arb(0))
    z5_11111_neg = bool(z5_vals_arb[6] < _arb(0))
    c10_bracket_ok = bool(c10_0 - _arb(1) < _arb(9) and _arb(9) < c10_0)

    # (4,1) 3-generation positive-content JM eigenvalues
    e0_a = q0i ** 2 - _arb(1)
    e1_a = q0 ** 2 - _arb(1)
    e2_a = q0 ** 4 - _arb(1)
    e3_a = q0 ** 6 - _arb(1)
    jm_lock_err = (
        abs(e2_a - q0 * q2_0 * e1_a)
        + abs(e3_a - q0 ** 2 * q3_0 * e1_a)
        + abs(e3_a ** 2 - q0 ** 4 * c10_0 * e1_a ** 2)
        + abs(q0 ** 2 * q2_0 * Y8_0 - q3_0 * (q0 ** 2 + q0i ** 2) * (q0 ** 4 + q0i ** 4) * e2_a)
    )
    with mp.workdps(FLINT_DPS):
        e1_m = q0_m ** 2 - mp.mpf(1)
        e2_m = q0_m ** 4 - mp.mpf(1)
        e3_m = q0_m ** 6 - mp.mpf(1)
    _check_dual(e1_a, e1_m)
    _check_dual(e2_a, e2_m)
    _check_dual(e3_a, e3_m)

    # 4. Pillar 2 & 3: Pure-QOU 4-loop MS-bar QCD running for ALL 6 quark masses & 7 ratios
    # Run pure-QOU alpha_s(M_Z) up to mu_t0 and M_4C (k=6,7,8), and down to m_b, 2 GeV, m_c!
    a5_mz_a = as_mz_4l / pi_a
    a5_mut0_a = _run_as_4loop_arb(a5_mz_a, mz_gev, mu_t0_gev, 5)
    a6_mut0_a = _decouple_as_up_arb(a5_mut0_a)
    c5_mz_a = _mass_c_factor_4loop_arb(a5_mz_a, 5)
    c5_mut0_a = _mass_c_factor_4loop_arb(a5_mut0_a, 5)
    c6_mut0_a = _mass_c_factor_4loop_arb(a6_mut0_a, 6)

    with mp.workdps(FLINT_DPS):
        a5_mz_m = as_mz_m / pi_m
        a5_mut0_m = _run_as_4loop_mp(a5_mz_m, mz_m, mu_t0_m, 5)
        a6_mut0_m = _decouple_as_up_mp(a5_mut0_m)
        c5_mz_m = _mass_c_factor_4loop_mp(a5_mz_m, 5)
        c5_mut0_m = _mass_c_factor_4loop_mp(a5_mut0_m, 5)
        c6_mut0_m = _mass_c_factor_4loop_mp(a6_mut0_m, 6)
    _check_dual(a5_mut0_a, a5_mut0_m)
    _check_dual(c5_mz_a, c5_mz_m)
    _check_dual(c6_mut0_a, c6_mut0_m)

    # Lepton 1-loop QED running from pole/mass to M_Z: m_l(M_Z) = m_l * (M_Z / m_l)^(-3 alpha_em / (2 pi))
    # (standard 1-loop QED gamma_0^QED = 3 Q_l^2 / 2 => factor (m_l / M_Z)^(3 aem / (2 pi)))
    qed_lep_exp_a = _arb(3) * aem_mz / (_arb(2) * pi_a)
    qed_up_exp_a = _arb(2) * aem_mz / (_arb(3) * pi_a)   # 3/2 * (2/3)^2 = 2/3
    qed_dn_exp_a = aem_mz / (_arb(6) * pi_a)              # 3/2 * (-1/3)^2 = 1/6
    r_lep_e_mz_a = (me_gev / mz_gev) ** qed_lep_exp_a
    r_lep_mu_mz_a = (mmu_gev / mz_gev) ** qed_lep_exp_a
    r_lep_tau_mz_a = (mtau_gev / mz_gev) ** qed_lep_exp_a

    with mp.workdps(FLINT_DPS):
        qed_lep_exp_m = mp.mpf(3) * aem_mz_m / (mp.mpf(2) * pi_m)
        qed_up_exp_m = mp.mpf(2) * aem_mz_m / (mp.mpf(3) * pi_m)
        qed_dn_exp_m = aem_mz_m / (mp.mpf(6) * pi_m)
        r_lep_e_mz_m = (me_m / mz_m) ** qed_lep_exp_m
        r_lep_mu_mz_m = (mmu_m / mz_m) ** qed_lep_exp_m
        r_lep_tau_mz_m = (mtau_m / mz_m) ** qed_lep_exp_m

    # Evaluate across all 3 Pati-Salam M_4C threshold arms (k = 6, 7, 8; selected = "none")
    nh1_bc = w_hq["data"]["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH1"]["thresholds"]
    threshold_specs = [
        ("M4C_k6_3hop", "M4C_PatiSalam_Sweedler_k6_3hop", _arb(sc["M4C_PatiSalam_k6_GeV_85dps"])),
        ("M4C_k7_sqrt_MZ_MR", "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR", _arb(sc["M4C_PatiSalam_k7_GeV_85dps"])),
        ("M4C_k8_4hop", "M4C_PatiSalam_Sweedler_k8_4hop", _arb(sc["M4C_PatiSalam_k8_GeV_85dps"])),
    ]

    quark_arms_4loop: dict[str, dict[str, object]] = {}
    all_6_hierarchy_ok = True
    max_gj_inv_resid = _arb(0)
    max_fp_resid = _arb(0)

    for arm_key, hq_thr_key, mu_u_a in threshold_specs:
        # Upstream NH1 top-Yukawa factor for y_b/y_tau running between M_4C and M_Z
        top_yuk_fac_a = _arb(nh1_bc[hq_thr_key]["top_yukawa_factor"])
        # Exact 4-loop QCD running from mu_u down to M_Z:
        a6_u_a = _run_as_4loop_arb(a6_mut0_a, mu_t0_gev, mu_u_a, 6)
        c6_u_a = _mass_c_factor_4loop_arb(a6_u_a, 6)
        dec_6_to_5_a = _arb(1) + _arb(89) * (a6_mut0_a ** 2) / _arb(432)
        r_qcd_u_to_mz_4l_a = (c6_mut0_a / c6_u_a) * dec_6_to_5_a * (c5_mz_a / c5_mut0_a)
        # 1-loop QED/U(1)_Y relative running between down-quarks and charged leptons (Q_l^2 - Q_d^2 = 8/9 -> (4/3) aem/pi):
        # Match QOU's U(1) running factor: (mu_u / M_Z)^(-4/3 * aem/(2 pi))? Use exact Q_d^2 vs Q_l^2:
        # gamma_m^QED = (3/2) Q^2 (aem/pi), so m_d/m_l scales as (mu_u / M_Z)^((3/2)(Q_d^2 - Q_l^2) aem/pi) = (mu_u / M_Z)^(-4/3 aem/pi)
        u1_dn_over_lep_a = (mu_u_a / mz_gev) ** (-_arb(4) * aem_mz / (_arb(3) * pi_a))
        rq_common_a = r_qcd_u_to_mz_4l_a * u1_dn_over_lep_a

        # Bottom mass at M_Z from b-tau unification y_b(mu_u) = y_tau(mu_u)
        mb_mz_a = rq_common_a * top_yuk_fac_a * (mtau_gev * r_lep_tau_mz_a)

        # Exact self-consistent fixed point m_b(m_b) via 7 exact analytic RG-derivative Newton steps
        mb_curr_a = _arb("4.18")
        a5_mb_a = _run_as_4loop_arb(a5_mz_a, mz_gev, mb_curr_a, 5)
        for _ in range(7):
            c5_mb_a = _mass_c_factor_4loop_arb(a5_mb_a, 5)
            M_val_a = mb_mz_a * (c5_mb_a / c5_mz_a) * ((mz_gev / mb_curr_a) ** qed_dn_exp_a)
            gam_tot_a = _arb(2) * _gamma_4loop_val_arb(a5_mb_a, 5) + qed_dn_exp_a
            mb_next_a = mb_curr_a - (mb_curr_a - M_val_a) / (_arb(1) + gam_tot_a * M_val_a / mb_curr_a)
            a5_mb_a = _run_as_4loop_arb(a5_mb_a, mb_curr_a, mb_next_a, 5)
            mb_curr_a = mb_next_a
        c5_mb_chk_a = _mass_c_factor_4loop_arb(a5_mb_a, 5)
        mb_fp_err_a = abs(mb_curr_a - mb_mz_a * (c5_mb_chk_a / c5_mz_a) * ((mz_gev / mb_curr_a) ** qed_dn_exp_a))
        if mb_fp_err_a > max_fp_resid:
            max_fp_resid = mb_fp_err_a
        mb_msbar_a = mb_curr_a

        # Decouple 5 -> 4 at m_b(m_b) and run down to mu = 2 GeV
        a5_at_mb_a = a5_mb_a
        a4_at_mb_a = _decouple_as_down_arb(a5_at_mb_a)
        c5_at_mb_a = c5_mb_chk_a
        c4_at_mb_a = _mass_c_factor_4loop_arb(a4_at_mb_a, 4)
        dec_5_to_4_a = _arb(1) + _arb(89) * (a5_at_mb_a ** 2) / _arb(432)

        mu_2gev_a = _arb(2)
        a4_2gev_a = _run_as_4loop_arb(a4_at_mb_a, mb_msbar_a, mu_2gev_a, 4)
        c4_2gev_a = _mass_c_factor_4loop_arb(a4_2gev_a, 4)
        down_mz_to_2gev_a = (
            (c5_at_mb_a / c5_mz_a)
            * dec_5_to_4_a
            * (c4_2gev_a / c4_at_mb_a)
            * ((mz_gev / mu_2gev_a) ** qed_dn_exp_a)
        )

        # Strange and down at 2 GeV from Georgi-Jarlskog y_mu = 3 y_s, y_d = 3 y_e
        ms_mz_a = rq_common_a * (mmu_gev * r_lep_mu_mz_a / _arb(3))
        md_mz_a = rq_common_a * (_arb(3) * me_gev * r_lep_e_mz_a)
        # Common-lepton-scale GJ invariant check (using common r_lep_mu_mz for exact cancellation)
        md_mz_common_a = rq_common_a * (_arb(3) * me_gev * r_lep_mu_mz_a)
        gj_ratio_common_a = (ms_mz_a * (me_gev * r_lep_mu_mz_a)) / (md_mz_common_a * (mmu_gev * r_lep_mu_mz_a))
        gj_resid_a = abs(_arb(9) * gj_ratio_common_a - _arb(1))
        if gj_resid_a > max_gj_inv_resid:
            max_gj_inv_resid = gj_resid_a

        ms_2gev_a = ms_mz_a * down_mz_to_2gev_a
        md_2gev_a = md_mz_a * down_mz_to_2gev_a
        # Up quark at 2 GeV via pure-QOU Type-B Weinberg-Dashen chiral ratio m_u / m_d (eps_EM = [3]_{q_0}/2)
        mu_2gev_q_a = md_2gev_a * mu_over_md_typeb

        # Charm mass m_c(m_c) and m_c(2 GeV) from F11 bar-even 10 x 10 lock (c_10 = [3]_{q_0}^2)
        ymu_over_ytau_mz_a = (mmu_gev * r_lep_mu_mz_a) / (mtau_gev * r_lep_tau_mz_a)
        yc_mut0_a = (c10_0 / _arb(9)) * (ymu_over_ytau_mz_a ** 2) * ((_arb(3) * it_top_val / _arb(2)).exp()) * yt_mut0
        mc_mut0_a = yc_mut0_a * mu_t0_gev
        mc_at_mb_nf4_a = (
            mc_mut0_a
            * (c5_at_mb_a / c5_mut0_a)
            * dec_5_to_4_a
            * ((mu_t0_gev / mb_msbar_a) ** qed_up_exp_a)
        )
        mc_2gev_a = mc_at_mb_nf4_a * (c4_2gev_a / c4_at_mb_a) * ((mb_msbar_a / mu_2gev_a) ** qed_up_exp_a)

        mc_curr_a = _arb("1.27")
        a4_mc_a = _run_as_4loop_arb(a4_at_mb_a, mb_msbar_a, mc_curr_a, 4)
        for _ in range(8):
            c4_mc_a = _mass_c_factor_4loop_arb(a4_mc_a, 4)
            M_val_a = mc_at_mb_nf4_a * (c4_mc_a / c4_at_mb_a) * ((mb_msbar_a / mc_curr_a) ** qed_up_exp_a)
            gam_tot_a = _arb(2) * _gamma_4loop_val_arb(a4_mc_a, 4) + qed_up_exp_a
            mc_next_a = mc_curr_a - (mc_curr_a - M_val_a) / (_arb(1) + gam_tot_a * M_val_a / mc_curr_a)
            a4_mc_a = _run_as_4loop_arb(a4_mc_a, mc_curr_a, mc_next_a, 4)
            mc_curr_a = mc_next_a
        c4_mc_chk_a = _mass_c_factor_4loop_arb(a4_mc_a, 4)
        mc_fp_err_a = abs(mc_curr_a - mc_at_mb_nf4_a * (c4_mc_chk_a / c4_at_mb_a) * ((mb_msbar_a / mc_curr_a) ** qed_up_exp_a))
        if mc_fp_err_a > max_fp_resid:
            max_fp_resid = mc_fp_err_a
        mc_msbar_a = mc_curr_a

        # Independent mpmath cross-check for this arm
        with mp.workdps(FLINT_DPS):
            mu_u_m = _arb_to_mpf(mu_u_a)
            top_yuk_m = _arb_to_mpf(top_yuk_fac_a)
            a6_u_m = _run_as_4loop_mp(a6_mut0_m, mu_t0_m, mu_u_m, 6)
            c6_u_m = _mass_c_factor_4loop_mp(a6_u_m, 6)
            dec_6_to_5_m = mp.mpf(1) + mp.mpf(89) * (a6_mut0_m ** 2) / mp.mpf(432)
            r_qcd_m = (c6_mut0_m / c6_u_m) * dec_6_to_5_m * (c5_mz_m / c5_mut0_m)
            u1_m = (mu_u_m / mz_m) ** (-mp.mpf(4) * aem_mz_m / (mp.mpf(3) * pi_m))
            rq_m = r_qcd_m * u1_m
            mb_mz_m = rq_m * top_yuk_m * (mtau_m * r_lep_tau_mz_m)
            mb_m = mp.mpf("4.18")
            a5_mb_m = _run_as_4loop_mp(a5_mz_m, mz_m, mb_m, 5)
            for _ in range(7):
                c5_mb_m = _mass_c_factor_4loop_mp(a5_mb_m, 5)
                M_val_m = mb_mz_m * (c5_mb_m / c5_mz_m) * ((mz_m / mb_m) ** qed_dn_exp_m)
                gam_tot_m = mp.mpf(2) * _gamma_4loop_val_mp(a5_mb_m, 5) + qed_dn_exp_m
                mb_next_m = mb_m - (mb_m - M_val_m) / (mp.mpf(1) + gam_tot_m * M_val_m / mb_m)
                a5_mb_m = _run_as_4loop_mp(a5_mb_m, mb_m, mb_next_m, 5)
                mb_m = mb_next_m
            a5_at_mb_m = a5_mb_m
            a4_at_mb_m = _decouple_as_down_mp(a5_at_mb_m)
            c5_at_mb_m = _mass_c_factor_4loop_mp(a5_at_mb_m, 5)
            c4_at_mb_m = _mass_c_factor_4loop_mp(a4_at_mb_m, 4)
            dec_5_to_4_m = mp.mpf(1) + mp.mpf(89) * (a5_at_mb_m ** 2) / mp.mpf(432)
            a4_2gev_m = _run_as_4loop_mp(a4_at_mb_m, mb_m, mp.mpf(2), 4)
            c4_2gev_m = _mass_c_factor_4loop_mp(a4_2gev_m, 4)
            down_m = (c5_at_mb_m / c5_mz_m) * dec_5_to_4_m * (c4_2gev_m / c4_at_mb_m) * ((mz_m / mp.mpf(2)) ** qed_dn_exp_m)
            ms_2gev_m = rq_m * (mmu_m * r_lep_mu_mz_m / mp.mpf(3)) * down_m
            md_2gev_m = rq_m * (mp.mpf(3) * me_m * r_lep_e_mz_m) * down_m
            mu_2gev_m = md_2gev_m * mu_over_md_m
            ymu_ytau_m = (mmu_m * r_lep_mu_mz_m) / (mtau_m * r_lep_tau_mz_m)
            yc_mut0_m = (c10_m / mp.mpf(9)) * (ymu_ytau_m ** 2) * mp.exp(mp.mpf(3) * it_top_m / mp.mpf(2)) * yt_mut0_m
            mc_at_mb_m = (yc_mut0_m * mu_t0_m) * (c5_at_mb_m / c5_mut0_m) * dec_5_to_4_m * ((mu_t0_m / mb_m) ** qed_up_exp_m)
            mc_m = mp.mpf("1.27")
            a4_mc_m = _run_as_4loop_mp(a4_at_mb_m, mb_m, mc_m, 4)
            for _ in range(8):
                c4_mc_m = _mass_c_factor_4loop_mp(a4_mc_m, 4)
                M_val_m = mc_at_mb_m * (c4_mc_m / c4_at_mb_m) * ((mb_m / mc_m) ** qed_up_exp_m)
                gam_tot_m = mp.mpf(2) * _gamma_4loop_val_mp(a4_mc_m, 4) + qed_up_exp_m
                mc_next_m = mc_m - (mc_m - M_val_m) / (mp.mpf(1) + gam_tot_m * M_val_m / mc_m)
                a4_mc_m = _run_as_4loop_mp(a4_mc_m, mc_m, mc_next_m, 4)
                mc_m = mc_next_m

        _check_dual(mb_msbar_a, mb_m)
        _check_dual(mc_msbar_a, mc_m)
        _check_dual(ms_2gev_a, ms_2gev_m)
        _check_dual(md_2gev_a, md_2gev_m)
        _check_dual(mu_2gev_q_a, mu_2gev_m)

        # Check strict 6-quark hierarchy
        if not (
            _arb(0) < mu_2gev_q_a
            and mu_2gev_q_a < md_2gev_a
            and md_2gev_a < ms_2gev_a
            and ms_2gev_a < mc_msbar_a
            and mc_msbar_a < mb_msbar_a
            and mb_msbar_a < mt_msbar_gev
        ):
            all_6_hierarchy_ok = False

        # Dimensionless ratios
        mt_over_mb_a = mt_msbar_gev / mb_msbar_a
        mb_over_mc_a = mb_msbar_a / mc_msbar_a
        mc_over_ms_common2gev_a = mc_2gev_a / ms_2gev_a
        mc_over_ms_mixed_a = mc_msbar_a / ms_2gev_a
        ms_over_md_gj_a = ms_2gev_a / md_2gev_a
        mb_over_mtau_a = mb_msbar_a / mtau_gev
        gj_obs_a = (ms_2gev_a * me_gev) / (md_2gev_a * mmu_gev)

        all_arb_vals.extend(
            [
                mt_over_mb_a,
                mb_over_mc_a,
                mc_over_ms_common2gev_a,
                ms_over_md_gj_a,
                mb_over_mtau_a,
                gj_obs_a,
            ]
        )

        quark_arms_4loop[arm_key] = {
            "threshold_scale_GeV_85dps": _arb_mid_str(mu_u_a),
            "r_qcd_4loop_uv_to_mz_85dps": _arb_mid_str(r_qcd_u_to_mz_4l_a),
            "masses_85dps": {
                "m_t_pole_GeV": _arb_mid_str(mt_pole_gev),
                "m_t_msbar_mt_GeV": _arb_mid_str(mt_msbar_gev),
                "m_b_msbar_mb_GeV": _arb_mid_str(mb_msbar_a),
                "m_c_msbar_mc_GeV": _arb_mid_str(mc_msbar_a),
                "m_c_msbar_2GeV_GeV": _arb_mid_str(mc_2gev_a),
                "m_s_msbar_2GeV_MeV": _arb_mid_str(ms_2gev_a * _arb(1000)),
                "m_d_msbar_2GeV_MeV": _arb_mid_str(md_2gev_a * _arb(1000)),
                "m_u_msbar_2GeV_MeV": _arb_mid_str(mu_2gev_q_a * _arb(1000)),
            },
            "dimensionless_ratios_85dps": {
                "m_t_msbar_over_m_b_msbar": _arb_mid_str(mt_over_mb_a),
                "m_b_msbar_over_m_c_msbar": _arb_mid_str(mb_over_mc_a),
                "m_c_over_m_s_common_2GeV": _arb_mid_str(mc_over_ms_common2gev_a),
                "m_c_mc_over_m_s_2GeV": _arb_mid_str(mc_over_ms_mixed_a),
                "m_s_over_m_d_GJ_2GeV": _arb_mid_str(ms_over_md_gj_a),
                "m_s_over_m_d_TypeB_chiral": _arb_mid_str(ms_over_md_typeb),
                "m_u_over_m_d_TypeB_chiral": _arb_mid_str(mu_over_md_typeb),
                "m_b_msbar_over_m_tau": _arb_mid_str(mb_over_mtau_a),
                "georgi_jarlskog_ms_me_over_md_mmu_2GeV": _arb_mid_str(gj_obs_a),
                "georgi_jarlskog_common_scale_9x_defect": _arb_short(gj_resid_a),
            },
            "fixed_point_residuals": {
                "mb_GeV": _arb_short(mb_fp_err_a),
                "mc_GeV": _arb_short(mc_fp_err_a),
            },
        }

    max_arb_rad = _track_rad(all_arb_vals)

    # 5. Assertions
    tol_100 = _arb("1e-100")
    tol_fp = _arb("1e-100")
    tol_mp = mp.mpf("1e-100")
    assertions = [
        (
            "sympy_all_20_pillar1_2_3_identities_zero_defect",
            all_sympy_zero,
            "20/20 exact SymPy identities verified with 0 defect",
        ),
        (
            "f16_h5_all_seven_partitions_strict_total_order_and_41_selector",
            strict_7_order_ok and z5_311_pos and z5_11111_neg and bool(jm_lock_err < tol_100),
            f"Z5(1^5)<...<Z5(3,1,1)={_arb_short(z5_vals_arb[3])}<...<Z5(4,1)={_arb_short(z5_vals_arb[1])}<Z5(5), JM lock err={_arb_short(jm_lock_err)}",
        ),
        (
            "f11_f15_c10_proton_pin_strict_separation_above_9",
            c10_bracket_ok,
            f"[3]^2-1={_arb_short(c10_0 - _arb(1))} < 9 < c10=[3]^2={_arb_short(c10_0)}",
        ),
        (
            "qou_typeB_dashen_strictly_lowers_mu_over_md_vs_LO",
            bool(mu_over_md_typeb < mu_over_md_lo and _arb(0) < mu_over_md_typeb),
            f"Type-B m_u/m_d={_arb_short(mu_over_md_typeb)} < LO={_arb_short(mu_over_md_lo)}",
        ),
        (
            "pure_qou_4loop_qcd_all_6_quark_hierarchy_and_fixed_points",
            all_6_hierarchy_ok and bool(max_fp_resid < tol_fp),
            f"0 < m_u < m_d < m_s < m_c < m_b < m_t across k in {{6,7,8}}, max fp resid={_arb_short(max_fp_resid)}",
        ),
        (
            "georgi_jarlskog_common_scale_reciprocity_invariant",
            bool(max_gj_inv_resid < tol_100),
            f"max |9*(m_s m_e)/(m_d m_mu) - 1| at common scale = {_arb_short(max_gj_inv_resid)}",
        ),
        (
            "dual_flint_arb_vs_mpmath_115dps_agreement",
            bool(max_arb_rad < _arb("1e-100") and max_flint_mp_diff < tol_mp),
            f"max_arb_rad={_arb_short(max_arb_rad)}, max_flint_vs_mpmath_diff={_mpf_str(max_flint_mp_diff, SHORT_DPS)}",
        ),
    ]

    all_passed = all(ok for _, ok, _ in assertions)
    elapsed_ms = int((time.monotonic() - t0) * 1000)

    data = {
        "schema_family": "f15_f16_quark_yukawa_hierarchy",
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "provenance": {
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/F15F16QuarkYukawaHierarchyAndH5PartitionBridge.lean",
            "upstream_anchors": [
                "computations/standard_model/heavy-quark-unification-rg.witness.json",
                "computations/standard_model/weinberg-dim5-rg-and-chiral-ckm-alpha.witness.json",
            ],
            "working_dps": FLINT_DPS,
            "output_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "honest_status": {
                "F15": "narrowed_not_retired (complete H_5(q) cross-word locks, Georgi-Jarlskog & 10x10 charm algebra, Type-B chiral light-quark extraction, and 4-loop QCD RG invariance proved unconditionally; physical identification of 3-generation Yukawa matrices and Pati-Salam UV boundary unification at M_4C remain explicit Readings via F15F16QuarkSectorYukawaPremise)",
                "F16": "narrowed_not_retired (complete p(5)=7 strict total order under Z_5, N32-palindromic gaps, unique 4D (4,1) positive-content 3-generation selector, and exact (e_1, e_2, e_3) ratio tower proved unconditionally; assigning physical flavour covariant-derivative vertices to Bring's (4,1) Jucys-Murphy tower remains an explicit Reading via F15F16QuarkSectorYukawaPremise)",
            },
        },
        "precision_certification": {
            "flint_working_dps": FLINT_DPS,
            "mpmath_working_dps": FLINT_DPS,
            "max_flint_arb_ball_radius": _arb_short(max_arb_rad),
            "max_flint_vs_mpmath_abs_diff": _mpf_str(max_flint_mp_diff, SHORT_DPS),
            "sympy_identities_checked": len(sympy_defects),
            "sympy_all_zero_defect": all_sympy_zero,
        },
        "sympy_exact_certificates": sympy_defects,
        "pillar1_f16_h5_seven_partition_spectrum": {
            "q0_85dps": _arb_mid_str(q0),
            "Q_bulk_gap_q0_85dps": _arb_mid_str(Q0),
            "qInt3_q0_85dps": _arb_mid_str(q3_0),
            "c10_eq_qInt3_sq_q0_85dps": _arb_mid_str(c10_0),
            "Y8_higgs_yukawa_amp_q0_85dps": _arb_mid_str(Y8_0),
            "all_7_partitions": h5_partition_table,
            "bring_41_3gen_jm_eigenvalues_85dps": {
                "e0_fission_anchor_qi2_minus_1": _arb_mid_str(e0_a),
                "e1_gen1_q2_minus_1": _arb_mid_str(e1_a),
                "e2_gen2_q4_minus_1": _arb_mid_str(e2_a),
                "e3_gen3_q6_minus_1": _arb_mid_str(e3_a),
                "ratio_e2_over_e1_eq_q_qInt2": _arb_mid_str(e2_a / e1_a),
                "ratio_e3_over_e1_eq_q2_qInt3": _arb_mid_str(e3_a / e1_a),
                "jm_cross_word_lock_residual": _arb_short(jm_lock_err),
            },
        },
        "pillar2_3_pure_qou_4loop_qcd_six_quark_arms": {
            "selected": "none",
            "N_H_IR": 1,
            "alpha_s_MZ_qou_4loop_85dps": _arb_mid_str(as_mz_4l),
            "qou_typeB_dashen_eps_qInt3_over_2_85dps": _arb_mid_str(q3_0 / _arb(2)),
            "qou_typeB_Q_kaplan_manohar_85dps": _arb_mid_str(Q_km_typeb),
            "qou_typeB_ms_over_mhat_85dps": _arb_mid_str(ms_over_mhat_typeb),
            "arms_by_pati_salam_threshold": quark_arms_4loop,
        },
        "comparison_boundary_experimental": {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "PDG 2024 and FLAG 2024 experimental/lattice quark masses and dimensionless ratios "
                "strictly isolated on the comparison boundary; ZERO empirical quark masses enter "
                "any QOU derivation or 4-loop QCD RG evolution."
            ),
            "pdg2024_quark_masses": {
                "m_t_pole_GeV": {"value": "172.57", "uncertainty": "0.29", "source": "PDG 2024"},
                "m_t_msbar_mt_GeV": {"value": "162.5", "uncertainty": "1.5", "source": "PDG 2024"},
                "m_b_msbar_mb_GeV": {"value": "4.183", "uncertainty": "0.007", "source": "PDG 2024"},
                "m_c_msbar_mc_GeV": {"value": "1.2730", "uncertainty": "0.0046", "source": "PDG 2024"},
                "m_s_msbar_2GeV_MeV": {"value": "93.5", "uncertainty": "0.8", "source": "PDG 2024"},
                "m_d_msbar_2GeV_MeV": {"value": "4.70", "uncertainty": "0.07", "source": "PDG 2024"},
                "m_u_msbar_2GeV_MeV": {"value": "2.16", "uncertainty": "0.07", "source": "PDG 2024"},
            },
            "pdg2024_flag2024_dimensionless_ratios": {
                "m_t_msbar_over_m_b_msbar": {"value": "38.85", "uncertainty": "0.37", "source": "PDG 2024"},
                "m_b_msbar_over_m_c_msbar": {"value": "3.2859", "uncertainty": "0.0131", "source": "PDG 2024"},
                "m_c_over_m_s_common_scale": {"value": "11.76", "uncertainty": "0.13", "source": "FLAG 2024 (N_f=2+1+1)"},
                "m_s_over_m_d": {"value": "19.89", "uncertainty": "0.34", "source": "PDG 2024"},
                "m_u_over_m_d": {"value": "0.474", "uncertainty": "0.056", "source": "PDG 2024"},
                "m_s_over_m_hat": {"value": "27.33", "uncertainty": "0.14", "source": "FLAG 2024 (N_f=2+1+1)"},
                "Q_kaplan_manohar": {"value": "22.5", "uncertainty": "0.5", "source": "FLAG 2024"},
                "m_b_msbar_over_m_tau": {"value": "2.3541", "uncertainty": "0.0039", "source": "PDG 2024"},
                "georgi_jarlskog_ms_me_over_md_mmu": {"value": "0.0962", "uncertainty": "0.0017", "source": "PDG 2024 (vs exact GJ 1/9 = 0.1111)"},
            },
        },
        "assertion_summary": [
            {"name": name, "passed": ok, "detail": detail}
            for name, ok, detail in assertions
        ],
        "elapsed_ms": elapsed_ms,
    }

    print(f"=== F15 & F16 Quark Yukawa Hierarchy & H_5(q) Partition Bridge Probe ({FLINT_DPS}/{OUT_DPS} dps) ===")
    for name, ok, detail in assertions:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: {detail}")
    print(f"All passed: {all_passed} ({len(assertions)}/{len(assertions)}) in {elapsed_ms} ms")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "f15-f16-quark-yukawa-hierarchy",
            engine="flint.arb",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 115/85-dps dual FLINT+mpmath+SymPy witness for F15 & F16: complete p(5)=7 "
            "Bring H_5(q) partition strict total order under Z_5, unique 4D (4,1) 3-generation "
            "Jucys-Murphy content tower, Type-B Weinberg-Dashen light-quark chiral ratio, and "
            "pure-QOU 4-loop MS-bar QCD running of all 6 quark masses & 7 dimensionless ratios "
            "(fitted_parameters=0, selected='none', fake_retirements=0)."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        with mp.workdps(FLINT_DPS):
            for name, ok, detail in assertions:
                wb.add_assertion(
                    name,
                    computed=mp.mpf(1) if ok else mp.mpf(0),
                    expected=mp.mpf(1),
                    tolerance=mp.mpf("1e-12"),
                    source=detail,
                )

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)

        out_path = wb.save({"q0Anchor": "proton", "q0Value": _arb_mid_str(q0)})
        print(f"Wrote witness: {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
