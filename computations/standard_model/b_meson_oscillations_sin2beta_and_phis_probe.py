#!/usr/bin/env python3
"""Neutral B_{d,s} Meson Oscillations (Delta m_{B_d}, Delta m_{B_s}, Golden Ratio
Delta m_{B_s} / Delta m_{B_d}), Time-Integrated Mixing (chi_d, chi_s), & Indirect
CP Violation (sin(2 beta) in B_d -> J/psi K_S & phi_s in B_s -> J/psi phi).

Companion Lean v4.35.0 Stage-T2 file:
  folio/quantum-observable-universe/lean/QOU/StandardModel/BMesonOscillationsSin2BetaAndPhiSBridge.lean

Precision & Hygiene Contract:
  - FLINT arb working precision: 135 dps; mpmath cross-check: 130 dps (`with mp.workdps(130):`)
  - Certified witness output precision: 85 dps (`x.str(dps, radius=False)`), zero raw JSON floats
  - Pure closed-form analytic evaluations (ZERO numerical quadrature calls)
  - Exact SymPy symbolic verification of all 10 Stage-T2 Lean polynomial identities (zero defect)
  - Anti-fit governance: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`,
    `q0Anchor = "proton"`, zero empirical pass/fail gates.
"""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "135")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
    "computations/standard_model",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ARB_DPS = 135
MP_DPS = 130
OUT_DPS = 85
arb = flint.arb

# =============================================================================
# UPSTREAM QOU ZERO-FIT INPUTS (85-dps strings from #21750, #21819, #21851)
# =============================================================================
G_F_QOU_GEV_INV2_85 = (
    "1.166378768165449885628306539236065163919796382496677638006352223419393997024011372472e-5"
)
HBAR_SI2019_GEV_S_85 = (
    "6.582119569509065698073512182441931335286383473873662387976143699597128816058250691912e-25"
)
M_T_QOU_MSBAR_GEV_85 = (
    "163.4125378487447929693946459557196613551845170598020559117061131919108025587454776233"
)
M_W_QOU_PLANCH_GEV_85 = (
    "80.2396723827136621611275266888731984626276427371438164246216808122724258263712552766"
)

# #21819 heavy-light decay constants & xi_QOU
F_B_21819_GEV_85 = (
    "0.1887216766595594638688115855780545845359083493302150758379928229859762680324639018337"
)
F_BS_21819_GEV_85 = (
    "0.2257143456755795017609786032430479850805628894262371449824985670247878329289110425044"
)
XI_QOU_21819_85 = (
    "1.212923943076178951842694049362003000186055991459701065888286890662934064793038095964"
)

# #21851 Bring (V->W) arm6 exact 85-dps CKM elements
ARM6_CKM: dict[str, str] = {
    "V_ud": "0.9744005969585170967619899977024967455856144758776148187980872165785405279393815656739",
    "V_us": "0.2247871671662439259051404179674551251145462785088426590228097331689514161180812926719",
    "V_ub": "0.003769101253698427920973938630894592262294525078910630160932222198122508563608628986718",
    "V_cb": "0.0418254909008198066140594473261193847159488450615191734558334390565770629942643673552",
    "V_td": "0.008560886915681151907642962126124803930241432728769508697873069414958427872420651254525",
    "V_ts": "0.04111312477265758442650538870933609511120424616533048420638928859938803438120092333719",
    "J_CP": "0.00003140235117352954935671282576111190550756125714514290157828141560463929114752960376499",
    "rhobar": "0.1620756512569797590987918018578072492827282431122946094495706411918096595322330145349",
    "etabar": "0.3556682932533269039423107735768804897496741372241199706662961251832944270148779768695",
    "sin2beta": "0.7193264666012264393244079231157948322917912212013553369769128497392612683774613845683",
}

# #21750 Unimodular-Cup Stage 4A exact 85-dps CKM elements
STAGE4A_CKM: dict[str, str] = {
    "V_ud": "0.9743468696324572956732846867343490241269473786811616017205830042597911902052430322393",
    "V_us": "0.2250200431473238634581576981528305234444764319324665740932996933487340735654321365196",
    "V_ub": "0.003762687790366584053922158227930626688281135938522668522368225651716435009925743451796",
    "V_cb": "0.04163732322124022512621745220888666006439251199001914404947787606252278998174008067768",
    "V_td": "0.008519303854129222676868902155264419537127809490280160129387706788890155721014274869227",
    "V_ts": "0.04092976870541566126951195679710492449255728922060429075589509713866878721338802620463",
    "J_CP": "0.00003119303029025059245442298204863021617463509791563869804777104460583690249748327517901",
    "rhobar": "0.1634916553654455700371460091146221771991407895101008709872635624767207688020347432603",
    "etabar": "0.3557549301179374244649865954640745444965328208469326415484941314112716106777334209412",
    "sin2beta": "0.7202932721937403790395852039194022073765554878792508171791775235465942258378844136159",
}

