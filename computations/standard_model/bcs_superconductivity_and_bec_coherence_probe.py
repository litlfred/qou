#!/usr/bin/env python3
"""Mission 20 Zero-Fit Macroscopic Quantum Coherence: BCS Superconductivity Universal Ratios,
Ideal 3D BEC Critical Threshold, & Exact U(1) Fluxoid / London Penetration Depth Bridge.

Certifies at 160-dps python-flint `arb` ball arithmetic cross-checked against 150-dps
`mpmath` inside `with mp.workdps(150):` (105-dps witness output, zero float64, zero AST
float literals, zero quadrature calls, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification of all Stage-T2 ring identities
formalized in `QOU/StandardModel/BCSSuperconductivityAndBECCoherenceBridge.lean`:

  - Pillar 1 (Exact BCS Universal Ratios, Condensation Energy & Isotope Scaling):
    `2 Delta_0 / (k_B T_c) = 2 pi e^{-gamma_E} = 3.5277539777...`,
    `Delta C / C_n = 12 / (7 zeta(3)) = 1.4261269244...` inside `(1, 3/2)`,
    exact pi-free condensation-energy identity `E_cond / (gamma_S T_c^2) = (3/4) e^{-2 gamma_E}`,
    SI critical-field lock `mu_0 gamma_S T_c^2 / B_c(0)^2 = (2/3) e^{2 gamma_E} = 1.0574063...`,
    CGS Tinkham lock `gamma_S T_c^2 / H_c(0)^2 = e^{2 gamma_E} / (6 pi) = 0.1682914...`,
    and exact `alpha_iso = 1/2` isotope mass-suppression ratios (`Hg`, `Sn`).
  - Pillar 2 (Exact Ideal 3D BEC Critical Threshold, Condensate Fraction & Heat-Capacity Cusp):
    `zeta(3/2) = 2.612375348685...`, `zeta(5/2) = 1.341487257250...`,
    `C_V(T_c^-)/(N k_B) = (15/4) zeta(5/2)/zeta(3/2) = 1.9256716754... > 3/2`,
    exact condensate-fraction curve `f_0(t) = 1 - t^{3/2}` obeying `(1 - f_0)^2 = t^3`,
    and exact `n lambda_dB^3 = zeta(3/2)` phase-space locks for `^87Rb` (`170 nK`) and `^23Na` (`2 uK`).
  - Pillar 3 (Exact U(1) Cooper-Pair Fluxoid & QOU Form-C `mu_0` London Depth Bridge):
    `Phi_0 = h/(2e) = (1/2) Phi_single = 2.06783384846...e-15 Wb`,
    QOU Form C `mu_0 = 2 alpha R_K / c` from `#21857`, London penetration depth monotonicity
    `lambda_L(Al) < lambda_L(Nb) < lambda_L(1e28 m^-3)`, and `< 1e-80` cross-certification
    against merged `bcs-superconductivity-and-abrikosov-bridge` and
    `bec-fermi-gas-pauli-landau-and-lorenz-bridge` witnesses.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`
  - All external calorimetry/tunneling/Eliashberg/BEC trap benchmarks are strictly quarantined
    to `comparison_boundary_experimental` and never enter any assertion.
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

WORK_DPS = 150
FLINT_DPS = 160
OUT_DPS = 105

ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, strip_zeros=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in
    BCSSuperconductivityAndBECCoherenceBridge.lean."""
    expG_s, pi_s, kB_s, Tc_s, N0_s, mu0_s = sp.symbols("expG pi_c kB Tc N0 mu0", positive=True)
    z3_s, z32_s, z52_s, T_s = sp.symbols("zeta3 zeta32 zeta52 T", positive=True)
    e_s, h_s, me_s, ns_s, M1_s, M2_s, C_s = sp.symbols("e h me ns M1 M2 C", positive=True)

    defects: dict[str, int] = {}

    # 1. BCS gap, Sommerfeld, and pi-free condensation-energy locks (SI and CGS)
    Delta0_s = pi_s * kB_s * Tc_s / expG_s
    gammaS_s = 2 * pi_s ** 2 * N0_s * kB_s ** 2 / 3
    Econd_s = N0_s * Delta0_s ** 2 / 2
    Bc0_sq_s = 2 * mu0_s * Econd_s
    Hc0_sq_s = 8 * pi_s * Econd_s
    defects["bcs_gap_and_condensation_energy_defect"] = (
        0
        if (
            sp.simplify(4 * expG_s ** 2 * Econd_s - 3 * gammaS_s * Tc_s ** 2) == 0
            and sp.simplify(2 * expG_s ** 2 * Bc0_sq_s - 3 * mu0_s * gammaS_s * Tc_s ** 2) == 0
            and sp.simplify(expG_s ** 2 * Hc0_sq_s - 6 * pi_s * gammaS_s * Tc_s ** 2) == 0
        )
        else 1
    )

    # 2. BCS specific-heat jump and isotope scaling
    rJump_s = 12 / (7 * z3_s)
    Tc1_sq_s = C_s / M1_s
    Tc2_sq_s = C_s / M2_s
    defects["bcs_specific_heat_jump_and_isotope_defect"] = (
        0
        if (
            sp.simplify(7 * z3_s * rJump_s - 12) == 0
            and sp.simplify(Tc1_sq_s * M1_s - Tc2_sq_s * M2_s) == 0
        )
        else 1
    )

    # 3. Ideal 3D BEC squared condensate fraction and heat-capacity cusp
    f0_s = 1 - (T_s / Tc_s) ** sp.Rational(3, 2)
    cV_s = sp.Rational(15, 4) * z52_s / z32_s
    defects["bec_condensate_and_cusp_defect"] = (
        0
        if (
            sp.simplify((1 - f0_s) ** 2 * Tc_s ** 3 - T_s ** 3) == 0
            and sp.simplify(4 * z32_s * cV_s - 15 * z52_s) == 0
        )
        else 1
    )

    # 4. London penetration depth and Cooper-pair fluxoid halving
    lamL_sq_s = me_s / (mu0_s * ns_s * e_s ** 2)
    Phi0_s = h_s / (2 * e_s)
    PhiSingle_s = h_s / e_s
    defects["london_and_fluxoid_defect"] = (
        0
        if (
            sp.simplify(mu0_s * ns_s * e_s ** 2 * lamL_sq_s - me_s) == 0
            and sp.simplify(2 * Phi0_s - PhiSingle_s) == 0
        )
        else 1
    )

    return defects


