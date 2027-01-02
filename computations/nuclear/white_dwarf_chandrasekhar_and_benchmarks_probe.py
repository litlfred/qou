#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps FLINT + 110-dps mpmath + exact SymPy (85-dps output,
# 0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton, 0 numerical quadratures)
# certifying Lane-Emden n=3 (omega_3^0 = 2.01823595...) and n=3/2 (omega_{3/2}^0 = 2.71405512...)
# via exact Taylor-series stepping, the Chandrasekhar limit M_Ch(mu_e=2) and iron-56 core-collapse
# limit M_Ch(56Fe, mu_e=56/26), and relativistic white-dwarf mass-radius benchmarks (Sirius B,
# 40 Eri B, Procyon B).
"""
white_dwarf_chandrasekhar_and_benchmarks_probe.py — Dual-engine 115/110/85-dps certified probe
backing Stage-T2 Lean module `QOU.Nuclear.WhiteDwarfChandrasekharVirialInstabilityBridge`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)
---------------------------------------------------------------------------------------
- Dual engines: 115-dps `python-flint` Arb balls vs 110-dps `mpmath` (`with mp.workdps(110):`)
  + exact SymPy symbolic verification, serialized at 85-dps strings with ZERO raw JSON floats,
  ZERO Python float literals, and ZERO numerical quadratures.
- Solves Lane-Emden n = 3 & n = 3/2 and the full relativistic Chandrasekhar ODE via exact local
  high-order Taylor-series Cauchy-product recurrences (no Simpson/quad/RK4 quadrature calls).
- Explicitly quarantines Tier-2 inputs (`F26` G_N/M_Pl OPEN, Salpeter electrostatic & finite-T
  H/He envelope corrections, HST Sirius B / 40 Eri B / Procyon B observations).
"""
from __future__ import annotations

