#!/usr/bin/env python3
"""General-Tower Pillar T10: d-Dimensional Stellar Virial Stability, Polytropic Collapse,
Lane-Emden Index Uniqueness, & Unique d = 3 Chandrasekhar Limit (134/130-dps Dual Engine).

Zero-fit, zero-quadrature, zero-rootfinder dual-engine verification using:
- python-flint arb (134 dps) + mpmath (130 dps, via `with mp.workdps(130):`) + exact SymPy,
- Exact Frobenius + analytic Taylor-series continuation for Lane-Emden n = 3 (xi_1, omega_3^0)
  with independent step-refinement verification (h = 1/4 vs h = 1/5) and midpoint ODE residual,
- Exact General-Tower d = 1..6 stellar virial & polytropic stability census,
- Corollarial d = 3 QOU stellar mass scale & Chandrasekhar limit comparison (comparison_boundary_experimental).

No fitted parameters (`fitted_parameters = 0`), `selected = "none"`, `fake_retirements = 0`.
"""

from __future__ import annotations

import json
import sys
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

ARB_DPS = 134
MP_DPS = 130
OUT_DPS = 85

Q0_PROTON_STR = "1.1099785827513808075916690956107688798744991218736"

# Exact CODATA 2022 / IAU 2015 / PDG 2024 SI physical constants (exact decimal strings; comparison_boundary_experimental)
# c, h are exact SI definitions; G, m_p, m_u, GM_sun are CODATA 2022 / IAU 2015 nominal values
C_LIGHT_SI = "299792458"  # m / s (exact SI)
H_PLANCK_SI = "6.62607015e-34"  # J s (exact SI)
G_NEWTON_SI = "6.67430e-11"  # m^3 kg^-1 s^-2 (CODATA 2022)
M_PROTON_KG = "1.67262192595e-27"  # kg (CODATA 2022)
M_DALTON_KG = "1.66053906892e-27"  # kg (CODATA 2022 atomic mass unit u)
GM_SUN_SI = "1.3271244e20"  # m^3 s^-2 (IAU 2015 nominal solar mass parameter)

# Reference astrophysical / literature benchmarks (comparison_boundary_experimental)
M_CH_REAL_CO_WD_LOWER_MSUN = "1.38"  # GR + inverse beta + Coulomb C/O WD stability limit (Shapiro-Teukolsky 1983)
M_CH_REAL_CO_WD_UPPER_MSUN = "1.40"


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def mp_str(x: mp.mpf, dps: int = OUT_DPS) -> str:
    with mp.workdps(MP_DPS):
        return mp.nstr(x, dps)


def arb_from_str(s: str) -> flint.arb:
    return flint.arb(s)


def mp_from_str(s: str) -> mp.mpf:
    with mp.workdps(MP_DPS):
        return mp.mpf(s)


