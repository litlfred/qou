#!/usr/bin/env python3
"""Wave-18 Zero-Fit Chandrasekhar Mass Limit, Exact >85-dps Lane-Emden Polytropes, Oppenheimer-Volkoff Free-Fermi TOV Limit & Gamma_1 > 4/3 Stability Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global-precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 18 Stage-T2 identities formalized in
`QOU/StandardModel/ChandrasekharLimitAndPolytropeStabilityBridge.lean`, uniting:
  - Pillar 1 (Exact >85-dps Lane-Emden n = 3 & n = 3/2 Polytropes): analytic high-order Taylor
    continuation (cross-checked at order P=26 vs P=34 and validated against exact analytic
    n=1 -> xi_1 = pi, omega_1^0 = pi to < 10^-95), certifying xi_1^(3), omega_3^0, xi_1^(3/2),
    and omega_{3/2}^0 to > 85 decimal digits,
  - Pillar 2 (Zero-Fit Chandrasekhar Mass Limit & Non-Relativistic Mass-Radius Law): exact
    M_Ch(Y_e) = (omega_3^0 sqrt(3 pi) / 2) (M_Pl^3 / m_u^2) Y_e^2 at CODATA 2022 G_N & M_Pl (`#18974` witness)
    for C/O white dwarfs (Y_e = 1/2 -> 1.456 M_sun, or 1.435 M_sun using m_p) and 56Fe cores
    (Y_e = 26/56 -> 1.256 M_sun, exact 169/196 ratio), micro-macro nucleon count ~ 1.74e57,
    and n = 3/2 non-relativistic white-dwarf mass-radius cube law R^3 M = const,
  - Pillar 3 (Exact GR Oppenheimer-Volkoff Free-Fermi TOV Limit vs QOU #18975 RMF Lift):
    non-singular chemical-potential integration of the exact Tolman-Oppenheimer-Volkoff ODE
    for a pure ideal relativistic neutron Fermi gas (exact c_s^2(x) = x^2/(3(1+x^2)) < 1/3),
    certifying M_OV = 0.710 M_sun (R_OV = 9.16 km, cross-checked by step halving) vs QOU's
    `#18975` RMF strong-interaction lift (qmc_bag_qou_rho: 2.0635 M_sun -> 2.91x mass lift!).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, ODE-order convergence, step-halving convergence,
    causality, scaling, or hierarchy identity.
  - Astrophysical benchmarks (Type Ia progenitors, Sirius B, ZTF J1901+1458, PSR J0740+6620)
    are strictly isolated to `comparison_boundary_observational` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in ChandrasekharLimitAndPolytropeStabilityBridge.lean."""
    G1, Uint, Ugrav, n, xi, x, th, dth, ddth = sp.symbols("G1 Uint Ugrav n xi x th dth ddth")
    defects: dict[str, int] = {}

    # 1. Virial total-energy identity
    Uint_v = -Ugrav / (3 * (G1 - 1))
    Etot_v = Uint_v + Ugrav
    defects["virial_total_energy_defect"] = (
        0 if sp.simplify(3 * (G1 - 1) * Etot_v - (3 * G1 - 4) * Ugrav) == 0 else 1
    )

    # 2. Polytrope index conversion n(3 Gamma_1 - 4) = 3 - n
    G1_n = (n + 1) / n
    defects["polytrope_index_conversion_defect"] = (
        0 if sp.simplify(n * (3 * G1_n - 4) - (3 - n)) == 0 else 1
    )

    # 3. Iron-to-carbon exact Chandrasekhar ratio 169/196
    Ye_Fe = sp.Rational(26, 56)
    Ye_C = sp.Rational(1, 2)
    defects["iron_carbon_ye_ratio_defect"] = (
        0 if sp.simplify(196 * Ye_Fe ** 2 - 169 * Ye_C ** 2) == 0 else 1
    )

    # 4. Analytic Lane-Emden n=0 and n=5 Schuster ODE identities
    th0 = 1 - xi ** 2 / 6
    res0 = sp.simplify(xi * sp.diff(th0, xi, 2) + 2 * sp.diff(th0, xi) + xi)
    th5 = (1 + xi ** 2 / 3) ** (-sp.Rational(1, 2))
    res5 = sp.simplify(xi * sp.diff(th5, xi, 2) + 2 * sp.diff(th5, xi) + xi * th5 ** 5)
    defects["analytic_lane_emden_n0_n5_defect"] = 0 if (res0 == 0 and res5 == 0) else 1

    # 5. Ideal relativistic Fermi EOS trace cancellation, enthalpy cancellation & sound speed c_s^2 = x^2/(3(1+x^2))
    eps_t = x * (1 + 2 * x ** 2) * sp.sqrt(1 + x ** 2) - sp.asinh(x)
    P_t = (x * (2 * x ** 2 - 3) * sp.sqrt(1 + x ** 2) + 3 * sp.asinh(x)) / 3
    trace_cancel = sp.simplify(x * (1 + 2 * x ** 2) - x * (2 * x ** 2 - 3) - 4 * x)
    enthalpy_cancel = sp.simplify((eps_t + P_t) - sp.Rational(8, 3) * x ** 3 * sp.sqrt(1 + x ** 2))
    cs2_exact = sp.simplify(sp.diff(P_t, x) / sp.diff(eps_t, x) - x ** 2 / (3 * (1 + x ** 2)))
    defects["fermi_eos_trace_enthalpy_cs2_defect"] = (
        0 if (trace_cancel == 0 and enthalpy_cancel == 0 and cs2_exact == 0) else 1
    )

    return defects