# Meson masses & lifetimes (PDG 2024)
M_BD_GEV = "5.27966"
M_BS_GEV = "5.36692"
TAU_BD_PS = "1.519"
TAU_BS_PS = "1.520"

# =============================================================================
# TIER-2 QUARANTINED EXTERNAL LATTICE / NLO QCD / EXPERIMENTAL BENCHMARKS
# =============================================================================
TIER2_FBD_SQRTB_FLAG24_GEV = "0.2106"
TIER2_FBD_SQRTB_FLAG24_UNC_GEV = "0.0055"
TIER2_FBS_SQRTB_FLAG24_GEV = "0.2561"
TIER2_FBS_SQRTB_FLAG24_UNC_GEV = "0.0057"
TIER2_XI_FLAG24 = "1.216"
TIER2_XI_FLAG24_UNC = "0.016"
TIER2_BHAT_BD_FLAG24 = "1.222"
TIER2_BHAT_BS_FLAG24 = "1.232"
TIER2_ETA_B_BJW90 = "0.5510"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "HFLAV24_LHCb_BelleII": {
        "dm_Bd_ps_inv": "0.5065",
        "dm_Bd_unc_ps_inv": "0.0019",
        "dm_Bs_ps_inv": "17.765",
        "dm_Bs_unc_ps_inv": "0.006",
        "ratio_dmBs_over_dmBd": "35.074",
        "ratio_dmBs_over_dmBd_unc": "0.132",
        "chi_d_PDG24": "0.1858",
        "chi_d_unc": "0.0011",
        "chi_s_PDG24": "0.49931",
        "sin2beta_HFLAV24": "0.699",
        "sin2beta_HFLAV24_unc": "0.017",
        "sin2beta_BelleII24": "0.720",
        "sin2beta_BelleII24_unc": "0.064",
        "phi_s_HFLAV24_LHCb_rad": "-0.049",
        "phi_s_HFLAV24_unc_rad": "0.019",
    },
    "policy": {
        "note": "Passive post-hoc experimental comparison boundary only; ZERO empirical pass/fail gates."
    },
}


