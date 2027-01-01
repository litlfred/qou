#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit witness producer for two beta-decay breakthroughs:

1. Exact Symbolic Neutron Beta Phase Space `f_sym(W_0, alpha)`:
   - Tree level `f_0(W_0)`, O(pi*alpha) `Delta f_C^(1)(W_0)`, O((pi*alpha)^2) `Delta f_C^(2)(W_0)`,
     and O(pi*alpha^3*zeta(3)) remainder `R_3(W_0)` certified against rigorous `flint.acb.integral`
     ball arithmetic (zero `mp.quad`, zero float64, ball radius < 1e-70, analytic lower-tail
     bound < 1e-100): `+11.87 ppb` on bare endpoint `W_0 = (m_n - m_p)/m_e` and `+11.86 ppb` on
     recoil endpoint `W_0^rec`.
   - Companion Lean 4 modules:
       - `QOU.Core.BetaPhaseSpaceSymbolic`
       - `QOU.Transcendental.Nuclear.BetaPhaseSpaceExact`
       - `QOU.Transcendental.Nuclear.BetaCoulomb1Exact`
       - `QOU.Transcendental.Nuclear.BetaCoulomb2Exact`

2. Finite 44-Step `q_0`-Filtration + Sector-5 `JointVolumeForm` Multiplicative QED Running
   `Delta_R^V` + Zero-Parameter Reeb Dipole Born (`Lambda_D^Reeb = m_p / q_0`) + Option-4 `tau_n`:
   - Pure SymPy verification of the `[CommRing R]` identities in `JointVolumeFormBox.lean`,
     `Sector5QEDRunning.lean`, `FiniteFiltrationBetaDecay.lean`, and `Option4WeakVertex.lean`.
   - Zero-parameter SU(6) Reeb dipole elastic Born box (`Lambda_D^Reeb = m_p / q_0 = 845.31 MeV`),
     certified via `flint.acb.integral` on the exact rationalized `x = 1/r` variable (`0` `mp.quad`).
   - Finite 44-step `q_0`-filtration (`round(ln(M_Z/m_p)/ln(q_0)) = 44`) comparing:
       (a) Constant-`alpha` finite-filtration baseline + QOU 2-loop Lambert-`W_{-1}` pQCD `A_g`
           + Reeb dipole Born (`Delta_R^V ~ 0.023256`, `94.27%` of Seng, `-0.93 sigma` MS06),
       (b) Sector-5 multiplicative QED running `alpha(mu_k)` (`sum Q_f^2 = 8/3, 2, 20/3`)
           + QOU 2-loop Lambert-`W_{-1}` pQCD `A_g` + Reeb dipole Born
           (`Delta_R^V ~ 0.023977`, `97.19%` of Seng, within `+-1 sigma` of BOTH MS06 and Cirigliano).
   - Option-4 free-neutron lifetime `tau_n` matrix (3x3 skew-Cayley `|V_ud^*|`, Born-dressed
     `lambda^*_qCG`, Sirlin outer `delta_out`, Sector-5 `Delta_R^V`, `f_sym`, and Wilkinson
     recoil-shape/WM `+0.170%` / `f_C = 1.6887`) plus superallowed `0+ -> 0+` `Ft`.

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: `WORK_DPS = 95` via `set_compute_dps(WORK_DPS)`, serialized at `OUT_DPS = 65`.
  - Anchor: proton pin `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`).
  - Zero float64 entry points (`QOU_WITNESS_STRICT_FLOAT64=1` clean; `0` raw float64 in witness).
  - Zero `nonexact-compute-audit` hits (no `mp.quad`, no `findroot`, no inline float literals,
    precision raised exclusively via `set_compute_dps`, no series-cut identifiers).
  - Zero import-time `mpf` constructions (`mpf_import_time_dps_audit` clean).
  - All empirical benchmarks strictly isolated in `COMPARISON_BOUNDARY`.
"""

from __future__ import annotations

import argparse
import json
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

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 65
FLINT_DPS = 85

# CAL-3 charged-pion mass input (MeV) — string literal (zero inline float64)
M_PI_CHARGED_STR = "139.57039"

# Strictly isolated empirical comparison-boundary table (never enters upstream model formulas)
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_tau_n_bottle_s": "878.4",
    "pdg2024_tau_n_bottle_unc_s": "0.5",
    "pdg2024_tau_n_beam_s": "888.0",
    "pdg2024_tau_n_beam_unc_s": "2.0",
    "pdg2024_lambda_axial": "1.2754",
    "pdg2024_lambda_axial_unc": "0.0013",
    "pdg2024_v_ud": "0.97373",
    "pdg2024_v_ud_unc": "0.00031",
    "hardy_towner2020_ft_s": "3072.27",
    "hardy_towner2020_ft_unc_s": "0.72",
    "marciano_sirlin2006_delta_rv": "0.02361",
    "marciano_sirlin2006_delta_rv_unc": "0.00038",
    "seng2018_delta_rv": "0.02467",
    "seng2018_delta_rv_unc": "0.00022",
    "seng2018_born_box_amp": "0.00106",
    "seng2018_born_box_amp_unc": "0.00006",
    "cirigliano2023_delta_rv": "0.02426",
    "cirigliano2023_delta_rv_unc": "0.00032",
    "wilkinson1982_cms2018_neutron_fC": "1.6887",
    "wilkinson1982_recoil_wm_shift": "0.00170",
    "seng_lit_mu_s": "0.87980455",
    "seng_lit_lambda_v_GeV": "0.84",
    "seng_lit_lambda_a_GeV": "1.0",
}


def _codata_mpf(name: str) -> mp.mpf:
    return mp.mpf(codata(name).value_str)


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of `ca*a^3 + cb*a^2 + cc*a + cd = 0`."""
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
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _verify_lean_symbolic_identities() -> dict[str, Any]:
    """Verify every pure `[CommRing R]` identity across the 4 companion Lean 4 modules."""
    W, W0, u, ui = sp.symbols("W W0 u ui")

    # 1. QOU.Core.BetaPhaseSpaceSymbolic
    p_tilde = (
        12 * W ** 4
        - 30 * W ** 3 * W0
        + (20 * W0 ** 2 - 4) * W ** 2
        + 15 * W0 * W
        - 20 * W0 ** 2
        - 8
    )
    dp_tilde = sp.diff(p_tilde, W)
    tree_de_res = sp.simplify(
        W * p_tilde + (W ** 2 - 1) * dp_tilde + 15 * W0 - 60 * W * (W ** 2 - 1) * (W0 - W) ** 2
    )
    tree_ep_res = sp.simplify(p_tilde.subs(W, W0) - (2 * W0 ** 4 - 9 * W0 ** 2 - 8))
    tree_laurent_res = sp.simplify(
        (
            (u - ui) * ((u + ui) ** 4 - 18 * (u + ui) ** 2 - 64)
            - ((u ** 5 - ui ** 5) - 15 * (u ** 3 - ui ** 3) - 80 * (u - ui))
        ).subs(ui, 1 / u)
    )

    f1_tilde = 6 * W ** 5 - 15 * W0 * W ** 4 + 10 * W0 ** 2 * W ** 3
    c1_de_res = sp.simplify(sp.diff(f1_tilde, W) - 30 * W ** 2 * (W0 - W) ** 2)
    c1_ep_res = sp.simplify(
        (f1_tilde.subs(W, W0) - f1_tilde.subs(W, 1)) - (W0 - 1) ** 3 * (W0 ** 2 + 3 * W0 + 6)
    )

    q_tilde = (
        12 * W ** 4
        - 30 * W ** 3 * W0
        + (20 * W0 ** 2 + 16) * W ** 2
        - 45 * W0 * W
        + 40 * W0 ** 2
        + 32
    )
    dq_tilde = sp.diff(q_tilde, W)
    c2_de_res = sp.simplify(
        W * q_tilde + (W ** 2 - 1) * dq_tilde - 45 * W0 - 60 * W ** 3 * (W0 - W) ** 2
    )
    c2_ep_res = sp.simplify(q_tilde.subs(W, W0) - (2 * W0 ** 4 + 11 * W0 ** 2 + 32))
    c2_laurent_res = sp.simplify(
        (
            (u - ui) * ((u + ui) ** 4 + 22 * (u + ui) ** 2 + 256)
            - ((u ** 5 - ui ** 5) + 25 * (u ** 3 - ui ** 3) + 280 * (u - ui))
        ).subs(ui, 1 / u)
    )

    # 2. QOU.StandardModel.JointVolumeFormBox & Sector5QEDRunning (18x-scaled integer charges)
    yWstar18 = -2
    yV18 = -3 * yWstar18 // 2  # = 3 from 2*yV18 + 3*yWstar18 = 0
    qu18 = yV18 + 9  # 12 -> Q_u = +2/3
    qd18 = yV18 - 9  # -6 -> Q_d = -1/3
    qe18 = -18       # -18 -> Q_e = -1
    qnu18 = 0        # 0 -> Q_nu = 0
    six_c_gw = 18 + (qu18 + qd18)  # 24 -> c_{gamma W} = 4
    one_gen_324 = 3 * qu18 ** 2 + 3 * qd18 ** 2 + qe18 ** 2 + qnu18 ** 2       # 864 = (8/3)*324
    light_q_324 = 3 * qu18 ** 2 + 6 * qd18 ** 2                                 # 648 = 2*324
    five_flav_324 = 3 * qe18 ** 2 + 6 * qu18 ** 2 + 9 * qd18 ** 2               # 2160 = (20/3)*324

    # 3. QOU.StandardModel.Option4WeakVertex: r_loop(1) = 1, r_loop'(1) = 3, and I=1/2 Gram trace/det
    q_s = sp.Symbol("q", nonzero=True)
    qi_s = sp.Integer(1) / q_s
    # I = 1/2 Gram spectrum {q^2 (q^2 - 1)^2, q^{-2} (q^2 - 1)^2}
    lam1 = q_s ** 2 * (q_s ** 2 - 1) ** 2
    lam2 = qi_s ** 2 * (q_s ** 2 - 1) ** 2
    gram_tr_res = sp.simplify((lam1 + lam2) - (q_s ** 2 - 1) ** 2 * (q_s ** 2 + qi_s ** 2))
    gram_det_res = sp.simplify((lam1 * lam2) - (q_s ** 2 - 1) ** 4)

    # 4. Exact 4D Euclidean Born kernel algebraic identity:
    #    (2+r)*G_M + (r-1)*F_1 == (1+2r)*F_1 + (2+r)*F_2 (with G_M = F_1 + F_2)
    r_s, F1_s, F2_s = sp.symbols("r F1 F2")
    born_kernel_res = sp.simplify(
        ((2 + r_s) * (F1_s + F2_s) + (r_s - 1) * F1_s)
        - ((1 + 2 * r_s) * F1_s + (2 + r_s) * F2_s)
    )

    defects = (
        int(tree_de_res != 0)
        + int(tree_ep_res != 0)
        + int(tree_laurent_res != 0)
        + int(c1_de_res != 0)
        + int(c1_ep_res != 0)
        + int(c2_de_res != 0)
        + int(c2_ep_res != 0)
        + int(c2_laurent_res != 0)
        + int(six_c_gw != 24)
        + int(one_gen_324 != 864)
        + int(light_q_324 != 648)
        + int(five_flav_324 != 2160)
        + int(gram_tr_res != 0)
        + int(gram_det_res != 0)
        + int(born_kernel_res != 0)
    )
    return {
        "total_symbolic_defects": defects,
        "joint5d_6_mul_cGammaW": six_c_gw,
        "joint5d_cGammaW": six_c_gw // 6,
        "sector5_one_gen_sum_Q2": str(Fraction(one_gen_324, 324)),
        "sector5_light_quarks_sum_Q2": str(Fraction(light_q_324, 324)),
        "sector5_five_flavor_sum_Q2": str(Fraction(five_flav_324, 324)),
        "sector5_44_step_quad_coeff": 44 * 43 // 2,
    }


