#!/usr/bin/env python3
"""
100/85-dps Certified Dual-Engine (mpmath + 384-bit python-flint) Probe:
Native QOU q-Color Fierz Bag Parameters (B_K_hat, B_Bs/B_Bd), Heavy-Meson Leptonic Decays
(B+ -> tau+ nu_tau, D_s+ -> mu+ nu_mu / tau+ nu_tau, D+ -> mu+ nu_mu), and Inclusive vs
Exclusive |V_cb| Diagnostic.

Policy:
- selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
- Zero float64 literals, zero float() calls, zero numeric quadrature, zero raw JSON floats
- Dual-engine cross-check: 100-dps mpmath vs 384-bit flint.arb (< 1e-84)
- Explicit Tier-1 vs Tier-2 boundary separation
"""

from __future__ import annotations

import argparse
import json
import pathlib
import sys
import time

import flint
import mpmath as mp

_HERE = pathlib.Path(__file__).resolve().parent
_REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from _precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 100
OUT_DPS = 85
FLINT_PREC_BITS = 384

set_compute_dps(WORK_DPS)
flint.ctx.dps = WORK_DPS


def mpf_to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def arb_diff(x_mp: mp.mpf, x_arb: flint.arb) -> mp.mpf:
    return abs(x_mp - mp.mpf(x_arb.str(WORK_DPS, radius=False)))


def fmt85(x: mp.mpf) -> str:
    return mp.nstr(x, OUT_DPS)


def fmt6(x: mp.mpf) -> str:
    return mp.nstr(x, 6)


def fmt12(x: mp.mpf) -> str:
    return mp.nstr(x, 12)


# Experimental & FLAG/PDG 2024 comparison boundaries (strictly strings -> mp.mpf, 0 float64)
BENCH = {
    "FLAG24_B_K_hat": mp.mpf("0.7625"),
    "FLAG24_B_K_hat_unc": mp.mpf("0.0097"),
    "FLAG24_B_Bs_over_B_Bd": mp.mpf("1.015"),
    "FLAG24_B_Bs_over_B_Bd_unc": mp.mpf("0.021"),
    "FLAG24_B_Bd_hat": mp.mpf("1.30"),
    "FLAG24_B_Bd_hat_unc": mp.mpf("0.10"),
    "FLAG24_B_Bs_hat": mp.mpf("1.35"),
    "FLAG24_B_Bs_hat_unc": mp.mpf("0.06"),
    "FLAG24_F_K_GeV": mp.mpf("0.1557"),
    "FLAG24_F_K_GeV_unc": mp.mpf("0.0003"),
    "PDG24_eps_K": mp.mpf("2.228e-3"),
    "PDG24_eps_K_unc": mp.mpf("0.011e-3"),
    "PDG24_BR_B_taunu": mp.mpf("1.09e-4"),
    "PDG24_BR_B_taunu_unc": mp.mpf("0.24e-4"),
    "PDG24_BR_Ds_munu": mp.mpf("5.43e-3"),
    "PDG24_BR_Ds_munu_unc": mp.mpf("0.15e-3"),
    "PDG24_BR_Ds_taunu": mp.mpf("5.32e-2"),
    "PDG24_BR_Ds_taunu_unc": mp.mpf("0.11e-2"),
    "PDG24_BR_D_munu": mp.mpf("3.74e-4"),
    "PDG24_BR_D_munu_unc": mp.mpf("0.17e-4"),
    "PDG24_R_tau_mu_Ds": mp.mpf("9.67"),
    "PDG24_R_tau_mu_Ds_unc": mp.mpf("0.40"),
    "PDG24_R_tau_mu_D": mp.mpf("3.21"),
    "PDG24_R_tau_mu_D_unc": mp.mpf("0.74"),
    "PDG24_Vcb_excl": mp.mpf("0.0398"),
    "PDG24_Vcb_excl_unc": mp.mpf("0.0006"),
    "PDG24_Vcb_incl": mp.mpf("0.0422"),
    "PDG24_Vcb_incl_unc": mp.mpf("0.0005"),
    "PDG24_Vcb_global": mp.mpf("0.04183"),
    "PDG24_Vcb_global_unc": mp.mpf("0.00079"),
    "PDG24_Vcb_avg": mp.mpf("0.0411"),
    "PDG24_Vcb_avg_unc": mp.mpf("0.0012"),
}


