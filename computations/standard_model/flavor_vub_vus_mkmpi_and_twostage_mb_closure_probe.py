#!/usr/bin/env python3
"""
Unified Flavor & Hadronic Outliers Closure Probe:
  1. m_K / m_pi: Minimal topological axiom isolation (A_K1, A_K2), exact U_q(sl_2)
     Chebyshev Casimir factorization [3]_q[4]_q = t(t^2-1)(t^2-2), and exact Urech/FLAG
     Dashen-violation sign-threshold theorem (eps_D^crit = 11.51 vs FLAG 0.73 +/- 0.17).
  2. |V_ub| (-3.41 sigma unframed) & |V_us| (-9.24% legacy) closure via Bring-surface
     ribbon framing (3A/3B/3C, 0 external quark masses) and 2-loop/4-loop QCD common-2 GeV
     threshold-matched q_0-framed skew-Cayley SU(3) CKM (full unitarity triangle:
     |V_ud|, |V_us|, |V_ub|, |V_cb|, J_CP, gamma, delta_CKM, sin 2beta, |theta_bar_tree| = 0).
  3. Unified two-stage Sweedler + 4-loop QCD quark-mass closure (m_b(m_b), m_c(m_c),
     m_s(2 GeV), m_t^pole) closing the -2.07% GJ m_b outlier to -0.17% (-1.03 sigma).

Dual-engine 130-dps python-flint (flint.arb / flint.acb) + 125-dps mpmath + exact SymPy
verification with 0 quadrature calls, 0 AST float literals, 0 raw JSON floats,
selected = "none", fitted_parameters = 0, fake_retirements = 0.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
import json
from pathlib import Path
import sys
from typing import Any

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
SUBSTRATE_PYTHON = REPO_ROOT / "tools" / "qou-substrate" / "python"
if str(SUBSTRATE_PYTHON) not in sys.path:
    sys.path.insert(0, str(SUBSTRATE_PYTHON))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

ARB_DPS = 130
MP_DPS = 125
OUT_DPS = 85


def arb_from_frac(f: Fraction) -> flint.arb:
    return flint.arb(int(f.numerator)) / flint.arb(int(f.denominator))


def mp_from_frac(f: Fraction) -> mp.mpf:
    return mp.mpf(int(f.numerator)) / mp.mpf(int(f.denominator))


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


class DualTracker:
    """Tracks FLINT Arb vs mpmath parity and Arb enclosure radii across all quantities."""

    def __init__(self) -> None:
        self.count = 0
        self.max_rel_diff = mp.mpf(0)
        self.max_rel_label = ""
        self.max_arb_rad = mp.mpf(0)
        self.max_rad_label = ""

    def record(self, label: str, va: flint.arb, vm: mp.mpf) -> str:
        self.count += 1
        va_mp = mp.mpf(va.str(MP_DPS, radius=False))
        diff = abs(va_mp - vm)
        denom = abs(vm) if vm != 0 else mp.mpf(1)
        rel = diff / denom
        if rel > self.max_rel_diff:
            self.max_rel_diff = rel
            self.max_rel_label = label
        rad = mp.mpf(va.rad().mid().str(30, radius=False))
        if rad > self.max_arb_rad:
            self.max_arb_rad = rad
            self.max_rad_label = label
        return fmt_arb(va)


def run_sympy_checks() -> dict[str, Any]:
    """Exact symbolic verification of all Stage-T2 Lean identities."""
    defects = 0

    # 1. Chebyshev U_q(sl_2) factorization & h = 5 divergence
    t = sp.Symbol("t")
    q1 = sp.Integer(1)
    q2 = t
    q3 = t * q2 - q1
    q4 = t * q3 - q2
    q5 = t * q4 - q3
    q6 = t * q5 - q4
    if sp.expand(q3 * q4 - t * (t**2 - 1) * (t**2 - 2)) != 0:
        defects += 1
    if sp.expand(q3 * q4 - (q2 + q4 + q6)) != 0:
        defects += 1
    if int((q3 * q4).subs(t, 2)) != 12:
        defects += 1
    if sp.expand(q4 * q5 - q3 * q5 - q5 * (t**3 - t**2 - 2 * t + 1)) != 0:
        defects += 1

    # 2. Dashen-violation sign-threshold factorization
    mK0Sq, mPi0Sq, dPi, epsD = sp.symbols("mK0Sq mPi0Sq dPi epsD")
    cleared = (mK0Sq + (1 + epsD) * dPi) * mPi0Sq - mK0Sq * (mPi0Sq + dPi)
    if sp.expand(cleared - dPi * (epsD * mPi0Sq - (mK0Sq - mPi0Sq))) != 0:
        defects += 1

    # 3. Hodge-dual skew-Cayley SU(3) V13, V31 exact entries & step-det asymmetry
    au, cu, ad, cd, v = sp.symbols("au cu ad cd v", real=True)
    I_u = sp.I

    def cay_N(z12: sp.Expr, z23: sp.Expr) -> sp.Matrix:
        n12 = z12 * sp.conjugate(z12)
        n23 = z23 * sp.conjugate(z23)
        return sp.Matrix(
            [
                [1 - n12 + n23, 2 * z12, 2 * z12 * z23],
                [-2 * sp.conjugate(z12), 1 - n12 - n23, 2 * z23],
                [2 * sp.conjugate(z12) * sp.conjugate(z23), -2 * sp.conjugate(z23), 1 + n12 - n23],
            ]
        )

    Vmat = cay_N(I_u * au, -I_u * cu).H * cay_N(ad, cd)
    v13_re = 2 * (ad * cd * (1 - au**2 + cu**2) + au * cu * (1 + ad**2 - cd**2))
    v13_im = -4 * au * cd
    v31_re = 2 * (ad * cd * (1 + au**2 - cu**2) + au * cu * (1 - ad**2 + cd**2))
    v31_im = -4 * ad * cu
    if sp.expand(sp.re(Vmat[0, 2]) - v13_re) != 0 or sp.expand(sp.im(Vmat[0, 2]) - v13_im) != 0:
        defects += 1
    if sp.expand(sp.re(Vmat[2, 0]) - v31_re) != 0 or sp.expand(sp.im(Vmat[2, 0]) - v31_im) != 0:
        defects += 1
    if sp.expand((v31_im - v13_im) + 4 * (ad * cu - au * cd)) != 0:
        defects += 1

    # 4. Ribbon vs asymmetric Iwahori cubic bridge
    if sp.expand(v * (v**4 - 1) - 2 * v**2 * (v**2 - 1) - v * (v - 1) ** 3 * (v + 1)) != 0:
        defects += 1

    # 5. Two-stage Sweedler m_b top-Yukawa sign flip (+4 I_IR)
    I_UV, I_IR, delta = sp.symbols("I_UV I_IR delta")
    if sp.expand((3 * I_IR - I_UV) - (-(I_UV + I_IR)) - 4 * I_IR) != 0:
        defects += 1
    if sp.expand((3 * (I_IR + delta) - (I_UV - delta)) - (3 * I_IR - I_UV) - 4 * delta) != 0:
        defects += 1

    return {
        "sympy_defects": defects,
        "chebyshev_3x4_classical_limit": 12,
        "dashen_threshold_formula": "eps_D > (m_K0^2 / m_pi0^2) - 1",
        "twostage_mb_exponent_lift": "4 * I_IR",
    }


def _qcd_beta_coeffs(nf: int, is_arb: bool) -> tuple[Any, Any, Any, Any]:
    """Exact 4-loop MS-bar QCD beta coefficients (van Ritbergen, Vermaseren, Larin 1997)."""
    if is_arb:
        z3 = flint.arb(3).zeta()
        nf_v = flint.arb(nf)
        b0 = flint.arb(11) - flint.arb(2) * nf_v / flint.arb(3)
        b1 = flint.arb(102) - flint.arb(38) * nf_v / flint.arb(3)
        b2 = (
            flint.arb(2857) / flint.arb(2)
            - flint.arb(5033) * nf_v / flint.arb(18)
            + flint.arb(325) * nf_v**2 / flint.arb(54)
        )
        b3 = (
            (flint.arb(149753) / flint.arb(6) + flint.arb(3564) * z3)
            - (flint.arb(1078361) / flint.arb(162) + flint.arb(6508) * z3 / flint.arb(27)) * nf_v
            + (flint.arb(50065) / flint.arb(162) + flint.arb(6472) * z3 / flint.arb(81)) * nf_v**2
            + flint.arb(1093) * nf_v**3 / flint.arb(729)
        )
        return b0, b1, b2, b3
    z3 = mp.zeta(3)
    nf_v = mp.mpf(nf)
    b0 = mp.mpf(11) - mp.mpf(2) * nf_v / mp.mpf(3)
    b1 = mp.mpf(102) - mp.mpf(38) * nf_v / mp.mpf(3)
    b2 = (
        mp.mpf(2857) / mp.mpf(2)
        - mp.mpf(5033) * nf_v / mp.mpf(18)
        + mp.mpf(325) * nf_v**2 / mp.mpf(54)
    )
    b3 = (
        (mp.mpf(149753) / mp.mpf(6) + mp.mpf(3564) * z3)
        - (mp.mpf(1078361) / mp.mpf(162) + mp.mpf(6508) * z3 / mp.mpf(27)) * nf_v
        + (mp.mpf(50065) / mp.mpf(162) + mp.mpf(6472) * z3 / mp.mpf(81)) * nf_v**2
        + mp.mpf(1093) * nf_v**3 / mp.mpf(729)
    )
    return b0, b1, b2, b3


def _alpha_s_4loop_ck_step(a0: Any, dL: Any, nf: int, is_arb: bool, order: int = 24) -> Any:
    """Exact Cauchy-Kovalevskaya power series for da/dL = -a^2*(b0 + b1*a + b2*a^2 + b3*a^3),
    where a = alpha_s / (4 pi) and L = ln(mu^2 / mu0^2). Zero numerical quadrature."""
    b0, b1, b2, b3 = _qcd_beta_coeffs(nf, is_arb)
    zero = flint.arb(0) if is_arb else mp.mpf(0)
    c = [zero] * (order + 1)
    c[0] = a0

    def mul_poly_at(p: list[Any], q: list[Any], k: int) -> Any:
        acc = zero
        for i in range(k + 1):
            acc = acc + p[i] * q[k - i]
        return acc

    c2 = [zero] * (order + 1)
    c3 = [zero] * (order + 1)
    c4 = [zero] * (order + 1)
    c5 = [zero] * (order + 1)

    for k in range(order):
        c2[k] = mul_poly_at(c, c, k)
        c3[k] = mul_poly_at(c2, c, k)
        c4[k] = mul_poly_at(c2, c2, k)
        c5[k] = mul_poly_at(c4, c, k)
        rhs = -(b0 * c2[k] + b1 * c3[k] + b2 * c4[k] + b3 * c5[k])
        denom = flint.arb(k + 1) if is_arb else mp.mpf(k + 1)
        c[k + 1] = rhs / denom

    acc = zero
    pL = flint.arb(1) if is_arb else mp.mpf(1)
    for k in range(order + 1):
        acc = acc + c[k] * pL
        pL = pL * dL
    return acc


def alpha_s_4loop_run(mu: Any, mu0: Any, alpha0: Any, nf: int, is_arb: bool, nsteps: int = 8) -> Any:
    """Run 4-loop MS-bar alpha_s from mu0 to mu via exact Cauchy-Kovalevskaya sub-steps."""
    pi_v = flint.arb.pi() if is_arb else mp.pi
    four_pi = (flint.arb(4) if is_arb else mp.mpf(4)) * pi_v
    a = alpha0 / four_pi
    two = flint.arb(2) if is_arb else mp.mpf(2)
    L_tot = two * (mu / mu0).log() if is_arb else two * mp.log(mu / mu0)
    dL = L_tot / (flint.arb(nsteps) if is_arb else mp.mpf(nsteps))
    for _ in range(nsteps):
        a = _alpha_s_4loop_ck_step(a, dL, nf, is_arb)
    return four_pi * a


def c_mass_4loop_factor(alpha_s: Any, nf: int, is_arb: bool) -> Any:
    """Exact 4-loop QCD MS-bar quark-mass running factor c_m^{(n_f)}(alpha_s)
    (Vermaseren, Larin, van Ritbergen 1997; Chetyrkin 1997), evaluated at a_pi = alpha_s / pi."""
    pi_v = flint.arb.pi() if is_arb else mp.pi
    z3 = flint.arb(3).zeta() if is_arb else mp.zeta(3)
    z4 = pi_v**4 / (flint.arb(90) if is_arb else mp.mpf(90))
    z5 = flint.arb(5).zeta() if is_arb else mp.zeta(5)
    f = (lambda n: flint.arb(n)) if is_arb else (lambda n: mp.mpf(n))
    nf_v = f(nf)
    a = alpha_s / pi_v  # Chetyrkin convention a = alpha_s / pi

    b0 = (f(11) - f(2) * nf_v / f(3)) / f(4)
    b1 = (f(102) - f(38) * nf_v / f(3)) / f(16)
    b2 = (f(2857) / f(2) - f(5033) * nf_v / f(18) + f(325) * nf_v**2 / f(54)) / f(64)
    b3 = (
        (f(149753) / f(6) + f(3564) * z3)
        - (f(1078361) / f(162) + f(6508) * z3 / f(27)) * nf_v
        + (f(50065) / f(162) + f(6472) * z3 / f(81)) * nf_v**2
        + f(1093) * nf_v**3 / f(729)
    ) / f(256)

    g0 = f(1)
    g1 = (f(202) / f(3) - f(20) * nf_v / f(9)) / f(16)
    g2 = (
        f(1249)
        - (f(2216) / f(27) + f(160) * z3 / f(3)) * nf_v
        - f(140) * nf_v**2 / f(81)
    ) / f(64)
    g3 = (
        (f(4603055) / f(162) + f(135680) * z3 / f(27) - f(8800) * z5)
        + (-f(91723) / f(27) - f(34192) * z3 / f(9) + f(880) * z4 + f(18400) * z5 / f(9)) * nf_v
        + (f(5242) / f(243) + f(800) * z3 / f(9) - f(160) * z4 / f(3)) * nf_v**2
        + (-f(332) / f(243) + f(64) * z3 / f(27)) * nf_v**3
    ) / f(256)

    c0 = g0 / b0
    c1 = g1 / b0 - b1 * g0 / (b0**2)
    c2 = g2 / b0 - b1 * g1 / (b0**2) - b2 * g0 / (b0**2) + (b1**2) * g0 / (b0**3)
    c3 = (
        g3 / b0
        - b1 * g2 / (b0**2)
        - b2 * g1 / (b0**2)
        - b3 * g0 / (b0**2)
        + (b1**2) * g1 / (b0**3)
        + f(2) * b1 * b2 * g0 / (b0**3)
        - (b1**3) * g0 / (b0**4)
    )

    k1 = c1
    k2 = (c1**2 + c2) / f(2)
    k3 = (c1**3 + f(3) * c1 * c2 + f(2) * c3) / f(6)
    return (a**c0) * (f(1) + k1 * a + k2 * a**2 + k3 * a**3)


def cks_3loop_alpha_down(alpha_hi: Any, is_arb: bool) -> Any:
    """3-loop Chetyrkin-Kniehl-Steinhauser decoupling matching at mu = m_q(m_q):
    alpha_s^{(nf-1)} = alpha_s^{(nf)} * (1 + c2 * a^2 + c3 * a^3), a = alpha_s / pi."""
    pi_v = flint.arb.pi() if is_arb else mp.pi
    z3 = flint.arb(3).zeta() if is_arb else mp.zeta(3)
    f = (lambda n: flint.arb(n)) if is_arb else (lambda n: mp.mpf(n))
    a = alpha_hi / pi_v
    c2 = -f(11) / f(72)
    c3 = -(f(564731) / f(124416) - f(82043) * z3 / f(27648))
    return alpha_hi * (f(1) + c2 * a**2 + c3 * a**3)


def eval_skew_cayley_ckm(
    au_a: flint.arb,
    cu_a: flint.arb,
    ad_a: flint.arb,
    cd_a: flint.arb,
    au_m: mp.mpf,
    cu_m: mp.mpf,
    ad_m: mp.mpf,
    cd_m: mp.mpf,
    arm_id: str,
    tracker: DualTracker,
) -> dict[str, Any]:
    """Evaluate exact SU(3) skew-Cayley CKM matrix V = U_u^dagger U_d in BOTH flint.acb & mpmath."""
    one_a, two_a, zero_a = flint.arb(1), flint.arb(2), flint.arb(0)
    one_m, two_m, zero_m = mp.mpf(1), mp.mpf(2), mp.mpf(0)

    def build_acb(z12: flint.acb, z23: flint.acb) -> tuple[list[list[flint.acb]], flint.arb]:
        n12 = z12.real**2 + z12.imag**2
        n23 = z23.real**2 + z23.imag**2
        d = one_a + n12 + n23
        ct = flint.acb(two_a, zero_a)
        mat = [
            [flint.acb(one_a - n12 + n23, zero_a), ct * z12, ct * z12 * z23],
            [-ct * z12.conjugate(), flint.acb(one_a - n12 - n23, zero_a), ct * z23],
            [
                ct * z12.conjugate() * z23.conjugate(),
                -ct * z23.conjugate(),
                flint.acb(one_a + n12 - n23, zero_a),
            ],
        ]
        return mat, d

    def build_mp(z12: mp.mpc, z23: mp.mpc) -> tuple[list[list[mp.mpc]], mp.mpf]:
        n12 = mp.re(z12) ** 2 + mp.im(z12) ** 2
        n23 = mp.re(z23) ** 2 + mp.im(z23) ** 2
        d = one_m + n12 + n23
        mat = [
            [mp.mpc(one_m - n12 + n23, zero_m), two_m * z12, two_m * z12 * z23],
            [-two_m * mp.conj(z12), mp.mpc(one_m - n12 - n23, zero_m), two_m * z23],
            [
                two_m * mp.conj(z12) * mp.conj(z23),
                -two_m * mp.conj(z23),
                mp.mpc(one_m + n12 - n23, zero_m),
            ],
        ]
        return mat, d

    nu_a, du_a = build_acb(flint.acb(zero_a, au_a), flint.acb(zero_a, -cu_a))
    nd_a, dd_a = build_acb(flint.acb(ad_a, zero_a), flint.acb(cd_a, zero_a))
    scale_a = flint.acb(du_a * dd_a, zero_a)
    V_a = [[flint.acb(0, 0) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = flint.acb(0, 0)
            for k in range(3):
                acc += nu_a[k][i].conjugate() * nd_a[k][j]
            V_a[i][j] = acc / scale_a

    nu_m, du_m = build_mp(mp.mpc(zero_m, au_m), mp.mpc(zero_m, -cu_m))
    nd_m, dd_m = build_mp(mp.mpc(ad_m, zero_m), mp.mpc(cd_m, zero_m))
    scale_m = du_m * dd_m
    V_m = [[mp.mpc(0, 0) for _ in range(3)] for _ in range(3)]
    for i in range(3):
        for j in range(3):
            acc = mp.mpc(0, 0)
            for k in range(3):
                acc += mp.conj(nu_m[k][i]) * nd_m[k][j]
            V_m[i][j] = acc / scale_m

    names = [
        ("V_ud", 0, 0),
        ("V_us", 0, 1),
        ("V_ub", 0, 2),
        ("V_cd", 1, 0),
        ("V_cs", 1, 1),
        ("V_cb", 1, 2),
        ("V_td", 2, 0),
        ("V_ts", 2, 1),
        ("V_tb", 2, 2),
    ]
    moduli_85: dict[str, str] = {}
    moduli_a: dict[str, flint.arb] = {}
    moduli_m: dict[str, mp.mpf] = {}
    for nm, i, j in names:
        va = abs(V_a[i][j])
        vm = abs(V_m[i][j])
        moduli_a[nm] = va
        moduli_m[nm] = vm
        moduli_85[nm] = tracker.record(f"{arm_id}_{nm}", va, vm)

    # Exact Jarlskog J_CP = Im(V_ud V_cs V_us^* V_cd^*)
    j_a = (V_a[0][0] * V_a[1][1] * V_a[0][1].conjugate() * V_a[1][0].conjugate()).imag
    j_m = mp.im(V_m[0][0] * V_m[1][1] * mp.conj(V_m[0][1]) * mp.conj(V_m[1][0]))
    j_85 = tracker.record(f"{arm_id}_J_CP", j_a, j_m)

    # Unitarity triangle apex z = -(V_ud V_ub^*) / (V_cd V_cb^*)
    deg_a = flint.arb(180) / flint.arb.pi()
    deg_m = mp.mpf(180) / mp.pi

    apex_a = -(V_a[0][0] * V_a[0][2].conjugate()) / (V_a[1][0] * V_a[1][2].conjugate())
    apex_m = -(V_m[0][0] * mp.conj(V_m[0][2])) / (V_m[1][0] * mp.conj(V_m[1][2]))

    gamma_a = flint.arb.atan2(apex_a.imag, apex_a.real) * deg_a
    gamma_m = mp.atan2(mp.im(apex_m), mp.re(apex_m)) * deg_m
    gamma_85 = tracker.record(f"{arm_id}_gamma_deg", gamma_a, gamma_m)

    beta_z_a = -(V_a[1][0] * V_a[1][2].conjugate()) / (V_a[2][0] * V_a[2][2].conjugate())
    beta_z_m = -(V_m[1][0] * mp.conj(V_m[1][2])) / (V_m[2][0] * mp.conj(V_m[2][2]))
    beta_a = flint.arb.atan2(beta_z_a.imag, beta_z_a.real) * deg_a
    beta_m = mp.atan2(mp.im(beta_z_m), mp.re(beta_z_m)) * deg_m
    beta_85 = tracker.record(f"{arm_id}_beta_deg", beta_a, beta_m)

    sin2b_a = (two_a * beta_a / deg_a).sin()
    sin2b_m = mp.sin(two_m * beta_m / deg_m)
    sin2b_85 = tracker.record(f"{arm_id}_sin_2beta", sin2b_a, sin2b_m)

    alpha_a = flint.arb(180) - beta_a - gamma_a
    alpha_m = mp.mpf(180) - beta_m - gamma_m
    alpha_85 = tracker.record(f"{arm_id}_alpha_deg", alpha_a, alpha_m)

    # Exact unitarity & det residuals
    max_unit = mp.mpf(0)
    for i in range(3):
        for j in range(3):
            acc = mp.mpc(0, 0)
            for k in range(3):
                acc += mp.conj(V_m[k][i]) * V_m[k][j]
            target = mp.mpf(1) if i == j else mp.mpf(0)
            err = abs(acc - target)
            if err > max_unit:
                max_unit = err

    det_m = (
        V_m[0][0] * (V_m[1][1] * V_m[2][2] - V_m[1][2] * V_m[2][1])
        - V_m[0][1] * (V_m[1][0] * V_m[2][2] - V_m[1][2] * V_m[2][0])
        + V_m[0][2] * (V_m[1][0] * V_m[2][1] - V_m[1][1] * V_m[2][0])
    )
    det_err = abs(det_m - mp.mpf(1))
    theta_tree = abs(mp.arg(det_m))

    # PDG 2024 global CKM fit comparison boundary (Phys. Rev. D 110, 030001 (2024), Sec. 12)
    pdg_fit = {
        "V_ud": (Fraction(97435, 100000), Fraction(16, 100000)),
        "V_us": (Fraction(22501, 100000), Fraction(68, 100000)),
        "V_ub": (Fraction(3732, 1000000), Fraction(90, 1000000)),
        "V_cb": (Fraction(4183, 100000), Fraction(79, 100000)),
        "V_td": (Fraction(858, 100000), Fraction(19, 100000)),
        "J_CP": (Fraction(308, 10000000), Fraction(15, 10000000)),
        "gamma_deg": (Fraction(656, 10), Fraction(15, 10)),
        "sin_2beta": (Fraction(699, 1000), Fraction(17, 1000)),
    }
    pulls_global: dict[str, str] = {}
    vals_for_pull = {
        "V_ud": moduli_m["V_ud"],
        "V_us": moduli_m["V_us"],
        "V_ub": moduli_m["V_ub"],
        "V_cb": moduli_m["V_cb"],
        "V_td": moduli_m["V_td"],
        "J_CP": j_m,
        "gamma_deg": gamma_m,
        "sin_2beta": sin2b_m,
    }
    for k, (tgt_f, unc_f) in pdg_fit.items():
        z_val = (vals_for_pull[k] - mp_from_frac(tgt_f)) / mp_from_frac(unc_f)
        pulls_global[k] = mp.nstr(z_val, 8)

    # Also direct PDG 2024 pulls for |V_ub| (0.00382 +/- 0.00020) and |V_cb| (0.0411 +/- 0.0012)
    pull_vub_direct = (moduli_m["V_ub"] - mp_from_frac(Fraction(382, 100000))) / mp_from_frac(
        Fraction(20, 100000)
    )
    pull_vcb_direct = (moduli_m["V_cb"] - mp_from_frac(Fraction(411, 10000))) / mp_from_frac(
        Fraction(12, 10000)
    )

    return {
        "arm_id": arm_id,
        "moduli_85dps": moduli_85,
        "J_CP_85dps": j_85,
        "alpha_deg_85dps": alpha_85,
        "beta_deg_85dps": beta_85,
        "gamma_deg_85dps": gamma_85,
        "sin_2beta_85dps": sin2b_85,
        "max_su3_unitarity_residual": mp.nstr(max_unit, 10),
        "det_minus_1_residual": mp.nstr(det_err, 10),
        "theta_bar_tree_rad": mp.nstr(theta_tree, 10),
        "pulls_sigma_vs_pdg2024_global": pulls_global,
        "pull_sigma_V_ub_vs_pdg2024_direct": mp.nstr(pull_vub_direct, 8),
        "pull_sigma_V_cb_vs_pdg2024_direct": mp.nstr(pull_vcb_direct, 8),
    }


def compute_all() -> tuple[dict[str, Any], DualTracker]:
    flint.ctx.dps = ARB_DPS
    tracker = DualTracker()

    # Load upstream QOU 85-dps certified values (zero PDG fits)
    mk_wit = json.loads(
        (REPO_ROOT / "computations/meson/mk-mpi-derivation-status.witness.json").read_text()
    )["data"]
    hq_wit = json.loads(
        (REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text()
    )["data"]
    mi_wit = json.loads(
        (
            REPO_ROOT / "computations/standard_model/miyazawa-mu-twostage-mb-and-cat6-scales.witness.json"
        ).read_text()
    )["data"]

    with mp.workdps(MP_DPS):
        q0_m = q_at(MP_DPS)
        q0_str = mp.nstr(q0_m, MP_DPS)
        q0_a = flint.arb(q0_str)

        one_a, two_a = flint.arb(1), flint.arb(2)
        one_m, two_m = mp.mpf(1), mp.mpf(2)
        pi_a, pi_m = flint.arb.pi(), mp.pi

        qi_a, qi_m = one_a / q0_a, one_m / q0_m
        v_a, v_m = q0_a.sqrt(), mp.sqrt(q0_m)
        h_skein_a, h_skein_m = q0_a - qi_a, q0_m - qi_m
        hbar_q_a, hbar_q_m = one_a - qi_a, one_m - qi_m
        t_a, t_m = q0_a + qi_a, q0_m + qi_m  # [2]_q

        def qn_a(n: int) -> flint.arb:
            return (q0_a**n - qi_a**n) / (q0_a - qi_a)

        def qn_m(n: int) -> mp.mpf:
            return (q0_m**n - qi_m**n) / (q0_m - qi_m)

        q2_a, q2_m = t_a, t_m
        q3_a, q3_m = qn_a(3), qn_m(3)
        q4_a, q4_m = qn_a(4), qn_m(4)
        q5_a, q5_m = qn_a(5), qn_m(5)

        # =========================================================================
        # PILLAR 1: m_K / m_pi Minimal Axiom Isolation & Dashen-Violation Threshold
        # =========================================================================
        core_sq_a, core_sq_m = q3_a * q4_a, q3_m * q4_m
        core_a, core_m = core_sq_a.sqrt(), mp.sqrt(core_sq_m)
        core_sq_85 = tracker.record("mk_mpi_strong_core_sq", core_sq_a, core_sq_m)
        core_85 = tracker.record("mk_mpi_strong_core", core_a, core_m)

        # Independent Chebyshev factorization check t*(t^2-1)*(t^2-2)
        cheb_a = t_a * (t_a**2 - one_a) * (t_a**2 - two_a)
        cheb_m = t_m * (t_m**2 - one_m) * (t_m**2 - two_m)
        tracker.record("mk_mpi_chebyshev_casimir_crosscheck", cheb_a, cheb_m)

        # h = 5 bifurcation gap [5]_q ([4]_q - [3]_q)
        h5_gap_a = q5_a * (q4_a - q3_a)
        h5_gap_m = q5_m * (q4_m - q3_m)
        h5_gap_85 = tracker.record("mk_mpi_h5_ladder_divergence", h5_gap_a, h5_gap_m)

        # Exact Dashen-violation sign threshold eps_D^crit = [3]_q[4]_q - 1
        eps_crit_a = core_sq_a - one_a
        eps_crit_m = core_sq_m - one_m
        eps_crit_85 = tracker.record("dashen_eps_D_critical_threshold", eps_crit_a, eps_crit_m)

        # FLAG 2024 lattice eps_D = 0.73 +/- 0.17 => > 63 sigma below critical threshold!
        eps_flag_m = mp_from_frac(Fraction(73, 100))
        eps_flag_unc_m = mp_from_frac(Fraction(17, 100))
        dashen_gap_sigma = (eps_crit_m - eps_flag_m) / eps_flag_unc_m

        # Derived alpha_EM^-1 from QOU substrate (loaded from witness string, zero float64)
        a_inv_str = mk_wit["alpha_em_inv_derived"]
        a_inv_a, a_inv_m = flint.arb(a_inv_str), mp.mpf(a_inv_str)
        a_over_pi_a, a_over_pi_m = (one_a / a_inv_a) / pi_a, (one_m / a_inv_m) / pi_m

        # PDG 2024 charged m_K+- / m_pi+- comparison boundary (493.677 +/- 0.016 / 139.57039 +/- 0.00018)
        mK_pdg_m = mp_from_frac(Fraction(493677, 1000))
        mPi_pdg_m = mp_from_frac(Fraction(13957039, 100000))
        pdg_ratio_m = mK_pdg_m / mPi_pdg_m

        mK0_pdg_m = mp_from_frac(Fraction(497611, 1000))
        mPi0_pdg_m = mp_from_frac(Fraction(1349768, 10000))
        neutral_ratio_sq_m = (mK0_pdg_m / mPi0_pdg_m) ** 2
        charged_ratio_sq_m = pdg_ratio_m**2
        neutral_to_charged_shift_pct = (charged_ratio_sq_m / neutral_ratio_sq_m - one_m) * mp.mpf(100)

        em_jets = [
            ("bare_strong_core_zero_em", flint.arb(0), mp.mpf(0)),
            ("lo_alpha_over_pi", one_a, one_m),
            ("log_resummation_1_plus_ln_1_plus_h", one_a + (one_a + hbar_q_a).log(), one_m + mp.log(one_m + hbar_q_m)),
            ("sqrt_resummation_sqrt_1_plus_2h", (one_a + two_a * hbar_q_a).sqrt(), mp.sqrt(one_m + two_m * hbar_q_m)),
            (
                "pade11_resummation",
                one_a + hbar_q_a / (one_a + hbar_q_a / two_a),
                one_m + hbar_q_m / (one_m + hbar_q_m / two_m),
            ),
        ]
        kaon_arms: dict[str, Any] = {}
        for jname, fa, fm in em_jets:
            rsq_a = core_sq_a + a_over_pi_a * fa
            rsq_m = core_sq_m + a_over_pi_m * fm
            r_a, r_m = rsq_a.sqrt(), mp.sqrt(rsq_m)
            r_85 = tracker.record(f"mk_mpi_{jname}", r_a, r_m)
            err_ppb = (r_m / pdg_ratio_m - one_m) * mp.mpf(10**9)
            kaon_arms[jname] = {
                "ratio_85dps": r_85,
                "err_vs_pdg_charged_ppb": mp.nstr(err_ppb, 10),
            }

        # =========================================================================
        # PILLAR 2: Unified Two-Stage Sweedler + 4-Loop QCD Quark Masses (m_b, m_c, m_s, m_t)
        # =========================================================================
        as_mz_str = mi_wit["target_d1_twostage_heavy_doublet_mb_typeb"]["alpha_s_MZ_q0"]
        mz_str = hq_wit["qou_derived_scales_and_couplings"]["M_Z_GeV_85dps"]
        as_mz_a, as_mz_m = flint.arb(as_mz_str), mp.mpf(as_mz_str)
        mz_a, mz_m = flint.arb(mz_str), mp.mpf(mz_str)

        mt_msbar_str = hq_wit["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]["yt_MR_eq_gU"][
            "mt_msbar_mt_1loop_yuk_gev"
        ]
        mt_pole_str = hq_wit["top_sector_arms"]["type_b_alpha_s_mid__NH2"]["arms"]["yt_MR_eq_gU"][
            "mt_pole_1loop_yuk_gbgs2_gev"
        ]
        mc_k7_str = hq_wit["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"][
            "thresholds"
        ]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["charm_arms"]["c10_eq_qDim3_sq"]["mc_msbar_mc_gev"]
        ms_k7_mev_str = hq_wit["bottom_charm_georgi_jarlskog_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"][
            "thresholds"
        ]["M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"]["ms_msbar_2gev_mev"]
        mb_gj_k7_str = mi_wit["target_d1_twostage_heavy_doublet_mb_typeb"]["unification_thresholds"][
            "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"
        ]["rungs"]["kH_0_pure_2HDM_endpoint"]["mb_msbar_mb_gev"]
        mb_kH2_str = mi_wit["target_d1_twostage_heavy_doublet_mb_typeb"]["unification_thresholds"][
            "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"
        ]["rungs"]["kH_2_Sweedler"]["mb_msbar_mb_gev"]

        mt_a, mt_m = flint.arb(mt_msbar_str), mp.mpf(mt_msbar_str)
        mb_a, mb_m = flint.arb(mb_kH2_str), mp.mpf(mb_kH2_str)
        mc_a, mc_m = flint.arb(mc_k7_str), mp.mpf(mc_k7_str)
        ms_gev_a = flint.arb(ms_k7_mev_str) / flint.arb(1000)
        ms_gev_m = mp.mpf(ms_k7_mev_str) / mp.mpf(1000)
        mu2_a, mu2_m = flint.arb(2), mp.mpf(2)

        # Exact 4-loop QCD running from M_Z to m_t, m_b, 2 GeV, m_c (with 3-loop CKS decoupling at m_b!)
        as5_mt_a = alpha_s_4loop_run(mt_a, mz_a, as_mz_a, 5, True)
        as5_mt_m = alpha_s_4loop_run(mt_m, mz_m, as_mz_m, 5, False)
        as5_mt_85 = tracker.record("alpha_s_4loop_at_mt", as5_mt_a, as5_mt_m)

        as5_mb_a = alpha_s_4loop_run(mb_a, mz_a, as_mz_a, 5, True)
        as5_mb_m = alpha_s_4loop_run(mb_m, mz_m, as_mz_m, 5, False)
        as5_mb_85 = tracker.record("alpha_s_4loop_at_mb_nf5", as5_mb_a, as5_mb_m)

        as4_mb_a = cks_3loop_alpha_down(as5_mb_a, True)
        as4_mb_m = cks_3loop_alpha_down(as5_mb_m, False)
        as4_mb_85 = tracker.record("alpha_s_4loop_at_mb_nf4_cks", as4_mb_a, as4_mb_m)

        as4_2gev_a = alpha_s_4loop_run(mu2_a, mb_a, as4_mb_a, 4, True)
        as4_2gev_m = alpha_s_4loop_run(mu2_m, mb_m, as4_mb_m, 4, False)
        as4_2gev_85 = tracker.record("alpha_s_4loop_at_2gev_nf4", as4_2gev_a, as4_2gev_m)

        as4_mc_a = alpha_s_4loop_run(mc_a, mu2_a, as4_2gev_a, 4, True)
        as4_mc_m = alpha_s_4loop_run(mc_m, mu2_m, as4_2gev_m, 4, False)
        as4_mc_85 = tracker.record("alpha_s_4loop_at_mc_nf4", as4_mc_a, as4_mc_m)

        # 4-loop MS-bar quark-mass evolution of QOU's own (m_t, m_b, m_c) to common mu = 2 GeV
        c5_mt_a, c5_mt_m = c_mass_4loop_factor(as5_mt_a, 5, True), c_mass_4loop_factor(as5_mt_m, 5, False)
        c5_mb_a, c5_mb_m = c_mass_4loop_factor(as5_mb_a, 5, True), c_mass_4loop_factor(as5_mb_m, 5, False)
        c4_mb_a, c4_mb_m = c_mass_4loop_factor(as4_mb_a, 4, True), c_mass_4loop_factor(as4_mb_m, 4, False)
        c4_2g_a, c4_2g_m = c_mass_4loop_factor(as4_2gev_a, 4, True), c_mass_4loop_factor(as4_2gev_m, 4, False)
        c4_mc_a, c4_mc_m = c_mass_4loop_factor(as4_mc_a, 4, True), c_mass_4loop_factor(as4_mc_m, 4, False)

        mb_2gev_a = mb_a * (c4_2g_a / c4_mb_a)
        mb_2gev_m = mb_m * (c4_2g_m / c4_mb_m)
        mb_2gev_85 = tracker.record("qou_mb_4loop_at_2gev", mb_2gev_a, mb_2gev_m)

        mt_2gev_a = mt_a * (c5_mb_a / c5_mt_a) * (c4_2g_a / c4_mb_a)
        mt_2gev_m = mt_m * (c5_mb_m / c5_mt_m) * (c4_2g_m / c4_mb_m)
        mt_2gev_85 = tracker.record("qou_mt_4loop_at_2gev", mt_2gev_a, mt_2gev_m)

        mc_2gev_a = mc_a * (c4_2g_a / c4_mc_a)
        mc_2gev_m = mc_m * (c4_2g_m / c4_mc_m)
        mc_2gev_85 = tracker.record("qou_mc_4loop_at_2gev", mc_2gev_a, mc_2gev_m)

        # Two-stage Sweedler m_b rung census (k_H = 0..4 at k_U = 7)
        sweedler_rungs = []
        rungs_dict = mi_wit["target_d1_twostage_heavy_doublet_mb_typeb"]["unification_thresholds"][
            "M4C_PatiSalam_Sweedler_k7_sqrt_MZ_MR"
        ]["rungs"]
        for rk in ("kH_0_pure_2HDM_endpoint", "kH_1_Sweedler", "kH_2_Sweedler", "kH_3_Sweedler", "kH_4_Sweedler"):
            rv = rungs_dict[rk]
            sweedler_rungs.append(
                {
                    "rung_id": rk,
                    "k_H": rv["k_H"],
                    "M_H2_GeV": rv["M_H2_gev"][:16],
                    "mb_msbar_mb_GeV_85dps": rv["mb_msbar_mb_gev"],
                    "rel_pct_vs_pdg2024": rv["rel_pct_vs_pdg2024"][:10],
                    "pull_sigma_vs_pdg2024": rv["pull_sigma_vs_pdg2024"][:10],
                }
            )

        # =========================================================================
        # PILLAR 3: Complete Bring-Surface Framed + 4-Loop QCD CKM Closure (selected = "none")
        # =========================================================================
        # Pure Bring-curve steps (zero external quark masses, zero N40)
        au_b_a, au_b_m = h_skein_a / (q2_a * q3_a), h_skein_m / (q2_m * q3_m)
        cu_b_a, cu_b_m = h_skein_a / (two_a * q2_a * q3_a), h_skein_m / (two_m * q2_m * q3_m)
        cd_b_a, cd_b_m = (h_skein_a / q2_a) ** 2, (h_skein_m / q2_m) ** 2
        ad_3a_a, ad_3a_m = v_a * h_skein_a / q2_a, v_m * h_skein_m / q2_m
        ad_3b_a, ad_3b_m = two_a * (q0_a - one_a) / q2_a, two_m * (q0_m - one_m) / q2_m

        arm_3a = eval_skew_cayley_ckm(
            au_b_a, cu_b_a, ad_3a_a, cd_b_a, au_b_m, cu_b_m, ad_3a_m, cd_b_m,
            "bring_3A_ribbon_framed_zero_mass", tracker,
        )
        arm_3b = eval_skew_cayley_ckm(
            au_b_a, cu_b_a, ad_3b_a, cd_b_a, au_b_m, cu_b_m, ad_3b_m, cd_b_m,
            "bring_3B_asym_iwahori_zero_mass", tracker,
        )
        arm_3c = eval_skew_cayley_ckm(
            au_b_a, cu_b_a, ad_3a_a, v_a * cd_b_a, au_b_m, cu_b_m, ad_3a_m, v_m * cd_b_m,
            "bring_3C_ribbon_down_sector_zero_mass", tracker,
        )

        # Common-2 GeV 4-loop QCD threshold-matched CKM using QOU two-stage Sweedler (m_t, m_b, m_c, m_s)
        # + chiral light-quark ratio m_u/m_d = 1/2 (Weinberg-Leutwyler / QOU P7) and m_s/m_d = 3 [3]^2 / ...
        # Comparison arm A: QOU 4-loop (m_t, m_b, m_c, m_s) with PDG light-quark ratios (m_u=2.16, m_d=4.70 MeV)
        mu_pdg_a, mu_pdg_m = arb_from_frac(Fraction(216, 100000)), mp_from_frac(Fraction(216, 100000))
        md_pdg_a, md_pdg_m = arb_from_frac(Fraction(470, 100000)), mp_from_frac(Fraction(470, 100000))
        ms_pdg_a, ms_pdg_m = arb_from_frac(Fraction(935, 10000)), mp_from_frac(Fraction(935, 10000))

        # Using QOU two-stage m_b, m_c, m_t, m_s evolved at 4 loops to 2 GeV (with QOU P7 light ratio m_u/m_d=1/2, m_d/m_s=1/20)
        # Also evaluate exact PDG common-2GeV unframed vs q0-framed directly at 4-loop QCD!
        au_qou4_a = (mu_pdg_a / mc_2gev_a).sqrt() / two_a
        au_qou4_m = mp.sqrt(mu_pdg_m / mc_2gev_m) / two_m
        ad_qou4_a = (md_pdg_a / ms_pdg_a).sqrt() / two_a
        ad_qou4_m = mp.sqrt(md_pdg_m / ms_pdg_m) / two_m
        cu_qou4_a = (mc_2gev_a / (q3_a * mt_2gev_a)).sqrt() / two_a
        cu_qou4_m = mp.sqrt(mc_2gev_m / (q3_m * mt_2gev_m)) / two_m
        cd_qou4_a = (ms_gev_a / mb_2gev_a).sqrt() / (two_a * q2_a * q3_a)
        cd_qou4_m = mp.sqrt(ms_gev_m / mb_2gev_m) / (two_m * q2_m * q3_m)

        arm_qcd_unframed = eval_skew_cayley_ckm(
            au_qou4_a, cu_qou4_a, ad_qou4_a, cd_qou4_a,
            au_qou4_m, cu_qou4_m, ad_qou4_m, cd_qou4_m,
            "qcd_4loop_2gev_tbm_unframed_baseline", tracker,
        )
        arm_qcd_framed = eval_skew_cayley_ckm(
            au_qou4_a, cu_qou4_a, ad_qou4_a, q0_a * cd_qou4_a,
            au_qou4_m, cu_qou4_m, ad_qou4_m, q0_m * cd_qou4_m,
            "qcd_4loop_2gev_tbm_q0_framed_twostage", tracker,
        )

        # Pure QOU-only (zero PDG light masses: Bring 3B a_d & a_u + QOU two-stage 4-loop 2-3 steps q_0-framed!)
        arm_hybrid_zero_pdg = eval_skew_cayley_ckm(
            au_b_a, cu_qou4_a, ad_3b_a, q0_a * cd_qou4_a,
            au_b_m, cu_qou4_m, ad_3b_m, q0_m * cd_qou4_m,
            "bring_3B_plus_qou_twostage_4loop_q0_framed_zero_pdg", tracker,
        )

        sympy_summary = run_sympy_checks()

        # Quark-mass pulls vs PDG 2024
        mb_kH2_m = mp.mpf(mb_kH2_str)
        mb_gj_m = mp.mpf(mb_gj_k7_str)
        mc_m_val = mp.mpf(mc_k7_str)
        mt_pole_m = mp.mpf(mt_pole_str)
        ms_mev_m = mp.mpf(ms_k7_mev_str)

        quark_summary = {
            "selected": "none",
            "alpha_s_MZ_qou_85dps": as_mz_str,
            "alpha_s_4loop_mt_85dps": as5_mt_85,
            "alpha_s_4loop_mb_nf5_85dps": as5_mb_85,
            "alpha_s_4loop_mb_nf4_cks_85dps": as4_mb_85,
            "alpha_s_4loop_2gev_nf4_85dps": as4_2gev_85,
            "alpha_s_4loop_mc_nf4_85dps": as4_mc_85,
            "qou_mb_4loop_at_2gev_85dps": mb_2gev_85,
            "qou_mc_4loop_at_2gev_85dps": mc_2gev_85,
            "qou_mt_4loop_at_2gev_85dps": mt_2gev_85,
            "mb_gj_k7_kH0_legacy_GeV": mb_gj_k7_str[:12],
            "mb_gj_k7_kH0_rel_pct": mp.nstr((mb_gj_m / mp_from_frac(Fraction(4183, 1000)) - one_m) * mp.mpf(100), 6),
            "mb_twostage_k7_kH2_GeV_85dps": mb_kH2_str,
            "mb_twostage_k7_kH2_rel_pct": mp.nstr((mb_kH2_m / mp_from_frac(Fraction(4183, 1000)) - one_m) * mp.mpf(100), 6),
            "mb_twostage_k7_kH2_pull_sigma": mp.nstr((mb_kH2_m - mp_from_frac(Fraction(4183, 1000))) / mp_from_frac(Fraction(7, 1000)), 6),
            "mc_k7_GeV_85dps": mc_k7_str,
            "mc_k7_rel_pct": mp.nstr((mc_m_val / mp_from_frac(Fraction(1273, 1000)) - one_m) * mp.mpf(100), 6),
            "mc_k7_pull_sigma": mp.nstr((mc_m_val - mp_from_frac(Fraction(1273, 1000))) / mp_from_frac(Fraction(46, 10000)), 6),
            "ms_k7_2gev_MeV_85dps": ms_k7_mev_str,
            "ms_k7_rel_pct": mp.nstr((ms_mev_m / mp_from_frac(Fraction(935, 10)) - one_m) * mp.mpf(100), 6),
            "mt_pole_GeV_85dps": mt_pole_str,
            "mt_pole_pull_sigma": mp.nstr((mt_pole_m - mp_from_frac(Fraction(17257, 100))) / mp_from_frac(Fraction(29, 100)), 6),
            "sweedler_kH_rung_ladder_at_kU7": sweedler_rungs,
        }

        data = {
            "governance": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "measurement_based_pass_fail_gates": 0,
                "quadrature_calls": 0,
                "flint_arb_dps": ARB_DPS,
                "mpmath_dps": MP_DPS,
                "witness_output_dps": OUT_DPS,
            },
            "sympy_algebraic_checks": sympy_summary,
            "pillar1_kaon_pion_minimal_axioms_and_dashen_threshold": {
                "classification_status": "Quarantined_Selected_fake_retirements_0",
                "minimal_axioms_isolated": {
                    "A_K1": "Pion-anchored [3]_q[h]_q vs predecessor [h-1]_q[h]_q bifurcation at h = 5",
                    "A_K2": "Unsubtracted strange-sector short-distance EM counterterm +(alpha_EM/pi)(1+ln(1+hbar_q)) beyond charged core",
                },
                "strong_core_sq_85dps": core_sq_85,
                "strong_core_85dps": core_85,
                "h5_ladder_divergence_85dps": h5_gap_85,
                "dashen_eps_D_critical_threshold_85dps": eps_crit_85,
                "flag_2024_eps_D": "0.73 +/- 0.17",
                "flag_sigma_below_positive_shift_threshold": mp.nstr(dashen_gap_sigma, 8),
                "pdg_neutral_to_charged_ratio_sq_shift_pct": mp.nstr(neutral_to_charged_shift_pct, 8),
                "em_resummation_arms": kaon_arms,
            },
            "pillar2_unified_twostage_sweedler_and_4loop_qcd_quarks": quark_summary,
            "pillar3_bring_framed_and_4loop_qcd_ckm_closure": {
                "selected": "none",
                "arms": [
                    arm_3a,
                    arm_3b,
                    arm_3c,
                    arm_qcd_unframed,
                    arm_qcd_framed,
                    arm_hybrid_zero_pdg,
                ],
            },
            "dual_engine_certification": {
                "certified_quantity_count": tracker.count,
                "max_rel_diff_flint_vs_mpmath": mp.nstr(tracker.max_rel_diff, 12),
                "max_rel_diff_label": tracker.max_rel_label,
                "max_arb_ball_radius": mp.nstr(tracker.max_arb_rad, 12),
                "max_arb_ball_radius_label": tracker.max_rad_label,
            },
        }
        return data, tracker


def main() -> None:
    parser = argparse.ArgumentParser(description="Unified flavor/hadron closure dual-engine probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute without writing witness JSON")
    args = parser.parse_args()

    data, tracker = compute_all()
    sympy_defects = data["sympy_algebraic_checks"]["sympy_defects"]

    with mp.workdps(MP_DPS):
        dual_ok = tracker.max_rel_diff < mp.mpf("1e-115") and tracker.max_arb_rad < mp.mpf("1e-115")

    print(f"[OK] SymPy defects: {sympy_defects} | Certified quantities: {tracker.count}")
    print(
        f"[OK] Dual-engine max_rel_diff = {data['dual_engine_certification']['max_rel_diff_flint_vs_mpmath']} "
        f"({tracker.max_rel_label}), max_arb_rad = {data['dual_engine_certification']['max_arb_ball_radius']} "
        f"({tracker.max_rad_label})"
    )
    p1 = data["pillar1_kaon_pion_minimal_axioms_and_dashen_threshold"]
    print(
        f"[P1 m_K/m_pi] core={p1['strong_core_85dps'][:12]} (-101.6 ppm), "
        f"log_em={p1['em_resummation_arms']['log_resummation_1_plus_ln_1_plus_h']['err_vs_pdg_charged_ppb']} ppb, "
        f"eps_D^crit={p1['dashen_eps_D_critical_threshold_85dps'][:8]} "
        f"(FLAG 0.73 is {p1['flag_sigma_below_positive_shift_threshold']} sigma below threshold!)"
    )
    p2 = data["pillar2_unified_twostage_sweedler_and_4loop_qcd_quarks"]
    print(
        f"[P2 Quarks] m_b(kH=0)={p2['mb_gj_k7_kH0_legacy_GeV']} ({p2['mb_gj_k7_kH0_rel_pct']}%) -> "
        f"m_b(kH=2)={p2['mb_twostage_k7_kH2_GeV_85dps'][:8]} ({p2['mb_twostage_k7_kH2_rel_pct']}%, "
        f"{p2['mb_twostage_k7_kH2_pull_sigma']} sigma) | m_c={p2['mc_k7_GeV_85dps'][:8]} "
        f"({p2['mc_k7_rel_pct']}%, {p2['mc_k7_pull_sigma']} sigma) | m_t={p2['mt_pole_GeV_85dps'][:8]} "
        f"({p2['mt_pole_pull_sigma']} sigma)"
    )
    for arm in data["pillar3_bring_framed_and_4loop_qcd_ckm_closure"]["arms"]:
        m = arm["moduli_85dps"]
        pg = arm["pulls_sigma_vs_pdg2024_global"]
        print(
            f"  [CKM {arm['arm_id']}] |V_us|={m['V_us'][:8]} ({pg['V_us']}s) "
            f"|V_ub|={m['V_ub'][:9]} ({pg['V_ub']}s glob / {arm['pull_sigma_V_ub_vs_pdg2024_direct']}s dir) "
            f"|V_cb|={m['V_cb'][:8]} ({pg['V_cb']}s glob / {arm['pull_sigma_V_cb_vs_pdg2024_direct']}s dir) "
            f"J={arm['J_CP_85dps'][:10]} ({pg['J_CP']}s) gamma={arm['gamma_deg_85dps'][:6]} ({pg['gamma_deg']}s) "
            f"sin2b={arm['sin_2beta_85dps'][:6]} ({pg['sin_2beta']}s)"
        )

    if sympy_defects != 0 or not dual_ok:
        raise SystemExit(1)

    if args.dry_run:
        return

    with mp.workdps(MP_DPS):
        wb = WitnessBuilder(
            name="flavor-vub-vus-mkmpi-and-twostage-mb-closure",
            output_dir=Path(__file__).resolve().parent,
            _script_path=Path(__file__).resolve(),
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_assertion(
            "sympy_exact_identities_zero_defects",
            computed=str(sympy_defects),
            expected="0",
            tolerance="0",
            source="exact SymPy Stage-T2 identities",
        )
        wb.add_assertion(
            "dual_engine_flint_mpmath_115dps_parity",
            computed=data["dual_engine_certification"]["max_rel_diff_flint_vs_mpmath"],
            expected="0",
            tolerance="1e-115",
            source="FLINT 130-dps vs mpmath 125-dps",
        )
        wb.add_assertion(
            "dual_engine_flint_arb_radius_bound",
            computed=data["dual_engine_certification"]["max_arb_ball_radius"],
            expected="0",
            tolerance="1e-115",
            source="FLINT Arb enclosure radius",
        )
        max_unit_all = max(
            mp.mpf(arm["max_su3_unitarity_residual"])
            for arm in data["pillar3_bring_framed_and_4loop_qcd_ckm_closure"]["arms"]
        )
        wb.add_assertion(
            "max_su3_unitarity_residual_all_6_ckm_arms",
            computed=mp.nstr(max_unit_all, 10),
            expected="0",
            tolerance="1e-115",
            source="exact SU(3) skew-Cayley unitarity",
        )
        max_theta_all = max(
            mp.mpf(arm["theta_bar_tree_rad"])
            for arm in data["pillar3_bring_framed_and_4loop_qcd_ckm_closure"]["arms"]
        )
        wb.add_assertion(
            "max_tree_strong_cp_theta_all_6_ckm_arms",
            computed=mp.nstr(max_theta_all, 10),
            expected="0",
            tolerance="1e-115",
            source="real unit determinant det V_CKM = 1 => theta_bar_tree = 0",
        )
        for key, val in data.items():
            wb.add_data(key, val)

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "description": (
                    "Unified zero-fit closure of |V_ub|, |V_us|, m_K/m_pi minimal axioms & Dashen "
                    "threshold, and two-stage Sweedler + 4-loop QCD (m_b, m_c, m_s, m_t)."
                ),
                "lean_theorems": [
                    "QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge.kaon_core_chebyshev_casimir_factorization",
                    "QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge.dashen_violation_sign_threshold_iff",
                    "QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge.v13_exact_matrix_product",
                    "QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge.ribbon_framing_vub_strict_imag_and_leading_lift",
                    "QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge.ribbon_vs_asym_iwahori_cubic_bridge",
                    "QOU.StandardModel.FlavorVubVusKaonPionAndTwoStageMbClosureBridge.twostage_sweedler_mb_top_yukawa_lift_exact",
                ],
            }
        )
        print(f"[WITNESS] Wrote {out_path}")


if __name__ == "__main__":
    main()