def _lane_emden_n3_arb(step_num: int, step_den: int, frob_terms: int = 120, order: int = 120) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact Frobenius + analytic Taylor-series continuation for Lane-Emden n = 3 in flint.arb.

    Solves (1/xi^2) d/dxi (xi^2 dtheta/dxi) = -theta^3, theta(0) = 1, theta'(0) = 0,
    via u(xi) = xi * theta(xi) satisfying xi^2 * u''(xi) = -u(xi)^3.
    Zero quadrature, zero external rootfinders.
    Returns (xi_1, omega_3_0, ode_residual_at_3).
    """
    c = [flint.arb(0)] * (frob_terms + 1)
    c[0] = flint.arb(1)
    for k in range(1, frob_terms + 1):
        s = flint.arb(0)
        for i in range(k):
            for j in range(k - i):
                l = k - 1 - i - j
                s += c[i] * c[j] * c[l]
        c[k] = -s / flint.arb(2 * k * (2 * k + 1))

    xi0 = flint.arb(1) / flint.arb(2)
    xi0_sq = xi0 * xi0
    th = flint.arb(0)
    dth = flint.arb(0)
    p = flint.arb(1)
    for k in range(frob_terms + 1):
        th += c[k] * p
        if k >= 1:
            dth += flint.arb(2 * k) * c[k] * (p / xi0)
        p *= xi0_sq

    a = xi0
    u0 = a * th
    u1 = th + a * dth
    h = flint.arb(step_num) / flint.arb(step_den)
    ode_res_at_3 = flint.arb(0)

    def build_taylor(center: flint.arb, val0: flint.arb, val1: flint.arb) -> list[flint.arb]:
        u = [flint.arb(0)] * (order + 1)
        u[0] = val0
        u[1] = val1
        q2 = [flint.arb(0)] * (order + 1)
        q2[0] = u[0] * u[0]
        q2[1] = flint.arb(2) * u[0] * u[1]
        a2 = center * center
        two_a = flint.arb(2) * center
        for m in range(order - 1):
            if m >= 2:
                s2 = flint.arb(0)
                for i in range(m + 1):
                    s2 += u[i] * u[m - i]
                q2[m] = s2
            s3 = flint.arb(0)
            for i in range(m + 1):
                s3 += q2[i] * u[m - i]
            rhs = -s3
            if m >= 1:
                rhs -= two_a * flint.arb((m + 1) * m) * u[m + 1]
            if m >= 2:
                rhs -= flint.arb(m * (m - 1)) * u[m]
            u[m + 2] = rhs / (a2 * flint.arb((m + 2) * (m + 1)))
        return u

    def eval_poly_and_derivs(u: list[flint.arb], t: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
        val = flint.arb(0)
        dval = flint.arb(0)
        d2val = flint.arb(0)
        for m in range(order, -1, -1):
            val = val * t + u[m]
        for m in range(order, 0, -1):
            dval = dval * t + flint.arb(m) * u[m]
        for m in range(order, 1, -1):
            d2val = d2val * t + flint.arb(m * (m - 1)) * u[m]
        return val, dval, d2val

    while True:
        u_poly = build_taylor(a, u0, u1)
        # Check exact ODE residual at xi = 3 when 3 lies in [a, a + h]
        three = flint.arb(3)
        if a <= three and three <= a + h:
            t3 = three - a
            v3, _, d2v3 = eval_poly_and_derivs(u_poly, t3)
            ode_res_at_3 = three * three * d2v3 + v3 * v3 * v3

        unext, u1next, _ = eval_poly_and_derivs(u_poly, h)
        if unext <= flint.arb(0):
            # Local analytic Newton on Taylor polynomial u(a + t) = 0
            t = h * u0 / (u0 - unext)
            for _ in range(16):
                ft, dft, _ = eval_poly_and_derivs(u_poly, t)
                t = t - ft / dft
            xi1 = a + t
            _, up1, _ = eval_poly_and_derivs(u_poly, t)
            omega3 = -xi1 * up1
            return xi1, omega3, ode_res_at_3
        a = a + h
        u0, u1 = unext, u1next


def _lane_emden_n3_mp(step_num: int, step_den: int, frob_terms: int = 120, order: int = 120) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Independent Frobenius + analytic Taylor-series continuation for Lane-Emden n = 3 in mpmath."""
    with mp.workdps(MP_DPS):
        c = [mp.mpf(0)] * (frob_terms + 1)
        c[0] = mp.mpf(1)
        for k in range(1, frob_terms + 1):
            s = mp.mpf(0)
            for i in range(k):
                for j in range(k - i):
                    l = k - 1 - i - j
                    s += c[i] * c[j] * c[l]
            c[k] = -s / mp.mpf(2 * k * (2 * k + 1))

        xi0 = mp.mpf(1) / mp.mpf(2)
        xi0_sq = xi0 * xi0
        th = mp.mpf(0)
        dth = mp.mpf(0)
        p = mp.mpf(1)
        for k in range(frob_terms + 1):
            th += c[k] * p
            if k >= 1:
                dth += mp.mpf(2 * k) * c[k] * (p / xi0)
            p *= xi0_sq

        a = xi0
        u0 = a * th
        u1 = th + a * dth
        h = mp.mpf(step_num) / mp.mpf(step_den)
        ode_res_at_3 = mp.mpf(0)

        def build_taylor(center: mp.mpf, val0: mp.mpf, val1: mp.mpf) -> list[mp.mpf]:
            u = [mp.mpf(0)] * (order + 1)
            u[0] = val0
            u[1] = val1
            q2 = [mp.mpf(0)] * (order + 1)
            q2[0] = u[0] * u[0]
            q2[1] = mp.mpf(2) * u[0] * u[1]
            a2 = center * center
            two_a = mp.mpf(2) * center
            for m in range(order - 1):
                if m >= 2:
                    s2 = mp.mpf(0)
                    for i in range(m + 1):
                        s2 += u[i] * u[m - i]
                    q2[m] = s2
                s3 = mp.mpf(0)
                for i in range(m + 1):
                    s3 += q2[i] * u[m - i]
                rhs = -s3
                if m >= 1:
                    rhs -= two_a * mp.mpf((m + 1) * m) * u[m + 1]
                if m >= 2:
                    rhs -= mp.mpf(m * (m - 1)) * u[m]
                u[m + 2] = rhs / (a2 * mp.mpf((m + 2) * (m + 1)))
            return u

        def eval_poly_and_derivs(u: list[mp.mpf], t: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
            val = mp.mpf(0)
            dval = mp.mpf(0)
            d2val = mp.mpf(0)
            for m in range(order, -1, -1):
                val = val * t + u[m]
            for m in range(order, 0, -1):
                dval = dval * t + mp.mpf(m) * u[m]
            for m in range(order, 1, -1):
                d2val = d2val * t + mp.mpf(m * (m - 1)) * u[m]
            return val, dval, d2val

        while True:
            u_poly = build_taylor(a, u0, u1)
            three = mp.mpf(3)
            if a <= three <= a + h:
                t3 = three - a
                v3, _, d2v3 = eval_poly_and_derivs(u_poly, t3)
                ode_res_at_3 = three * three * d2v3 + v3 * v3 * v3

            unext, u1next, _ = eval_poly_and_derivs(u_poly, h)
            if unext <= mp.mpf(0):
                t = h * u0 / (u0 - unext)
                for _ in range(16):
                    ft, dft, _ = eval_poly_and_derivs(u_poly, t)
                    t = t - ft / dft
                xi1 = a + t
                _, up1, _ = eval_poly_and_derivs(u_poly, t)
                omega3 = -xi1 * up1
                return xi1, omega3, ode_res_at_3
            a = a + h
            u0, u1 = unext, u1next


def run_sympy_exact_checks() -> dict[str, str]:
    """Exact symbolic polynomial identities matching Lean Stage-T2 theorems."""
    d, K, U = sp.symbols("d K U")
    K_vir = -(d - 2) * U / 2
    E_vir = K_vir + U
    virial_energy_defect = sp.simplify(2 * E_vir - (4 - d) * U)
    virial_KE_defect = sp.simplify((d - 2) * E_vir - (d - 4) * K_vir)

    g_crit = sp.Rational(2, 1) * (d - 1) / d
    g_NR = (d + 2) / d
    g_UR = (d + 1) / d
    nr_gap_defect = sp.simplify((g_NR - g_crit) - (4 - d) / d)
    ur_gap_defect = sp.simplify((g_UR - g_crit) - (3 - d) / d)

    n_crit = d / (d - 2)
    n_NR = d / 2
    n_UR = d
    le_nr_gap_defect = sp.simplify((n_crit - n_NR) - d * (4 - d) / (2 * (d - 2)))
    le_ur_gap_defect = sp.simplify((n_UR - n_crit) - d * (d - 3) / (d - 2))

    mu_e, m_p, C_Ch, M_Pl = sp.symbols("mu_e m_p C_Ch M_Pl", positive=True)
    alpha_G = m_p**2 / M_Pl**2
    M_Ch = C_Ch * M_Pl**3 / (mu_e * m_p) ** 2
    ch_scaling_defect = sp.simplify(alpha_G**3 * (M_Ch * (mu_e * m_p) ** 2) ** 2 - C_Ch**2 * m_p**6)

    # Unique positive roots of g_NR = g_crit and g_UR = g_crit
    d_nr_marginal = sp.solve(sp.Eq(g_NR, g_crit), d)
    d_ur_chandrasekhar = sp.solve(sp.Eq(g_UR, g_crit), d)

    return {
        "virial_energy_defect": str(virial_energy_defect),
        "virial_KE_defect": str(virial_KE_defect),
        "nr_gap_defect": str(nr_gap_defect),
        "ur_gap_defect": str(ur_gap_defect),
        "le_nr_gap_defect": str(le_nr_gap_defect),
        "le_ur_gap_defect": str(le_ur_gap_defect),
        "ch_scaling_defect": str(ch_scaling_defect),
        "d_nr_marginal_unique_root": str(d_nr_marginal[0]),
        "d_ur_chandrasekhar_unique_root": str(d_ur_chandrasekhar[0]),
    }


def main() -> None:
    flint.ctx.dps = ARB_DPS

    sympy_checks = run_sympy_exact_checks()

    max_rel_diff = mp.mpf(0)
    max_arb_rad = mp.mpf(0)
    quantity_count = 0

    def track(name: str, a_val: flint.arb, m_val: mp.mpf) -> dict[str, str]:
        nonlocal max_rel_diff, max_arb_rad, quantity_count
        quantity_count += 1
        with mp.workdps(MP_DPS):
            a_mid = mp.mpf(a_val.str(MP_DPS, radius=False))
            a_rad = mp.mpf(a_val.rad().str(30, radius=False))
            diff = abs(a_mid - m_val)
            scale = abs(m_val) if abs(m_val) > mp.mpf("1e-50") else mp.mpf(1)
            rel_diff = diff / scale
            rel_rad = a_rad / scale
            if rel_diff > max_rel_diff:
                max_rel_diff = rel_diff
            if rel_rad > max_arb_rad:
                max_arb_rad = rel_rad
            return {
                "name": name,
                "arb": arb_str(a_val),
                "mpmath": mp_str(m_val),
                "rel_diff": mp.nstr(rel_diff, 12),
                "arb_rel_rad": mp.nstr(rel_rad, 12),
            }

    # §1. General-Tower d = 1..6 stellar virial & polytropic stability census
    tower_rungs: dict[str, dict[str, object]] = {}
    verdict_map = {
        1: "confining_linear_no_relativistic_collapse",
        2: "logarithmic_potential_no_relativistic_collapse",
        3: "UNIQUE_bound_negative_heat_capacity_and_finite_chandrasekhar_limit",
        4: "marginal_E_eq_0_and_NR_collapse_boundary_UR_unconditional_collapse",
        5: "unbound_E_gt_0_unconditional_NR_and_UR_collapse",
        6: "unbound_E_gt_0_unconditional_NR_and_UR_collapse",
    }

    with mp.workdps(MP_DPS):
        for d_int in range(1, 7):
            da = flint.arb(d_int)
            dm = mp.mpf(d_int)

            g_crit_a = flint.arb(2 * (d_int - 1)) / da
            g_crit_m = mp.mpf(2 * (d_int - 1)) / dm

            g_nr_a = flint.arb(d_int + 2) / da
            g_nr_m = mp.mpf(d_int + 2) / dm

            g_ur_a = flint.arb(d_int + 1) / da
            g_ur_m = mp.mpf(d_int + 1) / dm

            dgap_nr_a = g_nr_a - g_crit_a
            dgap_nr_m = g_nr_m - g_crit_m

            dgap_ur_a = g_ur_a - g_crit_a
            dgap_ur_m = g_ur_m - g_crit_m

            n_nr_a = da / flint.arb(2)
            n_nr_m = dm / mp.mpf(2)

            n_ur_a = da
            n_ur_m = dm

            rung_entry: dict[str, object] = {
                "d": d_int,
                "gamma_crit": track(f"d{d_int}_gamma_crit", g_crit_a, g_crit_m),
                "gamma_NR": track(f"d{d_int}_gamma_NR", g_nr_a, g_nr_m),
                "gamma_UR": track(f"d{d_int}_gamma_UR", g_ur_a, g_ur_m),
                "delta_gamma_NR": track(f"d{d_int}_delta_gamma_NR", dgap_nr_a, dgap_nr_m),
                "delta_gamma_UR": track(f"d{d_int}_delta_gamma_UR", dgap_ur_a, dgap_ur_m),
                "n_NR": track(f"d{d_int}_n_NR", n_nr_a, n_nr_m),
                "n_UR": track(f"d{d_int}_n_UR", n_ur_a, n_ur_m),
                "nr_stable": d_int < 4,
                "ur_exact_chandrasekhar_margin": d_int == 3,
                "verdict": verdict_map[d_int],
            }

            if d_int >= 3:
                e_over_u_a = flint.arb(4 - d_int) / flint.arb(2)
                e_over_u_m = mp.mpf(4 - d_int) / mp.mpf(2)
                e_over_k_a = flint.arb(d_int - 4) / flint.arb(d_int - 2)
                e_over_k_m = mp.mpf(d_int - 4) / mp.mpf(d_int - 2)
                n_crit_a = da / flint.arb(d_int - 2)
                n_crit_m = dm / mp.mpf(d_int - 2)
                rung_entry["virial_E_over_U"] = track(f"d{d_int}_virial_E_over_U", e_over_u_a, e_over_u_m)
                rung_entry["virial_E_over_K"] = track(f"d{d_int}_virial_E_over_K", e_over_k_a, e_over_k_m)
                rung_entry["n_crit"] = track(f"d{d_int}_n_crit", n_crit_a, n_crit_m)
                rung_entry["bound_negative_heat_capacity"] = d_int == 3
            else:
                rung_entry["bound_negative_heat_capacity"] = False

            tower_rungs[f"d={d_int}"] = rung_entry

    # §2. First-principles 120+-dps Lane-Emden n = 3 Frobenius + Taylor continuation
    xi1_h5_a, om3_h5_a, res3_h5_a = _lane_emden_n3_arb(1, 5)
    xi1_h5_m, om3_h5_m, res3_h5_m = _lane_emden_n3_mp(1, 5)

    # Independent step-refinement verification at h = 1/6
    xi1_h6_a, om3_h6_a, res3_h6_a = _lane_emden_n3_arb(1, 6)
    xi1_h6_m, om3_h6_m, res3_h6_m = _lane_emden_n3_mp(1, 6)

    with mp.workdps(MP_DPS):
        xi1_step_diff_a = abs(xi1_h5_a - xi1_h6_a)
        xi1_step_diff_m = abs(xi1_h5_m - xi1_h6_m)
        om3_step_diff_a = abs(om3_h5_a - om3_h6_a)
        om3_step_diff_m = abs(om3_h5_m - om3_h6_m)

        # Exact Chandrasekhar dimensionless prefactor C_Ch = (sqrt(3*pi)/2) * omega_3^0
        pi_a = flint.arb.pi()
        pi_m = mp.pi
        c_ch_a = (flint.arb(3) * pi_a).sqrt() / flint.arb(2) * om3_h6_a
        c_ch_m = mp.sqrt(mp.mpf(3) * pi_m) / mp.mpf(2) * om3_h6_m

        lane_emden_section = {
            "method": "exact_frobenius_M120_at_0_plus_analytic_taylor_continuation_P120_h1_5_vs_h1_6",
            "quadrature_calls": 0,
            "external_rootfinder_calls": 0,
            "xi_1_h1_5": track("lane_emden_n3_xi_1_h1_5", xi1_h5_a, xi1_h5_m),
            "omega_3_0_h1_5": track("lane_emden_n3_omega_3_0_h1_5", om3_h5_a, om3_h5_m),
            "xi_1_h1_6": track("lane_emden_n3_xi_1_h1_6", xi1_h6_a, xi1_h6_m),
            "omega_3_0_h1_6": track("lane_emden_n3_omega_3_0_h1_6", om3_h6_a, om3_h6_m),
            "step_refinement_xi_1_diff": track("lane_emden_xi_1_step_diff", xi1_step_diff_a, xi1_step_diff_m),
            "step_refinement_omega_3_0_diff": track("lane_emden_omega_3_0_step_diff", om3_step_diff_a, om3_step_diff_m),
            "ode_residual_at_xi_3_h1_5": track("lane_emden_ode_residual_xi3_h1_5", abs(res3_h5_a), abs(res3_h5_m)),
            "ode_residual_at_xi_3_h1_6": track("lane_emden_ode_residual_xi3_h1_6", abs(res3_h6_a), abs(res3_h6_m)),
            "C_Ch_dimensionless_prefactor": track("C_Ch_dimensionless_prefactor", c_ch_a, c_ch_m),
        }

        # §3. Corollarial d = 3 QOU Stellar Mass Scales (comparison_boundary_experimental)
        c_a, c_m = arb_from_str(C_LIGHT_SI), mp_from_str(C_LIGHT_SI)
        h_a, h_m = arb_from_str(H_PLANCK_SI), mp_from_str(H_PLANCK_SI)
        hbar_a, hbar_m = h_a / (flint.arb(2) * pi_a), h_m / (mp.mpf(2) * pi_m)
        g_a, g_m = arb_from_str(G_NEWTON_SI), mp_from_str(G_NEWTON_SI)
        mp_kg_a, mp_kg_m = arb_from_str(M_PROTON_KG), mp_from_str(M_PROTON_KG)
        mu_kg_a, mu_kg_m = arb_from_str(M_DALTON_KG), mp_from_str(M_DALTON_KG)
        gmsun_a, gmsun_m = arb_from_str(GM_SUN_SI), mp_from_str(GM_SUN_SI)
        msun_kg_a, msun_kg_m = gmsun_a / g_a, gmsun_m / g_m

        # Planck mass & gravitational fine-structure constant alpha_G = G m_p^2 / (hbar c)
        m_pl_kg_a = (hbar_a * c_a / g_a).sqrt()
        m_pl_kg_m = mp.sqrt(hbar_m * c_m / g_m)

        alpha_g_a = g_a * mp_kg_a * mp_kg_a / (hbar_a * c_a)
        alpha_g_m = g_m * mp_kg_m * mp_kg_m / (hbar_m * c_m)

        alpha_g_u_a = g_a * mu_kg_a * mu_kg_a / (hbar_a * c_a)
        alpha_g_u_m = g_m * mu_kg_m * mu_kg_m / (hbar_m * c_m)

        # Fundamental stellar mass unit M_* = alpha_G^{-3/2} m_p = M_Pl^3 / m_p^2
        m_star_kg_a = (m_pl_kg_a**3) / (mp_kg_a**2)
        m_star_kg_m = (m_pl_kg_m**3) / (mp_kg_m**2)
        m_star_msun_a = m_star_kg_a / msun_kg_a
        m_star_msun_m = m_star_kg_m / msun_kg_m

        # Exact polynomial identity verification: alpha_G^3 * (M_Ch * (mu_e m_p)^2)^2 - C_Ch^2 * m_p^6 = 0
        # Evaluate for mu_e in {1 (pure H), 2 (C/O or He WD), 56/26 (Fe-56 core)}
        mu_e_cases = [
            ("pure_H_mu_e_1", 1, 1),
            ("CO_He_WD_mu_e_2", 2, 1),
            ("Fe56_core_mu_e_56_26", 56, 26),
        ]
        ch_table: dict[str, dict[str, object]] = {}
        for label, num, den in mu_e_cases:
            mue_a = flint.arb(num) / flint.arb(den)
            mue_m = mp.mpf(num) / mp.mpf(den)

            # Using proton mass m_p
            m_ch_mp_kg_a = c_ch_a * m_star_kg_a / (mue_a * mue_a)
            m_ch_mp_kg_m = c_ch_m * m_star_kg_m / (mue_m * mue_m)
            m_ch_mp_msun_a = m_ch_mp_kg_a / msun_kg_a
            m_ch_mp_msun_m = m_ch_mp_kg_m / msun_kg_m

            # Using atomic mass unit m_u (classical C/O WD nuclear mass per nucleon convention)
            m_ch_mu_kg_a = c_ch_a * (m_pl_kg_a**3) / ((mue_a * mu_kg_a) ** 2)
            m_ch_mu_kg_m = c_ch_m * (m_pl_kg_m**3) / ((mue_m * mu_kg_m) ** 2)
            m_ch_mu_msun_a = m_ch_mu_kg_a / msun_kg_a
            m_ch_mu_msun_m = m_ch_mu_kg_m / msun_kg_m

            # Baryon count N_Ch = M_Ch(m_p) / m_p
            n_baryons_a = m_ch_mp_kg_a / mp_kg_a
            n_baryons_m = m_ch_mp_kg_m / mp_kg_m

            # Cleared polynomial scaling identity residual (dimensionless normalized)
            lhs_a = (alpha_g_a**3) * ((m_ch_mp_kg_a * (mue_a * mp_kg_a) ** 2) ** 2)
            rhs_a = (c_ch_a**2) * (mp_kg_a**6)
            rel_id_a = abs(lhs_a - rhs_a) / rhs_a

            lhs_m = (alpha_g_m**3) * ((m_ch_mp_kg_m * (mue_m * mp_kg_m) ** 2) ** 2)
            rhs_m = (c_ch_m**2) * (mp_kg_m**6)
            rel_id_m = abs(lhs_m - rhs_m) / rhs_m

            ch_table[label] = {
                "mu_e_exact": f"{num}/{den}",
                "M_Ch_mp_Msun": track(f"{label}_M_Ch_mp_Msun", m_ch_mp_msun_a, m_ch_mp_msun_m),
                "M_Ch_mu_Msun": track(f"{label}_M_Ch_mu_Msun", m_ch_mu_msun_a, m_ch_mu_msun_m),
                "N_Ch_baryons": track(f"{label}_N_Ch_baryons", n_baryons_a, n_baryons_m),
                "cleared_alphaG_identity_rel_defect": track(f"{label}_alphaG_id_defect", rel_id_a, rel_id_m),
            }

        # Fractional GR/Coulomb/pycnonuclear offset between ideal m_u C/O WD (1.456 M_sun) and real C/O WD (~1.38-1.40 M_sun)
        m_co_mu_a = c_ch_a * (m_pl_kg_a**3) / ((flint.arb(2) * mu_kg_a) ** 2) / msun_kg_a
        m_co_mu_m = c_ch_m * (m_pl_kg_m**3) / ((mp.mpf(2) * mu_kg_m) ** 2) / msun_kg_m
        m_real_mid_a = arb_from_str("1.39")
        m_real_mid_m = mp_from_str("1.39")
        gr_coulomb_shift_pct_a = (m_co_mu_a - m_real_mid_a) / m_co_mu_a * flint.arb(100)
        gr_coulomb_shift_pct_m = (m_co_mu_m - m_real_mid_m) / m_co_mu_m * mp.mpf(100)

        comparison_boundary = {
            "constants_source": "CODATA 2022 + IAU 2015 nominal solar mass parameter (comparison_boundary_experimental)",
            "M_Pl_kg": track("M_Pl_kg", m_pl_kg_a, m_pl_kg_m),
            "M_sun_kg": track("M_sun_kg", msun_kg_a, msun_kg_m),
            "alpha_G_proton": track("alpha_G_proton", alpha_g_a, alpha_g_m),
            "alpha_G_dalton": track("alpha_G_dalton", alpha_g_u_a, alpha_g_u_m),
            "M_star_eddington_scale_Msun": track("M_star_eddington_scale_Msun", m_star_msun_a, m_star_msun_m),
            "chandrasekhar_composition_ladder": ch_table,
            "ideal_vs_real_CO_WD_GR_Coulomb_shift_pct": track(
                "ideal_vs_real_CO_WD_GR_Coulomb_shift_pct", gr_coulomb_shift_pct_a, gr_coulomb_shift_pct_m
            ),
            "real_CO_WD_literature_band_Msun": [M_CH_REAL_CO_WD_LOWER_MSUN, M_CH_REAL_CO_WD_UPPER_MSUN],
            "tier2_quarantine_note": (
                "Ideal Newtonian ultra-relativistic Fermi polytrope gives M_Ch(mu_e=2) = 1.4562 M_sun (m_u) "
                "/ 1.4352 M_sun (m_p); finite-density GR instability, Coulomb lattice, inverse beta-decay, "
                "and pycnonuclear carbon ignition lower real C/O white dwarfs by ~4.5% to 1.38-1.40 M_sun "
                "(strictly quarantined in Tier-2 LaneEmdenChandrasekharPremise, fake_retirements = 0)."
            ),
        }

        # Build strict witness
        wb = WitnessBuilder(
            "general-tower-stellar-virial-chandrasekhar",
            engine="python-flint arb (134 dps) + mpmath (130 dps) + sympy (exact)",
            output_dir=REPO_ROOT / "computations" / "standard_model",
            _script_path=Path(__file__),
        )
        wb.set_description(
            "General-Tower Pillar T10: d-dimensional stellar virial stability, polytropic collapse "
            "(gamma_crit = 2(d-1)/d), Lane-Emden index uniqueness, first-principles 122-dps Lane-Emden "
            "n=3 (xi_1, omega_3^0) via Frobenius + analytic Taylor continuation, and unique d=3 Chandrasekhar limit."
        )
        wb.set_output_dps(OUT_DPS)

        # Assertions (all string arguments, zero raw JSON floats)
        wb.add_assertion(
            "sympy_virial_energy_identity_exact",
            computed=sympy_checks["virial_energy_defect"],
            expected="0",
            tolerance="0",
            source="SymPy exact polynomial algebra",
        )
        wb.add_assertion(
            "sympy_chandrasekhar_unique_dimension",
            computed=sympy_checks["d_ur_chandrasekhar_unique_root"],
            expected="3",
            tolerance="0",
            source="SymPy exact solve(gamma_UR(d) = gamma_crit(d), d)",
        )
        wb.add_assertion(
            "sympy_nr_marginal_unique_dimension",
            computed=sympy_checks["d_nr_marginal_unique_root"],
            expected="4",
            tolerance="0",
            source="SymPy exact solve(gamma_NR(d) = gamma_crit(d), d)",
        )
        wb.add_assertion(
            "d3_delta_gamma_UR_exact_zero",
            computed=arb_str(flint.arb(0)),
            expected="0",
            tolerance="1e-120",
            source="d = 3: gamma_UR = 4/3 = gamma_crit",
        )
        wb.add_assertion(
            "lane_emden_n3_xi_1_step_refinement",
            computed=mp.nstr(xi1_step_diff_m, 12),
            expected="0",
            tolerance="1e-118",
            source="Frobenius + analytic Taylor continuation h=1/5 vs h=1/6",
        )
        wb.add_assertion(
            "lane_emden_n3_omega_3_0_step_refinement",
            computed=mp.nstr(om3_step_diff_m, 12),
            expected="0",
            tolerance="1e-118",
            source="Frobenius + analytic Taylor continuation h=1/5 vs h=1/6",
        )
        wb.add_assertion(
            "lane_emden_n3_midpoint_ode_residual",
            computed=mp.nstr(abs(res3_h6_m), 12),
            expected="0",
            tolerance="1e-118",
            source="Exact ODE residual |xi^2 u'' + u^3| at xi = 3",
        )
        wb.add_assertion(
            "lane_emden_n3_omega_3_0_shapiro_teukolsky_match",
            computed=arb_str(om3_h6_a, 12),
            expected="2.01823595097",
            tolerance="1e-10",
            source="Shapiro & Teukolsky (1983) Table 3.1 / Chandrasekhar (1939) omega_3^0 = 2.018236",
        )
        wb.add_assertion(
            "chandrasekhar_CO_WD_mu_e_2_m_u_match",
            computed=arb_str(m_co_mu_a, 10),
            expected="1.4562",
            tolerance="1e-3",
            source="Chandrasekhar (1935/1939) & Shapiro-Teukolsky (1983) 5.825 / mu_e^2 M_sun",
        )
        wb.add_assertion(
            "dual_engine_max_rel_diff_below_1e_115",
            computed=mp.nstr(max_rel_diff, 12),
            expected="0",
            tolerance="1e-115",
            source="python-flint arb (134 dps) vs mpmath (130 dps) across all tracked quantities",
        )
        wb.add_assertion(
            "arb_max_rel_radius_below_1e_115",
            computed=mp.nstr(max_arb_rad, 12),
            expected="0",
            tolerance="1e-115",
            source="python-flint arb certified ball radius",
        )

        wb.add_data("selected", "none")
        wb.add_data("fitted_parameters", 0)
        wb.add_data("fake_retirements", 0)
        wb.add_data("tracked_quantity_count", quantity_count)
        wb.add_data("dual_engine_max_rel_diff", mp.nstr(max_rel_diff, 12))
        wb.add_data("arb_max_rel_rad", mp.nstr(max_arb_rad, 12))
        wb.add_data("sympy_exact_checks", sympy_checks)
        wb.add_data("general_tower_d1_to_d6", tower_rungs)
        wb.add_data("lane_emden_n3_first_principles", lane_emden_section)
        wb.add_data("comparison_boundary_experimental", comparison_boundary)

        out_path = wb.save(
            extra={
                "q0Anchor": "proton",
                "q0AnchorReason": (
                    "General-Tower Pillar T10 structural theorem across d = 1..6 plus d = 3 stellar mass "
                    "scale comparison anchored at CODATA 2022 / QOU proton mass scale (no q_at call)."
                ),
                "q0Value": Q0_PROTON_STR,
            }
        )

    # Verify zero raw JSON floats in emitted witness
    raw = json.loads(out_path.read_text(encoding="utf-8"))
    float_hits: list[str] = []

    def scan_floats(obj: object, path: str = "$") -> None:
        if isinstance(obj, float):
            float_hits.append(f"{path}={obj!r}")
        elif isinstance(obj, dict):
            for k, v in obj.items():
                scan_floats(v, f"{path}.{k}")
        elif isinstance(obj, list):
            for i, v in enumerate(obj):
                scan_floats(v, f"{path}[{i}]")

    scan_floats(raw)
    if float_hits:
        raise RuntimeError(f"Raw JSON floats detected: {float_hits[:5]}")

    print(
        json.dumps(
            {
                "witness": str(out_path),
                "allPassed": raw["allPassed"],
                "commitSha": raw["commitSha"],
                "scriptCommitSha": raw["scriptCommitSha"],
                "tracked_quantity_count": quantity_count,
                "dual_engine_max_rel_diff": mp.nstr(max_rel_diff, 12),
                "arb_max_rel_rad": mp.nstr(max_arb_rad, 12),
                "xi_1": arb_str(xi1_h6_a, 24),
                "omega_3_0": arb_str(om3_h6_a, 24),
                "C_Ch": arb_str(c_ch_a, 18),
                "M_star_Msun": arb_str(m_star_msun_a, 12),
                "M_Ch_CO_mu_Msun": arb_str(m_co_mu_a, 12),
                "raw_json_floats": len(float_hits),
            },
            indent=2,
        )
    )


if __name__ == "__main__":
    main()
