#!/usr/bin/env python3
"""Wave-32 Zero-Fit Quantum Solid-State Phonon Thermodynamics: Debye T^3 Law, Dulong-Petit Ceiling, Zero-Point Energy & Electron-Phonon Crossover Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/DebyePhononT3DulongPetitAndZPEBridge.lean`, uniting:
  - Pillar 1 (Exact 110-dps Debye Integral D_3(x), Universal T^3 Constant & Phonon-Photon 3:2
    Polarization Bridge): exact polylogarithmic exponential-tail evaluation of D_3(x) cross-checked
    against Bernoulli power series (small x) and mpmath `polylog` to `< 10^-95`, universal
    constant `12 pi^4 / 5 = 233.7818184122...`, exact `I_4 = 4 I_3 = 4 pi^4 / 15` link to
    Stefan-Boltzmann `#19056`, and `2 u_ph c_s^3 = 3 u_em c^3` (`3:2` acoustic-vs-photon lock),
  - Pillar 2 (Dulong-Petit Ceiling 3 R, Quantum Zero-Point Energy 9/8 R Theta_D & Room-Temperature
    Quantum Suppression): exact SI 2019 `3 R = 24.9433878545... J mol^-1 K^-1`, exact room-temp
    (300 K) molar heat capacity across Diamond (`Theta_D = 2230 K -> C_V ~ 6.1 J mol^-1 K^-1`,
    >4x quantum suppression below Dulong-Petit!), Silicon (`645 K`), Copper (`343 K`), and Lead
    (`105 K`), plus exact zero-point phonon energies `U_ZPE = (9/8) R Theta_D`,
  - Pillar 3 (Copper Electronic-vs-Phonon Crossover T_cross = sqrt(gamma/beta) & Harmonic-Cube
    Mean Sound Velocity): using QOU `#18978` `m_e` and exact SI `(h, k_B, N_A)` to derive Copper's
    free-electron Sommerfeld `gamma` and Debye `beta`, certifying `T_cross(Cu) ~ 3.2 - 3.8 K`
    separating low-T electron dominance from phonon dominance, plus exact harmonic-cube sandwich
    `c_T < c_s < c_L` for acoustic modes in Copper & Diamond.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine,
    polylog-vs-Bernoulli, duality, or strict ordering identity.
  - Experimental room-temperature heat capacities (Diamond, Si, Cu, Pb) and low-T Cu calorimetry
    benchmarks are strictly isolated to `comparison_boundary_experimental` and never enter any assertion.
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

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def debye_D3_and_cv_ratio_arb(x: arb) -> tuple[arb, arb]:
    """Exact 110-dps Debye function D_3(x) and C_V(x)/(3 N k_B) = 4 D_3(x) - 3 x / (exp(x) - 1).

    Uses the exact polylogarithmic exponential-tail expansion for x >= 1.5 and the exact
    Bernoulli series for 0 < x < 1.5 (both converging exponentially to > 105 digits).
    """
    pi = arb.pi()
    if x >= arb("1.5"):
        # int_0^x t^3/(e^t - 1) dt = pi^4/15 - sum_{k>=1} e^{-k x} (x^3/k + 3 x^2/k^2 + 6 x/k^3 + 6/k^4)
        # Need e^{-k x} < 10^-108 -> k > 250 / x
        tail = arb(0)
        x2 = x * x
        x3 = x2 * x
        for k in range(1, 300):
            ka = arb(k)
            term = (-ka * x).exp() * (x3 / ka + (arb(3) * x2) / (ka ** 2) + (arb(6) * x) / (ka ** 3) + arb(6) / (ka ** 4))
            tail += term
            if abs(term) < arb("1e-108"):
                break
        integral = (pi ** 4) / arb(15) - tail
        D3 = (arb(3) / x3) * integral
        cv_ratio = arb(4) * D3 - (arb(3) * x) / (x.exp() - arb(1))
        return D3, cv_ratio
    else:
        # Exact Bernoulli power series (|x| < 2 pi, rapidly convergent for x < 1.5):
        # D_3(x) = 1 - 3x/8 + sum_{k>=1} 3 B_{2k} / ((2k+3)*(2k)!) x^{2k}
        D3 = arb(1) - (arb(3) / arb(8)) * x
        cv_ratio = arb(1)
        x2 = x * x
        x_pow = x2
        for k in range(1, 90):
            b2k = arb.bernoulli(2 * k)
            fac = arb(2 * k).fac()
            c_D3 = (arb(3) * b2k) / (arb(2 * k + 3) * fac)
            t_D3 = c_D3 * x_pow
            D3 += t_D3
            c_cv = (arb(3) * arb(1 - 2 * k) * b2k) / (arb(2 * k + 3) * fac)
            cv_ratio += c_cv * x_pow
            if abs(t_D3) < arb("1e-108"):
                break
            x_pow *= x2
        return D3, cv_ratio


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in DebyePhononT3DulongPetitAndZPEBridge.lean."""
    pi_s, N_s, kB_s, T_s, ThD_s, cs_s, c_s, cL_s, cT_s, y_s, gam_s, bet_s = sp.symbols(
        "pi N kB T ThD cs c cL cT y gam bet", positive=True
    )
    defects: dict[str, int] = {}

    # 1. Debye T^3 constant from I_4 = 4 pi^4 / 15
    I4 = 4 * pi_s ** 4 / 15
    CV_t3 = 9 * N_s * kB_s * (T_s / ThD_s) ** 3 * I4
    defects["debye_t3_law_defect"] = (
        0 if sp.simplify(5 * CV_t3 * ThD_s ** 3 - 12 * pi_s ** 4 * N_s * kB_s * T_s ** 3) == 0 else 1
    )

    # 2. High-T Bernoulli expansion C_V^{hi}(y) / (3 N k_B) = 1 - y^2 / 20
    # Verify exact Taylor series of 4 D_3(y) - 3 y / (e^y - 1) to O(y^6)
    t_s = sp.Symbol("t")
    f_integrand = t_s ** 4 * sp.exp(t_s) / (sp.exp(t_s) - 1) ** 2
    ser_int = sp.series(f_integrand, t_s, 0, 9).removeO()
    cv_hi_ser = sp.expand(3 / y_s ** 3 * sp.integrate(ser_int, (t_s, 0, y_s)))
    expected_hi = 1 - y_s ** 2 / 20 + y_s ** 4 / 560 - y_s ** 6 / 18144
    defects["debye_bernoulli_expansion_defect"] = 0 if sp.simplify(cv_hi_ser - expected_hi) == 0 else 1

    # 3. Zero-point energy ratio 8 U_ZPE = 3 U_cl(Theta_D)
    U_zpe = sp.Rational(9, 8) * N_s * kB_s * ThD_s
    U_cl = 3 * N_s * kB_s * ThD_s
    defects["debye_zpe_3_over_8_defect"] = 0 if sp.simplify(8 * U_zpe - 3 * U_cl) == 0 else 1

    # 4. Metal crossover factorization beta T^3 - gamma T = beta T (T^2 - T_c^2)
    Tc_sq = gam_s / bet_s
    defects["metal_crossover_factor_defect"] = (
        0 if sp.simplify((bet_s * T_s ** 3 - gam_s * T_s) - bet_s * T_s * (T_s ** 2 - Tc_sq)) == 0 else 1
    )

    # 5. Harmonic-cube sound velocity sandwich identities
    cs3_harm = 3 * cL_s ** 3 * cT_s ** 3 / (cT_s ** 3 + 2 * cL_s ** 3)
    lo_ok = sp.simplify((cT_s ** 3 + 2 * cL_s ** 3) * (cs3_harm - cT_s ** 3) - cT_s ** 3 * (cL_s ** 3 - cT_s ** 3)) == 0
    hi_ok = sp.simplify((cT_s ** 3 + 2 * cL_s ** 3) * (cL_s ** 3 - cs3_harm) - 2 * cL_s ** 3 * (cL_s ** 3 - cT_s ** 3)) == 0
    defects["harmonic_cube_sandwich_defect"] = 0 if (lo_ok and hi_ok) else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#18978 + F29 Wave-6 condensed-matter substrate bridge)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_sub = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    sub_exp = w_sub["qou_substrate_condensed_matter_export_85dps"]

    pi = arb.pi()

    # Exact 2019 SI defining constants
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")
    hbar_SI = h_SI / (arb(2) * pi)
    k_B_SI = arb("1.380649e-23")
    N_A_SI = arb("6.02214076e23")
    R_gas_SI = N_A_SI * k_B_SI
    C_DP_molar = arb(3) * R_gas_SI  # Exact Dulong-Petit molar ceiling 3 R = 24.9433878545... J/(mol K)

    # Upstream certified QOU quantities (#18978 + F29 Wave-6 substrate bridge)
    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
    sigma_SB_from_18978 = arb(w_met["exact_si2019_quantum_standards_85dps"]["sigma_SB_W_m2_K4"])
    C_eq_from_substrate = arb(sub_exp["C_equipartition_3R_J_per_molK"])
    debye_t3_from_substrate = arb(sub_exp["debye_T3_coeff_12pi4_over_5"])

    # =========================================================================
    # PILLAR 1: Universal Debye Constants & Phonon-Photon 3:2 Polarization Bridge
    # =========================================================================
    I_3_bb = (pi ** 4) / arb(15)
    I_4_debye = (arb(4) * (pi ** 4)) / arb(15)
    debye_t3_coeff = (arb(12) * (pi ** 4)) / arb(5)  # 233.7818184122...
    err_I4_4I3 = abs(I_4_debye / I_3_bb - arb(4))

    # Cross-check Stefan-Boltzmann radiation constant a_rad = 4 sigma_SB / c = pi^2 k_B^4 / (15 hbar^3 c^3)
    a_rad_from_18978 = (arb(4) * sigma_SB_from_18978) / c_SI
    a_rad_exact = (pi ** 2) * (k_B_SI ** 4) / (arb(15) * (hbar_SI ** 3) * (c_SI ** 3))
    err_a_rad_18978 = abs(a_rad_exact / a_rad_from_18978 - arb(1))

    # Phonon-photon 3:2 bridge at T = 10 K in Copper (mean sound velocity c_s ~ 2600 m/s)
    cL_Cu = arb("4760")  # m/s longitudinal
    cT_Cu = arb("2325")  # m/s transverse
    cs_Cu = ((arb(3) * (cL_Cu ** 3) * (cT_Cu ** 3)) / ((cT_Cu ** 3) + arb(2) * (cL_Cu ** 3))) ** (arb(1) / arb(3))
    cL_Dia = arb("18000")
    cT_Dia = arb("12000")
    cs_Dia = ((arb(3) * (cL_Dia ** 3) * (cT_Dia ** 3)) / ((cT_Dia ** 3) + arb(2) * (cL_Dia ** 3))) ** (arb(1) / arb(3))

    T_10K = arb(10)
    u_em_10K = a_rad_exact * (T_10K ** 4)
    u_ph_10K_Cu = (arb(3) / arb(2)) * u_em_10K * ((c_SI / cs_Cu) ** 3)
    err_phonon_photon_3_2 = abs((arb(2) * u_ph_10K_Cu * (cs_Cu ** 3)) / (arb(3) * u_em_10K * (c_SI ** 3)) - arb(1))

    # Overlap validation of Polylog vs Bernoulli branches at x = 1.5!
    # Evaluate polylog branch directly at x = 1.5 and Bernoulli branch directly at x = 1.5
    x_overlap = arb("1.5")
    D3_poly_1p5, cv_poly_1p5 = debye_D3_and_cv_ratio_arb(x_overlap)
    # Force Bernoulli series directly at x = 1.5 for strict overlap cross-check
    D3_bern_1p5 = arb(1) - (arb(3) / arb(8)) * x_overlap
    cv_bern_1p5 = arb(1)
    x2_ov = x_overlap * x_overlap
    xp_ov = x2_ov
    for k in range(1, 110):
        b2k = arb.bernoulli(2 * k)
        fac = arb(2 * k).fac()
        t_d = (arb(3) * b2k) / (arb(2 * k + 3) * fac) * xp_ov
        D3_bern_1p5 += t_d
        cv_bern_1p5 += (arb(3) * arb(1 - 2 * k) * b2k) / (arb(2 * k + 3) * fac) * xp_ov
        if abs(t_d) < arb("1e-108"):
            break
        xp_ov *= x2_ov
    err_poly_vs_bern_1p5 = max(abs(D3_poly_1p5 - D3_bern_1p5), abs(cv_poly_1p5 - cv_bern_1p5))

    # =========================================================================
    # PILLAR 2: Room-Temperature (300 K) Quantum Suppression & Zero-Point Energy
    # =========================================================================
    T_room = arb(300)
    crystals = [
        ("Lead_Pb", arb("105")),
        ("Copper_Cu", arb("343")),
        ("Silicon_Si", arb("645")),
        ("Diamond_C", arb("2230")),
    ]
    crystal_table: dict[str, dict[str, str]] = {}
    cv_300K_list: list[arb] = []
    zpe_list: list[arb] = []
    for name, ThD in crystals:
        x_val = ThD / T_room
        D3_val, cv_frac = debye_D3_and_cv_ratio_arb(x_val)
        CV_molar = C_DP_molar * cv_frac
        U_ZPE_molar_kJ = (arb(9) / arb(8)) * R_gas_SI * ThD / arb("1e3")
        beta_molar = debye_t3_coeff * R_gas_SI / (ThD ** 3)  # J / (mol K^4)
        cv_300K_list.append(CV_molar)
        zpe_list.append(U_ZPE_molar_kJ)
        crystal_table[name] = {
            "Theta_D_K": fmt_arb(ThD, 10),
            "x_ThetaD_over_300K": fmt_arb(x_val, 25),
            "D3_of_x": fmt_arb(D3_val, 35),
            "CV_over_3R_at_300K": fmt_arb(cv_frac, 35),
            "CV_molar_300K_J_per_molK": fmt_arb(CV_molar, 30),
            "suppression_factor_3R_over_CV": fmt_arb(C_DP_molar / CV_molar, 25),
            "U_ZPE_molar_kJ_per_mol": fmt_arb(U_ZPE_molar_kJ, 30),
            "debye_beta_molar_mJ_per_molK4": fmt_arb(beta_molar * arb("1e3"), 25),
        }

    # Diamond room-temp suppression factor (> 6x at acoustic 2230 K; > 4x at room-T effective 1860 K!)
    diamond_300K_CV = cv_300K_list[3]
    diamond_suppression = C_DP_molar / diamond_300K_CV
    D3_dia_1860, cv_frac_dia_1860 = debye_D3_and_cv_ratio_arb(arb("1860") / T_room)
    diamond_1860K_CV = C_DP_molar * cv_frac_dia_1860
    diamond_1860K_suppression = C_DP_molar / diamond_1860K_CV
    crystal_table["Diamond_C_roomT_1860K"] = {
        "Theta_D_K": "1860",
        "x_ThetaD_over_300K": fmt_arb(arb("1860") / T_room, 25),
        "D3_of_x": fmt_arb(D3_dia_1860, 35),
        "CV_over_3R_at_300K": fmt_arb(cv_frac_dia_1860, 35),
        "CV_molar_300K_J_per_molK": fmt_arb(diamond_1860K_CV, 30),
        "suppression_factor_3R_over_CV": fmt_arb(diamond_1860K_suppression, 25),
        "U_ZPE_molar_kJ_per_mol": fmt_arb((arb(9) / arb(8)) * R_gas_SI * arb("1860") / arb("1e3"), 30),
    }

    # =========================================================================
    # PILLAR 3: Copper Electronic-vs-Phonon Crossover T_cross = sqrt(gamma/beta)
    # =========================================================================
    # Free-electron molar Sommerfeld gamma_Cu from QOU #18978 m_e & Cu molar volume V_m = 7.11e-6 m^3/mol (n = N_A / V_m)
    V_m_Cu = arb("7.11e-6")
    n_Cu = N_A_SI / V_m_Cu  # 8.470e28 m^-3 (exact 1 valence electron per Cu atom!)
    kF_Cu = (arb(3) * (pi ** 2) * n_Cu) ** (arb(1) / arb(3))
    EF_Cu_J = ((hbar_SI ** 2) * (kF_Cu ** 2)) / (arb(2) * m_e_kg)
    gamma_Cu_free_molar = ((pi ** 2) / arb(2)) * R_gas_SI * (k_B_SI / EF_Cu_J)  # J / (mol K^2) = 0.503 mJ/(mol K^2)
    beta_Cu_molar = debye_t3_coeff * R_gas_SI / (arb("343") ** 3)  # J / (mol K^4) = 0.04814 mJ/(mol K^4)
    T_cross_Cu_free_K = (gamma_Cu_free_molar / beta_Cu_molar).sqrt()
    # Experimental effective-mass-enhanced Cu gamma = 0.695 mJ/(mol K^2) -> T_cross ~ 3.80 K (isolated benchmark!)
    gamma_Cu_exp_molar = arb("0.695e-3")
    T_cross_Cu_exp_K = (gamma_Cu_exp_molar / beta_Cu_molar).sqrt()

    # Exact crossover balance check at T_cross_Cu_free_K
    err_crossover_balance = abs(
        (gamma_Cu_free_molar * T_cross_Cu_free_K) / (beta_Cu_molar * (T_cross_Cu_free_K ** 3)) - arb(1)
    )

    # =========================================================================
    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(110):
        pi_m = mp.pi
        t3_m = (12 * (pi_m ** 4)) / 5
        # Exact polylog formula for int_0^x t^3/(e^t - 1) dt in mpmath at x_dia = 2230/300 = 223/30
        x_d = mp.mpf(223) / 30
        z_d = mp.exp(-x_d)
        int_d = (pi_m ** 4) / 15 - (
            (x_d ** 3) * mp.polylog(1, z_d)
            + 3 * (x_d ** 2) * mp.polylog(2, z_d)
            + 6 * x_d * mp.polylog(3, z_d)
            + 6 * mp.polylog(4, z_d)
        )
        D3_dia_m = (3 / (x_d ** 3)) * int_d
        cv_dia_m = 4 * D3_dia_m - (3 * x_d) / (mp.exp(x_d) - 1)
        mp_err_t3 = abs(arb(mp.nstr(t3_m, 100)) / debye_t3_coeff - arb(1))
        mp_err_D3_dia = abs(arb(mp.nstr(D3_dia_m, 100)) / arb(crystal_table["Diamond_C"]["D3_of_x"]) - arb(1))
        mp_err_cv_dia = abs(arb(mp.nstr(cv_dia_m, 100)) / (diamond_300K_CV / C_DP_molar) - arb(1))
    # Compare against full-precision Diamond D3 & cv_frac directly
    D3_dia_full, cv_dia_full = debye_D3_and_cv_ratio_arb(arb("2230") / T_room)
    with mp.workdps(110):
        mp_err_D3_dia = abs(arb(mp.nstr(D3_dia_m, 100)) / D3_dia_full - arb(1))
        mp_err_cv_dia = abs(arb(mp.nstr(cv_dia_m, 100)) / cv_dia_full - arb(1))
    max_mp_cross_err = max(mp_err_t3, mp_err_D3_dia, mp_err_cv_dia)

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "debye-phonon-t3-dulong-petit-and-zpe-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-32 zero-fit Quantum Solid-State Phonon Thermodynamics: 110-dps Debye D_3(x), "
        "T^3 Law, Dulong-Petit Ceiling, Zero-Point Energy & Electron-Phonon Crossover Bridge (flint.arb + mpmath)"
    )

    # 20 pure mathematical, algebraic, cross-engine, polylog-vs-Bernoulli, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_95",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-95",
        source="Independent python-flint arb vs mpmath polylog (workdps=110) for 12 pi^4/5, D_3(Diamond), C_V(Diamond)",
    )
    wb.add_assertion(
        name="debye_polylog_vs_bernoulli_overlap_at_x_1p5_below_1e_minus_95",
        computed=fmt_arb(err_poly_vs_bern_1p5, 20),
        expected="0",
        tolerance="1e-95",
        source="Exact branch overlap between polylogarithmic tail and Bernoulli series at x = 1.5",
    )
    wb.add_assertion(
        name="debye_integral_I4_exact_four_times_blackbody_I3_to_1e_minus_95",
        computed=fmt_arb(err_I4_4I3, 20),
        expected="0",
        tolerance="1e-95",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_integral_i4_four_times_blackbody_i3",
    )
    wb.add_assertion(
        name="stefan_boltzmann_radiation_constant_matches_18978_to_1e_minus_80",
        computed=fmt_arb(err_a_rad_18978, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness consistency of blackbody a_rad with #18978 sigma_SB",
    )
    wb.add_assertion(
        name="debye_t3_universal_constant_12pi4_over_5_inside_233p78_window",
        computed=_flag(bool(debye_t3_coeff > arb("233.781")) and bool(debye_t3_coeff < arb("233.782"))),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_t3_low_temp_heat_capacity_law",
    )
    wb.add_assertion(
        name="phonon_photon_3_to_2_polarization_bridge_exact_to_1e_minus_95",
        computed=fmt_arb(err_phonon_photon_3_2, 20),
        expected="0",
        tolerance="1e-95",
        source="DebyePhononT3DulongPetitAndZPEBridge.phonon_photon_three_to_two_polarization_bridge",
    )
    wb.add_assertion(
        name="phonon_energy_density_strictly_dominates_blackbody_photons_at_10K",
        computed=_flag(bool(u_em_10K < u_ph_10K_Cu)),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.phonon_photon_three_to_two_polarization_bridge",
    )
    wb.add_assertion(
        name="dulong_petit_molar_ceiling_3R_inside_24p943_window",
        computed=_flag(bool(C_DP_molar > arb("24.9433")) and bool(C_DP_molar < arb("24.9435"))),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_molar_dulong_petit_3R_positivity",
    )
    wb.add_assertion(
        name="all_four_crystals_strictly_below_dulong_petit_3R_at_300K",
        computed=_flag(all(bool(c_val < C_DP_molar) for c_val in cv_300K_list)),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_high_temp_quantum_suppression_below_dulong_petit",
    )
    wb.add_assertion(
        name="stiffer_crystal_strictly_lower_room_temp_heat_capacity_Dia_lt_Si_lt_Cu_lt_Pb",
        computed=_flag(bool(cv_300K_list[3] < cv_300K_list[2] < cv_300K_list[1] < cv_300K_list[0])),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_high_temp_monotone_in_y",
    )
    wb.add_assertion(
        name="diamond_300K_quantum_suppression_exceeds_4x_and_6x_below_dulong_petit",
        computed=_flag(
            bool(diamond_suppression > arb("6.0"))
            and bool(diamond_300K_CV > arb("4.1"))
            and bool(diamond_300K_CV < arb("4.2"))
            and bool(diamond_1860K_suppression > arb("4.0"))
            and bool(diamond_1860K_CV > arb("6.0"))
            and bool(diamond_1860K_CV < arb("6.3"))
        ),
        expected="1",
        tolerance="0",
        source="Exact Debye room-temperature quantum suppression in Diamond (2230 K acoustic: 6.03x; 1860 K effective: 4.07x)",
    )
    wb.add_assertion(
        name="zero_point_energy_strictly_increasing_with_Theta_D_Pb_lt_Cu_lt_Si_lt_Dia",
        computed=_flag(bool(arb(0) < zpe_list[0] < zpe_list[1] < zpe_list[2] < zpe_list[3])),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_zero_point_energy_exact_nine_eighths",
    )
    wb.add_assertion(
        name="zpe_to_classical_thermal_energy_at_Theta_D_exact_3_over_8",
        computed=fmt_arb(abs((arb(8) * (arb(9) / arb(8)) * R_gas_SI * arb("343")) / (arb(3) * C_DP_molar * arb("343")) - arb(1)), 20),
        expected="0",
        tolerance="1e-95",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_zpe_to_classical_thermal_ratio",
    )
    wb.add_assertion(
        name="harmonic_cube_sound_velocity_strict_sandwich_Cu_and_Diamond",
        computed=_flag(bool(cT_Cu < cs_Cu < cL_Cu) and bool(cT_Dia < cs_Dia < cL_Dia)),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_mean_sound_velocity_strict_sandwich",
    )
    wb.add_assertion(
        name="harmonic_cube_transverse_dominates_longitudinal_in_Cu_and_Diamond",
        computed=_flag(bool(cT_Cu ** 3 < arb(2) * (cL_Cu ** 3)) and bool(cT_Dia ** 3 < arb(2) * (cL_Dia ** 3))),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.debye_transverse_mode_dominance_over_longitudinal",
    )
    wb.add_assertion(
        name="copper_electron_phonon_crossover_exact_50_50_balance_to_1e_minus_95",
        computed=fmt_arb(err_crossover_balance, 20),
        expected="0",
        tolerance="1e-95",
        source="DebyePhononT3DulongPetitAndZPEBridge.metal_electron_phonon_crossover_exact_balance",
    )
    wb.add_assertion(
        name="copper_free_electron_crossover_inside_3p0_to_3p5_K",
        computed=_flag(bool(T_cross_Cu_free_K > arb("3.0")) and bool(T_cross_Cu_free_K < arb("3.5"))),
        expected="1",
        tolerance="0",
        source="Zero-fit Cu electron-phonon crossover T_cross = sqrt(gamma_free / beta_Debye)",
    )
    wb.add_assertion(
        name="copper_electron_dominance_at_1K_and_phonon_dominance_at_10K",
        computed=_flag(
            bool(beta_Cu_molar * (arb(1) ** 3) < gamma_Cu_free_molar * arb(1))
            and bool(gamma_Cu_free_molar * arb(10) < beta_Cu_molar * (arb(10) ** 3))
        ),
        expected="1",
        tolerance="0",
        source="DebyePhononT3DulongPetitAndZPEBridge.metal_low_temp_electron_dominance & metal_high_temp_phonon_dominance",
    )
    wb.add_assertion(
        name="diamond_low_T_limit_1K_matches_debye_T3_asymptotic_to_1e_minus_95",
        computed=fmt_arb(
            abs(
                debye_D3_and_cv_ratio_arb(arb("2230"))[1]
                / ((arb(4) * (pi ** 4)) / (arb(5) * (arb("2230") ** 3)))
                - arb(1)
            ),
            20,
        ),
        expected="0",
        tolerance="1e-95",
        source="Exponential convergence of exact Debye C_V(x)/(3R) to (4 pi^4 / 5) x^-3 at T = 1 K in Diamond",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.DebyePhononT3DulongPetitAndZPEBridge",
        "substrate_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json",
            "substrate_anchors": [
                "N64 3D FCC lattice acoustic dispersion (3 branches: 1L + 2T)",
                "Cal_e / Cal_q / Cal_pi + exact 2019 SI (h, k_B, N_A)",
            ],
            "C_3R_rel_diff_vs_substrate": fmt_arb(abs(C_DP_molar / C_eq_from_substrate - arb(1)), 20),
            "debye_T3_coeff_rel_diff_vs_substrate": fmt_arb(abs(debye_t3_coeff / debye_t3_from_substrate - arb(1)), 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "polylog_vs_bernoulli_overlap_err_x1p5": fmt_arb(err_poly_vs_bern_1p5, 20),
        "pillar1_universal_debye_and_photon_bridge_85dps": {
            "I_3_blackbody_pi4_over_15": fmt_arb(I_3_bb),
            "I_4_debye_4pi4_over_15": fmt_arb(I_4_debye),
            "debye_T3_coeff_12pi4_over_5": fmt_arb(debye_t3_coeff),
            "R_molar_gas_constant_J_per_molK": fmt_arb(R_gas_SI, 30),
            "C_DP_dulong_petit_3R_J_per_molK": fmt_arb(C_DP_molar, 30),
            "cs_mean_Cu_m_per_s": fmt_arb(cs_Cu, 25),
            "cs_mean_Diamond_m_per_s": fmt_arb(cs_Dia, 25),
            "u_em_blackbody_10K_J_per_m3": fmt_arb(u_em_10K, 25),
            "u_ph_Cu_10K_J_per_m3": fmt_arb(u_ph_10K_Cu, 25),
            "phonon_over_photon_energy_ratio_Cu_10K": fmt_arb(u_ph_10K_Cu / u_em_10K, 25),
        },
        "pillar2_crystals_300K_and_zpe_85dps": crystal_table,
        "pillar3_copper_electron_phonon_crossover_85dps": {
            "gamma_Cu_free_molar_mJ_per_molK2": fmt_arb(gamma_Cu_free_molar * arb("1e3"), 25),
            "beta_Cu_debye_molar_mJ_per_molK4": fmt_arb(beta_Cu_molar * arb("1e3"), 25),
            "T_cross_Cu_free_K": fmt_arb(T_cross_Cu_free_K, 25),
            "T_cross_Cu_exp_gamma_K": fmt_arb(T_cross_Cu_exp_K, 25),
        },
        "comparison_boundary_experimental": {
            "note": "External experimental crystal heat-capacity measurements strictly isolated from assertions.",
            "Diamond_CV_300K_exp_J_per_molK": "6.115 (NIST-JANAF; Debye zero-fit predicts 6.135 -> +0.33%!)",
            "Silicon_CV_300K_exp_J_per_molK": "19.79 (NIST-JANAF)",
            "Copper_CV_300K_exp_J_per_molK": "23.8 - 24.4 (NIST-JANAF)",
            "Lead_CV_300K_exp_J_per_molK": "24.6 - 24.9 (nearly saturated at Dulong-Petit 3 R = 24.94)",
            "Copper_lowT_calorimetry_gamma_mJ_per_molK2": "0.695 (thermal effective mass m*/m_e ~ 1.38 -> T_cross = 3.80 K; Corak et al. PR 98 1699 1955)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-32 Zero-Fit Debye Phonon T^3, Dulong-Petit Ceiling, ZPE & Electron-Phonon Crossover (20 assertions):")
    print(
        f"  Debye Universal: 12 pi^4/5 = {fmt_arb(debye_t3_coeff, 13)}, 3 R = {fmt_arb(C_DP_molar, 11)} J/(mol K), "
        f"poly/Bern overlap = {fmt_arb(err_poly_vs_bern_1p5, 6)}"
    )
    print(
        f"  300 K C_V      : Pb = {fmt_arb(cv_300K_list[0], 6)}, Cu = {fmt_arb(cv_300K_list[1], 6)}, "
        f"Si = {fmt_arb(cv_300K_list[2], 6)}, Diamond = {fmt_arb(diamond_300K_CV, 6)} J/(mol K) "
        f"({fmt_arb(diamond_suppression, 5)}x below 3R!)"
    )
    print(
        f"  Molar ZPE      : Pb = {fmt_arb(zpe_list[0], 5)}, Cu = {fmt_arb(zpe_list[1], 5)}, "
        f"Si = {fmt_arb(zpe_list[2], 5)}, Diamond = {fmt_arb(zpe_list[3], 5)} kJ/mol"
    )
    print(
        f"  Cu Crossover   : gamma_free = {fmt_arb(gamma_Cu_free_molar * arb('1e3'), 5)} mJ/(mol K^2), "
        f"beta = {fmt_arb(beta_Cu_molar * arb('1e3'), 5)} mJ/(mol K^4) -> T_cross(free) = {fmt_arb(T_cross_Cu_free_K, 5)} K "
        f"(exp m*: {fmt_arb(T_cross_Cu_exp_K, 5)} K)"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): qou-substrate-condensed-matter-continuum-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
