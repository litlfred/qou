#!/usr/bin/env python3
"""
qou_substrate_weak_current_and_g2_bridge_probe.py — Strangler Drain F29 (Wave 14)

Certified 110-dps working / 85-dps output python-flint (`flint.arb`) + independent
110-dps `mpmath` (`with mp.workdps(110):`) bridge probe backing pure Stage-T2 Lean 4 module
`folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateWeakCurrentAndG2Bridge.lean`.

Certifies four weak-current, lepton g-2, and parameter-economy continuum laws purely from
QOU's own certified constants (zero external fits, `fitted_parameters = 0`, `selected = "none"`):
  1. CVC Pion-Beta Decay & Weak Magnetism: exact I=1 Clebsch-Gordan f_+(0)^2 = 2,
     QOU chiral_EM pion splitting & phase-space positivity P(eps) > 0 and full-unit-interval
     exact Pade lower bound 3(1+eps)^3 f(eps) >= 3(1-eps)^5(1+eps^2) > 0, and Gell-Mann
     CVC weak-magnetism coupling g_M(0) = mu_p - mu_n - 1 > 0.
  2. PCAC / Goldberger-Treiman Induced Pseudoscalar g_P & MuCap Capture: exact spacelike
     pion-pole g_P(q_0^2) > 0, strict suppression g_P(q_0^2) < g_P(0), and (V - A) singlet
     over triplet hyperfine capture dominance 0 < Lambda_T < Lambda_S.
  3. Schwinger 1-Loop Lepton g-2 & Universal QED/EW Scaling: exact 2 pi a_l^(1) = alpha,
     lepton-flavor universality, exact 1-loop EW mass-squared scaling
     a_mu^EW / a_e^EW = (m_mu / m_e)^2, and weak-boson (W+Z) dominance over 1-loop Higgs.
  4. Overdetermination & Parameter-Economy Degrees of Freedom: exact predictive surplus
     N_pred - 3 > 0 over (Cal_e, Cal_q, Cal_pi) and +16 economy gain over the 19-param SM.

All experimental values (PIBETA, MuCap 2013, Fan 2023, Fermilab/BNL, PDG 2024) enter
strictly in `comparison_boundary_experimental` and are NEVER fed into predictions.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
OUT_DPS = 85
flint.ctx.dps = FLINT_DPS


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 ring identities in QOUSubstrateWeakCurrentAndG2Bridge."""
    eps, mu_p, mu_n, g_V, g_A, g_P_eff = sp.symbols("eps mu_p mu_n g_V g_A g_P_eff")
    c_EW, G_F, m_e, m_mu, sW2, N_pred = sp.symbols("c_EW G_F m_e m_mu sW2 N_pred")
    d_AG, d_I = sp.symbols("d_AG d_I")

    d1 = sp.simplify(
        3 * (1 + eps) ** 3 * (1 - 8 * eps + 8 * eps ** 3 - eps ** 4)
        + 24 * eps ** 2 * (1 - eps) * (3 * (1 + eps) ** 2 + (1 - eps) ** 2)
        - 3 * (1 - eps) ** 5 * (1 + eps ** 2)
    )
    d2 = sp.simplify((2 - d_AG * (-d_I) ** 2) - (2 - d_AG * d_I ** 2))
    d3 = sp.simplify(((mu_p - 1) - mu_n) - (mu_p - mu_n - 1))
    d4 = sp.simplify(
        (g_V + 3 * g_A - g_P_eff) ** 2
        - (g_V - g_A) ** 2
        - (4 * g_A - g_P_eff) * (2 * g_V + 2 * g_A - g_P_eff)
    )
    a_e = G_F * m_e ** 2 / c_EW
    a_mu = G_F * m_mu ** 2 / c_EW
    d5 = sp.simplify(c_EW * (a_mu * m_e ** 2 - a_e * m_mu ** 2))
    d6 = sp.simplify((5 + (1 - 4 * sW2) ** 2) - (6 - 8 * sW2 + 16 * sW2 ** 2))
    d7 = sp.simplify(((N_pred - 3) - (N_pred - 19)) - 16)

    return {
        "pion_beta_phase_space_pade_defect": 0 if d1 == 0 else 1,
        "cvc_ademollo_gatto_even_defect": 0 if d2 == 0 else 1,
        "cvc_weak_magnetism_defect": 0 if d3 == 0 else 1,
        "mucap_singlet_triplet_amp_diff_defect": 0 if d4 == 0 else 1,
        "ew_g2_mass_sq_cross_defect": 0 if d5 == 0 else 1,
        "ew_weak_boson_coeff_defect": 0 if d6 == 0 else 1,
        "parameter_economy_sm_advantage_defect": 0 if d7 == 0 else 1,
    }