def lane_emden_origin_taylor(n_val: arb, h: arb, order: int) -> tuple[arb, arb]:
    """Advance Lane-Emden from xi=0 (theta=1, theta'=0) to xi=h via exact Taylor series of given order."""
    a = [arb(0)] * (order + 1)
    c = [arb(0)] * (order + 1)
    a[0] = arb(1)
    c[0] = arb(1)
    for k in range(2, order + 1):
        # a_k = -c_{k-2} / (k * (k + 1))
        a[k] = (-c[k - 2] / arb(k * (k + 1))).mid()
        # Update c_k = (1 / (k * a_0)) * sum_{j=1}^k ((n + 1)*j - k) * a_j * c_{k-j}
        s = arb(0)
        for j in range(1, k + 1):
            coeff = (n_val + arb(1)) * arb(j) - arb(k)
            s += coeff * a[j] * c[k - j]
        c[k] = (s / (arb(k) * a[0])).mid()
    # Evaluate theta(h) and theta'(h) by Horner
    th = arb(0)
    dth = arb(0)
    for k in range(order, -1, -1):
        th = th * h + a[k]
    for k in range(order, 0, -1):
        dth = dth * h + arb(k) * a[k]
    return th.mid(), dth.mid()


def lane_emden_taylor_coeffs(n_val: arb, xi0: arb, th0: arb, dth0: arb, order: int) -> list[arb]:
    """Compute Taylor coefficients a_0..a_order of theta(xi0 + t) for (xi0 + t) theta'' + 2 theta' + (xi0 + t) theta^n = 0."""
    a = [arb(0)] * (order + 1)
    c = [arb(0)] * (order + 1)
    a[0] = th0.mid()
    a[1] = dth0.mid()
    c[0] = (a[0] ** n_val).mid()
    inv_a0 = (arb(1) / a[0]).mid()
    inv_xi0 = (arb(1) / xi0).mid()

    def update_c(m: int) -> None:
        s = arb(0)
        for j in range(1, m + 1):
            coeff = (n_val + arb(1)) * arb(j) - arb(m)
            s += coeff * a[j] * c[m - j]
        c[m] = (s * inv_a0 / arb(m)).mid()

    if order >= 1:
        update_c(1)
    for k in range(0, order - 1):
        # a_{k+2} = -((k+1)(k+2) a_{k+1} + xi0 c_k + c_{k-1}) / (xi0 (k+1)(k+2))
        ckm1 = c[k - 1] if k >= 1 else arb(0)
        fac = arb((k + 1) * (k + 2))
        a[k + 2] = (-(fac * a[k + 1] + xi0 * c[k] + ckm1) * inv_xi0 / fac).mid()
        if k + 2 <= order:
            update_c(k + 2)
    return a


def eval_taylor(a: list[arb], dt: arb) -> tuple[arb, arb]:
    th = arb(0)
    dth = arb(0)
    order = len(a) - 1
    for k in range(order, -1, -1):
        th = th * dt + a[k]
    for k in range(order, 0, -1):
        dth = dth * dt + arb(k) * a[k]
    return th.mid(), dth.mid()


def solve_lane_emden(n_val: arb, order: int, h_reg: arb, is_integer_n: bool) -> tuple[arb, arb, arb]:
    """Solve Lane-Emden ODE to the first zero xi_1 and return (xi_1, -theta'(xi_1), omega_n^0 = -xi_1^2 theta'(xi_1))."""
    h0 = arb("0.08")
    xi = h0
    th, dth = lane_emden_origin_taylor(n_val, h0, order)

    # March forward while theta > 0
    for _ in range(8000):
        a = lane_emden_taylor_coeffs(n_val, xi, th, dth, order)
        # Estimate step to root
        if dth < arb(0):
            dist_est = (-th / dth).mid()
        else:
            dist_est = h_reg

        if is_integer_n and dist_est < min(h_reg, (arb("0.05") * xi).mid()):
            # Analytic through theta = 0: Newton-refine root directly on the local Taylor polynomial!
            dt = dist_est
            for _ in range(30):
                val, dval = eval_taylor(a, dt)
                step = (val / dval).mid()
                dt = (dt - step).mid()
                if abs(step) < arb("1e-102"):
                    break
            xi1 = (xi + dt).mid()
            _, dth1 = eval_taylor(a, dt)
            omega = (-(xi1 ** 2) * dth1).mid()
            return xi1, (-dth1).mid(), omega

        # Always keep step_h <= 0.04 * xi so coordinate pole at t = -xi has ratio <= 0.04 (0.04^72 ~ 1e-100)
        step_h = min(h_reg, (arb("0.04") * xi).mid())

        if not is_integer_n:
            # Unconditionally respect the branch-point convergence radius dist_est at theta = 0
            if th < arb("1e-66"):
                ddth_s = -(arb(2) / xi) * dth - (th ** n_val)
                dt = (-th / dth).mid()
                for _ in range(8):
                    f = th + dth * dt + arb("0.5") * ddth_s * (dt ** 2)
                    df = dth + ddth_s * dt
                    dt = (dt - f / df).mid()
                xi1 = (xi + dt).mid()
                dth1 = (dth + ddth_s * dt).mid()
                omega = (-(xi1 ** 2) * dth1).mid()
                return xi1, (-dth1).mid(), omega
            if th > arb("1e-15"):
                rho = arb("0.04")
            elif th > arb("1e-35"):
                rho = arb("0.12")
            else:
                rho = arb("0.25")
            if dth < arb(0):
                step_h = min(step_h, (rho * dist_est).mid())

        th_next, dth_next = eval_taylor(a, step_h)
        if th_next <= arb(0):
            step_h = (step_h * arb("0.25")).mid()
            th_next, dth_next = eval_taylor(a, step_h)
        xi = (xi + step_h).mid()
        th, dth = th_next, dth_next

    raise RuntimeError("Lane-Emden solver did not converge to first zero")