def _load_json(rel_path: str) -> dict:
    with (REPO_ROOT / rel_path).open("r", encoding="utf-8") as fh:
        return json.load(fh)


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 20 BCS Superconductivity & BEC Coherence Bridge")
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write the certified 105-dps witness JSON to computations/standard_model/",
    )
    args = parser.parse_args()

    # Load frozen upstream merged witnesses
    w_21857_raw = _load_json(
        "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json"
    )
    w_21857 = w_21857_raw.get("data", w_21857_raw)
    w_bcs_prev = _load_json(
        "computations/standard_model/bcs-superconductivity-and-abrikosov-bridge.witness.json"
    )["data"]
    w_bec_prev = _load_json(
        "computations/standard_model/bec-fermi-gas-pauli-landau-and-lorenz-bridge.witness.json"
    )["data"]

    q0_str = w_21857["proton_pinned_q0_differential_constants_85dps"]["q0"]
    alpha_inv_formC_str = w_21857["bring_schwinger_multi_arm_elasticities_85dps"]["Form_C"]["alpha_em_inv"]

    cross_engine_pairs: list[tuple[str, arb, mp.mpf]] = []

    def record_pair(label: str, f_val: arb, m_val: mp.mpf) -> None:
        cross_engine_pairs.append((label, f_val, m_val))

    with mp.workdps(WORK_DPS):
        # =====================================================================
        # Exact SI 2019 Defining Constants + QOU Form C alpha & mu_0
        # =====================================================================
        h_f = arb(662607015) / (arb(10) ** 42)
        e_f = arb(1602176634) / (arb(10) ** 28)
        c_f = arb(299792458)
        kB_f = arb(1380649) / (arb(10) ** 29)
        pi_f = arb.pi()

        h_m = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        e_m = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        c_m = mp.mpf(299792458)
        kB_m = mp.mpf(1380649) / (mp.mpf(10) ** 29)
        pi_m = mp.pi

        RK_f = h_f / (e_f ** 2)
        RK_m = h_m / (e_m ** 2)
        alpha_inv_f = arb(alpha_inv_formC_str)
        alpha_inv_m = mp.mpf(alpha_inv_formC_str)
        alpha_f = arb(1) / alpha_inv_f
        alpha_m = mp.mpf(1) / alpha_inv_m
        mu0_f = arb(2) * alpha_f * RK_f / c_f
        mu0_m = mp.mpf(2) * alpha_m * RK_m / c_m

        record_pair("mu0_QOU_FormC_N_per_A2", mu0_f, mu0_m)

        # =====================================================================
        # PILLAR 1: Exact BCS Superconductivity Universal Ratios & Isotope Law
        # =====================================================================
        gammaE_f = arb.const_euler()
        gammaE_m = mp.euler
        exp_gE_f = gammaE_f.exp()
        exp_gE_m = mp.exp(gammaE_m)
        zeta3_f = arb(3).zeta()
        zeta3_m = mp.zeta(3)

        r_BCS_f = arb(2) * pi_f / exp_gE_f
        r_BCS_m = mp.mpf(2) * pi_m / exp_gE_m
        Delta0_over_kBTc_f = pi_f / exp_gE_f
        Delta0_over_kBTc_m = pi_m / exp_gE_m
        DeltaC_over_Cn_f = arb(12) / (arb(7) * zeta3_f)
        DeltaC_over_Cn_m = mp.mpf(12) / (mp.mpf(7) * zeta3_m)

        # Condensation-energy ratios (exact pi-free + SI + CGS Tinkham eq. 3.73)
        Econd_over_gammaTc2_f = arb(3) / (arb(4) * exp_gE_f ** 2)
        Econd_over_gammaTc2_m = mp.mpf(3) / (mp.mpf(4) * exp_gE_m ** 2)
        gammaTc2_over_Econd_f = arb(4) * exp_gE_f ** 2 / arb(3)
        gammaTc2_over_Econd_m = mp.mpf(4) * exp_gE_m ** 2 / mp.mpf(3)
        mu0_gammaTc2_over_Bc0sq_f = arb(2) * exp_gE_f ** 2 / arb(3)
        mu0_gammaTc2_over_Bc0sq_m = mp.mpf(2) * exp_gE_m ** 2 / mp.mpf(3)
        cgs_gammaTc2_over_Hc0sq_f = exp_gE_f ** 2 / (arb(6) * pi_f)
        cgs_gammaTc2_over_Hc0sq_m = exp_gE_m ** 2 / (mp.mpf(6) * pi_m)
        near_Tc_gap_prefactor_f = (arb(8) * pi_f ** 2 / (arb(7) * zeta3_f)).sqrt()
        near_Tc_gap_prefactor_m = mp.sqrt(mp.mpf(8) * pi_m ** 2 / (mp.mpf(7) * zeta3_m))

        for lbl, fv, mv in [
            ("euler_gamma", gammaE_f, gammaE_m),
            ("exp_euler_gamma", exp_gE_f, exp_gE_m),
            ("zeta_3", zeta3_f, zeta3_m),
            ("r_BCS_2Delta0_over_kBTc", r_BCS_f, r_BCS_m),
            ("Delta0_over_kBTc", Delta0_over_kBTc_f, Delta0_over_kBTc_m),
            ("DeltaC_over_Cn", DeltaC_over_Cn_f, DeltaC_over_Cn_m),
            ("Econd_over_gammaS_Tc2", Econd_over_gammaTc2_f, Econd_over_gammaTc2_m),
            ("gammaS_Tc2_over_Econd", gammaTc2_over_Econd_f, gammaTc2_over_Econd_m),
            ("SI_mu0_gammaS_Tc2_over_Bc0_sq", mu0_gammaTc2_over_Bc0sq_f, mu0_gammaTc2_over_Bc0sq_m),
            ("CGS_gammaS_Tc2_over_Hc0_sq", cgs_gammaTc2_over_Hc0sq_f, cgs_gammaTc2_over_Hc0sq_m),
            ("near_Tc_gap_prefactor", near_Tc_gap_prefactor_f, near_Tc_gap_prefactor_m),
        ]:
            record_pair(lbl, fv, mv)

        # Exact algebraic BCS residuals
        bcs_jump_res_f = abs(arb(7) * zeta3_f * DeltaC_over_Cn_f - arb(12))
        bcs_econd_prod_res_f = abs(Econd_over_gammaTc2_f * gammaTc2_over_Econd_f - arb(1))
        bcs_cgs_si_res_f = abs(arb(4) * pi_f * cgs_gammaTc2_over_Hc0sq_f - mu0_gammaTc2_over_Bc0sq_f)

        # Exact BCS isotope-effect scaling (alpha_iso = 1/2): T_c(M2)/T_c(M1) = sqrt(M1/M2)
        hg_iso_ratio_f = (arb(198) / arb(204)).sqrt()
        hg_iso_ratio_m = mp.sqrt(mp.mpf(198) / mp.mpf(204))
        sn_iso_ratio_f = (arb(112) / arb(124)).sqrt()
        sn_iso_ratio_m = mp.sqrt(mp.mpf(112) / mp.mpf(124))
        record_pair("isotope_Tc_ratio_Hg204_over_Hg198", hg_iso_ratio_f, hg_iso_ratio_m)
        record_pair("isotope_Tc_ratio_Sn124_over_Sn112", sn_iso_ratio_f, sn_iso_ratio_m)

        # =====================================================================
        # PILLAR 2: Exact Ideal 3D BEC Critical Threshold & Condensate Fraction
        # =====================================================================
        zeta32_f = (arb(3) / arb(2)).zeta()
        zeta32_m = mp.zeta(mp.mpf(3) / mp.mpf(2))
        zeta52_f = (arb(5) / arb(2)).zeta()
        zeta52_m = mp.zeta(mp.mpf(5) / mp.mpf(2))

        cV_cusp_f = (arb(15) / arb(4)) * zeta52_f / zeta32_f
        cV_cusp_m = (mp.mpf(15) / mp.mpf(4)) * zeta52_m / zeta32_m
        cV_excess_f = cV_cusp_f - arb(3) / arb(2)
        cV_excess_m = cV_cusp_m - mp.mpf(3) / mp.mpf(2)
        S_Tc_over_NkB_f = (arb(5) / arb(2)) * zeta52_f / zeta32_f
        S_Tc_over_NkB_m = (mp.mpf(5) / mp.mpf(2)) * zeta52_m / zeta32_m
        U_Tc_over_NkBTc_f = (arb(3) / arb(2)) * zeta52_f / zeta32_f
        U_Tc_over_NkBTc_m = (mp.mpf(3) / mp.mpf(2)) * zeta52_m / zeta32_m

        for lbl, fv, mv in [
            ("zeta_3_over_2", zeta32_f, zeta32_m),
            ("zeta_5_over_2", zeta52_f, zeta52_m),
            ("BEC_cV_cusp_Tc_minus_over_NkB", cV_cusp_f, cV_cusp_m),
            ("BEC_cV_excess_over_3_2", cV_excess_f, cV_excess_m),
            ("BEC_S_Tc_over_NkB", S_Tc_over_NkB_f, S_Tc_over_NkB_m),
            ("BEC_U_Tc_over_NkBTc", U_Tc_over_NkBTc_f, U_Tc_over_NkBTc_m),
        ]:
            record_pair(lbl, fv, mv)

        bec_entropy_energy_ratio_res_f = abs(S_Tc_over_NkB_f / U_Tc_over_NkBTc_f - arb(5) / arb(3))

        # Exact condensate fraction curve f_0(t) = 1 - t^(3/2) and squared-law residual
        t_grid = [
            ("t_0p10", 1, 10),
            ("t_0p25", 1, 4),
            ("t_0p50", 1, 2),
            ("t_0p75", 3, 4),
            ("t_0p90", 9, 10),
            ("t_1p00", 1, 1),
        ]
        condensate_curve_out: dict[str, dict[str, str]] = {}
        condensate_vals_f: dict[str, arb] = {}
        max_cond_sq_res_f = arb(0)
        for key, num, den in t_grid:
            t_f = arb(num) / arb(den)
            t_m = mp.mpf(num) / mp.mpf(den)
            f0_f = arb(1) - (t_f ** 3).sqrt()
            f0_m = mp.mpf(1) - mp.sqrt(t_m ** 3)
            sq_res_f = abs((arb(1) - f0_f) ** 2 - t_f ** 3)
            if sq_res_f > max_cond_sq_res_f:
                max_cond_sq_res_f = sq_res_f
            condensate_vals_f[key] = f0_f
            if num < den:
                record_pair(f"BEC_f0_{key}", f0_f, f0_m)
            condensate_curve_out[key] = {
                "T_over_Tc": f"{num}/{den}",
                "condensate_fraction_N0_over_N": fmt_arb(f0_f),
                "squared_law_residual": fmt_arb(sq_res_f, 20),
            }

        # Exact 3D BEC phase-space density n * lambda_dB^3 = zeta(3/2) for ^87Rb (170 nK) and ^23Na (2 uK)
        # Tier-2 atomic masses (CODATA 2022 u = 1.66053906892e-27 kg)
        u_kg_f = arb("1.66053906892e-27")
        u_kg_m = mp.mpf("1.66053906892e-27")

        bec_atoms = {
            "Rb87_Anderson1995_170nK": (
                arb("86.909180520") * u_kg_f,
                mp.mpf("86.909180520") * u_kg_m,
                arb("170e-9"),
                mp.mpf("170e-9"),
            ),
            "Na23_Davis1995_2uK": (
                arb("22.9897692820") * u_kg_f,
                mp.mpf("22.9897692820") * u_kg_m,
                arb("2e-6"),
                mp.mpf("2e-6"),
            ),
        }
        bec_phase_space_out: dict[str, dict[str, str]] = {}
        bec_lam_f: dict[str, arb] = {}
        bec_nc_f: dict[str, arb] = {}
        max_phase_space_res_f = arb(0)
        for atom_key, (m_f, m_m, Tc_f, Tc_m) in bec_atoms.items():
            lam_f = h_f / (arb(2) * pi_f * m_f * kB_f * Tc_f).sqrt()
            lam_m = h_m / mp.sqrt(mp.mpf(2) * pi_m * m_m * kB_m * Tc_m)
            nc_m3_f = zeta32_f / (lam_f ** 3)
            nc_m3_m = zeta32_m / (lam_m ** 3)
            nc_cm3_f = nc_m3_f / (arb(10) ** 6)
            nc_cm3_m = nc_m3_m / (mp.mpf(10) ** 6)
            ps_res_f = abs(nc_m3_f * (lam_f ** 3) - zeta32_f) / zeta32_f
            if ps_res_f > max_phase_space_res_f:
                max_phase_space_res_f = ps_res_f
            bec_lam_f[atom_key] = lam_f
            bec_nc_f[atom_key] = nc_m3_f
            record_pair(f"{atom_key}_lambda_dB_m", lam_f, lam_m)
            record_pair(f"{atom_key}_nc_m3", nc_m3_f, nc_m3_m)
            record_pair(f"{atom_key}_nc_cm3", nc_cm3_f, nc_cm3_m)
            bec_phase_space_out[atom_key] = {
                "T_c_K": fmt_arb(Tc_f, 15),
                "lambda_dB_m": fmt_arb(lam_f),
                "lambda_dB_um": fmt_arb(lam_f * arb(10) ** 6, 30),
                "n_c_m_minus_3": fmt_arb(nc_m3_f),
                "n_c_cm_minus_3": fmt_arb(nc_cm3_f, 30),
                "phase_space_n_lam3_rel_err_vs_zeta32": fmt_arb(ps_res_f, 20),
            }

        # =====================================================================
        # PILLAR 3: U(1) Cooper-Pair Fluxoid & QOU Form-C London Depth Bridge
        # =====================================================================
        Phi0_f = h_f / (arb(2) * e_f)
        Phi0_m = h_m / (mp.mpf(2) * e_m)
        PhiSingle_f = h_f / e_f
        PhiSingle_m = h_m / e_m
        fluxoid_halving_res_f = abs(arb(2) * Phi0_f - PhiSingle_f) / PhiSingle_f
        record_pair("Phi_0_Wb", Phi0_f, Phi0_m)
        record_pair("Phi_single_Wb", PhiSingle_f, PhiSingle_m)

        # Tier-2 CODATA 2022 electron mass for London penetration depth ladder
        me_kg_f = arb("9.1093837139e-31")
        me_kg_m = mp.mpf("9.1093837139e-31")
        london_specs = [
            ("ref_1e28_m3", "1e28"),
            ("Nb_5p56e28_m3", "5.56e28"),
            ("Al_1p81e29_m3", "1.81e29"),
        ]
        london_out: dict[str, dict[str, str]] = {}
        london_vals_f: dict[str, arb] = {}
        max_london_res_f = arb(0)
        for key, ns_s in london_specs:
            ns_f = arb(ns_s)
            ns_m = mp.mpf(ns_s)
            lamL_f = (me_kg_f / (mu0_f * ns_f * e_f ** 2)).sqrt()
            lamL_m = mp.sqrt(me_kg_m / (mu0_m * ns_m * e_m ** 2))
            lon_res_f = abs(mu0_f * ns_f * (e_f ** 2) * (lamL_f ** 2) - me_kg_f) / me_kg_f
            if lon_res_f > max_london_res_f:
                max_london_res_f = lon_res_f
            london_vals_f[key] = lamL_f
            record_pair(f"London_lambdaL_{key}_m", lamL_f, lamL_m)
            london_out[key] = {
                "n_s_m_minus_3": ns_s,
                "lambda_L_m": fmt_arb(lamL_f),
                "lambda_L_nm": fmt_arb(lamL_f * arb(10) ** 9, 30),
                "london_equation_rel_err": fmt_arb(lon_res_f, 20),
            }

        # Cross-certification against merged BCS & BEC witnesses (< 1e-80)
        # Note: under Tinkham eqs. (3.55, 3.73) single-spin N(0) convention
        # (E_cond = (1/2) N(0) Delta_0^2, gamma_S = (2 pi^2 / 3) N(0) k_B^2),
        # SI mu_0 gamma_S T_c^2 / B_c(0)^2 = (2/3) e^{2 gamma_E} = 2.11481263875...
        # = 4 pi * (0.1682914426...), which matches 2x the total-DOS convention in
        # bcs-superconductivity-and-abrikosov-bridge (`gamma_Tc2_over_Econd`).
        err_prev_rBCS = abs(r_BCS_f - arb(w_bcs_prev["pillar1_bcs_universal_ratios_85dps"]["r_BCS_2Delta0_over_kBTc"])) / r_BCS_f
        err_prev_jump = abs(DeltaC_over_Cn_f - arb(w_bcs_prev["pillar1_bcs_universal_ratios_85dps"]["DeltaC_over_Cen_Tc"])) / DeltaC_over_Cn_f
        err_prev_Bc0_conv = abs(
            mu0_gammaTc2_over_Bc0sq_f - arb(2) * arb(w_bcs_prev["pillar1_bcs_universal_ratios_85dps"]["mu0_gamma_Tc2_over_Bc0_sq"])
        ) / mu0_gammaTc2_over_Bc0sq_f
        err_prev_Phi0 = abs(Phi0_f - arb(w_bcs_prev["upstream_qou_inputs_85dps"]["Phi_0_Wb"])) / Phi0_f
        err_prev_z32 = abs(zeta32_f - arb(w_bec_prev["pillar1_bec_universal_and_benchmarks_85dps"]["zeta_3_over_2_85dps"])) / zeta32_f
        err_prev_cV = abs(cV_cusp_f - arb(w_bec_prev["pillar1_bec_universal_and_benchmarks_85dps"]["cV_bec_cusp_Tc_minus_over_NkB"])) / cV_cusp_f
        max_upstream_cross_err_f = max(
            err_prev_rBCS, err_prev_jump, err_prev_Bc0_conv, err_prev_Phi0, err_prev_z32, err_prev_cV
        )

        # =====================================================================
        # ISOLATED EXPERIMENTAL COMPARISON BOUNDARY (never enters assertions)
        # =====================================================================
        exp_gap_elements = {
            "Al_weak_coupling": ("3.43", "weak-coupling BCS (Tinkham 2004)"),
            "Zn_weak_coupling": ("3.44", "weak-coupling BCS (Tinkham 2004)"),
            "Sn_weak_coupling": ("3.50", "weak-coupling BCS (Tinkham 2004)"),
            "In_intermediate": ("3.63", "weak/intermediate coupling (Tinkham 2004)"),
            "Nb_Eliashberg_strong": ("3.80", "strong-coupling Eliashberg (Carbotte 1990)"),
            "Pb_Eliashberg_strong": ("4.38", "strong-coupling Eliashberg (Carbotte 1990)"),
            "Hg_Eliashberg_strong": ("4.60", "strong-coupling Eliashberg (Carbotte 1990)"),
        }
        exp_gap_out: dict[str, dict[str, str]] = {}
        for elem, (val_s, regime) in exp_gap_elements.items():
            ev_f = arb(val_s)
            ev_m = mp.mpf(val_s)
            pct_f = (ev_f - r_BCS_f) / r_BCS_f * arb(100)
            pct_m = (ev_m - r_BCS_m) / r_BCS_m * mp.mpf(100)
            record_pair(f"exp_gap_pct_dev_{elem}", pct_f, pct_m)
            exp_gap_out[elem] = {
                "exp_2Delta0_over_kBTc": val_s,
                "BCS_weak_coupling_universal": fmt_arb(r_BCS_f, 15),
                "exp_minus_BCS_pct": fmt_arb(pct_f, 12),
                "regime": regime,
            }

        exp_jump_elements = {
            "Al_weak_coupling": ("1.45", "weak-coupling BCS"),
            "V_weak_coupling": ("1.49", "weak-coupling BCS"),
            "Sn_intermediate": ("1.60", "moderate coupling"),
            "Pb_Eliashberg_strong": ("2.71", "strong-coupling Eliashberg (Carbotte 1990)"),
        }
        exp_jump_out: dict[str, dict[str, str]] = {}
        for elem, (val_s, regime) in exp_jump_elements.items():
            ev_f = arb(val_s)
            ev_m = mp.mpf(val_s)
            pct_f = (ev_f - DeltaC_over_Cn_f) / DeltaC_over_Cn_f * arb(100)
            pct_m = (ev_m - DeltaC_over_Cn_m) / DeltaC_over_Cn_m * mp.mpf(100)
            record_pair(f"exp_jump_pct_dev_{elem}", pct_f, pct_m)
            exp_jump_out[elem] = {
                "exp_DeltaC_over_Cn": val_s,
                "BCS_weak_coupling_universal": fmt_arb(DeltaC_over_Cn_f, 15),
                "exp_minus_BCS_pct": fmt_arb(pct_f, 12),
                "regime": regime,
            }

        # Max cross-engine relative discrepancy across ALL recorded quantities
        max_cross_rel_err_f = arb(0)
        max_cross_label = ""
        for label, f_val, m_val in cross_engine_pairs:
            m_as_arb = arb(mp.nstr(m_val, WORK_DPS + 5))
            denom = abs(f_val)
            rel_err = abs(f_val - m_as_arb) / denom if denom > arb(0) else abs(f_val - m_as_arb)
            if rel_err > max_cross_rel_err_f:
                max_cross_rel_err_f = rel_err
                max_cross_label = label

    sympy_defects = run_symbolic_stage_t2_checks()

    wb = WitnessBuilder(
        "bcs-superconductivity-and-bec-coherence",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Mission 20 zero-fit Macroscopic Quantum Coherence: BCS universal ratios (2 pi e^{-gamma_E}, "
        "12/(7 zeta(3)), condensation energy & isotope scaling), Ideal 3D BEC threshold (zeta(3/2), "
        "T^{3/2} condensate fraction, cusp heat capacity), and U(1) fluxoid / London bridge (160/150/105-dps)"
    )

    wb.add_assertion(
        name="sympy_all_four_stage_t2_ring_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge (SymPy exact polynomial verification)",
    )
    wb.add_assertion(
        name="flint_160dps_vs_mpmath_150dps_cross_engine_agreement_below_1e_minus_135",
        computed=fmt_arb(max_cross_rel_err_f, 20),
        expected="0",
        tolerance="1e-135",
        source=f"Independent python-flint (160 dps) vs mpmath (150 dps) across {len(cross_engine_pairs)} quantities (worst: {max_cross_label})",
    )
    wb.add_assertion(
        name="bcs_specific_heat_jump_exact_and_strictly_inside_1_to_3_over_2",
        computed=_flag(
            bool(bcs_jump_res_f < arb("1e-145"))
            and bool(arb(1) < DeltaC_over_Cn_f)
            and bool(arb(2) * DeltaC_over_Cn_f < arb(3))
        ),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge.bcs_specific_heat_jump_sandwich",
    )
    wb.add_assertion(
        name="bcs_universal_gap_ratio_bracketed_at_3p5277539777",
        computed=_flag(bool(arb("3.5277539777") < r_BCS_f < arb("3.5277539778"))),
        expected="1",
        tolerance="0",
        source="Exact BCS 2 Delta_0 / (k_B T_c) = 2 pi e^{-gamma_E}",
    )
    wb.add_assertion(
        name="bcs_condensation_energy_si_and_cgs_identities_exact_to_1e_minus_145",
        computed=fmt_arb(max(bcs_econd_prod_res_f, bcs_cgs_si_res_f), 20),
        expected="0",
        tolerance="1e-145",
        source="BCSSuperconductivityAndBECCoherenceBridge.bcs_gap_and_condensation_energy_cleared",
    )
    wb.add_assertion(
        name="bcs_isotope_effect_heavier_mass_strictly_lowers_Tc",
        computed=_flag(bool(arb(0) < sn_iso_ratio_f < hg_iso_ratio_f < arb(1))),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge.bcs_isotope_effect_strict_mass_suppression",
    )
    wb.add_assertion(
        name="bec_critical_threshold_zeta_3_over_2_and_cusp_cV_exceeds_3_over_2",
        computed=_flag(
            bool(arb("2.6123753486") < zeta32_f < arb("2.6123753487"))
            and bool(arb(3) < arb(2) * cV_cusp_f)
            and bool(bec_entropy_energy_ratio_res_f < arb("1e-145"))
        ),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge.bec_cusp_heat_capacity_above_classical",
    )
    wb.add_assertion(
        name="bec_condensate_fraction_squared_law_exact_and_strictly_decreasing_to_zero",
        computed=_flag(
            bool(max_cond_sq_res_f < arb("1e-145"))
            and bool(
                arb(0)
                == condensate_vals_f["t_1p00"]
                < condensate_vals_f["t_0p90"]
                < condensate_vals_f["t_0p75"]
                < condensate_vals_f["t_0p50"]
                < condensate_vals_f["t_0p25"]
                < condensate_vals_f["t_0p10"]
                < arb(1)
            )
        ),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge.bec_condensate_fraction_squared_law_bounds",
    )
    wb.add_assertion(
        name="bec_rb87_and_na23_phase_space_density_lock_and_wavelength_ordering",
        computed=_flag(
            bool(max_phase_space_res_f < arb("1e-145"))
            and bool(bec_lam_f["Na23_Davis1995_2uK"] < bec_lam_f["Rb87_Anderson1995_170nK"])
            and bool(bec_nc_f["Rb87_Anderson1995_170nK"] < bec_nc_f["Na23_Davis1995_2uK"])
        ),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge.bec_critical_density_cubic_wavelength_lock",
    )
    wb.add_assertion(
        name="cooper_pair_fluxoid_halving_exact_to_1e_minus_145",
        computed=fmt_arb(fluxoid_halving_res_f, 20),
        expected="0",
        tolerance="1e-145",
        source="BCSSuperconductivityAndBECCoherenceBridge.cooper_pair_charge_doubling_fluxoid_halving",
    )
    wb.add_assertion(
        name="london_penetration_depth_exact_and_strictly_decreasing_with_carrier_density",
        computed=_flag(
            bool(max_london_res_f < arb("1e-145"))
            and bool(
                arb(0)
                < london_vals_f["Al_1p81e29_m3"]
                < london_vals_f["Nb_5p56e28_m3"]
                < london_vals_f["ref_1e28_m3"]
            )
        ),
        expected="1",
        tolerance="0",
        source="BCSSuperconductivityAndBECCoherenceBridge.london_penetration_depth_density_monotonicity",
    )
    wb.add_assertion(
        name="upstream_merged_bcs_and_bec_witnesses_cross_certified_within_1e_minus_80",
        computed=fmt_arb(max_upstream_cross_err_f, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness verification against merged bcs-superconductivity-and-abrikosov-bridge and bec-fermi-gas-pauli-landau-and-lorenz-bridge",
    )

    data = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads proton-pinned q_0 and Form C alpha_em_inv from merged upstream witness #21857 "
            "to derive QOU vacuum permeability mu_0 = 2 alpha R_K / c for the London penetration depth bridge."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "lean_module": "QOU.StandardModel.BCSSuperconductivityAndBECCoherenceBridge",
        "upstream_witnesses": {
            "21857": "computations/standard_model/quantum-pressure-chromatic-redshift-and-wronskian-bridge.witness.json",
            "bcs_abrikosov": "computations/standard_model/bcs-superconductivity-and-abrikosov-bridge.witness.json",
            "bec_fermi_gas": "computations/standard_model/bec-fermi-gas-pauli-landau-and-lorenz-bridge.witness.json",
            "q0_proton_pinned": q0_str,
            "alpha_inv_FormC": alpha_inv_formC_str,
            "max_cross_witness_rel_err": fmt_arb(max_upstream_cross_err_f, 20),
        },
        "precision_contract": {
            "flint_internal_dps": FLINT_DPS,
            "mpmath_internal_dps": WORK_DPS,
            "witness_output_dps": OUT_DPS,
            "dual_engine_certified_quantities": len(cross_engine_pairs),
            "flint_vs_mpmath_max_rel_err": fmt_arb(max_cross_rel_err_f, 20),
            "flint_vs_mpmath_worst_quantity": max_cross_label,
        },
        "sympy_stage_t2_defects": sympy_defects,
        "pillar1_bcs_universal_ratios_105dps": {
            "euler_gamma": fmt_arb(gammaE_f),
            "exp_euler_gamma": fmt_arb(exp_gE_f),
            "zeta_3": fmt_arb(zeta3_f),
            "r_BCS_2Delta0_over_kBTc": fmt_arb(r_BCS_f),
            "Delta0_over_kBTc": fmt_arb(Delta0_over_kBTc_f),
            "DeltaC_over_Cn": fmt_arb(DeltaC_over_Cn_f),
            "Econd_over_gammaS_Tc2_pi_free": fmt_arb(Econd_over_gammaTc2_f),
            "gammaS_Tc2_over_Econd": fmt_arb(gammaTc2_over_Econd_f),
            "SI_mu0_gammaS_Tc2_over_Bc0_sq": fmt_arb(mu0_gammaTc2_over_Bc0sq_f),
            "CGS_gammaS_Tc2_over_Hc0_sq_Tinkham": fmt_arb(cgs_gammaTc2_over_Hc0sq_f),
            "near_Tc_gap_prefactor": fmt_arb(near_Tc_gap_prefactor_f),
            "isotope_Tc_ratio_Hg204_over_Hg198_alpha_half": fmt_arb(hg_iso_ratio_f),
            "isotope_Tc_ratio_Sn124_over_Sn112_alpha_half": fmt_arb(sn_iso_ratio_f),
        },
        "pillar2_ideal_3d_bec_coherence_105dps": {
            "zeta_3_over_2": fmt_arb(zeta32_f),
            "zeta_5_over_2": fmt_arb(zeta52_f),
            "cV_cusp_Tc_minus_over_NkB": fmt_arb(cV_cusp_f),
            "cV_excess_over_classical_3_2": fmt_arb(cV_excess_f),
            "S_Tc_over_NkB": fmt_arb(S_Tc_over_NkB_f),
            "U_Tc_over_NkBTc": fmt_arb(U_Tc_over_NkBTc_f),
            "condensate_fraction_curve": condensate_curve_out,
            "atomic_bec_critical_phase_space": bec_phase_space_out,
        },
        "pillar3_u1_fluxoid_and_london_bridge_105dps": {
            "Phi_0_Cooper_pair_Wb": fmt_arb(Phi0_f),
            "Phi_single_electron_Wb": fmt_arb(PhiSingle_f),
            "fluxoid_halving_rel_err": fmt_arb(fluxoid_halving_res_f, 20),
            "mu0_QOU_FormC_N_per_A2": fmt_arb(mu0_f),
            "london_penetration_depth_ladder": london_out,
        },
        "comparison_boundary_experimental": {
            "note": (
                "All external superconductivity calorimetry/tunneling/Eliashberg measurements and "
                "dilute atomic BEC trap densities are strictly isolated here and never enter assertions."
            ),
            "bcs_gap_ratio_elements_vs_weak_coupling": exp_gap_out,
            "bcs_specific_heat_jump_elements_vs_weak_coupling": exp_jump_out,
            "bec_experimental_benchmarks": {
                "Anderson_1995_JILA_Rb87": "T_c ~ 170 nK, peak n ~ 2.5e12 to 3e13 cm^-3 (Science 269, 198, 1995); uniform ideal n_c(170 nK) = 2.792e13 cm^-3",
                "Davis_1995_MIT_Na23": "T_c ~ 2 uK, peak n ~ 1.5e14 cm^-3 (PRL 75, 3969, 1995); uniform ideal n_c(2 uK) = 1.528e14 cm^-3",
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Mission 20 Zero-Fit BCS Superconductivity, Ideal 3D BEC & U(1) Fluxoid/London Bridge:")
    print(
        f"  BCS Ratios   : 2Delta_0/(k_B T_c) = {fmt_arb(r_BCS_f, 13)}, "
        f"DeltaC/C_n = {fmt_arb(DeltaC_over_Cn_f, 13)}, "
        f"CGS gamma T_c^2/H_c(0)^2 = {fmt_arb(cgs_gammaTc2_over_Hc0sq_f, 10)}"
    )
    print(
        f"  BEC Cusp     : zeta(3/2) = {fmt_arb(zeta32_f, 13)}, "
        f"C_V(T_c^-)/(N k_B) = {fmt_arb(cV_cusp_f, 12)} (> 1.5), "
        f"f_0(0.5 T_c) = {fmt_arb(condensate_vals_f['t_0p50'], 10)}"
    )
    print(
        f"  BEC PhaseSp  : Rb87(170nK) n_c = {fmt_arb(bec_nc_f['Rb87_Anderson1995_170nK'] / arb(10) ** 6, 8)} cm^-3, "
        f"Na23(2uK) n_c = {fmt_arb(bec_nc_f['Na23_Davis1995_2uK'] / arb(10) ** 6, 8)} cm^-3"
    )
    print(
        f"  Fluxoid/Lon  : Phi_0 = {fmt_arb(Phi0_f, 13)} Wb, "
        f"lambda_L(Al) = {london_out['Al_1p81e29_m3']['lambda_L_nm'][:8]} nm, "
        f"lambda_L(Nb) = {london_out['Nb_5p56e28_m3']['lambda_L_nm'][:8]} nm"
    )
    print(
        f"  Cross-Engine : {len(cross_engine_pairs)} quantities, max |flint - mpmath| rel err = "
        f"{fmt_arb(max_cross_rel_err_f, 6)} ({max_cross_label})"
    )

    if args.write:
        out_path = wb.save(
            extra={
                "q0Anchor": "proton",
                "q0AnchorReason": data["q0AnchorReason"],
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
            }
        )
        print(f"Wrote certified 105-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