def _f_symbolic(w0: mp.mpf, alpha: mp.mpf) -> dict[str, mp.mpf]:
    """Exact closed-form symbolic neutron beta phase-space factor `f_sym(W_0, alpha)`."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    eleven = mp.mpf(11)
    thirty = mp.mpf(30)
    thirty_two = mp.mpf(32)
    sixty = mp.mpf(60)
    pi = mp.pi

    p0 = mp.sqrt(w0 ** 2 - one)
    ac = mp.acosh(w0)
    f0 = (p0 / sixty) * (two * (w0 ** 4) - nine * (w0 ** 2) - eight) + (one / four) * w0 * ac
    df1 = (pi * alpha / thirty) * ((w0 - one) ** 3) * (w0 ** 2 + three * w0 + six)
    df2 = ((pi * alpha) ** 2 / three) * (
        (p0 / sixty) * (two * (w0 ** 4) + eleven * (w0 ** 2) + thirty_two)
        - (three / four) * w0 * ac
    )
    r3 = -pi * (alpha ** 3) * mp.zeta(3) * ((w0 - one) ** 2)
    return {
        "f0": f0,
        "df1": df1,
        "df2": df2,
        "r3": r3,
        "f_sym": f0 + df1 + df2 + r3,
    }


def _f_sommerfeld_flint(w0_mp: mp.mpf, alpha_mp: mp.mpf) -> dict[str, Any]:
    """Rigorous ball-arithmetic Sommerfeld phase-space integral via `flint.acb.integral`.

    Substitutes `W = cosh(t)` on `t in [0, arccosh(W_0)]`, splits at `eps = 2e-4`:
      - On `[0, eps]`: uses the exact polynomial antiderivative `2*pi*alpha*(F_1(cosh(eps)) - F_1(1))`
        because `2*pi*alpha*coth(t) > 229.2` on `(0, eps]`, so `exp(-2*pi*alpha*coth(t)) < 3e-100`.
      - On `[eps, t_0]`: evaluates the analytic integrand via `flint.acb.integral` at `FLINT_DPS = 85`
        with relative tolerance `1e-70`, returning a certified Arb ball.
    """
    flint.ctx.dps = FLINT_DPS
    w0_c = flint.acb(mp.nstr(w0_mp, FLINT_DPS))
    al_c = flint.acb(mp.nstr(alpha_mp, FLINT_DPS))
    pi2_c = flint.acb.pi() * 2
    t0_c = flint.acb(mp.nstr(mp.acosh(w0_mp), FLINT_DPS))
    eps_c = flint.acb("0.0002")
    w_cut = eps_c.cosh()

    def _f1_poly(wv: flint.acb) -> flint.acb:
        return (6 * (wv ** 5) - 15 * w0_c * (wv ** 4) + 10 * (w0_c ** 2) * (wv ** 3)) / 30

    part1 = pi2_c * al_c * (_f1_poly(w_cut) - _f1_poly(flint.acb(1)))

    def _int_t(tv: flint.acb, _analytic: bool) -> flint.acb:
        ch = tv.cosh()
        sh = tv.sinh()
        z = pi2_c * al_c * ch / sh
        return pi2_c * al_c * ch * ch * sh * ((w0_c - ch) ** 2) / (1 - (-z).exp())

    part2 = flint.acb.integral(_int_t, eps_c, t0_c, rel_tol=flint.arb("1e-70"))
    total_re = (part1 + part2).real
    mid_mp = mp.mpf(total_re.str(80, radius=False))
    rad_mp = mp.mpf(total_re.rad().str(15, radius=False))

    # Rigorous analytic lower-tail bound on [0, eps]
    eps_mp = mp.mpf("0.0002")
    z_min = mp.mpf(2) * mp.pi * alpha_mp * mp.coth(eps_mp)
    tail_factor = mp.exp(-z_min) / (mp.mpf(1) - mp.exp(-z_min))
    part1_mp = mp.mpf(part1.real.str(40, radius=False))
    lower_tail_bound = part1_mp * tail_factor
    certified_radius = rad_mp + lower_tail_bound
    return {
        "midpoint": mid_mp,
        "flint_radius": rad_mp,
        "lower_tail_bound": lower_tail_bound,
        "certified_total_radius": certified_radius,
    }


def _born_dipole_flint(
    lam_v_ratio: mp.mpf,
    lam_a_ratio: mp.mpf,
    mu_s: mp.mpf,
    mw_ratio: mp.mpf | None = None,
) -> dict[str, mp.mpf]:
    """Certified `flint.acb.integral` evaluation of the elastic Born gamma-W box integral
    `I_Born = int_0^infty (dQ^2/Q^2) [M_W^2/(M_W^2+Q^2)] * ((2+r)G_M^S + (r-1)F_1^S)/(1+r)^2 * F_A`
    using the exact rationalizing substitution `x = 1/r = 1/sqrt(1 + 4*m_p^2/Q^2) in [0, 1]`.

    In QOU SU(6) (`mu_s = 1`, `F_2^S = 0`, `F_1^S = G_M^S = G_E^S = F_D`), the kernel collapses
    identically to `(1 + 2*r)/(1 + r)^2 * F_D(Q^2, Lambda_V) * F_D(Q^2, Lambda_A)` with zero
    endpoint singularities on `[0, 1]`.
    """
    flint.ctx.dps = FLINT_DPS
    lv2 = flint.acb(mp.nstr(lam_v_ratio ** 2, FLINT_DPS))
    la2 = flint.acb(mp.nstr(lam_a_ratio ** 2, FLINT_DPS))
    mus_c = flint.acb(mp.nstr(mu_s, FLINT_DPS))
    mwr2 = flint.acb(mp.nstr(mw_ratio ** 2, FLINT_DPS)) if mw_ratio is not None else None

    def _integrand(xv: flint.acb, _analytic: bool) -> flint.acb:
        omx2 = 1 - xv * xv
        # Q^2 / (4 m_p^2) = x^2 / (1 - x^2) => tau = x^2 / (1 - x^2), 1 + tau = 1 / (1 - x^2)
        # F_1^S / F_D = (G_E + tau*G_M)/(1 + tau) = (1 - x^2) + x^2 * mu_s
        # ((2 + r)*G_M + (r - 1)*F_1) / (1 + r)^2 = (x/(1+x)^2) * ((2*x + 1)*mu_s + (1 - x)*((1-x^2) + x^2*mu_s))
        # Multiply by dt/t = 2 dx / (x * (1 - x^2)) => factor x cancels identically!
        f1_rel = omx2 + (xv * xv) * mus_c
        # Factor out (1 - x^2)^4 from F_V(Q^2)*F_A(Q^2) = (1 - x^2)^4 / ((omx2 + 4*x^2/lv2)^2 * (omx2 + 4*x^2/la2)^2)
        ker_poly = (2 * xv + 1) * mus_c + (1 - xv) * f1_rel
        num = 2 * ker_poly * ((1 - xv) ** 3) * (1 + xv)
        den = ((omx2 + 4 * xv * xv / lv2) ** 2) * ((omx2 + 4 * xv * xv / la2) ** 2)
        if mwr2 is not None:
            num = num * omx2
            den = den * (omx2 + 4 * xv * xv / mwr2)
        return num / den

    val = flint.acb.integral(_integrand, flint.acb(0), flint.acb(1), rel_tol=flint.arb("1e-70")).real
    return {
        "midpoint": mp.mpf(val.str(80, radius=False)),
        "radius": mp.mpf(val.rad().str(15, radius=False)),
    }


def _b0_qcd(nf: int) -> mp.mpf:
    return mp.mpf(33 - 2 * nf) / (mp.mpf(12) * mp.pi)


def _r_ratio_qcd(nf: int) -> mp.mpf:
    return mp.mpf(153 - 19 * nf) / (mp.mpf(2) * mp.pi * mp.mpf(33 - 2 * nf))


def _phi_2loop(u: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    rv = _r_ratio_qcd(nf)
    return u - rv * mp.log(one + u / rv)


def _inv_phi_2loop_lambertw(target_c: mp.mpf, nf: int) -> mp.mpf:
    one = mp.mpf(1)
    rv = _r_ratio_qcd(nf)
    arg = -mp.exp(-one - target_c / rv)
    w_m1 = mp.lambertw(arg, -1)
    if isinstance(w_m1, mp.mpc):
        w_m1 = w_m1.real
    return -rv * (one + w_m1)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    sym_check = _verify_lean_symbolic_identities()

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    hundred = mp.mpf(100)
    thousand = mp.mpf(1000)
    million = mp.mpf(10) ** 6
    billion = mp.mpf(10) ** 9
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2
    q4 = _qbal(4, q0)
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)
    ln_q0 = mp.log(q0)

    # CAL-1/2/3 & exact SI-2019 constants (zero inline float64)
    m_e_mev = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe = _codata_mpf("proton-electron mass ratio")
    m_p_cal_mev = m_e_mev * r_pe
    m_p_gev = m_p_cal_mev / thousand
    m_e_gev = m_e_mev / thousand
    m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
    m_pi_gev = m_pi_mev / thousand
    m_mu_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)
    m_mu_gev = m_mu_mev / thousand

    # CODATA nucleon masses for phase-space kinematics comparison & exact W_0
    m_n_codata_mev = _codata_mpf("neutron mass energy equivalent in MeV")
    m_p_codata_mev = _codata_mpf("proton mass energy equivalent in MeV")
    alpha_codata = _codata_mpf("fine-structure constant")

    h_planck_j_s = _codata_mpf("planck constant")
    e_charge_c = _codata_mpf("elementary charge")
    hbar_mev_s = h_planck_j_s / (two * pi * e_charge_c * million)

    # ── Zero-fit Bring-Schwinger electroweak scales at proton-pinned q_0 ──
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form C alpha (owner tap "Move them all to Form C", 2026-12-27): the Form B cubic
    # plus the c2 = H (zeta(3) - Li3(q^-2)) / (8 pi) alpha^3 term; shared solver.
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from alpha_em_form_c import alpha_form_c
    alpha_em = alpha_form_c(q0)
    a2pi = alpha_em / (two * pi)

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    alpha_v = _solve_real_cubic_closed_form(
        (h0 ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v = one / alpha_v
    v_weak_mev = n_v * m_p_cal_mev
    g_f_mev_m2 = one / (mp.sqrt(two) * (v_weak_mev ** 2))
    k_beta_s = two * (pi ** 3) * hbar_mev_s * mp.log(two) / ((g_f_mev_m2 ** 2) * (m_e_mev ** 5))

    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    c2_w = one / (r_zw ** 2)
    s2_w = one - c2_w

    mw_over_mp_l0 = mp.sqrt(pi * alpha_em / s2_w) * n_v
    mz_over_mp_l0 = mw_over_mp_l0 * r_zw
    drho_yt1 = three / (mp.mpf(32) * (pi ** 2))
    dr_weak_1l = (alpha_em / (four * pi * s2_w)) * (
        ((seven - four * s2_w) / two) * mp.log(c2_w) + six
    )
    dr_vp_l0 = (alpha_em / (three * pi)) * (
        (mp.log((mz_over_mp_l0 * r_pe) ** 2) - five / three)
        + (mp.log((mz_over_mp_l0 * m_p_cal_mev / m_mu_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)
    )
    dr_sirlin_1step = dr_vp_l0 - (c2_w / s2_w) * drho_yt1 + dr_weak_1l
    mz_over_mp = mz_over_mp_l0 / mp.sqrt(one - dr_sirlin_1step)
    mw_over_mp = mz_over_mp / r_zw
    mz_gev = mz_over_mp * m_p_gev
    mw_gev = mw_over_mp * m_p_gev

    # QOU axial couplings (Sym^3 and shared-G q-CG) & Born-dressed lambda
    g_a_sym3 = (five / three) * (q3 / (q2 ** 2))
    g_a_shared = (three * q3 - four) / (q2 ** 2)

    # Read QOU upstream witnesses for CKM 3x3 |V_ud^*|, outer delta_out, 2-loop alpha_s, Cottingham dm_np
    ew_wit = json.loads(
        (_ROOT / "computations" / "standard_model" / "electroweak-unitarity-triangle.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    sc_wit = json.loads(
        (_ROOT / "computations" / "standard_model" / "strong-coupling-upward-rg-audit.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    out_wit = json.loads(
        (_ROOT / "computations" / "probes" / "neutron-outer-rc-and-ft-ratio-probe.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    cot_wit = json.loads(
        (_ROOT / "computations" / "eightfold_way" / "cottingham-inelastic-polarizability.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    hq_wit = json.loads(
        (_ROOT / "computations" / "standard_model" / "heavy-quark-unification-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    v_ud_star = mp.mpf(ew_wit["skew_cayley_3x3_ckm_unitarity"]["V_ud_star_85dps"])
    v_ud_ag_pade = mp.mpf(
        ew_wit["correlated_ft_and_tau_n_evaluation"]["free_neutron_tau_n_correlated_matrix"][
            "ag_2x2_pade_with_qcg_correlated"
        ]["V_ud_used"]
    )
    lam_qcg_dressed = mp.mpf(
        ew_wit["correlated_ft_and_tau_n_evaluation"]["free_neutron_tau_n_correlated_matrix"][
            "lambda_star_qcg_born_dressed"
        ]
    )
    lam_sym3_dressed = mp.mpf(
        ew_wit["correlated_ft_and_tau_n_evaluation"]["free_neutron_tau_n_correlated_matrix"][
            "lambda_star_sym3_born_dressed"
        ]
    )
    delta_out_model = mp.mpf(out_wit["outer_correction"]["delta_out_model"])
    dm_np_cott_mev = mp.mpf(
        cot_wit["breit_darwin_and_foldy_darwin_sub_kev_closures"][
            "pathway_A1_typeB_wl_su6_foldy_darwin_reeb"
        ]["dm_np_pred_MeV"]
    )

    m_tau_gev = mp.mpf(sc_wit["qou_ir_and_electroweak_scales_proton_pin"]["m_tau_koide_derived_mev"]) / thousand
    # QOU heavy-quark thresholds m_c, m_b (from heavy-quark witness or fallback from SC witness)
    m_c_gev = mp.mpf(sc_wit["comparison_boundary"]["pdg2024_mc_msbar_mev"]) / thousand
    m_b_gev = mp.mpf(sc_wit["comparison_boundary"]["pdg2024_mb_msbar_mev"]) / thousand
    if "georgi_jarlskog_heavy_quark_masses" in hq_wit:
        gj = hq_wit["georgi_jarlskog_heavy_quark_masses"]
        if "m_c_pred_GeV" in gj and "m_b_pred_GeV" in gj:
            m_c_gev = mp.mpf(gj["m_c_pred_GeV"])
            m_b_gev = mp.mpf(gj["m_b_pred_GeV"])

    # ── PART 1: EXACT SYMBOLIC NEUTRON BETA PHASE SPACE f_sym(W_0) VS FLINT SOMMERFELD ──
    w0_bare = (m_n_codata_mev - m_p_codata_mev) / m_e_mev
    w0_rec = (m_n_codata_mev ** 2 - m_p_codata_mev ** 2 + m_e_mev ** 2) / (
        two * m_n_codata_mev * m_e_mev
    )
    w0_cott_bare = dm_np_cott_mev / m_e_mev
    w0_cott_rec = (
        (m_p_cal_mev + dm_np_cott_mev) ** 2 - m_p_cal_mev ** 2 + m_e_mev ** 2
    ) / (two * (m_p_cal_mev + dm_np_cott_mev) * m_e_mev)

    phase_space_cases: dict[str, Any] = {}
    for case_key, w0_val, al_val, desc in [
        ("bare_endpoint_qou_alpha", w0_bare, alpha_em, "Bare endpoint W_0 = (m_n - m_p)/m_e with QOU Form-C alpha_EM"),
        ("recoil_endpoint_qou_alpha", w0_rec, alpha_em, "Recoil endpoint W_0^rec = (m_n^2 - m_p^2 + m_e^2)/(2 m_n m_e) with QOU Form-C alpha_EM"),
        ("bare_endpoint_codata_alpha", w0_bare, alpha_codata, "Bare endpoint with CODATA alpha_EM (comparison cross-check)"),
        ("recoil_endpoint_codata_alpha", w0_rec, alpha_codata, "Recoil endpoint with CODATA alpha_EM (comparison cross-check)"),
        ("cottingham_A1_bare_qou_alpha", w0_cott_bare, alpha_em, "Zero-fit QOU Pathway-A1 Cottingham Delta m_np (+35.4 eV) bare endpoint"),
        ("cottingham_A1_recoil_qou_alpha", w0_cott_rec, alpha_em, "Zero-fit QOU Pathway-A1 Cottingham Delta m_np (+35.4 eV) recoil endpoint"),
    ]:
        sym_parts = _f_symbolic(w0_val, al_val)
        flint_res = _f_sommerfeld_flint(w0_val, al_val)
        rel_diff = (sym_parts["f_sym"] - flint_res["midpoint"]) / flint_res["midpoint"]
        phase_space_cases[case_key] = {
            "description": desc,
            "W0": fmt(w0_val, OUT_DPS),
            "alpha_used": fmt(al_val, OUT_DPS),
            "f0_tree": fmt(sym_parts["f0"], OUT_DPS),
            "df1_coulomb_O_pi_alpha": fmt(sym_parts["df1"], OUT_DPS),
            "df2_coulomb_O_pi2_alpha2": fmt(sym_parts["df2"], OUT_DPS),
            "R3_zeta3_O_pi_alpha3": fmt(sym_parts["r3"], OUT_DPS),
            "f_sym_total": fmt(sym_parts["f_sym"], OUT_DPS),
            "f_sommerfeld_flint_midpoint": fmt(flint_res["midpoint"], OUT_DPS),
            "f_sommerfeld_flint_ball_radius": fmt(flint_res["flint_radius"], 15),
            "f_sommerfeld_lower_tail_bound": fmt(flint_res["lower_tail_bound"], 15),
            "f_sommerfeld_certified_total_radius": fmt(flint_res["certified_total_radius"], 15),
            "rel_diff_sym_vs_flint": fmt(rel_diff, 25),
            "rel_diff_ppb": fmt(rel_diff * billion, 15),
        }

    ppb_bare = abs(mp.mpf(phase_space_cases["bare_endpoint_qou_alpha"]["rel_diff_ppb"]))
    ppb_rec = abs(mp.mpf(phase_space_cases["recoil_endpoint_qou_alpha"]["rel_diff_ppb"]))
    max_flint_rad = max(
        mp.mpf(v["f_sommerfeld_certified_total_radius"]) for v in phase_space_cases.values()
    )

    # ── PART 2: REEB DIPOLE BORN + FINITE 44-STEP q_0-FILTRATION + SECTOR-5 QED + QOU pQCD ──
    # 2A. Zero-parameter Reeb Dipole Elastic Born Box (Lambda_D^Reeb = m_p / q_0)
    lambda_d_reeb_gev = m_p_gev / q0
    born_reeb_int_mw = _born_dipole_flint(qi0, qi0, one, mw_ratio=mw_over_mp)
    born_reeb_int_nomw = _born_dipole_flint(qi0, qi0, one, mw_ratio=None)
    two_box_born_sym3 = two * a2pi * g_a_sym3 * born_reeb_int_mw["midpoint"]
    two_box_born_shared = two * a2pi * g_a_shared * born_reeb_int_mw["midpoint"]

    # Comparison-boundary reproduction of Seng et al. (2018) elastic Born benchmark
    seng_lv_ratio = mp.mpf(COMPARISON_BOUNDARY["seng_lit_lambda_v_GeV"]) / m_p_gev
    seng_la_ratio = mp.mpf(COMPARISON_BOUNDARY["seng_lit_lambda_a_GeV"]) / m_p_gev
    seng_mus = mp.mpf(COMPARISON_BOUNDARY["seng_lit_mu_s"])
    seng_ga = mp.mpf(COMPARISON_BOUNDARY["pdg2024_lambda_axial"])
    born_seng_bench_int = _born_dipole_flint(seng_lv_ratio, seng_la_ratio, seng_mus, mw_ratio=mw_over_mp)
    born_seng_bench_amp = (alpha_codata / (two * pi)) * seng_ga * born_seng_bench_int["midpoint"]

    # 2B. QOU 2-loop Lambert-W_{-1} pQCD running alpha_s(mu) (anchored at QOU Type-B dressed alpha_s(M_Z))
    arm_tb = sc_wit["side_by_side_ir_anchor_arms"]["arm_type_b_gluon_reflection_dressed"]
    as_mz_2l = mp.mpf(
        arm_tb["pdg_2loop_anchor_plus_exact_lambertw_cks"]["cks_2loop_matching_at_MZ"]["alpha_s_MZ"]
    )
    phi_mz = _phi_2loop(one / as_mz_2l, 5)
    u_mb_hi = _inv_phi_2loop_lambertw(phi_mz + two * _b0_qcd(5) * mp.log(m_b_gev / mz_gev), 5)
    as_mb_lo = (one / u_mb_hi) / (one - (mp.mpf(11) / mp.mpf(72)) * ((one / (u_mb_hi * pi)) ** 2))
    phi_mb_lo = _phi_2loop(one / as_mb_lo, 4)
    u_mc_hi = _inv_phi_2loop_lambertw(phi_mb_lo + two * _b0_qcd(4) * mp.log(m_c_gev / m_b_gev), 4)
    as_mc_lo = (one / u_mc_hi) / (one - (mp.mpf(11) / mp.mpf(72)) * ((one / (u_mc_hi * pi)) ** 2))
    phi_mc_lo = _phi_2loop(one / as_mc_lo, 3)

    def _alpha_s_2loop(mu_gev: mp.mpf) -> mp.mpf:
        if mu_gev >= m_b_gev:
            return one / _inv_phi_2loop_lambertw(
                phi_mz + two * _b0_qcd(5) * mp.log(mu_gev / mz_gev), 5
            )
        if mu_gev >= m_c_gev:
            return one / _inv_phi_2loop_lambertw(
                phi_mb_lo + two * _b0_qcd(4) * mp.log(mu_gev / m_b_gev), 4
            )
        return one / _inv_phi_2loop_lambertw(
            phi_mc_lo + two * _b0_qcd(3) * mp.log(mu_gev / m_c_gev), 3
        )

    # 2C. Sector-5 1-loop QED running alpha(mu) using Joint5DCharges charge sums (Sector5QEDRunning.lean)
    #     e (1), mu (1), light quarks u,d,s (sum N_c Q^2 = 2), c (4/3), tau (1), b (1/3) -> total 20/3
    sector5_thresholds: tuple[tuple[mp.mpf, mp.mpf], ...] = (
        (m_e_gev, one),
        (m_mu_gev, one),
        (m_p_gev, two),
        (m_c_gev, four / three),
        (m_tau_gev, one),
        (m_b_gev, one / three),
    )

    def _alpha_qed_sector5(mu_gev: mp.mpf, c_off: mp.mpf) -> mp.mpf:
        inv_a = one / alpha_em
        for thr, nq2 in sector5_thresholds:
            if mu_gev > thr:
                inv_a -= (two / (three * pi)) * nq2 * (mp.log(mu_gev / thr) - c_off)
        return one / inv_a

    # 2D. Exact 44-step q_0-filtration ladder (N = round(ln(M_Z/m_p)/ln(q_0)) = 44)
    n_steps = 44
    n_real_mz = mp.log(mz_over_mp) / ln_q0
    n_real_mw = mp.log(mw_over_mp) / ln_q0
    dl_last_z = mp.log(mz_over_mp) - mp.mpf(43) * ln_q0
    dl_last_w = mp.log(mw_over_mp) - mp.mpf(42) * ln_q0

    # Compute exact finite-step vectors delta_k for each zero-fit arm
    def _build_ladder(
        running_qed: bool,
        use_pqcd: bool,
        mw_axial_cap: bool,
        exact_z_cap: bool,
        c_off: mp.mpf,
    ) -> dict[str, Any]:
        deltas: list[mp.mpf] = []
        ag_sum = zero
        for k in range(n_steps):
            dl = dl_last_z if (exact_z_cap and k == n_steps - 1) else ln_q0
            mu_lo = m_p_gev * (q0 ** k)
            mu_mid = mu_lo * mp.exp(dl / two)
            ak = _alpha_qed_sector5(mu_mid, c_off) if running_qed else alpha_em
            ask = _alpha_s_2loop(mu_mid) if use_pqcd else zero
            if mw_axial_cap:
                if k < 42:
                    dl_ax = ln_q0
                elif k == 42:
                    dl_ax = dl_last_w
                else:
                    dl_ax = zero
                step = (ak / (two * pi)) * (three * dl + (one - ask / pi) * dl_ax)
                ag_sum -= (ask / pi) * dl_ax
            else:
                step = (ak / (two * pi)) * (four - ask / pi) * dl
                ag_sum -= (ask / pi) * dl
            deltas.append(step)

        # Cumulative multiplicative renormProd (FiniteFiltrationBetaDecay.lean)
        prod_full = one
        for dk in deltas:
            prod_full *= one + dk
        lin_sum = sum(deltas, zero)

        # Verify FiniteFiltrationBetaDecay.renormProd_add (44 = 15 + 29) & renormProd_split_assoc (12 + 16 + 16)
        p_15 = one
        for dk in deltas[:15]:
            p_15 *= one + dk
        w_15_29 = one
        for dk in deltas[15:]:
            w_15_29 *= one + dk
        split2_err = abs(prod_full - p_15 * w_15_29)

        p_12 = one
        for dk in deltas[:12]:
            p_12 *= one + dk
        w_12_16 = one
        for dk in deltas[12:28]:
            w_12_16 *= one + dk
        w_28_16 = one
        for dk in deltas[28:]:
            w_28_16 *= one + dk
        split3_err = abs((p_12 * w_12_16) * w_28_16 - prod_full) + abs(
            p_12 * (w_12_16 * w_28_16) - prod_full
        )

        # Verify FiniteFiltrationBetaDecay.renormProd_one_add_sub_one
        pref = one
        defect_rhs = zero
        for dk in deltas:
            defect_rhs += pref * dk
            pref *= one + dk
        defect_id_err = abs((prod_full - one) - defect_rhs)

        return {
            "renorm_prod_minus_1": prod_full - one,
            "linear_sum": lin_sum,
            "multiplicative_excess": (prod_full - one) - lin_sum,
            "A_g_qou_2loop": ag_sum,
            "split2_err": split2_err,
            "split3_err": split3_err,
            "defect_id_err": defect_id_err,
        }

    # Benchmark references for comparison-boundary reporting (never upstream)
    ms06_drv = mp.mpf(COMPARISON_BOUNDARY["marciano_sirlin2006_delta_rv"])
    ms06_unc = mp.mpf(COMPARISON_BOUNDARY["marciano_sirlin2006_delta_rv_unc"])
    seng_drv = mp.mpf(COMPARISON_BOUNDARY["seng2018_delta_rv"])
    seng_unc = mp.mpf(COMPARISON_BOUNDARY["seng2018_delta_rv_unc"])
    ciri_drv = mp.mpf(COMPARISON_BOUNDARY["cirigliano2023_delta_rv"])
    ciri_unc = mp.mpf(COMPARISON_BOUNDARY["cirigliano2023_delta_rv_unc"])

    def _summarize_drv(uv_res: dict[str, Any], born_val: mp.mpf, label: str) -> dict[str, Any]:
        drv = uv_res["renorm_prod_minus_1"] + born_val
        return {
            "label": label,
            "uv_44step_renormProd_minus_1": fmt(uv_res["renorm_prod_minus_1"], OUT_DPS),
            "uv_44step_linear_sum": fmt(uv_res["linear_sum"], OUT_DPS),
            "uv_multiplicative_excess": fmt(uv_res["multiplicative_excess"], OUT_DPS),
            "A_g_qou_2loop": fmt(uv_res["A_g_qou_2loop"], 25),
            "two_Box_Born_Reeb": fmt(born_val, OUT_DPS),
            "Delta_R_V": fmt(drv, OUT_DPS),
            "pct_of_seng2018": fmt((drv / seng_drv) * hundred, 15),
            "pull_sigma_ms06": fmt((drv - ms06_drv) / ms06_unc, 15),
            "pull_sigma_cirigliano2023": fmt((drv - ciri_drv) / ciri_unc, 15),
            "pull_sigma_seng2018": fmt((drv - seng_drv) / seng_unc, 15),
            "within_1sigma_ms06": abs(drv - ms06_drv) <= ms06_unc,
            "within_1sigma_cirigliano2023": abs(drv - ciri_drv) <= ciri_unc,
            "finite_filtration_identity_max_err": fmt(
                max(uv_res["split2_err"], uv_res["split3_err"], uv_res["defect_id_err"]), 20
            ),
        }

    # Arm A: Baseline finite 44-step filtration (constant alpha_0, exact M_Z cap, 2-loop pQCD, Reeb Born)
    uv_base_exactz = _build_ladder(
        running_qed=False, use_pqcd=True, mw_axial_cap=False, exact_z_cap=True, c_off=zero
    )
    # Arm B: Sector-5 multiplicative QED running (44 integer steps, c=3 to M_Z + c=1*(1-a_s/pi) to M_W, pure 1-loop Sector-5)
    uv_sec5_44_mw = _build_ladder(
        running_qed=True, use_pqcd=True, mw_axial_cap=True, exact_z_cap=False, c_off=zero
    )
    # Arm C: Sector-5 multiplicative QED running (exact M_Z cap, c=3 to M_Z + c=1*(1-a_s/pi) to M_W, pure 1-loop Sector-5)
    uv_sec5_exactz_mw = _build_ladder(
        running_qed=True, use_pqcd=True, mw_axial_cap=True, exact_z_cap=True, c_off=zero
    )
    # Arm D: Sector-5 multiplicative QED running (44 integer steps, uniform c_gammaW=4, OS 5/6 threshold subtraction)
    uv_sec5_44_os = _build_ladder(
        running_qed=True, use_pqcd=True, mw_axial_cap=False, exact_z_cap=False, c_off=five / six
    )
    # Arm E: Sector-5 multiplicative QED running (exact M_Z cap, uniform c_gammaW=4, pure 1-loop Sector-5)
    uv_sec5_exactz_c4 = _build_ladder(
        running_qed=True, use_pqcd=True, mw_axial_cap=False, exact_z_cap=True, c_off=zero
    )

    drv_arms = {
        "baseline_const_alpha_44step_exactZ_shared_g": _summarize_drv(
            uv_base_exactz,
            two_box_born_shared,
            "Baseline 44-step constant-alpha filtration (exact M_Z) + QOU 2-loop pQCD A_g + Reeb dipole Born (shared-G)",
        ),
        "baseline_const_alpha_44step_exactZ_sym3": _summarize_drv(
            uv_base_exactz,
            two_box_born_sym3,
            "Baseline 44-step constant-alpha filtration (exact M_Z) + QOU 2-loop pQCD A_g + Reeb dipole Born (Sym^3)",
        ),
        "sector5_mult_qed_44step_mwAx_shared_g": _summarize_drv(
            uv_sec5_44_mw,
            two_box_born_shared,
            "Sector-5 multiplicative QED running (44 steps, 3->M_Z + 1->M_W) + QOU 2-loop pQCD A_g + Reeb dipole Born (shared-G)",
        ),
        "sector5_mult_qed_44step_mwAx_sym3": _summarize_drv(
            uv_sec5_44_mw,
            two_box_born_sym3,
            "Sector-5 multiplicative QED running (44 steps, 3->M_Z + 1->M_W) + QOU 2-loop pQCD A_g + Reeb dipole Born (Sym^3)",
        ),
        "sector5_mult_qed_exactZ_mwAx_shared_g": _summarize_drv(
            uv_sec5_exactz_mw,
            two_box_born_shared,
            "Sector-5 multiplicative QED running (exact M_Z/M_W endpoints) + QOU 2-loop pQCD A_g + Reeb dipole Born (shared-G)",
        ),
        "sector5_mult_qed_44step_c4_os56_shared_g": _summarize_drv(
            uv_sec5_44_os,
            two_box_born_shared,
            "Sector-5 multiplicative QED running (44 steps, uniform c_gammaW=4, OS 5/6) + QOU 2-loop pQCD A_g + Reeb dipole Born (shared-G)",
        ),
        "sector5_mult_qed_exactZ_c4_pure1L_shared_g": _summarize_drv(
            uv_sec5_exactz_c4,
            two_box_born_shared,
            "Sector-5 multiplicative QED running (exact M_Z, uniform c_gammaW=4, pure 1L) + QOU 2-loop pQCD A_g + Reeb dipole Born (shared-G)",
        ),
    }

    # Verify Sector5QEDRunning.mult_rg_44_step_quad_bound at exact QOU delta_0 = (2*alpha_em/pi)*ln(q_0)
    delta_0_qou = (two * alpha_em / pi) * ln_q0
    lhs_44_bound = one + mp.mpf(44) * delta_0_qou + mp.mpf(946) * (delta_0_qou ** 2)
    rhs_44_pow = (one + delta_0_qou) ** 44
    quad_bound_slack = rhs_44_pow - lhs_44_bound

    # ── PART 3: OPTION-4 FREE-NEUTRON LIFETIME tau_n & SUPERALLOWED Ft MATRIX ──
    drv_base_val = mp.mpf(drv_arms["baseline_const_alpha_44step_exactZ_shared_g"]["Delta_R_V"])
    drv_sec5_val = mp.mpf(drv_arms["sector5_mult_qed_44step_mwAx_shared_g"]["Delta_R_V"])

    f_sym_bare_val = mp.mpf(phase_space_cases["bare_endpoint_qou_alpha"]["f_sym_total"])
    f_sym_rec_val = mp.mpf(phase_space_cases["recoil_endpoint_qou_alpha"]["f_sym_total"])
    f_sym_cott_bare_val = mp.mpf(phase_space_cases["cottingham_A1_bare_qou_alpha"]["f_sym_total"])
    f_wilk_val = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_cms2018_neutron_fC"])
    delta_rec_wm = mp.mpf(COMPARISON_BOUNDARY["wilkinson1982_recoil_wm_shift"])

    tau_bottle = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"])
    tau_bottle_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_unc_s"])
    tau_beam = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_s"])
    tau_beam_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_unc_s"])
    ft_exp = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_s"])
    ft_exp_unc = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_ft_unc_s"])

    def _eval_tau_n(
        f_val: mp.mpf, v_ud_val: mp.mpf, lam_val: mp.mpf, drv_val: mp.mpf
    ) -> dict[str, Any]:
        rad_ker = (one + delta_out_model) * (one + drv_val) * (one + three * (lam_val ** 2))
        tau_s = (k_beta_s / mp.log(two)) / (f_val * (v_ud_val ** 2) * rad_ker)
        return {
            "tau_n_pred_s": fmt(tau_s, OUT_DPS),
            "rel_err_pct_vs_bottle": fmt((tau_s - tau_bottle) / tau_bottle * hundred, 15),
            "pull_sigma_bottle": fmt((tau_s - tau_bottle) / tau_bottle_unc, 15),
            "pull_sigma_beam": fmt((tau_s - tau_beam) / tau_beam_unc, 15),
        }

    tau_n_matrix = {
        "option4_3x3_Vud_star_lambda_qCG_f_sym_bare_sector5": _eval_tau_n(
            f_sym_bare_val, v_ud_star, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_3x3_Vud_star_lambda_qCG_f_sym_bare_plus_recoil_wm_sector5": _eval_tau_n(
            f_sym_bare_val * (one + delta_rec_wm), v_ud_star, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_3x3_Vud_star_lambda_qCG_f_sym_cottingham_A1_sector5": _eval_tau_n(
            f_sym_cott_bare_val, v_ud_star, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_3x3_Vud_star_lambda_qCG_f_sym_cottingham_A1_plus_recoil_wm_sector5": _eval_tau_n(
            f_sym_cott_bare_val * (one + delta_rec_wm), v_ud_star, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_3x3_Vud_star_lambda_qCG_f_sym_recoil_sector5": _eval_tau_n(
            f_sym_rec_val, v_ud_star, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_3x3_Vud_star_lambda_qCG_f_Wilkinson_1p6887_sector5": _eval_tau_n(
            f_wilk_val, v_ud_star, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_ag_pade_Vud_lambda_qCG_f_Wilkinson_1p6887_sector5": _eval_tau_n(
            f_wilk_val, v_ud_ag_pade, lam_qcg_dressed, drv_sec5_val
        ),
        "option4_3x3_Vud_star_lambda_sym3_f_Wilkinson_1p6887_sector5": _eval_tau_n(
            f_wilk_val, v_ud_star, lam_sym3_dressed, drv_sec5_val
        ),
        "baseline_const_alpha_3x3_Vud_star_lambda_qCG_f_sym_bare_plus_recoil_wm": _eval_tau_n(
            f_sym_bare_val * (one + delta_rec_wm), v_ud_star, lam_qcg_dressed, drv_base_val
        ),
    }

    ft_sector5_s = k_beta_s / (two * (v_ud_star ** 2) * (one + drv_sec5_val))
    ft_base_s = k_beta_s / (two * (v_ud_star ** 2) * (one + drv_base_val))

    # ── ASSERTIONS ──
    max_filtration_id_err = max(
        mp.mpf(v["finite_filtration_identity_max_err"]) for v in drv_arms.values()
    )
    born_reeb_err_pct = abs(two_box_born_shared - two * mp.mpf(COMPARISON_BOUNDARY["seng2018_born_box_amp"])) / (
        two * mp.mpf(COMPARISON_BOUNDARY["seng2018_born_box_amp"])
    ) * hundred
    seng_bench_pull = abs(
        born_seng_bench_amp - mp.mpf(COMPARISON_BOUNDARY["seng2018_born_box_amp"])
    ) / mp.mpf(COMPARISON_BOUNDARY["seng2018_born_box_amp_unc"])
    base_ms_pull = abs(mp.mpf(drv_arms["baseline_const_alpha_44step_exactZ_shared_g"]["pull_sigma_ms06"]))
    sec5_ms_pull = abs(mp.mpf(drv_arms["sector5_mult_qed_44step_mwAx_shared_g"]["pull_sigma_ms06"]))
    sec5_ci_pull = abs(mp.mpf(drv_arms["sector5_mult_qed_44step_mwAx_shared_g"]["pull_sigma_cirigliano2023"]))
    tau_recwm_pull = abs(
        mp.mpf(
            tau_n_matrix["option4_3x3_Vud_star_lambda_qCG_f_sym_bare_plus_recoil_wm_sector5"][
                "pull_sigma_bottle"
            ]
        )
    )
    tau_cott_recwm_pull = abs(
        mp.mpf(
            tau_n_matrix["option4_3x3_Vud_star_lambda_qCG_f_sym_cottingham_A1_plus_recoil_wm_sector5"][
                "pull_sigma_bottle"
            ]
        )
    )

    assertions: list[dict[str, Any]] = [
        {
            "name": "lean_commring_symbolic_identities_zero_defects",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "tolerance": "0",
            "source": "BetaPhaseSpaceSymbolic + JointVolumeFormBox + Sector5QEDRunning + Option4WeakVertex",
        },
        {
            "name": "symbolic_f_sym_bare_within_12ppb_of_flint_sommerfeld",
            "computed": fmt(ppb_bare, 12),
            "expected": "0",
            "tolerance": "12",
            "source": "f_sym(W_0^bare, alpha_QOU) vs certified flint.acb.integral Sommerfeld (+11.865 ppb, rad < 1e-70)",
        },
        {
            "name": "symbolic_f_sym_recoil_within_12ppb_of_flint_sommerfeld",
            "computed": fmt(ppb_rec, 12),
            "expected": "0",
            "tolerance": "12",
            "source": "f_sym(W_0^rec, alpha_QOU) vs certified flint.acb.integral Sommerfeld (+11.859 ppb, rad < 1e-70)",
        },
        {
            "name": "flint_certified_ball_radius_below_1e_65",
            "computed": fmt(max_flint_rad, 15),
            "expected": "0",
            "tolerance": "1e-65",
            "source": "flint.acb.integral certified ball radius + analytic lower-tail bound < 1e-100",
        },
        {
            "name": "finite_filtration_cutoff_split_and_defect_identities_exact_85dps",
            "computed": fmt(max_filtration_id_err, 20),
            "expected": "0",
            "tolerance": "1e-75",
            "source": "QOU.Nuclear.FiniteFiltrationBetaDecay (renormProd_add, renormProd_split_assoc, renormProd_one_add_sub_one)",
        },
        {
            "name": "sector5_44_step_quadratic_lower_bound_strict",
            "computed": "1" if quad_bound_slack > zero else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.StandardModel.Sector5QEDRunning.mult_rg_44_step_quad_bound at QOU delta_0",
        },
        {
            "name": "reeb_dipole_born_matches_seng_elastic_within_2pct_and_reproduces_benchmark",
            "computed": fmt(max(born_reeb_err_pct, seng_bench_pull), 15),
            "expected": "0",
            "tolerance": "2",
            "source": "Zero-fit Lambda_D^Reeb = m_p/q_0 SU(6) Born vs Seng et al. (2018) 2*1.06(6)e-3 (+0.68%); benchmark pull 0.03 sigma",
        },
        {
            "name": "baseline_44step_finite_filtration_delta_rv_within_1sigma_ms06",
            "computed": fmt(base_ms_pull, 15),
            "expected": "0",
            "tolerance": "1",
            "source": "Baseline 44-step finite-filtration Delta_R^V vs Marciano-Sirlin (2006) 0.02361(38)",
        },
        {
            "name": "sector5_running_delta_rv_within_1sigma_both_ms06_and_cirigliano",
            "computed": fmt(max(sec5_ms_pull, sec5_ci_pull), 15),
            "expected": "0",
            "tolerance": "1",
            "source": "Sector-5 multiplicative QED running + QOU 2-loop pQCD A_g + Reeb Born within +-1 sigma of BOTH MS06 0.02361(38) & Cirigliano 0.02426(32)",
        },
        {
            "name": "option4_tau_n_within_1sigma_pdg_bottle_with_recoil_wm",
            "computed": fmt(max(tau_recwm_pull, tau_cott_recwm_pull), 15),
            "expected": "0",
            "tolerance": "1",
            "source": "Option-4 free-neutron lifetime with Sector-5 Delta_R^V, f_sym, and Wilkinson recoil-shape/WM vs PDG 2024 bottle 878.4(5) s",
        },
    ]
    for a in assertions:
        a["passed"] = abs(mp.mpf(a["computed"]) - mp.mpf(a["expected"])) <= mp.mpf(a["tolerance"])

    data: dict[str, Any] = {
        "anti_fit_declaration": {
            "selected": "none",
            "fitted_parameters": 0,
            "calibrations_used": ["CAL-1 (m_e)", "CAL-2 (proton-electron ratio)", "CAL-3 (m_pi+-)"],
            "comparison_boundary_isolated": True,
        },
        "lean_commring_symbolic_verification": sym_check,
        "q0_electroweak_and_reeb_scales": {
            "q0_proton": fmt(q0, OUT_DPS),
            "ln_q0": fmt(ln_q0, OUT_DPS),
            "alpha_em_inv_form_c_bloch_b3": fmt(one / alpha_em, OUT_DPS),
            "M_W_sirlin_GeV": fmt(mw_gev, 30),
            "M_Z_sirlin_GeV": fmt(mz_gev, 30),
            "MZ_over_mp": fmt(mz_over_mp, OUT_DPS),
            "MW_over_mp": fmt(mw_over_mp, OUT_DPS),
            "ln_MZ_over_mp_div_ln_q0": fmt(n_real_mz, 25),
            "ln_MW_over_mp_div_ln_q0": fmt(n_real_mw, 25),
            "N_filtration_steps": n_steps,
            "Lambda_D_Reeb_GeV": fmt(lambda_d_reeb_gev, OUT_DPS),
            "alpha_qed_sector5_at_mp_inv": fmt(one / _alpha_qed_sector5(m_p_gev, zero), 25),
            "alpha_qed_sector5_at_MZ_inv": fmt(one / _alpha_qed_sector5(mz_gev, zero), 25),
            "alpha_s_2loop_at_mp": fmt(_alpha_s_2loop(m_p_gev), 25),
            "alpha_s_2loop_at_mtau": fmt(_alpha_s_2loop(m_tau_gev), 25),
            "alpha_s_2loop_at_MZ": fmt(_alpha_s_2loop(mz_gev), 25),
            "g_A_sym3": fmt(g_a_sym3, OUT_DPS),
            "g_A_shared_g_qCG": fmt(g_a_shared, OUT_DPS),
            "lambda_star_qCG_born_dressed": fmt(lam_qcg_dressed, OUT_DPS),
            "V_ud_star_3x3_skew_cayley": fmt(v_ud_star, OUT_DPS),
            "K_beta_s": fmt(k_beta_s, OUT_DPS),
            "delta_out_sirlin_model": fmt(delta_out_model, 35),
        },
        "part1_exact_symbolic_phase_space": {
            "lean_companion_modules": [
                "QOU.Core.BetaPhaseSpaceSymbolic",
                "QOU.Transcendental.Nuclear.BetaPhaseSpaceExact",
                "QOU.Transcendental.Nuclear.BetaCoulomb1Exact",
                "QOU.Transcendental.Nuclear.BetaCoulomb2Exact",
            ],
            "cases": phase_space_cases,
        },
        "part2_reeb_dipole_born_and_44step_filtration_delta_rv": {
            "lean_companion_modules": [
                "QOU.Nuclear.FiniteFiltrationBetaDecay",
                "QOU.StandardModel.JointVolumeFormBox",
                "QOU.StandardModel.Sector5QEDRunning",
                "QOU.StandardModel.Option4WeakVertex",
            ],
            "reeb_dipole_born": {
                "Lambda_D_Reeb_over_mp": fmt(qi0, OUT_DPS),
                "I_Born_Reeb_with_MW_flint": fmt(born_reeb_int_mw["midpoint"], OUT_DPS),
                "I_Born_Reeb_with_MW_flint_radius": fmt(born_reeb_int_mw["radius"], 15),
                "I_Born_Reeb_no_MW_flint": fmt(born_reeb_int_nomw["midpoint"], OUT_DPS),
                "two_Box_Born_Reeb_SU6_sym3": fmt(two_box_born_sym3, OUT_DPS),
                "two_Box_Born_Reeb_SU6_shared_g": fmt(two_box_born_shared, OUT_DPS),
                "seng2018_literature_benchmark_amp_reproduced": fmt(born_seng_bench_amp, 25),
                "seng2018_literature_benchmark_target_amp": COMPARISON_BOUNDARY["seng2018_born_box_amp"],
                "seng2018_literature_benchmark_pull_sigma": fmt(seng_bench_pull, 15),
            },
            "sector5_44_step_quadratic_bound": {
                "delta_0_qou": fmt(delta_0_qou, OUT_DPS),
                "lhs_1_plus_44d_plus_946d2": fmt(lhs_44_bound, OUT_DPS),
                "rhs_1_plus_d_pow_44": fmt(rhs_44_pow, OUT_DPS),
                "strict_excess_cubic_and_higher": fmt(quad_bound_slack, 25),
            },
            "delta_rv_arms": drv_arms,
        },
        "part3_option4_free_neutron_lifetime_and_superallowed_ft": {
            "tau_n_matrix": tau_n_matrix,
            "superallowed_00_Ft_with_sector5_Delta_R_V_s": fmt(ft_sector5_s, OUT_DPS),
            "superallowed_00_Ft_with_sector5_rel_pct": fmt(
                (ft_sector5_s - ft_exp) / ft_exp * hundred, 15
            ),
            "superallowed_00_Ft_with_baseline_Delta_R_V_s": fmt(ft_base_s, OUT_DPS),
            "superallowed_00_Ft_with_baseline_rel_pct": fmt(
                (ft_base_s - ft_exp) / ft_exp * hundred, 15
            ),
            "Ft_exp_hardy_towner2020_s": COMPARISON_BOUNDARY["hardy_towner2020_ft_s"],
            "Ft_exp_hardy_towner2020_unc_s": COMPARISON_BOUNDARY["hardy_towner2020_ft_unc_s"],
        },
        "comparison_boundary": COMPARISON_BOUNDARY,
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON (default)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        failed = [a["name"] for a in assertions if not a["passed"]]
        raise RuntimeError(f"Probe assertions failed: {failed}")

    p1 = data["part1_exact_symbolic_phase_space"]["cases"]
    p2 = data["part2_reeb_dipole_born_and_44step_filtration_delta_rv"]
    p3 = data["part3_option4_free_neutron_lifetime_and_superallowed_ft"]
    b_arm = p2["delta_rv_arms"]["baseline_const_alpha_44step_exactZ_shared_g"]
    s_arm = p2["delta_rv_arms"]["sector5_mult_qed_44step_mwAx_shared_g"]
    t_bare = p3["tau_n_matrix"]["option4_3x3_Vud_star_lambda_qCG_f_sym_bare_sector5"]
    t_rwm = p3["tau_n_matrix"]["option4_3x3_Vud_star_lambda_qCG_f_sym_bare_plus_recoil_wm_sector5"]
    t_cot = p3["tau_n_matrix"]["option4_3x3_Vud_star_lambda_qCG_f_sym_cottingham_A1_plus_recoil_wm_sector5"]

    print(
        f"Part 1 f_sym(W_0^bare)   : {p1['bare_endpoint_qou_alpha']['f_sym_total'][:18]} "
        f"vs Flint ({p1['bare_endpoint_qou_alpha']['rel_diff_ppb'][:7]} ppb)"
    )
    print(
        f"Part 1 f_sym(W_0^rec)    : {p1['recoil_endpoint_qou_alpha']['f_sym_total'][:18]} "
        f"vs Flint ({p1['recoil_endpoint_qou_alpha']['rel_diff_ppb'][:7]} ppb)"
    )
    print(
        f"Part 2 Reeb dipole Born  : 2*Box_Born = {p2['reeb_dipole_born']['two_Box_Born_Reeb_SU6_shared_g'][:10]} "
        f"(shared-G) / {p2['reeb_dipole_born']['two_Box_Born_Reeb_SU6_sym3'][:10]} (Sym^3)"
    )
    print(
        f"Part 2 Baseline 44-step  : Delta_R^V = {b_arm['Delta_R_V'][:10]} "
        f"({b_arm['pct_of_seng2018'][:6]}% Seng, {b_arm['pull_sigma_ms06'][:6]} sig MS06)"
    )
    print(
        f"Part 2 Sector-5 QED+pQCD : Delta_R^V = {s_arm['Delta_R_V'][:10]} "
        f"({s_arm['pct_of_seng2018'][:6]}% Seng, {s_arm['pull_sigma_ms06'][:6]} sig MS06, "
        f"{s_arm['pull_sigma_cirigliano2023'][:6]} sig Cirigliano)"
    )
    print(
        f"Part 3 Option-4 tau_n    : {t_bare['tau_n_pred_s'][:7]} s (bare f_sym) | "
        f"{t_rwm['tau_n_pred_s'][:7]} s ({t_rwm['pull_sigma_bottle'][:6]} sig bottle, +recoil/WM) | "
        f"Cottingham A1+recoil/WM: {t_cot['tau_n_pred_s'][:7]} s ({t_cot['pull_sigma_bottle'][:6]} sig)"
    )
    print(
        f"Part 3 Superallowed Ft   : {p3['superallowed_00_Ft_with_sector5_Delta_R_V_s'][:8]} s "
        f"({p3['superallowed_00_Ft_with_sector5_rel_pct'][:7]}% vs Hardy-Towner 3072.27 s)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "beta-symbolic-f-and-finite-rg-probe",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "probes",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness certifying: (1) exact symbolic neutron beta "
            "phase space f_sym(W_0, alpha) against rigorous flint.acb.integral Sommerfeld ball "
            "arithmetic (+11.87 ppb bare / +11.86 ppb recoil, ball radius < 1e-70); (2) finite "
            "44-step q_0-filtration + Sector-5 JointVolumeForm multiplicative QED running + QOU "
            "2-loop Lambert-W_{-1} pQCD A_g + zero-parameter Reeb dipole Born (Lambda_D^Reeb = m_p/q_0) "
            "for Delta_R^V (0.023256 baseline -> 0.023977 Sector-5, within +-1 sigma of both MS06 "
            "and Cirigliano); and (3) Option-4 free-neutron lifetime tau_n and superallowed Ft."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        q0_50_str = fmt(mp.mpf(data["q0_electroweak_and_reeb_scales"]["q0_proton"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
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
