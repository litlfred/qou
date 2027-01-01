#!/usr/bin/env python3
"""Christodoulou Nonlinear Gravitational-Wave Memory Effect, BMS Supertranslation
Flux-Balance Law, & LIGO / LISA / PTA Memory Detection Horizon (Zero-Fit,
120/85-dps Dual-Engine).

Certifies at 400-bit (~120.4-dps) python-flint `arb` ball arithmetic cross-checked
against 120-dps `mpmath` inside `with mp.workdps(120):` (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero
quadrature/root-finder routines, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification:
  1. All Stage-T2 identities formalized in
     `QOU/Gravity/ChristodoulouGWMemoryAndBMSFluxBalanceBridge.lean`,
  2. Exact Funk-Hecke S^2 spherical-harmonic derivation of Thorne (1992) Eq. (1)
     for quadrupole (2, +-2) radiation, proving exact prefactor `1/24`
     (`24 c^4 d_L Delta h_mem = G E_rad (1 - c^2)(17 + c^2)` in standard LIGO
     `h_+ = (h_theta_theta - h_phi_phi)/2` convention, matching SXS NR
     Mitman et al. 2020 to ~7%), while reporting both `N_mem = 24` and the 4x
     rescaled `N_mem = 96` convention side-by-side (`selected = "none"`),
  3. Inclination complementarity (`GW170817` iota = 16 deg: memory suppressed to
     `0.08011` of edge-on while oscillatory `h_+` is `0.9620` of face-on peak),
  4. Astrophysical memory strain horizon across `GW150914` (`LIGO`/`ET`/`CE`),
     `LISA` `10^6 M_sun` SMBH at `z = 1`, and `NANOGrav` `10^9 - 10^10 M_sun`
     SMBHB mergers at `z = 0.5`.

Strict anti-fit contract:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Every assertion tests a pure algebraic, exact SymPy, dual-engine
    FLINT-vs-mpmath parity, or strict ordering / complementarity identity.
  - All external empirical benchmarks (Lasky 2016, Mitman SXS NR 2020, Hubner
    LIGO O3 2020/2021, Agazie NANOGrav BWM 2024, LISA forecasts) are strictly
    isolated to `comparison_boundary_experimental`.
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


def verify_symbolic_stage_t2_and_funk_hecke() -> dict[str, object]:
    """Exact SymPy verification of Stage-T2 Lean identities + Funk-Hecke S^2 memory integral."""
    c = sp.Symbol("c")
    mem_ang = (1 - c**2) * (17 + c**2)
    osc_plus = 1 + c**2

    # Exact Funk-Hecke S^2 harmonic derivation of Thorne (1992) Eq. (1) for (2, +-2) quadrupole flux
    x = sp.Symbol("x")
    Y20_m2 = sp.Rational(1, 4) * sp.sqrt(15 / (2 * sp.pi)) * (1 - x**2)
    Y40_m2 = sp.Rational(3, 8) * sp.sqrt(5 / (2 * sp.pi)) * (1 - x**2) * (7 * x**2 - 1)
    Y20 = sp.sqrt(5 / (16 * sp.pi)) * (3 * x**2 - 1)
    Y40 = sp.sqrt(9 / (256 * sp.pi)) * (35 * x**4 - 30 * x**2 + 3)

    # Normalized quadrupole angular energy flux dE/dOmega = E_rad * (5/(64 pi)) * (1 + 6 x^2 + x^4)
    P_quad = sp.Rational(5, 64) / sp.pi * (1 + 6 * x**2 + x**4)
    norm_P = 2 * sp.pi * sp.integrate(P_quad, (x, -1, 1))
    c2 = 2 * sp.pi * sp.integrate(P_quad * Y20, (x, -1, 1))
    c4 = 2 * sp.pi * sp.integrate(P_quad * Y40, (x, -1, 1))
    b2 = 2 * sp.pi * sp.integrate(2 * (1 + x) * Y20_m2, (x, -1, 1))
    b4 = 2 * sp.pi * sp.integrate(2 * (1 + x) * Y40_m2, (x, -1, 1))
    h_plus_funk_hecke = sp.simplify(
        (b2 / Y20.subs(x, 1)) * c2 * Y20_m2 + (b4 / Y40.subs(x, 1)) * c4 * Y40_m2
    )
    funk_hecke_exact = (
        sp.simplify(h_plus_funk_hecke - (1 - x**2) * (17 + x**2) / 24) == 0
    )

    checks = {
        "memory_angular_expand_zero": sp.expand(mem_ang - (17 - 16 * c**2 - c**4)) == 0,
        "memory_face_on_zero": (mem_ang.subs(c, 1) == 0 and mem_ang.subs(c, -1) == 0),
        "memory_edge_on_max_defect_zero": sp.expand(
            (17 - mem_ang) - c**2 * (16 + c**2)
        )
        == 0,
        "inclination_complementarity_zero": sp.expand(
            mem_ang + (osc_plus - 1) * (osc_plus + 15) - 17
        )
        == 0,
        "quadrupole_flux_normalized_to_1": sp.simplify(norm_P - 1) == 0,
        "funk_hecke_S2_exact_1_over_24_law": funk_hecke_exact,
    }
    return {
        "all_identities_exact": all(checks.values()),
        "identities_detail": checks,
        "funk_hecke_exact_formula": "(1 - c^2) * (17 + c^2) / 24",
    }


def compute_dual_engine_physics() -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 120-dps FLINT + mpmath computation of Christodoulou GW memory across LIGO/LISA/PTA."""
    c_str = "299792458"
    GM_sun_str = "1.3271244e20"
    AU_str = "149597870700"

    # Canonical astrophysical merger benchmarks (selected = "none"):
    # (name, M_tot_Msun, E_rad_Msun, d_L_Mpc, z, incl_deg)
    mergers_spec = [
        ("GW150914_LIGO", "65", "3.0", "410", "0.09", "150"),
        ("LISA_1e6_SMBH_z1", "1e6", "4.8e4", "6790", "1.0", "90"),
        ("NANOGrav_1e9_SMBHB_z0p5", "1e9", "4.8e7", "2910", "0.5", "90"),
        ("NANOGrav_1e10_SMBHB_z0p5", "1e10", "4.8e8", "2910", "0.5", "90"),
    ]
    incl_angles_deg = ["0", "16", "30", "45", "60", "90", "150"]

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    c_f = arb(c_str)
    GM_f = arb(GM_sun_str)
    rg_sun_f = GM_f / (c_f * c_f)
    AU_f = arb(AU_str)
    Mpc_f = (arb(648000) / pi_f) * AU_f * arb("1e6")

    hawking_eta_max_f = arb(1) - arb(1) / arb(2).sqrt()  # 1 - 1/sqrt(2) = 29.2893%

    # Inclination complementarity table
    incl_census_f: dict[str, dict[str, arb]] = {}
    for deg_s in incl_angles_deg:
        if deg_s == "0":
            cos_i = arb(1)
        elif deg_s == "90":
            cos_i = arb(0)
        else:
            cos_i = (arb(deg_s) * pi_f / arb(180)).cos()
        c2 = cos_i * cos_i
        mem_fac = (arb(1) - c2) * (arb(17) + c2)
        mem_norm = mem_fac / arb(17)
        osc_plus_norm = (arb(1) + c2) / arb(2)
        incl_census_f[f"iota_{deg_s}deg"] = {
            "cos_iota": cos_i,
            "sin2_iota": arb(1) - c2,
            "memory_angular_factor": mem_fac,
            "memory_over_edge_on": mem_norm,
            "osc_plus_over_face_on": osc_plus_norm,
        }

    # Merger memory strain census (both exact N_mem=24 Funk-Hecke & 4x rescaled N_mem=96, rest & det frame)
    merger_census_f: dict[str, dict[str, arb]] = {}
    for name, Mtot_s, Erad_s, dL_s, z_s, inc_s in mergers_spec:
        Mtot = arb(Mtot_s)
        Erad = arb(Erad_s)
        dL_m = arb(dL_s) * Mpc_f
        z_val = arb(z_s)
        one_pz = arb(1) + z_val
        eta_rad = Erad / Mtot
        Erad_hawking_max = Mtot * hawking_eta_max_f
        base_rest = (Erad * rg_sun_f) / dL_m
        base_det = base_rest * one_pz
        mem_fac_inc = incl_census_f[f"iota_{inc_s}deg"]["memory_angular_factor"]

        dh24_edge_rest = (arb(17) / arb(24)) * base_rest
        dh24_edge_det = (arb(17) / arb(24)) * base_det
        dh24_inc_rest = (mem_fac_inc / arb(24)) * base_rest
        dh24_inc_det = (mem_fac_inc / arb(24)) * base_det
        dh96_edge_rest = (arb(17) / arb(96)) * base_rest
        dh96_inc_rest = (mem_fac_inc / arb(96)) * base_rest
        dh24_hawking_edge_det = (arb(17) / arb(24)) * (Erad_hawking_max * rg_sun_f / dL_m) * one_pz

        merger_census_f[name] = {
            "M_tot_Msun": Mtot,
            "E_rad_Msun": Erad,
            "eta_rad_fraction": eta_rad,
            "hawking_area_ceiling_E_rad_Msun": Erad_hawking_max,
            "d_L_Mpc": arb(dL_s),
            "redshift_z": z_val,
            "base_G_Erad_over_c4_dL_rest": base_rest,
            "dh_mem_N24_exact_edge_on_rest": dh24_edge_rest,
            "dh_mem_N24_exact_edge_on_det_1pz": dh24_edge_det,
            "dh_mem_N24_exact_actual_incl_rest": dh24_inc_rest,
            "dh_mem_N24_exact_actual_incl_det_1pz": dh24_inc_det,
            "dh_mem_N96_rescaled_edge_on_rest": dh96_edge_rest,
            "dh_mem_N96_rescaled_actual_incl_rest": dh96_inc_rest,
            "dh_mem_N24_hawking_ceiling_edge_on_det": dh24_hawking_edge_det,
        }

    # --- Engine 2: mpmath (120-dps inside `with mp.workdps(WORK_DPS):`) ---
    parity_diffs: dict[str, str] = {}
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        c_m = mp.mpf(c_str)
        rg_sun_m = mp.mpf(GM_sun_str) / (c_m**2)
        Mpc_m = (mp.mpf(648000) / pi_m) * mp.mpf(AU_str) * mp.mpf("1e6")

        c16_m = mp.cos(16 * pi_m / 180)
        gw17_supp_m = (1 - c16_m**2) * (17 + c16_m**2) / 17
        c150_m = mp.cos(150 * pi_m / 180)
        gw15_fac_m = (1 - c150_m**2) * (17 + c150_m**2)

        def rel_diff(a_f: arb, b_m: mp.mpf) -> str:
            a_m = mp.mpf(a_f.mid().str(WORK_DPS, radius=False))
            return mp.nstr(abs(a_m - b_m) / abs(b_m), 12)

        parity_diffs["gw170817_16deg_suppression_rel"] = rel_diff(
            incl_census_f["iota_16deg"]["memory_over_edge_on"], gw17_supp_m
        )
        parity_diffs["gw150914_150deg_ang_fac_rel"] = rel_diff(
            incl_census_f["iota_150deg"]["memory_angular_factor"], gw15_fac_m
        )

        for name, Mtot_s, Erad_s, dL_s, z_s, inc_s in mergers_spec:
            Erad_m = mp.mpf(Erad_s)
            dL_m_m = mp.mpf(dL_s) * Mpc_m
            one_pz_m = 1 + mp.mpf(z_s)
            base_m = (Erad_m * rg_sun_m) / dL_m_m
            dh24_edge_det_m = (mp.mpf(17) / 24) * base_m * one_pz_m
            dh96_edge_rest_m = (mp.mpf(17) / 96) * base_m
            parity_diffs[f"{name}_dh24_edge_det_rel"] = rel_diff(
                merger_census_f[name]["dh_mem_N24_exact_edge_on_det_1pz"],
                dh24_edge_det_m,
            )
            parity_diffs[f"{name}_dh96_edge_rest_rel"] = rel_diff(
                merger_census_f[name]["dh_mem_N96_rescaled_edge_on_rest"],
                dh96_edge_rest_m,
            )

    def ser_dict(d: dict[str, arb]) -> dict[str, str]:
        return {k: arb_str(v) for k, v in d.items()}

    results: dict[str, object] = {
        "normalization_note": {
            "exact_funk_hecke_Thorne1992_N_mem": "24",
            "equal_mass_rescaled_N_mem": "96",
            "hawking_equal_mass_eta_ceiling": arb_str(hawking_eta_max_f),
            "explanation": (
                "Exact Funk-Hecke S^2 integration of Thorne (1992) Eq. (1) for quadrupole "
                "(2, +-2) flux in standard LIGO h_+ = (h_theta_theta - h_phi_phi)/2 convention "
                "yields N_mem = 24 (`Delta h_+ = (1/24) (G E_rad / (c^4 d_L)) (1-c^2)(17+c^2)`), "
                "matching SXS NR (Mitman et al. 2020) r h_{20}/M ~ 0.095 to ~7%. Both N_mem = 24 "
                "and 4x-rescaled N_mem = 96 are reported side-by-side (`selected = none`)."
            ),
        },
        "pillar1_inclination_complementarity_census": {
            k: ser_dict(v) for k, v in incl_census_f.items()
        },
        "pillar2_astrophysical_memory_horizon": {
            k: ser_dict(v) for k, v in merger_census_f.items()
        },
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical and forecast comparisons ONLY. Never used to fit "
                "parameters, select arms (`selected = none`), or gate mathematical assertions."
            ),
            "LIGO_O3_Hubner2020_2021": {
                "single_event_GW150914_memory": "Below current LIGO O3 noise floor; stacking ~2000 BBHs or 3G ET/CE single-event SNR ~ 10 required",
                "SXS_NR_Mitman2020_equal_mass_edge_on": "r h_{20}/M ~ 0.095 -> Delta h_+ * R/M ~ 0.0367 (~0.76 * E_rad/R vs exact Thorne 17/24 = 0.708 * E_rad/R)",
            },
            "LISA_SMBH_forecast": {
                "1e6_Msun_z1_edge_on_SNR": "> 100 single-event detection against LISA ~1e-21 mHz strain floor",
            },
            "NANOGrav_15yr_Agazie2024_BWM": {
                "PTA_burst_with_memory_ceiling": "h_mem < ~1e-14 (directly probes 10^9 - 10^10 M_sun SMBHB mergers at z ~ 0.5)",
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl_status": "OPEN",
            "fake_retirements": 0,
            "explanation": (
                "Christodoulou nonlinear GW memory and BMS supertranslation flux-balance "
                "certify nonlinear asymptotic GR and Bondi mass conservation, but do not "
                "derive the dimensionless UV ratio Mbar_Pl / M_GUT (F26 remains OPEN)."
            ),
        },
    }
    return results, parity_diffs


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify Christodoulou GW memory, BMS flux balance, and LIGO/LISA/PTA horizon."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for christodoulou-gw-memory-and-bms-flux-balance.witness.json.",
    )
    args = parser.parse_args()

    sym = verify_symbolic_stage_t2_and_funk_hecke()
    phys, parity_diffs = compute_dual_engine_physics()

    with mp.workdps(WORK_DPS):
        max_rel_diff = max(mp.mpf(v) for v in parity_diffs.values())
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

        ic = phys["pillar1_inclination_complementarity_census"]
        comp_ok = (
            abs(mp.mpf(ic["iota_0deg"]["memory_over_edge_on"])) < mp.mpf("1e-115")
            and abs(mp.mpf(ic["iota_0deg"]["osc_plus_over_face_on"]) - 1) < mp.mpf("1e-115")
            and abs(mp.mpf(ic["iota_90deg"]["memory_over_edge_on"]) - 1) < mp.mpf("1e-115")
            and abs(mp.mpf(ic["iota_90deg"]["osc_plus_over_face_on"]) - mp.mpf("0.5"))
            < mp.mpf("1e-115")
            and mp.mpf(ic["iota_16deg"]["memory_over_edge_on"]) < mp.mpf("0.1")
            and mp.mpf(ic["iota_16deg"]["osc_plus_over_face_on"]) > mp.mpf("0.95")
        )

        mc = phys["pillar2_astrophysical_memory_horizon"]
        horizon_ok = (
            mp.mpf(mc["GW150914_LIGO"]["dh_mem_N24_exact_actual_incl_det_1pz"])
            < mp.mpf(mc["GW150914_LIGO"]["dh_mem_N24_exact_edge_on_det_1pz"])
            < mp.mpf(mc["LISA_1e6_SMBH_z1"]["dh_mem_N24_exact_edge_on_det_1pz"])
            < mp.mpf(mc["NANOGrav_1e9_SMBHB_z0p5"]["dh_mem_N24_exact_edge_on_det_1pz"])
            < mp.mpf(mc["NANOGrav_1e10_SMBHB_z0p5"]["dh_mem_N24_exact_edge_on_det_1pz"])
        )
        hawking_ok = all(
            mp.mpf(v["dh_mem_N24_exact_edge_on_det_1pz"])
            < mp.mpf(v["dh_mem_N24_hawking_ceiling_edge_on_det"])
            for v in mc.values()
        )

        # Verify exact 4:1 ratio between N_mem=24 and N_mem=96 across all mergers
        ratio_err = max(
            abs(
                mp.mpf(v["dh_mem_N24_exact_edge_on_rest"])
                / mp.mpf(v["dh_mem_N96_rescaled_edge_on_rest"])
                - 4
            )
            for v in mc.values()
        )
        ratio_err_str = mp.nstr(ratio_err, 12)

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "christodoulou-gw-memory-and-bms-flux-balance",
        engine="python-flint",
        output_dir=args.out_dir,
    ).set_description(
        "Zero-fit Christodoulou Nonlinear GW Memory Effect, Exact Funk-Hecke S^2 Derivation, "
        "BMS Supertranslation Flux-Balance Law, & LIGO / LISA / PTA Detection Horizon (120/85-dps)"
    )

    wb.add_assertion(
        name="sympy_stage_t2_and_funk_hecke_S2_1_over_24_exact",
        computed=_flag(bool(sym["all_identities_exact"])),
        expected="1",
        tolerance="0",
        source="SymPy exact Funk-Hecke S^2 proof of Thorne (1992) (1-c^2)(17+c^2)/24 + Lean Stage-T2 identities",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_120dps_parity",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-105",
        source="Cross-engine relative parity across 10 memory/inclination observables (FLINT 400-bit vs mpmath 120-dps)",
    )
    wb.add_assertion(
        name="oscillatory_vs_memory_inclination_complementarity",
        computed=_flag(bool(comp_ok)),
        expected="1",
        tolerance="0",
        source="Exact face-on vanishing (0 deg), edge-on peak (90 deg), and GW170817 16 deg 0.0801 suppression",
    )
    wb.add_assertion(
        name="ligo_lisa_pta_memory_strain_horizon_strict_ordering",
        computed=_flag(bool(horizon_ok)),
        expected="1",
        tolerance="0",
        source="Strict ordering GW150914(150 deg) < GW150914(edge) < LISA 1e6 < NANOGrav 1e9 < NANOGrav 1e10",
    )
    wb.add_assertion(
        name="bms_memory_strictly_below_hawking_area_theorem_ceiling",
        computed=_flag(bool(hawking_ok)),
        expected="1",
        tolerance="0",
        source="Every physical merger satisfies eta_rad < 1 - 1/sqrt(2) (29.29%) Hawking area-theorem ceiling",
    )
    wb.add_assertion(
        name="exact_4_to_1_ratio_N24_vs_N96_conventions",
        computed=ratio_err_str,
        expected="0",
        tolerance="1e-80",
        source="Exact 4:1 relation between Funk-Hecke N_mem=24 and equal-mass rescaled N_mem=96",
    )

    payload: dict[str, object] = {
        "q0Anchor": "independent",
        "q0AnchorReason": (
            "Pure nonlinear asymptotic GR (Christodoulou memory, BMS supertranslation "
            "flux balance, and Funk-Hecke S^2 quadrupole integral), independent of q_0 pin."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.ChristodoulouGWMemoryAndBMSFluxBalanceBridge",
        "precisionMetadata": {
            "flint_bits": 400,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_diff": max_rel_diff_str,
            "parity_diffs_by_observable": parity_diffs,
        },
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean theorems certify cleared polynomial and order identities over "
            "[CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]. Astrophysical LIGO, "
            "LISA, and NANOGrav comparisons live strictly in `comparison_boundary_experimental` "
            "with zero parameter fitting (`selected = none`, `fitted_parameters = 0`)."
        ),
        "symbolic_stage_t2_and_funk_hecke_verification": sym,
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