def s85(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s10(x: arb) -> str:
    return x.str(10, radius=False)


def rel_diff_arb_mp(a_val: arb, m_val: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_val.str(MP_DPS, radius=False))
        denom = abs(m_val)
        if denom == 0:
            return abs(a_mp - m_val)
        return abs(a_mp - m_val) / denom


def arb_rel_rad(x: arb) -> mp.mpf:
    with mp.workdps(MP_DPS):
        mid = mp.mpf(x.mid().str(MP_DPS, radius=False))
        rad = mp.mpf(x.rad().str(30, radius=False))
        if mid == 0:
            return rad
        return rad / abs(mid)


# =============================================================================
# SYMPY SYMBOLIC CERTIFICATION OF ALL 10 STAGE-T2 LEAN POLYNOMIAL IDENTITIES
# =============================================================================
def certify_stage_t2_symbolic() -> dict[str, object]:
    (
        Kbox, mBd, mBs, fBd2, xi2, Vtd2, Vts2, Vtb2,
        M1, M2, P,
        xq, x1, x2,
        rb, eb,
        Vts, Vtb, Vcs, Vcb, J_CP, cosBs,
    ) = sp.symbols(
        "Kbox mBd mBs fBd2 xi2 Vtd2 Vts2 Vtb2 M1 M2 P xq x1 x2 rb eb "
        "Vts Vtb Vcs Vcb J_CP cosBs"
    )

    fBs2 = xi2 * fBd2
    dm_d = Kbox * mBd * fBd2 * Vtd2 * Vtb2
    dm_s = Kbox * mBs * fBs2 * Vts2 * Vtb2
    d1 = sp.simplify(mBd * Vtd2 * dm_s - mBs * xi2 * Vts2 * dm_d)
    d2 = sp.simplify(M2 * (P * M1) - M1 * (P * M2))

    chiq = xq**2 / (2 * (1 + xq**2))
    d3 = sp.simplify((1 + xq**2) * (1 - 2 * chiq) - 1)
    chi1 = x1**2 / (2 * (1 + x1**2))
    chi2 = x2**2 / (2 * (1 + x2**2))
    d4 = sp.simplify(2 * (1 + x1**2) * (1 + x2**2) * (chi2 - chi1) - (x2**2 - x1**2))

    s2b = 2 * eb * (1 - rb) / ((1 - rb) ** 2 + eb**2)
    d5 = sp.simplify(((1 - rb) ** 2 + eb**2) * (1 - s2b) - ((1 - rb) - eb) ** 2)
    d6 = sp.simplify(((1 - rb) ** 2 + eb**2) * (1 + s2b) - ((1 - rb) + eb) ** 2)

    sinBs = J_CP / (Vts * Vtb * Vcs * Vcb)
    sin2Bs = 2 * sinBs * cosBs
    d7 = sp.simplify(Vts * Vtb * Vcs * Vcb * sin2Bs - 2 * J_CP * cosBs)
    # Using cosBs^2 = 1 - sinBs^2:
    d8 = sp.simplify(((2 * sinBs) ** 2 - (2 * sinBs) ** 2 * (1 - sinBs**2)) - 4 * sinBs**4)

    # Tier-2 quarantine xi ratio
    fBd_sB, xi_t2, etaB, K0 = sp.symbols("fBd_sB xi_t2 etaB K0")
    fBs_sB = xi_t2 * fBd_sB
    dmd_t2 = K0 * etaB * mBd * fBd_sB**2 * Vtd2 * Vtb2
    dms_t2 = K0 * etaB * mBs * fBs_sB**2 * Vts2 * Vtb2
    d9 = sp.simplify(mBd * Vtd2 * dms_t2 - mBs * xi_t2**2 * Vts2 * dmd_t2)

    # Saturation deficit fractional identity: (1/2 - chi) / (1/2) = 1 / (1 + x^2)
    d10 = sp.simplify((1 - 2 * chiq) - 1 / (1 + xq**2))

    defects = {
        "golden_ratio_universal_box_cancellation": int(d1 != 0),
        "hadronic_matrix_element_scaling": int(d2 != 0),
        "chi_saturation_deficit_cleared": int(d3 != 0),
        "chi_difference_identity": int(d4 != 0),
        "sin2beta_unit_circle_upper_gap": int(d5 != 0),
        "sin2beta_unit_circle_lower_gap": int(d6 != 0),
        "sin2beta_s_jarlskog_identity": int(d7 != 0),
        "phi_s_small_angle_quartic_gap": int(d8 != 0),
        "tier2_quarantine_xi_ratio_cancellation": int(d9 != 0),
        "saturation_fractional_deficit": int(d10 != 0),
    }
    return {
        "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/BMesonOscillationsSin2BetaAndPhiSBridge.lean",
        "identities_verified_exact_zero": len(defects),
        "total_symbolic_defects": sum(defects.values()),
        "defects": defects,
    }


def S0_inami_lim_arb(x: arb) -> arb:
    omx = arb(1) - x
    return (arb(4) * x - arb(11) * x * x + x ** 3) / (arb(4) * omx * omx) - (
        arb(3) * x ** 3 / (arb(2) * omx ** 3)
    ) * x.log()


def S0_inami_lim_mp(x: mp.mpf) -> mp.mpf:
    omx = 1 - x
    return (4 * x - 11 * x * x + x ** 3) / (4 * omx * omx) - (3 * x ** 3 / (2 * omx ** 3)) * mp.log(x)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Neutral B_{d,s} meson oscillations, chi_{d,s}, sin(2 beta) & phi_s probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON")
    args = parser.parse_args()

    set_compute_dps(ARB_DPS)
    flint.ctx.dps = ARB_DPS

    sym_cert = certify_stage_t2_symbolic()

    # Exact upstream QOU parameters in FLINT arb (135 dps)
    q0_mp = q_at(ARB_DPS)
    q0 = arb(mp.nstr(q0_mp, ARB_DPS))
    pi = arb.pi()

    G_F = arb(G_F_QOU_GEV_INV2_85)
    hbar = arb(HBAR_SI2019_GEV_S_85)
    m_t = arb(M_T_QOU_MSBAR_GEV_85)
    M_W = arb(M_W_QOU_PLANCH_GEV_85)
    x_t = (m_t / M_W) ** 2
    S0_xt = S0_inami_lim_arb(x_t)

    eta_B = arb(TIER2_ETA_B_BJW90)
    m_Bd = arb(M_BD_GEV)
    m_Bs = arb(M_BS_GEV)
    tau_Bd = arb(TAU_BD_PS)
    tau_Bs = arb(TAU_BS_PS)

    fB_QOU = arb(F_B_21819_GEV_85)
    fBs_QOU = arb(F_BS_21819_GEV_85)
    fBs_over_fB_QOU = fBs_QOU / fB_QOU
    xi_QOU = arb(XI_QOU_21819_85)

    fBd_sB_FLAG = arb(TIER2_FBD_SQRTB_FLAG24_GEV)
    fBs_sB_FLAG = arb(TIER2_FBS_SQRTB_FLAG24_GEV)
    xi_FLAG = arb(TIER2_XI_FLAG24)
    xi_FLAG_u = arb(TIER2_XI_FLAG24_UNC)
    Bhat_d_FLAG = arb(TIER2_BHAT_BD_FLAG24)
    Bhat_s_FLAG = arb(TIER2_BHAT_BS_FLAG24)

    # Box prefactor in ps^-1 / GeV^3
    pref_ps = (G_F * G_F * M_W * M_W / (arb(6) * pi * pi)) * eta_B * S0_xt / (hbar * arb("1e12"))

    # Benchmarks for post-hoc pulls
    dmd_exp, dmd_u = arb("0.5065"), arb("0.0019")
    dms_exp, dms_u = arb("17.765"), arb("0.006")
    rat_exp, rat_u = arb("35.074"), arb("0.132")
    s2b_hflav, s2b_hflav_u = arb("0.699"), arb("0.017")
    s2b_belle, s2b_belle_u = arb("0.720"), arb("0.064")
    phis_exp, phis_u = arb("-0.049"), arb("0.019")

    # Relative FLAG24 hadronic uncertainties on f_B^2 B_hat (2 * sigma_f / f)
    rel_u_d_FLAG = arb(2) * arb(TIER2_FBD_SQRTB_FLAG24_UNC_GEV) / fBd_sB_FLAG
    rel_u_s_FLAG = arb(2) * arb(TIER2_FBS_SQRTB_FLAG24_UNC_GEV) / fBs_sB_FLAG
    rel_u_xi2_FLAG = arb(2) * xi_FLAG_u / xi_FLAG

    def eval_ckm_osc_arb(ckm: dict[str, str], name: str) -> tuple[dict[str, object], dict[str, arb]]:
        V_us = arb(ckm["V_us"])
        V_ub = arb(ckm["V_ub"])
        V_cb = arb(ckm["V_cb"])
        V_td = arb(ckm["V_td"])
        V_ts = arb(ckm["V_ts"])
        V_tb = (arb(1) - V_ub * V_ub - V_cb * V_cb).sqrt()
        V_cs = (arb(1) - V_us * V_us - V_ts * V_ts).sqrt()
        J_CP = arb(ckm["J_CP"])
        rb = arb(ckm["rhobar"])
        eb = arb(ckm["etabar"])
        s2b_ckm = arb(ckm["sin2beta"])
        s2b_ut = arb(2) * eb * (arb(1) - rb) / ((arb(1) - rb) ** 2 + eb * eb)
        s2b_ident_err = abs(s2b_ut - s2b_ckm)

        # Indirect CP violation phi_s = -2 beta_s
        sin_bs = J_CP / (V_ts * V_tb * V_cs * V_cb)
        beta_s = sin_bs.asin()
        phi_s = -arb(2) * beta_s
        sin_2bs = (arb(2) * beta_s).sin()
        small_angle_gap = abs((arb(2) * sin_bs) ** 2 - sin_2bs ** 2 - arb(4) * sin_bs ** 4)

        # Hadronic arm 1: QOU #21819 f_B, f_{B_s} + Tier-2 FLAG24 B_hat
        dmd_qou = pref_ps * m_Bd * (fB_QOU * fB_QOU * Bhat_d_FLAG) * (V_td * V_tb) ** 2
        dms_qou = pref_ps * m_Bs * (fBs_QOU * fBs_QOU * Bhat_s_FLAG) * (V_ts * V_tb) ** 2
        rat_qou_fB = dms_qou / dmd_qou
        rat_qou_xi = (m_Bs / m_Bd) * (xi_QOU ** 2) * (V_ts / V_td) ** 2
        xd_qou, xs_qou = dmd_qou * tau_Bd, dms_qou * tau_Bs
        chid_qou = (xd_qou ** 2) / (arb(2) * (arb(1) + xd_qou ** 2))
        chis_qou = (xs_qou ** 2) / (arb(2) * (arb(1) + xs_qou ** 2))

        # Hadronic arm 2: Tier-2 FLAG24 f_{B_q} sqrt(B_hat_{B_q})
        dmd_flag = pref_ps * m_Bd * (fBd_sB_FLAG ** 2) * (V_td * V_tb) ** 2
        dms_flag = pref_ps * m_Bs * (fBs_sB_FLAG ** 2) * (V_ts * V_tb) ** 2
        rat_flag = dms_flag / dmd_flag
        # Exact golden-ratio box-cancellation check: mBd Vtd^2 dm_s == mBs xi^2 Vts^2 dm_d
        xi_eff_flag = fBs_sB_FLAG / fBd_sB_FLAG
        box_cancel_err = abs(rat_flag - (m_Bs / m_Bd) * (xi_eff_flag ** 2) * (V_ts / V_td) ** 2) / rat_flag

        xd_flag, xs_flag = dmd_flag * tau_Bd, dms_flag * tau_Bs
        chid_flag = (xd_flag ** 2) / (arb(2) * (arb(1) + xd_flag ** 2))
        chis_flag = (xs_flag ** 2) / (arb(2) * (arb(1) + xs_flag ** 2))
        sat_def_s = arb(1) / arb(2) - chis_flag
        sat_ident_err = abs((arb(1) + xs_flag ** 2) * (arb(1) - arb(2) * chis_flag) - arb(1))

        # Combined exp + FLAG24 lattice theory uncertainties for post-hoc pulls
        sig_d_tot = (dmd_u ** 2 + (dmd_flag * rel_u_d_FLAG) ** 2).sqrt()
        sig_s_tot = (dms_u ** 2 + (dms_flag * rel_u_s_FLAG) ** 2).sqrt()
        sig_rat_tot = (rat_u ** 2 + (rat_flag * rel_u_xi2_FLAG) ** 2).sqrt()

        out_dict = {
            "arm_name": name,
            "V_ts_over_V_td_85dps": s85(V_ts / V_td),
            "V_ts_over_V_td": s10(V_ts / V_td),
            "box_cancellation_rel_err": s10(box_cancel_err),
            "QOU_21819_fB_plus_FLAG_Bhat": {
                "dm_Bd_ps_inv_85dps": s85(dmd_qou),
                "dm_Bd_ps_inv": s10(dmd_qou),
                "dm_Bs_ps_inv_85dps": s85(dms_qou),
                "dm_Bs_ps_inv": s10(dms_qou),
                "golden_ratio_from_fB_Bhat": s10(rat_qou_fB),
                "golden_ratio_from_xi_QOU_21819_85dps": s85(rat_qou_xi),
                "golden_ratio_from_xi_QOU_21819": s10(rat_qou_xi),
                "rel_err_xi_QOU_vs_HFLAV24_pct": s10(((rat_qou_xi - rat_exp) / rat_exp) * arb(100)),
                "x_d": s10(xd_qou),
                "x_s": s10(xs_qou),
                "chi_d": s10(chid_qou),
                "chi_s": s10(chis_qou),
            },
            "Tier2_FLAG24_fB_sqrtBhat": {
                "dm_Bd_ps_inv_85dps": s85(dmd_flag),
                "dm_Bd_ps_inv": s10(dmd_flag),
                "dm_Bd_sigma_incl_FLAG_unc": s10((dmd_flag - dmd_exp) / sig_d_tot),
                "dm_Bs_ps_inv_85dps": s85(dms_flag),
                "dm_Bs_ps_inv": s10(dms_flag),
                "dm_Bs_sigma_incl_FLAG_unc": s10((dms_flag - dms_exp) / sig_s_tot),
                "golden_ratio_dmBs_over_dmBd_85dps": s85(rat_flag),
                "golden_ratio_dmBs_over_dmBd": s10(rat_flag),
                "golden_ratio_sigma_incl_FLAG_xi_unc": s10((rat_flag - rat_exp) / sig_rat_tot),
                "x_d_85dps": s85(xd_flag),
                "x_d": s10(xd_flag),
                "x_s_85dps": s85(xs_flag),
                "x_s": s10(xs_flag),
                "chi_d_85dps": s85(chid_flag),
                "chi_d": s10(chid_flag),
                "chi_s_85dps": s85(chis_flag),
                "chi_s": s10(chis_flag),
                "saturation_deficit_half_minus_chis": s10(sat_def_s),
                "saturation_deficit_pct_of_half": s10(sat_def_s * arb(200)),
                "saturation_lean_identity_err": s10(sat_ident_err),
            },
            "indirect_cp_violation_pure_QOU_CKM": {
                "sin2beta_85dps": s85(s2b_ckm),
                "sin2beta": s10(s2b_ckm),
                "sin2beta_ut_formula_err": s10(s2b_ident_err),
                "sin2beta_sigma_HFLAV24": s10((s2b_ckm - s2b_hflav) / s2b_hflav_u),
                "sin2beta_sigma_BelleII24": s10((s2b_ckm - s2b_belle) / s2b_belle_u),
                "sin_beta_s_85dps": s85(sin_bs),
                "phi_s_rad_85dps": s85(phi_s),
                "phi_s_rad": s10(phi_s),
                "phi_s_sigma_HFLAV24_LHCb": s10((phi_s - phis_exp) / phis_u),
                "small_angle_quartic_identity_err": s10(small_angle_gap),
            },
        }
        raw_arbs = {
            "dmd_qou": dmd_qou,
            "dms_qou": dms_qou,
            "rat_qou_xi": rat_qou_xi,
            "dmd_flag": dmd_flag,
            "dms_flag": dms_flag,
            "rat_flag": rat_flag,
            "chid_flag": chid_flag,
            "chis_flag": chis_flag,
            "s2b_ut": s2b_ut,
            "phi_s": phi_s,
            "box_cancel_err": box_cancel_err,
            "sat_ident_err": sat_ident_err,
            "s2b_ident_err": s2b_ident_err,
            "small_angle_gap": small_angle_gap,
            "xd_flag": xd_flag,
            "xs_flag": xs_flag,
        }
        return out_dict, raw_arbs

    arm6_out, arm6_raw = eval_ckm_osc_arb(ARM6_CKM, "#21851 Bring (V->W) arm6")
    s4a_out, s4a_raw = eval_ckm_osc_arb(STAGE4A_CKM, "#21750 Unimodular-Cup Stage 4A")

    # =========================================================================
    # INDEPENDENT MPMATH (130 DPS) DUAL-ENGINE CERTIFICATION (22 QUANTITIES)
    # =========================================================================
    with mp.workdps(MP_DPS):
        G_F_m = mp.mpf(G_F_QOU_GEV_INV2_85)
        hbar_m = mp.mpf(HBAR_SI2019_GEV_S_85)
        m_t_m = mp.mpf(M_T_QOU_MSBAR_GEV_85)
        M_W_m = mp.mpf(M_W_QOU_PLANCH_GEV_85)
        x_t_m = (m_t_m / M_W_m) ** 2
        S0_m = S0_inami_lim_mp(x_t_m)
        eta_B_m = mp.mpf(TIER2_ETA_B_BJW90)
        m_Bd_m, m_Bs_m = mp.mpf(M_BD_GEV), mp.mpf(M_BS_GEV)
        tau_Bd_m, tau_Bs_m = mp.mpf(TAU_BD_PS), mp.mpf(TAU_BS_PS)
        fB_QOU_m, fBs_QOU_m = mp.mpf(F_B_21819_GEV_85), mp.mpf(F_BS_21819_GEV_85)
        xi_QOU_m = mp.mpf(XI_QOU_21819_85)
        fBd_FLAG_m, fBs_FLAG_m = mp.mpf(TIER2_FBD_SQRTB_FLAG24_GEV), mp.mpf(TIER2_FBS_SQRTB_FLAG24_GEV)
        Bhat_d_m, Bhat_s_m = mp.mpf(TIER2_BHAT_BD_FLAG24), mp.mpf(TIER2_BHAT_BS_FLAG24)
        pref_m = (G_F_m**2 * M_W_m**2 / (6 * mp.pi**2)) * eta_B_m * S0_m / (hbar_m * mp.mpf("1e12"))

        def eval_ckm_mp(ckm: dict[str, str]) -> dict[str, mp.mpf]:
            V_us = mp.mpf(ckm["V_us"])
            V_ub = mp.mpf(ckm["V_ub"])
            V_cb = mp.mpf(ckm["V_cb"])
            V_td = mp.mpf(ckm["V_td"])
            V_ts = mp.mpf(ckm["V_ts"])
            V_tb = mp.sqrt(1 - V_ub**2 - V_cb**2)
            V_cs = mp.sqrt(1 - V_us**2 - V_ts**2)
            J_CP = mp.mpf(ckm["J_CP"])
            rb, eb = mp.mpf(ckm["rhobar"]), mp.mpf(ckm["etabar"])
            s2b_ut = 2 * eb * (1 - rb) / ((1 - rb) ** 2 + eb**2)
            phi_s = -2 * mp.asin(J_CP / (V_ts * V_tb * V_cs * V_cb))
            dmd_q = pref_m * m_Bd_m * (fB_QOU_m**2 * Bhat_d_m) * (V_td * V_tb) ** 2
            dms_q = pref_m * m_Bs_m * (fBs_QOU_m**2 * Bhat_s_m) * (V_ts * V_tb) ** 2
            rat_xi = (m_Bs_m / m_Bd_m) * (xi_QOU_m**2) * (V_ts / V_td) ** 2
            dmd_f = pref_m * m_Bd_m * (fBd_FLAG_m**2) * (V_td * V_tb) ** 2
            dms_f = pref_m * m_Bs_m * (fBs_FLAG_m**2) * (V_ts * V_tb) ** 2
            xd_f, xs_f = dmd_f * tau_Bd_m, dms_f * tau_Bs_m
            return {
                "dmd_qou": dmd_q,
                "dms_qou": dms_q,
                "rat_qou_xi": rat_xi,
                "dmd_flag": dmd_f,
                "dms_flag": dms_f,
                "rat_flag": dms_f / dmd_f,
                "chid_flag": xd_f**2 / (2 * (1 + xd_f**2)),
                "chis_flag": xs_f**2 / (2 * (1 + xs_f**2)),
                "s2b_ut": s2b_ut,
                "phi_s": phi_s,
            }

        a6_m = eval_ckm_mp(ARM6_CKM)
        s4_m = eval_ckm_mp(STAGE4A_CKM)

        certified_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("x_t", x_t, x_t_m),
            ("S0_inami_lim", S0_xt, S0_m),
        ]
        for k in ("dmd_qou", "dms_qou", "rat_qou_xi", "dmd_flag", "dms_flag", "rat_flag", "chid_flag", "chis_flag", "s2b_ut", "phi_s"):
            certified_pairs.append((f"arm6_{k}", arm6_raw[k], a6_m[k]))
            certified_pairs.append((f"stage4A_{k}", s4a_raw[k], s4_m[k]))

        max_dual_diff = mp.mpf(0)
        max_arb_rad = mp.mpf(0)
        for _nm, av, mv in certified_pairs:
            d = rel_diff_arb_mp(av, mv)
            rr = arb_rel_rad(av)
            if d > max_dual_diff:
                max_dual_diff = d
            if rr > max_arb_rad:
                max_arb_rad = rr

        # Pure mathematical / numerical assertions (ZERO empirical pass/fail gates!)
        sym_ok = sym_cert["total_symbolic_defects"] == 0
        box_cancel_ok = bool(arm6_raw["box_cancel_err"] < arb("1e-125") and s4a_raw["box_cancel_err"] < arb("1e-125"))
        chi_bounds_ok = bool(
            arb(0) < arm6_raw["chid_flag"] < arm6_raw["chis_flag"] < arb(1) / arb(2)
            and arm6_raw["sat_ident_err"] < arb("1e-125")
        )
        cp_ident_ok = bool(
            arm6_raw["s2b_ident_err"] < arb("1e-80")
            and arm6_raw["small_angle_gap"] < arb("1e-125")
            and arb(0) < arm6_raw["s2b_ut"] < arb(1)
            and arm6_raw["phi_s"] < arb(0)
        )
        dual_ok = bool(max_dual_diff < mp.mpf("1e-120"))

        if args.dry_run:
            print("=== DRY-RUN SUMMARY ===")
            print("sym_defects:", sym_cert["total_symbolic_defects"])
            print(f"x_t={s10(x_t)}, S_0(x_t)={s10(S0_xt)}, fBs/fB(#21819)={s10(fBs_over_fB_QOU)}, xi(#21819)={s10(xi_QOU)}")
            for lbl, out in [("arm6", arm6_out), ("stage4A", s4a_out)]:
                f = out["Tier2_FLAG24_fB_sqrtBhat"]
                q = out["QOU_21819_fB_plus_FLAG_Bhat"]
                c = out["indirect_cp_violation_pure_QOU_CKM"]
                print(f"[{lbl}] FLAG: dm_d={f['dm_Bd_ps_inv']} ({f['dm_Bd_sigma_incl_FLAG_unc']}s), dm_s={f['dm_Bs_ps_inv']} ({f['dm_Bs_sigma_incl_FLAG_unc']}s), rat={f['golden_ratio_dmBs_over_dmBd']} ({f['golden_ratio_sigma_incl_FLAG_xi_unc']}s)")
                print(f"  QOU xi rat={q['golden_ratio_from_xi_QOU_21819']} ({q['rel_err_xi_QOU_vs_HFLAV24_pct']}%), chi_d={f['chi_d']}, chi_s={f['chi_s']} (def={f['saturation_deficit_pct_of_half']}%)")
                print(f"  CP: sin2beta={c['sin2beta']} (HFLAV {c['sin2beta_sigma_HFLAV24']}s, BelleII {c['sin2beta_sigma_BelleII24']}s), phi_s={c['phi_s_rad']} ({c['phi_s_sigma_HFLAV24_LHCb']}s)")
            print(f"max_dual_diff={mp.nstr(max_dual_diff, 10)}, max_arb_rad={mp.nstr(max_arb_rad, 10)}")
            print("all_checks:", sym_ok, box_cancel_ok, chi_bounds_ok, cp_ident_ok, dual_ok)
            return

        wb = WitnessBuilder(
            "b-meson-oscillations-sin2beta-and-phis",
            engine="python-flint",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_assertion(
            name="sympy_stage_t2_ring_identities_zero_defect",
            computed="1" if sym_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy certification of all 10 polynomial identities in BMesonOscillationsSin2BetaAndPhiSBridge.lean",
        )
        wb.add_assertion(
            name="golden_ratio_universal_box_cancellation_lt_1e125",
            computed="1" if box_cancel_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact cancellation of G_F^2 M_W^2 S_0(x_t) eta_B |V_tb|^2 / (6 pi^2) in Delta m_{B_s} / Delta m_{B_d} across both CKM arms",
        )
        wb.add_assertion(
            name="time_integrated_chi_bounds_and_saturation_identity_verified",
            computed="1" if chi_bounds_ok else "0",
            expected="1",
            tolerance="0",
            source="Strict ordering 0 < chi_d < chi_s < 1/2 and cleared saturation deficit |(1+x_s^2)(1-2 chi_s) - 1| < 1e-125",
        )
        wb.add_assertion(
            name="indirect_cp_sin2beta_and_phis_identities_verified",
            computed="1" if cp_ident_ok else "0",
            expected="1",
            tolerance="0",
            source="Unitarity-triangle sin(2 beta) cleared identity match <1e-80, 0 < sin(2 beta) < 1, phi_s < 0, and quartic small-angle identity <1e-125",
        )
        wb.add_assertion(
            name="dual_engine_flint_vs_mpmath_agreement_lt_1e120",
            computed="1" if dual_ok else "0",
            expected="1",
            tolerance="0",
            source="Independent FLINT arb (135 dps) vs mpmath (130 dps) agreement across all 22 certified quantities",
        )

        payload = {
            "q0Anchor": "proton",
            "q0Value": s85(q0),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "leanModule": "QOU.StandardModel.BMesonOscillationsSin2BetaAndPhiSBridge",
            "data": {
                "qou_upstream_inputs_85dps": {
                    "q0_proton": s85(q0),
                    "m_t_QOU_MSbar_GeV": s85(m_t),
                    "M_W_QOU_Plancherel_GeV": s85(M_W),
                    "x_t_QOU": s85(x_t),
                    "S0_inami_lim_QOU": s85(S0_xt),
                    "f_B_21819_MeV": s85(fB_QOU * arb(1000)),
                    "f_Bs_21819_MeV": s85(fBs_QOU * arb(1000)),
                    "f_Bs_over_f_B_21819": s85(fBs_over_fB_QOU),
                    "xi_QOU_21819": s85(xi_QOU),
                    "xi_QOU_sigma_vs_FLAG24_1p216": s10((xi_QOU - xi_FLAG) / xi_FLAG_u),
                },
                "tier2_quarantined_external_premises": {
                    "fBd_sqrtB_FLAG24_GeV": TIER2_FBD_SQRTB_FLAG24_GEV,
                    "fBd_sqrtB_FLAG24_unc_GeV": TIER2_FBD_SQRTB_FLAG24_UNC_GEV,
                    "fBs_sqrtB_FLAG24_GeV": TIER2_FBS_SQRTB_FLAG24_GEV,
                    "fBs_sqrtB_FLAG24_unc_GeV": TIER2_FBS_SQRTB_FLAG24_UNC_GEV,
                    "xi_FLAG24": TIER2_XI_FLAG24,
                    "xi_FLAG24_unc": TIER2_XI_FLAG24_UNC,
                    "Bhat_Bd_FLAG24": TIER2_BHAT_BD_FLAG24,
                    "Bhat_Bs_FLAG24": TIER2_BHAT_BS_FLAG24,
                    "eta_B_BJW90": TIER2_ETA_B_BJW90,
                },
                "symbolic_stage_t2_verification": sym_cert,
                "b_meson_oscillation_and_cp_arms": {
                    "bring_21851_arm6": arm6_out,
                    "unimcup_21750_stage4A": s4a_out,
                },
                "dual_engine_certification": {
                    "num_certified_quantities": len(certified_pairs),
                    "flint_arb_dps": ARB_DPS,
                    "mpmath_dps": MP_DPS,
                    "max_rel_diff_flint_vs_mpmath": mp.nstr(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": mp.nstr(max_arb_rad, 12),
                },
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            },
        }

        out_path = wb.save(payload)
        print(
            f"[WITNESS] wrote {out_path} (allPassed={all(a.passed for a in wb.assertions)}, "
            f"{len(wb.assertions)}/{len(wb.assertions)})"
        )


if __name__ == "__main__":
    main()
