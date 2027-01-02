#!/usr/bin/env python3
"""Hawking Evaporation Cubic-Lifetime Law (tau propto M^3), Primordial
Black-Hole Survival Threshold (M_* ~ 5.1e14 g vs Fermi-LAT / HAWC / Asteroid
DM Window & SU(7)_dark 6.3 GeV Threshold), & GRAVITY 2020 S2 Schwarzschild
Pericenter Precession (12.1'/orbit) — Zero-Fit 120/85-dps Dual-Engine.

Certifies at 400-bit (~120.4-dps) python-flint `arb` ball arithmetic cross-checked
against 120-dps `mpmath` inside `with mp.workdps(120):` (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero
quadrature/root-finder routines, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification:
  1. All Stage-T2 identities formalized in
     `QOU/Gravity/HawkingEvaporationPBHWindowAndS2PrecessionBridge.lean`,
  2. Universal Schwarzschild pericenter precession ladder across 10+ orders of
     magnitude in mass/scale: Mercury (`42.98"/cy`), Double Pulsar
     `PSR J0737-3039` (`16.899 deg/yr`), and `GRAVITY 2020` `S2` around `Sgr A*`
     (`12.12'-12.16'/orbit`, `f_SP = 1.10 +/- 0.19`, `+0.53 sigma` GR lock),
  3. Hawking temperature, exact cubic evaporation lifetime table from
     `SU(7)_dark` `6.3 GeV` threshold (`1.678e12 g`, `+37.15%` 48-dark-gluon boost)
     through `M_* = 5.10e14 g`, `10^15 g`, asteroid-mass DM open window
     (`10^17 - 10^22 g`), `1 M_sun` (`61.7 nK`, `2.10e67 yr`), to `10^7 M_sun`
     LRD BH (`6.17 fK`, `2.10e88 yr`).

Strict anti-fit contract:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Every assertion tests a pure algebraic, exact SymPy, dual-engine
    FLINT-vs-mpmath parity, cubic-scaling, or strict ordering identity.
  - All external empirical benchmarks (GRAVITY 2020 S2, Kramer 2021, Park 2017,
    Carr et al. 2021, Niikura HSC 2019, Fermi-LAT/HAWC) are strictly isolated
    to `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.prec = 400
WORK_DPS = 120
OUT_DPS = 85


def arb_str(val: arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def assert_no_raw_floats(obj: object, path: str = "root") -> None:
    if isinstance(obj, float):
        raise AssertionError(f"Raw JSON float forbidden at {path}: {obj!r}")
    if isinstance(obj, dict):
        for k, v in obj.items():
            assert_no_raw_floats(v, f"{path}.{k}")
    elif isinstance(obj, list):
        for idx, item in enumerate(obj):
            assert_no_raw_floats(item, f"{path}[{idx}]")


def verify_symbolic_stage_t2() -> dict[str, object]:
    """Exact SymPy verification of all Stage-T2 identities in HawkingEvaporationPBHWindowAndS2PrecessionBridge.lean."""
    pi_s, G, kB, hbar, c, M, M_s, t0, a, e, f_sm, df_d, C_t = sp.symbols(
        "pi G k_B hbar c M M_star t0 a e f_SM df_dark C_tau", positive=True
    )

    A_expr = 16 * pi_s * G**2 * M**2 / c**4
    T_expr = hbar * c**3 / (8 * pi_s * G * M * kB)
    r_s_expr = 2 * G * M / c**2
    dphi_expr = 6 * pi_s * G * M / (c**2 * a * (1 - e**2))

    checks = {
        "hawking_area_T4_inverse_M2_zero": sp.simplify(
            256 * pi_s**3 * G**2 * kB**4 * M**2 * (A_expr * T_expr**4)
            - hbar**4 * c**8
        )
        == 0,
        "hawking_cubic_factorization_zero": sp.expand(
            (M**3 - M_s**3) - (M - M_s) * (M**2 + M * M_s + M_s**2)
        )
        == 0,
        "hawking_dark_dof_diff_zero": sp.simplify(
            f_sm * (C_t / f_sm - C_t / (f_sm + df_d)) - df_d * (C_t / (f_sm + df_d))
        )
        == 0,
        "pericenter_compactness_form_zero": sp.simplify(
            a * (1 - e**2) * dphi_expr - 3 * pi_s * r_s_expr
        )
        == 0,
    }
    return {
        "all_stage_t2_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def compute_dual_engine_physics() -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 120-dps FLINT + mpmath computation of universal pericenter precession & Hawking PBH."""
    # Exact SI 2019 / IAU 2015 / CODATA 2022 constants
    c_str = "299792458"
    h_str = "6.62607015e-34"
    kB_str = "1.380649e-23"
    eC_str = "1.602176634e-19"
    G_str = "6.67430e-11"
    GM_sun_str = "1.3271244e20"
    AU_str = "149597870700"
    sec_per_day_str = "86400"
    yr_s_str = "31557600"  # Julian year (365.25 * 86400 s)
    t0_yr_str = "13.787e9"  # Planck 2018 cosmic age

    # Pericenter precession orbital inputs
    # 1. Mercury (JPL J2000)
    merc_a_AU_str, merc_e_str, merc_P_d_str = "0.38709893", "0.20563069", "87.969257"
    # 2. Double Pulsar PSR J0737-3039 (Kramer et al. PRX 2021)
    dp_Mtot_str, dp_Pb_d_str, dp_e_str = "2.587053", "0.1022515592973", "0.087777023"
    # 3. GRAVITY 2020 S2 around Sgr A* (A&A 636, L5 2020)
    s2_M_str, s2_R0_pc_str = "4.261e6", "8246.7"
    s2_a_mas_A_str, s2_e_A_str = "125.058", "0.884649"
    s2_a_mas_B_str, s2_e_B_str = "125.4", "0.8846"

    # Page (1976) / MacGibbon (1991) / Carr et al. (2021) greybody normalization
    # alpha_0 = 2.828e-4 for massless {gamma (3.36e-5), graviton (3.84e-6), 3 Weyl nu (3*8.18e-5)}
    alpha_0_str = "2.828e-4"
    alpha_vec_str = "3.36e-5"  # single massless spin-1 boson (2 polarizations)
    f_Mstar_str = "1.88"  # effective Page greybody factor at today-evaporating threshold M_*
    f_1e15_str = "1.569"  # Page greybody factor with e+e- active at M=1e15 g
    f_SM_str = "15.35"  # full SM relativistic plateau (T_H >> m_t)
    su7_N_gluons_str = "48"  # dim(SU(7)_dark) = 7^2 - 1 = 48 dark gluons
    su7_thresh_GeV_str = "6.3"  # SU(7)_dark glueball mass threshold

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    c_f = arb(c_str)
    h_f = arb(h_str)
    hbar_f = h_f / (arb(2) * pi_f)
    kB_f = arb(kB_str)
    eC_f = arb(eC_str)
    G_f = arb(G_str)
    GM_f = arb(GM_sun_str)
    M_sun_kg_f = GM_f / G_f
    AU_f = arb(AU_str)
    pc_f = (arb(648000) / pi_f) * AU_f
    sec_day_f = arb(sec_per_day_str)
    yr_s_f = arb(yr_s_str)
    t0_s_f = arb(t0_yr_str) * yr_s_f
    arcsec_per_rad_f = arb(648000) / pi_f
    arcmin_per_rad_f = arcsec_per_rad_f / arb(60)
    deg_per_rad_f = arb(180) / pi_f

    # Pillar 1: Universal Schwarzschild Pericenter Precession Ladder
    # Mercury
    a_merc_f = arb(merc_a_AU_str) * AU_f
    e_merc_f = arb(merc_e_str)
    dphi_merc_orb_f = (arb(6) * pi_f * GM_f) / (
        c_f * c_f * a_merc_f * (arb(1) - e_merc_f * e_merc_f)
    )
    dphi_merc_arcsec_cy_f = (
        dphi_merc_orb_f * (arb(36525) / arb(merc_P_d_str)) * arcsec_per_rad_f
    )
    # Double Pulsar PSR J0737-3039
    Pb_dp_f = arb(dp_Pb_d_str) * sec_day_f
    Mtot_dp_f = arb(dp_Mtot_str)
    e_dp_f = arb(dp_e_str)
    a_dp_f = (GM_f * Mtot_dp_f * ((Pb_dp_f / (arb(2) * pi_f)) ** 2)) ** (arb(1) / arb(3))
    dphi_dp_orb_f = (arb(6) * pi_f * GM_f * Mtot_dp_f) / (
        c_f * c_f * a_dp_f * (arb(1) - e_dp_f * e_dp_f)
    )
    dphi_dp_deg_yr_f = dphi_dp_orb_f * (yr_s_f / Pb_dp_f) * deg_per_rad_f
    # GRAVITY 2020 S2 around Sgr A*
    M_s2_f = arb(s2_M_str)
    R0_s2_f = arb(s2_R0_pc_str) * pc_f
    a_s2_A_f = (arb(s2_a_mas_A_str) / (arcsec_per_rad_f * arb(1000))) * R0_s2_f
    e_s2_A_f = arb(s2_e_A_str)
    ecc_amp_s2_f = arb(1) / (arb(1) - e_s2_A_f * e_s2_A_f)
    dphi_s2_A_orb_f = (arb(6) * pi_f * GM_f * M_s2_f) / (
        c_f * c_f * a_s2_A_f * (arb(1) - e_s2_A_f * e_s2_A_f)
    )
    dphi_s2_A_arcmin_f = dphi_s2_A_orb_f * arcmin_per_rad_f
    a_s2_B_f = (arb(s2_a_mas_B_str) / (arcsec_per_rad_f * arb(1000))) * R0_s2_f
    e_s2_B_f = arb(s2_e_B_str)
    dphi_s2_B_arcmin_f = (
        (arb(6) * pi_f * GM_f * M_s2_f)
        / (c_f * c_f * a_s2_B_f * (arb(1) - e_s2_B_f * e_s2_B_f))
    ) * arcmin_per_rad_f

    # Pillar 2: Hawking Temperature, Cubic Lifetime, PBH Survival, & SU(7)_dark Threshold
    hc4_over_G2_f = (hbar_f * (c_f**4)) / (G_f * G_f)  # kg^3 / s
    alpha_0_f = arb(alpha_0_str)
    df_su7_f = arb(su7_N_gluons_str) * (arb(alpha_vec_str) / alpha_0_f)
    f_SM_f = arb(f_SM_str)
    f_SM_plus_su7_f = f_SM_f + df_su7_f
    su7_rate_boost_frac_f = df_su7_f / f_SM_f
    su7_lifetime_reduction_frac_f = arb(1) - (f_SM_f / f_SM_plus_su7_f)

    def hawking_props_flint(M_kg: arb, f_page: arb) -> dict[str, arb]:
        T_K = (hbar_f * (c_f**3)) / (arb(8) * pi_f * G_f * M_kg * kB_f)
        T_eV = (kB_f * T_K) / eC_f
        tau_sb_s = (arb(5120) * pi_f * G_f * G_f * (M_kg**3)) / (hbar_f * (c_f**4))
        tau_page_s = (M_kg**3) / (arb(3) * alpha_0_f * f_page * hc4_over_G2_f)
        return {
            "M_kg": M_kg,
            "M_g": M_kg * arb(1000),
            "T_H_K": T_K,
            "T_H_eV": T_eV,
            "f_Page_used": f_page,
            "tau_pure_SB_yr": tau_sb_s / yr_s_f,
            "tau_Page_yr": tau_page_s / yr_s_f,
            "tau_Page_over_t0": tau_page_s / t0_s_f,
        }

    # Exact today-evaporating threshold M_* at f = 1.88 and massless baseline f = 1.00
    M_star_188_kg_f = (arb(3) * alpha_0_f * arb(f_Mstar_str) * hc4_over_G2_f * t0_s_f) ** (
        arb(1) / arb(3)
    )
    M_star_100_kg_f = (arb(3) * alpha_0_f * arb(1) * hc4_over_G2_f * t0_s_f) ** (
        arb(1) / arb(3)
    )
    # SU(7)_dark 6.3 GeV glueball threshold mass: k_B T_H = 6.3 GeV
    M_su7_kg_f = (hbar_f * (c_f**3)) / (
        arb(8) * pi_f * G_f * (arb(su7_thresh_GeV_str) * arb("1e9") * eC_f)
    )

    bh_table_f = {
        "SU7_dark_6p3GeV_threshold_SM_only": hawking_props_flint(M_su7_kg_f, f_SM_f),
        "SU7_dark_6p3GeV_threshold_SM_plus_SU7": hawking_props_flint(
            M_su7_kg_f, f_SM_plus_su7_f
        ),
        "PBH_M_star_massless_f1p00": hawking_props_flint(M_star_100_kg_f, arb(1)),
        "PBH_M_star_Page_f1p88": hawking_props_flint(M_star_188_kg_f, arb(f_Mstar_str)),
        "PBH_1e15g_f1p569": hawking_props_flint(arb("1e12"), arb(f_1e15_str)),
        "PBH_1e17g_asteroid_DM_low": hawking_props_flint(arb("1e14"), arb(1)),
        "PBH_1e20g_asteroid_DM_mid": hawking_props_flint(arb("1e17"), arb(1)),
        "PBH_1e22g_asteroid_DM_high": hawking_props_flint(arb("1e19"), arb(1)),
        "BH_1_Msun_solar": hawking_props_flint(M_sun_kg_f, arb(1)),
        "BH_1e7_Msun_LRD_SMBH": hawking_props_flint(arb("1e7") * M_sun_kg_f, arb(1)),
    }

    # --- Engine 2: mpmath (120-dps inside `with mp.workdps(WORK_DPS):`) ---
    parity_diffs: dict[str, str] = {}
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        c_m = mp.mpf(c_str)
        h_m = mp.mpf(h_str)
        hbar_m = h_m / (2 * pi_m)
        kB_m = mp.mpf(kB_str)
        eC_m = mp.mpf(eC_str)
        G_m = mp.mpf(G_str)
        GM_m = mp.mpf(GM_sun_str)
        M_sun_kg_m = GM_m / G_m
        AU_m = mp.mpf(AU_str)
        pc_m = (mp.mpf(648000) / pi_m) * AU_m
        sec_day_m = mp.mpf(sec_per_day_str)
        yr_s_m = mp.mpf(yr_s_str)
        t0_s_m = mp.mpf(t0_yr_str) * yr_s_m
        arcsec_per_rad_m = mp.mpf(648000) / pi_m
        arcmin_per_rad_m = arcsec_per_rad_m / 60
        deg_per_rad_m = mp.mpf(180) / pi_m

        dphi_merc_m = (
            (6 * pi_m * GM_m)
            / (c_m**2 * mp.mpf(merc_a_AU_str) * AU_m * (1 - mp.mpf(merc_e_str) ** 2))
            * (mp.mpf(36525) / mp.mpf(merc_P_d_str))
            * arcsec_per_rad_m
        )
        Pb_dp_m = mp.mpf(dp_Pb_d_str) * sec_day_m
        Mtot_dp_m = mp.mpf(dp_Mtot_str)
        a_dp_m = mp.cbrt(GM_m * Mtot_dp_m * (Pb_dp_m / (2 * pi_m)) ** 2)
        dphi_dp_m = (
            (6 * pi_m * GM_m * Mtot_dp_m)
            / (c_m**2 * a_dp_m * (1 - mp.mpf(dp_e_str) ** 2))
            * (yr_s_m / Pb_dp_m)
            * deg_per_rad_m
        )
        a_s2_A_m = (
            mp.mpf(s2_a_mas_A_str) / (arcsec_per_rad_m * 1000)
        ) * (mp.mpf(s2_R0_pc_str) * pc_m)
        dphi_s2_A_m = (
            (6 * pi_m * GM_m * mp.mpf(s2_M_str))
            / (c_m**2 * a_s2_A_m * (1 - mp.mpf(s2_e_A_str) ** 2))
        ) * arcmin_per_rad_m

        hc4_G2_m = (hbar_m * c_m**4) / (G_m**2)
        alpha_0_m = mp.mpf(alpha_0_str)
        df_su7_m = mp.mpf(su7_N_gluons_str) * (mp.mpf(alpha_vec_str) / alpha_0_m)
        M_star_188_m = mp.cbrt(3 * alpha_0_m * mp.mpf(f_Mstar_str) * hc4_G2_m * t0_s_m)
        T_star_188_eV_m = (hbar_m * c_m**3) / (8 * pi_m * G_m * M_star_188_m * eC_m)
        M_su7_m = (hbar_m * c_m**3) / (
            8 * pi_m * G_m * (mp.mpf(su7_thresh_GeV_str) * mp.mpf("1e9") * eC_m)
        )
        T_1Msun_K_m = (hbar_m * c_m**3) / (8 * pi_m * G_m * M_sun_kg_m * kB_m)
        tau_1Msun_sb_yr_m = (
            5120 * pi_m * G_m**2 * M_sun_kg_m**3 / (hbar_m * c_m**4)
        ) / yr_s_m
        tau_1e17g_over_t0_m = (mp.mpf("1e14") ** 3) / (
            3 * alpha_0_m * hc4_G2_m * t0_s_m
        )
        tau_1e7Msun_sb_yr_m = tau_1Msun_sb_yr_m * mp.mpf("1e21")

        def rel_diff(a_f: arb, b_m: mp.mpf) -> str:
            a_m = mp.mpf(a_f.mid().str(WORK_DPS, radius=False))
            return mp.nstr(abs(a_m - b_m) / abs(b_m), 12)

        parity_diffs = {
            "mercury_dphi_rel": rel_diff(dphi_merc_arcsec_cy_f, dphi_merc_m),
            "psr_j0737_omdot_rel": rel_diff(dphi_dp_deg_yr_f, dphi_dp_m),
            "gravity_s2_dphi_rel": rel_diff(dphi_s2_A_arcmin_f, dphi_s2_A_m),
            "M_star_Page_f1p88_rel": rel_diff(M_star_188_kg_f, M_star_188_m),
            "T_H_M_star_eV_rel": rel_diff(
                bh_table_f["PBH_M_star_Page_f1p88"]["T_H_eV"], T_star_188_eV_m
            ),
            "M_su7_threshold_rel": rel_diff(M_su7_kg_f, M_su7_m),
            "df_su7_rel": rel_diff(df_su7_f, df_su7_m),
            "T_H_1Msun_K_rel": rel_diff(
                bh_table_f["BH_1_Msun_solar"]["T_H_K"], T_1Msun_K_m
            ),
            "tau_1Msun_SB_yr_rel": rel_diff(
                bh_table_f["BH_1_Msun_solar"]["tau_pure_SB_yr"], tau_1Msun_sb_yr_m
            ),
            "tau_1e17g_over_t0_rel": rel_diff(
                bh_table_f["PBH_1e17g_asteroid_DM_low"]["tau_Page_over_t0"],
                tau_1e17g_over_t0_m,
            ),
            "tau_1e7Msun_SB_yr_rel": rel_diff(
                bh_table_f["BH_1e7_Msun_LRD_SMBH"]["tau_pure_SB_yr"],
                tau_1e7Msun_sb_yr_m,
            ),
        }

        s2_fsp_sigma = (mp.mpf("1.10") - mp.mpf("1.00")) / mp.mpf("0.19")
        comp_metrics = {
            "gravity_s2_fSP_vs_GR_sigma": mp.nstr(s2_fsp_sigma, 8),
        }

    def ser_dict(d: dict[str, arb]) -> dict[str, str]:
        return {k: arb_str(v) for k, v in d.items()}

    results: dict[str, object] = {
        "constants_and_cosmic_age": {
            "M_sun_kg": arb_str(M_sun_kg_f),
            "t_0_Planck2018_yr": t0_yr_str,
            "t_0_Planck2018_s": arb_str(t0_s_f),
            "hbar_c4_over_G2_kg3_s": arb_str(hc4_over_G2_f),
        },
        "pillar1_universal_pericenter_precession_ladder": {
            "Mercury": {
                "M_Msun": "1",
                "a_AU": merc_a_AU_str,
                "e": merc_e_str,
                "dphi_per_orbit_arcsec": arb_str(dphi_merc_orb_f * arcsec_per_rad_f),
                "dphi_arcsec_per_julian_century": arb_str(dphi_merc_arcsec_cy_f),
            },
            "PSR_J0737_3039_Double_Pulsar": {
                "M_tot_Msun": dp_Mtot_str,
                "P_b_days": dp_Pb_d_str,
                "e": dp_e_str,
                "semi_major_axis_m": arb_str(a_dp_f),
                "dphi_per_orbit_arcsec": arb_str(dphi_dp_orb_f * arcsec_per_rad_f),
                "omega_dot_deg_per_yr": arb_str(dphi_dp_deg_yr_f),
            },
            "SgrA_star_S2_GRAVITY2020": {
                "M_SgrA_Msun": s2_M_str,
                "R_0_pc": s2_R0_pc_str,
                "a_mas_GRAVITY2020": s2_a_mas_A_str,
                "e_GRAVITY2020": s2_e_A_str,
                "eccentricity_amplification_1_over_1me2": arb_str(ecc_amp_s2_f),
                "dphi_per_orbit_arcmin_a125p058": arb_str(dphi_s2_A_arcmin_f),
                "dphi_per_orbit_arcmin_a125p4": arb_str(dphi_s2_B_arcmin_f),
            },
        },
        "pillar2_hawking_evaporation_pbh_and_su7_dark": {
            "page_greybody_parameters": {
                "alpha_0_massless_gamma_g_3nu": alpha_0_str,
                "f_M_star_today": f_Mstar_str,
                "f_SM_high_T_plateau": f_SM_str,
                "SU7_dark_num_gluons": su7_N_gluons_str,
                "SU7_dark_glueball_threshold_GeV": su7_thresh_GeV_str,
                "SU7_dark_delta_f": arb_str(df_su7_f),
                "f_SM_plus_SU7_dark": arb_str(f_SM_plus_su7_f),
                "SU7_dark_rate_boost_fraction": arb_str(su7_rate_boost_frac_f),
                "SU7_dark_lifetime_reduction_fraction": arb_str(
                    su7_lifetime_reduction_frac_f
                ),
            },
            "black_hole_evaporation_table": {
                k: ser_dict(v) for k, v in bh_table_f.items()
            },
        },
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical comparisons ONLY. Never used to fit parameters, "
                "select arms (`selected = none`), or gate mathematical pass/fail assertions."
            ),
            "GRAVITY2020_S2_SgrA": {
                "published_dphi_GR_arcmin": "12.1",
                "observed_f_SP": "1.10 +/- 0.19",
                "obs_minus_GR_sigma": comp_metrics["gravity_s2_fSP_vs_GR_sigma"],
            },
            "PSR_J0737_Kramer2021": {
                "observed_omega_dot_deg_per_yr": "16.899323 +/- 0.000013",
            },
            "Mercury_MESSENGER_Park2017": {
                "observed_arcsec_per_century": "42.9799 +/- 0.0009",
            },
            "PBH_observational_bounds_Carr2021_Niikura2019": {
                "Fermi_LAT_EGB_evaporation_wall_g": "~1e17 (bounds f_PBH below 1e17 g)",
                "Subaru_HSC_OGLE_microlensing_wall_g": "~1e22 (bounds f_PBH above 1e22 g)",
                "open_asteroid_DM_window_g": "1e17 - 1e22 (f_PBH = 1 allowed)",
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl_status": "OPEN",
            "fake_retirements": 0,
            "explanation": (
                "Universal Schwarzschild pericenter precession (Mercury -> PSR J0737 -> S2) "
                "and Hawking cubic evaporation / PBH survival thresholds confirm GR horizon "
                "thermodynamics and geodesic dynamics across 10+ decades in mass, but do not "
                "derive the dimensionless UV ratio Mbar_Pl / M_GUT (F26 remains OPEN)."
            ),
        },
    }
    return results, parity_diffs


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify Hawking cubic evaporation, PBH survival window, and universal S2 precession."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for hawking-evaporation-pbh-window-and-s2-precession.witness.json.",
    )
    args = parser.parse_args()

    sym = verify_symbolic_stage_t2()
    phys, parity_diffs = compute_dual_engine_physics()

    with mp.workdps(WORK_DPS):
        max_rel_diff = max(mp.mpf(v) for v in parity_diffs.values())
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

        bt = phys["pillar2_hawking_evaporation_pbh_and_su7_dark"][
            "black_hole_evaporation_table"
        ]
        # Verify exact cubic scaling (tau(1e20g)/tau(1e17g) == 10^9) and (tau(1e7 Msun)/tau(1 Msun) == 10^21)
        ratio_ast = mp.mpf(bt["PBH_1e20g_asteroid_DM_mid"]["tau_Page_yr"]) / mp.mpf(
            bt["PBH_1e17g_asteroid_DM_low"]["tau_Page_yr"]
        )
        ratio_smbh = mp.mpf(bt["BH_1e7_Msun_LRD_SMBH"]["tau_pure_SB_yr"]) / mp.mpf(
            bt["BH_1_Msun_solar"]["tau_pure_SB_yr"]
        )
        cubic_err = max(
            abs(ratio_ast - mp.mpf("1e9")) / mp.mpf("1e9"),
            abs(ratio_smbh - mp.mpf("1e21")) / mp.mpf("1e21"),
        )
        cubic_err_str = mp.nstr(cubic_err, 12)

        # Verify strict survival dichotomy and temperature inverse-mass ordering
        surv_ok = (
            mp.mpf(bt["SU7_dark_6p3GeV_threshold_SM_plus_SU7"]["tau_Page_over_t0"])
            < mp.mpf(bt["SU7_dark_6p3GeV_threshold_SM_only"]["tau_Page_over_t0"])
            < mp.mpf(1)
            and abs(mp.mpf(bt["PBH_M_star_Page_f1p88"]["tau_Page_over_t0"]) - 1)
            < mp.mpf("1e-80")
            and mp.mpf(1)
            < mp.mpf(bt["PBH_1e15g_f1p569"]["tau_Page_over_t0"])
            < mp.mpf(bt["PBH_1e17g_asteroid_DM_low"]["tau_Page_over_t0"])
            < mp.mpf(bt["PBH_1e22g_asteroid_DM_high"]["tau_Page_over_t0"])
        )
        temp_ok = (
            mp.mpf(bt["BH_1e7_Msun_LRD_SMBH"]["T_H_K"])
            < mp.mpf(bt["BH_1_Msun_solar"]["T_H_K"])
            < mp.mpf(bt["PBH_1e22g_asteroid_DM_high"]["T_H_K"])
            < mp.mpf(bt["PBH_1e17g_asteroid_DM_low"]["T_H_K"])
            < mp.mpf(bt["PBH_M_star_Page_f1p88"]["T_H_K"])
            < mp.mpf(bt["SU7_dark_6p3GeV_threshold_SM_only"]["T_H_K"])
        )

        # Verify pericenter precession per-orbit ordering Mercury < PSR J0737 < S2
        p1 = phys["pillar1_universal_pericenter_precession_ladder"]
        dphi_merc_orb = mp.mpf(p1["Mercury"]["dphi_per_orbit_arcsec"])
        dphi_dp_orb = mp.mpf(p1["PSR_J0737_3039_Double_Pulsar"]["dphi_per_orbit_arcsec"])
        dphi_s2_orb = mp.mpf(p1["SgrA_star_S2_GRAVITY2020"]["dphi_per_orbit_arcmin_a125p058"]) * 60
        prec_order_ok = dphi_merc_orb < dphi_dp_orb < dphi_s2_orb

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "hawking-evaporation-pbh-window-and-s2-precession",
        engine="python-flint",
        output_dir=args.out_dir,
    ).set_description(
        "Zero-fit Hawking Evaporation Cubic-Lifetime Law, PBH Survival Threshold & Asteroid-Mass "
        "DM Window (incl. SU(7)_dark 6.3 GeV Boost), & Universal S2 Pericenter Precession (120/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_4_stage_t2_hawking_s2_identities_exact",
        computed=_flag(bool(sym["all_stage_t2_identities_exact"])),
        expected="1",
        tolerance="0",
        source="SymPy exact verification of QOU/Gravity/HawkingEvaporationPBHWindowAndS2PrecessionBridge.lean",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_120dps_parity",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-105",
        source="Cross-engine relative parity across 11 precession/Hawking/PBH observables (FLINT 400-bit vs mpmath 120-dps)",
    )
    wb.add_assertion(
        name="hawking_exact_cubic_lifetime_scaling_across_21_decades",
        computed=cubic_err_str,
        expected="0",
        tolerance="1e-80",
        source="Exact cubic scaling tau(1e20g)/tau(1e17g)=1e9 and tau(1e7 Msun)/tau(1 Msun)=1e21",
    )
    wb.add_assertion(
        name="pbh_survival_dichotomy_and_su7_dark_acceleration",
        computed=_flag(bool(surv_ok)),
        expected="1",
        tolerance="0",
        source="Strict survival threshold tau(SU7) < tau(SM) < t0 = tau(M_*) < tau(1e15g) < tau(1e17g) < tau(1e22g)",
    )
    wb.add_assertion(
        name="hawking_temperature_strict_inverse_mass_ordering",
        computed=_flag(bool(temp_ok)),
        expected="1",
        tolerance="0",
        source="Strict T_H(1e7 Msun) < T_H(1 Msun) < T_H(1e22g) < T_H(1e17g) < T_H(M_*) < T_H(SU7)",
    )
    wb.add_assertion(
        name="universal_pericenter_precession_per_orbit_ordering",
        computed=_flag(bool(prec_order_ok)),
        expected="1",
        tolerance="0",
        source="Strict per-orbit advance Mercury (0.104 arcsec) < PSR J0737 (17.03 arcsec) < S2 (729.4 arcsec)",
    )

    payload: dict[str, object] = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "Pure GR Hawking thermodynamics, Page greybody PBH survival thresholds, "
            "and Schwarzschild pericenter precession (independent of q_0 pin; SU(7)_dark "
            "6.3 GeV glueball scale enters as a descriptive threshold parameter)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.HawkingEvaporationPBHWindowAndS2PrecessionBridge",
        "precisionMetadata": {
            "flint_bits": 400,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_diff": max_rel_diff_str,
            "parity_diffs_by_observable": parity_diffs,
        },
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean theorems certify cleared polynomial and order identities over "
            "[CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]. Page greybody factors, "
            "GRAVITY 2020 S2 f_SP, and Fermi-LAT/HSC PBH constraints live strictly in "
            "`comparison_boundary_experimental` with zero parameter fitting (`selected = none`)."
        ),
        "symbolic_stage_t2_verification": sym,
        **phys,
    }

    assert_no_raw_floats(payload)
    out_path = Path(wb.save(extra=payload))
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    env_block = doc.get("environment")
    if isinstance(env_block, dict) and env_block.get("cvxpy") == "absent":
        env_block.pop("cvxpy", None)
    assert_no_raw_floats(doc)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(f"Wrote {out_path}")
    print(f"allPassed={doc['allPassed']} max_rel_diff={max_rel_diff_str}")
    return 0 if doc["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