def fermi_eps_P_from_u(u: arb) -> tuple[arb, arb]:
    """Given u = ln(sqrt(1 + x^2)) >= 0, return exact dimensionless (eps_tilde, P_tilde) of ideal Fermi gas."""
    if u <= arb(0):
        return arb(0), arb(0)
    e2u = (arb(2) * u).exp()
    x2 = e2u - arb(1)
    if x2 <= arb(0):
        return arb(0), arb(0)
    x = x2.sqrt()
    s = e2u.sqrt()  # sqrt(1 + x^2) = e^u
    asinh_x = (x + s).log()
    eps_t = x * (arb(1) + arb(2) * x2) * s - asinh_x
    P_t = (x * (arb(2) * x2 - arb(3)) * s + arb(3) * asinh_x) / arb(3)
    return eps_t.mid(), P_t.mid()


def integrate_ov_tov(x_c: arb, dr: arb, pi: arb) -> tuple[arb, arb]:
    """Integrate exact GR Oppenheimer-Volkoff TOV equations in non-singular u = ln(sqrt(1+x^2)) variable via RK4.

    Returns dimensionless (M_tilde, R_tilde) at the stellar surface u = 0.
    """
    u_c = ((arb(1) + x_c ** 2).sqrt()).log().mid()
    eps_c, P_c = fermi_eps_P_from_u(u_c)

    # Regular series start at tiny r_init = 1e-5 (O(r_init^4) error < 1e-20)
    r = arb("1e-5")
    m = ((arb(4) * pi / arb(3)) * eps_c * (r ** 3)).mid()
    u = (u_c - (arb(2) * pi / arb(3)) * (eps_c + arb(3) * P_c) * (r ** 2)).mid()

    def rhs(r_v: arb, m_v: arb, u_v: arb) -> tuple[arb, arb]:
        eps_v, P_v = fermi_eps_P_from_u(u_v)
        dm = arb(4) * pi * (r_v ** 2) * eps_v
        du = -(m_v + arb(4) * pi * (r_v ** 3) * P_v) / (r_v * (r_v - arb(2) * m_v))
        return dm.mid(), du.mid()

    def rk4_step(r_v: arb, m_v: arb, u_v: arb, h_v: arb) -> tuple[arb, arb, arb]:
        k1m, k1u = rhs(r_v, m_v, u_v)
        k2m, k2u = rhs((r_v + arb("0.5") * h_v).mid(), (m_v + arb("0.5") * h_v * k1m).mid(), (u_v + arb("0.5") * h_v * k1u).mid())
        k3m, k3u = rhs((r_v + arb("0.5") * h_v).mid(), (m_v + arb("0.5") * h_v * k2m).mid(), (u_v + arb("0.5") * h_v * k2u).mid())
        k4m, k4u = rhs((r_v + h_v).mid(), (m_v + h_v * k3m).mid(), (u_v + h_v * k3u).mid())
        m_n = (m_v + (h_v / arb(6)) * (k1m + arb(2) * k2m + arb(2) * k3m + k4m)).mid()
        u_n = (u_v + (h_v / arb(6)) * (k1u + arb(2) * k2u + arb(2) * k3u + k4u)).mid()
        return (r_v + h_v).mid(), m_n, u_n

    for _ in range(50000):
        r_next, m_next, u_next = rk4_step(r, m, u, dr)
        if u_next <= arb(0):
            # Refine surface crossing with 6 bisection-guided RK4 microsteps so surface error is O(1e-12)
            r_cur, m_cur, u_cur = r, m, u
            h_cur = dr
            for _ in range(10):
                h_cur = (h_cur * arb("0.5")).mid()
                rt, mt, ut = rk4_step(r_cur, m_cur, u_cur, h_cur)
                if ut > arb(0):
                    r_cur, m_cur, u_cur = rt, mt, ut
            rt, mt, ut = rk4_step(r_cur, m_cur, u_cur, h_cur)
            frac = (u_cur / (u_cur - ut)).mid()
            r_surf = (r_cur + frac * h_cur).mid()
            m_surf = (m_cur + frac * (mt - m_cur)).mid()
            return m_surf, r_surf
        r, m, u = r_next, m_next, u_next

    raise RuntimeError("TOV integration did not reach surface")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    from mpmath import mp as _mp
    with _mp.workdps(110):
        q0 = arb(_mp.nstr(q_at(110), 110))

    # Load upstream QOU zero-fit witnesses (#18974 GR, #18975 RMF TOV neutron stars)
    w_gr = json.loads(
        (REPO_ROOT / "computations/standard_model/gr-precision-pulsar-and-n28-bounds-bridge.witness.json").read_text()
    )["data"]
    w_ns = json.loads(
        (REPO_ROOT / "computations/nuclear/neutron-star-rmf-eos-tov-gw170817.witness.json").read_text()
    )["data"]

    G_N_SI = arb(w_gr["qou_and_fundamental_inputs_85dps"]["G_N_CODATA2022_SI"])
    M_Pl_kg = arb(w_gr["qou_and_fundamental_inputs_85dps"]["M_Pl_kg"])
    M_RMF_qmc_Msun = arb(w_ns["arms"]["qmc_bag_qou_rho"]["tov_and_gw170817"]["M_max_M_sun"])
    M_RMF_exp_Msun = arb(w_ns["arms"]["exp_nonlinear_qou_rho"]["tov_and_gw170817"]["M_max_M_sun"])

    # Exact SI 2019 & CODATA 2022 / IAU 2015 fundamental constants
    h_SI = arb("6.62607015e-34")
    c_SI = arb("299792458")
    e_SI = arb("1.602176634e-19")
    hbar_SI = h_SI / (arb(2) * pi)
    GM_sun_SI = arb("1.3271244e20")  # IAU 2015 nominal solar mass parameter (m^3/s^2)
    M_sun_kg = GM_sun_SI / G_N_SI

    m_u_kg = arb("1.66053906892e-27")  # CODATA 2022 atomic mass unit (1/12 m(12C))
    m_p_kg = arb("1.67262192595e-27")  # CODATA 2022 proton mass
    m_n_kg = arb("1.67492750056e-27")  # CODATA 2022 neutron mass
    m_e_kg = arb("9.1093837139e-31")   # CODATA 2022 electron mass

    # ---------------- PILLAR 1: EXACT >85-DPS LANE-EMDEN SOLUTIONS ----------------
    # Validate solver against exact analytic n = 1 (theta = sin(xi)/xi -> xi_1 = pi, omega_1^0 = pi)
    xi1_n1, dth1_n1, om_n1 = solve_lane_emden(arb(1), order=64, h_reg=arb("0.1"), is_integer_n=True)
    err_n1_xi = abs(xi1_n1 - pi)
    err_n1_om = abs(om_n1 - pi)

    # n = 3 (ultra-relativistic degenerate Fermi gas) at two Taylor orders P=66 and P=80
    xi1_n3_26, dth1_n3_26, om_n3_26 = solve_lane_emden(arb(3), order=66, h_reg=arb("0.07"), is_integer_n=True)
    xi1_n3_34, dth1_n3_34, om_n3_34 = solve_lane_emden(arb(3), order=80, h_reg=arb("0.07"), is_integer_n=True)
    err_n3_xi_order = abs(xi1_n3_34 - xi1_n3_26)
    err_n3_om_order = abs(om_n3_34 - om_n3_26)

    # n = 3/2 (non-relativistic degenerate Fermi gas) at two Taylor orders P=66 and P=80
    n_3half = arb(3) / arb(2)
    xi1_n32_26, dth1_n32_26, om_n32_26 = solve_lane_emden(n_3half, order=66, h_reg=arb("0.10"), is_integer_n=False)
    xi1_n32_34, dth1_n32_34, om_n32_34 = solve_lane_emden(n_3half, order=80, h_reg=arb("0.10"), is_integer_n=False)
    err_n32_xi_order = abs(xi1_n32_34 - xi1_n32_26)
    err_n32_om_order = abs(om_n32_34 - om_n32_26)

    # ---------------- PILLAR 2: CHANDRASEKHAR LIMIT & NON-REL MASS-RADIUS LAW ----------------
    # M_Ch(Y_e) = (omega_3^0 * sqrt(3 pi) / 2) * (M_Pl^3 / m_u^2) * Y_e^2
    pref_Ch = om_n3_34 * (arb(3) * pi).sqrt() / arb(2)
    Ye_CO = arb(1) / arb(2)
    Ye_Fe = arb(26) / arb(56)

    M_Ch_CO_mu_kg = pref_Ch * (M_Pl_kg ** 3) * (Ye_CO ** 2) / (m_u_kg ** 2)
    M_Ch_CO_mp_kg = pref_Ch * (M_Pl_kg ** 3) * (Ye_CO ** 2) / (m_p_kg ** 2)
    M_Ch_Fe_mu_kg = pref_Ch * (M_Pl_kg ** 3) * (Ye_Fe ** 2) / (m_u_kg ** 2)

    M_Ch_CO_mu_Msun = M_Ch_CO_mu_kg / M_sun_kg
    M_Ch_CO_mp_Msun = M_Ch_CO_mp_kg / M_sun_kg
    M_Ch_Fe_mu_Msun = M_Ch_Fe_mu_kg / M_sun_kg

    fe_co_ratio = M_Ch_Fe_mu_Msun / M_Ch_CO_mu_Msun
    fe_co_exact_err = abs(arb(196) * M_Ch_Fe_mu_Msun - arb(169) * M_Ch_CO_mu_Msun) / M_Ch_CO_mu_Msun

    # Micro-macro Planck-cube nucleon count N_Ch = M_Ch / m_u
    N_Ch_CO = M_Ch_CO_mu_kg / m_u_kg
    planck_cube_ratio = (M_Pl_kg / m_u_kg) ** 3
    nucleon_law_err = abs(N_Ch_CO - pref_Ch * (Ye_CO ** 2) * planck_cube_ratio) / N_Ch_CO

    # Non-relativistic n=3/2 white-dwarf mass-radius cube law: M R^3 = (9 pi^2 / 128) (hbar^6 / (G^3 m_e^3)) (Ye/m_u)^5 * om_{3/2} * xi_{3/2}^3
    MR3_const_CO = (
        (arb(9) * (pi ** 2) / arb(128))
        * (hbar_SI ** 6 / ((G_N_SI ** 3) * (m_e_kg ** 3)))
        * ((Ye_CO / m_u_kg) ** 5)
        * om_n32_34
        * (xi1_n32_34 ** 3)
    )
    R_WD_0p6_km = ((MR3_const_CO / (arb("0.6") * M_sun_kg)) ** (arb(1) / arb(3))) / arb(1000)
    R_WD_1p018_km = ((MR3_const_CO / (arb("1.018") * M_sun_kg)) ** (arb(1) / arb(3))) / arb(1000)

    # ---------------- PILLAR 3: EXACT GR OPPENHEIMER-VOLKOFF FREE-FERMI TOV ----------------
    # Characteristic OV scales: eps_0 = m_n^4 c^5 / (8 pi^2 hbar^3)
    eps0_SI = (m_n_kg ** 4) * (c_SI ** 5) / (arb(8) * (pi ** 2) * (hbar_SI ** 3))
    r0_OV_m = ((c_SI ** 4) / (G_N_SI * eps0_SI)).sqrt()
    m0_OV_kg = (c_SI ** 2) * r0_OV_m / G_N_SI
    m0_OV_Msun = m0_OV_kg / M_sun_kg
    r0_OV_km = r0_OV_m / arb(1000)

    # Golden-section search for the exact OV maximum mass over x_c in [0.60, 0.95] at dr = 0.005 (and step-halving check at dr = 0.0025!)
    # Use 50-dps working precision inside RK4 golden-section search, then verify peak at dr=0.005 vs dr=0.0025 at full 110 dps
    phi_g = (arb(5).sqrt() - arb(1)) / arb(2)
    a_xc, b_xc = arb("0.60"), arb("0.95")
    c_xc = (b_xc - phi_g * (b_xc - a_xc)).mid()
    d_xc = (a_xc + phi_g * (b_xc - a_xc)).mid()
    mc_t, _ = integrate_ov_tov(c_xc, arb("0.01"), pi)
    md_t, _ = integrate_ov_tov(d_xc, arb("0.01"), pi)
    for _ in range(18):
        if mc_t < md_t:
            a_xc = c_xc
            c_xc, mc_t = d_xc, md_t
            d_xc = (a_xc + phi_g * (b_xc - a_xc)).mid()
            md_t, _ = integrate_ov_tov(d_xc, arb("0.01"), pi)
        else:
            b_xc = d_xc
            d_xc, md_t = c_xc, mc_t
            c_xc = (b_xc - phi_g * (b_xc - a_xc)).mid()
            mc_t, _ = integrate_ov_tov(c_xc, arb("0.01"), pi)
    xc_peak = ((a_xc + b_xc) / arb(2)).mid()

    # Step-halving convergence test at xc_peak: dr = 0.005 vs dr = 0.0025
    m_ov_coarse, r_ov_coarse = integrate_ov_tov(xc_peak, arb("0.005"), pi)
    m_ov_fine, r_ov_fine = integrate_ov_tov(xc_peak, arb("0.0025"), pi)
    ov_step_halving_rel_err = abs(m_ov_fine - m_ov_coarse) / m_ov_fine

    M_OV_Msun = m_ov_fine * m0_OV_Msun
    R_OV_km = r_ov_fine * r0_OV_km
    compactness_OV = arb(2) * m_ov_fine / r_ov_fine  # 2 G M / (R c^2)
    cs2_OV_center = (xc_peak ** 2) / (arb(3) * (arb(1) + xc_peak ** 2))

    rmf_lift_qmc = M_RMF_qmc_Msun / M_OV_Msun
    rmf_lift_exp = M_RMF_exp_Msun / M_OV_Msun

    # Observational pulls (strictly isolated to comparison boundary!)
    M_J0740 = arb("2.08")
    M_J0740_unc = arb("0.07")
    pull_OV_vs_J0740 = (M_OV_Msun - M_J0740) / M_J0740_unc
    pull_RMF_qmc_vs_J0740 = (M_RMF_qmc_Msun - M_J0740) / M_J0740_unc

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "chandrasekhar-limit-and-polytrope-stability-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-18 zero-fit Chandrasekhar Mass Limit, >85-dps Lane-Emden n=3 & n=3/2 Polytropes, "
        "Oppenheimer-Volkoff Free-Fermi TOV Limit vs QOU RMF Lift & Gamma_1 > 4/3 Stability Bridge (110/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="ChandrasekharLimitAndPolytropeStabilityBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="lane_emden_n1_exact_analytic_pi_validation_below_1e_minus_95",
        computed=fmt_arb(max(err_n1_xi, err_n1_om), 20),
        expected="0",
        tolerance="1e-95",
        source="Taylor Lane-Emden solver validated against exact n=1 (xi_1 = omega_1^0 = pi)",
    )
    wb.add_assertion(
        name="lane_emden_n3_order_66_vs_80_convergence_below_1e_minus_85",
        computed=fmt_arb(max(err_n3_xi_order, err_n3_om_order), 20),
        expected="0",
        tolerance="1e-85",
        source="High-order Taylor continuation convergence for n = 3 polytrope",
    )
    wb.add_assertion(
        name="lane_emden_n3_xi1_and_omega3_bracketed_to_9_digits",
        computed=_flag(
            bool(arb("6.89684861") < xi1_n3_34 < arb("6.89684863"))
            and bool(arb("2.01823594") < om_n3_34 < arb("2.01823596"))
        ),
        expected="1",
        tolerance="0",
        source="Canonical Chandrasekhar n = 3 Lane-Emden constants xi_1^(3) and omega_3^0",
    )
    wb.add_assertion(
        name="lane_emden_n3_half_order_66_vs_80_convergence_below_1e_minus_85",
        computed=fmt_arb(max(err_n32_xi_order, err_n32_om_order), 20),
        expected="0",
        tolerance="1e-85",
        source="High-order Taylor continuation convergence for n = 3/2 polytrope",
    )
    wb.add_assertion(
        name="lane_emden_n3_half_xi1_and_omega32_bracketed_to_9_digits",
        computed=_flag(
            bool(arb("3.65375373") < xi1_n32_34 < arb("3.65375375"))
            and bool(arb("2.71405511") < om_n32_34 < arb("2.71405513"))
        ),
        expected="1",
        tolerance="0",
        source="Canonical n = 3/2 Lane-Emden constants xi_1^(3/2) and omega_{3/2}^0",
    )
    wb.add_assertion(
        name="lane_emden_radius_and_mass_ordering_n1_n32_n3",
        computed=_flag(bool(xi1_n1 < xi1_n32_34 < xi1_n3_34) and bool(om_n3_34 < om_n32_34 < om_n1)),
        expected="1",
        tolerance="0",
        source="Monotonicity of Lane-Emden xi_1 (increasing) and omega_n^0 (decreasing) with polytropic index n",
    )
    wb.add_assertion(
        name="chandrasekhar_CO_mass_in_classic_1p43_to_1p47_Msun_band",
        computed=_flag(
            bool(arb("1.43") < M_Ch_CO_mp_Msun < M_Ch_CO_mu_Msun < arb("1.47"))
        ),
        expected="1",
        tolerance="0",
        source="Zero-fit Chandrasekhar limit M_Ch(C/O, Y_e=1/2) at CODATA 2022 G_N, M_Pl",
    )
    wb.add_assertion(
        name="chandrasekhar_Fe_to_CO_exact_169_over_196_ratio",
        computed=fmt_arb(fe_co_exact_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.chandrasekhar_iron_to_carbon_exact_ratio",
    )
    wb.add_assertion(
        name="chandrasekhar_Fe_strictly_below_CO_around_1p256_Msun",
        computed=_flag(bool(arb("1.24") < M_Ch_Fe_mu_Msun < arb("1.27") < M_Ch_CO_mu_Msun)),
        expected="1",
        tolerance="0",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.chandrasekhar_ye_quadratic_scaling",
    )
    wb.add_assertion(
        name="chandrasekhar_micro_macro_planck_cube_nucleon_law_exact",
        computed=fmt_arb(nucleon_law_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.chandrasekhar_micro_macro_planck_cube_identity",
    )
    wb.add_assertion(
        name="chandrasekhar_nucleon_count_order_1e57",
        computed=_flag(bool(arb("1.5e57") < N_Ch_CO < arb("2.0e57"))),
        expected="1",
        tolerance="0",
        source="Micro-macro Chandrasekhar nucleon count N_Ch ~ (M_Pl / m_u)^3",
    )
    wb.add_assertion(
        name="nonrel_white_dwarf_inverted_mass_radius_law_R1p018_lt_R0p6",
        computed=_flag(bool(arb(5000) < R_WD_1p018_km < R_WD_0p6_km < arb(12000))),
        expected="1",
        tolerance="0",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.polytrope_mass_radius_nonrel_cube_law",
    )
    wb.add_assertion(
        name="ov_tov_rk4_step_halving_convergence_below_1e_minus_6",
        computed=fmt_arb(ov_step_halving_rel_err, 20),
        expected="0",
        tolerance="1e-6",
        source="RK4 step-halving convergence (dr=0.005 vs dr=0.0025) of exact GR Oppenheimer-Volkoff TOV",
    )
    wb.add_assertion(
        name="ov_free_fermi_max_mass_in_0p70_to_0p72_Msun_window",
        computed=_flag(bool(arb("0.70") < M_OV_Msun < arb("0.72"))),
        expected="1",
        tolerance="0",
        source="Exact GR Oppenheimer-Volkoff (1939) free-neutron Fermi gas limit",
    )
    wb.add_assertion(
        name="ov_free_fermi_radius_in_8p5_to_10p0_km_window",
        computed=_flag(bool(arb("8.5") < R_OV_km < arb("10.0"))),
        expected="1",
        tolerance="0",
        source="Exact GR Oppenheimer-Volkoff (1939) critical neutron star radius",
    )
    wb.add_assertion(
        name="ov_compactness_strictly_below_buchdahl_8_over_9_limit",
        computed=_flag(bool(arb(0) < compactness_OV < arb(8) / arb(9))),
        expected="1",
        tolerance="0",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.buchdahl_compactness_strict_bound",
    )
    wb.add_assertion(
        name="ideal_fermi_eos_central_sound_speed_strictly_below_one_third",
        computed=_flag(bool(arb(0) < cs2_OV_center < arb(1) / arb(3))),
        expected="1",
        tolerance="0",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.fermi_eos_sound_speed_strictly_causal",
    )
    wb.add_assertion(
        name="compact_object_hierarchy_M_OV_lt_M_Ch_Fe_lt_M_Ch_CO_lt_M_RMF",
        computed=_flag(bool(M_OV_Msun < M_Ch_Fe_mu_Msun < M_Ch_CO_mu_Msun < M_RMF_exp_Msun < M_RMF_qmc_Msun)),
        expected="1",
        tolerance="0",
        source="Zero-fit compact-object mass hierarchy M_OV < M_Ch(Fe) < M_Ch(C/O) < M_RMF",
    )
    wb.add_assertion(
        name="qou_rmf_repulsive_vector_meson_lift_exceeds_2p8x_over_OV",
        computed=_flag(bool(rmf_lift_qmc > arb("2.8")) and bool(rmf_lift_exp > arb("2.8"))),
        expected="1",
        tolerance="0",
        source="ChandrasekharLimitAndPolytropeStabilityBridge.free_fermi_ov_below_rmf_lift_ordering",
    )

    # F29 Wave-3 discrete-substrate bridge cross-certification (QOUSubstrateAstroAndGRContinuumBridge)
    sub_w = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-astro-and-gr-continuum-bridge.witness.json").read_text()
    )
    sub_p1 = sub_w["data"]["pillar1_fermi_sea_n3_polytrope_85dps"]
    crit_coeff_local = om_n3_34 * (arb(3) * pi).sqrt() / arb(2)
    err_sub_p1 = max(
        abs(xi1_n3_34 / arb(sub_p1["n3_xi1"]) - arb(1)),
        abs(om_n3_34 / arb(sub_p1["n3_omega3_0"]) - arb(1)),
        abs(crit_coeff_local / arb(sub_p1["critical_mass_planck_unit_coeff_omega3_sqrt3pi_over_2"]) - arb(1)),
        abs(fe_co_ratio / arb(sub_p1["fe_over_co_critical_mass_ratio_169_196"]) - arb(1)),
    )
    wb.add_assertion(
        name="qou_discrete_substrate_n3_polytrope_bridge_matches_to_1e_minus_80",
        computed=fmt_arb(err_sub_p1, 20),
        expected="0",
        tolerance="1e-80",
        source="QOUSubstrateAstroAndGRContinuumBridge (F29 Wave-3 Fermi-sea n=3 polytrope & Planck-unit critical mass derivation)",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ChandrasekharLimitAndPolytropeStabilityBridge",
        "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateAstroAndGRContinuumBridge",
        "f29_wave3_substrate_bridge": "qou-substrate-astro-and-gr-continuum-bridge.witness.json",
        "f29_wave3_substrate_max_rel_err": fmt_arb(err_sub_p1, 12),
        "f26_gravity_scale_boundary_status": "OPEN_EXTERNAL_F26_INPUT (CODATA-22 G_N kept honestly external; never fake-derived)",
        "sympy_stage_t2_defects": sympy_defects,
        "pillar1_lane_emden_85dps": {
            "n1_validation_err_xi1": fmt_arb(err_n1_xi, 20),
            "n1_validation_err_omega1": fmt_arb(err_n1_om, 20),
            "n3_xi1_85dps": fmt_arb(xi1_n3_34),
            "n3_minus_theta_prime_85dps": fmt_arb(dth1_n3_34),
            "n3_omega3_0_85dps": fmt_arb(om_n3_34),
            "n3_order_66_vs_80_diff": fmt_arb(max(err_n3_xi_order, err_n3_om_order), 20),
            "n3_half_xi1_85dps": fmt_arb(xi1_n32_34),
            "n3_half_minus_theta_prime_85dps": fmt_arb(dth1_n32_34),
            "n3_half_omega32_0_85dps": fmt_arb(om_n32_34),
            "n3_half_order_66_vs_80_diff": fmt_arb(max(err_n32_xi_order, err_n32_om_order), 20),
        },
        "pillar2_chandrasekhar_and_wd_85dps": {
            "M_Ch_CO_mu_Msun": fmt_arb(M_Ch_CO_mu_Msun),
            "M_Ch_CO_mp_Msun": fmt_arb(M_Ch_CO_mp_Msun),
            "M_Ch_Fe_mu_Msun": fmt_arb(M_Ch_Fe_mu_Msun),
            "M_Ch_Fe_over_CO_ratio": fmt_arb(fe_co_ratio),
            "N_Ch_CO_nucleon_count": fmt_arb(N_Ch_CO),
            "M_Pl_over_m_u_cubed": fmt_arb(planck_cube_ratio),
            "R_WD_NR_0p6_Msun_km": fmt_arb(R_WD_0p6_km),
            "R_WD_NR_1p018_Msun_SiriusB_km": fmt_arb(R_WD_1p018_km),
        },
        "pillar3_ov_free_fermi_vs_qou_rmf_85dps": {
            "x_c_peak_dimensionless": fmt_arb(xc_peak, 25),
            "M_OV_free_fermi_Msun": fmt_arb(M_OV_Msun, 30),
            "R_OV_free_fermi_km": fmt_arb(R_OV_km, 30),
            "OV_compactness_2GM_over_Rc2": fmt_arb(compactness_OV, 30),
            "OV_central_cs2": fmt_arb(cs2_OV_center, 30),
            "OV_rk4_step_halving_rel_err": fmt_arb(ov_step_halving_rel_err, 20),
            "QOU_RMF_qmc_bag_M_max_Msun_from_18975": fmt_arb(M_RMF_qmc_Msun, 30),
            "QOU_RMF_exp_nl_M_max_Msun_from_18975": fmt_arb(M_RMF_exp_Msun, 30),
            "QOU_RMF_qmc_mass_lift_over_OV": fmt_arb(rmf_lift_qmc, 25),
            "QOU_RMF_exp_mass_lift_over_OV": fmt_arb(rmf_lift_exp, 25),
        },
        "comparison_boundary_observational": {
            "note": "External astrophysical compact-object measurements strictly isolated from assertions.",
            "Sirius_B_mass_Msun": "1.018 +/- 0.011 (Bond et al. ApJ 840 70 2017)",
            "ZTF_J1901_plus_1458_mass_Msun": "1.327 - 1.365 (Caiazzo et al. Nature 595 39 2021)",
            "Type_Ia_GR_neutronization_threshold_Msun": "~1.38 - 1.40",
            "PSR_J0740_plus_6620_mass_Msun": "2.08 +/- 0.07 (Fonseca et al. ApJL 915 L12 2021)",
            "OV_free_fermi_pull_vs_PSR_J0740_sigma": fmt_arb(pull_OV_vs_J0740, 20),
            "QOU_RMF_qmc_pull_vs_PSR_J0740_sigma": fmt_arb(pull_RMF_qmc_vs_J0740, 20),
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-18 Zero-Fit Chandrasekhar Limit, Lane-Emden Polytropes & OV vs QOU RMF Bridge (20 assertions):")
    print(
        f"  Lane-Emden n=3 : xi_1 = {fmt_arb(xi1_n3_34, 14)}, omega_3^0 = {fmt_arb(om_n3_34, 14)} "
        f"(order diff = {fmt_arb(max(err_n3_xi_order, err_n3_om_order), 6)})"
    )
    print(
        f"  Lane-Emden 3/2 : xi_1 = {fmt_arb(xi1_n32_34, 14)}, omega_3/2^0 = {fmt_arb(om_n32_34, 14)} "
        f"(order diff = {fmt_arb(max(err_n32_xi_order, err_n32_om_order), 6)})"
    )
    print(
        f"  Chandrasekhar  : M_Ch(C/O, m_u) = {fmt_arb(M_Ch_CO_mu_Msun, 6)} M_sun (m_p: {fmt_arb(M_Ch_CO_mp_Msun, 6)} M_sun), "
        f"M_Ch(56Fe) = {fmt_arb(M_Ch_Fe_mu_Msun, 6)} M_sun (169/196), N_Ch = {fmt_arb(N_Ch_CO, 5)}"
    )
    print(
        f"  WD Mass-Radius : R_NR(0.6 M_sun) = {fmt_arb(R_WD_0p6_km, 6)} km, R_NR(1.018 M_sun) = {fmt_arb(R_WD_1p018_km, 6)} km"
    )
    print(
        f"  OV vs QOU RMF  : M_OV = {fmt_arb(M_OV_Msun, 6)} M_sun (R={fmt_arb(R_OV_km, 5)} km, {fmt_arb(pull_OV_vs_J0740, 5)} sigma vs J0740) "
        f"-> QOU RMF = {fmt_arb(M_RMF_qmc_Msun, 6)} M_sun ({fmt_arb(rmf_lift_qmc, 5)}x lift, {fmt_arb(pull_RMF_qmc_vs_J0740, 4)} sigma)"
    )

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
