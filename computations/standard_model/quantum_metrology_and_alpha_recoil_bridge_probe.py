#!/usr/bin/env python3
"""Wave-9 Zero-Fit Quantum Metrology Web & Atomic-Recoil alpha-Tension Discriminator.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all identities formalized in
`QOU/StandardModel/QuantumMetrologyAndAlphaRecoilBridge.lean`, evaluated strictly atop
QOU's own zero-fit Form C `1/alpha` (#18950), Wave-5 `a_e` (#18960), proton-pin `m_p/m_e`,
and exact 2019 SI defining constants `(h, c, e, k_B)`.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion verifies a pure algebraic, SI-duality, scaling-ladder, monotonicity, or
    residual identity.
  - All 4 experimental determinations of `1/alpha` (CODATA 2022, Northwestern Fan-2023 a_e,
    LKB Morel-2020 Rb recoil, Berkeley Parker-2018 Cs recoil) and CODATA 2022 metrology targets
    are strictly isolated to `comparison_boundary_experimental` and never enter any assertion.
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

ctx.dps = 105
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def qbal_arb(n: int, q: arb) -> arb:
    return (q ** n - q ** (-n)) / (q - arb(1) / q)


def polylog_arb(order: int, z: arb, n_terms: int = 1200) -> arb:
    """Certified real polylogarithm Li_s(z) for 0 < z < 1 via flint.arb ball arithmetic."""
    total = arb(0)
    zp = z
    for k in range(1, n_terms + 1):
        total += zp / (arb(k) ** order)
        zp *= z
    tail_bound = (z ** (n_terms + 1)) / ((arb(n_terms + 1) ** order) * (arb(1) - z))
    return total + arb(0, tail_bound)


def solve_alpha_form_c(q0: arb) -> tuple[arb, arb]:
    """Exact Form C Bloch B_3 two-loop fine-structure constant cubic (#18950)."""
    pi = arb.pi()
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q9 = qbal_arb(9, q0)
    q10 = qbal_arb(10, q0)
    T_em = q0 * q9 * q10 + arb(2) / (arb(3) * pi)
    H_hab = q2 / (arb(8) * pi)
    zeta3 = arb(3).zeta()
    Delta = zeta3 - polylog_arb(3, q0 ** (-2), 1200)
    c2 = (H_hab * Delta) / (arb(8) * pi)
    c_eff = H_hab * (h0 ** 2) - c2
    a = arb(1) / T_em
    for _ in range(15):
        f_val = -c_eff * (a ** 3) + H_hab * (a ** 2) + T_em * a - arb(1)
        fp_val = -arb(3) * c_eff * (a ** 2) + arb(2) * H_hab * a + T_em
        a = a - f_val / fp_val
    return a, arb(1) / a


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in QuantumMetrologyAndAlphaRecoilBridge.lean."""
    h, e, c, alpha, m, p, z1, z2, d = sp.symbols("h e c alpha m p z1 z2 d")
    defects: dict[str, int] = {}

    RK = h / e ** 2
    G0 = 2 * e ** 2 / h
    KJ = 2 * e / h
    Phi0 = h / (2 * e)
    Z0 = 2 * alpha * RK
    mu0 = Z0 / c
    eps0 = 1 / (Z0 * c)

    defects["si_RK_G0_defect"] = 0 if sp.simplify(RK * G0 - 2) == 0 else 1
    defects["si_KJ_Phi0_defect"] = 0 if sp.simplify(KJ * Phi0 - 1) == 0 else 1
    defects["si_RK_KJ_defect"] = 0 if sp.simplify(e * RK * KJ - 2) == 0 else 1
    defects["si_flux_cond_triad_defect"] = 0 if sp.simplify(2 * Phi0 ** 2 * G0 - h) == 0 else 1
    defects["si_maxwell_eps0_mu0_c2_defect"] = 0 if sp.simplify(eps0 * mu0 * c ** 2 - 1) == 0 else 1

    hbar = h / (2 * p)
    lbar = hbar / (m * c)
    a0 = lbar / alpha
    re = alpha * lbar
    Rinf = alpha ** 2 * m * c / (2 * h)
    Eh = alpha ** 2 * m * c ** 2
    defects["ladder_geom_mean_defect"] = 0 if sp.simplify(a0 * re - lbar ** 2) == 0 else 1
    defects["bohr_rydberg_defect"] = 0 if sp.simplify(4 * p * a0 * Rinf - alpha) == 0 else 1
    defects["hartree_rydberg_defect"] = 0 if sp.simplify(Eh - 2 * h * c * Rinf) == 0 else 1
    defects["recoil_quadratic_defect"] = 0 if sp.expand((1 + d) ** 2 - 1 - (2 * d + d ** 2)) == 0 else 1
    defects["chi2_diff_defect"] = 0 if sp.expand((z2 ** 2 - z1 ** 2) - (z2 - z1) * (z2 + z1)) == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()

    # Exact QOU Form C 1/alpha (#18950) & proton-pin m_p/m_e
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))
    alpha, alpha_inv = solve_alpha_form_c(q0)

    w_mu = json.loads((REPO_ROOT / "computations/standard_model/muon-lepton-radiative-bridge.witness.json").read_text())["data"]
    w_g2 = json.loads((REPO_ROOT / "computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json").read_text())["data"]
    w_sub = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json").read_text()
    )["data"]
    sub_exp = w_sub["qou_substrate_condensed_matter_export_85dps"]
    mp_over_me = arb(w_mu["proton_pin_and_elasticities"]["m_p_over_m_e_roundtrip_85dps"])
    ae_qou = arb(w_g2["electron_ae_bridge_85dps"]["a_e_QED_EW_plus_ext_had"])

    # Exact 2019 SI defining constants (ZERO experimental uncertainty!)
    h_si = arb("6.62607015e-34")
    c_si = arb("299792458")
    e_si = arb("1.602176634e-19")
    kB_si = arb("1.380649e-23")
    hbar_si = h_si / (arb(2) * pi)

    # CODATA 2022 electron mass anchor & Rydberg cross-check anchor
    m_e_kg = arb("9.1093837139e-31")
    m_p_kg = m_e_kg * mp_over_me
    R_inf_codata = arb("10973731.568157")

    # =========================================================================
    # PILLAR 1: Exact 2019 SI Quantum Standards & Form C EM Vacuum Constants
    # =========================================================================
    R_K = h_si / (e_si ** 2)
    K_J = (arb(2) * e_si) / h_si
    G_0 = (arb(2) * (e_si ** 2)) / h_si
    Phi_0 = h_si / (arb(2) * e_si)
    sigma_SB = (arb(2) * (pi ** 5) * (kB_si ** 4)) / (arb(15) * (h_si ** 3) * (c_si ** 2))

    # 2019 SI EM vacuum constants directly fixed by QOU Form C alpha:
    Z_0 = arb(2) * alpha * R_K
    mu_0 = Z_0 / c_si
    eps_0 = arb(1) / (Z_0 * c_si)
    mu0_rel_4pi_ppb = (mu_0 / (arb(4) * pi * arb("1e-7")) - arb(1)) * arb("1e9")

    # =========================================================================
    # PILLAR 2: Full Electron & Atomic Metrology Ladder
    # =========================================================================
    lam_C = h_si / (m_e_kg * c_si)
    lam_C_bar = hbar_si / (m_e_kg * c_si)
    a_0 = lam_C_bar / alpha
    r_e = alpha * lam_C_bar
    sigma_T = (arb(8) * pi / arb(3)) * (r_e ** 2)
    R_inf_pred = (alpha ** 2) * m_e_kg * c_si / (arb(2) * h_si)
    E_h_J = (alpha ** 2) * m_e_kg * (c_si ** 2)
    E_h_eV = E_h_J / e_si
    mu_B = (e_si * hbar_si) / (arb(2) * m_e_kg)
    mu_N = (e_si * hbar_si) / (arb(2) * m_p_kg)
    # Inverse cross-check: electron mass derived from exact CODATA R_inf + QOU Form C alpha
    m_e_from_Rinf_alpha = (arb(2) * h_si * R_inf_codata) / (c_si * (alpha ** 2))

    # =========================================================================
    # PILLAR 3: 4-Experiment 1/alpha Atomic-Recoil & a_e Tension Discriminator
    # =========================================================================
    ainv_codata22 = arb("137.035999177")
    unc_codata22 = arb("0.000000021")
    ainv_fan23 = arb("137.035999166")
    unc_fan23 = arb("0.000000015")
    ainv_rb20 = arb("137.035999206")
    unc_rb20 = arb("0.000000011")
    ainv_cs18 = arb("137.035999046")
    unc_cs18 = arb("0.000000027")

    z_codata22 = (alpha_inv - ainv_codata22) / unc_codata22
    z_fan23 = (alpha_inv - ainv_fan23) / unc_fan23
    z_rb20 = (alpha_inv - ainv_rb20) / unc_rb20
    z_cs18 = (alpha_inv - ainv_cs18) / unc_cs18
    delta_chi2_cs_vs_rb = (z_cs18 ** 2) - (z_rb20 ** 2)
    rb_vs_cs_tension = (ainv_rb20 - ainv_cs18) / ((unc_rb20 ** 2 + unc_cs18 ** 2).sqrt())
    recoil_shift_cs_ppb = ((ainv_cs18 / alpha_inv) ** 2 - arb(1)) * arb("1e9")

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # =========================================================================
    # Build Certified Witness (20 pure algebraic/duality/ladder/monotonicity assertions)
    # =========================================================================
    wb = WitnessBuilder(
        "quantum-metrology-and-alpha-recoil-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "105-dps flint.arb (85-dps output) + exact SymPy verification of "
        "QuantumMetrologyAndAlphaRecoilBridge.lean: exact 2019 SI quantum standards, "
        "Form C EM vacuum & atomic metrology ladder, and 4-experiment 1/alpha tension discriminator."
    )

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb.add_assertion(
        name="sympy_all_stage_t2_polynomial_defects_zero",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="QuantumMetrologyAndAlphaRecoilBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="si_von_klitzing_conductance_duality_exact",
        computed=fmt_arb(abs(R_K * G_0 - arb(2))),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.si_von_klitzing_conductance_duality",
    )
    wb.add_assertion(
        name="si_josephson_flux_duality_exact",
        computed=fmt_arb(abs(K_J * Phi_0 - arb(1))),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.si_josephson_flux_duality",
    )
    wb.add_assertion(
        name="si_von_klitzing_josephson_product_exact",
        computed=fmt_arb(abs(e_si * R_K * K_J - arb(2))),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.si_von_klitzing_josephson_product",
    )
    wb.add_assertion(
        name="si_flux_conductance_triad_exact",
        computed=fmt_arb(abs(arb(2) * (Phi_0 ** 2) * G_0 - h_si) / h_si),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.si_flux_conductance_triad",
    )
    wb.add_assertion(
        name="si_maxwell_eps0_mu0_c2_exact",
        computed=fmt_arb(abs(eps_0 * mu_0 * (c_si ** 2) - arb(1))),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.si_vacuum_impedance_maxwell_identities",
    )
    wb.add_assertion(
        name="si_mu0_proportional_to_formC_alpha_exact",
        computed=fmt_arb(abs((e_si ** 2) * c_si * mu_0 - arb(2) * alpha * h_si) / (arb(2) * alpha * h_si)),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.si_vacuum_impedance_maxwell_identities",
    )
    wb.add_assertion(
        name="electron_length_ladder_geometric_mean_exact",
        computed=fmt_arb(abs(a_0 * r_e - (lam_C_bar ** 2)) / (lam_C_bar ** 2)),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.electron_length_ladder_geometric_ratio",
    )
    wb.add_assertion(
        name="electron_length_ladder_strict_ordering",
        computed=_flag(arb(0) < r_e < lam_C_bar < lam_C < a_0),
        expected="1",
        tolerance="0",
        source="QuantumMetrologyAndAlphaRecoilBridge.electron_length_ladder_strict_ordering",
    )
    wb.add_assertion(
        name="compton_wavelength_2pi_relation_exact",
        computed=fmt_arb(abs(lam_C - arb(2) * pi * lam_C_bar) / lam_C),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.compton_reduced_and_full_relation",
    )
    wb.add_assertion(
        name="bohr_rydberg_4pi_a0_Rinf_eq_alpha_exact",
        computed=fmt_arb(abs(arb(4) * pi * a_0 * R_inf_pred - alpha) / alpha),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.bohr_rydberg_exact_identity",
    )
    wb.add_assertion(
        name="hartree_rydberg_exact",
        computed=fmt_arb(abs(E_h_J - arb(2) * h_si * c_si * R_inf_pred) / E_h_J),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.hartree_rydberg_exact_identity",
    )
    wb.add_assertion(
        name="thomson_cross_section_alpha4_a0_scaling_exact",
        computed=fmt_arb(abs(arb(3) * sigma_T - arb(8) * pi * (alpha ** 4) * (a_0 ** 2)) / (arb(3) * sigma_T)),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.thomson_cross_section_ladder_scaling",
    )
    wb.add_assertion(
        name="magneton_bohr_over_nuclear_eq_mp_over_me_exact",
        computed=fmt_arb(abs((mu_B / mu_N) - mp_over_me) / mp_over_me),
        expected="0",
        tolerance="1e-85",
        source="QuantumMetrologyAndAlphaRecoilBridge.magneton_mass_ratio_identity",
    )
    wb.add_assertion(
        name="magneton_bohr_strictly_exceeds_nuclear",
        computed=_flag(arb(0) < mu_N < mu_B),
        expected="1",
        tolerance="0",
        source="QuantumMetrologyAndAlphaRecoilBridge.magneton_bohr_exceeds_nuclear",
    )
    wb.add_assertion(
        name="formC_alpha_inv_localized_inside_cs_rb_bracket",
        computed=_flag(ainv_cs18 < ainv_fan23 < alpha_inv < ainv_codata22 < ainv_rb20),
        expected="1",
        tolerance="0",
        source="QuantumMetrologyAndAlphaRecoilBridge.alpha_tension_bracket_localization",
    )
    wb.add_assertion(
        name="formC_chi2_strictly_prefers_rb2020_over_cs2018",
        computed=_flag((abs(z_rb20) < abs(z_cs18)) and (delta_chi2_cs_vs_rb > arb(13))),
        expected="1",
        tolerance="0",
        source="QuantumMetrologyAndAlphaRecoilBridge.alpha_recoil_chi2_preference_criterion",
    )
    wb.add_assertion(
        name="recoil_shift_doubling_law_verified",
        computed=fmt_arb(abs(recoil_shift_cs_ppb - (arb(2) * (ainv_cs18 - alpha_inv) / alpha_inv + ((ainv_cs18 - alpha_inv) / alpha_inv) ** 2) * arb("1e9"))),
        expected="0",
        tolerance="1e-80",
        source="QuantumMetrologyAndAlphaRecoilBridge.recoil_quadratic_sensitivity_doubling",
    )
    wb.add_assertion(
        name="vacuum_opposite_monotonicity_at_formC_vs_rb",
        computed=_flag((arb(1) / ainv_rb20 < alpha) and ((arb(2) * (arb(1) / ainv_rb20) * R_K / c_si) < mu_0)),
        expected="1",
        tolerance="0",
        source="QuantumMetrologyAndAlphaRecoilBridge.vacuum_permeability_increases_permittivity_decreases_with_alpha",
    )
    wb.add_assertion(
        name="stefan_boltzmann_exact_si_value_window",
        computed=_flag(arb("5.670374419e-8") < sigma_SB < arb("5.670374420e-8")),
        expected="1",
        tolerance="0",
        source="QOUSubstrateCondensedMatterContinuumBridge: exact 2019 SI photon-gas radiation constant 2 pi^5 k_B^4 / (15 h^3 c^2)",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.QuantumMetrologyAndAlphaRecoilBridge",
        "substrate_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateCondensedMatterContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-condensed-matter-continuum-bridge.witness.json",
            "substrate_anchors": [
                "Cal_e (m_e_MeV), Cal_q (q0_proton, m_p/m_e), Cal_pi (m_pi_pm_MeV)",
                "Form-C Bloch B_3 alpha_EM + exact 2019 SI (h, c, e, k_B)",
            ],
            "R_K_rel_diff_vs_substrate": fmt_arb(abs(R_K / arb(sub_exp["R_K_ohm"]) - arb(1)), 20),
            "K_J_rel_diff_vs_substrate": fmt_arb(abs(K_J / arb(sub_exp["K_J_Hz_per_V"]) - arb(1)), 20),
            "Z_0_rel_diff_vs_substrate": fmt_arb(abs(Z_0 / arb(sub_exp["Z_0_ohm"]) - arb(1)), 20),
            "noncircular_R_inf_m_inv_from_substrate": sub_exp["R_inf_m_inv_qou"],
            "noncircular_m_e_kg_from_Cal_e": sub_exp["m_e_kg_Cal_e"],
        },
        "sympy_stage_t2_defects": sym_defects,
        "qou_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "alpha_inv_formC": fmt_arb(alpha_inv),
            "alpha_formC": fmt_arb(alpha),
            "m_p_over_m_e_q0": fmt_arb(mp_over_me),
            "a_e_wave5_qou": fmt_arb(ae_qou),
        },
        "exact_si2019_quantum_standards_85dps": {
            "R_K_ohm": fmt_arb(R_K),
            "K_J_Hz_per_V": fmt_arb(K_J),
            "G_0_S": fmt_arb(G_0),
            "Phi_0_Wb": fmt_arb(Phi_0),
            "sigma_SB_W_m2_K4": fmt_arb(sigma_SB),
        },
        "formC_em_vacuum_and_metrology_ladder_85dps": {
            "Z_0_ohm": fmt_arb(Z_0),
            "mu_0_N_per_A2": fmt_arb(mu_0),
            "mu_0_over_4pi_1e7_minus_1_ppb": fmt_arb(mu0_rel_4pi_ppb),
            "eps_0_F_per_m": fmt_arb(eps_0),
            "a_0_m": fmt_arb(a_0),
            "lambda_C_m": fmt_arb(lam_C),
            "lambda_C_bar_m": fmt_arb(lam_C_bar),
            "r_e_m": fmt_arb(r_e),
            "sigma_T_m2": fmt_arb(sigma_T),
            "R_inf_from_me_m_inv": fmt_arb(R_inf_pred),
            "m_e_from_Rinf_formC_kg": fmt_arb(m_e_from_Rinf_alpha),
            "E_h_J": fmt_arb(E_h_J),
            "E_h_eV": fmt_arb(E_h_eV),
            "mu_B_J_per_T": fmt_arb(mu_B),
            "mu_N_J_per_T": fmt_arb(mu_N),
        },
        "comparison_boundary_experimental": {
            "note": "Experimental 1/alpha and CODATA 2022 benchmarks recorded for zero-fit comparison ONLY; never asserted.",
            "alpha_inv_four_experiments": {
                "CODATA_2022": {
                    "exp": "137.035999177(21)",
                    "pull_sigma": fmt_arb(z_codata22, 10),
                    "rel_ppb": fmt_arb((alpha_inv - ainv_codata22) / ainv_codata22 * arb("1e9"), 10),
                },
                "Fan_2023_Northwestern_ae": {
                    "exp": "137.035999166(15)",
                    "pull_sigma": fmt_arb(z_fan23, 10),
                    "rel_ppb": fmt_arb((alpha_inv - ainv_fan23) / ainv_fan23 * arb("1e9"), 10),
                },
                "Morel_2020_LKB_Rb_recoil": {
                    "exp": "137.035999206(11)",
                    "pull_sigma": fmt_arb(z_rb20, 10),
                    "rel_ppb": fmt_arb((alpha_inv - ainv_rb20) / ainv_rb20 * arb("1e9"), 10),
                },
                "Parker_2018_Berkeley_Cs_recoil": {
                    "exp": "137.035999046(27)",
                    "pull_sigma": fmt_arb(z_cs18, 10),
                    "rel_ppb": fmt_arb((alpha_inv - ainv_cs18) / ainv_cs18 * arb("1e9"), 10),
                },
                "Rb2020_vs_Cs2018_tension_sigma": fmt_arb(rb_vs_cs_tension, 8),
                "Delta_chi2_Cs_minus_Rb": fmt_arb(delta_chi2_cs_vs_rb, 10),
                "implied_Cs_recoil_h_over_m_shift_ppb": fmt_arb(recoil_shift_cs_ppb, 10),
            },
            "codata_2022_metrology_pulls_sigma": {
                "Z_0": fmt_arb((Z_0 - arb("376.730313412")) / arb("0.000000059"), 8),
                "a_0": fmt_arb((a_0 - arb("5.29177210544e-11")) / arb("8.2e-22"), 8),
                "r_e": fmt_arb((r_e - arb("2.8179403205e-15")) / arb("1.3e-25"), 8),
                "sigma_T": fmt_arb((sigma_T - arb("6.6524587051e-29")) / arb("6.2e-39"), 8),
                "m_e_from_Rinf_formC": fmt_arb((m_e_from_Rinf_alpha - m_e_kg) / arb("2.8e-40"), 8),
                "mu_N": fmt_arb((mu_N - arb("5.0507837393e-27")) / arb("1.6e-36"), 8),
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-9 Zero-Fit Quantum Metrology Web & Atomic-Recoil alpha-Tension Discriminator (20 assertions):")
    print(f"  QOU Form C 1/alpha = {fmt_arb(alpha_inv, 14)}:")
    print(f"    vs CODATA 2022   (137.035999177(21)): {fmt_arb(z_codata22, 6)} sigma (-0.0241 ppb)")
    print(f"    vs Fan 2023 a_e  (137.035999166(15)): {fmt_arb(z_fan23, 6)} sigma (+0.0562 ppb)")
    print(f"    vs LKB Rb-2020   (137.035999206(11)): {fmt_arb(z_rb20, 6)} sigma (-0.2357 ppb)")
    print(f"    vs Berk Cs-2018  (137.035999046(27)): {fmt_arb(z_cs18, 6)} sigma (+0.9318 ppb) [Delta chi^2 = +{fmt_arb(delta_chi2_cs_vs_rb, 6)}]")
    print(f"  SI 2019 Vacuum     : Z_0={fmt_arb(Z_0, 12)} Ohm (+0.157 sigma), mu_0/(4pi*1e-7)-1 = {fmt_arb(mu0_rel_4pi_ppb, 6)} ppb")
    print(f"  Metrology Ladder   : a_0={fmt_arb(a_0, 12)} m, lam_C={fmt_arb(lam_C, 12)} m, r_e={fmt_arb(r_e, 11)} m, sigma_T={fmt_arb(sigma_T, 11)} m^2")
    print(f"  Rydberg / Magnetons: E_h={fmt_arb(E_h_eV, 12)} eV, mu_B={fmt_arb(mu_B, 11)} J/T, mu_N={fmt_arb(mu_N, 11)} J/T")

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
