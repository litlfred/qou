#!/usr/bin/env python3
"""Dual-engine (120-dps FLINT + mpmath + exact SymPy) zero-fit witness for:
Strong Equivalence Principle (LLR Nordtvedt eta_N = 4 beta - gamma - 3),
Mercury Perihelion Precession (42.98''/cy) & Exact 2x2 Two-Planet (beta, gamma) vs J_2
Separation (MESSENGER), and Secular Gdot/G Stability (LLR & MESSENGER Solar Mass-Loss
Decomposition) -> Cosmic q_0-Drift Bounds.

Strict epistemic discipline:
- selected = "none", fitted_parameters = 0, fake_retirements = 0
- F26 (G_N / M_Pl) explicitly OPEN
- Zero numerical quadrature calls; zero raw JSON floats
- External empirical benchmarks isolated in comparison_boundary_experimental
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import mpmath as mp
import sympy as sp
from flint import arb, ctx

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.witness import WitnessBuilder  # noqa: E402

OUT_NAME = "sep-nordtvedt-gdot-and-mercury-perihelion.witness.json"
DPS_WORK = 120
PREC_BITS = 400
DPS_OUT = 85
ctx.prec = PREC_BITS


def arb_str(val: arb, dps: int = DPS_OUT) -> str:
    return val.str(dps, radius=False)


def rel_diff_str(a: arb, b: mp.mpf) -> str:
    with mp.workdps(DPS_WORK):
        a_mp = mp.mpf(arb_str(a, DPS_WORK))
        diff = abs(a_mp - b)
        denom = max(abs(a_mp), abs(b), mp.mpf(1))
        return mp.nstr(diff / denom, 12)


def verify_stage_t2_sympy() -> dict[str, object]:
    """Exact symbolic verification of all Stage-T2 SEP, 2x2 perihelion/J_2, and Gdot/G identities."""
    beta, gamma, p1, p2, C_GR, C_J2, r_G, r_M = sp.symbols(
        "beta gamma p1 p2 C_GR C_J2 r_G r_M"
    )
    eta_N = 4 * beta - gamma - 3
    f_per = 2 + 2 * gamma - beta

    # Exact 2x2 two-planet separation of C_GR and C_J2
    dw1 = C_GR / p1 + C_J2 / p1**2
    dw2 = C_GR / p2 + C_J2 / p2**2
    C_GR_rec = sp.simplify((p2**2 * dw2 - p1**2 * dw1) / (p2 - p1))
    C_J2_rec = sp.simplify(p1 * p2 * (p1 * dw1 - p2 * dw2) / (p2 - p1))

    # Secular Gdot/G orbit & period drift
    r_a = -(r_G + r_M)
    r_P = sp.simplify((3 * r_a - (r_G + r_M)) / 2)

    checks = {
        "nordtvedt_gr_zero_exact": eta_N.subs({beta: 1, gamma: 1}) == 0,
        "nordtvedt_beta_deviation_exact": sp.expand(
            4 * (beta - 1) - (eta_N + (gamma - 1))
        )
        == 0,
        "perihelion_nordtvedt_beta_elimination_exact": sp.expand(
            4 * f_per + eta_N - (7 * gamma + 5)
        )
        == 0,
        "two_planet_C_GR_separation_exact": sp.simplify(C_GR_rec - C_GR) == 0,
        "two_planet_C_J2_separation_exact": sp.simplify(C_J2_rec - C_J2) == 0,
        "secular_kepler_period_drift_exact": sp.expand(r_P + 2 * (r_G + r_M)) == 0,
    }
    return {
        "all_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def compute_dual_engine_physics() -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 120-dps FLINT + mpmath computation of SEP, Mercury/J_2, and Gdot/G bounds."""
    # Exact CODATA / IAU constants
    c_s = "299792458"
    GN_s = "6.67430e-11"
    GM_sun_s = "1.3271244e20"
    L_sun_s = "3.828e26"  # IAU 2015 nominal solar luminosity (W)
    R_sun_s = "6.957e8"
    AU_s = "149597870700"
    sec_per_day_s = "86400"
    days_per_julian_yr_s = "365.25"

    # Earth & Moon parameters (IAU / NASA planetary fact sheet)
    GM_earth_s = "3.986004418e14"
    R_earth_mean_s = "6371000"
    GM_moon_s = "4.902800066e12"
    R_moon_mean_s = "1737400"
    f_bind_earth_PREM_s = "-4.64e-10"  # Williams et al. 2004 PREM differentiated Earth
    f_bind_moon_diff_s = "-1.89e-11"  # Differentiated Moon
    A_syn_m_s = "2.943e10"  # Synodic Earth-Moon dynamical resonance factor (m) -> ~13.1 m * eta_N

    # Empirical LLR & Cassini & MESSENGER bounds (used strictly for algebraic transfer, zero fit)
    eta_N_LLR_bound_s = "4.4e-4"  # Hofmann & Muller 2018 / Viswanathan et al. 2018
    gamma_Cassini_1sig_s = "2.3e-5"  # Bertotti et al. 2003 (#22010)
    J2_sun_MESSENGER_s = "2.25e-7"  # Genova et al. 2018 Nature Comm.
    gdot_LLR_bound_s = "7.1e-14"  # yr^-1 (Hofmann & Muller 2018)
    gmdot_MESSENGER_s = "-6.13e-14"  # yr^-1 (Genova et al. 2018)
    mdot_wind_solar_s = "-2.3e-14"  # yr^-1 (solar wind contribution)
    gdot_MESSENGER_upper_s = "4.0e-14"  # yr^-1 conservative |Gdot/G| upper scale after Mdot subtraction
    kappa_MPl_QCD_s = "124"  # QOU #21859 / #21936 dimensional-transmutation elasticity benchmark

    # Planetary orbital elements (J2000): (name, a_AU, e, P_days)
    planets_spec = [
        ("Mercury", "0.38709893", "0.20563069", "87.969257"),
        ("Venus", "0.72333199", "0.00677323", "224.70079922"),
        ("Earth", "1.00000011", "0.01671022", "365.256363004"),
        ("Mars", "1.52366231", "0.09341233", "686.9795859"),
    ]

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    c_f = arb(c_s)
    c2_f = c_f * c_f
    GN_f = arb(GN_s)
    GMs_f = arb(GM_sun_s)
    Rsun_f = arb(R_sun_s)
    AU_f = arb(AU_s)
    rad_to_arcsec_f = arb(648000) / pi_f
    julian_yr_s_f = arb(days_per_julian_yr_s) * arb(sec_per_day_s)

    # Pillar 1: SEP & LLR Nordtvedt
    GMe_f = arb(GM_earth_s)
    Re_f = arb(R_earth_mean_s)
    GMm_f = arb(GM_moon_s)
    Rm_f = arb(R_moon_mean_s)
    f_bind_earth_unif_f = -(arb(3) * GMe_f) / (arb(5) * Re_f * c2_f)
    f_bind_moon_unif_f = -(arb(3) * GMm_f) / (arb(5) * Rm_f * c2_f)
    Delta_EM_unif_f = f_bind_moon_unif_f - f_bind_earth_unif_f
    Delta_EM_PREM_f = arb(f_bind_moon_diff_s) - arb(f_bind_earth_PREM_s)
    A_syn_f = arb(A_syn_m_s)
    dr_per_eta_unif_f = Delta_EM_unif_f * A_syn_f
    dr_per_eta_PREM_f = Delta_EM_PREM_f * A_syn_f
    eta_LLR_f = arb(eta_N_LLR_bound_s)
    dr_LLR_ceiling_PREM_mm_f = eta_LLR_f * dr_per_eta_PREM_f * arb(1000)
    beta_from_LLR_only_f = eta_LLR_f / arb(4)
    beta_from_LLR_plus_Cassini_f = (eta_LLR_f + arb(gamma_Cassini_1sig_s)) / arb(4)

    # Pillar 2: Planetary Perihelion Precession & Exact 2x2 (C_GR, C_J2) Separation
    J2_f = arb(J2_sun_MESSENGER_s)
    C_GR_true_f = arb(6) * pi_f * GMs_f / c2_f  # rad * m per orbit at GR (beta=gamma=1)
    C_J2_true_f = arb(3) * pi_f * J2_f * Rsun_f * Rsun_f  # rad * m^2 per orbit

    planets_f: dict[str, dict[str, arb]] = {}
    for nm, a_AU_s, e_s, P_d_s in planets_spec:
        a_m = arb(a_AU_s) * AU_f
        e_v = arb(e_s)
        p_m = a_m * (arb(1) - e_v * e_v)
        orbits_per_cy = (arb(100) * arb(days_per_julian_yr_s)) / arb(P_d_s)
        dw_GR_orb = C_GR_true_f / p_m
        dw_J2_orb = C_J2_true_f / (p_m * p_m)
        dw_tot_orb = dw_GR_orb + dw_J2_orb
        planets_f[nm] = {
            "semi_latus_rectum_p_m": p_m,
            "orbits_per_julian_century": orbits_per_cy,
            "dw_GR_arcsec_per_century": dw_GR_orb * orbits_per_cy * rad_to_arcsec_f,
            "dw_J2_arcsec_per_century": dw_J2_orb * orbits_per_cy * rad_to_arcsec_f,
            "dw_total_arcsec_per_century": dw_tot_orb * orbits_per_cy * rad_to_arcsec_f,
            "j2_over_gr_ratio": dw_J2_orb / dw_GR_orb,
            "dw_tot_rad_per_orbit": dw_tot_orb,
        }

    # Live 2x2 Mercury + Mars separation check
    p1_f = planets_f["Mercury"]["semi_latus_rectum_p_m"]
    dw1_f = planets_f["Mercury"]["dw_tot_rad_per_orbit"]
    p2_f = planets_f["Mars"]["semi_latus_rectum_p_m"]
    dw2_f = planets_f["Mars"]["dw_tot_rad_per_orbit"]
    C_GR_rec_f = (p2_f * p2_f * dw2_f - p1_f * p1_f * dw1_f) / (p2_f - p1_f)
    C_J2_rec_f = p1_f * p2_f * (p1_f * dw1_f - p2_f * dw2_f) / (p2_f - p1_f)
    sep_CGR_rel_err_f = abs((C_GR_rec_f - C_GR_true_f).mid()) / C_GR_true_f
    sep_CJ2_rel_err_f = abs((C_J2_rec_f - C_J2_true_f).mid()) / C_J2_true_f

    # Pillar 3: Secular Gdot/G & Solar Mass Loss & Cosmic q_0-Drift Bounds
    M_sun_kg_f = GMs_f / GN_f
    mdot_rad_yr_f = -(arb(L_sun_s) / (M_sun_kg_f * c2_f)) * julian_yr_s_f
    mdot_tot_yr_f = mdot_rad_yr_f + arb(mdot_wind_solar_s)
    gdot_MESSENGER_central_f = arb(gmdot_MESSENGER_s) - mdot_tot_yr_f
    # Secular orbit & period drift implied by LLR |Gdot/G| < 7.1e-14 yr^-1
    gdot_LLR_f = arb(gdot_LLR_bound_s)
    adot_over_a_LLR_f = gdot_LLR_f
    Pdot_over_P_LLR_f = arb(2) * gdot_LLR_f
    # Cosmic q_0-drift transfer: |qdot_0/q_0| <= |Gdot/G| / (2 |kappa_MPl|)
    q0dot_LLR_unit_f = gdot_LLR_f / arb(2)
    q0dot_MESSENGER_unit_f = arb(gdot_MESSENGER_upper_s) / arb(2)
    q0dot_LLR_QCD124_f = gdot_LLR_f / (arb(2) * arb(kappa_MPl_QCD_s))
    q0dot_MESSENGER_QCD124_f = arb(gdot_MESSENGER_upper_s) / (
        arb(2) * arb(kappa_MPl_QCD_s)
    )

    # --- Engine 2: mpmath (120 dps) ---
    with mp.workdps(DPS_WORK):
        pi_m = mp.pi
        c_m = mp.mpf(c_s)
        c2_m = c_m**2
        GN_m = mp.mpf(GN_s)
        GMs_m = mp.mpf(GM_sun_s)
        Rsun_m = mp.mpf(R_sun_s)
        AU_m = mp.mpf(AU_s)
        rad_to_arcsec_m = mp.mpf(648000) / pi_m
        julian_yr_s_m = mp.mpf(days_per_julian_yr_s) * mp.mpf(sec_per_day_s)

        GMe_m = mp.mpf(GM_earth_s)
        Re_m = mp.mpf(R_earth_mean_s)
        GMm_m = mp.mpf(GM_moon_s)
        Rm_m = mp.mpf(R_moon_mean_s)
        f_bind_earth_unif_m = -(mp.mpf(3) * GMe_m) / (mp.mpf(5) * Re_m * c2_m)
        f_bind_moon_unif_m = -(mp.mpf(3) * GMm_m) / (mp.mpf(5) * Rm_m * c2_m)
        Delta_EM_unif_m = f_bind_moon_unif_m - f_bind_earth_unif_m
        Delta_EM_PREM_m = mp.mpf(f_bind_moon_diff_s) - mp.mpf(f_bind_earth_PREM_s)
        A_syn_m = mp.mpf(A_syn_m_s)
        dr_per_eta_unif_m = Delta_EM_unif_m * A_syn_m
        dr_per_eta_PREM_m = Delta_EM_PREM_m * A_syn_m
        eta_LLR_m = mp.mpf(eta_N_LLR_bound_s)
        dr_LLR_ceiling_PREM_mm_m = eta_LLR_m * dr_per_eta_PREM_m * mp.mpf(1000)
        beta_from_LLR_only_m = eta_LLR_m / mp.mpf(4)
        beta_from_LLR_plus_Cassini_m = (
            eta_LLR_m + mp.mpf(gamma_Cassini_1sig_s)
        ) / mp.mpf(4)

        J2_m = mp.mpf(J2_sun_MESSENGER_s)
        C_GR_true_m = mp.mpf(6) * pi_m * GMs_m / c2_m
        C_J2_true_m = mp.mpf(3) * pi_m * J2_m * (Rsun_m**2)

        planets_m: dict[str, dict[str, mp.mpf]] = {}
        for nm, a_AU_s, e_s, P_d_s in planets_spec:
            a_m = mp.mpf(a_AU_s) * AU_m
            e_v = mp.mpf(e_s)
            p_m = a_m * (mp.mpf(1) - e_v**2)
            orbits_per_cy = (mp.mpf(100) * mp.mpf(days_per_julian_yr_s)) / mp.mpf(P_d_s)
            dw_GR_orb = C_GR_true_m / p_m
            dw_J2_orb = C_J2_true_m / (p_m**2)
            dw_tot_orb = dw_GR_orb + dw_J2_orb
            planets_m[nm] = {
                "semi_latus_rectum_p_m": p_m,
                "orbits_per_julian_century": orbits_per_cy,
                "dw_GR_arcsec_per_century": dw_GR_orb * orbits_per_cy * rad_to_arcsec_m,
                "dw_J2_arcsec_per_century": dw_J2_orb * orbits_per_cy * rad_to_arcsec_m,
                "dw_total_arcsec_per_century": dw_tot_orb
                * orbits_per_cy
                * rad_to_arcsec_m,
                "j2_over_gr_ratio": dw_J2_orb / dw_GR_orb,
                "dw_tot_rad_per_orbit": dw_tot_orb,
            }

        p1_m = planets_m["Mercury"]["semi_latus_rectum_p_m"]
        dw1_m = planets_m["Mercury"]["dw_tot_rad_per_orbit"]
        p2_m = planets_m["Mars"]["semi_latus_rectum_p_m"]
        dw2_m = planets_m["Mars"]["dw_tot_rad_per_orbit"]
        C_GR_rec_m = (p2_m**2 * dw2_m - p1_m**2 * dw1_m) / (p2_m - p1_m)
        C_J2_rec_m = p1_m * p2_m * (p1_m * dw1_m - p2_m * dw2_m) / (p2_m - p1_m)
        sep_CGR_rel_err_m = abs(C_GR_rec_m - C_GR_true_m) / C_GR_true_m
        sep_CJ2_rel_err_m = abs(C_J2_rec_m - C_J2_true_m) / C_J2_true_m

        M_sun_kg_m = GMs_m / GN_m
        mdot_rad_yr_m = -(mp.mpf(L_sun_s) / (M_sun_kg_m * c2_m)) * julian_yr_s_m
        mdot_tot_yr_m = mdot_rad_yr_m + mp.mpf(mdot_wind_solar_s)
        gdot_MESSENGER_central_m = mp.mpf(gmdot_MESSENGER_s) - mdot_tot_yr_m
        gdot_LLR_m = mp.mpf(gdot_LLR_bound_s)
        adot_over_a_LLR_m = gdot_LLR_m
        Pdot_over_P_LLR_m = mp.mpf(2) * gdot_LLR_m
        q0dot_LLR_unit_m = gdot_LLR_m / mp.mpf(2)
        q0dot_MESSENGER_unit_m = mp.mpf(gdot_MESSENGER_upper_s) / mp.mpf(2)
        q0dot_LLR_QCD124_m = gdot_LLR_m / (mp.mpf(2) * mp.mpf(kappa_MPl_QCD_s))
        q0dot_MESSENGER_QCD124_m = mp.mpf(gdot_MESSENGER_upper_s) / (
            mp.mpf(2) * mp.mpf(kappa_MPl_QCD_s)
        )

        parity_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("f_bind_earth_unif", f_bind_earth_unif_f, f_bind_earth_unif_m),
            ("f_bind_moon_unif", f_bind_moon_unif_f, f_bind_moon_unif_m),
            ("Delta_EM_unif", Delta_EM_unif_f, Delta_EM_unif_m),
            ("Delta_EM_PREM", Delta_EM_PREM_f, Delta_EM_PREM_m),
            ("dr_per_eta_unif", dr_per_eta_unif_f, dr_per_eta_unif_m),
            ("dr_per_eta_PREM", dr_per_eta_PREM_f, dr_per_eta_PREM_m),
            ("dr_LLR_ceiling_PREM_mm", dr_LLR_ceiling_PREM_mm_f, dr_LLR_ceiling_PREM_mm_m),
            ("beta_from_LLR_only", beta_from_LLR_only_f, beta_from_LLR_only_m),
            (
                "beta_from_LLR_plus_Cassini",
                beta_from_LLR_plus_Cassini_f,
                beta_from_LLR_plus_Cassini_m,
            ),
            ("mdot_rad_yr", mdot_rad_yr_f, mdot_rad_yr_m),
            ("mdot_tot_yr", mdot_tot_yr_f, mdot_tot_yr_m),
            ("gdot_MESSENGER_central", gdot_MESSENGER_central_f, gdot_MESSENGER_central_m),
            ("adot_over_a_LLR", adot_over_a_LLR_f, adot_over_a_LLR_m),
            ("Pdot_over_P_LLR", Pdot_over_P_LLR_f, Pdot_over_P_LLR_m),
            ("q0dot_LLR_unit", q0dot_LLR_unit_f, q0dot_LLR_unit_m),
            ("q0dot_MESSENGER_unit", q0dot_MESSENGER_unit_f, q0dot_MESSENGER_unit_m),
            ("q0dot_LLR_QCD124", q0dot_LLR_QCD124_f, q0dot_LLR_QCD124_m),
            ("q0dot_MESSENGER_QCD124", q0dot_MESSENGER_QCD124_f, q0dot_MESSENGER_QCD124_m),
        ]
        for nm in planets_f:
            for k in planets_f[nm]:
                parity_pairs.append((f"planet.{nm}.{k}", planets_f[nm][k], planets_m[nm][k]))

        max_rel = mp.mpf(0)
        worst_key = ""
        for key, fv, mv in parity_pairs:
            rd = mp.mpf(rel_diff_str(fv, mv))
            if rd > max_rel:
                max_rel = rd
                worst_key = key

        sep_err_max = max(
            mp.mpf(arb_str(sep_CGR_rel_err_f, 30)),
            mp.mpf(arb_str(sep_CJ2_rel_err_f, 30)),
            sep_CGR_rel_err_m,
            sep_CJ2_rel_err_m,
        )

        # Strict physical ordering checks
        mercury_ok = bool(
            mp.mpf("42.97")
            < planets_m["Mercury"]["dw_GR_arcsec_per_century"]
            < mp.mpf("42.99")
            and planets_m["Mars"]["dw_GR_arcsec_per_century"]
            < planets_m["Venus"]["dw_GR_arcsec_per_century"]
            < planets_m["Mercury"]["dw_GR_arcsec_per_century"]
        )
        j2_monotone_ok = bool(
            planets_m["Mars"]["j2_over_gr_ratio"]
            < planets_m["Venus"]["j2_over_gr_ratio"]
            < planets_m["Mercury"]["j2_over_gr_ratio"]
        )
        sep_and_gdot_ok = bool(
            abs(beta_from_LLR_only_m - mp.mpf("1.1e-4")) < mp.mpf("1e-12")
            and q0dot_MESSENGER_QCD124_m < q0dot_LLR_QCD124_m < mp.mpf("1e-15")
        )

        planets_out = {
            nm: {k: arb_str(v) for k, v in dd.items()} for nm, dd in planets_f.items()
        }

        payload = {
            "pillar1_sep_llr_nordtvedt_bounds": {
                "earth_uniform_self_energy_fraction": arb_str(f_bind_earth_unif_f),
                "moon_uniform_self_energy_fraction": arb_str(f_bind_moon_unif_f),
                "Delta_EM_uniform": arb_str(Delta_EM_unif_f),
                "Delta_EM_PREM_differentiated": arb_str(Delta_EM_PREM_f),
                "nordtvedt_range_m_per_eta_uniform": arb_str(dr_per_eta_unif_f),
                "nordtvedt_range_m_per_eta_PREM": arb_str(dr_per_eta_PREM_f),
                "LLR_eta_N_bound": arb_str(eta_LLR_f),
                "LLR_nordtvedt_oscillation_ceiling_mm": arb_str(dr_LLR_ceiling_PREM_mm_f),
                "beta_PPN_minus_1_from_LLR_gamma1": arb_str(beta_from_LLR_only_f),
                "beta_PPN_minus_1_from_LLR_plus_Cassini": arb_str(
                    beta_from_LLR_plus_Cassini_f
                ),
            },
            "pillar2_planetary_perihelion_and_j2_separation": {
                "J2_sun_reference": arb_str(J2_f),
                "planets": planets_out,
                "two_planet_Mercury_Mars_CGR_CJ2_max_rel_err": mp.nstr(sep_err_max, 12),
            },
            "pillar3_secular_gdot_and_cosmic_q0_drift": {
                "solar_radiative_mass_loss_yr_inv": arb_str(mdot_rad_yr_f),
                "solar_total_mass_loss_rad_plus_wind_yr_inv": arb_str(mdot_tot_yr_f),
                "MESSENGER_implied_Gdot_over_G_central_yr_inv": arb_str(
                    gdot_MESSENGER_central_f
                ),
                "LLR_Gdot_over_G_bound_yr_inv": arb_str(gdot_LLR_f),
                "LLR_implied_adot_over_a_bound_yr_inv": arb_str(adot_over_a_LLR_f),
                "LLR_implied_Pdot_over_P_bound_yr_inv": arb_str(Pdot_over_P_LLR_f),
                "cosmic_q0_drift_bounds_yr_inv": {
                    "LLR_unit_kappa_1": arb_str(q0dot_LLR_unit_f),
                    "MESSENGER_unit_kappa_1": arb_str(q0dot_MESSENGER_unit_f),
                    "LLR_QOU_QCD_kappa_124": arb_str(q0dot_LLR_QCD124_f),
                    "MESSENGER_QOU_QCD_kappa_124": arb_str(q0dot_MESSENGER_QCD124_f),
                },
            },
            "dual_engine_parity_summary": {
                "quantities_checked": len(parity_pairs),
                "max_rel_diff": mp.nstr(max_rel, 12),
                "worst_quantity": worst_key,
                "two_planet_separation_max_rel_err": mp.nstr(sep_err_max, 12),
            },
        }
        meta = {
            "max_rel_diff": mp.nstr(max_rel, 12),
            "sep_err": mp.nstr(sep_err_max, 12),
            "mercury_ok": "1" if mercury_ok else "0",
            "j2_monotone_ok": "1" if j2_monotone_ok else "0",
            "sep_gdot_ok": "1" if sep_and_gdot_ok else "0",
        }
    return payload, meta


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Generate 120-dps dual-engine witness for SEP Nordtvedt, Mercury/J_2, and Gdot/G."
    )
    parser.add_argument("--out-dir", type=Path, default=THIS.parent)
    args = parser.parse_args()

    sym_res = verify_stage_t2_sympy()
    phys_res, meta = compute_dual_engine_physics()

    wb = WitnessBuilder(
        name="sep-nordtvedt-gdot-and-mercury-perihelion",
        engine="python",
        output_dir=args.out_dir,
        _script_path=THIS,
    )
    wb.set_output_dps(DPS_OUT)
    wb.set_description(
        "120-dps dual-engine (FLINT arb + mpmath + SymPy) zero-fit certification of the "
        "Strong Equivalence Principle (LLR Nordtvedt eta_N), Mercury perihelion precession "
        "and exact 2x2 two-planet (beta, gamma) vs solar oblateness J_2 separation, and "
        "secular Gdot/G stability (LLR & MESSENGER solar mass-loss decomposition) -> q_0-drift bounds."
    )

    wb.add_assertion(
        "sympy_stage_t2_sep_two_planet_j2_and_gdot_identities_exact",
        "1" if sym_res["all_identities_exact"] else "0",
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_120dps_parity",
        meta["max_rel_diff"],
        "0",
        tolerance="1e-105",
    )
    wb.add_assertion(
        "two_planet_mercury_mars_CGR_CJ2_separation_exact",
        meta["sep_err"],
        "0",
        tolerance="1e-105",
    )
    wb.add_assertion(
        "mercury_perihelion_42p98_and_planetary_ordering_strict",
        meta["mercury_ok"],
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "j2_over_gr_suppression_strictly_monotone_in_orbit_radius",
        meta["j2_monotone_ok"],
        "1",
        tolerance="0",
    )
    wb.add_assertion(
        "llr_nordtvedt_beta_transfer_and_cosmic_q0_drift_bounds",
        meta["sep_gdot_ok"],
        "1",
        tolerance="0",
    )

    extra = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "Nordtvedt SEP eta_N = 4 beta - gamma - 3, two-planet (C_GR, C_J2) separation, "
            "and Kepler secular Gdot/G orbit/period drift are exact metric-gravity identities "
            "independent of q_0; cosmic q_0-drift bounds report unit elasticity and #21859 "
            "QCD dimensional-transmutation elasticity side-by-side (selected = none)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.StrongEquivalenceNordtvedtGdotAndMercuryPerihelionBridge",
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean certifies pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R] "
            "SEP Nordtvedt, two-planet J_2 separation, and secular Gdot/G drift theorems. "
            "Identifying QOU's 4D A_4^* continuum metric with PPN (beta = gamma = 1, Gdot = 0) "
            "and evaluating kappa_MPl from #21859 QCD dimensional transmutation remain explicit "
            "Tier-2 continuum bridge premises."
        ),
        "symbolic_stage_t2_verification": sym_res,
        **phys_res,
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical solar-system and cross-mission benchmarks ONLY. Never used "
                "to fit parameters, select arms (selected = none), or gate mathematical assertions."
            ),
            "LLR_Hofmann_Muller_2018_and_Viswanathan_2018": {
                "nordtvedt_eta_N": "|eta_N| < 4.4e-4 (=> |beta - 1| < 1.1e-4 at gamma = 1)",
                "secular_Gdot_over_G": "|Gdot / G| < 7.1e-14 yr^-1",
            },
            "MESSENGER_Genova_2018_Nature_Comm": {
                "mercury_perihelion_GR": "42.9799 +/- 0.0009 arcsec/century",
                "beta_PPN_minus_1": "(-2.7 +/- 3.9) x 10^-5",
                "solar_J2": "(2.25 +/- 0.09) x 10^-7",
                "GMdot_over_GM": "(-6.13 +/- 1.47) x 10^-14 yr^-1 (incl. solar mass loss ~ -9.1e-14 yr^-1)",
            },
            "cross_mission_honest_comparison": {
                "WEP_MICROSCOPE_PR21943": "|eta_EP| < 1.5e-15 (completes WEP leg of Equivalence-Principle triad)",
                "LPI_Galileo_Cassini_PR22010": "|alpha_LPI| <= 2.5e-5, gamma - 1 = (2.1 +/- 2.3)e-5 (LPI & null-geodesic leg)",
                "Th229_optical_clocks_PR21889": "|alpha_dot/alpha| ~ 10^-18 yr^-1 constrains electromagnetic drift ~100x tighter than Gdot/G on q_0",
                "BBN_primordial_helium_PR21978": "|Delta G / G| < ~0.1 over 13.8 Gyr (~7e-12 yr^-1 cosmic average) complements present-day LLR/MESSENGER bounds",
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl": "OPEN",
            "fake_retirements": 0,
            "reason": (
                "G_N and GM_sun enter as continuum inputs. LLR SEP and MESSENGER Gdot/G confirm "
                "nonlinear metric universality (beta = gamma = 1) and cosmic constancy of G_N to "
                "< 10^-13 yr^-1 without deriving the absolute value of G_N from first principles."
            ),
        },
    }

    out_path = Path(wb.save(extra=extra))
    doc = json.loads(out_path.read_text())
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    if doc.get("environment", {}).get("cvxpy") == "absent":
        doc["environment"].pop("cvxpy", None)
    out_path.write_text(json.dumps(doc, indent=2) + "\n")

    print(f"Wrote {out_path}")
    print(f"allPassed={doc['allPassed']} max_rel_diff={meta['max_rel_diff']}")
    return 0 if doc["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