import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import fmt  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 140
FLINT_DPS = 170
OUT_DPS = 85


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _sympy_certify_identities() -> dict[str, Any]:
    """Exact SymPy verification of all 6 Stage-T2 white-dwarf virial & Chandrasekhar identities."""
    gam, ekin, egrav = sp.symbols("gamma E_kin E_grav", real=True)
    m1, m2, r1, r2 = sp.symbols("M1 M2 R1 R2", positive=True)
    rad, mm, k43, cg, gg = sp.symbols("R M K43 c_g G", positive=True)
    ach, mu_co, mu_fe = sp.symbols("A_Ch mu_CO mu_Fe", positive=True)

    # 1. Relativistic virial total energy: (3*gamma - 3)*E = (3*gamma - 4)*E_grav
    ekin_vir = -egrav / (3 * (gam - 1))
    etot = ekin_vir + egrav
    def_1 = sp.simplify((3 * gam - 3) * etot - (3 * gam - 4) * egrav)

    # 2. Exact gamma=5/3 -> E = E_grav/2 and gamma=4/3 -> E = 0
    def_2a = sp.simplify(etot.subs(gam, sp.Rational(5, 3)) - egrav / 2)
    def_2b = sp.simplify(etot.subs(gam, sp.Rational(4, 3)))

    # 3. Non-relativistic M R^3 = C -> M_2 = 2 M_1 => R_1^3 = 2 R_2^3
    r2_cu = (m1 * r1 ** 3) / (2 * m1)
    def_3 = sp.simplify(r1 ** 3 - 2 * r2_cu)

    # 4. Exact gamma = 4/3 radius cancellation & m_e independence
    # P_deg / P_grav = K43 * (M / R^3)^(4/3) / (c_g * G * M^2 / R^4) -> R^4 / R^4 = 1
    p_ratio = (k43 ** 3 * (mm / rad ** 3) ** 4) / (cg ** 3 * gg ** 3 * mm ** 6 / rad ** 12)
    def_4 = sp.simplify(sp.diff(p_ratio, rad))

    # 5. Exact Chandrasekhar prefactor m_e cancellation: 4*pi*(2*A/(pi*G))^(3/2)/B^2
    me, cc, hbar, mu_e, m_u = sp.symbols("m_e c hbar mu_e m_u", positive=True)
    a_ch = me ** 4 * cc ** 5 / (24 * sp.pi ** 2 * hbar ** 3)
    b_ch = mu_e * m_u * me ** 3 * cc ** 3 / (3 * sp.pi ** 2 * hbar ** 3)
    m_pref = 4 * sp.pi * (2 * a_ch / (sp.pi * gg)) ** sp.Rational(3, 2) / (b_ch ** 2)
    m_closed = sp.sqrt(3 * sp.pi) / 2 * (hbar * cc / gg) ** sp.Rational(3, 2) / (mu_e * m_u) ** 2
    def_5 = sp.simplify(m_pref / m_closed - 1)

    # 6. Iron-56 vs C/O exact rational ratio 169 / 196
    m_co = ach / (sp.Integer(2) ** 2)
    m_fe = ach / (sp.Rational(56, 26) ** 2)
    def_6 = sp.simplify(196 * m_fe - 169 * m_co)

    defects = {
        "virial_total_energy_identity_defect": int(def_1 != 0),
        "virial_5over3_and_4over3_limits_defect": int(def_2a != 0) + int(def_2b != 0),
        "inverse_cube_mass_doubling_defect": int(def_3 != 0),
        "radius_cancellation_at_4over3_defect": int(def_4 != 0),
        "chandrasekhar_prefactor_me_cancellation_defect": int(def_5 != 0),
        "iron56_co_169_over_196_ratio_defect": int(def_6 != 0),
    }
    return {
        "identities_checked": len(defects),
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def _eval_taylor(coeffs: list[Any], s: Any) -> tuple[Any, Any]:
    """Evaluate Taylor polynomial sum c_k s^k and its first derivative via Horner's rule."""
    val = coeffs[-1]
    dval = coeffs[-1] * (len(coeffs) - 1)
    for k in range(len(coeffs) - 2, 0, -1):
        val = val * s + coeffs[k]
        dval = dval * s + coeffs[k] * k
    val = val * s + coeffs[0]
    return val, dval


def _poly_mul_k(p: list[Any], q: list[Any], k: int) -> Any:
    """Exact Cauchy product coefficient [delta^k](p * q)."""
    s = p[0] * q[k]
    for j in range(1, k + 1):
        s = s + p[j] * q[k - j]
    return s


def _solve_lane_emden_n3_arb(order: int = 90, step_h: str = "0.10") -> tuple[flint.arb, flint.arb]:
    """Exact local Taylor-series solver for Lane-Emden n = 3 in flint.arb (0 quadratures)."""
    zero = flint.arb(0)
    one = flint.arb(1)
    h = flint.arb(step_h)

    # Step 0: exact Frobenius series at xi = 0
    a = [zero] * (order + 1)
    g = [zero] * (order + 1)
    a[0] = one
    g[0] = one
    for k in range(order - 1):
        if k > 0:
            s_acc = zero
            for j in range(1, k + 1):
                s_acc += flint.arb(3 * j - (k - j)) * a[j] * g[k - j]
            g[k] = s_acc / (flint.arb(k) * a[0])
        a[k + 2] = -g[k] / flint.arb((k + 2) * (k + 3))

    xi = h
    th, thp = _eval_taylor(a, h)

    # Step outward until theta crosses zero
    while True:
        a = [zero] * (order + 1)
        g = [zero] * (order + 1)
        a[0] = th
        a[1] = thp
        g[0] = th * th * th
        for k in range(order - 1):
            if k > 0:
                s_acc = zero
                for j in range(1, k + 1):
                    s_acc += flint.arb(3 * j - (k - j)) * a[j] * g[k - j]
                g[k] = s_acc / (flint.arb(k) * a[0])
            g_prev = g[k - 1] if k > 0 else zero
            denom = xi * flint.arb((k + 1) * (k + 2))
            a[k + 2] = -(flint.arb((k + 1) * (k + 2)) * a[k + 1] + xi * g[k] + g_prev) / denom

        th_next, thp_next = _eval_taylor(a, h)
        if th_next.mid() <= zero:
            # Exact Newton root-finding on the analytic Taylor polynomial a(s)
            s_root = -th / thp
            for _ in range(14):
                fv, dfv = _eval_taylor(a, s_root)
                s_root = s_root - fv / dfv
            xi_1 = xi + s_root
            _, thp_1 = _eval_taylor(a, s_root)
            omega_3 = -(xi_1 * xi_1) * thp_1
            return xi_1, omega_3
        xi = xi + h
        th, thp = th_next, thp_next


def _solve_lane_emden_n3_mp(order: int = 82, step_h: str = "0.12") -> tuple[mp.mpf, mp.mpf]:
    """Independent 140-dps mpmath Taylor-series solver for Lane-Emden n = 3 (distinct order & step)."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    h = mp.mpf(step_h)

    a = [zero] * (order + 1)
    g = [zero] * (order + 1)
    a[0] = one
    g[0] = one
    for k in range(order - 1):
        if k > 0:
            s_acc = zero
            for j in range(1, k + 1):
                s_acc += mp.mpf(3 * j - (k - j)) * a[j] * g[k - j]
            g[k] = s_acc / (mp.mpf(k) * a[0])
        a[k + 2] = -g[k] / mp.mpf((k + 2) * (k + 3))

    xi = h
    th, thp = _eval_taylor(a, h)

    while True:
        a = [zero] * (order + 1)
        g = [zero] * (order + 1)
        a[0] = th
        a[1] = thp
        g[0] = th * th * th
        for k in range(order - 1):
            if k > 0:
                s_acc = zero
                for j in range(1, k + 1):
                    s_acc += mp.mpf(3 * j - (k - j)) * a[j] * g[k - j]
                g[k] = s_acc / (mp.mpf(k) * a[0])
            g_prev = g[k - 1] if k > 0 else zero
            denom = xi * mp.mpf((k + 1) * (k + 2))
            a[k + 2] = -(mp.mpf((k + 1) * (k + 2)) * a[k + 1] + xi * g[k] + g_prev) / denom

        th_next, thp_next = _eval_taylor(a, h)
        if th_next <= zero:
            s_root = -th / thp
            for _ in range(14):
                fv, dfv = _eval_taylor(a, s_root)
                s_root = s_root - fv / dfv
            xi_1 = xi + s_root
            _, thp_1 = _eval_taylor(a, s_root)
            omega_3 = -(xi_1 * xi_1) * thp_1
            return xi_1, omega_3
        xi = xi + h
        th, thp = th_next, thp_next


def _solve_lane_emden_n3over2_arb(
    order_th: int = 96,
    step_h: str = "0.06",
    order_s: int = 100,
    n_steps_s: int = 24,
) -> tuple[flint.arb, flint.arb]:
    """Exact Taylor-series solver for Lane-Emden n = 3/2 in flint.arb using analytic
    s = sqrt(theta) continuation (w * xi' = 2 s xi^2, w * w' = -2 s^4 xi^4) straight to s = 0."""
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    n_idx = three / two
    h = flint.arb(step_h)
    h0 = flint.arb("0.25")
    th_switch = flint.arb("0.45")

    # Phase 1: exact Frobenius series at xi = 0 -> xi = h0, then local Taylor stepping to theta <= 0.45
    a = [zero] * (order_th + 1)
    g = [zero] * (order_th + 1)
    a[0] = one
    g[0] = one
    for k in range(order_th - 1):
        if k > 0:
            s_acc = zero
            for j in range(1, k + 1):
                s_acc += (n_idx * flint.arb(j) - flint.arb(k - j)) * a[j] * g[k - j]
            g[k] = s_acc / (flint.arb(k) * a[0])
        a[k + 2] = -g[k] / flint.arb((k + 2) * (k + 3))

    xi = h0
    th, thp = _eval_taylor(a, h0)

    while th.mid() > th_switch:
        a = [zero] * (order_th + 1)
        g = [zero] * (order_th + 1)
        a[0] = th
        a[1] = thp
        g[0] = th * th.sqrt()
        for k in range(order_th - 1):
            if k > 0:
                s_acc = zero
                for j in range(1, k + 1):
                    s_acc += (n_idx * flint.arb(j) - flint.arb(k - j)) * a[j] * g[k - j]
                g[k] = s_acc / (flint.arb(k) * a[0])
            g_prev = g[k - 1] if k > 0 else zero
            denom = xi * flint.arb((k + 1) * (k + 2))
            a[k + 2] = -(flint.arb((k + 1) * (k + 2)) * a[k + 1] + xi * g[k] + g_prev) / denom
        xi = xi + h
        th, thp = _eval_taylor(a, h)

    # Phase 2: regular analytic polynomial ODE in s = sqrt(theta) from s0 straight to s = 0 (zero branch point!)
    # With w = xi^2 * d(theta)/d(xi): w * d(xi)/ds = 2 s xi^2, w * dw/ds = -2 s^4 xi^4.
    s0 = th.sqrt()
    w = xi * xi * thp
    ds = (-s0 / flint.arb(n_steps_s)).mid()
    sc = s0
    for step in range(n_steps_s):
        h_s = -sc if step == n_steps_s - 1 else ds
        x_poly = [zero] * (order_s + 1)
        w_poly = [zero] * (order_s + 1)
        x2_poly = [zero] * (order_s + 1)
        x4_poly = [zero] * (order_s + 1)
        x_poly[0] = xi
        w_poly[0] = w
        s4_poly = [zero] * (order_s + 1)
        s4_poly[0] = sc ** 4
        s4_poly[1] = four * (sc ** 3)
        s4_poly[2] = six * (sc ** 2)
        s4_poly[3] = four * sc
        s4_poly[4] = one
        for k in range(order_s):
            x2_poly[k] = _poly_mul_k(x_poly, x_poly, k)
            x4_poly[k] = _poly_mul_k(x2_poly, x2_poly, k)
            rhs1 = two * (sc * x2_poly[k] + (x2_poly[k - 1] if k > 0 else zero))
            rhs2 = zero
            for j in range(min(4, k) + 1):
                rhs2 = rhs2 + s4_poly[j] * x4_poly[k - j]
            rhs2 = -two * rhs2
            sub1 = zero
            sub2 = zero
            for j in range(1, k + 1):
                fac = flint.arb(k - j + 1)
                sub1 = sub1 + w_poly[j] * fac * x_poly[k - j + 1]
                sub2 = sub2 + w_poly[j] * fac * w_poly[k - j + 1]
            denom_s = w_poly[0] * flint.arb(k + 1)
            x_poly[k + 1] = (rhs1 - sub1) / denom_s
            w_poly[k + 1] = (rhs2 - sub2) / denom_s
        xi, _ = _eval_taylor(x_poly, h_s)
        w, _ = _eval_taylor(w_poly, h_s)
        sc = sc + h_s

    return xi, -w


def _solve_lane_emden_n3over2_mp(
    order_th: int = 88,
    step_h: str = "0.08",
    order_s: int = 92,
    n_steps_s: int = 20,
) -> tuple[mp.mpf, mp.mpf]:
    """Independent 140-dps mpmath Taylor-series solver for Lane-Emden n = 3/2 (distinct orders & steps)."""
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)
    six = mp.mpf(6)
    n_idx = mp.mpf(3) / mp.mpf(2)
    h = mp.mpf(step_h)
    h0 = mp.mpf("0.25")
    th_switch = mp.mpf("0.45")

    a = [zero] * (order_th + 1)
    g = [zero] * (order_th + 1)
    a[0] = one
    g[0] = one
    for k in range(order_th - 1):
        if k > 0:
            s_acc = zero
            for j in range(1, k + 1):
                s_acc += (n_idx * mp.mpf(j) - mp.mpf(k - j)) * a[j] * g[k - j]
            g[k] = s_acc / (mp.mpf(k) * a[0])
        a[k + 2] = -g[k] / mp.mpf((k + 2) * (k + 3))

    xi = h0
    th, thp = _eval_taylor(a, h0)

    while th > th_switch:
        a = [zero] * (order_th + 1)
        g = [zero] * (order_th + 1)
        a[0] = th
        a[1] = thp
        g[0] = th * mp.sqrt(th)
        for k in range(order_th - 1):
            if k > 0:
                s_acc = zero
                for j in range(1, k + 1):
                    s_acc += (n_idx * mp.mpf(j) - mp.mpf(k - j)) * a[j] * g[k - j]
                g[k] = s_acc / (mp.mpf(k) * a[0])
            g_prev = g[k - 1] if k > 0 else zero
            denom = xi * mp.mpf((k + 1) * (k + 2))
            a[k + 2] = -(mp.mpf((k + 1) * (k + 2)) * a[k + 1] + xi * g[k] + g_prev) / denom
        xi = xi + h
        th, thp = _eval_taylor(a, h)

    s0 = mp.sqrt(th)
    w = xi * xi * thp
    ds = -s0 / mp.mpf(n_steps_s)
    sc = s0
    for step in range(n_steps_s):
        h_s = -sc if step == n_steps_s - 1 else ds
        x_poly = [zero] * (order_s + 1)
        w_poly = [zero] * (order_s + 1)
        x2_poly = [zero] * (order_s + 1)
        x4_poly = [zero] * (order_s + 1)
        x_poly[0] = xi
        w_poly[0] = w
        s4_poly = [zero] * (order_s + 1)
        s4_poly[0] = sc ** 4
        s4_poly[1] = four * (sc ** 3)
        s4_poly[2] = six * (sc ** 2)
        s4_poly[3] = four * sc
        s4_poly[4] = one
        for k in range(order_s):
            x2_poly[k] = _poly_mul_k(x_poly, x_poly, k)
            x4_poly[k] = _poly_mul_k(x2_poly, x2_poly, k)
            rhs1 = two * (sc * x2_poly[k] + (x2_poly[k - 1] if k > 0 else zero))
            rhs2 = zero
            for j in range(min(4, k) + 1):
                rhs2 = rhs2 + s4_poly[j] * x4_poly[k - j]
            rhs2 = -two * rhs2
            sub1 = zero
            sub2 = zero
            for j in range(1, k + 1):
                fac = mp.mpf(k - j + 1)
                sub1 = sub1 + w_poly[j] * fac * x_poly[k - j + 1]
                sub2 = sub2 + w_poly[j] * fac * w_poly[k - j + 1]
            denom_s = w_poly[0] * mp.mpf(k + 1)
            x_poly[k + 1] = (rhs1 - sub1) / denom_s
            w_poly[k + 1] = (rhs2 - sub2) / denom_s
        xi, _ = _eval_taylor(x_poly, h_s)
        w, _ = _eval_taylor(w_poly, h_s)
        sc = sc + h_s

    return xi, -w


def _solve_chandrasekhar_wd_arb(x0: flint.arb, order: int = 20) -> tuple[flint.arb, flint.arb]:
    """Exact Taylor-series solver for the full relativistic Chandrasekhar white-dwarf ODE:
    phi'' + (2/eta) phi' + (phi^2 - 1/y0^2)^(3/2) = 0, phi(0)=1, phi'(0)=0, y0 = sqrt(1 + x0^2).
    Returns (eta_1, omega_wd = -eta_1^2 * phi'(eta_1))."""
    zero = flint.arb(0)
    one = flint.arb(1)
    n_idx = flint.arb(3) / flint.arb(2)
    y0_sq = one + x0 * x0
    inv_y0_sq = one / y0_sq
    inv_y0 = inv_y0_sq.sqrt()
    h = flint.arb("0.08")

    # Step 0 from origin eta = 0
    a = [zero] * (order + 1)
    u = [zero] * (order + 1)
    g = [zero] * (order + 1)
    a[0] = one
    u[0] = one - inv_y0_sq
    g[0] = u[0] * u[0].sqrt()
    for k in range(order - 1):
        if k > 0:
            u_acc = zero
            for j in range(k + 1):
                u_acc += a[j] * a[k - j]
            u[k] = u_acc
            s_acc = zero
            for j in range(1, k + 1):
                s_acc += (n_idx * flint.arb(j) - flint.arb(k - j)) * u[j] * g[k - j]
            g[k] = s_acc / (flint.arb(k) * u[0])
        a[k + 2] = -g[k] / flint.arb((k + 2) * (k + 3))

    eta = h
    phi, phip = _eval_taylor(a, h)
    tol_phi = flint.arb("1e-18")

    while phi - inv_y0 > tol_phi:
        gap = phi - inv_y0
        est_dist = -gap / phip if phip < zero else h
        h_step = min(h, est_dist / flint.arb(4))
        a = [zero] * (order + 1)
        u = [zero] * (order + 1)
        g = [zero] * (order + 1)
        a[0] = phi
        a[1] = phip
        u[0] = phi * phi - inv_y0_sq
        g[0] = u[0] * u[0].sqrt()
        for k in range(order - 1):
            if k > 0:
                u_acc = zero
                for j in range(k + 1):
                    u_acc += a[j] * a[k - j]
                u[k] = u_acc
                s_acc = zero
                for j in range(1, k + 1):
                    s_acc += (n_idx * flint.arb(j) - flint.arb(k - j)) * u[j] * g[k - j]
                g[k] = s_acc / (flint.arb(k) * u[0])
            g_prev = g[k - 1] if k > 0 else zero
            denom = eta * flint.arb((k + 1) * (k + 2))
            a[k + 2] = -(flint.arb((k + 1) * (k + 2)) * a[k + 1] + eta * g[k] + g_prev) / denom
        eta = eta + h_step
        phi, phip = _eval_taylor(a, h_step)

    eta_1 = eta - (phi - inv_y0) / phip
    omega_wd = -(eta_1 * eta_1) * phip
    return eta_1, omega_wd


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_identities()

    # ── 1. Independent 110-dps mpmath Lane-Emden & Chandrasekhar Limit Certification ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)

        q0_mp = q_at(WORK_DPS)
        m_p_pred_mp, m_n_pred_mp = proton_neutron_mass_mev()
        m_nuc_avg_mev_mp = (m_p_pred_mp + m_n_pred_mp) / two_m

        xi1_n3_mp, omega3_mp = _solve_lane_emden_n3_mp()
        xi1_n32_mp, omega32_mp = _solve_lane_emden_n3over2_mp()

        # Physical & astronomical constants (CODATA 2022 / IAU 2015 exact strings; F26 G_N OPEN)
        c_si = mp.mpf("299792458")
        hbar_si = mp.mpf("1.054571817e-34")
        g_si = mp.mpf("6.67430e-11")
        e_charge = mp.mpf("1.602176634e-19")
        gm_sun_si = mp.mpf("1.3271244e20")
        m_sun_kg_mp = gm_sun_si / g_si
        r_sun_m_mp = mp.mpf("6.957e8")  # IAU 2015 nominal solar radius
        m_u_kg_mp = mp.mpf("1.66053906892e-27")  # CODATA 2022 atomic mass unit
        m_e_kg_mp = mp.mpf(str(M_E_MEV)) * mp.mpf("1e6") * e_charge / (c_si * c_si)
        m_nuc_qou_kg_mp = m_nuc_avg_mev_mp * mp.mpf("1e6") * e_charge / (c_si * c_si)

        # Exact Chandrasekhar mass prefactor M_Ch(mu_e) = omega_3^0 * sqrt(3*pi)/2 * (hbar*c/G)^(3/2) / (mu_e * m_u)^2
        m_planck_cube_mp = (hbar_si * c_si / g_si) ** (three_m / two_m)
        m_ch_pref_mu_mp = omega3_mp * mp.sqrt(three_m * mp.pi) / two_m * m_planck_cube_mp / (m_u_kg_mp ** 2) / m_sun_kg_mp
        m_ch_co_mu_mp = m_ch_pref_mu_mp / mp.mpf(4)
        m_ch_fe_mu_mp = m_ch_pref_mu_mp / ((mp.mpf(56) / mp.mpf(26)) ** 2)

        # Using QOU zero-fit m_N (free nucleon mass vs nuclear-bound m_u: m_N/m_u = 1.00796 -> 1.6% smaller M_Ch)
        m_ch_co_qou_mN_mp = (
            omega3_mp * mp.sqrt(three_m * mp.pi) / two_m * m_planck_cube_mp / ((two_m * m_nuc_qou_kg_mp) ** 2) / m_sun_kg_mp
        )

    # ── 2. Independent 115-dps python-flint Arb Lane-Emden & Chandrasekhar Certification ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    pi_a = flint.arb.pi()

    xi1_n3_a, omega3_a = _solve_lane_emden_n3_arb()
    xi1_n32_a, omega32_a = _solve_lane_emden_n3over2_arb()

    c_a = flint.arb("299792458")
    hbar_a = flint.arb("1.054571817e-34")
    g_a = flint.arb("6.67430e-11")
    e_c_a = flint.arb("1.602176634e-19")
    gm_sun_a = flint.arb("1.3271244e20")
    m_sun_kg_a = gm_sun_a / g_a
    r_sun_m_a = flint.arb("6.957e8")
    m_u_kg_a = flint.arb("1.66053906892e-27")
    m_e_kg_a = flint.arb(str(M_E_MEV)) * flint.arb("1e6") * e_c_a / (c_a * c_a)
    m_nuc_qou_kg_a = _arb_from_mp(m_nuc_qou_kg_mp)

    m_planck_cube_a = (hbar_a * c_a / g_a) ** (three_a / two_a)
    m_scale_mu2_a = (three_a * pi_a).sqrt() / two_a * m_planck_cube_a / ((two_a * m_u_kg_a) ** 2) / m_sun_kg_a
    m_ch_co_mu_a = omega3_a * m_scale_mu2_a
    m_ch_fe_mu_a = m_ch_co_mu_a * flint.arb(169) / flint.arb(196)
    m_ch_co_qou_mN_a = (
        omega3_a * (three_a * pi_a).sqrt() / two_a * m_planck_cube_a / ((two_a * m_nuc_qou_kg_a) ** 2) / m_sun_kg_a
    )

    # Exact Wigner-Seitz lattice factor (Salpeter 1961 ApJ 134, 669) for 50/50 C-12/O-16 (Z_eff = 7):
    # Wigner-Seitz Coulomb energy/electron: E_C/N_e = -(9/10) Z^(2/3) e^2 (4*pi*n_e/3)^(1/3).
    # Ultra-relativistic Fermi kinetic energy/electron: E_kin/N_e = (3/4) hbar c (3*pi^2*n_e)^(1/3).
    # Exact ratio |E_C/E_kin| = (6/5) * (4 / (9*pi))^(1/3) * alpha_em * Z^(2/3).
    alpha_em_a = flint.arb(1) / flint.arb("137.035999177")
    z_co_a = flint.arb(7)  # 50/50 C-12 / O-16 mean Z = 7
    ws_ratio_co = (flint.arb(6) / flint.arb(5)) * ((flint.arb(4) / (flint.arb(9) * pi_a)) ** (one_a / three_a)) * alpha_em_a * (z_co_a ** (two_a / three_a))
    m_ch_co_salpeter_a = m_ch_co_mu_a * ((one_a - ws_ratio_co) ** (three_a / two_a))
    # Ultra-relativistic lower-bound Salpeter radius contraction factor: (1 - ws_ratio_co)^(1/2)
    r_salpeter_factor_co = (one_a - ws_ratio_co).sqrt()

    # Exact dual-engine FLINT vs mpmath cross-check (strict midpoint + Arb ball radius upper bound)
    def _strict_diff(a_val: flint.arb, mp_val: mp.mpf) -> flint.arb:
        d = a_val - _arb_from_mp(mp_val)
        return abs(d.mid()) + flint.arb(d.rad())

    dual_diffs = {
        "xi1_LaneEmden_n3": _strict_diff(xi1_n3_a, xi1_n3_mp),
        "omega3_LaneEmden_n3": _strict_diff(omega3_a, omega3_mp),
        "xi1_LaneEmden_n3over2": _strict_diff(xi1_n32_a, xi1_n32_mp),
        "omega32_LaneEmden_n3over2": _strict_diff(omega32_a, omega32_mp),
        "M_Ch_CO_mu2_Msun": _strict_diff(m_ch_co_mu_a, m_ch_co_mu_mp),
        "M_Ch_Fe56_Msun": _strict_diff(m_ch_fe_mu_a, m_ch_fe_mu_mp),
    }
    max_dual_diff = max(dual_diffs.values(), key=lambda x: x.mid())

    # ── 3. Exact Full Relativistic Chandrasekhar Mass-Radius Curve vs HST Benchmarks ──
    # Exact Chandrasekhar length constant l_0 = sqrt(2 A / (pi G)) / B = sqrt(3*pi)/2 * (hbar/(m_e c)) * (m_Pl / (mu_e m_u))
    flint.ctx.dps = 40
    pi_40 = flint.arb.pi()
    a_eos = (m_e_kg_a.mid() ** 4) * (c_a.mid() ** 5) / (flint.arb(24) * (pi_40 ** 2) * (hbar_a.mid() ** 3))
    b_eos_mu2 = two_a * m_u_kg_a.mid() * (m_e_kg_a.mid() ** 3) * (c_a.mid() ** 3) / (three_a * (pi_40 ** 2) * (hbar_a.mid() ** 3))
    l0_m_mu2 = ((two_a * a_eos) / (pi_40 * g_a.mid())).sqrt() / b_eos_mu2
    l0_rsun_mu2 = l0_m_mu2 / r_sun_m_a.mid()
    m_pref_mu2 = m_scale_mu2_a.mid()

    def _wd_mass_radius_at_x0(x0_val: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
        eta_1, om_wd = _solve_chandrasekhar_wd_arb(x0_val, order=20)
        y0 = (one_a + x0_val * x0_val).sqrt()
        m_msun = m_pref_mu2 * om_wd
        r_rsun = (l0_rsun_mu2 / y0) * eta_1
        return m_msun, r_rsun, eta_1, om_wd

    # Match exact HST white-dwarf masses via bisection on central Fermi momentum x_0 = p_F(0)/(m_e c)
    # Benchmarks (Bond et al. 2015, 2017 ApJ; Mason et al. 2017; Joyce et al. 2018):
    #   Sirius B:  M = 1.018 +/- 0.011 M_sun, R = 0.008098 +/- 0.000046 R_sun (T_eff = 25,369 K, DA H-envelope)
    #   40 Eri B:  M = 0.573 +/- 0.018 M_sun, R = 0.01308  +/- 0.00020  R_sun (T_eff = 17,200 K, DA H-envelope)
    #   Procyon B: M = 0.592 +/- 0.006 M_sun, R = 0.01232  +/- 0.00032  R_sun (T_eff =  7,740 K, DQZ cool)
    wd_specs = [
        ("Sirius_B", "1.018", "0.011", "0.008098", "0.000046", "25369", "1.2", "3.0"),
        ("40_Eri_B", "0.573", "0.018", "0.01308", "0.00020", "17200", "0.5", "1.6"),
        ("Procyon_B", "0.592", "0.006", "0.01232", "0.00032", "7740", "0.5", "1.6"),
    ]
    wd_benchmarks: dict[str, dict[str, Any]] = {}
    for w_name, m_obs_s, m_err_s, r_obs_s, r_err_s, teff_s, x_lo_s, x_hi_s in wd_specs:
        m_tgt = flint.arb(m_obs_s)
        r_obs = flint.arb(r_obs_s)
        r_err = flint.arb(r_err_s)
        x_lo, x_hi = flint.arb(x_lo_s), flint.arb(x_hi_s)
        r_mid = flint.arb(0)
        x_mid = x_lo
        for _ in range(24):
            x_mid = (x_lo + x_hi) / two_a
            m_mid, r_mid, _, _ = _wd_mass_radius_at_x0(x_mid)
            if m_mid < m_tgt:
                x_lo = x_mid
            else:
                x_hi = x_mid
        r_salp = r_mid * r_salpeter_factor_co.mid()
        # Exact Chandrasekhar f(x) = x(2 x^2 - 3) sqrt(1 + x^2) + 3 asinh(x) -> exact central |P_C| / P_deg
        f_x0 = x_mid * (two_a * x_mid * x_mid - three_a) * (one_a + x_mid * x_mid).sqrt() + three_a * (x_mid + (one_a + x_mid * x_mid).sqrt()).log()
        pc_over_pdeg_pct = ws_ratio_co.mid() * (two_a * (x_mid ** 4) / f_x0) * flint.arb(100)
        rel_diff_ideal_pct = (r_mid - r_obs) / r_obs * flint.arb(100)
        rel_diff_salp_pct = (r_salp - r_obs) / r_obs * flint.arb(100)
        wd_benchmarks[w_name] = {
            "M_obs_Msun": m_obs_s,
            "M_obs_unc_Msun": m_err_s,
            "R_obs_Rsun": r_obs_s,
            "R_obs_unc_Rsun": r_err_s,
            "T_eff_K": teff_s,
            "central_x0_pF_over_mec": _fmt_arb(x_mid, 15),
            "R_Chandrasekhar_zeroT_ideal_Rsun": _fmt_arb(r_mid, 15),
            "R_Salpeter_Coulomb_zeroT_Rsun": _fmt_arb(r_salp, 15),
            "Salpeter_central_PC_over_Pdeg_pct": _fmt_arb(pc_over_pdeg_pct, 10),
            "rel_diff_ideal_vs_HST_pct": _fmt_arb(rel_diff_ideal_pct, 10),
            "rel_diff_Salpeter_vs_HST_pct": _fmt_arb(rel_diff_salp_pct, 10),
            "pull_ideal_sigma": _fmt_arb((r_mid - r_obs) / r_err, 10),
            "pull_Salpeter_sigma": _fmt_arb((r_salp - r_obs) / r_err, 10),
            "thermal_envelope_inflation_needed_pct": _fmt_arb((r_obs - r_salp) / r_salp * flint.arb(100), 10),
        }

    # Check strict inverse mass-radius ordering across our computed relativistic curve:
    r_40eri_th = flint.arb(wd_benchmarks["40_Eri_B"]["R_Chandrasekhar_zeroT_ideal_Rsun"])
    r_proc_th = flint.arb(wd_benchmarks["Procyon_B"]["R_Chandrasekhar_zeroT_ideal_Rsun"])
    r_sir_th = flint.arb(wd_benchmarks["Sirius_B"]["R_Chandrasekhar_zeroT_ideal_Rsun"])

    # ── 4. Assemble Certified Witness ──
    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)

    tier_classification = {
        "policy": (
            "Explicit separation of Tier-1 exact [CommRing R] virial/Chandrasekhar/iron-56 theorems "
            "and 170/140-dps Taylor-series Lane-Emden constants vs Tier-2 CODATA G_N (F26 G_N/M_Pl "
            "explicitly OPEN), Salpeter Coulomb & finite-T H/He envelope corrections, and HST white-dwarf "
            "observations (fitted_parameters = 0, fake_retirements = 0, selected = 'none')."
        ),
        "tier1_exact_algebra_and_lane_emden_constants": [
            "Stage-T2 Lean 4 theorems (WhiteDwarfChandrasekharVirialInstabilityBridge.lean): exact virial total energy (3 gamma - 3) E = (3 gamma - 4) E_grav and trichotomy at gamma = 4/3, inverse-cube M R^3 = C_NR law, exact R^{12} cancellation & m_e-independence of M_Ch, inverse-square mu_e^2 M_Ch scaling, and exact iron-56 core-collapse ratio 196 M_Ch(Fe) = 169 M_Ch(CO)",
            "Dual-engine 170/140-dps Taylor-series Lane-Emden roots (0 quadratures, distinct orders/steps): n=3 (xi_1 = 6.89684862, omega_3^0 = 2.01823595) and n=3/2 (xi_1 = 3.65375374, omega_{3/2}^0 = 2.71405512)",
        ],
        "tier2_quarantined_open_inputs": [
            "Zero-global-instance Lean structure WhiteDwarfChandrasekharContinuumPremise quarantining HST Sirius B / 40 Eri B / Procyon B observations, Type Ia ignition (~1.38 M_sun), Salpeter Coulomb & finite-T H/He envelope inflation, and F26 (G_N / M_Pl) explicitly OPEN",
        ],
    }

    wb = WitnessBuilder(
        "white-dwarf-chandrasekhar-and-benchmarks",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "170-dps flint.arb + 140-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "0 numerical quadratures, selected=none, fake_retirements=0, q0Anchor=proton) certifying Lane-Emden "
        "n=3 (omega_3^0 = 2.01823595...) and n=3/2 (omega_{3/2}^0 = 2.71405512...) via exact Taylor stepping, "
        "the ideal & Salpeter-corrected C/O Chandrasekhar limits (1.456 / 1.420 M_sun), the iron-56 core-collapse "
        "limit (1.256 M_sun = 169/196 M_Ch(CO)), and HST Sirius B / 40 Eri B / Procyon B mass-radius benchmarks "
        "(F26 G_N/M_Pl explicitly OPEN)."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
        ("F26_GN_MPl_status", "OPEN_tier2_CODATA_input"),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
        "protocol": {
            "lean_module": "QOU.Nuclear.WhiteDwarfChandrasekharVirialInstabilityBridge",
            "premise_structure": "QOU.Nuclear.WhiteDwarfChandrasekharVirialInstabilityBridge.WhiteDwarfChandrasekharContinuumPremise",
            "global_instances": 0,
            "q0_anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "F26_GN_MPl_status": "OPEN",
        },
        "tier_classification": tier_classification,
        "sympy_exact_certification": sym_cert,
        "dual_engine_precision_certification": {
            "max_flint_vs_mpmath_diff": _fmt_arb(max_dual_diff, 20),
            "per_observable_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
        },
        "lane_emden_exact_taylor_constants_85dps": {
            "n3_xi_1": _fmt_arb(xi1_n3_a, OUT_DPS),
            "n3_omega_3_0": _fmt_arb(omega3_a, OUT_DPS),
            "n3over2_xi_1": _fmt_arb(xi1_n32_a, OUT_DPS),
            "n3over2_omega_3over2_0": _fmt_arb(omega32_a, OUT_DPS),
        },
        "chandrasekhar_mass_limits_85dps": {
            "M_Ch_CO_ideal_mu2_CODATA_mu_Msun": _fmt_arb(m_ch_co_mu_a, OUT_DPS),
            "M_Ch_CO_Salpeter_Coulomb_Msun": _fmt_arb(m_ch_co_salpeter_a, OUT_DPS),
            "M_Ch_CO_ideal_QOU_free_mN_Msun": _fmt_arb(m_ch_co_qou_mN_a, OUT_DPS),
            "M_Ch_Fe56_mu56over26_Msun": _fmt_arb(m_ch_fe_mu_a, OUT_DPS),
            "Fe56_over_CO_exact_169_over_196": _fmt_arb(flint.arb(169) / flint.arb(196), 20),
            "Salpeter_CO_WignerSeitz_E_C_over_E_kin": _fmt_arb(ws_ratio_co, 15),
            "Type_Ia_carbon_ignition_benchmark_Msun": "1.38",
        },
        "hst_white_dwarf_mass_radius_benchmarks": wd_benchmarks,
        "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_6_virial_and_chandrasekhar_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact symbolic verification",
        ),
        (
            "dual_engine_flint_vs_mpmath_lane_emden_and_MCh_below_1e95",
            bool(max_dual_diff < flint.arb("1e-95")),
            "170-dps flint.arb vs 140-dps mpmath Taylor-series cross-check (distinct orders & steps)",
        ),
        (
            "lane_emden_n3_and_n3over2_constants_match_canonical_digits",
            bool(
                abs(omega3_a - flint.arb("2.018235951")) < flint.arb("1e-8")
                and abs(omega32_a - flint.arb("2.714055120")) < flint.arb("1e-8")
            ),
            "Lane-Emden n=3 and n=3/2 Taylor-series certification",
        ),
        (
            "chandrasekhar_co_ideal_and_salpeter_limits_in_canonical_1p42_to_1p46_Msun",
            bool(
                flint.arb("1.45") < m_ch_co_mu_a < flint.arb("1.46")
                and flint.arb("1.41") < m_ch_co_salpeter_a < flint.arb("1.45")
            ),
            "Ideal and Salpeter-corrected C/O Chandrasekhar mass limits",
        ),
        (
            "iron56_core_collapse_limit_strictly_below_co_and_typeIa_1p38_Msun",
            bool(
                flint.arb("1.24") < m_ch_fe_mu_a < flint.arb("1.26")
                and m_ch_fe_mu_a < flint.arb("1.38") < m_ch_co_mu_a
            ),
            "Iron-56 core-collapse Chandrasekhar mass (mu_e = 56/26)",
        ),
        (
            "relativistic_white_dwarf_curve_strictly_inverse_radius_ordering",
            bool(r_sir_th < r_proc_th < r_40eri_th),
            "Strict inverse mass-radius ordering across Sirius B, Procyon B, 40 Eri B",
        ),
        (
            "cool_procyonB_zeroT_salpeter_radius_within_1p5sigma_of_HST",
            bool(
                abs(flint.arb(wd_benchmarks["Procyon_B"]["pull_Salpeter_sigma"])) < flint.arb("1.5")
                and abs(flint.arb(wd_benchmarks["Procyon_B"]["pull_ideal_sigma"])) < flint.arb("2.0")
            ),
            "Cool 7740 K Procyon B vs zero-T Salpeter & ideal Chandrasekhar radius",
        ),
        (
            "hot_siriusB_and_40EriB_show_positive_finiteT_envelope_inflation_within_7pct",
            bool(
                flint.arb("0") < flint.arb(wd_benchmarks["Sirius_B"]["thermal_envelope_inflation_needed_pct"]) < flint.arb("7.5")
                and flint.arb("0") < flint.arb(wd_benchmarks["40_Eri_B"]["thermal_envelope_inflation_needed_pct"]) < flint.arb("7.5")
            ),
            "Positive finite-T H-envelope inflation for hot DA white dwarfs Sirius B & 40 Eri B",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"Lane-Emden: n=3 xi1={_fmt_arb(xi1_n3_a, 11)}, omega3={_fmt_arb(omega3_a, 11)} | n=3/2 xi1={_fmt_arb(xi1_n32_a, 11)}, omega32={_fmt_arb(omega32_a, 11)} | max_dual={_fmt_arb(max_dual_diff, 8)}")
    print(f"M_Ch: CO_ideal={_fmt_arb(m_ch_co_mu_a, 6)} Msun | CO_Salpeter={_fmt_arb(m_ch_co_salpeter_a, 6)} Msun | QOU_mN={_fmt_arb(m_ch_co_qou_mN_a, 6)} Msun | Fe56={_fmt_arb(m_ch_fe_mu_a, 6)} Msun")
    for k, v in wd_benchmarks.items():
        print(f"  {k:10s} (M={v['M_obs_Msun']}, T={v['T_eff_K']}K): x0={v['central_x0_pF_over_mec'][:6]} | R_ideal={v['R_Chandrasekhar_zeroT_ideal_Rsun'][:8]} | R_Salp={v['R_Salpeter_Coulomb_zeroT_Rsun'][:8]} | R_HST={v['R_obs_Rsun']} | diff_ideal={v['rel_diff_ideal_vs_HST_pct'][:6]}% | env_infl={v['thermal_envelope_inflation_needed_pct'][:5]}%")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