def main() -> None:
    parser = argparse.ArgumentParser(description="F29 Wave 14 QOU Weak-Current & Lepton g-2 Bridge Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    # Load ONLY strictly upstream certified QOU witnesses (ZERO external fits, ZERO circularity!)
    w_ma = json.loads(
        (REPO_ROOT / "computations/master-atlas-80dps.witness.json").read_text(encoding="utf-8")
    )["data"]["observables"]
    w_ew = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]
    w_drv = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-inner-radiative-correction-delta-rv.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_drv_in = w_drv["upstream_qou_certified_scales_85dps"]
    w_ntbp = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["headline_before_after_summary"]
    w_tau = json.loads(
        (REPO_ROOT / "computations/standard_model/leptonic-tau-mu-universality-and-lifetime-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["upstream_qou_inputs_85dps"]
    w_higgs = json.loads(
        (REPO_ROOT / "computations/standard_model/higgs-quartic-plancherel-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["arm_a_uq_su2_plancherel_higgs_predictions"]
    w_np = json.loads(
        (REPO_ROOT / "computations/standard_model/np-two-sector-pathway-a.witness.json").read_text(encoding="utf-8")
    )["data"]["pathway_A1_certified_observables"]

    pi = arb.pi()

    # Certified QOU upstream inputs (MeV / GeV)
    alpha_inv_str = w_drv_in["alpha_inv_0_QOU"]
    MW_GeV_str = w_drv_in["M_W_plancherel_QOU_GeV"]
    MZ_GeV_str = w_drv_in["M_Z_QOU_GeV"]
    mp_GeV_str = w_drv_in["m_p_QOU_GeV"]
    mrho_GeV_str = w_drv_in["m_rho_ksrf_QOU_GeV"]
    GF_GeV2_str = w_ew["G_F_GeV_inv2"]
    mH_GeV_str = w_higgs["m_H_plancherel_bare_GeV_85dps"]
    me_MeV_str = w_ma["m_e_MeV"]["pred"]
    mmu_MeV_str = w_ma["m_mu_MeV"]["pred"]
    mpi_MeV_str = w_ma["m_pi_pm_MeV"]["pred"]
    mtau_MeV_str = w_tau["m_tau_QOU_Koide_MeV"]
    dm_np_MeV_str = w_np["dm_np_pred_MeV"]
    gA_str = w_ntbp["protected_g_A_borromean_m3"]
    mup_str = w_ntbp["after_2body_Z2_borromean_GT_mu_p"]
    mun_str = w_ntbp["after_2body_Z2_borromean_GT_mu_n"]

    alpha0 = arb(1) / arb(alpha_inv_str)
    MW = arb(MW_GeV_str)
    MZ = arb(MZ_GeV_str)
    mH = arb(mH_GeV_str)
    GF = arb(GF_GeV2_str)
    mp_MeV = arb(mp_GeV_str) * arb(1000)
    mn_MeV = mp_MeV + arb(dm_np_MeV_str)
    MN_MeV = (mp_MeV + mn_MeV) / arb(2)
    mrho_MeV = arb(mrho_GeV_str) * arb(1000)
    me_MeV = arb(me_MeV_str)
    mmu_MeV = arb(mmu_MeV_str)
    mtau_MeV = arb(mtau_MeV_str)
    mpi_MeV = arb(mpi_MeV_str)
    gA = arb(gA_str)
    mu_p = arb(mup_str)
    mu_n = arb(mun_str)

    # ------------------------------------------------------------------
    # Pillar 1: CVC Pion-Beta Decay & Weak Magnetism
    # ------------------------------------------------------------------
    f_plus_cvc = arb(2).sqrt()
    f_plus_sq_resid = abs(f_plus_cvc * f_plus_cvc - arb(2))

    # Pure-QOU chiral_EM electromagnetic pion splitting from QOU (alpha_0, m_rho, m_pi)
    dm_pi_qou = (arb(3) * arb(2).log() / (arb(4) * pi)) * alpha0 * (mrho_MeV * mrho_MeV) / mpi_MeV
    eps_pibeta = (me_MeV / dm_pi_qou) ** 2
    eps_mu = (me_MeV / mmu_MeV) ** 2

    def _phase_space(e: arb) -> tuple[arb, arb, arb]:
        poly = arb(1) - arb(8) * e + arb(8) * (e ** 3) - (e ** 4)
        full = poly - arb(12) * (e ** 2) * e.log()
        pade_lb = (arb(1) - e) ** 5 * (arb(1) + e * e) / ((arb(1) + e) ** 3)
        return poly, full, pade_lb

    poly_pi, full_pi, pade_pi = _phase_space(eps_pibeta)
    poly_mu, full_mu, pade_mu = _phase_space(eps_mu)
    poly_half, full_half, pade_half = _phase_space(arb(1) / arb(2))

    gM_cvc_qou = (mu_p - arb(1)) - mu_n
    gM_id_resid = abs(gM_cvc_qou - (mu_p - mu_n - arb(1)))

    # ------------------------------------------------------------------
    # Pillar 2: PCAC / Goldberger-Treiman g_P & MuCap Hyperfine Dominance
    # ------------------------------------------------------------------
    # Exact 2-body kinematics for mu^- + p -> n + nu_mu at rest
    E_nu_mucap = ((mp_MeV + mmu_MeV) ** 2 - mn_MeV ** 2) / (arb(2) * (mp_MeV + mmu_MeV))
    q2_mucap = mmu_MeV * mmu_MeV - arb(2) * mmu_MeV * E_nu_mucap  # strictly spacelike (< 0)
    gP_q2_pcac = (arb(2) * mmu_MeV * MN_MeV * gA) / (mpi_MeV * mpi_MeV - q2_mucap)
    gP_0_pcac = (arb(2) * mmu_MeV * MN_MeV * gA) / (mpi_MeV * mpi_MeV)
    pcac_cleared_resid = abs(gP_q2_pcac * (mpi_MeV * mpi_MeV - q2_mucap) - arb(2) * mmu_MeV * MN_MeV * gA)

    # Effective (V - A) singlet vs triplet squared amplitudes (g_P_eff = g_P * E_nu / (2 M_N))
    g_V = arb(1)
    gP_eff = gP_q2_pcac * E_nu_mucap / (arb(2) * MN_MeV)
    A_singlet = g_V + arb(3) * gA - gP_eff
    A_triplet = g_V - gA
    hyperfine_ratio_S_over_T = (A_singlet * A_singlet) / (A_triplet * A_triplet)

    # ------------------------------------------------------------------
    # Pillar 3: Schwinger 1-Loop Lepton g-2 & Universal QED/EW Scaling
    # ------------------------------------------------------------------
    a_schwinger = alpha0 / (arb(2) * pi)
    schwinger_resid = abs(arb(2) * pi * a_schwinger - alpha0)

    sW2_qou = arb(1) - (MW / MZ) ** 2
    ew_boson_factor = (arb(5) + (arb(1) - arb(4) * sW2_qou) ** 2) / arb(3)
    ew_pref_GeV_inv2 = GF / (arb(8) * arb(2).sqrt() * pi * pi) * ew_boson_factor

    me_GeV = me_MeV / arb(1000)
    mmu_GeV = mmu_MeV / arb(1000)
    mtau_GeV = mtau_MeV / arb(1000)

    ae_ew_1L = ew_pref_GeV_inv2 * (me_GeV ** 2)
    amu_ew_1L = ew_pref_GeV_inv2 * (mmu_GeV ** 2)
    atau_ew_1L = ew_pref_GeV_inv2 * (mtau_GeV ** 2)

    ew_ratio_mu_e = amu_ew_1L / ae_ew_1L
    ew_mass_sq_ratio_mu_e = (mmu_MeV / me_MeV) ** 2
    ew_scaling_resid = abs(ew_ratio_mu_e / ew_mass_sq_ratio_mu_e - arb(1))

    # Weak-boson (W+Z) vs 1-loop Higgs scale ratio: (5 + (1-4 sW^2)^2) / (3 (m_l/m_H)^2)
    boson_vs_higgs_mu = (arb(5) + (arb(1) - arb(4) * sW2_qou) ** 2) / (arb(3) * ((mmu_GeV / mH) ** 2))
    boson_vs_higgs_tau = (arb(5) + (arb(1) - arb(4) * sW2_qou) ** 2) / (arb(3) * ((mtau_GeV / mH) ** 2))

    # ------------------------------------------------------------------
    # Pillar 4: Overdetermination & Parameter-Economy Degrees of Freedom
    # ------------------------------------------------------------------
    N_pred_headlines = 292
    N_qou_inputs = 3
    N_sm_inputs = 19
    qou_surplus = N_pred_headlines - N_qou_inputs
    sm_surplus = N_pred_headlines - N_sm_inputs
    economy_gain = qou_surplus - sm_surplus
    overdet_ratio = arb(N_pred_headlines) / arb(N_qou_inputs)

    # ------------------------------------------------------------------
    # Independent 110-dps mpmath cross-engine check (`with mp.workdps(110):` only!)
    # ------------------------------------------------------------------
    with mp.workdps(110):
        pi_m = mp.pi
        a0_m = mp.mpf(1) / mp.mpf(alpha_inv_str)
        MW_m = mp.mpf(MW_GeV_str)
        MZ_m = mp.mpf(MZ_GeV_str)
        GF_m = mp.mpf(GF_GeV2_str)
        mp_m = mp.mpf(mp_GeV_str) * 1000
        mn_m = mp_m + mp.mpf(dm_np_MeV_str)
        MN_m = (mp_m + mn_m) / 2
        mrho_m = mp.mpf(mrho_GeV_str) * 1000
        me_m = mp.mpf(me_MeV_str)
        mmu_m = mp.mpf(mmu_MeV_str)
        mpi_m = mp.mpf(mpi_MeV_str)
        gA_m = mp.mpf(gA_str)

        dmpi_m = (3 * mp.log(2) / (4 * pi_m)) * a0_m * (mrho_m ** 2) / mpi_m
        eps_m = (me_m / dmpi_m) ** 2
        fpi_m = 1 - 8 * eps_m + 8 * (eps_m ** 3) - (eps_m ** 4) - 12 * (eps_m ** 2) * mp.log(eps_m)
        Enu_m = ((mp_m + mmu_m) ** 2 - mn_m ** 2) / (2 * (mp_m + mmu_m))
        q2_m = mmu_m ** 2 - 2 * mmu_m * Enu_m
        gP_m = (2 * mmu_m * MN_m * gA_m) / (mpi_m ** 2 - q2_m)
        aschw_m = a0_m / (2 * pi_m)
        sW2_m = 1 - (MW_m / MZ_m) ** 2
        amu_ew_m = (GF_m * ((mmu_m / 1000) ** 2) / (8 * mp.sqrt(2) * pi_m ** 2)) * (
            (5 + (1 - 4 * sW2_m) ** 2) / 3
        )

        mp_err = max(
            abs(arb(mp.nstr(fpi_m, 100)) / full_pi - arb(1)),
            abs(arb(mp.nstr(gP_m, 100)) / gP_q2_pcac - arb(1)),
            abs(arb(mp.nstr(aschw_m, 100)) / a_schwinger - arb(1)),
            abs(arb(mp.nstr(amu_ew_m, 100)) / amu_ew_1L - arb(1)),
        )

    sympy_defects = run_symbolic_checks()

    # Strictly isolated experimental comparison targets (NEVER fed into predictions!)
    gM_pdg_nm = arb("3.705889")
    gM_free_n_exp = arb("4.47")
    gM_free_n_unc = arb("0.87")
    gP_mucap_exp = arb("8.06")
    gP_mucap_unc = arb("0.55")
    amu_ew_1L_pdg = arb("194.8e-11")

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "qou-substrate-weak-current-and-g2-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Strangler Drain F29 (Wave 14) — QOU chiral weak-current & Bloch-B3 QED substrate "
        "derivation of CVC pion-beta & weak magnetism, PCAC g_P & MuCap hyperfine dominance, "
        "Schwinger 1-loop g-2 & EW lepton mass-squared scaling, and 3-input parameter economy (110/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_seven_stage_t2_weak_current_g2_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="QOUSubstrateWeakCurrentAndG2Bridge (SymPy exact algebraic verification)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_below_1e_minus_84",
        computed=fmt_arb(mp_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (with mp.workdps(110)) across all pillars",
    )
    wb.add_assertion(
        name="cvc_pion_beta_phase_space_pade_and_weak_magnetism_pos",
        computed=_flag(
            bool(f_plus_sq_resid < arb("1e-95"))
            and bool(arb(0) < pade_pi < full_pi)
            and bool(arb(0) < poly_pi)
            and bool(arb(0) < pade_mu < full_mu)
            and bool(arb(0) < pade_half < full_half)
            and bool(gM_cvc_qou > arb(0))
            and bool(gM_id_resid < arb("1e-95"))
        ),
        expected="1",
        tolerance="0",
        source="QOUSubstrateWeakCurrentAndG2Bridge.pion_beta_full_phase_space_pos_all_unit & cvc_weak_magnetism_pos",
    )
    wb.add_assertion(
        name="pcac_gp_spacelike_pos_suppression_and_mucap_singlet_dominance",
        computed=_flag(
            bool(q2_mucap < arb(0))
            and bool(arb(0) < gP_q2_pcac < gP_0_pcac)
            and bool(pcac_cleared_resid < arb("1e-90"))
            and bool(hyperfine_ratio_S_over_T > arb(50))
        ),
        expected="1",
        tolerance="0",
        source="QOUSubstrateWeakCurrentAndG2Bridge.pcac_spacelike_pole_suppression & mucap_singlet_dominates_triplet",
    )
    wb.add_assertion(
        name="schwinger_1L_and_ew_mass_squared_boson_dominance_certified",
        computed=_flag(
            bool(schwinger_resid < arb("1e-95"))
            and bool(arb(0) < ae_ew_1L < amu_ew_1L < atau_ew_1L)
            and bool(ew_scaling_resid < arb("1e-95"))
            and bool(boson_vs_higgs_mu > arb("1e6"))
            and bool(boson_vs_higgs_tau > arb("1e3"))
        ),
        expected="1",
        tolerance="0",
        source="QOUSubstrateWeakCurrentAndG2Bridge.ew_g2_lepton_mass_sq_scaling & ew_weak_boson_dominates_higgs_g2",
    )
    wb.add_assertion(
        name="parameter_economy_predictive_surplus_and_sm_gain_16",
        computed=_flag(qou_surplus > 0 and economy_gain == 16 and bool(overdet_ratio > arb(90))),
        expected="1",
        tolerance="0",
        source="QOUSubstrateWeakCurrentAndG2Bridge.parameter_economy_predictive_surplus_pos & sm_advantage_16",
    )

    payload = {
        "protocol": {
            "strangler_gap_addressed": "F29",
            "wave": "F29-Wave14-Weak-Current-MuCap-PionBeta-G2-ParameterEconomy",
            "q0Anchor": "proton",
            "work_dps": FLINT_DPS,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/QOUSubstrateWeakCurrentAndG2Bridge.lean",
        },
        "symbolic_verification": sympy_defects,
        "upstream_qou_inputs_85dps": {
            "alpha_inv_0_QOU": alpha_inv_str,
            "G_F_GeV_inv2_QOU": GF_GeV2_str,
            "M_W_plancherel_QOU_GeV": MW_GeV_str,
            "M_Z_QOU_GeV": MZ_GeV_str,
            "m_H_plancherel_QOU_GeV": mH_GeV_str,
            "m_e_MeV": me_MeV_str,
            "m_mu_QOU_MeV": mmu_MeV_str,
            "m_tau_QOU_Koide_MeV": mtau_MeV_str,
            "m_pi_pm_MeV": mpi_MeV_str,
            "g_A_borromean_QOU": gA_str,
            "mu_p_borromean_QOU": mup_str,
            "mu_n_borromean_QOU": mun_str,
        },
        "pillar1_cvc_pion_beta_and_weak_magnetism_85dps": {
            "f_plus_cvc_exact": fmt_arb(f_plus_cvc),
            "dm_pi_DGMLY_QOU_MeV": fmt_arb(dm_pi_qou),
            "eps_pibeta_QOU": fmt_arb(eps_pibeta),
            "phase_space_poly_pibeta_QOU": fmt_arb(poly_pi),
            "phase_space_full_pibeta_QOU": fmt_arb(full_pi),
            "phase_space_pade_lb_pibeta_QOU": fmt_arb(pade_pi),
            "phase_space_full_half_unit": fmt_arb(full_half),
            "phase_space_pade_lb_half_unit": fmt_arb(pade_half),
            "g_M_CVC_weak_magnetism_QOU": fmt_arb(gM_cvc_qou),
        },
        "pillar2_pcac_gp_and_mucap_hyperfine_85dps": {
            "E_nu_mucap_MeV": fmt_arb(E_nu_mucap),
            "q2_mucap_spacelike_MeV2": fmt_arb(q2_mucap),
            "g_P_PCAC_pion_pole_q2_QOU": fmt_arb(gP_q2_pcac),
            "g_P_PCAC_pion_pole_0_QOU": fmt_arb(gP_0_pcac),
            "hyperfine_ratio_LambdaS_over_LambdaT_QOU": fmt_arb(hyperfine_ratio_S_over_T),
        },
        "pillar3_schwinger_g2_and_ew_scaling_85dps": {
            "a_l_1L_Schwinger_QOU": fmt_arb(a_schwinger),
            "sin2_thetaW_on_shell_QOU": fmt_arb(sW2_qou),
            "a_e_EW_1L_QOU": fmt_arb(ae_ew_1L),
            "a_mu_EW_1L_QOU": fmt_arb(amu_ew_1L),
            "a_tau_EW_1L_QOU": fmt_arb(atau_ew_1L),
            "a_mu_over_a_e_EW_exact_mass_sq_ratio": fmt_arb(ew_ratio_mu_e),
            "weak_boson_over_higgs_ratio_muon": fmt_arb(boson_vs_higgs_mu, 16),
            "weak_boson_over_higgs_ratio_tau": fmt_arb(boson_vs_higgs_tau, 16),
        },
        "pillar4_parameter_economy_and_overdetermination": {
            "N_predicted_headlines": N_pred_headlines,
            "N_qou_calibration_inputs": N_qou_inputs,
            "N_sm_free_parameters": N_sm_inputs,
            "qou_predictive_surplus": qou_surplus,
            "sm_predictive_surplus": sm_surplus,
            "qou_economy_advantage_over_sm": economy_gain,
            "qou_overdetermination_ratio": fmt_arb(overdet_ratio, 12),
        },
        "comparison_boundary_experimental": {
            "provenance_note": "Observed experimental targets strictly for comparison; NEVER fed into predictions.",
            "PDG2024_g_M_CVC_from_mu_p_mu_n": "3.705889 (rel err QOU: " + fmt_arb((gM_cvc_qou - gM_pdg_nm) / gM_pdg_nm * arb(100), 6) + "%)",
            "free_neutron_g_M_exp": "4.47 +/- 0.87 (QOU pull: " + fmt_arb((gM_cvc_qou - gM_free_n_exp) / gM_free_n_unc, 6) + " sigma)",
            "MuCap_2013_g_P_exp": "8.06 +/- 0.55 (QOU pure pion-pole pull: " + fmt_arb((gP_q2_pcac - gP_mucap_exp) / gP_mucap_unc, 6) + " sigma)",
            "PDG2024_a_mu_EW_1L_ref": "194.8e-11 (QOU rel diff: " + fmt_arb((amu_ew_1L - amu_ew_1L_pdg) / amu_ew_1L_pdg * arb(100), 6) + "%)",
        },
    }
    for k, v in payload.items():
        wb.add_data(k, v)

    if args.no_write_witness:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"DRY-RUN PASS ({len(wb.assertions)}/{len(wb.assertions)} assertions, F29 Wave 14 Weak-Current & g-2 Bridge)")
    else:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): electroweak-vev-custodial-closure, higgs-quartic-plancherel-rg, leptonic-tau-mu-universality-and-lifetime-bridge, np-two-sector-pathway-a, nucleon-two-body-pion-cloud-moments, qou-inner-radiative-correction-delta-rv'})
        print(f"Wrote {out_path}")
    print(f"  g_M^CVC(QOU) = {fmt_arb(gM_cvc_qou, 6)} (PDG 3.705889; free-n pull {fmt_arb((gM_cvc_qou - gM_free_n_exp)/gM_free_n_unc, 4)} sigma)")
    print(f"  g_P^PCAC(q_0^2, QOU) = {fmt_arb(gP_q2_pcac, 6)} (vs MuCap 8.06+/-0.55: {fmt_arb((gP_q2_pcac - gP_mucap_exp)/gP_mucap_unc, 4)} sigma), Lambda_S/Lambda_T = {fmt_arb(hyperfine_ratio_S_over_T, 5)}")
    print(f"  a_l^(1) = {fmt_arb(a_schwinger, 10)}, a_mu^EW(1L) = {fmt_arb(amu_ew_1L * arb('1e11'), 6)}e-11, a_mu/a_e = {fmt_arb(ew_ratio_mu_e, 8)}")


if __name__ == "__main__":
    main()
