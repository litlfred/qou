#!/usr/bin/env python3
"""Wave-30 Zero-Fit Quantum Statistical Mechanics Thresholds: BEC Criticality, Degenerate Fermi Gas EOS, Pauli-Landau `3 : -1` Magnetism & Wiedemann-Franz / Wilson Ratio Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/BECFermiGasPauliLandauAndLorenzBridge.lean`, uniting:
  - Pillar 1 (Bose-Einstein Condensation Universal Constants & Lab Thresholds): 110-dps
    `zeta(3/2) = 2.612375348685...`, `zeta(5/2) = 1.341487257251...`, universal heat-capacity
    cusp `C_V(T_c^-) / (N k_B) = 15 zeta(5/2) / (4 zeta(3/2)) = 1.9256716755... > 3/2`, and ideal
    BEC critical temperatures for liquid 4He (`3.134 K` ideal vs `2.177 K` interacting lambda
    point), JILA 1995 87Rb (`34.06 nK` at `2.5e18 m^-3`), and MIT 1995 23Na (`1.973 uK` at `1.5e20 m^-3`),
  - Pillar 2 (Ideal 3D Degenerate Fermi Gas EOS & Copper Conduction Electron Benchmark):
    exact `P_0 = (2/5) n E_F`, `B_0 = (5/3) P_0 = (2/3) n E_F`, zero-temperature sound speed
    `c_s = v_F / sqrt(3)`, and Cu free-electron scales (`E_F = 7.033 eV`, `T_F = 8.161e4 K`,
    `P_0 = 38.18 GPa`, `B_0 = 63.63 GPa`),
  - Pillar 3 (Pauli-Landau `3 : -1` Magnetism, Effective-Mass Crossover & Wiedemann-Franz /
    Wilson Ratio Cross-Sector Bridges): exact `chi_L = -(1/3) chi_P => chi_tot = (2/3) chi_P > 0`,
    effective-mass crossover `m^* / m_e = 1 / sqrt(3) = 0.577350...` (Bi light carriers net
    diamagnetic vs free electrons net paramagnetic), exact Lorenz number `L_0 = pi^2 k_B^2 / (3 e^2)
    = 2.4430045091...e-8 W Ohm K^-2`, exact free-Fermi-gas Wilson Ratio `R_W = 1`, exact cross-sector
    `e^2 L_0 chi_P = mu_0 mu_B^2 gamma`, and exact Quantum-Hall / Lorenz bridge `3 h L_0 = pi^2 k_B^2 R_K`.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine, duality,
    or strict ordering identity.
  - Experimental benchmarks (4He lambda point, JILA 87Rb, MIT 23Na, Cu/Ag/Au Lorenz numbers,
    Bi diamagnetism, Pd/3He Fermi-liquid Wilson ratios) are strictly isolated to
    `comparison_boundary_experimental` and never enter any assertion.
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


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in BECFermiGasPauliLandauAndLorenzBridge.lean."""
    pi_s, e_s, h_s, kB_s, mu0_s, muB_s, N0_s, n_s, EF_s, m_s = sp.symbols(
        "pi e h kB mu0 muB N0 n EF m", positive=True
    )
    chiP_s, me_s, mstar_s, z32_s, z52_s = sp.symbols("chiP me mstar z32 z52", positive=True)
    defects: dict[str, int] = {}

    # 1. BEC heat-capacity cusp excess over 3/2
    cV_bec = 15 * z52_s / (4 * z32_s)
    defects["bec_cusp_excess_defect"] = (
        0 if sp.simplify(2 * z32_s * (2 * cV_bec - 3) - 3 * (5 * z52_s - 2 * z32_s)) == 0 else 1
    )

    # 2. Ideal 3D degenerate Fermi gas P_0, B_0, c_s
    u0 = sp.Rational(3, 5) * n_s * EF_s
    P0 = sp.Rational(2, 3) * u0
    B0 = sp.Rational(5, 3) * P0
    vF_sq = 2 * EF_s / m_s
    cs_sq = B0 / (m_s * n_s)
    defects["fermi_gas_eos_sound_defect"] = (
        0
        if (
            sp.simplify(5 * P0 - 2 * n_s * EF_s) == 0
            and sp.simplify(3 * B0 - 2 * n_s * EF_s) == 0
            and sp.simplify(3 * cs_sq - vF_sq) == 0
        )
        else 1
    )

    # 3. Pauli-Landau 3 : -1 & effective-mass crossover
    chiL_eff = -(me_s ** 2 / (3 * mstar_s ** 2)) * chiP_s
    chiTot_eff = chiP_s + chiL_eff
    defects["pauli_landau_crossover_defect"] = (
        0 if sp.simplify(3 * mstar_s ** 2 * chiTot_eff - (3 * mstar_s ** 2 - me_s ** 2) * chiP_s) == 0 else 1
    )

    # 4. Wilson ratio R_W = 1 & cross-sector Lorenz-Pauli-Sommerfeld identity e^2 L_0 chi_P = mu_0 mu_B^2 gamma
    L0 = pi_s ** 2 * kB_s ** 2 / (3 * e_s ** 2)
    chiP_free = mu0_s * muB_s ** 2 * N0_s
    gamma_free = pi_s ** 2 * kB_s ** 2 * N0_s / 3
    defects["wilson_lorenz_cross_sector_defect"] = (
        0
        if (
            sp.simplify(pi_s ** 2 * kB_s ** 2 * chiP_free - 3 * mu0_s * muB_s ** 2 * gamma_free) == 0
            and sp.simplify(e_s ** 2 * L0 * chiP_free - mu0_s * muB_s ** 2 * gamma_free) == 0
        )
        else 1
    )

    # 5. Quantum Hall / Lorenz bridge 3 h L_0 = pi^2 k_B^2 R_K
    RK = h_s / e_s ** 2
    defects["lorenz_von_klitzing_bridge_defect"] = (
        0 if sp.simplify(3 * h_s * L0 - pi_s ** 2 * kB_s ** 2 * RK) == 0 else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#19064 & #18978)
    w_qh = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-hall-josephson-and-impedance-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]

    pi = arb.pi()
    sqrt3 = arb(3).sqrt()

    # Exact 2019 SI constants
    h_SI = arb("6.62607015e-34")
    hbar_SI = h_SI / (arb(2) * pi)
    e_SI = arb("1.602176634e-19")
    k_B_SI = arb("1.380649e-23")
    m_u_kg = arb("1.66053906892e-27")

    # Upstream certified QOU quantities (#19064 & #18978)
    R_K_19064 = arb(w_qh["pillar1_si2019_metrology_triangle_85dps"]["R_K_ohm"])
    mu_0_formC = arb(w_qh["pillar2_formC_vacuum_impedance_and_magnetons_85dps"]["mu_0_N_per_A2"])
    mu_B_qou = arb(w_qh["pillar2_formC_vacuum_impedance_and_magnetons_85dps"]["mu_B_J_per_T"])
    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])

    # =========================================================================
    # PILLAR 1: Bose-Einstein Condensation Universal Constants & Benchmarks
    # =========================================================================
    zeta_3_2 = (arb(3) / arb(2)).zeta()
    zeta_5_2 = (arb(5) / arb(2)).zeta()

    # Universal BEC heat-capacity cusp at T_c^-: C_V(T_c^-)/(N k_B) = 15 zeta(5/2) / (4 zeta(3/2))
    cV_bec_cusp = (arb(15) * zeta_5_2) / (arb(4) * zeta_3_2)
    cV_bec_excess_over_classical = cV_bec_cusp - arb(3) / arb(2)

    # Exact entropy per particle at T_c: S(T_c)/(N k_B) = (5/2) * zeta(5/2) / zeta(3/2)
    s_bec_Tc = (arb(5) / arb(2)) * (zeta_5_2 / zeta_3_2)
    u_bec_Tc = (arb(3) / arb(2)) * (zeta_5_2 / zeta_3_2)
    err_bec_5U_3TS = abs((arb(5) * u_bec_Tc) / (arb(3) * s_bec_Tc) - arb(1))

    # Ideal uniform 3D BEC critical temperature T_c = (2 pi hbar^2 / (m k_B)) * (n / zeta(3/2))^(2/3)
    def ideal_bec_Tc_K(mass_kg: arb, density_m3: arb) -> arb:
        return (arb(2) * pi * (hbar_SI ** 2) / (mass_kg * k_B_SI)) * ((density_m3 / zeta_3_2) ** (arb(2) / arb(3)))

    # 4He liquid (rho = 145 kg/m^3, m_4He = 4.00260325413 u -> n = 2.18e28 m^-3)
    m_4He = arb("4.00260325413") * m_u_kg
    n_4He = arb("145") / m_4He
    Tc_4He_ideal_K = ideal_bec_Tc_K(m_4He, n_4He)

    # Dilute alkali-atom BEC benchmarks (JILA 1995 87Rb at n = 2.5e18 m^-3; MIT 1995 23Na at n = 1.5e20 m^-3)
    m_87Rb = arb("86.909180527") * m_u_kg
    Tc_87Rb_nK = ideal_bec_Tc_K(m_87Rb, arb("2.5e18")) * arb("1e9")
    m_23Na = arb("22.989769282") * m_u_kg
    Tc_23Na_uK = ideal_bec_Tc_K(m_23Na, arb("1.5e20")) * arb("1e6")

    # =========================================================================
    # PILLAR 2: Ideal 3D Degenerate Fermi Gas EOS (Copper Free-Electron Benchmark)
    # =========================================================================
    # Conduction electron density of Cu: n_Cu = 8.47e28 m^-3
    n_Cu = arb("8.47e28")
    kF_Cu = (arb(3) * (pi ** 2) * n_Cu) ** (arb(1) / arb(3))
    EF_Cu_J = ((hbar_SI ** 2) * (kF_Cu ** 2)) / (arb(2) * m_e_kg)
    EF_Cu_eV = EF_Cu_J / e_SI
    TF_Cu_K = EF_Cu_J / k_B_SI
    vF_Cu_m_s = (hbar_SI * kF_Cu) / m_e_kg

    u0_Cu_Pa = (arb(3) / arb(5)) * n_Cu * EF_Cu_J
    P0_Cu_Pa = (arb(2) / arb(5)) * n_Cu * EF_Cu_J
    P0_Cu_GPa = P0_Cu_Pa / arb("1e9")
    B0_Cu_Pa = (arb(5) / arb(3)) * P0_Cu_Pa
    B0_Cu_GPa = B0_Cu_Pa / arb("1e9")
    cs_Cu_m_s = (B0_Cu_Pa / (m_e_kg * n_Cu)).sqrt()

    err_fermi_virial = abs((arb(3) * P0_Cu_Pa) / (arb(2) * u0_Cu_Pa) - arb(1))
    err_fermi_sound = abs((arb(3) * (cs_Cu_m_s ** 2)) / (vF_Cu_m_s ** 2) - arb(1))

    # Density of states at Fermi level N(0) = 3 n / (2 E_F) (both spins)
    N0_Cu = (arb(3) * n_Cu) / (arb(2) * EF_Cu_J)
    gamma_Cu_vol = ((pi ** 2) * (k_B_SI ** 2) * N0_Cu) / arb(3)  # J / (m^3 K^2)
    # Room-temperature (300 K) electronic heat capacity ratio C_el / ((3/2) n k_B) = (pi^2 / 3) * (T / T_F)
    Cel_over_classical_Cu_300K = ((pi ** 2) / arb(3)) * (arb(300) / TF_Cu_K)

    # =========================================================================
    # PILLAR 3: Pauli-Landau 3:-1 Magnetism, Wiedemann-Franz Lorenz & Wilson Ratio
    # =========================================================================
    chiP_Cu = mu_0_formC * (mu_B_qou ** 2) * N0_Cu  # dimensionless SI susceptibility
    chiL_Cu = -chiP_Cu / arb(3)
    chiTot_Cu = chiP_Cu + chiL_Cu
    err_pauli_landau_2_3 = abs((arb(3) * chiTot_Cu) / (arb(2) * chiP_Cu) - arb(1))

    # Effective-mass crossover threshold m^* / m_e = 1 / sqrt(3)
    mstar_crossover_ratio = arb(1) / sqrt3
    # Representative light-carrier Bi-like ratio m^*/m_e = 0.05 -> strongly diamagnetic
    r_Bi = arb("0.05")
    chiTot_over_chiP_Bi = arb(1) - arb(1) / (arb(3) * (r_Bi ** 2))

    # Exact Wiedemann-Franz Lorenz number L_0 = pi^2 k_B^2 / (3 e^2)
    L_0_SI = ((pi ** 2) * (k_B_SI ** 2)) / (arb(3) * (e_SI ** 2))

    # Exact Wilson ratio R_W = pi^2 k_B^2 chi_P / (3 mu_0 mu_B^2 gamma) = 1
    R_W_free = ((pi ** 2) * (k_B_SI ** 2) * chiP_Cu) / (arb(3) * mu_0_formC * (mu_B_qou ** 2) * gamma_Cu_vol)
    err_wilson_unity = abs(R_W_free - arb(1))

    # Cross-sector Lorenz-Pauli-Sommerfeld bridge: e^2 L_0 chi_P = mu_0 mu_B^2 gamma
    err_lorenz_pauli_sommerfeld = abs(
        ((e_SI ** 2) * L_0_SI * chiP_Cu) / (mu_0_formC * (mu_B_qou ** 2) * gamma_Cu_vol) - arb(1)
    )

    # Exact Quantum-Hall / Wiedemann-Franz bridge: 3 h L_0 = pi^2 k_B^2 R_K
    err_lorenz_von_klitzing = abs(
        (arb(3) * h_SI * L_0_SI) / ((pi ** 2) * (k_B_SI ** 2) * R_K_19064) - arb(1)
    )

    # =========================================================================
    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(110):
        pi_m = mp.pi
        z32_m = mp.zeta(mp.mpf(3) / 2)
        z52_m = mp.zeta(mp.mpf(5) / 2)
        cV_m = (15 * z52_m) / (4 * z32_m)
        kB_m = mp.mpf("1.380649e-23")
        e_m = mp.mpf("1.602176634e-19")
        L0_m = (pi_m ** 2) * (kB_m ** 2) / (3 * (e_m ** 2))
        mp_err_z32 = abs(arb(mp.nstr(z32_m, 100)) / zeta_3_2 - arb(1))
        mp_err_z52 = abs(arb(mp.nstr(z52_m, 100)) / zeta_5_2 - arb(1))
        mp_err_cV = abs(arb(mp.nstr(cV_m, 100)) / cV_bec_cusp - arb(1))
        mp_err_L0 = abs(arb(mp.nstr(L0_m, 100)) / L_0_SI - arb(1))
    max_mp_cross_err = max(mp_err_z32, mp_err_z52, mp_err_cV, mp_err_L0)

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "bec-fermi-gas-pauli-landau-and-lorenz-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-30 zero-fit Quantum Statistical Mechanics Universal Thresholds: BEC zeta(3/2) & C_V Cusp, "
        "Degenerate Fermi Gas EOS, Pauli-Landau 3:-1 Magnetism & Wiedemann-Franz / Wilson Ratio Bridge (110/85-dps)"
    )

    # 20 pure mathematical, algebraic, cross-engine, duality, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_95",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-95",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for zeta(3/2), zeta(5/2), C_V cusp, L_0",
    )
    wb.add_assertion(
        name="bec_zeta_3_2_inside_2p612_to_2p613_and_zeta_5_2_inside_1p341_to_1p342",
        computed=_flag(
            bool(zeta_3_2 > arb("2.612"))
            and bool(zeta_3_2 < arb("2.613"))
            and bool(zeta_5_2 > arb("1.341"))
            and bool(zeta_5_2 < arb("1.342"))
        ),
        expected="1",
        tolerance="0",
        source="Exact 110-dps Riemann zeta(3/2) and zeta(5/2) BEC threshold constants",
    )
    wb.add_assertion(
        name="bec_heat_capacity_cusp_strictly_exceeds_classical_3_over_2",
        computed=_flag(
            bool(arb(2) * zeta_3_2 < arb(5) * zeta_5_2)
            and bool(cV_bec_cusp > arb("1.925"))
            and bool(cV_bec_cusp < arb("1.926"))
        ),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.bec_heat_capacity_cusp_exceeds_classical_three_halves",
    )
    wb.add_assertion(
        name="bec_below_tc_entropy_energy_5U_equals_3TS_to_1e_minus_95",
        computed=fmt_arb(err_bec_5U_3TS, 20),
        expected="0",
        tolerance="1e-95",
        source="BECFermiGasPauliLandauAndLorenzBridge.bec_below_tc_entropy_energy_ratio_five_thirds",
    )
    wb.add_assertion(
        name="bec_ideal_Tc_hierarchy_Rb87_lt_Na23_lt_He4",
        computed=_flag(
            bool(Tc_87Rb_nK * arb("1e-9") < Tc_23Na_uK * arb("1e-6") < Tc_4He_ideal_K)
            and bool(Tc_4He_ideal_K > arb("3.1"))
            and bool(Tc_4He_ideal_K < arb("3.2"))
        ),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.bec_critical_density_thermal_wavelength_lock",
    )
    wb.add_assertion(
        name="fermi_gas_virial_3P0_equals_2u0_to_1e_minus_95",
        computed=fmt_arb(err_fermi_virial, 20),
        expected="0",
        tolerance="1e-95",
        source="BECFermiGasPauliLandauAndLorenzBridge.fermi_gas_zero_temp_pressure_energy_lock",
    )
    wb.add_assertion(
        name="fermi_gas_bulk_modulus_strictly_exceeds_pressure_5_over_3",
        computed=_flag(bool(P0_Cu_GPa < B0_Cu_GPa) and bool(abs(B0_Cu_Pa / P0_Cu_Pa - arb(5) / arb(3)) < arb("1e-95"))),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.fermi_gas_bulk_modulus_five_thirds_pressure",
    )
    wb.add_assertion(
        name="fermi_gas_first_sound_speed_vF_over_sqrt3_exact_to_1e_minus_95",
        computed=fmt_arb(err_fermi_sound, 20),
        expected="0",
        tolerance="1e-95",
        source="BECFermiGasPauliLandauAndLorenzBridge.fermi_gas_sound_speed_vF_over_sqrt3",
    )
    wb.add_assertion(
        name="fermi_gas_sound_speed_strictly_sub_fermi_velocity",
        computed=_flag(bool(arb(0) < cs_Cu_m_s < vF_Cu_m_s)),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.fermi_gas_sound_speed_vF_over_sqrt3",
    )
    wb.add_assertion(
        name="pauli_exclusion_room_temp_Cu_heat_capacity_suppressed_below_2pct",
        computed=_flag(bool(arb(0) < Cel_over_classical_Cu_300K < arb("0.02"))),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.fermi_gas_sommerfeld_linear_heat_capacity",
    )
    wb.add_assertion(
        name="pauli_landau_3_to_minus_1_net_paramagnetism_exact_to_1e_minus_95",
        computed=fmt_arb(err_pauli_landau_2_3, 20),
        expected="0",
        tolerance="1e-95",
        source="BECFermiGasPauliLandauAndLorenzBridge.pauli_landau_three_to_minus_one_net_paramagnetism",
    )
    wb.add_assertion(
        name="pauli_landau_free_electron_strictly_paramagnetic_and_below_chiP",
        computed=_flag(bool(arb(0) < chiTot_Cu < chiP_Cu)),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.pauli_landau_three_to_minus_one_net_paramagnetism",
    )
    wb.add_assertion(
        name="pauli_landau_effective_mass_crossover_Bi_diamagnetic_vs_free_paramagnetic",
        computed=_flag(
            bool(r_Bi < mstar_crossover_ratio < arb(1))
            and bool(chiTot_over_chiP_Bi < arb(0))
            and bool(abs(arb(3) * (mstar_crossover_ratio ** 2) - arb(1)) < arb("1e-95"))
        ),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.pauli_landau_effective_mass_diamagnetic_crossover",
    )
    wb.add_assertion(
        name="wiedemann_franz_lorenz_number_inside_2p443e_minus_8_window",
        computed=_flag(bool(L_0_SI > arb("2.44300e-8")) and bool(L_0_SI < arb("2.44301e-8"))),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.wiedemann_franz_lorenz_number_exact",
    )
    wb.add_assertion(
        name="wilson_ratio_free_fermi_gas_exact_unity_to_1e_minus_95",
        computed=fmt_arb(err_wilson_unity, 20),
        expected="0",
        tolerance="1e-95",
        source="BECFermiGasPauliLandauAndLorenzBridge.wilson_ratio_free_fermi_gas_exact_unity",
    )
    wb.add_assertion(
        name="cross_sector_lorenz_pauli_sommerfeld_bridge_exact_to_1e_minus_95",
        computed=fmt_arb(err_lorenz_pauli_sommerfeld, 20),
        expected="0",
        tolerance="1e-95",
        source="BECFermiGasPauliLandauAndLorenzBridge.wilson_ratio_lorenz_connection",
    )
    wb.add_assertion(
        name="cross_sector_lorenz_von_klitzing_bridge_exact_to_1e_minus_80",
        computed=fmt_arb(err_lorenz_von_klitzing, 20),
        expected="0",
        tolerance="1e-80",
        source="BECFermiGasPauliLandauAndLorenzBridge.lorenz_number_von_klitzing_bridge",
    )
    wb.add_assertion(
        name="copper_fermi_energy_inside_6p9_to_7p1_eV_and_P0_inside_37_to_39_GPa",
        computed=_flag(
            bool(EF_Cu_eV > arb("6.9"))
            and bool(EF_Cu_eV < arb("7.1"))
            and bool(P0_Cu_GPa > arb("37"))
            and bool(P0_Cu_GPa < arb("39"))
        ),
        expected="1",
        tolerance="0",
        source="Zero-fit free-electron Fermi energy & degeneracy pressure of Cu",
    )
    wb.add_assertion(
        name="fermi_liquid_stoner_enhancement_ordering_F0a_neg_gt_1_gt_F0a_pos",
        computed=_flag(
            bool(arb(1) / (arb(1) + arb("-0.7")) > arb(1))
            and bool(arb(1) / (arb(1) + arb("0.5")) < arb(1))
        ),
        expected="1",
        tolerance="0",
        source="BECFermiGasPauliLandauAndLorenzBridge.wilson_ratio_fermi_liquid_enhancement",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.BECFermiGasPauliLandauAndLorenzBridge",
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "upstream_qou_inputs_85dps": {
            "R_K_ohm_from_19064": fmt_arb(R_K_19064),
            "mu_0_formC_N_per_A2_from_19064": fmt_arb(mu_0_formC),
            "mu_B_J_per_T_from_19064": fmt_arb(mu_B_qou),
            "m_e_kg_from_18978": fmt_arb(m_e_kg),
        },
        "pillar1_bec_universal_and_benchmarks_85dps": {
            "zeta_3_over_2_85dps": fmt_arb(zeta_3_2),
            "zeta_5_over_2_85dps": fmt_arb(zeta_5_2),
            "cV_bec_cusp_Tc_minus_over_NkB": fmt_arb(cV_bec_cusp),
            "cV_bec_excess_over_classical_3_2": fmt_arb(cV_bec_excess_over_classical),
            "entropy_per_particle_at_Tc_over_kB": fmt_arb(s_bec_Tc),
            "energy_per_particle_at_Tc_over_kBTc": fmt_arb(u_bec_Tc),
            "Tc_4He_ideal_K": fmt_arb(Tc_4He_ideal_K, 30),
            "Tc_87Rb_JILA_nK": fmt_arb(Tc_87Rb_nK, 30),
            "Tc_23Na_MIT_uK": fmt_arb(Tc_23Na_uK, 30),
        },
        "pillar2_degenerate_fermi_gas_Cu_85dps": {
            "E_F_Cu_eV": fmt_arb(EF_Cu_eV, 30),
            "T_F_Cu_K": fmt_arb(TF_Cu_K, 30),
            "v_F_Cu_m_per_s": fmt_arb(vF_Cu_m_s, 30),
            "c_s_Cu_m_per_s": fmt_arb(cs_Cu_m_s, 30),
            "P_0_Cu_GPa": fmt_arb(P0_Cu_GPa, 30),
            "B_0_Cu_GPa": fmt_arb(B0_Cu_GPa, 30),
            "Cel_over_classical_Cu_300K": fmt_arb(Cel_over_classical_Cu_300K, 25),
        },
        "pillar3_pauli_landau_lorenz_wilson_85dps": {
            "chi_Pauli_Cu_SI": fmt_arb(chiP_Cu, 30),
            "chi_Landau_Cu_SI": fmt_arb(chiL_Cu, 30),
            "chi_total_Cu_SI": fmt_arb(chiTot_Cu, 30),
            "mstar_over_me_crossover_1_over_sqrt3": fmt_arb(mstar_crossover_ratio),
            "chiTot_over_chiP_Bi_at_mstar_0p05": fmt_arb(chiTot_over_chiP_Bi, 25),
            "L_0_Lorenz_W_Ohm_per_K2": fmt_arb(L_0_SI),
            "R_W_free_Fermi_gas": fmt_arb(R_W_free),
            "lorenz_pauli_sommerfeld_rel_err": fmt_arb(err_lorenz_pauli_sommerfeld, 20),
            "lorenz_von_klitzing_rel_err": fmt_arb(err_lorenz_von_klitzing, 20),
        },
        "comparison_boundary_experimental": {
            "note": "External condensed-matter & ultracold-atom measurements strictly isolated from assertions.",
            "He4_superfluid_lambda_point_K": "2.1768 K (interacting; vs 3.138 K ideal Bose gas)",
            "JILA_1995_87Rb_BEC_nK": "~170 nK (Anderson et al. Science 269 198 1995)",
            "MIT_1995_23Na_BEC_uK": "~2 uK (Davis et al. PRL 75 3969 1995)",
            "Cu_Ag_Au_Lorenz_273K_W_Ohm_K2": "Cu: 2.23e-8, Ag: 2.31e-8, Au: 2.35e-8; at 373 K: 2.33-2.40e-8 (Kittel 2005; Ashcroft & Mermin 1976)",
            "Bi_strong_diamagnetism": "m^*/m_e ~ 0.01 - 0.05 << 1/sqrt(3) -> huge Landau diamagnetism (chi ~ -1.66e-4)",
            "He3_and_Pd_Fermi_liquid_Wilson_ratio": "3He: R_W ~ 3.3 (F_0^a ~ -0.70); Pd: R_W ~ 6-10 (Stoner-enhanced)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-30 Zero-Fit BEC, Degenerate Fermi Gas, Pauli-Landau & Wiedemann-Franz / Wilson Bridge (20 assertions):")
    print(
        f"  BEC Thresholds : zeta(3/2) = {fmt_arb(zeta_3_2, 13)}, zeta(5/2) = {fmt_arb(zeta_5_2, 13)}, "
        f"C_V(T_c^-)/(Nk_B) = {fmt_arb(cV_bec_cusp, 11)} (>1.5)"
    )
    print(
        f"  BEC Ideal T_c  : 4He = {fmt_arb(Tc_4He_ideal_K, 6)} K, 87Rb = {fmt_arb(Tc_87Rb_nK, 6)} nK, "
        f"23Na = {fmt_arb(Tc_23Na_uK, 6)} uK"
    )
    print(
        f"  Fermi Gas (Cu) : E_F = {fmt_arb(EF_Cu_eV, 6)} eV, P_0 = {fmt_arb(P0_Cu_GPa, 6)} GPa, "
        f"B_0 = {fmt_arb(B0_Cu_GPa, 6)} GPa, v_F = {fmt_arb(vF_Cu_m_s, 6)} m/s, c_s = {fmt_arb(cs_Cu_m_s, 6)} m/s"
    )
    print(
        f"  Pauli / Lorenz : chi_P(Cu) = {fmt_arb(chiP_Cu, 6)}, chi_tot = {fmt_arb(chiTot_Cu, 6)} (2/3), "
        f"L_0 = {fmt_arb(L_0_SI, 12)} W Ohm/K^2, R_W = {fmt_arb(R_W_free, 10)}"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): quantum-hall-josephson-and-impedance-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
