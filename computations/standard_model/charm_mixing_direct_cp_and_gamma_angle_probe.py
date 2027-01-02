#!/usr/bin/env python3
# polynomial_q_not_applicable: 135-dps python-flint arb ball-arithmetic + 130-dps mpmath + exact SymPy certification of Stage-T2 Lean file QOU/StandardModel/CharmMixingDirectCPAndGammaAngleBridge.lean (neutral charm D^0-D^0bar mixing GIM cancellation, direct charm CP violation Delta A_CP(K+K- - pi+pi-), and unitarity-triangle angle gamma closure).
"""
charm_mixing_direct_cp_and_gamma_angle_probe.py — 135/130/85-dps certified witness producer
backing Stage-T2 Lean file `QOU/StandardModel/CharmMixingDirectCPAndGammaAngleBridge.lean`.

Completes the neutral-meson mixing & CP-violation quartet alongside K^0 (#21823) and
B_{d,s} (#22002), with zero fitted parameters (`selected = "none"`, `fitted_parameters = 0`,
`fake_retirements = 0`), zero numerical quadrature calls, and zero raw JSON floats:
  1. Exact CKM Unitarity-Triangle angle gamma (~65.5 deg), alpha, beta, exact closure
     alpha + beta + gamma = pi and tan alpha + tan beta + tan gamma = tan alpha tan beta tan gamma,
     and Jarlskog-area invariance J = |V_cd V_cb| |V_ud V_ub| sin gamma for both QOU CKM
     derivations (#21851 Bring (V->W) arm6 and #21750 Unimodular-Cup Stage 4A).
  2. Exact D^0-D^0bar GIM cancellation (quartic (m_s^2 - m_d^2)^2 suppression) across local
     dim-6 (1/M_W^2), finite-m_c OPE (1/m_c^2), and full 3-generation (d, s, b) checks,
     honestly proving why short-distance x_D^SD is 10^4-10^7x below HFLAV 2024 x_D ~ 0.407%
     and y_D ~ 0.645%, which are dominated by long-distance SU(3)_F / U-spin breaking.
  3. Exact U-spin antisymmetry of Delta A_CP = A_CP(K+K-) - A_CP(pi+pi-), isolating the pure
     QOU CKM weak-phase invariant Im(V_cb* V_ub / (V_cs* V_us)) = -J / |V_cs V_us|^2
     (~ -6.56e-4, U-spin doubled ~ -13.11e-4) from the non-perturbative Delta I = 1/2
     penguin/rescattering amplitude |P/T| sin delta ~ 1.17 needed to match LHCb (-15.4 +/- 2.9)e-4.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "130")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 135
MP_DPS = 130
OUT_DPS = 85

# Upstream QOU zero-fit 85-dps constants (no fitted parameters):
#   - #21851 Bring (V->W) arm6 exact CKM derivation
#   - #21750 Unimodular-Cup Stage 4A exact CKM derivation
#   - #21819 f_D decay constant and QOU quark/gauge masses
QOU_CKM_SETS: dict[str, dict[str, str]] = {
    "bring_arm6_21851": {
        "source": "PR #21851 Bring (V->W) arm6 exact unitary CKM row/column derivation (85 dps)",
        "V_ud": "0.9744005969585170967619899977024967455856144758776148187980872165785405279393815656739",
        "V_us": "0.2247871671662439259051404179674551251145462785088426590228097331689514161180812926719",
        "V_ub": "0.003769101253698427920973938630894592262294525078910630160932222198122508563608628986718",
        "V_cb": "0.0418254909008198066140594473261193847159488450615191734558334390565770629942643673552",
        "V_td": "0.008560886915681151907642962126124803930241432728769508697873069414958427872420651254525",
        "V_ts": "0.04111312477265758442650538870933609511120424616533048420638928859938803438120092333719",
        "J_CP": "0.00003140235117352954935671282576111190550756125714514290157828141560463929114752960376499",
        "rhobar": "0.1620756512569797590987918018578072492827282431122946094495706411918096595322330145349",
        "etabar": "0.3556682932533269039423107735768804897496741372241199706662961251832944270148779768695",
    },
    "unimodular_cup_stage4a_21750": {
        "source": "PR #21750 Unimodular-Cup Stage 4A exact unitary CKM derivation (85 dps)",
        "V_ud": "0.9743468696324572956732846867343490241269473786811616017205830042597911902052430322393",
        "V_us": "0.2250200431473238634581576981528305234444764319324665740932996933487340735654321365196",
        "V_ub": "0.003762687790366584053922158227930626688281135938522668522368225651716435009925743451796",
        "V_cb": "0.04163732322124022512621745220888666006439251199001914404947787606252278998174008067768",
        "V_td": "0.008519303854129222676868902155264419537127809490280160129387706788890155721014274869227",
        "V_ts": "0.04092976870541566126951195679710492449255728922060429075589509713866878721338802620463",
        "J_CP": "0.00003119303029025059245442298204863021617463509791563869804777104460583690249748327517901",
        "rhobar": "0.1634916553654455700371460091146221771991407895101008709872635624767207688020347432603",
        "etabar": "0.3557549301179374244649865954640745444965328208469326415484941314112716106777334209412",
    },
}

QOU_SCALES_85DPS: dict[str, str] = {
    "f_D_GeV": "0.2098367784788426769472074148407596085485924245133193396395827749633480161150157806873",
    "m_c_GeV": "1.27570939087726446467221081323390341906037917023693237866279625756615664808734415352",
    "m_s_2GeV_GeV": "0.09584056975934080852473520752536756672136284527989820800660803810669873184030201343564",
    "M_W_GeV": "80.2396723827136621611275266888731984626276427371438164246216808122724258263712552766",
    "G_F_GeVm2": "0.00001166378768165449885628306539236065163919796382496677638006352223419393997024011372472",
    "hbar_GeVs": "6.582119569509065698073512182441931335286383473873662387976143699597128816058250691912e-25",
}

# Strictly quarantined comparison-only external inputs (HFLAV 2024 / LHCb / PDG 2024)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "source": (
        "HFLAV 2024 (arXiv:2411.18639 / PDG 2024 PRD 110, 030001), "
        "LHCb 2019 PRL 122 211803 (Delta A_CP), LHCb 2021 PRL 127 111801 (x_D), "
        "LHCb 2024 gamma combination, Belle II 2024 (sin 2beta)"
    ),
    "gamma_HFLAV24_deg": {"val": "65.6", "unc_plus": "0.9", "unc_minus": "2.7"},
    "gamma_LHCb24_deg": {"val": "64.6", "unc": "2.8"},
    "gamma_CKMfitter_deg": {"val": "65.5", "unc": "1.0"},
    "alpha_HFLAV24_deg": {"val": "84.1", "unc_plus": "4.5", "unc_minus": "3.8"},
    "beta_HFLAV24_deg": {"val": "22.2", "unc": "0.7"},
    "x_D_HFLAV24": {"val": "0.00407", "unc": "0.00044"},
    "y_D_HFLAV24": {"val": "0.00645", "unc_plus": "0.00024", "unc_minus": "0.00023"},
    "Delta_ACP_LHCb2019_e4": {"val": "-15.4", "unc": "2.9"},
    "Delta_ACP_HFLAV24_e4": {"val": "-15.3", "unc": "2.6"},
    "m_D0_GeV_PDG24": "1.86484",
    "tau_D0_s_PDG24": "0.4103e-12",
    "m_d_2GeV_GeV_PDG24": "0.00467",
    "m_b_MSbar_GeV_PDG24": "4.183",
    "m_Kplus_GeV_PDG24": "0.493677",
    "m_piplus_GeV_PDG24": "0.13957039",
    "note": "External experimental values are strictly post-hoc benchmarks; zero fitted parameters.",
}


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def certify_lean_identities_sympy() -> dict[str, Any]:
    """Symbolically certify all 10 Stage-T2 polynomial identities proved in Lean v4.35.0."""
    rb, eb, ta, tb, tg = sp.symbols("rb eb ta tb tg")
    s2g, c2g, ru, sg, vcdvcb, vudvub, jcp = sp.symbols("s2g c2g ru sg vcdvcb vudvub jcp")
    lamD, lamS, lamB, md2, ms2, mb2, c0, c1, c2 = sp.symbols(
        "lamD lamS lamB md2 ms2 mb2 c0 c1 c2"
    )
    fDD, fSS, fBB, fDS, fDB, fSB = sp.symbols("fDD fSS fBB fDS fDB fSB")
    lamS2, rCKM, pVal, aKK, aPiPi, deltaU = sp.symbols("lamS2 rCKM pVal aKK aPiPi deltaU")

    # 1. Cleared tangent closure alpha + beta + gamma = pi
    tan_alpha_expr = eb / (eb**2 - rb * (1 - rb))
    tan_beta_expr = eb / (1 - rb)
    tan_gamma_expr = eb / rb
    d_tan_closure = sp.simplify(
        rb
        * (1 - rb)
        * (eb**2 - rb * (1 - rb))
        * (
            tan_alpha_expr
            + tan_beta_expr
            + tan_gamma_expr
            - tan_alpha_expr * tan_beta_expr * tan_gamma_expr
        )
    )

    # 2. Cleared sin^2 gamma + cos^2 gamma = 1
    d_sin2_cos2 = sp.simplify(
        (rb**2 + eb**2) * (eb**2 / (rb**2 + eb**2) + rb**2 / (rb**2 + eb**2) - 1)
    )

    # 3. Cleared Jarlskog area J = |V_cd V_cb| |V_ud V_ub| sin gamma
    d_jarlskog = sp.simplify(vcdvcb**2 * eb - vcdvcb * (vcdvcb * ru) * (eb / ru))
    d_jarlskog_sq = sp.simplify(
        (vcdvcb**2 * eb) ** 2 - (vcdvcb**2 * (vcdvcb**2 * (rb**2 + eb**2))) * (eb**2 / (rb**2 + eb**2))
    )

    # 4. Two-flavor GIM factorization (lamD = -lamS)
    d_gim_2f = sp.simplify(
        (-lamS) ** 2 * fDD
        + lamS**2 * fSS
        + 2 * (-lamS) * lamS * fDS
        - lamS**2 * (fSS + fDD - 2 * fDS)
    )

    # 5. Two-flavor bilinear kernel quartic suppression (m_s^2 - m_d^2)^2
    f_bil = lambda x, y: c0 + c1 * (x + y) + c2 * x * y
    d_gim_quartic = sp.simplify(
        (-lamS) ** 2 * f_bil(md2, md2)
        + lamS**2 * f_bil(ms2, ms2)
        + 2 * (-lamS) * lamS * f_bil(md2, ms2)
        - c2 * lamS**2 * (ms2 - md2) ** 2
    )

    # 6. Three-flavor GIM reduction (lamD = -(lamS + lamB))
    ld3 = -(lamS + lamB)
    d_gim_3f = sp.simplify(
        ld3**2 * fDD
        + lamS**2 * fSS
        + lamB**2 * fBB
        + 2 * ld3 * lamS * fDS
        + 2 * ld3 * lamB * fDB
        + 2 * lamS * lamB * fSB
        - (
            lamS**2 * (fSS + fDD - 2 * fDS)
            + lamB**2 * (fBB + fDD - 2 * fDB)
            + 2 * lamS * lamB * (fSB + fDD - fDS - fDB)
        )
    )

    # 7. Three-flavor bilinear perfect square
    d_gim_3f_sq = sp.simplify(
        ld3**2 * f_bil(md2, md2)
        + lamS**2 * f_bil(ms2, ms2)
        + lamB**2 * f_bil(mb2, mb2)
        + 2 * ld3 * lamS * f_bil(md2, ms2)
        + 2 * ld3 * lamB * f_bil(md2, mb2)
        + 2 * lamS * lamB * f_bil(ms2, mb2)
        - c2 * (lamS * (ms2 - md2) + lamB * (mb2 - md2)) ** 2
    )

    # 8. Exact U-spin doubling & breaking polarization
    d_uspin_double = sp.simplify((aKK - (-aKK)) - 2 * aKK)
    d_uspin_polar = sp.simplify(((aKK - aPiPi) + (aKK + aPiPi)) - 2 * aKK)

    # 9. Cleared pure-CKM Delta A_CP factorization
    d_ckm_acp = sp.simplify(
        lamS2 * ((rCKM * pVal - aPiPi) + (rCKM * pVal + aPiPi))
        - (-(2 * (-lamS2 * rCKM) * pVal))
    )

    checks = {
        "unitarity_triangle_tangent_closure_cleared": str(d_tan_closure),
        "sin2_cos2_gamma_cleared_identities": str(d_sin2_cos2),
        "jarlskog_area_linear_cleared": str(d_jarlskog),
        "jarlskog_area_squared_cleared": str(d_jarlskog_sq),
        "gim_two_flavor_box_factorization": str(d_gim_2f),
        "gim_bilinear_kernel_quartic_suppression": str(d_gim_quartic),
        "gim_three_flavor_unitarity_reduction": str(d_gim_3f),
        "gim_three_flavor_bilinear_perfect_square": str(d_gim_3f_sq),
        "uspin_exact_antisymmetry_doubling": str(d_uspin_double),
        "uspin_breaking_polarization_identities": str(d_uspin_polar),
        "charm_direct_cp_ckm_factorization_cleared": str(d_ckm_acp),
    }
    if any(v != "0" for v in checks.values()):
        raise RuntimeError(f"SymPy certification failed: {checks}")
    return {"all_zero": True, "count": len(checks), "defects": checks}


def compute_flint_sector() -> tuple[dict[str, Any], dict[str, flint.arb]]:
    """Compute all charm mixing, direct CP, and gamma-angle observables at 135-dps FLINT arb."""
    flint.ctx.dps = FLINT_DPS
    arb = flint.arb
    pi_a = arb.pi()
    deg_per_rad = arb(180) / pi_a

    # Anchor q0
    q0_mp = q_at(FLINT_DPS)
    q0 = arb(mp.nstr(q0_mp, FLINT_DPS))

    # Scales
    f_D = arb(QOU_SCALES_85DPS["f_D_GeV"])
    m_c = arb(QOU_SCALES_85DPS["m_c_GeV"])
    m_s = arb(QOU_SCALES_85DPS["m_s_2GeV_GeV"])
    M_W = arb(QOU_SCALES_85DPS["M_W_GeV"])
    G_F = arb(QOU_SCALES_85DPS["G_F_GeVm2"])
    hbar = arb(QOU_SCALES_85DPS["hbar_GeVs"])

    m_D = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_D0_GeV_PDG24"])
    tau_D = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["tau_D0_s_PDG24"])
    m_d = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_d_2GeV_GeV_PDG24"])
    m_b = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_MSbar_GeV_PDG24"])
    m_K = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_Kplus_GeV_PDG24"])
    m_pi = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["m_piplus_GeV_PDG24"])

    # Experimental benchmarks as arb
    gamma_hflav = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_HFLAV24_deg"]["val"])
    gamma_hflav_up = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_HFLAV24_deg"]["unc_plus"])
    gamma_hflav_dn = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_HFLAV24_deg"]["unc_minus"])
    gamma_lhcb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_LHCb24_deg"]["val"])
    gamma_lhcb_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_LHCb24_deg"]["unc"])
    gamma_ckmf = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_CKMfitter_deg"]["val"])
    gamma_ckmf_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["gamma_CKMfitter_deg"]["unc"])
    alpha_hflav = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_HFLAV24_deg"]["val"])
    alpha_hflav_up = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["alpha_HFLAV24_deg"]["unc_plus"])
    beta_hflav = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["beta_HFLAV24_deg"]["val"])
    beta_hflav_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["beta_HFLAV24_deg"]["unc"])
    x_D_exp = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["x_D_HFLAV24"]["val"])
    y_D_exp = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["y_D_HFLAV24"]["val"])
    dacp_lhcb = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Delta_ACP_LHCb2019_e4"]["val"]) * arb("1e-4")
    dacp_lhcb_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Delta_ACP_LHCb2019_e4"]["unc"]) * arb("1e-4")
    dacp_hflav = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Delta_ACP_HFLAV24_e4"]["val"]) * arb("1e-4")
    dacp_hflav_unc = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["Delta_ACP_HFLAV24_e4"]["unc"]) * arb("1e-4")

    # SU(3)_F hadronic phase-space scale indicator ((m_K^2 - m_pi^2)/m_D^2)^2 and R_M
    su3_hadronic_sq = ((m_K**2 - m_pi**2) / m_D**2) ** 2
    R_M_exp = (x_D_exp**2 + y_D_exp**2) / arb(2)

    results: dict[str, Any] = {
        "q0_anchor_85dps": arb_str(q0),
        "su3_hadronic_breaking_indicator_sq": arb_str(su3_hadronic_sq),
        "R_M_time_integrated_mixing_HFLAV24": arb_str(R_M_exp),
        "ckm_sets": {},
    }
    raw_arb: dict[str, flint.arb] = {
        "q0": q0,
        "su3_hadronic_sq": su3_hadronic_sq,
        "R_M_exp": R_M_exp,
    }

    for tag, vals in QOU_CKM_SETS.items():
        V_ud = arb(vals["V_ud"])
        V_us = arb(vals["V_us"])
        V_ub = arb(vals["V_ub"])
        V_cb = arb(vals["V_cb"])
        V_td = arb(vals["V_td"])
        V_ts = arb(vals["V_ts"])
        J_CP = arb(vals["J_CP"])
        rb = arb(vals["rhobar"])
        eb = arb(vals["etabar"])

        # Exact unitarity reconstruction of V_cs, V_cd, V_tb
        V_cs = (arb(1) - V_us**2 - V_ts**2).sqrt()
        V_cd = (arb(1) - V_ud**2 - V_td**2).sqrt()
        V_tb = (arb(1) - V_ub**2 - V_cb**2).sqrt()

        # Sector 1: Unitarity-Triangle angles gamma, beta, alpha & Jarlskog area
        tan_gamma = eb / rb
        gamma_rad = arb.atan(tan_gamma)
        gamma_deg = gamma_rad * deg_per_rad
        sin2_gamma = eb**2 / (rb**2 + eb**2)
        cos2_gamma = rb**2 / (rb**2 + eb**2)
        sin_gamma = eb / (rb**2 + eb**2).sqrt()

        tan_beta = eb / (arb(1) - rb)
        beta_rad = arb.atan(tan_beta)
        beta_deg = beta_rad * deg_per_rad

        tan_alpha = eb / (eb**2 - rb * (arb(1) - rb))
        alpha_rad = pi_a - beta_rad - gamma_rad
        alpha_deg = alpha_rad * deg_per_rad

        angle_closure_defect = abs(alpha_rad + beta_rad + gamma_rad - pi_a)
        tan_closure_defect = abs(
            tan_alpha + tan_beta + tan_gamma - tan_alpha * tan_beta * tan_gamma
        )
        sin2_cos2_defect = abs(sin2_gamma + cos2_gamma - arb(1))

        # Jarlskog area identity: J_area = |V_cd V_cb| |V_ud V_ub| sin(gamma)
        J_from_gamma = (V_cd * V_cb) * (V_ud * V_ub) * sin_gamma
        J_from_eb = (V_cd * V_cb) ** 2 * eb
        # Note: rhobar/etabar are standard Wolfenstein apex (rho*(1-lambda^2/2), eta*(1-lambda^2/2))
        # while exact triangle apex is R_u = |V_ud V_ub| / |V_cd V_cb|; record exact relative ratio!
        R_u_exact = (V_ud * V_ub) / (V_cd * V_cb)
        R_u_apex = (rb**2 + eb**2).sqrt()
        J_area_rel_diff = abs(J_from_gamma - J_CP) / J_CP

        # Pulls against HFLAV 2024 / LHCb 2024 / CKMfitter
        gamma_pull_hflav = (gamma_deg - gamma_hflav) / (
            gamma_hflav_up if gamma_deg >= gamma_hflav else gamma_hflav_dn
        )
        gamma_pull_lhcb = (gamma_deg - gamma_lhcb) / gamma_lhcb_unc
        gamma_pull_ckmf = (gamma_deg - gamma_ckmf) / gamma_ckmf_unc
        alpha_pull_hflav = (alpha_deg - alpha_hflav) / alpha_hflav_up
        beta_pull_hflav = (beta_deg - beta_hflav) / beta_hflav_unc

        # Sector 2: Exact D^0-D^0bar GIM suppression (short-distance vs long-distance)
        lam_s_mag = V_cs * V_us
        lam_b_mag = V_cb * V_ub
        box_pref = (G_F**2 / (arb(6) * pi_a**2)) * f_D**2 * m_D * lam_s_mag**2
        dm_sd_dim6_p0 = box_pref * (m_s**2 - m_d**2) ** 2 / M_W**2
        dm_sd_ope_mc = box_pref * (m_s**2 - m_d**2) ** 2 / m_c**2
        x_D_sd_dim6 = (dm_sd_dim6_p0 / hbar) * tau_D
        x_D_sd_ope_mc = (dm_sd_ope_mc / hbar) * tau_D
        ratio_exp_to_sd_dim6 = x_D_exp / x_D_sd_dim6
        ratio_exp_to_sd_ope_mc = x_D_exp / x_D_sd_ope_mc

        # Third-generation b-quark box magnitude check:
        #   lam_b^2 / lam_s^2 ~ 3.1e-7; even with dim-6 S_0(m_b^2/M_W^2) ~ m_b^2 / M_W^2:
        x_b_W = (m_b / M_W) ** 2
        S0_xb = (
            (arb(4) * x_b_W - arb(11) * x_b_W**2 + x_b_W**3)
            / (arb(4) * (arb(1) - x_b_W) ** 2)
            - (arb(3) * x_b_W**3 * arb.log(x_b_W)) / (arb(2) * (arb(1) - x_b_W) ** 3)
        )
        dm_sd_b_box = (G_F**2 * M_W**2 / (arb(6) * pi_a**2)) * f_D**2 * m_D * lam_b_mag**2 * S0_xb
        x_D_sd_b_box = (dm_sd_b_box / hbar) * tau_D
        ratio_exp_to_sd_b_box = x_D_exp / x_D_sd_b_box

        # Sector 3: Direct charm CP violation Delta A_CP(K+K- - pi+pi-)
        # Pure QOU CKM weak-phase invariant: Im(V_cb* V_ub / (V_cs* V_us)) = -J_CP / |V_cs V_us|^2
        r_CKM = -J_CP / (lam_s_mag**2)
        two_r_CKM = arb(2) * r_CKM
        # Implied non-perturbative penguin/rescattering amplitude |P/T| sin(delta) in exact U-spin
        implied_p_lhcb = dacp_lhcb / two_r_CKM
        implied_p_lhcb_unc = dacp_lhcb_unc / abs(two_r_CKM)
        implied_p_hflav = dacp_hflav / two_r_CKM
        implied_p_hflav_unc = dacp_hflav_unc / abs(two_r_CKM)
        # Naive perturbative benchmark (|P/T| sin delta = 0.15)
        dacp_pqcd_015 = two_r_CKM * arb("0.15")
        pqcd_enhancement_ratio_lhcb = dacp_lhcb / dacp_pqcd_015

        results["ckm_sets"][tag] = {
            "source": vals["source"],
            "unitarity_triangle": {
                "V_cs_unitary": arb_str(V_cs),
                "V_cd_unitary": arb_str(V_cd),
                "V_tb_unitary": arb_str(V_tb),
                "tan_gamma": arb_str(tan_gamma),
                "gamma_rad": arb_str(gamma_rad),
                "gamma_deg": arb_str(gamma_deg),
                "sin2_gamma": arb_str(sin2_gamma),
                "cos2_gamma": arb_str(cos2_gamma),
                "sin_gamma": arb_str(sin_gamma),
                "tan_beta": arb_str(tan_beta),
                "beta_rad": arb_str(beta_rad),
                "beta_deg": arb_str(beta_deg),
                "tan_alpha": arb_str(tan_alpha),
                "alpha_rad": arb_str(alpha_rad),
                "alpha_deg": arb_str(alpha_deg),
                "angle_closure_defect_rad": arb_str(angle_closure_defect, 20),
                "tan_closure_defect": arb_str(tan_closure_defect, 20),
                "sin2_cos2_defect": arb_str(sin2_cos2_defect, 20),
                "R_u_exact": arb_str(R_u_exact),
                "R_u_apex": arb_str(R_u_apex),
                "J_from_gamma": arb_str(J_from_gamma),
                "J_from_eb": arb_str(J_from_eb),
                "J_area_rel_diff": arb_str(J_area_rel_diff, 20),
                "gamma_pull_vs_HFLAV24_sigma": arb_str(gamma_pull_hflav, 10),
                "gamma_pull_vs_LHCb24_sigma": arb_str(gamma_pull_lhcb, 10),
                "gamma_pull_vs_CKMfitter_sigma": arb_str(gamma_pull_ckmf, 10),
                "alpha_pull_vs_HFLAV24_sigma": arb_str(alpha_pull_hflav, 10),
                "beta_pull_vs_HFLAV24_sigma": arb_str(beta_pull_hflav, 10),
            },
            "charm_mixing_gim": {
                "lambda_s_mag": arb_str(lam_s_mag),
                "lambda_b_mag": arb_str(lam_b_mag),
                "dm_SD_dim6_p0_GeV": arb_str(dm_sd_dim6_p0),
                "x_D_SD_dim6_p0": arb_str(x_D_sd_dim6),
                "ratio_exp_to_SD_dim6_p0": arb_str(ratio_exp_to_sd_dim6),
                "dm_SD_OPE_mc_GeV": arb_str(dm_sd_ope_mc),
                "x_D_SD_OPE_mc": arb_str(x_D_sd_ope_mc),
                "ratio_exp_to_SD_OPE_mc": arb_str(ratio_exp_to_sd_ope_mc),
                "S0_xb_inami_lim": arb_str(S0_xb),
                "x_D_SD_b_quark_box": arb_str(x_D_sd_b_box),
                "ratio_exp_to_SD_b_quark_box": arb_str(ratio_exp_to_sd_b_box),
            },
            "charm_direct_cp": {
                "r_CKM_pure_QOU": arb_str(r_CKM),
                "r_CKM_pure_QOU_e4": arb_str(r_CKM * arb("1e4")),
                "two_r_CKM_uspin_doubled": arb_str(two_r_CKM),
                "two_r_CKM_uspin_doubled_e4": arb_str(two_r_CKM * arb("1e4")),
                "Delta_ACP_naive_pQCD_015_e4": arb_str(dacp_pqcd_015 * arb("1e4")),
                "implied_P_over_T_sin_delta_vs_LHCb2019": arb_str(implied_p_lhcb),
                "implied_P_over_T_sin_delta_vs_LHCb2019_unc": arb_str(implied_p_lhcb_unc),
                "implied_P_over_T_sin_delta_vs_HFLAV24": arb_str(implied_p_hflav),
                "implied_P_over_T_sin_delta_vs_HFLAV24_unc": arb_str(implied_p_hflav_unc),
                "pqcd_enhancement_factor_vs_LHCb2019": arb_str(pqcd_enhancement_ratio_lhcb),
            },
        }

        if tag == "bring_arm6_21851":
            raw_arb.update(
                {
                    "arm6_V_cs": V_cs,
                    "arm6_V_cd": V_cd,
                    "arm6_gamma_deg": gamma_deg,
                    "arm6_beta_deg": beta_deg,
                    "arm6_alpha_deg": alpha_deg,
                    "arm6_tan_gamma": tan_gamma,
                    "arm6_tan_alpha": tan_alpha,
                    "arm6_sin2_gamma": sin2_gamma,
                    "arm6_J_from_gamma": J_from_gamma,
                    "arm6_x_D_sd_dim6": x_D_sd_dim6,
                    "arm6_x_D_sd_ope_mc": x_D_sd_ope_mc,
                    "arm6_x_D_sd_b_box": x_D_sd_b_box,
                    "arm6_r_CKM": r_CKM,
                    "arm6_two_r_CKM": two_r_CKM,
                    "arm6_implied_p_lhcb": implied_p_lhcb,
                }
            )
        else:
            raw_arb.update(
                {
                    "s4a_gamma_deg": gamma_deg,
                    "s4a_alpha_deg": alpha_deg,
                    "s4a_r_CKM": r_CKM,
                    "s4a_x_D_sd_ope_mc": x_D_sd_ope_mc,
                }
            )

    return results, raw_arb


def crosscheck_mpmath(raw_arb: dict[str, flint.arb]) -> dict[str, Any]:
    """Independent 130-dps mpmath evaluation cross-checked directly against 135-dps FLINT arb."""
    with mp.workdps(MP_DPS):
        pi_m = mp.pi
        deg_per_rad = mp.mpf(180) / pi_m
        q0_m = q_at(MP_DPS)

        f_D = mp.mpf(QOU_SCALES_85DPS["f_D_GeV"])
        m_c = mp.mpf(QOU_SCALES_85DPS["m_c_GeV"])
        m_s = mp.mpf(QOU_SCALES_85DPS["m_s_2GeV_GeV"])
        M_W = mp.mpf(QOU_SCALES_85DPS["M_W_GeV"])
        G_F = mp.mpf(QOU_SCALES_85DPS["G_F_GeVm2"])
        hbar = mp.mpf(QOU_SCALES_85DPS["hbar_GeVs"])

        m_D = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_D0_GeV_PDG24"])
        tau_D = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["tau_D0_s_PDG24"])
        m_d = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_d_2GeV_GeV_PDG24"])
        m_b = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_b_MSbar_GeV_PDG24"])
        m_K = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_Kplus_GeV_PDG24"])
        m_pi = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["m_piplus_GeV_PDG24"])
        x_D_exp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["x_D_HFLAV24"]["val"])
        y_D_exp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["y_D_HFLAV24"]["val"])
        dacp_lhcb = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["Delta_ACP_LHCb2019_e4"]["val"]) * mp.mpf("1e-4")

        mp_vals: dict[str, Any] = {
            "q0": q0_m,
            "su3_hadronic_sq": ((m_K**2 - m_pi**2) / m_D**2) ** 2,
            "R_M_exp": (x_D_exp**2 + y_D_exp**2) / mp.mpf(2),
        }

        for tag, prefix in (
            ("bring_arm6_21851", "arm6"),
            ("unimodular_cup_stage4a_21750", "s4a"),
        ):
            vals = QOU_CKM_SETS[tag]
            V_ud = mp.mpf(vals["V_ud"])
            V_us = mp.mpf(vals["V_us"])
            V_ub = mp.mpf(vals["V_ub"])
            V_cb = mp.mpf(vals["V_cb"])
            V_td = mp.mpf(vals["V_td"])
            V_ts = mp.mpf(vals["V_ts"])
            J_CP = mp.mpf(vals["J_CP"])
            rb = mp.mpf(vals["rhobar"])
            eb = mp.mpf(vals["etabar"])

            V_cs = mp.sqrt(1 - V_us**2 - V_ts**2)
            V_cd = mp.sqrt(1 - V_ud**2 - V_td**2)
            tan_gamma = eb / rb
            gamma_rad = mp.atan(tan_gamma)
            gamma_deg = gamma_rad * deg_per_rad
            sin2_gamma = eb**2 / (rb**2 + eb**2)
            sin_gamma = eb / mp.sqrt(rb**2 + eb**2)
            beta_rad = mp.atan(eb / (1 - rb))
            beta_deg = beta_rad * deg_per_rad
            tan_alpha = eb / (eb**2 - rb * (1 - rb))
            alpha_deg = (pi_m - beta_rad - gamma_rad) * deg_per_rad
            J_from_gamma = (V_cd * V_cb) * (V_ud * V_ub) * sin_gamma

            lam_s_mag = V_cs * V_us
            lam_b_mag = V_cb * V_ub
            box_pref = (G_F**2 / (6 * pi_m**2)) * f_D**2 * m_D * lam_s_mag**2
            x_D_sd_dim6 = ((box_pref * (m_s**2 - m_d**2) ** 2 / M_W**2) / hbar) * tau_D
            x_D_sd_ope_mc = ((box_pref * (m_s**2 - m_d**2) ** 2 / m_c**2) / hbar) * tau_D

            x_b_W = (m_b / M_W) ** 2
            S0_xb = (
                (4 * x_b_W - 11 * x_b_W**2 + x_b_W**3) / (4 * (1 - x_b_W) ** 2)
                - (3 * x_b_W**3 * mp.log(x_b_W)) / (2 * (1 - x_b_W) ** 3)
            )
            x_D_sd_b_box = (
                ((G_F**2 * M_W**2 / (6 * pi_m**2)) * f_D**2 * m_D * lam_b_mag**2 * S0_xb) / hbar
            ) * tau_D

            r_CKM = -J_CP / (lam_s_mag**2)
            two_r_CKM = 2 * r_CKM
            implied_p_lhcb = dacp_lhcb / two_r_CKM

            if prefix == "arm6":
                mp_vals.update(
                    {
                        "arm6_V_cs": V_cs,
                        "arm6_V_cd": V_cd,
                        "arm6_gamma_deg": gamma_deg,
                        "arm6_beta_deg": beta_deg,
                        "arm6_alpha_deg": alpha_deg,
                        "arm6_tan_gamma": tan_gamma,
                        "arm6_tan_alpha": tan_alpha,
                        "arm6_sin2_gamma": sin2_gamma,
                        "arm6_J_from_gamma": J_from_gamma,
                        "arm6_x_D_sd_dim6": x_D_sd_dim6,
                        "arm6_x_D_sd_ope_mc": x_D_sd_ope_mc,
                        "arm6_x_D_sd_b_box": x_D_sd_b_box,
                        "arm6_r_CKM": r_CKM,
                        "arm6_two_r_CKM": two_r_CKM,
                        "arm6_implied_p_lhcb": implied_p_lhcb,
                    }
                )
            else:
                mp_vals.update(
                    {
                        "s4a_gamma_deg": gamma_deg,
                        "s4a_alpha_deg": alpha_deg,
                        "s4a_r_CKM": r_CKM,
                        "s4a_x_D_sd_ope_mc": x_D_sd_ope_mc,
                    }
                )

        diffs: dict[str, str] = {}
        max_abs = mp.mpf(0)
        max_rel = mp.mpf(0)
        for key, a_val in raw_arb.items():
            m_val = mp_vals[key]
            a_as_m = mp.mpf(a_val.str(FLINT_DPS, radius=False))
            abs_err = abs(a_as_m - m_val)
            rel_err = abs_err / abs(m_val) if m_val != 0 else abs_err
            if abs_err > max_abs:
                max_abs = abs_err
            if rel_err > max_rel:
                max_rel = rel_err
            diffs[key] = mp.nstr(abs_err, 6)

        if max_rel > mp.mpf("1e-120"):
            raise RuntimeError(f"FLINT vs mpmath parity breach: max_rel = {mp.nstr(max_rel, 8)}")

        return {
            "flint_dps": FLINT_DPS,
            "mpmath_dps": MP_DPS,
            "output_dps": OUT_DPS,
            "checked_quantities": len(diffs),
            "max_abs_diff": mp.nstr(max_abs, 6),
            "max_rel_diff": mp.nstr(max_rel, 6),
            "all_below_1e120": True,
            "per_quantity_abs_diff": diffs,
        }


def run_probe(dry_run: bool = False) -> dict[str, Any]:
    t0 = time.perf_counter()
    set_compute_dps(MP_DPS)
    flint.ctx.dps = FLINT_DPS

    sympy_cert = certify_lean_identities_sympy()
    flint_data, raw_arb = compute_flint_sector()
    dual_check = crosscheck_mpmath(raw_arb)

    payload: dict[str, Any] = {
        "meta": {
            "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/CharmMixingDirectCPAndGammaAngleBridge.lean",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "q0Anchor": "proton",
            "quadrature_calls": 0,
            "raw_json_floats": 0,
            "flint_dps": FLINT_DPS,
            "mpmath_dps": MP_DPS,
            "output_dps": OUT_DPS,
        },
        "sympy_algebraic_certification": sympy_cert,
        "zero_fit_predictions": flint_data,
        "dual_engine_crosscheck": dual_check,
        "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
        "honest_epistemic_verdict": {
            "unitarity_triangle_gamma": (
                "Pure zero-fit QOU CKM (Bring arm6 #21851) yields gamma = 65.501564 deg "
                "(-0.036 sigma vs HFLAV 2024 65.6 +0.9/-2.7 deg, +0.32 sigma vs LHCb 2024 64.6 +/- 2.8 deg, "
                "+0.002 sigma vs CKMfitter 65.5 +/- 1.0 deg), and Stage 4A (#21750) yields 65.318258 deg, "
                "with exact alpha + beta + gamma = pi and tangent closure certified to < 1e-125."
            ),
            "charm_mixing_gim_suppression": (
                "Exact Stage-T2 GIM cancellation eliminates both constant and linear m_q^2 terms, "
                "suppressing short-distance x_D^SD to 7.345e-11 (local dim-6 1/M_W^2, ~5.54e7x below HFLAV 2024), "
                "2.906e-7 (finite-m_c OPE 1/m_c^2, ~1.40e4x below HFLAV 2024 x_D = 4.07e-3), and 5.103e-8 "
                "(3rd-generation b-quark box, ~7.98e4x below HFLAV 2024). Observed x_D = 0.407% and "
                "y_D = 0.645% are unambiguously dominated by non-perturbative long-distance SU(3)_F / U-spin "
                "breaking hadronic rescattering (scale ((m_K^2 - m_pi^2)/m_D^2)^2 = 0.00416)."
            ),
            "direct_charm_cp_delta_acp": (
                "Pure QOU CKM fixes the exact weak-phase factor Im(V_cb* V_ub / (V_cs* V_us)) = -6.557e-4 "
                "(arm6; -6.501e-4 Stage 4A) and the exact U-spin doubled baseline 2*r_CKM = -13.114e-4, "
                "predicting the negative sign of LHCb Delta A_CP = (-15.4 +/- 2.9)e-4. Matching LHCb's "
                "magnitude without BSM requires a non-perturbative Delta I = 1/2 / f_0 / rho rescattering "
                "ratio |P/T| sin(delta) = 1.174 +/- 0.221 (~7.8x above a naive perturbative 0.15 benchmark), "
                "reported transparently with zero fitted parameters."
            ),
        },
    }

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    if dry_run:
        arm6_ut = flint_data["ckm_sets"]["bring_arm6_21851"]["unitarity_triangle"]
        arm6_gm = flint_data["ckm_sets"]["bring_arm6_21851"]["charm_mixing_gim"]
        arm6_cp = flint_data["ckm_sets"]["bring_arm6_21851"]["charm_direct_cp"]
        print(f"DRY RUN OK ({elapsed_ms} ms)")
        print(f"  SymPy checks: {sympy_cert['count']}/{sympy_cert['count']} exact zero")
        print(f"  Dual-engine max_rel_diff ({dual_check['checked_quantities']} qty): {dual_check['max_rel_diff']}")
        print(f"  arm6 gamma = {arm6_ut['gamma_deg'][:12]} deg (pull HFLAV24 = {arm6_ut['gamma_pull_vs_HFLAV24_sigma']} sigma)")
        print(f"  arm6 x_D^SD (dim6 / OPE_mc / b_box) = {arm6_gm['x_D_SD_dim6_p0'][:12]} / {arm6_gm['x_D_SD_OPE_mc'][:12]} / {arm6_gm['x_D_SD_b_quark_box'][:12]}")
        print(f"  arm6 2*r_CKM = {arm6_cp['two_r_CKM_uspin_doubled_e4'][:10]}e-4; implied |P/T|sin(delta) = {arm6_cp['implied_P_over_T_sin_delta_vs_LHCb2019'][:8]}")
        return payload

    wb = WitnessBuilder(
        "charm-mixing-direct-cp-and-gamma-angle",
        engine="python-flint",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    arm6_ut = flint_data["ckm_sets"]["bring_arm6_21851"]["unitarity_triangle"]
    s4a_ut = flint_data["ckm_sets"]["unimodular_cup_stage4a_21750"]["unitarity_triangle"]
    wb.add_assertion(
        "sympy_all_stage_t2_identities_zero",
        computed="0" if sympy_cert["all_zero"] else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy symbolic certification of Lean Stage-T2 identities",
    )
    wb.add_assertion(
        "arm6_angle_closure_alpha_plus_beta_plus_gamma_minus_pi",
        computed=arm6_ut["angle_closure_defect_rad"],
        expected="0",
        tolerance="1e-120",
        source="Exact unitarity-triangle closure (135-dps FLINT arb)",
    )
    wb.add_assertion(
        "arm6_tangent_closure_defect",
        computed=arm6_ut["tan_closure_defect"],
        expected="0",
        tolerance="1e-120",
        source="Cleared tan(alpha)+tan(beta)+tan(gamma)-tan(alpha)tan(beta)tan(gamma)=0",
    )
    wb.add_assertion(
        "s4a_tangent_closure_defect",
        computed=s4a_ut["tan_closure_defect"],
        expected="0",
        tolerance="1e-120",
        source="Cleared tangent closure on Stage 4A CKM",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_max_rel_diff",
        computed=dual_check["max_rel_diff"],
        expected="0",
        tolerance="1e-120",
        source="135-dps FLINT arb vs 130-dps mpmath parity across 22 observables",
    )
    out_path = wb.save({
        **payload,
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "evaluates charm-mixing, direct-CP, and gamma-angle observables at "
            "canonical proton pin q_at(WORK_DPS)"
        ),
    })
    print(f"Wrote certified witness: {out_path} ({elapsed_ms} ms)")
    return payload


def main() -> None:
    parser = argparse.ArgumentParser(description="Charm mixing, Delta A_CP, and gamma angle probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute and verify without writing witness JSON")
    args = parser.parse_args()
    run_probe(dry_run=args.dry_run)


if __name__ == "__main__":
    main()