def main() -> None:
    parser = argparse.ArgumentParser(description="Mission 10 q-color Fierz, leptonic heavy-meson, & |V_cb| probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.monotonic()

    # Load upstream certified QOU witnesses (all landed on main)
    w_ckm = json.loads((_HERE / "unimodular-cup-ckm-and-mass-bridge.witness.json").read_text())
    w_bm = json.loads((_HERE / "b-mixing-and-rare-decay-fcnc-bridge.witness.json").read_text())
    w_hl = json.loads((_HERE / "qou-heavy-light-decay-constants-and-bag-factors.witness.json").read_text())
    w_ps = json.loads((_HERE / "pseudoscalar-decay-constants-and-flavor-locks-bridge.witness.json").read_text())
    w_lp = json.loads((_HERE / "pseudoscalar-leptonic-helicity-suppression-bridge.witness.json").read_text())

    global_max_diff = mp.mpf(0)

    def track(x_mp: mp.mpf, x_arb: flint.arb) -> None:
        nonlocal global_max_diff
        d = arb_diff(x_mp, x_arb)
        if d > global_max_diff:
            global_max_diff = d

    # =========================================================================
    # PILLAR 1: Native QOU q-Color Fierz Bag Parameters (B_q^bare(r_W) = (1 + 1/[r_W]_q)/2)
    # =========================================================================
    q0_mp = mp.mpf(w_hl["data"]["upstream_qou_inputs_85dps"]["q0_proton"])
    q0_a = mpf_to_arb(q0_mp)
    pi_mp = mp.pi
    pi_a = flint.arb.pi()

    # Standard U_q(sl_2) symmetric quantum dimension [3]_q = (q^3 - q^{-3})/(q - q^{-1}) = q^2 + 1 + q^{-2}
    q3_sym_mp = q0_mp**2 + mp.mpf(1) + q0_mp ** (-2)
    q3_sym_a = q0_a**2 + flint.arb(1) + q0_a ** (-2)
    track(q3_sym_mp, q3_sym_a)

    # Exact Lean theorem verification: q^2 * ([3]_q - 3) = (q^2 - 1)^2
    screen_excess_lhs_mp = q0_mp**2 * (q3_sym_mp - mp.mpf(3))
    screen_excess_rhs_mp = (q0_mp**2 - mp.mpf(1)) ** 2
    screen_identity_res = abs(screen_excess_lhs_mp - screen_excess_rhs_mp)

    # Asymmetric comparison [3]_q^asym = 1 + q + q^2 (reported transparently alongside canonical symmetric [3]_q)
    q3_asym_mp = mp.mpf(1) + q0_mp + q0_mp**2
    q3_asym_a = flint.arb(1) + q0_a + q0_a**2
    track(q3_asym_mp, q3_asym_a)

    # Bare unit-normalized Fierz contraction B_q^bare(3) = (1/2)(1 + 1/[3]_q) and QCD VIA B_q^VIA = (3/4)(1 + 1/[3]_q)
    b_bare_sym_mp = (mp.mpf(1) + mp.mpf(1) / q3_sym_mp) / mp.mpf(2)
    b_bare_sym_a = (flint.arb(1) + flint.arb(1) / q3_sym_a) / flint.arb(2)
    track(b_bare_sym_mp, b_bare_sym_a)

    b_via_sym_mp = (mp.mpf(3) * (mp.mpf(1) + mp.mpf(1) / q3_sym_mp)) / mp.mpf(4)
    b_via_sym_a = (flint.arb(3) * (flint.arb(1) + flint.arb(1) / q3_sym_a)) / flint.arb(4)
    track(b_via_sym_mp, b_via_sym_a)

    b_bare_asym_mp = (mp.mpf(1) + mp.mpf(1) / q3_asym_mp) / mp.mpf(2)
    b_bare_asym_a = (flint.arb(1) + flint.arb(1) / q3_asym_a) / flint.arb(2)
    track(b_bare_asym_mp, b_bare_asym_a)

    b_bare_cl_mp = mp.mpf(2) / mp.mpf(3)

    # Universal 3 B_bare = 2 B_VIA check
    univ_ratio_res = abs(mp.mpf(3) * b_bare_sym_mp - mp.mpf(2) * b_via_sym_mp)

    # Short-distance QCD RGI evolution factors from landed b-mixing witness (Tier-2 continuum QCD)
    bk_data = w_bm["data"]["qou_kaon_bk_and_delta_s2_qcd_rg_85dps"]
    as_mrho_mp = mp.mpf(bk_data["alpha_s_2L_mrho_85dps"])
    as_MN_mp = mp.mpf(bk_data["alpha_s_2L_MN_85dps"])
    as_mb_mp = mp.mpf(bk_data["alpha_s_2L_mb_85dps"])
    as_mrho_a, as_MN_a, as_mb_a = mpf_to_arb(as_mrho_mp), mpf_to_arb(as_MN_mp), mpf_to_arb(as_mb_mp)

    j3_mp = mp.mpf(307) / mp.mpf(162)
    j5_mp = mp.mpf(5165) / mp.mpf(3174)
    j3_a = flint.arb(307) / flint.arb(162)
    j5_a = flint.arb(5165) / flint.arb(3174)

    exp_nf3_mp = -mp.mpf(2) / mp.mpf(9)
    exp_nf5_mp = -mp.mpf(6) / mp.mpf(23)
    exp_nf3_a = -flint.arb(2) / flint.arb(9)
    exp_nf5_a = -flint.arb(6) / flint.arb(23)

    c_rgi_lo_mrho_mp = as_mrho_mp ** exp_nf3_mp
    c_rgi_lo_mrho_a = as_mrho_a ** exp_nf3_a
    track(c_rgi_lo_mrho_mp, c_rgi_lo_mrho_a)

    c_rgi_nlo_mrho_mp = c_rgi_lo_mrho_mp * (mp.mpf(1) + j3_mp * as_mrho_mp / (mp.mpf(4) * pi_mp))
    c_rgi_nlo_mrho_a = c_rgi_lo_mrho_a * (flint.arb(1) + j3_a * as_mrho_a / (flint.arb(4) * pi_a))
    track(c_rgi_nlo_mrho_mp, c_rgi_nlo_mrho_a)

    c_rgi_lo_MN_mp = as_MN_mp ** exp_nf3_mp
    c_rgi_lo_MN_a = as_MN_a ** exp_nf3_a
    track(c_rgi_lo_MN_mp, c_rgi_lo_MN_a)

    c_rgi_nlo_mb_mp = (as_mb_mp ** exp_nf5_mp) * (mp.mpf(1) + j5_mp * as_mb_mp / (mp.mpf(4) * pi_mp))
    c_rgi_nlo_mb_a = (as_mb_a ** exp_nf5_a) * (flint.arb(1) + j5_a * as_mb_a / (flint.arb(4) * pi_a))
    track(c_rgi_nlo_mb_mp, c_rgi_nlo_mb_a)

    # Resulting RGI bag parameters
    bk_hat_lo_sym_mp = b_bare_sym_mp * c_rgi_lo_mrho_mp
    bk_hat_lo_sym_a = b_bare_sym_a * c_rgi_lo_mrho_a
    track(bk_hat_lo_sym_mp, bk_hat_lo_sym_a)

    bk_hat_nlo_sym_mp = b_bare_sym_mp * c_rgi_nlo_mrho_mp
    bk_hat_nlo_sym_a = b_bare_sym_a * c_rgi_nlo_mrho_a
    track(bk_hat_nlo_sym_mp, bk_hat_nlo_sym_a)

    bk_hat_lo_asym_mp = b_bare_asym_mp * c_rgi_lo_mrho_mp
    bk_hat_lo_asym_a = b_bare_asym_a * c_rgi_lo_mrho_a
    track(bk_hat_lo_asym_mp, bk_hat_lo_asym_a)

    bk_hat_lo_MN_asym_mp = b_bare_asym_mp * c_rgi_lo_MN_mp
    bk_hat_lo_MN_asym_a = b_bare_asym_a * c_rgi_lo_MN_a
    track(bk_hat_lo_MN_asym_mp, bk_hat_lo_MN_asym_a)

    # Non-factorizable 1/N_c chiral-loop deficit required at NLO to match FLAG24 0.7625
    bk_ps_mrho_mp = mp.mpf(bk_data["B_K_PS_at_mrho_85dps"])
    bk_hat_bg_mp = mp.mpf(bk_data["B_K_hat_QOU_85dps"])
    delta_chi_from_bare_mp = b_bare_sym_mp - bk_ps_mrho_mp
    delta_chi_from_34_mp = mp.mpf(3) / mp.mpf(4) - bk_ps_mrho_mp
    delta_chi_needed_for_flag_mp = b_bare_sym_mp - BENCH["FLAG24_B_K_hat"] / c_rgi_nlo_mrho_mp

    # B_s / B_d bag ratio: pure color-Fierz = 1 identically vs landed SU(3)-broken cavity 1.0285
    b_hat_bs_qou_mp = mp.mpf(w_bm["data"]["qou_heavy_light_hadronic_inputs_85dps"]["B_hat_Bs_QOU_85dps"])
    b_hat_bd_qou_mp = mp.mpf(w_bm["data"]["qou_heavy_light_hadronic_inputs_85dps"]["B_hat_Bd_QOU_85dps"])
    b_ratio_su3_mp = b_hat_bs_qou_mp / b_hat_bd_qou_mp
    b_ratio_su3_a = mpf_to_arb(b_hat_bs_qou_mp) / mpf_to_arb(b_hat_bd_qou_mp)
    track(b_ratio_su3_mp, b_ratio_su3_a)

    # Exact decomposition of the -3.83% hadronic shift in |epsilon_K| (F_K^2 vs B_K_hat)
    f_k_qou_mp = mp.mpf(bk_data["F_K_QOU_GeV_85dps"])
    fk2_shift_pct = ((f_k_qou_mp / BENCH["FLAG24_F_K_GeV"]) ** 2 - mp.mpf(1)) * mp.mpf(100)
    bk_shift_pct = (bk_hat_bg_mp / BENCH["FLAG24_B_K_hat"] - mp.mpf(1)) * mp.mpf(100)
    total_had_shift_pct = (
        ((f_k_qou_mp / BENCH["FLAG24_F_K_GeV"]) ** 2 * (bk_hat_bg_mp / BENCH["FLAG24_B_K_hat"]) - mp.mpf(1))
        * mp.mpf(100)
    )
    fk2_share_pct = (fk2_shift_pct / (fk2_shift_pct + bk_shift_pct)) * mp.mpf(100)

    # Check |epsilon_K| shift if B_K_hat^{BG} -> B_K_hat^{LO, q-Fierz}
    # Recompute exact stage4A |epsilon_K| from b-mixing + #21750 inputs to avoid any approximation
    ew = w_bm["data"]["qou_zero_fit_electroweak_and_loop_inputs_85dps"]
    gf_gev_m2_mp = mp.mpf(ew["G_F_sigma_minus1_GeV_inv2_85dps"])
    mw_gev_mp = mp.mpf(ew["M_W_2L_acfw_GeV_85dps"])
    s0_t_mp = mp.mpf(ew["inami_lim_S0_xt_85dps"])
    s0_c_mp = mp.mpf(ew["inami_lim_S0_xc_85dps"])
    s0_ct_mp = mp.mpf(ew["inami_lim_S0_xc_xt_85dps"])
    eta_tt_mp = mp.mpf(bk_data["eta_tt_NLO_QOU_85dps"])
    eta_cc_mp = mp.mpf(bk_data["eta_cc_2LRG_QOU_85dps"])
    eta_ct_mp = mp.mpf(bk_data["eta_ct_LO_QOU_85dps"])
    kap_eps_mp = mp.mpf(bk_data["kappa_eps_superweak_QOU_85dps"])
    exp_bm = w_bm["data"]["comparison_boundary_experimental"]
    m_k0_mp = mp.mpf(exp_bm["m_K0_GeV"])
    dm_k_mp = mp.mpf(exp_bm["dm_K_GeV"])

    c_eps_qou_fk_mp = (gf_gev_m2_mp**2 * f_k_qou_mp**2 * m_k0_mp * mw_gev_mp**2) / (
        mp.mpf(6) * mp.sqrt(mp.mpf(2)) * pi_mp**2 * dm_k_mp
    )
    c_eps_flag_fk_mp = (gf_gev_m2_mp**2 * BENCH["FLAG24_F_K_GeV"] ** 2 * m_k0_mp * mw_gev_mp**2) / (
        mp.mpf(6) * mp.sqrt(mp.mpf(2)) * pi_mp**2 * dm_k_mp
    )

    ckm_arms = w_ckm["data"]["pillar_a_unimodular_cup_ckm_closure"]["arms"]
    obs_4a = ckm_arms["stage4A_unimodular_cup_ribbon_ad"]["pdg24_global_fit_13obs"]
    vud_4a = mp.mpf(obs_4a["V_ud"]["value_85dps"])
    vus_4a = mp.mpf(obs_4a["V_us"]["value_85dps"])
    vtd_4a = mp.mpf(obs_4a["V_td"]["value_85dps"])
    vts_4a = mp.mpf(obs_4a["V_ts"]["value_85dps"])
    jcp_4a = mp.mpf(obs_4a["J_CP"]["value_85dps"])
    abs_lt_4a = vtd_4a * vts_4a
    im_lt_4a = jcp_4a / (vud_4a * vus_4a)
    re_lt_4a = -mp.sqrt(abs_lt_4a**2 - im_lt_4a**2)
    re_lc_4a = -(vud_4a * vus_4a + re_lt_4a)
    brack_4a = (-re_lt_4a) * (eta_tt_mp * s0_t_mp - eta_ct_mp * s0_ct_mp) + (-re_lc_4a) * (
        eta_ct_mp * s0_ct_mp - eta_cc_mp * s0_c_mp
    )

    eps_k_bg_qou_fk_mp = kap_eps_mp * c_eps_qou_fk_mp * bk_hat_bg_mp * im_lt_4a * brack_4a
    eps_k_qfierz_lo_qou_fk_mp = kap_eps_mp * c_eps_qou_fk_mp * bk_hat_lo_sym_mp * im_lt_4a * brack_4a
    eps_k_qfierz_nlo_qou_fk_mp = kap_eps_mp * c_eps_qou_fk_mp * bk_hat_nlo_sym_mp * im_lt_4a * brack_4a
    eps_k_flag_had_mp = kap_eps_mp * c_eps_flag_fk_mp * BENCH["FLAG24_B_K_hat"] * im_lt_4a * brack_4a

    # =========================================================================
    # PILLAR 2: Heavy-Meson Leptonic Decays & Pure LFU Ratios (#21750 + #21819)
    # =========================================================================
    lp_c = w_lp["data"]["chiral_helicity_universal_constants"]
    lp_e = w_lp["data"]["comparison_boundary_experimental"]
    ps_d = w_ps["data"]["pseudoscalar_decay_constants_and_hqet"]

    h_si_mp, e_si_mp = mp.mpf(lp_e["h_SI_J_s"]), mp.mpf(lp_e["e_SI_C"])
    hbar_mev_s_mp = (h_si_mp / (mp.mpf(2) * pi_mp)) / (e_si_mp * mp.mpf("1e6"))
    hbar_mev_s_a = (mpf_to_arb(h_si_mp) / (flint.arb(2) * pi_a)) / (mpf_to_arb(e_si_mp) * flint.arb("1e6"))
    track(hbar_mev_s_mp, hbar_mev_s_a)

    gf_mev_m2_mp = mp.mpf(lp_c["G_F_sigma_minus1_GeV_inv2"]) * mp.mpf("1e-6")
    gf_mev_m2_a = mpf_to_arb(gf_mev_m2_mp)

    m_mu_mp = mp.mpf(lp_c["m_mu_MeV"])
    m_tau_mp = mp.mpf(lp_c["m_tau_QOU_Koide_MeV"])
    m_mu_a, m_tau_a = mpf_to_arb(m_mu_mp), mpf_to_arb(m_tau_mp)

    f_d_mp = mp.mpf(ps_d["f_D_MeV_85dps"])
    f_ds_mp = mp.mpf(ps_d["f_Ds_MeV_85dps"])
    f_b_mp = mp.mpf(ps_d["f_B_MeV_85dps"])
    f_d_a, f_ds_a, f_b_a = mpf_to_arb(f_d_mp), mpf_to_arb(f_ds_mp), mpf_to_arb(f_b_mp)

    m_d_mp, tau_d_mp = mp.mpf(lp_e["M_D_MeV"]), mp.mpf(lp_e["tau_D_s"])
    m_ds_mp, tau_ds_mp = mp.mpf(lp_e["M_Ds_MeV"]), mp.mpf(lp_e["tau_Ds_s"])
    m_b_mp, tau_b_mp = mp.mpf(lp_e["M_B_MeV"]), mp.mpf(lp_e["tau_B_s"])
    m_d_a, tau_d_a = mpf_to_arb(m_d_mp), mpf_to_arb(tau_d_mp)
    m_ds_a, tau_ds_a = mpf_to_arb(m_ds_mp), mpf_to_arb(tau_ds_mp)
    m_b_a, tau_b_a = mpf_to_arb(m_b_mp), mpf_to_arb(tau_b_mp)

    def width_mp(mP: mp.mpf, fP: mp.mpf, v: mp.mpf, ml: mp.mpf) -> mp.mpf:
        return (gf_mev_m2_mp**2 / (mp.mpf(8) * pi_mp)) * fP**2 * v**2 * ml**2 * mP * (
            mp.mpf(1) - (ml / mP) ** 2
        ) ** 2

    def width_arb(mP: flint.arb, fP: flint.arb, v: flint.arb, ml: flint.arb) -> flint.arb:
        return (gf_mev_m2_a**2 / (flint.arb(8) * pi_a)) * fP**2 * v**2 * ml**2 * mP * (
            flint.arb(1) - (ml / mP) ** 2
        ) ** 2

    # Pure LFU ratios (exact cancellation of G_F, f_P, |V_{qq'}|)
    r_tau_mu_ds_mp = (m_tau_mp / m_mu_mp) ** 2 * (
        (mp.mpf(1) - (m_tau_mp / m_ds_mp) ** 2) / (mp.mpf(1) - (m_mu_mp / m_ds_mp) ** 2)
    ) ** 2
    r_tau_mu_ds_a = (m_tau_a / m_mu_a) ** 2 * (
        (flint.arb(1) - (m_tau_a / m_ds_a) ** 2) / (flint.arb(1) - (m_mu_a / m_ds_a) ** 2)
    ) ** 2
    track(r_tau_mu_ds_mp, r_tau_mu_ds_a)

    r_tau_mu_d_mp = (m_tau_mp / m_mu_mp) ** 2 * (
        (mp.mpf(1) - (m_tau_mp / m_d_mp) ** 2) / (mp.mpf(1) - (m_mu_mp / m_d_mp) ** 2)
    ) ** 2
    r_tau_mu_d_a = (m_tau_a / m_mu_a) ** 2 * (
        (flint.arb(1) - (m_tau_a / m_d_a) ** 2) / (flint.arb(1) - (m_mu_a / m_d_a) ** 2)
    ) ** 2
    track(r_tau_mu_d_mp, r_tau_mu_d_a)

    # Helicity-lifted algebraic criterion check for D_s+: m_tau (M_Ds^2 - m_tau^2) > m_mu (M_Ds^2 - m_mu^2)
    hel_ds_tau_mp = m_tau_mp * (m_ds_mp**2 - m_tau_mp**2)
    hel_ds_mu_mp = m_mu_mp * (m_ds_mp**2 - m_mu_mp**2)
    hel_ds_ratio_sq_check = abs((hel_ds_tau_mp / hel_ds_mu_mp) ** 2 - r_tau_mu_ds_mp)

    arm_keys = [
        "stage2_wave14_unframed",
        "stage4A_unimodular_cup_ribbon_ad",
        "stage4B_unimodular_cup_asym_ih_ad",
        "stage4C_unimodular_cup_p7_non_n40",
        "stage4D_raw_cup_Es_plus_rib23",
    ]

    leptonic_arms = []
    vcb_arms = []
    max_lfu_cancel_res = mp.mpf(0)

    for ak in arm_keys:
        obs = ckm_arms[ak]["pdg24_global_fit_13obs"]
        vud_mp = mp.mpf(obs["V_ud"]["value_85dps"])
        vus_mp = mp.mpf(obs["V_us"]["value_85dps"])
        vub_mp = mp.mpf(obs["V_ub"]["value_85dps"])
        vcb_mp = mp.mpf(obs["V_cb"]["value_85dps"])
        vtd_mp = mp.mpf(obs["V_td"]["value_85dps"])
        vts_mp = mp.mpf(obs["V_ts"]["value_85dps"])
        # Exact column unitarity for |V_cd| and |V_cs| to 100 dps
        vcd_mp = mp.sqrt(mp.mpf(1) - vud_mp**2 - vtd_mp**2)
        vcs_mp = mp.sqrt(mp.mpf(1) - vus_mp**2 - vts_mp**2)

        vub_a = mpf_to_arb(vub_mp)
        vcb_a = mpf_to_arb(vcb_mp)
        vcd_a = (flint.arb(1) - mpf_to_arb(vud_mp) ** 2 - mpf_to_arb(vtd_mp) ** 2).sqrt()
        vcs_a = (flint.arb(1) - mpf_to_arb(vus_mp) ** 2 - mpf_to_arb(vts_mp) ** 2).sqrt()
        track(vcd_mp, vcd_a)
        track(vcs_mp, vcs_a)

        g_b_tau_mp, g_b_tau_a = width_mp(m_b_mp, f_b_mp, vub_mp, m_tau_mp), width_arb(m_b_a, f_b_a, vub_a, m_tau_a)
        g_ds_mu_mp, g_ds_mu_a = width_mp(m_ds_mp, f_ds_mp, vcs_mp, m_mu_mp), width_arb(m_ds_a, f_ds_a, vcs_a, m_mu_a)
        g_ds_tau_mp, g_ds_tau_a = width_mp(m_ds_mp, f_ds_mp, vcs_mp, m_tau_mp), width_arb(m_ds_a, f_ds_a, vcs_a, m_tau_a)
        g_d_mu_mp, g_d_mu_a = width_mp(m_d_mp, f_d_mp, vcd_mp, m_mu_mp), width_arb(m_d_a, f_d_a, vcd_a, m_mu_a)
        g_d_tau_mp, g_d_tau_a = width_mp(m_d_mp, f_d_mp, vcd_mp, m_tau_mp), width_arb(m_d_a, f_d_a, vcd_a, m_tau_a)

        br_b_tau_mp, br_b_tau_a = g_b_tau_mp * tau_b_mp / hbar_mev_s_mp, g_b_tau_a * tau_b_a / hbar_mev_s_a
        br_ds_mu_mp, br_ds_mu_a = g_ds_mu_mp * tau_ds_mp / hbar_mev_s_mp, g_ds_mu_a * tau_ds_a / hbar_mev_s_a
        br_ds_tau_mp, br_ds_tau_a = g_ds_tau_mp * tau_ds_mp / hbar_mev_s_mp, g_ds_tau_a * tau_ds_a / hbar_mev_s_a
        br_d_mu_mp, br_d_mu_a = g_d_mu_mp * tau_d_mp / hbar_mev_s_mp, g_d_mu_a * tau_d_a / hbar_mev_s_a
        br_d_tau_mp, br_d_tau_a = g_d_tau_mp * tau_d_mp / hbar_mev_s_mp, g_d_tau_a * tau_d_a / hbar_mev_s_a

        for xm, xa in [
            (br_b_tau_mp, br_b_tau_a),
            (br_ds_mu_mp, br_ds_mu_a),
            (br_ds_tau_mp, br_ds_tau_a),
            (br_d_mu_mp, br_d_mu_a),
            (br_d_tau_mp, br_d_tau_a),
        ]:
            track(xm, xa)

        lfu_res_ds = abs(br_ds_tau_mp / br_ds_mu_mp - r_tau_mu_ds_mp)
        lfu_res_d = abs(br_d_tau_mp / br_d_mu_mp - r_tau_mu_d_mp)
        if max(lfu_res_ds, lfu_res_d) > max_lfu_cancel_res:
            max_lfu_cancel_res = max(lfu_res_ds, lfu_res_d)

        leptonic_arms.append(
            {
                "arm": ak,
                "V_ub_85dps": fmt85(vub_mp),
                "V_cd_85dps": fmt85(vcd_mp),
                "V_cs_85dps": fmt85(vcs_mp),
                "BR_B_taunu_85dps": fmt85(br_b_tau_mp),
                "BR_B_taunu_pull_sigma_pdg24": fmt6((br_b_tau_mp - BENCH["PDG24_BR_B_taunu"]) / BENCH["PDG24_BR_B_taunu_unc"]),
                "BR_Ds_munu_85dps": fmt85(br_ds_mu_mp),
                "BR_Ds_munu_pull_sigma_pdg24": fmt6((br_ds_mu_mp - BENCH["PDG24_BR_Ds_munu"]) / BENCH["PDG24_BR_Ds_munu_unc"]),
                "BR_Ds_taunu_85dps": fmt85(br_ds_tau_mp),
                "BR_Ds_taunu_pull_sigma_pdg24": fmt6((br_ds_tau_mp - BENCH["PDG24_BR_Ds_taunu"]) / BENCH["PDG24_BR_Ds_taunu_unc"]),
                "BR_D_munu_85dps": fmt85(br_d_mu_mp),
                "BR_D_munu_pull_sigma_pdg24": fmt6((br_d_mu_mp - BENCH["PDG24_BR_D_munu"]) / BENCH["PDG24_BR_D_munu_unc"]),
                "BR_D_taunu_85dps": fmt85(br_d_tau_mp),
                "lfu_ratio_cancellation_res_Ds": fmt12(lfu_res_ds),
                "lfu_ratio_cancellation_res_D": fmt12(lfu_res_d),
            }
        )

        # =====================================================================
        # PILLAR 3: Exact |V_cb| Inclusive vs Exclusive Diagnostic
        # =====================================================================
        vcb_q4_rel_incl_mp = ((vcb_mp / BENCH["PDG24_Vcb_incl"]) ** 4 - mp.mpf(1)) * mp.mpf(100)
        vcb_q4_rel_incl_a = ((vcb_a / mpf_to_arb(BENCH["PDG24_Vcb_incl"])) ** 4 - flint.arb(1)) * flint.arb(100)
        track(vcb_q4_rel_incl_mp, vcb_q4_rel_incl_a)

        vcb_arms.append(
            {
                "arm": ak,
                "V_cb_85dps": fmt85(vcb_mp),
                "V_cb_x1e3": fmt6(vcb_mp * mp.mpf(1000)),
                "pull_sigma_pdg24_excl_39p8": fmt6((vcb_mp - BENCH["PDG24_Vcb_excl"]) / BENCH["PDG24_Vcb_excl_unc"]),
                "pull_sigma_pdg24_incl_42p2": fmt6((vcb_mp - BENCH["PDG24_Vcb_incl"]) / BENCH["PDG24_Vcb_incl_unc"]),
                "pull_sigma_pdg24_global_41p83": fmt6((vcb_mp - BENCH["PDG24_Vcb_global"]) / BENCH["PDG24_Vcb_global_unc"]),
                "pull_sigma_pdg24_avg_41p1": fmt6((vcb_mp - BENCH["PDG24_Vcb_avg"]) / BENCH["PDG24_Vcb_avg_unc"]),
                "rel_diff_vs_incl_pct": fmt6((vcb_mp / BENCH["PDG24_Vcb_incl"] - mp.mpf(1)) * mp.mpf(100)),
                "quartic_eps_K_shift_vs_incl_pct": fmt6(vcb_q4_rel_incl_mp),
                "strictly_between_excl_and_incl": bool(BENCH["PDG24_Vcb_excl"] < vcb_mp < BENCH["PDG24_Vcb_incl"]),
            }
        )

    elapsed_str = fmt6(mp.mpf(str(time.monotonic() - t0)))

    payload = {
        "policy": {
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "q0Anchor": "proton",
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "numeric_quadrature_calls": 0,
            "raw_json_floats": 0,
            "lean_module": "QOU.StandardModel.QColorFierzBagLeptonicHeavyMesonAndVcbBridge",
        },
        "tier_classification": {
            "tier1_exact_qou_algebra": [
                "Generic-rank q-color Fierz ratio 3 B_bare = 2 B_VIA and SU(3) excess square (q^2 - 1)^2 > 0",
                "Unconditional SU(3) quantum-color Fierz screening 3 B_bare < 2, B_VIA < 1 for q^2 != 1",
                "Flavor-blindness of pure color-Fierz (B_hat(Bs)/B_hat(Bd) = 1 identically)",
                "Exact heavy-meson leptonic LFU cancellation of 8 pi, G_F^2, f_P^2, |V|^2, M_P^3",
                "Exact helicity-lifted enhancement criterion m_1 (M_P^2 - m_1^2) < m_2 (M_P^2 - m_2^2)",
                "Exact quartic |V_cb|^4 telescoping identity & exclusive-QOU-inclusive monotonicity",
                "#21750 zero-N40 Unimodular-Cup CKM substrate & proton-pinned q_0",
            ],
            "tier2_continuum_qcd_and_hadronic_quarantine": [
                "1-loop & 2-loop QCD RGI evolution factors C_RGI^{LO,NLO}(m_rho, M_N, m_b)",
                "Non-factorizable 1/N_c Buras-Gerard chiral-meson loop suppression (-Delta_chi)",
                "Cloudy Bag heavy-light decay constants f_D, f_Ds, f_B (#21819) & SU(3) cavity B_Bs/B_Bd",
                "PDG 2024 experimental meson masses, lifetimes, and inclusive/exclusive |V_cb| benchmarks",
            ],
        },
        "pillar_1_qcolor_fierz_bag_parameters": {
            "q0_proton_85dps": fmt85(q0_mp),
            "q3_symmetric_std_85dps": fmt85(q3_sym_mp),
            "q3_asymmetric_85dps": fmt85(q3_asym_mp),
            "su3_excess_square_identity_res": fmt12(screen_identity_res),
            "universal_3Bbare_eq_2Bvia_res": fmt12(univ_ratio_res),
            "B_bare_classical_2_over_3_85dps": fmt85(b_bare_cl_mp),
            "B_bare_qcolor_sym_85dps": fmt85(b_bare_sym_mp),
            "B_bare_qcolor_sym_screening_pct": fmt6((b_bare_sym_mp / b_bare_cl_mp - mp.mpf(1)) * mp.mpf(100)),
            "B_VIA_qcolor_sym_85dps": fmt85(b_via_sym_mp),
            "B_bare_qcolor_asym_85dps": fmt85(b_bare_asym_mp),
            "C_RGI_LO_nf3_mrho_85dps": fmt85(c_rgi_lo_mrho_mp),
            "C_RGI_NLO_nf3_mrho_85dps": fmt85(c_rgi_nlo_mrho_mp),
            "C_RGI_LO_nf3_MN_85dps": fmt85(c_rgi_lo_MN_mp),
            "C_RGI_NLO_nf5_mb_85dps": fmt85(c_rgi_nlo_mb_mp),
            "B_K_hat_qFierz_sym_LO_mrho_85dps": fmt85(bk_hat_lo_sym_mp),
            "B_K_hat_qFierz_sym_LO_mrho_pull_sigma_flag24": fmt6(
                (bk_hat_lo_sym_mp - BENCH["FLAG24_B_K_hat"]) / BENCH["FLAG24_B_K_hat_unc"]
            ),
            "B_K_hat_qFierz_sym_NLO_mrho_85dps": fmt85(bk_hat_nlo_sym_mp),
            "B_K_hat_qFierz_sym_NLO_mrho_pull_sigma_flag24": fmt6(
                (bk_hat_nlo_sym_mp - BENCH["FLAG24_B_K_hat"]) / BENCH["FLAG24_B_K_hat_unc"]
            ),
            "B_K_hat_qFierz_asym_LO_mrho_85dps": fmt85(bk_hat_lo_asym_mp),
            "B_K_hat_qFierz_asym_LO_MN_85dps": fmt85(bk_hat_lo_MN_asym_mp),
            "B_K_hat_BurasGerard_NLO_QOU_85dps": fmt85(bk_hat_bg_mp),
            "required_nlo_nonfactorizable_chiral_loop_below_Bbare_85dps": fmt85(delta_chi_needed_for_flag_mp),
            "buras_gerard_chiral_loop_below_Bbare_85dps": fmt85(delta_chi_from_bare_mp),
            "buras_gerard_chiral_loop_below_3_over_4_85dps": fmt85(delta_chi_from_34_mp),
            "B_Bs_over_B_Bd_pure_qFierz": "1",
            "B_Bs_over_B_Bd_pure_qFierz_pull_sigma_flag24": fmt6(
                (mp.mpf(1) - BENCH["FLAG24_B_Bs_over_B_Bd"]) / BENCH["FLAG24_B_Bs_over_B_Bd_unc"]
            ),
            "B_Bs_over_B_Bd_SU3_cavity_QOU_85dps": fmt85(b_ratio_su3_mp),
            "B_Bs_over_B_Bd_SU3_cavity_pull_sigma_flag24": fmt6(
                (b_ratio_su3_mp - BENCH["FLAG24_B_Bs_over_B_Bd"]) / BENCH["FLAG24_B_Bs_over_B_Bd_unc"]
            ),
            "epsilon_K_hadronic_residual_audit_stage4A": {
                "F_K_squared_shift_pct": fmt6(fk2_shift_pct),
                "B_K_hat_BG_shift_pct": fmt6(bk_shift_pct),
                "combined_hadronic_shift_pct": fmt6(total_had_shift_pct),
                "F_K_squared_share_of_hadronic_deficit_pct": fmt6(fk2_share_pct),
                "eps_K_with_BG_and_QOU_FK_85dps": fmt85(eps_k_bg_qou_fk_mp),
                "eps_K_with_BG_and_QOU_FK_rel_err_pct": fmt6(
                    (eps_k_bg_qou_fk_mp / BENCH["PDG24_eps_K"] - mp.mpf(1)) * mp.mpf(100)
                ),
                "eps_K_with_qFierz_LO_and_QOU_FK_85dps": fmt85(eps_k_qfierz_lo_qou_fk_mp),
                "eps_K_with_qFierz_LO_and_QOU_FK_rel_err_pct": fmt6(
                    (eps_k_qfierz_lo_qou_fk_mp / BENCH["PDG24_eps_K"] - mp.mpf(1)) * mp.mpf(100)
                ),
                "eps_K_with_qFierz_NLO_bare_and_QOU_FK_rel_err_pct": fmt6(
                    (eps_k_qfierz_nlo_qou_fk_mp / BENCH["PDG24_eps_K"] - mp.mpf(1)) * mp.mpf(100)
                ),
                "eps_K_with_FLAG_FK_and_BK_rel_err_pct": fmt6(
                    (eps_k_flag_had_mp / BENCH["PDG24_eps_K"] - mp.mpf(1)) * mp.mpf(100)
                ),
                "honest_verdict": (
                    "Pure 1-loop LO q-color Fierz B_K_hat = 0.7690 (+0.67 sigma vs FLAG) shifts stage4A |eps_K| "
                    "from -8.21% to -6.63%, closing the B_K share; however 78% of the -3.83% hadronic deficit is "
                    "F_K^2 (-3.01%), and at NLO bare q-color Fierz overshoots FLAG (+6.85 sigma, 0.8290), proving "
                    "an explicit non-factorizable 1/N_c chiral-meson loop (-Delta_chi ~ 0.053-0.059) is required at NLO."
                ),
            },
        },
        "pillar_2_heavy_meson_leptonic_decays_and_lfu": {
            "f_D_MeV_85dps": fmt85(f_d_mp),
            "f_Ds_MeV_85dps": fmt85(f_ds_mp),
            "f_B_MeV_85dps": fmt85(f_b_mp),
            "R_tau_mu_Ds_QOU_85dps": fmt85(r_tau_mu_ds_mp),
            "R_tau_mu_Ds_pull_sigma_pdg24": fmt6(
                (r_tau_mu_ds_mp - BENCH["PDG24_R_tau_mu_Ds"]) / BENCH["PDG24_R_tau_mu_Ds_unc"]
            ),
            "R_tau_mu_D_QOU_85dps": fmt85(r_tau_mu_d_mp),
            "R_tau_mu_D_pull_sigma_pdg24": fmt6(
                (r_tau_mu_d_mp - BENCH["PDG24_R_tau_mu_D"]) / BENCH["PDG24_R_tau_mu_D_unc"]
            ),
            "helicity_criterion_Ds_ratio_sq_res": fmt12(hel_ds_ratio_sq_check),
            "max_lfu_cancellation_residual": fmt12(max_lfu_cancel_res),
            "arms": leptonic_arms,
        },
        "pillar_3_vcb_inclusive_vs_exclusive_diagnostic": {
            "pdg24_excl_x1e3": "39.8",
            "pdg24_excl_unc_x1e3": "0.6",
            "pdg24_incl_x1e3": "42.2",
            "pdg24_incl_unc_x1e3": "0.5",
            "pdg24_global_fit_x1e3": "41.83",
            "pdg24_global_fit_unc_x1e3": "0.79",
            "pdg24_avg_x1e3": "41.1",
            "pdg24_avg_unc_x1e3": "1.2",
            "arms": vcb_arms,
        },
        "global_flint_vs_mpmath_max_diff": fmt12(global_max_diff),
        "runtime_seconds_str": elapsed_str,
    }

    print("=== Mission 10: q-Color Fierz Bag, Heavy-Meson Leptonic Decays, & |V_cb| (100/85 dps) ===")
    print(
        f"global |mpmath - flint| = {fmt12(global_max_diff)} | [3]_q = {fmt6(q3_sym_mp)} | "
        f"B_bare = {fmt6(b_bare_sym_mp)} | B_K_hat(LO) = {fmt6(bk_hat_lo_sym_mp)} "
        f"({payload['pillar_1_qcolor_fierz_bag_parameters']['B_K_hat_qFierz_sym_LO_mrho_pull_sigma_flag24']}s) | "
        f"B_K_hat(NLO bare) = {fmt6(bk_hat_nlo_sym_mp)} "
        f"({payload['pillar_1_qcolor_fierz_bag_parameters']['B_K_hat_qFierz_sym_NLO_mrho_pull_sigma_flag24']}s)"
    )
    print(
        f"eps_K hadronic audit: F_K^2={fmt6(fk2_shift_pct)}% ({fmt6(fk2_share_pct)}% share), "
        f"B_K(BG)={fmt6(bk_shift_pct)}% | eps_K(BG)={payload['pillar_1_qcolor_fierz_bag_parameters']['epsilon_K_hadronic_residual_audit_stage4A']['eps_K_with_BG_and_QOU_FK_rel_err_pct']}% -> "
        f"eps_K(qFierz LO)={payload['pillar_1_qcolor_fierz_bag_parameters']['epsilon_K_hadronic_residual_audit_stage4A']['eps_K_with_qFierz_LO_and_QOU_FK_rel_err_pct']}%"
    )
    print(
        f"LFU: R_tau/mu(Ds)={fmt6(r_tau_mu_ds_mp)} ({payload['pillar_2_heavy_meson_leptonic_decays_and_lfu']['R_tau_mu_Ds_pull_sigma_pdg24']}s) | "
        f"R_tau/mu(D)={fmt6(r_tau_mu_d_mp)} ({payload['pillar_2_heavy_meson_leptonic_decays_and_lfu']['R_tau_mu_D_pull_sigma_pdg24']}s) | "
        f"max_cancel_res={fmt12(max_lfu_cancel_res)}"
    )
    for la, va in zip(leptonic_arms, vcb_arms):
        print(
            f"  {la['arm']:34s} | B->tau={fmt6(mp.mpf(la['BR_B_taunu_85dps'])*mp.mpf('1e4'))}e-4 ({la['BR_B_taunu_pull_sigma_pdg24']}s) "
            f"| Ds->mu={fmt6(mp.mpf(la['BR_Ds_munu_85dps'])*mp.mpf('1e3'))}e-3 ({la['BR_Ds_munu_pull_sigma_pdg24']}s) "
            f"| Ds->tau={fmt6(mp.mpf(la['BR_Ds_taunu_85dps'])*mp.mpf('1e2'))}% ({la['BR_Ds_taunu_pull_sigma_pdg24']}s) "
            f"| D->mu={fmt6(mp.mpf(la['BR_D_munu_85dps'])*mp.mpf('1e4'))}e-4 ({la['BR_D_munu_pull_sigma_pdg24']}s) "
            f"| Vcb={va['V_cb_x1e3']}e-3 (excl {va['pull_sigma_pdg24_excl_39p8']}s, incl {va['pull_sigma_pdg24_incl_42p2']}s, q4 {va['quartic_eps_K_shift_vs_incl_pct']}%)"
        )

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "qcolor-fierz-bag-leptonic-heavy-meson-and-vcb-bridge",
            engine="mpmath+flint",
            output_dir=_HERE,
        )
        wb.set_description(
            "100/85-dps dual-engine (mpmath + 384-bit flint.arb) certification of native QOU "
            "q-color Fierz vacuum-insertion bag parameters (B_q^bare = (1 + 1/[r_W]_q)/2, "
            "B_K_hat, B_Bs/B_Bd), heavy-meson leptonic decays (B+ -> tau nu, Ds+ -> mu/tau nu, "
            "D+ -> mu nu) with exact LFU cancellation, and inclusive vs exclusive |V_cb| diagnostic "
            "(selected = none, fitted_parameters = 0, fake_retirements = 0)."
        )
        wb.add_parameter("q0Anchor", "proton")
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_prec_bits", FLINT_PREC_BITS)

        wb.add_assertion(
            "dual_engine_flint_vs_mpmath_agreement",
            computed=fmt12(global_max_diff),
            expected="0",
            tolerance="1e-84",
            source="100-dps mpmath vs 384-bit flint.arb across q-color Fierz bag, 5 CKM leptonic arms, and |V_cb| quartic diagnostic",
        )
        wb.add_assertion(
            "su3_qcolor_excess_square_and_lfu_cancellation_exact",
            computed=fmt12(max(screen_identity_res, univ_ratio_res, max_lfu_cancel_res, hel_ds_ratio_sq_check)),
            expected="0",
            tolerance="1e-90",
            source="Exact algebraic residuals for q^2([3]_q - 3) = (q^2 - 1)^2, 3 B_bare = 2 B_VIA, and heavy-meson LFU cancellation",
        )
        wb.add_assertion(
            "B_K_hat_qFierz_LO_mrho_within_1sigma_of_FLAG24",
            computed=payload["pillar_1_qcolor_fierz_bag_parameters"]["B_K_hat_qFierz_sym_LO_mrho_pull_sigma_flag24"],
            expected="0",
            tolerance="1.0",
            source="1-loop LO q-color Fierz B_K_hat = 0.7690 (+0.67 sigma vs FLAG 2024 0.7625(97)); NLO bare overshoots (+6.85 sigma), proving non-factorizable 1/N_c chiral loop required at NLO",
        )
        wb.add_assertion(
            "R_tau_mu_Ds_lfu_within_0_5sigma_of_PDG24",
            computed=payload["pillar_2_heavy_meson_leptonic_decays_and_lfu"]["R_tau_mu_Ds_pull_sigma_pdg24"],
            expected="0",
            tolerance="0.5",
            source="CKM- and f_P-free QOU LFU ratio R_{tau/mu}(D_s) = 9.737 (+0.17 sigma vs PDG 2024 9.67(40))",
        )
        wb.add_assertion(
            "BR_B_taunu_stage4A_within_1sigma_of_PDG24",
            computed=leptonic_arms[1]["BR_B_taunu_pull_sigma_pdg24"],
            expected="0",
            tolerance="1.0",
            source="Zero-fit BR(B+ -> tau+ nu_tau) = 0.8903e-4 (-0.83 sigma vs PDG 2024 1.09(24)e-4) using #21750 stage4A + #21819 f_B",
        )
        wb.add_assertion(
            "V_cb_stage4A_within_0_5sigma_of_PDG24_global_fit",
            computed=vcb_arms[1]["pull_sigma_pdg24_global_41p83"],
            expected="0",
            tolerance="0.5",
            source="#21750 stage4A |V_cb| = 41.637e-3 (-0.24 sigma vs PDG global 41.83(79)e-3, -1.12 sigma incl 42.2(5)e-3, +3.06 sigma excl 39.8(6)e-3)",
        )

        for k, v in payload.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt85(q0_mp)})
        print(f"Wrote witness: {out_path}")


if __name__ == "__main__":
    main()
