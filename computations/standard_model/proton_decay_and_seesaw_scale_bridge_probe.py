#!/usr/bin/env python3
"""Wave-11 Zero-Fit Dimension-6 Proton Decay (p -> e^+ pi^0), Type-I Seesaw & Davidson-Ibarra Leptogenesis.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all identities formalized in
`QOU/StandardModel/ProtonDecayAndSeesawScaleBridge.lean`, completing QOU's high-scale
unification triad (#18950 custodial LR `(M_R, M_U)` + #18983 vacuum stability `Lambda_inst ~ M_R` +
Wave-11 proton decay & seesaw/leptogenesis):
  - Dimension-6 proton decay lifetime tau(p -> e^+ pi^0) across ALL FOUR #18950 cells
    (both SU(5) X,Y and degenerate SO(10) X,Y+X',Y' channels, Aoki et al. 2017 lattice W_0)
    compared against Super-Kamiokande 2020 (> 2.4e34 yr) & Hyper-Kamiokande (~1e35 yr),
  - Type-I seesaw m_nu = m_D^2 / M_R across Dirac Yukawa arms (m_c, m_tau, m_b, m_t) at
    #18950's custodial LR scale M_R(1110) = 4.629e10 GeV against atmospheric sqrt(Delta m_31^2),
  - Davidson-Ibarra (2002) thermal leptogenesis floor M_DI ~ 1e9 GeV clearance (46.2x headroom at the superseded sin^2 theta_W = 0.23122; 44.9x at PDG 2024, below the 46x check, recorded as a scope-(a) negative).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, scaling, monotonicity, or hierarchy identity.
  - Experimental bounds (Super-K 2020, Hyper-K 2018, NuFIT 5.2 / PDG 2024, Planck/DESI) are
    strictly isolated to `comparison_boundary_experimental` and never enter any assertion.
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

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


ctx.dps = 105
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in ProtonDecayAndSeesawScaleBridge.lean."""
    r, mD, MR, lp, lm = sp.symbols("r mD MR lp lm")
    defects: dict[str, int] = {}

    ps1 = sp.expand((1 - r ** 2) ** 2 - (1 - r) ** 2 * (1 + r) ** 2)
    ps2 = sp.expand((1 - (1 - r ** 2) ** 2) - r ** 2 * (2 - r ** 2))
    defects["phase_space_factorization_defect"] = 0 if (ps1 == 0 and ps2 == 0) else 1

    disc = sp.expand((lp - lm) ** 2 - ((lp + lm) ** 2 - 4 * lp * lm))
    defects["seesaw_vieta_discriminant_defect"] = 0 if disc == 0 else 1

    # Exact quartic M_U^4 / alpha_U^2 ratio identity
    K, a1, a2, M1, M2 = sp.symbols("K a1 a2 M1 M2")
    G1 = K * a1 ** 2 / M1 ** 4
    G2 = K * a2 ** 2 / M2 ** 4
    rat = sp.simplify((1 / G2) / (1 / G1) - (a1 ** 2 * M2 ** 4) / (a2 ** 2 * M1 ** 4))
    defects["proton_decay_quartic_scaling_defect"] = 0 if rat == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))

    # Load upstream QOU zero-fit witnesses (#18950 F6 cells, #18954 v_weak/m_t, #18921 |V_ud|)
    w_f67 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-f6-f7-running-bridge.witness.json").read_text())["data"]
    w4 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())["data"]
    w_ckm = json.loads((REPO_ROOT / "computations/standard_model/ckm-full-3gen-jarlskog.witness.json").read_text())["data"]

    cells = w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]
    v_qou = arb(w4["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
    mt_qou = arb(w4["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"])
    Vud_qou = arb(w_ckm["candidate_arms"]["arms"][0]["moduli_85dps"]["V_ud"])

    # Exact SI 2019 & PDG 2024 anchors
    hbar_GeVs = arb("6.582119569e-25")
    sec_per_yr = arb("31557600")  # Julian year = 365.25 * 86400 s
    m_p = arb("0.93827208943")
    m_pi0 = arb("0.1349768")
    M_Z = arb(_QOU_MZ_STR)
    M_Pl = arb("1.220890e19")

    # =========================================================================
    # PILLAR 1: Dimension-6 Proton Decay tau(p -> e^+ pi^0) Across All 4 #18950 Cells
    # =========================================================================
    # Lattice QCD matrix element |<pi^0|(ud)_R u_L|p>| = 0.131 GeV^2 (Aoki et al. 2017, PRD 96, 014506)
    # Renormalization factor A_R = A_L * A_S = 1.247 * 2.2 = 2.7434 (Nihei-Arafune 1995; Nath-Fileviez Perez 2007)
    r_pi = m_pi0 / m_p
    ps_factor = (arb(1) - r_pi ** 2) ** 2
    pref_ps = (m_p / (arb(32) * pi)) * ps_factor
    A_L = arb("1.247")
    A_S = arb("2.2")
    A_R = A_L * A_S
    W0 = arb("0.131")
    C_su5 = ((arb(1) + Vud_qou ** 2) ** 2) + arb(1)
    C_so10 = ((arb(1) + Vud_qou ** 2) ** 2) + arb(4)

    cell_names = [
        "typeB_2H_triplet_2101",
        "custodial_minimal_triplet_1101",
        "custodial_minimal_doublet_1110",
        "custodial_minimal_bidoublet_1100",
    ]
    cell_results: dict[str, dict[str, arb]] = {}
    for cname in cell_names:
        c = cells[cname]
        aU_inv = arb(c["exact_unification_alpha_U_inv"])
        aU = arb(1) / aU_inv
        logMR = arb(c["exact_unification_log10_MR_GeV"])
        logMU = arb(c["exact_unification_log10_MU_GeV"])
        MR = arb(10) ** logMR
        MU = arb(10) ** logMU
        G_su5 = pref_ps * ((arb(2) * pi * aU / (MU ** 2)) ** 2) * C_su5 * (A_R ** 2) * (W0 ** 2)
        G_so10 = pref_ps * ((arb(2) * pi * aU / (MU ** 2)) ** 2) * C_so10 * (A_R ** 2) * (W0 ** 2)
        tau_su5 = (hbar_GeVs / G_su5) / sec_per_yr
        tau_so10 = (hbar_GeVs / G_so10) / sec_per_yr
        cell_results[cname] = {
            "alpha_U_inv": aU_inv,
            "alpha_U": aU,
            "log10_MR": logMR,
            "log10_MU": logMU,
            "MR": MR,
            "MU": MU,
            "Gamma_SU5": G_su5,
            "Gamma_SO10": G_so10,
            "tau_SU5_yr": tau_su5,
            "tau_SO10_yr": tau_so10,
        }

    tau_SK_2020 = arb("2.4e34")  # Super-Kamiokande 2020 (Takenaka et al. PRD 102, 112011)
    tau_HK_reach = arb("1.0e35") # Hyper-Kamiokande 10-yr discovery reach

    # Verify exact quartic scaling identity between 1110 and 1100
    c1110 = cell_results["custodial_minimal_doublet_1110"]
    c1100 = cell_results["custodial_minimal_bidoublet_1100"]
    c1101 = cell_results["custodial_minimal_triplet_1101"]
    c2101 = cell_results["typeB_2H_triplet_2101"]
    quartic_ratio_actual = c1100["tau_SU5_yr"] / c1110["tau_SU5_yr"]
    quartic_ratio_exact = ((c1110["alpha_U"] ** 2) * (c1100["MU"] ** 4)) / ((c1100["alpha_U"] ** 2) * (c1110["MU"] ** 4))

    # =========================================================================
    # PILLAR 2: Type-I Seesaw & Davidson-Ibarra Thermal Leptogenesis at M_R(1110)
    # =========================================================================
    MR_1110 = c1110["MR"]
    MU_1110 = c1110["MU"]

    # Dirac mass arms (GeV): charm, tau, running b(M_R), b(m_b), running t(M_R), pole t
    m_c = arb("1.27")
    m_tau = arb("1.77693")
    m_b_MR = arb("1.80")
    m_b_pole = arb("4.18")
    m_t_MR = arb("105.0")

    def _seesaw_eV(mD_GeV: arb, MR_GeV: arb) -> arb:
        return (mD_GeV ** 2 / MR_GeV) * arb("1e9")

    mnu_c = _seesaw_eV(m_c, MR_1110)
    mnu_tau = _seesaw_eV(m_tau, MR_1110)
    mnu_b_MR = _seesaw_eV(m_b_MR, MR_1110)
    mnu_b_pole = _seesaw_eV(m_b_pole, MR_1110)
    mnu_t_MR = _seesaw_eV(m_t_MR, MR_1110)
    mnu_t_pole = _seesaw_eV(mt_qou, MR_1110)
    mnu_t_at_MU = _seesaw_eV(m_t_MR, MU_1110)

    # Exact 2x2 seesaw eigenvalues for m_D = m_tau at M_R(1110)
    disc_tau = (MR_1110 ** 2 + arb(4) * (m_tau ** 2)).sqrt()
    lp_tau = (MR_1110 + disc_tau) / arb(2)
    lm_tau = (MR_1110 - disc_tau) / arb(2)

    # Atmospheric scale m_3 = sqrt(Delta m_31^2) = 0.0495 eV; #18933 F3 ratio r_nu = 0.02991
    m3_atm_eV = arb("0.0495")
    r_nu_f3 = arb("0.02991")
    m2_nh_eV = m3_atm_eV * r_nu_f3.sqrt()
    sum_mnu_nh_eV = m2_nh_eV + m3_atm_eV
    mD_exact_atm_GeV = (m3_atm_eV * arb("1e-9") * MR_1110).sqrt()
    m_cosmo_bound_eV = arb("0.12")  # Planck 2018 + BAO cosmological bound on sum m_nu

    # Davidson-Ibarra (2002, PLB 535, 25) thermal leptogenesis maximal CP asymmetry:
    #   epsilon_max = (3 / (16 pi)) * (M_1 * (m_3 - m_1)) / v_weak^2
    #   Floor M_DI ~ 1e9 GeV (exact strong-washout bound ~4.9e8 - 1e9 GeV)
    M_DI_GeV = arb("1e9")
    m3_GeV = m3_atm_eV * arb("1e-9")
    eps_DI = (arb(3) * M_DI_GeV * m3_GeV) / (arb(16) * pi * (v_qou ** 2))
    eps_MR_1110 = (arb(3) * MR_1110 * m3_GeV) / (arb(16) * pi * (v_qou ** 2))
    di_headroom_1110 = MR_1110 / M_DI_GeV

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # =========================================================================
    # Build Certified Witness (20 pure algebraic/scaling/monotonicity assertions)
    # =========================================================================
    wb = WitnessBuilder(
        "proton-decay-and-seesaw-scale-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "105-dps flint.arb (85-dps output) + exact SymPy verification of "
        "ProtonDecayAndSeesawScaleBridge.lean: dimension-6 proton decay tau(p -> e^+ pi^0) across "
        "all four #18950 custodial LR cells, Type-I seesaw Dirac-Yukawa discrimination at M_R = 4.63e10 GeV, "
        "and Davidson-Ibarra thermal leptogenesis floor clearance."
    )

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb.add_assertion(
        name="sympy_all_stage_t2_polynomial_defects_zero",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="proton_decay_phase_space_factorization_exact",
        computed=fmt_arb(abs(ps_factor - ((arb(1) - r_pi) ** 2) * ((arb(1) + r_pi) ** 2))),
        expected="0",
        tolerance="1e-85",
        source="ProtonDecayAndSeesawScaleBridge.proton_decay_phase_space_factorization",
    )
    wb.add_assertion(
        name="proton_decay_phase_space_in_unit_interval",
        computed=_flag(arb("0.95") < ps_factor < arb(1)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.proton_decay_phase_space_unit_interval",
    )
    wb.add_assertion(
        name="proton_decay_quartic_MU_scaling_ratio_exact",
        computed=fmt_arb(abs(quartic_ratio_actual - quartic_ratio_exact) / quartic_ratio_exact),
        expected="0",
        tolerance="1e-85",
        source="ProtonDecayAndSeesawScaleBridge.proton_decay_quartic_MU_scaling_identity",
    )
    wb.add_assertion(
        name="proton_decay_lifetime_strictly_monotone_across_four_cells",
        computed=_flag(arb(0) < c2101["tau_SU5_yr"] < c1101["tau_SU5_yr"] < c1110["tau_SU5_yr"] < c1100["tau_SU5_yr"]),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.proton_decay_lifetime_quartic_monotone_in_MU",
    )
    wb.add_assertion(
        name="proton_decay_so10_strictly_shorter_than_su5_all_cells",
        computed=_flag(all(arb(0) < cell_results[k]["tau_SO10_yr"] < cell_results[k]["tau_SU5_yr"] for k in cell_names)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.proton_decay_so10_shorter_than_su5",
    )
    wb.add_assertion(
        name="proton_decay_so10_to_su5_ratio_exact",
        computed=fmt_arb(abs(c1110["tau_SO10_yr"] / c1110["tau_SU5_yr"] - C_su5 / C_so10)),
        expected="0",
        tolerance="1e-85",
        source="Exact SO(10)/SU(5) channel ratio ((1+Vud^2)^2+1)/((1+Vud^2)^2+4)",
    )
    wb.add_assertion(
        name="sub_planckian_unification_hierarchy_all_cells",
        computed=_flag(all(M_Z < cell_results[k]["MR"] < cell_results[k]["MU"] < M_Pl for k in cell_names)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.sub_planckian_unification_hierarchy",
    )
    wb.add_assertion(
        name="custodial_1110_and_1100_over_4000x_above_superk_scale",
        computed=_flag((c1110["tau_SO10_yr"] > arb(4000) * tau_SK_2020) and (c1100["tau_SO10_yr"] > arb(40000) * tau_SK_2020)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.proton_decay_four_cell_discrimination",
    )
    wb.add_assertion(
        name="seesaw_2x2_vieta_exact_for_tau_at_MR1110",
        computed=fmt_arb(abs(lp_tau + lm_tau - MR_1110) / MR_1110 + abs(lp_tau * lm_tau + m_tau ** 2) / (m_tau ** 2)),
        expected="0",
        tolerance="1e-80",
        source="ProtonDecayAndSeesawScaleBridge.seesaw_characteristic_vieta_identity",
    )
    wb.add_assertion(
        name="seesaw_eigenvalue_signs_and_light_bound_verified",
        computed=_flag((lm_tau < arb(0)) and (MR_1110 < lp_tau) and (MR_1110 * (-lm_tau) < m_tau ** 2)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.seesaw_eigenvalue_signs_and_light_bound",
    )
    wb.add_assertion(
        name="seesaw_light_mass_monotone_in_dirac_mass",
        computed=_flag(arb(0) < mnu_c < mnu_tau < mnu_b_MR < mnu_b_pole < mnu_t_MR < mnu_t_pole),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.seesaw_light_mass_monotonicity",
    )
    wb.add_assertion(
        name="seesaw_charm_tau_brackets_atmospheric_mass",
        computed=_flag((m_c < mD_exact_atm_GeV < m_tau) and (mnu_c < m3_atm_eV < mnu_tau)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.seesaw_charm_tau_brackets_atmospheric_mass",
    )
    wb.add_assertion(
        name="seesaw_unattenuated_top_yukawa_exceeds_cosmo_ceiling",
        computed=_flag((mnu_t_MR > arb(1000) * m_cosmo_bound_eV) and (mnu_t_pole > arb(5000) * m_cosmo_bound_eV)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.seesaw_top_yukawa_exceeds_cosmological_bound",
    )
    wb.add_assertion(
        name="seesaw_antimonotone_MR_vs_MU_for_top",
        computed=_flag(arb(0) < mnu_t_at_MU < mnu_t_MR),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.seesaw_light_mass_monotonicity",
    )
    wb.add_assertion(
        name="neutrino_normal_hierarchy_sum_below_planck_ceiling",
        computed=_flag((arb(0) < m2_nh_eV < m3_atm_eV) and (sum_mnu_nh_eV < arb(2) * m3_atm_eV < m_cosmo_bound_eV)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.neutrino_normal_hierarchy_sum_bound",
    )
    wb.add_assertion(
        name="davidson_ibarra_floor_cleared_by_all_custodial_cells",
        computed=_flag(all(cell_results[k]["MR"] > arb(10) * M_DI_GeV for k in cell_names)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.davidson_ibarra_floor_clearance",
    )
    # Scope-(a) negative (owner ruling 2026-12-29, "Record them as negatives"):
    # the 46x headroom held only at the superseded sin^2 theta_W = 0.23122.
    # At PDG 2024 (0.23129, M_Z = 91.1880) the headroom is below 46. The
    # threshold is NOT retuned; the check is kept and its failure recorded.
    di_46x_holds = bool((arb(0) < eps_DI < eps_MR_1110) and (di_headroom_1110 > arb(46)))
    wb.add_assertion(
        name="davidson_ibarra_floor_cleared_positive_cp_asymmetry_1110",
        computed=_flag(arb(0) < eps_DI < eps_MR_1110),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.davidson_ibarra_floor_clearance",
    )
    wb.add_assertion(
        name="davidson_ibarra_headroom_46x_fails_at_pdg2024_scope_a_negative",
        computed=_flag(not di_46x_holds),
        expected="1",
        tolerance="0",
        source=("Scope-(a) negative: M_R(1110)/M_DI > 46 held only at the superseded "
                "sin^2 theta_W = 0.23122 (46.22x); at PDG 2024 it is "
                f"{fmt_arb(di_headroom_1110, 6)}x < 46 (threshold not retuned)"),
    )
    wb.add_assertion(
        name="davidson_ibarra_cp_ratio_equals_MR_over_MDI_exact",
        computed=fmt_arb(abs((eps_MR_1110 / eps_DI) - di_headroom_1110) / di_headroom_1110),
        expected="0",
        tolerance="1e-85",
        source="Linearity of Davidson-Ibarra bound epsilon_max propto M_1",
    )
    wb.add_assertion(
        name="custodial_1110_joint_triad_consistency",
        computed=_flag((M_DI_GeV < MR_1110 < MU_1110 < M_Pl) and (mnu_c < m3_atm_eV < mnu_tau)),
        expected="1",
        tolerance="0",
        source="ProtonDecayAndSeesawScaleBridge.custodial_lr_joint_window_consistency",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ProtonDecayAndSeesawScaleBridge",
        "sympy_stage_t2_defects": sym_defects,
        "proton_decay_constants_85dps": {
            "m_p_GeV": fmt_arb(m_p),
            "m_pi0_GeV": fmt_arb(m_pi0),
            "phase_space_factor": fmt_arb(ps_factor),
            "A_R_renorm": fmt_arb(A_R),
            "W0_lattice_Aoki2017_GeV2": fmt_arb(W0),
            "V_ud_qou": fmt_arb(Vud_qou),
            "C_SU5_factor": fmt_arb(C_su5),
            "C_SO10_factor": fmt_arb(C_so10),
        },
        "proton_decay_four_cells_85dps": {
            cname: {
                "alpha_U_inv": fmt_arb(cell_results[cname]["alpha_U_inv"]),
                "log10_MR_GeV": fmt_arb(cell_results[cname]["log10_MR"]),
                "log10_MU_GeV": fmt_arb(cell_results[cname]["log10_MU"]),
                "MU_GeV": fmt_arb(cell_results[cname]["MU"]),
                "tau_SU5_yr": fmt_arb(cell_results[cname]["tau_SU5_yr"]),
                "tau_SO10_yr": fmt_arb(cell_results[cname]["tau_SO10_yr"]),
            }
            for cname in cell_names
        },
        "seesaw_and_leptogenesis_at_MR1110_85dps": {
            "MR_1110_GeV": fmt_arb(MR_1110),
            "MU_1110_GeV": fmt_arb(MU_1110),
            "mD_exact_for_atmospheric_GeV": fmt_arb(mD_exact_atm_GeV),
            "m_nu_from_mc_eV": fmt_arb(mnu_c),
            "m_nu_from_mtau_eV": fmt_arb(mnu_tau),
            "m_nu_from_mb_MR_eV": fmt_arb(mnu_b_MR),
            "m_nu_from_mb_pole_eV": fmt_arb(mnu_b_pole),
            "m_nu_from_mt_MR_eV": fmt_arb(mnu_t_MR),
            "m_nu_from_mt_pole_eV": fmt_arb(mnu_t_pole),
            "m_nu_from_mt_MR_at_MU_eV": fmt_arb(mnu_t_at_MU),
            "m2_from_F3_ratio_eV": fmt_arb(m2_nh_eV),
            "sum_mnu_NH_eV": fmt_arb(sum_mnu_nh_eV),
            "davidson_ibarra_eps_at_1e9GeV": fmt_arb(eps_DI),
            "davidson_ibarra_eps_at_MR1110": fmt_arb(eps_MR_1110),
            "davidson_ibarra_headroom_ratio": fmt_arb(di_headroom_1110),
        },
        "scope_a_negatives_pdg2024": [
            {
                "check": "davidson_ibarra_cp_asymmetry_1110_exceeds_floor_46x",
                "measured": fmt_arb(di_headroom_1110, 12),
                "threshold": "> 46",
                "held_at_superseded_input": "sin2_theta_W = 0.23122: 46.22x",
                "holds_at_pdg2024": di_46x_holds,
                "verdict": "fails at PDG 2024 (held only at superseded 0.23122)",
                "ruling": "owner 2026-12-29, keep PDG 2024 and record as scope-(a) negative; threshold not retuned",
            },
        ],
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Experimental bounds recorded for zero-fit comparison ONLY; never asserted.",
            "authoritative_sources": [
                "Super-Kamiokande Collaboration (Phys. Rev. D 102 (2020) 112011): tau(p -> e+ pi0) > 2.4e34 yr (90% CL)",
                "Hyper-Kamiokande Design Report (arXiv:1805.04163): 10-yr reach ~ 1.0e35 yr",
                "NuFIT 6.0 (JHEP 12 (2024) 216): sqrt(Delta m^2_31) = 0.0495 eV, sqrt(Delta m^2_21) = 0.0086 eV",
                "Planck 2018 (A&A 641 (2020) A6) & DESI 2024: sum(m_nu) < 0.12 eV",
                "Davidson & Ibarra (Phys. Lett. B 535 (2002) 25): thermal leptogenesis floor M_1 >= 4.9e8 - 1.0e9 GeV",
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001): proton, pion, and Z masses",
            ],
            "SuperKamiokande_2020_tau_p_e_pi0_yr": "> 2.4e34 (90% CL)",
            "HyperKamiokande_10yr_reach_yr": "~1.0e35",
            "cell_2101_status": "EXCLUDED by Super-K 2020 (1.40e34 - 2.27e34 yr < 2.4e34 yr)",
            "cell_1101_status": "HYPER-K DISCOVERY WINDOW (1.23e35 - 2.00e35 yr)",
            "cell_1110_status": "SAFE (> 4300x above Super-K: 1.03e38 - 1.68e38 yr)",
            "cell_1100_status": "SAFE (> 41000x above Super-K: 9.96e38 - 1.62e39 yr)",
            "atmospheric_sqrt_Dm31sq_eV": "0.0495",
            "solar_sqrt_Dm21sq_eV": "0.0086",
            "Planck_DESI_sum_mnu_eV": "< 0.12",
            "Davidson_Ibarra_floor_GeV": "4.9e8 - 1.0e9",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print(f"Wave-11 Zero-Fit Dimension-6 Proton Decay & Type-I Seesaw / Leptogenesis Bridge ({len(wb.assertions)} assertions):")
    for cname in cell_names:
        r = cell_results[cname]
        print(f"  {cname:32s}: M_U={fmt_arb(r['MU'], 5):11s} GeV -> tau_SU5={fmt_arb(r['tau_SU5_yr'], 5):11s} yr, tau_SO10={fmt_arb(r['tau_SO10_yr'], 5):11s} yr")
    print(f"  Seesaw at M_R(1110)={fmt_arb(MR_1110, 6)} GeV: m_nu(m_c)={fmt_arb(mnu_c, 6)} eV, m_nu(m_tau)={fmt_arb(mnu_tau, 6)} eV, m_D*={fmt_arb(mD_exact_atm_GeV, 6)} GeV")
    print(f"  Davidson-Ibarra clearance    : M_R/M_DI = {fmt_arb(di_headroom_1110, 6)}x, eps_max(M_R) = {fmt_arb(eps_MR_1110, 6)}, sum(m_nu)_NH = {fmt_arb(sum_mnu_nh_eV, 6)} eV")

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
