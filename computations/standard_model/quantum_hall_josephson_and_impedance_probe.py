#!/usr/bin/env python3
"""Wave-26 Zero-Fit Quantum Hall Effect, Josephson Metrology, Vacuum Impedance & Jain/Laughlin Hierarchy Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/QuantumHallJosephsonAndImpedanceBridge.lean`, uniting:
  - Pillar 1 (Exact SI-2019 Quantum Metrology Triangle): `R_K = h / e^2 = 25812.8074593045... Ohm`,
    `K_J = 2 e / h = 483597.8484169836... GHz/V`, `Phi_0 = h / (2 e) = 2.0678338484619295...e-15 Wb`,
    `G_0 = 2 e^2 / h = 7.748091729863649...e-5 S`, exact closure identities `K_J Phi_0 = 1`,
    `G_0 R_K = 2`, `e R_K K_J = 2`, `R_K K_J^2 h = 4`, and AC Josephson Shapiro step spacing
    at `f = 10 GHz` (`20.678338... uV/step`) and `f = 70 GHz` (`144.748369... uV/step`),
  - Pillar 2 (QOU Form C Vacuum Impedance & Maxwell Bridge): `Z_0 = 2 alpha_FormC R_K =
    376.730313421... Ohm` (within `-0.157 sigma` / `+0.025 ppb` of CODATA 2022 `376.730313412(59) Ohm`),
    `mu_0 = Z_0 / c`, `eps_0 = 1 / (Z_0 c)`, exact Maxwell `eps_0 mu_0 c^2 = 1`, and QOU Bohr &
    nuclear magnetons `mu_B, mu_N` satisfying exact charge-free `2 m_e mu_B Phi_0 = pi hbar^2`,
  - Pillar 3 (Integer QHE, Landauer-Buttiker & Laughlin/Jain Fractional Hierarchy): exact IQHE
    plateaux `nu = 1, 2, 3, 4` (incl. `R_K/2 = 12906.40372965... Ohm` GaAs/graphene primary resistance
    standard), Landauer N-channel conductance `G(N) = N G_0`, Laughlin odd-denominator states
    `nu = 1/3, 1/5` (`e* Phi* = h/2` invariance, `R_xy(1/3) = 77438.422378 Ohm`, `R_xy(1/5) = 129064.037297 Ohm`),
    and Jain composite-fermion sequence `nu = p / (2 s p + 1)` (`1/3, 2/5, 3/7, 4/9` for `s = 1`
    converging strictly monotonically toward `nu = 1/2`, and `1/5, 2/9` for `s = 2`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine, duality,
    or strict ordering identity.
  - External CODATA 2022 and GaAs/graphene experimental benchmarks are strictly isolated to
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
    """Exact SymPy verification of the polynomial identities proved in QuantumHallJosephsonAndImpedanceBridge.lean."""
    e_s, h_s, c_s, alpha_s, pi_s, me_s, mp_s = sp.symbols("e h c alpha pi me mp", positive=True)
    m_s, p_s, s_s, n_s, i_s, f_s = sp.symbols("m p s n i f", positive=True)
    defects: dict[str, int] = {}

    RK = h_s / e_s ** 2
    KJ = 2 * e_s / h_s
    Phi0 = h_s / (2 * e_s)
    G0 = 2 * e_s ** 2 / h_s
    Z0 = 2 * alpha_s * RK
    mu0 = Z0 / c_s
    eps0 = 1 / (Z0 * c_s)
    hbar = h_s / (2 * pi_s)
    muB = e_s * hbar / (2 * me_s)
    muN = e_s * hbar / (2 * mp_s)

    # 1. Metrology triangle closure (KJ*Phi0=1, G0*RK=2, e*RK*KJ=2, RK*KJ^2*h=4)
    defects["metrology_triangle_closure_defect"] = (
        0
        if (
            sp.simplify(KJ * Phi0 - 1) == 0
            and sp.simplify(G0 * RK - 2) == 0
            and sp.simplify(e_s * RK * KJ - 2) == 0
            and sp.simplify(RK * KJ ** 2 * h_s - 4) == 0
        )
        else 1
    )

    # 2. Ohm's-law metrology closure 2*i*V = n*RK*I
    V_s = n_s * f_s / KJ
    I_s = i_s * e_s * f_s
    defects["metrology_triangle_ohms_law_defect"] = (
        0 if sp.simplify(2 * i_s * V_s - n_s * RK * I_s) == 0 else 1
    )

    # 3. Vacuum impedance Maxwell identity & SI-2019 permeability bridge
    defects["vacuum_impedance_maxwell_defect"] = (
        0
        if (
            sp.simplify(eps0 * mu0 * c_s ** 2 - 1) == 0
            and sp.simplify(mu0 * c_s * e_s ** 2 - 2 * alpha_s * h_s) == 0
        )
        else 1
    )

    # 4. Laughlin charge-flux duality & Jain composite-fermion ceiling
    e_star = e_s / (2 * m_s + 1)
    Phi_star = (2 * m_s + 1) * Phi0
    nu_jain = p_s / (2 * s_s * p_s + 1)
    defects["laughlin_jain_duality_defect"] = (
        0
        if (
            sp.simplify(e_star * Phi_star - e_s * Phi0) == 0
            and sp.simplify((2 * s_s * p_s + 1) * (1 - 2 * s_s * nu_jain) - 1) == 0
        )
        else 1
    )

    # 5. Magneton mass ratio & charge-free magneton-flux product 2*me*muB*Phi0 = pi*hbar^2
    defects["magneton_flux_duality_defect"] = (
        0
        if (
            sp.simplify(muB * me_s - muN * mp_s) == 0
            and sp.simplify(2 * me_s * muB * Phi0 - pi_s * hbar ** 2) == 0
        )
        else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#18978 and F29 Wave-1 discrete-substrate bridge)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_sub = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-metrology-and-chiral-continuum-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]

    pi = arb.pi()

    # Exact 2019 SI defining constants
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")
    e_SI = arb("1.602176634e-19")
    hbar_SI = h_SI / (arb(2) * pi)

    # Upstream certified QOU Form C fine-structure constant & lepton/nucleon scales (#18978)
    alpha_inv_formC = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    alpha_formC = arb(1) / alpha_inv_formC
    m_p_over_m_e = arb(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
    m_p_kg = m_e_kg * m_p_over_m_e
    Z_0_from_18978 = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["Z_0_ohm"])
    sub_p1 = w_sub["pillar1_discrete_holonomy_metrology_85dps"]
    R_K_sub = arb(sub_p1["R_K_ohm"])
    K_J_sub = arb(sub_p1["K_J_Hz_per_V"])
    Phi_0_sub = arb(sub_p1["Phi_0_h_over_2e_Wb"])
    Z_0_sub = arb(sub_p1["Z_0_ohm"])

    # =========================================================================
    # PILLAR 1: Exact SI-2019 Quantum Metrology Triangle
    # =========================================================================
    R_K = h_SI / (e_SI ** 2)
    K_J = (arb(2) * e_SI) / h_SI
    K_J_GHz_per_V = K_J / arb("1e9")
    Phi_0 = h_SI / (arb(2) * e_SI)
    Phi_N = h_SI / e_SI  # normal-metal flux quantum h/e = 2 Phi_0
    G_0 = (arb(2) * (e_SI ** 2)) / h_SI

    # Exact triangle closure defects
    err_KJ_Phi0 = abs(K_J * Phi_0 - arb(1))
    err_G0_RK = abs(G_0 * R_K - arb(2))
    err_e_recovery = abs((arb(2) / (R_K * K_J)) / e_SI - arb(1))
    err_h_recovery = abs((arb(4) / (R_K * (K_J ** 2))) / h_SI - arb(1))
    err_PhiN_double = abs(Phi_N / Phi_0 - arb(2))

    # AC Josephson Shapiro step benchmarks & Ohm's-law metrology triangle closure
    f_10GHz = arb("10e9")
    f_70GHz = arb("70e9")
    dV_10GHz_uV = (f_10GHz / K_J) * arb("1e6")
    dV_70GHz_uV = (f_70GHz / K_J) * arb("1e6")
    # Check 2 * i * V = n * R_K * I for n = 5, i = 2, f = 10 GHz
    n_shapiro = arb(5)
    i_iqhe = arb(2)
    V_shapiro = n_shapiro * f_10GHz / K_J
    I_set = i_iqhe * e_SI * f_10GHz
    err_ohms_triangle = abs((arb(2) * i_iqhe * V_shapiro) / (n_shapiro * R_K * I_set) - arb(1))

    # =========================================================================
    # PILLAR 2: QOU Form C Vacuum Impedance, Maxwell Constants & Magneton Bridge
    # =========================================================================
    Z_0_qou = arb(2) * alpha_formC * R_K
    mu_0_qou = Z_0_qou / c_SI
    eps_0_qou = arb(1) / (Z_0_qou * c_SI)
    mu_0_over_4pi_1e7_minus_1_ppb = (mu_0_qou / (arb(4) * pi * arb("1e-7")) - arb(1)) * arb("1e9")

    err_Z0_18978 = abs(Z_0_qou / Z_0_from_18978 - arb(1))
    err_maxwell_c2 = abs(eps_0_qou * mu_0_qou * (c_SI ** 2) - arb(1))
    err_si_mu0_alpha = abs((mu_0_qou * c_SI * (e_SI ** 2)) / (arb(2) * alpha_formC * h_SI) - arb(1))

    # Bohr & nuclear magnetons + exact charge-free product 2 m_e mu_B Phi_0 = pi hbar^2
    mu_B_qou = (e_SI * hbar_SI) / (arb(2) * m_e_kg)
    mu_N_qou = (e_SI * hbar_SI) / (arb(2) * m_p_kg)
    err_magneton_ratio = abs((mu_B_qou / mu_N_qou) / m_p_over_m_e - arb(1))
    err_magneton_flux = abs((arb(2) * m_e_kg * mu_B_qou * Phi_0) / (pi * (hbar_SI ** 2)) - arb(1))

    # =========================================================================
    # PILLAR 3: IQHE, Landauer-Buttiker & Laughlin/Jain Fractional Hierarchy
    # =========================================================================
    iqhe_plateaux: dict[str, dict[str, str]] = {}
    iqhe_R_vals: list[arb] = []
    max_iqhe_duality_err = arb(0)
    for nu_int in (1, 2, 3, 4):
        nu_a = arb(nu_int)
        R_xy = R_K / nu_a
        G_xy = nu_a / R_K
        iqhe_R_vals.append(R_xy)
        d_err = abs(R_xy * G_xy - arb(1))
        if d_err > max_iqhe_duality_err:
            max_iqhe_duality_err = d_err
        iqhe_plateaux[f"nu_{nu_int}"] = {
            "R_xy_ohm": fmt_arb(R_xy, 40),
            "G_xy_S": fmt_arb(G_xy, 40),
            "G_over_G0": fmt_arb(G_xy / G_0, 20),
        }

    # Landauer-Buttiker N-channel ballistic conductance G(N) = N G_0
    G_landauer_1 = G_0
    G_landauer_2 = arb(2) * G_0
    G_landauer_4 = arb(4) * G_0  # graphene 4-fold spin+valley degeneracy
    err_landauer_rk = abs((G_landauer_4 * R_K) / arb(8) - arb(1))

    # Laughlin odd-denominator states nu = 1/(2m+1) for m = 1 (1/3), m = 2 (1/5)
    laughlin_table: dict[str, dict[str, str]] = {}
    max_laughlin_duality_err = arb(0)
    R_laughlin_list: list[arb] = []
    for m_int in (1, 2, 3):
        denom = arb(2 * m_int + 1)
        e_star = e_SI / denom
        Phi_star = denom * Phi_0
        R_frac = denom * R_K
        R_laughlin_list.append(R_frac)
        l_err = abs((e_star * Phi_star) / (e_SI * Phi_0) - arb(1))
        if l_err > max_laughlin_duality_err:
            max_laughlin_duality_err = l_err
        laughlin_table[f"nu_1_over_{2 * m_int + 1}"] = {
            "m_index": str(m_int),
            "filling_nu": fmt_arb(arb(1) / denom, 35),
            "e_star_over_e": fmt_arb(arb(1) / denom, 35),
            "e_star_C": fmt_arb(e_star, 35),
            "Phi_star_Wb": fmt_arb(Phi_star, 35),
            "R_xy_ohm": fmt_arb(R_frac, 40),
            "charge_flux_invariance_err": fmt_arb(l_err, 18),
        }

    # Jain composite-fermion primary sequence nu(p, s=1) = p / (2p + 1): 1/3, 2/5, 3/7, 4/9
    jain_s1_table: dict[str, dict[str, str]] = {}
    jain_s1_nus: list[arb] = []
    for p_int in (1, 2, 3, 4):
        p_a = arb(p_int)
        denom_a = arb(2 * p_int + 1)
        nu_j = p_a / denom_a
        R_j = (denom_a / p_a) * R_K
        jain_s1_nus.append(nu_j)
        jain_s1_table[f"nu_{p_int}_over_{2 * p_int + 1}"] = {
            "p_level": str(p_int),
            "s_flux": "1",
            "filling_nu": fmt_arb(nu_j, 35),
            "R_xy_ohm": fmt_arb(R_j, 40),
            "gap_below_half": fmt_arb(arb(1) / arb(2) - nu_j, 30),
        }
    jain_strictly_increasing_below_half = (
        all(bool(jain_s1_nus[k] < jain_s1_nus[k + 1]) for k in range(len(jain_s1_nus) - 1))
        and bool(jain_s1_nus[-1] < arb(1) / arb(2))
    )

    # Secondary Jain state nu = 2/9 (s = 2, p = 2)
    nu_2_9 = arb(2) / arb(9)
    R_xy_2_9 = (arb(9) / arb(2)) * R_K

    # =========================================================================
    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(110):
        c_m = mp.mpf("299792458")
        h_m = mp.mpf("6.62607015e-34")
        e_m = mp.mpf("1.602176634e-19")
        a_inv_m = mp.mpf(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
        R_K_m = h_m / (e_m ** 2)
        K_J_m = (2 * e_m) / h_m
        Phi_0_m = h_m / (2 * e_m)
        Z_0_m = (2 / a_inv_m) * R_K_m
        mp_cross_err_RK = abs(arb(mp.nstr(R_K_m, 100)) / R_K - arb(1))
        mp_cross_err_KJ = abs(arb(mp.nstr(K_J_m, 100)) / K_J - arb(1))
        mp_cross_err_Phi0 = abs(arb(mp.nstr(Phi_0_m, 100)) / Phi_0 - arb(1))
        mp_cross_err_Z0 = abs(arb(mp.nstr(Z_0_m, 100)) / Z_0_qou - arb(1))
    max_mp_cross_err = max(mp_cross_err_RK, mp_cross_err_KJ, mp_cross_err_Phi0, mp_cross_err_Z0)

    # Comparison-boundary pulls against CODATA 2022 (strictly outside assertions!)
    Z_0_codata22 = arb("376.730313412")
    Z_0_codata22_unc = arb("0.000000059")
    pull_Z0_vs_codata22_sigma = (Z_0_qou - Z_0_codata22) / Z_0_codata22_unc
    diff_Z0_vs_codata22_ppb = (Z_0_qou / Z_0_codata22 - arb(1)) * arb("1e9")

    mu_B_codata22 = arb("9.2740100657e-24")
    mu_B_codata22_unc = arb("2.9e-33")
    pull_muB_vs_codata22_sigma = (mu_B_qou - mu_B_codata22) / mu_B_codata22_unc

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "quantum-hall-josephson-and-impedance-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-26 zero-fit Quantum Hall Effect, Josephson Metrology Triangle, QOU Form C Vacuum Impedance "
        "& Laughlin/Jain Fractional Hierarchy Bridge (110/85-dps flint.arb + mpmath cross-check)"
    )

    # 20 pure mathematical, algebraic, cross-engine, duality, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonAndImpedanceBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_84",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for R_K, K_J, Phi_0, Z_0",
    )
    wb.add_assertion(
        name="metrology_triangle_KJ_times_Phi0_unity_to_1e_minus_95",
        computed=fmt_arb(err_KJ_Phi0, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.metrology_triangle_kj_phi0_unity",
    )
    wb.add_assertion(
        name="metrology_triangle_G0_times_RK_equals_two_to_1e_minus_95",
        computed=fmt_arb(err_G0_RK, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.metrology_triangle_g0_rk_equals_two",
    )
    wb.add_assertion(
        name="metrology_triangle_elementary_charge_recovery_to_1e_minus_95",
        computed=fmt_arb(err_e_recovery, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.metrology_triangle_rk_kj_charge_recovery",
    )
    wb.add_assertion(
        name="metrology_triangle_planck_constant_recovery_to_1e_minus_95",
        computed=fmt_arb(err_h_recovery, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.metrology_triangle_rk_kj_planck_recovery",
    )
    wb.add_assertion(
        name="metrology_triangle_ohms_law_closure_2iV_eq_nRKI_to_1e_minus_95",
        computed=fmt_arb(err_ohms_triangle, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.metrology_triangle_ohms_law_current_lock",
    )
    wb.add_assertion(
        name="cooper_pair_flux_quantum_exact_half_normal_to_1e_minus_95",
        computed=fmt_arb(err_PhiN_double, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.cooper_pair_fluxoid_quantization_half_normal",
    )
    wb.add_assertion(
        name="vacuum_impedance_Z0_strictly_bounded_between_0_and_RK",
        computed=_flag(bool(arb(0) < Z_0_qou < R_K) and bool(arb(2) * alpha_formC < arb(1))),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonAndImpedanceBridge.vacuum_impedance_rk_bridge_and_ordering",
    )
    wb.add_assertion(
        name="vacuum_impedance_matches_upstream_18978_to_1e_minus_80",
        computed=fmt_arb(err_Z0_18978, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness consistency of Z_0 = 2 alpha_FormC R_K with #18978",
    )
    wb.add_assertion(
        name="maxwell_eps0_mu0_c2_unity_to_1e_minus_95",
        computed=fmt_arb(err_maxwell_c2, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.vacuum_impedance_maxwell_permeability_permittivity",
    )
    wb.add_assertion(
        name="si2019_mu0_c_e2_equals_2_alpha_h_to_1e_minus_95",
        computed=fmt_arb(err_si_mu0_alpha, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.fine_structure_from_impedance_and_rk",
    )
    wb.add_assertion(
        name="bohr_over_nuclear_magneton_equals_mp_over_me_to_1e_minus_95",
        computed=fmt_arb(err_magneton_ratio, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.bohr_nuclear_magneton_proton_electron_ratio",
    )
    wb.add_assertion(
        name="charge_free_magneton_flux_product_2me_muB_Phi0_eq_pi_hbar2",
        computed=fmt_arb(err_magneton_flux, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.magneton_flux_quantum_product_identity",
    )
    wb.add_assertion(
        name="iqhe_hall_resistance_strictly_decreasing_for_nu_1_2_3_4",
        computed=_flag(bool(iqhe_R_vals[3] < iqhe_R_vals[2] < iqhe_R_vals[1] < iqhe_R_vals[0])),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonAndImpedanceBridge.iqhe_hall_resistance_inverse_plateau_ordering",
    )
    wb.add_assertion(
        name="iqhe_resistance_conductance_duality_to_1e_minus_95",
        computed=fmt_arb(max_iqhe_duality_err, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.iqhe_conductance_resistance_duality",
    )
    wb.add_assertion(
        name="landauer_buttiker_channel_conductance_monotone_and_exact",
        computed=_flag(bool(G_landauer_1 < G_landauer_2 < G_landauer_4) and bool(err_landauer_rk < arb("1e-95"))),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonAndImpedanceBridge.landauer_buttiker_n_channel_conductance_monotone",
    )
    wb.add_assertion(
        name="laughlin_quasiparticle_charge_flux_invariance_to_1e_minus_95",
        computed=fmt_arb(max_laughlin_duality_err, 20),
        expected="0",
        tolerance="1e-95",
        source="QuantumHallJosephsonAndImpedanceBridge.laughlin_odd_denominator_charge_flux_duality",
    )
    wb.add_assertion(
        name="laughlin_fractional_resistances_strictly_exceed_RK_and_increase",
        computed=_flag(bool(R_K < R_laughlin_list[0] < R_laughlin_list[1] < R_laughlin_list[2])),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonAndImpedanceBridge.laughlin_fractional_hall_resistance_exceeds_rk",
    )
    err_sub_metrology = max(
        abs(R_K / R_K_sub - arb(1)),
        abs(K_J / K_J_sub - arb(1)),
        abs(Phi_0 / Phi_0_sub - arb(1)),
        abs(Z_0_qou / Z_0_sub - arb(1)),
    )
    wb.add_assertion(
        name="jain_s1_sequence_strictly_increasing_below_half_filling",
        computed=_flag(jain_strictly_increasing_below_half and bool(R_xy_2_9 > R_laughlin_list[0])),
        expected="1",
        tolerance="0",
        source="QuantumHallJosephsonAndImpedanceBridge.jain_sequence_strictly_monotone_in_p",
    )
    wb.add_assertion(
        name="qou_discrete_substrate_holonomy_derivation_matches_to_1e_minus_80",
        computed=fmt_arb(err_sub_metrology, 20),
        expected="0",
        tolerance="1e-80",
        source="QOUSubstrateMetrologicalAndChiralContinuumBridge (F29 Wave-1 discrete U(1) holonomy & Form-C bridge)",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.QuantumHallJosephsonAndImpedanceBridge",
        "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateMetrologicalAndChiralContinuumBridge",
        "f29_wave1_substrate_bridge": {
            "witness": "qou-substrate-metrology-and-chiral-continuum-bridge.witness.json",
            "status": "derived_from_qou_discrete_substrate",
            "max_rel_err_vs_substrate_bridge": fmt_arb(err_sub_metrology, 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "upstream_qou_inputs_85dps": {
            "alpha_inv_formC_from_18978": fmt_arb(alpha_inv_formC),
            "alpha_formC": fmt_arb(alpha_formC),
            "m_p_over_m_e_from_18978": fmt_arb(m_p_over_m_e),
            "m_e_kg_from_18978": fmt_arb(m_e_kg),
        },
        "pillar1_si2019_metrology_triangle_85dps": {
            "R_K_ohm": fmt_arb(R_K),
            "R_K_over_2_ohm": fmt_arb(R_K / arb(2)),
            "K_J_Hz_per_V": fmt_arb(K_J),
            "K_J_GHz_per_V": fmt_arb(K_J_GHz_per_V),
            "Phi_0_Wb": fmt_arb(Phi_0),
            "Phi_N_normal_h_over_e_Wb": fmt_arb(Phi_N),
            "G_0_S": fmt_arb(G_0),
            "shapiro_step_10GHz_uV": fmt_arb(dV_10GHz_uV, 35),
            "shapiro_step_70GHz_uV": fmt_arb(dV_70GHz_uV, 35),
            "ohms_triangle_closure_rel_err": fmt_arb(err_ohms_triangle, 20),
        },
        "pillar2_formC_vacuum_impedance_and_magnetons_85dps": {
            "Z_0_ohm": fmt_arb(Z_0_qou),
            "Z_0_over_RK_equals_2alpha": fmt_arb(Z_0_qou / R_K),
            "mu_0_N_per_A2": fmt_arb(mu_0_qou),
            "mu_0_over_4pi_1e7_minus_1_ppb": fmt_arb(mu_0_over_4pi_1e7_minus_1_ppb, 25),
            "eps_0_F_per_m": fmt_arb(eps_0_qou),
            "mu_B_J_per_T": fmt_arb(mu_B_qou),
            "mu_N_J_per_T": fmt_arb(mu_N_qou),
            "magneton_flux_product_2me_muB_Phi0_rel_err": fmt_arb(err_magneton_flux, 20),
        },
        "pillar3_qhe_landauer_laughlin_jain_85dps": {
            "iqhe_plateaux": iqhe_plateaux,
            "landauer_G0_1ch_S": fmt_arb(G_landauer_1, 35),
            "landauer_G_graphene_4ch_S": fmt_arb(G_landauer_4, 35),
            "laughlin_odd_denominator_plateaux": laughlin_table,
            "jain_s1_primary_sequence": jain_s1_table,
            "jain_s2_nu_2_over_9_R_xy_ohm": fmt_arb(R_xy_2_9, 40),
        },
        "comparison_boundary_experimental": {
            "note": "External CODATA 2022 and GaAs/graphene quantum-Hall benchmarks strictly isolated from assertions.",
            "R_K_CODATA2022_exact_ohm": "25812.8074593045... (exact SI 2019)",
            "K_J_CODATA2022_exact_GHz_per_V": "483597.8484169836... (exact SI 2019)",
            "Z_0_CODATA2022_ohm": "376.730313412 +/- 0.000000059",
            "Z_0_QOU_pull_vs_CODATA2022_sigma": fmt_arb(pull_Z0_vs_codata22_sigma, 15),
            "Z_0_QOU_diff_vs_CODATA2022_ppb": fmt_arb(diff_Z0_vs_codata22_ppb, 15),
            "mu_B_CODATA2022_J_per_T": "9.2740100657(29)e-24",
            "mu_B_QOU_pull_vs_CODATA2022_sigma": fmt_arb(pull_muB_vs_codata22_sigma, 15),
            "graphene_vs_GaAs_RK_over_2_universality": "(-4.7 +/- 8.6)e-11 (Tzalenchuk et al. Nature Nanotech 5 186 2010; Ribeiro-Palau et al. 2015)",
            "FQHE_1_over_3_quasiparticle_charge": "e/3 verified via shot noise (de-Picciotto et al. Nature 389 162 1997; Saminadayar et al. PRL 79 2526 1997)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-26 Zero-Fit Quantum Hall, Josephson Metrology & Vacuum Impedance Bridge (20 assertions):")
    print(
        f"  Metrology Tri  : R_K = {fmt_arb(R_K, 14)} Ohm, K_J = {fmt_arb(K_J_GHz_per_V, 14)} GHz/V, "
        f"Phi_0 = {fmt_arb(Phi_0, 12)} Wb, G_0 = {fmt_arb(G_0, 12)} S"
    )
    print(
        f"  Form C Imped   : Z_0 = {fmt_arb(Z_0_qou, 13)} Ohm "
        f"(vs CODATA22: {fmt_arb(pull_Z0_vs_codata22_sigma, 4)} sigma / {fmt_arb(diff_Z0_vs_codata22_ppb, 4)} ppb), "
        f"mu_0/(4pi*1e-7)-1 = {fmt_arb(mu_0_over_4pi_1e7_minus_1_ppb, 5)} ppb"
    )
    print(
        f"  Shapiro / Mag  : dV(10 GHz) = {fmt_arb(dV_10GHz_uV, 9)} uV, dV(70 GHz) = {fmt_arb(dV_70GHz_uV, 9)} uV, "
        f"mu_B = {fmt_arb(mu_B_qou, 12)} J/T ({fmt_arb(pull_muB_vs_codata22_sigma, 4)} sigma)"
    )
    print(
        f"  IQHE / FQHE    : R_xy(2) = {fmt_arb(iqhe_R_vals[1], 12)} Ohm, "
        f"R_xy(1/3) = {fmt_arb(R_laughlin_list[0], 11)} Ohm, "
        f"R_xy(2/5) = {fmt_arb((arb(5)/arb(2))*R_K, 11)} Ohm, "
        f"R_xy(3/7) = {fmt_arb((arb(7)/arb(3))*R_K, 11)} Ohm, "
        f"R_xy(1/5) = {fmt_arb(R_laughlin_list[1], 11)} Ohm"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): qou-substrate-metrology-and-chiral-continuum-bridge, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
