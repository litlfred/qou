#!/usr/bin/env python3
"""Kerr Frame-Dragging (Gravity Probe B, LAGEOS / LARES Lense-Thirring),
Exact ISCO Radiative Efficiency (5.72% -> 42.26%), & Christodoulou-Ruffini /
Penrose Extraction Limit (29.29%) — Zero-Fit 120/85-dps Dual-Engine.

Certifies at 400-bit (~120.4-dps) python-flint `arb` ball arithmetic cross-checked
against 120-dps `mpmath` inside `with mp.workdps(120):` (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero
quadrature/root-finder routines, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification:
  1. All Stage-T2 identities formalized in
     `QOU/Gravity/KerrFrameDraggingISCOAndPenroseExtractionBridge.lean`,
  2. Gravity Probe B polar-orbit geodetic & frame-dragging precessions + exact
     Schiff precession ratio (canceling G, c, and M_E identically) and
     LAGEOS-1 / LAGEOS-2 / LARES Lense-Thirring nodal precessions,
  3. Complete Bardeen-Press-Teukolsky ISCO & Novikov-Thorne accretion radiative
     efficiency ladder from extremal retrograde (9M, 3.775%) through Schwarzschild
     (6M, 5.719%) and Thorne ceiling (a* = 0.998, 1.237M, 32.10%) to extremal
     prograde (1M, 42.265%), verifying the universal energy identity
     `3 r_ISCO (1 - eta)^2 = 3 r_ISCO - 2` at every spin,
  4. Christodoulou-Ruffini irreducible mass & Penrose rotational-energy
     extraction ladder up to the exact extremal ceiling `1 - 1/sqrt(2) = 29.2893%`.

Strict anti-fit contract:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Every assertion tests a pure algebraic, exact SymPy, dual-engine
    FLINT-vs-mpmath parity, quartic-root residual, or strict ordering identity.
  - All external empirical benchmarks (Everitt GP-B 2011 PRL, Ciufolini
    LAGEOS/LARES 2019/2023) are strictly isolated to
    `comparison_boundary_experimental`.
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
    """Exact SymPy verification of all Stage-T2 identities in KerrFrameDraggingISCOAndPenroseExtractionBridge.lean."""
    a_s, u, M, M_irr, J, S = sp.symbols("a_star u M M_irr J S")
    c, r, G, ME, Cn, RE, omE, norb = sp.symbols(
        "c r G M_E C_norm R_E omega_E n_orb", positive=True
    )

    isco_poly = u**4 - 6 * u**2 + 8 * a_s * u - 3 * a_s**2
    JE = Cn * ME * RE**2 * omE
    Om_geo = (3 * G * ME * r**2 * norb) / (2 * c**2 * r**3)
    Om_LT = (G * JE) / (2 * c**2 * r**3)

    checks = {
        "isco_schwarzschild_factor_zero": sp.expand(
            isco_poly.subs(a_s, 0) - u**2 * (u**2 - 6)
        )
        == 0,
        "isco_prograde_extremal_factor_zero": sp.expand(
            isco_poly.subs(a_s, 1) - (u - 1) ** 3 * (u + 3)
        )
        == 0,
        "isco_retrograde_extremal_factor_zero": sp.expand(
            isco_poly.subs(a_s, -1) - (u - 3) * (u + 1) ** 3
        )
        == 0,
        "universal_novikov_thorne_energy_identity_zero": sp.expand(
            3 * (u**3 - 2 * u + a_s) ** 2
            - (3 * u**2 - 2) * (u**4 - 3 * u**2 + 2 * a_s * u)
            + isco_poly
        )
        == 0,
        "canonical_efficiency_ratios_exact": (
            sp.Rational(3 * 1 - 2, 3 * 1) == sp.Rational(1, 3)
            and sp.Rational(3 * 6 - 2, 3 * 6) == sp.Rational(8, 9)
            and sp.Rational(3 * 9 - 2, 3 * 9) == sp.Rational(25, 27)
        ),
        "christodoulou_smarr_identity_zero": sp.expand(
            (2 * M_irr**2 - M**2) ** 2 - (M**4 - J**2)
            - (4 * M_irr**4 + J**2 - 4 * M_irr**2 * M**2)
        )
        == 0,
        "schiff_gpb_ratio_cancels_G_c_ME_zero": sp.simplify(
            3 * r**2 * norb * Om_LT - Cn * RE**2 * omE * Om_geo
        )
        == 0,
    }
    return {
        "all_stage_t2_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def compute_dual_engine_physics() -> tuple[dict[str, object], dict[str, str], str]:
    """Dual-engine 120-dps FLINT + mpmath computation of GP-B, LAGEOS/LARES, ISCO, and Penrose."""
    # Exact SI 2019 / WGS84 / IERS Earth parameters
    c_str = "299792458"
    GM_E_str = "3.986004418e14"  # m^3/s^2
    R_E_str = "6378137"  # m (WGS84 equatorial radius)
    C_norm_str = "0.3307007"  # IERS normalized polar moment of inertia C / (M_E R_E^2)
    omega_E_str = "7.292115e-5"  # rad/s (WGS84 Earth rotation rate)
    yr_s_str = "31557600"  # Julian year (365.25 * 86400 s)

    # Gravity Probe B polar orbit & guide star IM Pegasi
    gpb_a_m_str = "7027400"  # 7027.4 km semi-major axis (~642 km altitude)
    gpb_dec_deg_str = "16.841"  # IM Pegasi declination (+16 deg 50.5 min)

    # LAGEOS-1, LAGEOS-2, LARES orbital elements
    satellites_spec = [
        ("LAGEOS_1", "12270000", "0.0045"),
        ("LAGEOS_2", "12163000", "0.0135"),
        ("LARES", "7820300", "0.0008"),
    ]

    # Kerr ISCO spin ladder
    isco_spins_spec = [
        ("extremal_retrograde_m1", "-1"),
        ("schwarzschild_0", "0"),
        ("gw150914_0p69", "0.69"),
        ("thorne_limit_0p998", "0.998"),
        ("extremal_prograde_p1", "1"),
    ]

    # Penrose extraction spin ladder
    penrose_spins_spec = ["0", "0.5", "0.69", "0.9", "0.998", "1"]

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    c_f = arb(c_str)
    GM_E_f = arb(GM_E_str)
    R_E_f = arb(R_E_str)
    C_norm_f = arb(C_norm_str)
    omega_E_f = arb(omega_E_str)
    GJ_E_f = C_norm_f * GM_E_f * R_E_f * R_E_f * omega_E_f
    yr_s_f = arb(yr_s_str)
    mas_per_rad_f = (arb(648000) / pi_f) * arb(1000)

    # Pillar 1: Gravity Probe B & LAGEOS/LARES
    a_gpb_f = arb(gpb_a_m_str)
    n_gpb_f = (GM_E_f / (a_gpb_f * a_gpb_f * a_gpb_f)).sqrt()
    om_geo_f = (arb(3) * GM_E_f * n_gpb_f) / (arb(2) * c_f * c_f * a_gpb_f)
    om_lt_full_f = GJ_E_f / (arb(2) * c_f * c_f * a_gpb_f * a_gpb_f * a_gpb_f)
    dec_rad_f = arb(gpb_dec_deg_str) * pi_f / arb(180)
    om_lt_proj_f = om_lt_full_f * dec_rad_f.cos()

    gpb_geo_mas_yr_f = -om_geo_f * yr_s_f * mas_per_rad_f
    gpb_lt_full_mas_yr_f = -om_lt_full_f * yr_s_f * mas_per_rad_f
    gpb_lt_proj_mas_yr_f = -om_lt_proj_f * yr_s_f * mas_per_rad_f
    schiff_ratio_lhs_f = arb(3) * a_gpb_f * a_gpb_f * n_gpb_f * om_lt_full_f
    schiff_ratio_rhs_f = C_norm_f * R_E_f * R_E_f * omega_E_f * om_geo_f
    schiff_ratio_rel_err_f = abs((schiff_ratio_lhs_f / schiff_ratio_rhs_f - arb(1)).mid())

    sat_census_f: dict[str, dict[str, arb]] = {}
    for sname, sa_s, se_s in satellites_spec:
        sa = arb(sa_s)
        se = arb(se_s)
        one_m_e2 = arb(1) - se * se
        om_node = (arb(2) * GJ_E_f) / (
            c_f * c_f * sa * sa * sa * (one_m_e2 * one_m_e2.sqrt())
        )
        sat_census_f[sname] = {
            "semi_major_axis_m": sa,
            "eccentricity": se,
            "lense_thirring_nodal_mas_per_yr": om_node * yr_s_f * mas_per_rad_f,
        }

    # Pillar 2: Bardeen-Press-Teukolsky ISCO & Novikov-Thorne efficiency ladder
    isco_census_f: dict[str, dict[str, arb]] = {}
    for label, a_s in isco_spins_spec:
        a_val = arb(a_s)
        if a_s == "1":
            r_isco = arb(1)
        elif a_s == "-1":
            r_isco = arb(9)
        elif a_s == "0":
            r_isco = arb(6)
        else:
            one_m_a2 = arb(1) - a_val * a_val
            z1 = arb(1) + (one_m_a2 ** (arb(1) / arb(3))) * (
                ((arb(1) + a_val) ** (arb(1) / arb(3)))
                + ((arb(1) - a_val) ** (arb(1) / arb(3)))
            )
            z2 = (arb(3) * a_val * a_val + z1 * z1).sqrt()
            sgn = arb(1) if a_val > arb(0) else arb(-1)
            r_isco = arb(3) + z2 - sgn * ((arb(3) - z1) * (arb(3) + z1 + arb(2) * z2)).sqrt()
        u_val = r_isco.sqrt()
        u2 = u_val * u_val
        u4 = u2 * u2
        # BPT ISCO quartic residual: u^4 - 6 u^2 + 8 a* u - 3 a*^2
        quartic_res = abs((u4 - arb(6) * u2 + arb(8) * a_val * u_val - arb(3) * a_val * a_val).mid())
        E_magic = (arb(1) - arb(2) / (arb(3) * r_isco)).sqrt()
        if a_s == "1":
            E_exact = arb(1) / arb(3).sqrt()
        else:
            E_exact = (u_val * u2 - arb(2) * u_val + a_val) / (
                u_val * (u4 - arb(3) * u2 + arb(2) * a_val * u_val).sqrt()
            )
        E_diff = abs((E_exact - E_magic).mid())
        eta_val = arb(1) - E_magic
        isco_census_f[label] = {
            "a_star": a_val,
            "r_ISCO_over_M": r_isco,
            "E_ISCO": E_magic,
            "eta_radiative": eta_val,
            "eta_radiative_percent": eta_val * arb(100),
            "bpt_quartic_residual": quartic_res,
            "universal_energy_identity_diff": E_diff,
        }

    # Pillar 3: Christodoulou-Ruffini irreducible mass & Penrose extraction ladder
    penrose_census_f: dict[str, dict[str, arb]] = {}
    for a_s in penrose_spins_spec:
        a_val = arb(a_s)
        if a_s == "1":
            s_val = arb(0)
        elif a_s == "0":
            s_val = arb(1)
        else:
            s_val = (arb(1) - a_val * a_val).sqrt()
        m_irr_over_m = ((arb(1) + s_val) / arb(2)).sqrt()
        eps_p = arb(1) - m_irr_over_m
        penrose_census_f[f"a_{a_s.replace('.', 'p')}"] = {
            "a_star": a_val,
            "M_irr_over_M": m_irr_over_m,
            "penrose_extraction_fraction": eps_p,
            "penrose_extraction_percent": eps_p * arb(100),
        }

    # --- Engine 2: mpmath (120-dps inside `with mp.workdps(WORK_DPS):`) ---
    parity_diffs: dict[str, str] = {}
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        c_m = mp.mpf(c_str)
        GM_E_m = mp.mpf(GM_E_str)
        R_E_m = mp.mpf(R_E_str)
        C_norm_m = mp.mpf(C_norm_str)
        omega_E_m = mp.mpf(omega_E_str)
        GJ_E_m = C_norm_m * GM_E_m * R_E_m**2 * omega_E_m
        yr_s_m = mp.mpf(yr_s_str)
        mas_per_rad_m = (mp.mpf(648000) / pi_m) * 1000

        a_gpb_m = mp.mpf(gpb_a_m_str)
        n_gpb_m = mp.sqrt(GM_E_m / a_gpb_m**3)
        gpb_geo_m = -(3 * GM_E_m * n_gpb_m) / (2 * c_m**2 * a_gpb_m) * yr_s_m * mas_per_rad_m
        gpb_lt_proj_m = (
            -(GJ_E_m / (2 * c_m**2 * a_gpb_m**3))
            * mp.cos(mp.mpf(gpb_dec_deg_str) * pi_m / 180)
            * yr_s_m
            * mas_per_rad_m
        )

        lag1_a, lag1_e = mp.mpf("12270000"), mp.mpf("0.0045")
        lag1_lt_m = (
            (2 * GJ_E_m) / (c_m**2 * lag1_a**3 * mp.power(1 - lag1_e**2, mp.mpf("1.5")))
            * yr_s_m
            * mas_per_rad_m
        )
        lares_a, lares_e = mp.mpf("7820300"), mp.mpf("0.0008")
        lares_lt_m = (
            (2 * GJ_E_m)
            / (c_m**2 * lares_a**3 * mp.power(1 - lares_e**2, mp.mpf("1.5")))
            * yr_s_m
            * mas_per_rad_m
        )

        # ISCO & efficiencies in mpmath
        a_th = mp.mpf("0.998")
        z1_th = 1 + mp.cbrt(1 - a_th**2) * (mp.cbrt(1 + a_th) + mp.cbrt(1 - a_th))
        z2_th = mp.sqrt(3 * a_th**2 + z1_th**2)
        r_th_m = 3 + z2_th - mp.sqrt((3 - z1_th) * (3 + z1_th + 2 * z2_th))
        eta_th_m = 1 - mp.sqrt(1 - mp.mpf(2) / (3 * r_th_m))
        eta_schw_m = 1 - mp.sqrt(mp.mpf(8) / 9)
        eta_pro_m = 1 - 1 / mp.sqrt(3)
        eta_retro_m = 1 - mp.sqrt(mp.mpf(25) / 27)

        eps_penrose_max_m = 1 - 1 / mp.sqrt(2)
        eps_penrose_th_m = 1 - mp.sqrt((1 + mp.sqrt(1 - a_th**2)) / 2)

        def rel_diff(a_f: arb, b_m: mp.mpf) -> str:
            a_m = mp.mpf(a_f.mid().str(WORK_DPS, radius=False))
            return mp.nstr(abs(a_m - b_m) / abs(b_m), 12)

        parity_diffs = {
            "gpb_geodetic_rel": rel_diff(gpb_geo_mas_yr_f, gpb_geo_m),
            "gpb_frame_dragging_proj_rel": rel_diff(gpb_lt_proj_mas_yr_f, gpb_lt_proj_m),
            "lageos1_lt_rel": rel_diff(
                sat_census_f["LAGEOS_1"]["lense_thirring_nodal_mas_per_yr"], lag1_lt_m
            ),
            "lares_lt_rel": rel_diff(
                sat_census_f["LARES"]["lense_thirring_nodal_mas_per_yr"], lares_lt_m
            ),
            "isco_thorne_0p998_r_rel": rel_diff(
                isco_census_f["thorne_limit_0p998"]["r_ISCO_over_M"], r_th_m
            ),
            "isco_thorne_0p998_eta_rel": rel_diff(
                isco_census_f["thorne_limit_0p998"]["eta_radiative"], eta_th_m
            ),
            "isco_schw_eta_rel": rel_diff(
                isco_census_f["schwarzschild_0"]["eta_radiative"], eta_schw_m
            ),
            "isco_pro_eta_rel": rel_diff(
                isco_census_f["extremal_prograde_p1"]["eta_radiative"], eta_pro_m
            ),
            "isco_retro_eta_rel": rel_diff(
                isco_census_f["extremal_retrograde_m1"]["eta_radiative"], eta_retro_m
            ),
            "penrose_extremal_rel": rel_diff(
                penrose_census_f["a_1"]["penrose_extraction_fraction"], eps_penrose_max_m
            ),
            "penrose_thorne_0p998_rel": rel_diff(
                penrose_census_f["a_0p998"]["penrose_extraction_fraction"],
                eps_penrose_th_m,
            ),
        }

        max_isco_res = max(
            max(
                mp.mpf(v["bpt_quartic_residual"].mid().str(WORK_DPS, radius=False)),
                mp.mpf(v["universal_energy_identity_diff"].mid().str(WORK_DPS, radius=False)),
            )
            for v in isco_census_f.values()
        )
        max_isco_res_str = mp.nstr(max_isco_res, 12)

        # Descriptive GP-B sigma residuals (strictly isolated in comparison_boundary_experimental)
        gpb_geo_sigma_sph = (gpb_geo_m - mp.mpf("-6601.8")) / mp.mpf("18.3")
        gpb_geo_sigma_full = (mp.mpf("-6606.1") - mp.mpf("-6601.8")) / mp.mpf("18.3")
        gpb_lt_sigma_sph = (gpb_lt_proj_m - mp.mpf("-37.2")) / mp.mpf("7.2")
        gpb_lt_sigma_full = (mp.mpf("-39.2") - mp.mpf("-37.2")) / mp.mpf("7.2")

        comp_metrics = {
            "gpb_geo_spherical_sigma": mp.nstr(gpb_geo_sigma_sph, 8),
            "gpb_geo_everitt_full_sigma": mp.nstr(gpb_geo_sigma_full, 8),
            "gpb_lt_spherical_sigma": mp.nstr(gpb_lt_sigma_sph, 8),
            "gpb_lt_everitt_full_sigma": mp.nstr(gpb_lt_sigma_full, 8),
        }

    def ser_dict(d: dict[str, arb]) -> dict[str, str]:
        return {k: arb_str(v) for k, v in d.items()}

    results: dict[str, object] = {
        "earth_and_orbital_constants": {
            "GM_Earth_m3_s2": GM_E_str,
            "R_Earth_m": R_E_str,
            "C_norm_IERS": C_norm_str,
            "omega_Earth_rad_s": omega_E_str,
            "GJ_Earth_m5_s3": arb_str(GJ_E_f),
        },
        "pillar1_gpb_and_lageos_frame_dragging": {
            "gravity_probe_b": {
                "semi_major_axis_m": gpb_a_m_str,
                "IM_Pegasi_declination_deg": gpb_dec_deg_str,
                "orbital_mean_motion_rad_s": arb_str(n_gpb_f),
                "geodetic_spherical_mas_per_yr": arb_str(gpb_geo_mas_yr_f),
                "frame_dragging_full_vector_mas_per_yr": arb_str(gpb_lt_full_mas_yr_f),
                "frame_dragging_IM_Pegasi_proj_mas_per_yr": arb_str(gpb_lt_proj_mas_yr_f),
                "schiff_ratio_rel_residual": arb_str(schiff_ratio_rel_err_f, 16),
            },
            "lageos_lares_census": {k: ser_dict(v) for k, v in sat_census_f.items()},
        },
        "pillar2_kerr_isco_and_novikov_thorne_efficiency": {
            "isco_ladder": {k: ser_dict(v) for k, v in isco_census_f.items()},
            "max_bpt_quartic_and_energy_identity_residual": max_isco_res_str,
        },
        "pillar3_christodoulou_penrose_extraction": {
            "penrose_ladder": {k: ser_dict(v) for k, v in penrose_census_f.items()},
        },
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical comparisons ONLY. Never used to fit parameters, "
                "select arms (`selected = none`), or gate mathematical pass/fail assertions."
            ),
            "gravity_probe_b_everitt2011_prl": {
                "observed_geodetic_mas_per_yr": "-6601.8 +/- 18.3",
                "everitt_full_GR_J2_solar_geodetic_mas_per_yr": "-6606.1",
                "spherical_vs_obs_sigma": comp_metrics["gpb_geo_spherical_sigma"],
                "full_GR_vs_obs_sigma": comp_metrics["gpb_geo_everitt_full_sigma"],
                "observed_frame_dragging_mas_per_yr": "-37.2 +/- 7.2",
                "everitt_full_GR_frame_dragging_mas_per_yr": "-39.2",
                "spherical_LT_vs_obs_sigma": comp_metrics["gpb_lt_spherical_sigma"],
                "full_GR_LT_vs_obs_sigma": comp_metrics["gpb_lt_everitt_full_sigma"],
            },
            "lageos_lares_ciufolini2019_2023": {
                "published_LAGEOS1_LT_mas_per_yr": "30.67",
                "measured_mu_ratio_GR": "0.994 +/- 0.002 (stat) +/- 0.02 (sys)",
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl_status": "OPEN",
            "fake_retirements": 0,
            "explanation": (
                "Gravity Probe B, LAGEOS/LARES frame-dragging, Kerr ISCO accretion "
                "efficiencies, and the Penrose irreducible-mass limit confirm GR "
                "gravitomagnetism and rotating-spacetime energetics, but do not "
                "derive the dimensionless UV ratio Mbar_Pl / M_GUT (F26 remains OPEN)."
            ),
        },
    }
    return results, parity_diffs, max_isco_res_str


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify Kerr frame-dragging (GP-B, LAGEOS/LARES), ISCO efficiency, and Penrose limit."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for kerr-frame-dragging-isco-and-penrose-extraction.witness.json.",
    )
    args = parser.parse_args()

    sym = verify_symbolic_stage_t2()
    phys, parity_diffs, max_isco_res_str = compute_dual_engine_physics()

    with mp.workdps(WORK_DPS):
        max_rel_diff = max(mp.mpf(v) for v in parity_diffs.values())
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

        isco = phys["pillar2_kerr_isco_and_novikov_thorne_efficiency"]["isco_ladder"]
        r_order_ok = (
            mp.mpf(isco["extremal_prograde_p1"]["r_ISCO_over_M"])
            < mp.mpf(isco["thorne_limit_0p998"]["r_ISCO_over_M"])
            < mp.mpf(isco["gw150914_0p69"]["r_ISCO_over_M"])
            < mp.mpf(isco["schwarzschild_0"]["r_ISCO_over_M"])
            < mp.mpf(isco["extremal_retrograde_m1"]["r_ISCO_over_M"])
        )
        eta_order_ok = (
            mp.mpf(isco["extremal_retrograde_m1"]["eta_radiative"])
            < mp.mpf(isco["schwarzschild_0"]["eta_radiative"])
            < mp.mpf(isco["gw150914_0p69"]["eta_radiative"])
            < mp.mpf(isco["thorne_limit_0p998"]["eta_radiative"])
            < mp.mpf(isco["extremal_prograde_p1"]["eta_radiative"])
        )

        pen = phys["pillar3_christodoulou_penrose_extraction"]["penrose_ladder"]
        pen_ceiling_ok = all(
            2 * (1 - mp.mpf(v["penrose_extraction_fraction"])) ** 2
            >= mp.mpf(1) - mp.mpf("1e-115")
            for v in pen.values()
        )
        pen_mono_ok = (
            mp.mpf(pen["a_0"]["penrose_extraction_fraction"])
            < mp.mpf(pen["a_0p69"]["penrose_extraction_fraction"])
            < mp.mpf(pen["a_0p998"]["penrose_extraction_fraction"])
            < mp.mpf(pen["a_1"]["penrose_extraction_fraction"])
        )
        schiff_res = phys["pillar1_gpb_and_lageos_frame_dragging"]["gravity_probe_b"][
            "schiff_ratio_rel_residual"
        ]

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "kerr-frame-dragging-isco-and-penrose-extraction",
        engine="python-flint",
        output_dir=args.out_dir,
    ).set_description(
        "Zero-fit Kerr Frame-Dragging (GP-B, LAGEOS/LARES), Exact BPT ISCO Radiative Efficiency "
        "(3.77% -> 42.26%), & Christodoulou-Ruffini Penrose Extraction Ceiling (29.29%) (120/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_7_stage_t2_kerr_isco_penrose_gpb_identities_exact",
        computed=_flag(bool(sym["all_stage_t2_identities_exact"])),
        expected="1",
        tolerance="0",
        source="SymPy exact verification of QOU/Gravity/KerrFrameDraggingISCOAndPenroseExtractionBridge.lean",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_120dps_parity",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-105",
        source="Cross-engine relative parity across 11 frame-dragging/ISCO/Penrose observables (FLINT 400-bit vs mpmath 120-dps)",
    )
    wb.add_assertion(
        name="bpt_isco_quartic_and_universal_energy_identity_residuals_zero",
        computed=max_isco_res_str,
        expected="0",
        tolerance="1e-110",
        source="Exact BPT quartic u^4-6u^2+8a*u-3a*^2=0 and 3 r_ISCO E^2 = 3 r_ISCO - 2 across all 5 spins",
    )
    wb.add_assertion(
        name="isco_radius_and_novikov_thorne_efficiency_strict_monotonicity",
        computed=_flag(bool(r_order_ok and eta_order_ok)),
        expected="1",
        tolerance="0",
        source="Strict ordering 1M < 1.237M < 3.439M < 6M < 9M and 3.775% < 5.719% < 10.216% < 32.099% < 42.265%",
    )
    wb.add_assertion(
        name="penrose_extraction_ceiling_and_spin_monotonicity",
        computed=_flag(bool(pen_ceiling_ok and pen_mono_ok)),
        expected="1",
        tolerance="0",
        source="Exact Christodoulou-Ruffini ceiling 2(1 - eps_P)^2 >= 1 and monotonic growth to 29.2893%",
    )
    wb.add_assertion(
        name="gpb_schiff_geodetic_vs_frame_dragging_ratio_exact",
        computed=schiff_res,
        expected="0",
        tolerance="1e-110",
        source="Exact Schiff polar-orbit ratio 3 r^2 n_orb Omega_LT = C_norm R_E^2 omega_E Omega_geo",
    )

    payload: dict[str, object] = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "Pure GR Kerr geodesic/ISCO geometry, Christodoulou-Ruffini irreducible mass, "
            "and weak-field Earth gravitomagnetic precession (independent of q_0 pin)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.KerrFrameDraggingISCOAndPenroseExtractionBridge",
        "precisionMetadata": {
            "flint_bits": 400,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_diff": max_rel_diff_str,
            "parity_diffs_by_observable": parity_diffs,
        },
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean theorems certify cleared polynomial and order identities over "
            "[CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]. Empirical Gravity Probe B "
            "and LAGEOS/LARES comparisons live strictly in `comparison_boundary_experimental` "
            "with zero parameter fitting (`selected = none`, `fitted_parameters = 0`)."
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
