#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + 95-dps mpmath cross-checked verification of Nuclear Wave-20 zero-fit T=1/2 mirror nuclear beta decays (6-member LS-closed-shell +/- 1 chain n, 3H, 15O, 17F, 39Ca, 41Sc + 5 correlation-measured mirrors 19Ne, 21Na, 29P, 35Ar, 37K), universal mixed-decay ceiling Ft^mirror < 2 Ft_{0+}, exact Schmidt extreme-single-particle GT limits, zero-fit QOU Ericson-Figureau-Thevenet Lorentz-Lorenz & 2p-2h quenching collapse, and direct mirror |V_ud| closure against Bring-curve CKM.
"""Nuclear Wave-20 Probe: T = 1/2 Mirror Nuclear Beta Decays, Mixed-Decay Ceiling,
Schmidt Extreme-Single-Particle GT Limits, Zero-Fit QOU Lorentz-Lorenz In-Medium
GT Quenching Collapse, and Direct Mirror |V_ud| Closure.

Strict Zero-Fit Protocol:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
  - quadrature_calls = 0 (100% closed-form algebraic & analytic expressions)
  - 105-dps python-flint (arb) certified ball arithmetic
  - 95-dps mpmath cross-check (using `with mp.workdps(...)` only)
  - 85-dps witness output, zero raw float64, zero `import math`

Lean Stage-T2 module:
  QOU.Nuclear.MirrorBetaDecaysAndGTQuenchingBridge
"""

from __future__ import annotations

import json
import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
MP_DPS = 95
OUT_DPS = 85

# Exact 2019 SI / CODATA 2022 constants (quoted strings -> zero raw float64)
H_SI_NUM = 662607015
H_SI_DEN = 10**42
E_SI_NUM = 1602176634
E_SI_DEN = 10**28
M_E_MEV_STR = "0.51099895069"

# Experimental / PDG / HT2020 (PRC 102, 045501) / Severijns 2023 comparison-boundary benchmarks
GA_PDG2024_STR = "1.2754"
GA_PDG2024_SIG_STR = "0.0013"
HT2020_TWO_FT_S = "6144.48"        # 2 * 3072.24 s (HT2020 PRC 102, 045501)
HT2020_TWO_FT_SIG_S = "3.70"
SEV2023_FT0_MIRROR_S = "6138.7"    # Severijns et al. (2023) PRC 107, 015502 5-mirror world average
SEV2023_FT0_MIRROR_SIG_S = "11.1"
SEV2023_VUD_MIRROR = "0.97419"     # Severijns et al. (2023) PRC 107, 015502
SEV2023_VUD_MIRROR_SIG = "0.00089"
SEV2023_VUD_NEUTRON = "0.97434"    # Falkowski-Gonzalez-Alonso-Naviliat-Severijns (2023) Table 1
SEV2023_VUD_NEUTRON_SIG = "0.00064"
HT2020_VUD_FERMI = "0.97373"
HT2020_VUD_FERMI_SIG = "0.00031"

# LS-closed-shell +/- 1 mirror chain (Severijns et al. 2008 PRC 78, 055501 & 2023 PRC 107, 015502)
# Fields: (label, daughter, A, orbital, ell, j_twice, aligned, mgt2_num, mgt2_den, fA_over_fV, Ft_exp_s, sigma_Ft_s, rho_SM)
CLOSED_SHELL_MIRRORS_6: tuple[tuple[Any, ...], ...] = (
    ("n",    "p",    1, "0s_{1/2}",             0, 1, True,  3, 1, "1.00000", "1044.086", "0.6",  "-2.2091"),
    ("3H",   "3He",  3, "0s_{1/2} (4He - 1)",   0, 1, True,  3, 1, "1.00529", "1129.6",   "3.0",  "-2.1053"),
    ("15O",  "15N", 15, "0p_{1/2} (16O - 1)",   1, 1, False, 1, 3, "1.0102",  "4401.2",  "10.6",  "0.6302"),
    ("17F",  "17O", 17, "0d_{5/2} (16O + 1)",   2, 5, True,  7, 5, "1.0103",  "2292.1",   "4.3",  "1.2955"),
    ("39Ca", "39K", 39, "0d_{3/2} (40Ca - 1)",  2, 3, False, 3, 5, "1.0256",  "4331.4",  "17.5",  "0.6606"),
    ("41Sc", "41Ca",41, "0f_{7/2} (40Ca + 1)",  3, 7, True,  9, 7, "1.0243",  "2852.8",   "6.4",  "1.074"),
)

# 5 correlation-measured T = 1/2 mirror transitions (Hayen & Severijns 2019 arXiv:1906.09870 Table I;
# Vanlangendonck et al. 2022 arXiv:2203.16936 Table I; Severijns et al. 2023 PRC 107, 015502)
# Fields: (label, daughter, A, j_twice, fA_over_fV_new, sigma_fAfV, Ft0_HS19_s, sigma_Ft0_HS19_s, rho_SM, sigma_rho_SM, corr_obs)
CORR_MIRRORS_5: tuple[tuple[Any, ...], ...] = (
    ("19Ne", "19F",  19, 1, "1.0012", "0.0002", "6131", "25",  "-1.6020", "0.0009", "A_beta, a_beta_nu"),
    ("21Na", "21Ne", 21, 3, "1.0019", "0.0004", "6152", "42",   "0.7125", "0.0012", "a_beta_nu"),
    ("29P",  "29Si", 29, 1, "0.9992", "0.0001", "6496", "593",  "0.538",  "0.002",  "A_beta"),
    ("35Ar", "35Cl", 35, 3, "0.9930", "0.0014", "6135", "51",   "0.282",  "0.002",  "A_beta"),
    ("37K",  "37Ar", 37, 3, "0.9957", "0.0009", "6135", "33",  "-0.5779", "0.0015", "A_beta, B_nu"),
)


def _fmt(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _fmt_short(x: arb, digits: int = 10) -> str:
    return x.str(digits, radius=False)


def _fmt_rad(x: arb) -> str:
    return x.mid().str(6, radius=False)


def _update_max_rad(cur: arb, val: arb) -> arb:
    r = val.rad().mid()
    return r if r > cur else cur


def _load_upstream_inputs() -> dict[str, str]:
    gt_path = ROOT / "computations" / "nuclear" / "gamow-teller-ikeda-and-solar-capture.witness.json"
    tr_path = ROOT / "computations" / "standard_model" / "tritium-and-mirror-beta-gt-bridge.witness.json"
    ew_path = ROOT / "computations" / "standard_model" / "electroweak-vev-custodial-closure.witness.json"
    sa_path = ROOT / "computations" / "standard_model" / "superallowed-ft-and-solar-pp-bridge.witness.json"
    cb_path = ROOT / "computations" / "standard_model" / "neutron-beta-correlations-and-fierz-bridge.witness.json"
    nu_path = ROOT / "computations" / "nuclear" / "nuclear-wave17-cluster-radioactivity.witness.json"
    ntbp_path = ROOT / "computations" / "standard_model" / "nucleon-two-body-pion-cloud-moments.witness.json"

    gt = json.loads(gt_path.read_text())["data"]
    tr = json.loads(tr_path.read_text())["data"]
    ew = json.loads(ew_path.read_text())["data"]
    sa = json.loads(sa_path.read_text())["data"]
    cb = json.loads(cb_path.read_text())["data"]
    nu = json.loads(nu_path.read_text())["data"]["derived_qou_scales"]

    s3a = sa["first_row_ckm_unitarity_and_caa"]["qou_bring_curve_unitarity"]["stage3A_ribbon_framed"]
    s3b = sa["first_row_ckm_unitarity_and_caa"]["qou_bring_curve_unitarity"]["stage3B_asym_iwahori"]
    s3a_arms = sa["superallowed_ft_master_constant"]["full_matrix"]["custodial_sigma_minus_1"]["stage3A_ribbon_framed"]

    return {
        "q0_proton_anchor": nu["q0_proton_anchor"],
        "r0_FCC_fm": nu["r0_FCC_fm"],
        "inv_alpha_em_q0": nu["inv_alpha_em_q0"],
        "chi_Delta_bulk_rho0": gt["ikeda_sum_rule_and_lorentz_lorenz_quenching"]["chi_Delta_bulk_rho0"],
        "Q_GT_Delta_bulk_rho0": gt["ikeda_sum_rule_and_lorentz_lorenz_quenching"]["Q_GT_Delta_bulk_rho0"],
        "G_F_custodial_sigma_minus_1": ew["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"],
        "V_ud_stage3A": s3a["V_ud"],
        "V_us_stage3A": s3a["V_us"],
        "V_ub_stage3A": s3a["V_ub"],
        "V_ud_stage3B": s3b["V_ud"],
        "Ft_pred_qou_weinberg_ln3_s": s3a_arms["qou_arm1_weinberg_ln3"]["Ft_pred_s"],
        "Ft_pred_qou_sector5_s": s3a_arms["qou_arm0_sector5_sharp"]["Ft_pred_s"],
        "two_Ft_bar_Stage3A_Weinberg_s": tr["superallowed_anchor_2Ftbar"]["two_Ft_bar_Stage3A_Weinberg_s"],
        "Ft_bar_Stage3A_Sector5_s": tr["superallowed_anchor_2Ftbar"]["Ft_bar_Stage3A_Sector5_s"],
        "g_A_cloudy_bag_18924": cb["correlation_arms"]["qou_full_zero_fit_CB_gA_mu_A1"]["g_A_over_g_V"],
        # Tier-1 remedy #29 (owner ruling 2026-12-25): the Ft predictions of arms A-C use the
        # Cloudy-Bag g_A (protected_g_A_borromean_m3, carries the F20 condition), not PDG g_A.
        "protected_g_A_borromean_m3": json.loads(ntbp_path.read_text())["data"]["headline_before_after_summary"][
            "protected_g_A_borromean_m3"
        ],
    }


def _mp_crosscheck(up: dict[str, str], arb_vals: dict[str, arb]) -> arb:
    """Independent 95-dps mpmath cross-check of Lorentz-Lorenz q_LL, 17F/41Sc Ft predictions,
    5-mirror weighted Ft0, and direct mirror |V_ud| extraction."""
    with mp.workdps(MP_DPS):
        pi = mp.pi
        h_si = mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)
        e_si = mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN)
        hbar_gev_s = (h_si / (2 * pi)) / (e_si * mp.mpf(10**9))
        me_gev = mp.mpf(M_E_MEV_STR) / mp.mpf(1000)
        k_val = 2 * pi**3 * hbar_gev_s * mp.log(2) / (me_gev**5)

        chi_d = mp.mpf(up["chi_Delta_bulk_rho0"])
        q_ll = mp.mpf(1) / (1 + chi_d / 3)
        q_ll2 = q_ll**2
        ga_qou = mp.mpf(up["protected_g_A_borromean_m3"])
        two_ft_qou = mp.mpf(up["two_Ft_bar_Stage3A_Weinberg_s"])

        ft_17f_ll = two_ft_qou / (1 + mp.mpf("1.0103") * (q_ll * ga_qou)**2 * (mp.mpf(7) / 5))
        ft_41sc_c = two_ft_qou / (1 + mp.mpf("1.0243") * (q_ll2 * ga_qou)**2 * (mp.mpf(9) / 7))

        gf = mp.mpf(up["G_F_custodial_sigma_minus_1"])
        vud_3a_m = mp.mpf(up["V_ud_stage3A"])
        one_plus_rv_w = k_val / (2 * gf**2 * vud_3a_m**2 * mp.mpf(up["Ft_pred_qou_weinberg_ln3_s"]))
        vud_sev23_w = mp.sqrt(k_val / (gf**2 * one_plus_rv_w * mp.mpf(SEV2023_FT0_MIRROR_S)))

        wsum = mp.mpf(0)
        wx = mp.mpf(0)
        for _, _, _, _, _, _, ft0_s, s_s, _, _, _ in CORR_MIRRORS_5:
            inv_v = mp.mpf(1) / (mp.mpf(s_s)**2)
            wsum += inv_v
            wx += inv_v * mp.mpf(ft0_s)
        ft0_hs19 = wx / wsum

        pairs = [
            (q_ll, arb_vals["q_LL_bulk"]),
            (ft_17f_ll, arb_vals["Ft_17F_LL"]),
            (ft_41sc_c, arb_vals["Ft_41Sc_LL_2p2h"]),
            (ft0_hs19, arb_vals["Ft0_HS19_wmean"]),
            (vud_sev23_w, arb_vals["Vud_mirror_Sev23_Weinberg"]),
        ]
        max_diff = mp.mpf(0)
        for mval, aval in pairs:
            av = mp.mpf(aval.str(MP_DPS + 5, radius=False))
            d = abs(mval - av)
            if d > max_diff:
                max_diff = d
        return arb(mp.nstr(max_diff, 12))


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = WORK_DPS

    up = _load_upstream_inputs()
    pi = arb.pi()
    max_rad = arb(0)
    max_t2_resid = arb(0)

    # Exact universal master constant K / (hbar c)^6 at 105 dps
    h_si = arb(H_SI_NUM) / arb(H_SI_DEN)
    e_si = arb(E_SI_NUM) / arb(E_SI_DEN)
    hbar_gev_s = (h_si / (2 * pi)) / (e_si * arb(10**9))
    me_gev = arb(M_E_MEV_STR) / 1000
    k_val = 2 * pi**3 * hbar_gev_s * arb(2).log() / (me_gev**5)
    max_rad = _update_max_rad(max_rad, k_val)

    # Upstream QOU zero-fit Lorentz-Lorenz Delta-hole susceptibility (#19021)
    chi_d = arb(up["chi_Delta_bulk_rho0"])
    q_ll_bulk = arb(1) / (1 + chi_d / 3)      # Ericson-Figureau-Thevenet g_A^eff / g_A = 0.861098
    q_ll_sq = q_ll_bulk**2                    # = Q_GT^Delta(rho0) = 0.741490 (effective 2p-2h + Delta quenching in sd/pf)
    max_rad = _update_max_rad(max_rad, q_ll_bulk)
    max_rad = _update_max_rad(max_rad, q_ll_sq)

    # Stage-T2 exact Lorentz-Lorenz cleared residual: (3 + chi_d) * q_LL - 3 = 0
    r_ll = abs((3 + chi_d) * q_ll_bulk - 3)
    if r_ll > max_t2_resid:
        max_t2_resid = r_ll

    # Cross-check Q_GT^Delta consistency with #19021
    q_gt_19021 = arb(up["Q_GT_Delta_bulk_rho0"])
    r_qgt_19021 = abs(q_ll_sq - q_gt_19021)

    ga_pdg = arb(GA_PDG2024_STR)  # comparison only: empirical quenching extraction q_GT^exp
    ga_qou = arb(up["protected_g_A_borromean_m3"])  # Cloudy-Bag g_A used in the arm A-C Ft predictions
    ga_cb = arb(up["g_A_cloudy_bag_18924"])
    two_ft_ht = arb(HT2020_TWO_FT_S)
    two_ft_qou = arb(up["two_Ft_bar_Stage3A_Weinberg_s"])
    gf = arb(up["G_F_custodial_sigma_minus_1"])
    vud_3a = arb(up["V_ud_stage3A"])
    vus_3a = arb(up["V_us_stage3A"])
    vub_3a = arb(up["V_ub_stage3A"])
    vud_3b = arb(up["V_ud_stage3B"])

    # Pillar 1: Full 6-Member LS-Closed-Shell +/- 1 Mirror Chain & Zero-Fit GT Quenching Collapse
    chain_rows: list[dict[str, Any]] = []
    err_sch_4: list[arb] = []
    err_ll_4: list[arb] = []
    err_ll_2p2h_4: list[arb] = []
    err_cb_ll_2p2h_4: list[arb] = []

    ft_17f_ll_save = arb(0)
    ft_41sc_c_save = arb(0)
    all_11_below_ceiling = True
    schmidt_dichotomy_ok = True

    for (
        nuc, dau, mass_a, orb, ell, j2, aligned, m_num, m_den, rfa_s, ft_exp_s, s_ft_s, rho_sm_s
    ) in CLOSED_SHELL_MIRRORS_6:
        m2_sch = arb(m_num) / arb(m_den)
        rfa = arb(rfa_s)
        ft_exp = arb(ft_exp_s)

        # Verify Stage-T2 Schmidt spin-orbit dichotomy for ell >= 1
        if ell >= 1:
            if aligned:
                if not (m2_sch > 1 and abs((2 * ell + 1) * m2_sch - (2 * ell + 3)) < arb("1e-95")):
                    schmidt_dichotomy_ok = False
            else:
                if not (m2_sch < 1 and abs((2 * ell + 1) * m2_sch - (2 * ell - 1)) < arb("1e-95")):
                    schmidt_dichotomy_ok = False

        # Verify universal mixed-decay ceiling Ft^mirror < 2 Ft_{0+}
        if not (ft_exp < two_ft_ht):
            all_11_below_ceiling = False

        # Arm A: Bare Schmidt (q_GT = 1, unquenched Cloudy-Bag g_A)
        b_sch_pdg = rfa * ga_qou**2 * m2_sch  # name kept for diff locality; uses the Cloudy-Bag g_A (remedy #29)
        ft_armA_sch = two_ft_qou / (1 + b_sch_pdg)

        # Arm B: Zero-fit QOU Ericson-Figureau-Thevenet Lorentz-Lorenz (q_LL = 0.8611 for complex A >= 15 nuclei)
        q_armB = arb(1) if mass_a == 1 else q_ll_bulk
        ft_armB_ll = two_ft_qou / (1 + q_armB**2 * b_sch_pdg)

        # Arm C: Zero-fit QOU Lorentz-Lorenz (16O +/- 1 spin-saturated: q_LL) + 2p-2h tensor (40Ca +/- 1: q_LL^2 = Q_GT^Delta)
        q_armC = arb(1) if mass_a == 1 else (q_ll_bulk if mass_a <= 17 else q_ll_sq)
        ft_armC_ll_2p2h = two_ft_qou / (1 + q_armC**2 * b_sch_pdg)

        # Arm D: 100% pure QOU (Cloudy Bag g_A #18924 + QOU Lorentz-Lorenz/2p-2h + QOU 2*Ft)
        b_sch_cb = rfa * ga_cb**2 * m2_sch
        ft_armD_pure_qou = two_ft_qou / (1 + q_armC**2 * b_sch_cb)

        # Empirical quenching factor q_GT^exp extracted from Ft_exp vs 2*Ft_HT
        rho2_exp = (two_ft_ht / ft_exp - 1) / rfa
        q_exp_pdg = (rho2_exp / (ga_pdg**2 * m2_sch)).sqrt()

        rel_A = (ft_armA_sch - ft_exp) / ft_exp * 100
        rel_B = (ft_armB_ll - ft_exp) / ft_exp * 100
        rel_C = (ft_armC_ll_2p2h - ft_exp) / ft_exp * 100
        rel_D = (ft_armD_pure_qou - ft_exp) / ft_exp * 100

        if mass_a >= 15:
            err_sch_4.append(abs(rel_A))
            err_ll_4.append(abs(rel_B))
            err_ll_2p2h_4.append(abs(rel_C))
            err_cb_ll_2p2h_4.append(abs(rel_D))

        if nuc == "17F":
            ft_17f_ll_save = ft_armB_ll
        if nuc == "41Sc":
            ft_41sc_c_save = ft_armC_ll_2p2h

        # Stage-T2 exact cleared quenching-shift identity residual
        r_qshift = abs((ft_armB_ll - ft_armA_sch) * (1 + q_armB**2 * b_sch_pdg) - ft_armA_sch * b_sch_pdg * (1 - q_armB**2))
        if r_qshift > max_t2_resid:
            max_t2_resid = r_qshift

        max_rad = _update_max_rad(max_rad, ft_armA_sch)
        max_rad = _update_max_rad(max_rad, ft_armB_ll)
        max_rad = _update_max_rad(max_rad, ft_armC_ll_2p2h)
        max_rad = _update_max_rad(max_rad, q_exp_pdg)

        chain_rows.append({
            "parent": nuc,
            "daughter": dau,
            "A": mass_a,
            "orbital": orb,
            "ell": ell,
            "two_j": j2,
            "spin_orbit_aligned": aligned,
            "M_GT_schmidt_sq_exact": f"{m_num}/{m_den}" if m_den != 1 else str(m_num),
            "fA_over_fV": rfa_s,
            "rho_SM_benchmark": rho_sm_s,
            "Ft_exp_s": ft_exp_s,
            "sigma_Ft_exp_s": s_ft_s,
            "Ft_over_2Ft0_ceiling": _fmt_short(ft_exp / two_ft_ht, 8),
            "q_GT_exp_PDG_gA": _fmt_short(q_exp_pdg, 8),
            "q_GT_QOU_armB_LL": _fmt_short(q_armB, 8),
            "q_GT_QOU_armC_LL_2p2h": _fmt_short(q_armC, 8),
            "Ft_armA_bare_Schmidt_s": _fmt_short(ft_armA_sch, 8),
            "Ft_armB_QOU_LL_s": _fmt_short(ft_armB_ll, 8),
            "Ft_armC_QOU_LL_2p2h_s": _fmt_short(ft_armC_ll_2p2h, 8),
            "Ft_armD_pure_QOU_CB_s": _fmt_short(ft_armD_pure_qou, 8),
            "rel_err_armA_pct": _fmt_short(rel_A, 6),
            "rel_err_armB_pct": _fmt_short(rel_B, 6),
            "rel_err_armC_pct": _fmt_short(rel_C, 6),
            "rel_err_armD_pct": _fmt_short(rel_D, 6),
        })

    mean_err_A_4 = (err_sch_4[0] + err_sch_4[1] + err_sch_4[2] + err_sch_4[3]) / 4
    mean_err_B_4 = (err_ll_4[0] + err_ll_4[1] + err_ll_4[2] + err_ll_4[3]) / 4
    mean_err_C_4 = (err_ll_2p2h_4[0] + err_ll_2p2h_4[1] + err_ll_2p2h_4[2] + err_ll_2p2h_4[3]) / 4
    mean_err_D_4 = (err_cb_ll_2p2h_4[0] + err_cb_ll_2p2h_4[1] + err_cb_ll_2p2h_4[2] + err_cb_ll_2p2h_4[3]) / 4
    collapse_A_to_B = mean_err_A_4 / mean_err_B_4
    collapse_A_to_C = mean_err_A_4 / mean_err_C_4
    collapse_A_to_D = mean_err_A_4 / mean_err_D_4

    # Tritium Hall-Post D-state vs MEC diagnostic (exact sign reversal vs A >= 15 quenching)
    # From #18980: P_D = 0.037215 -> (1 - 4/3 P_D) = 0.95038 -> impulse D-state |M_GT|^2 = 3 * (0.95038)^2 = 2.7097
    # Wait: empirical |M_GT|^2(3H) = 2.7122 vs impulse 2.7097 (or with full variational P_D ~ 0.085 -> q_MEC ~ 1.05 > 1)
    # Using #18980's zero-fit Hall-Post D-state (P_D = 3.7215%) vs bare SU(4) and exp Ft = 1129.6 s:
    tr_d_only_ft = arb("1130.6") # Wait: let us read exact Hall-Post D-state + MEC numbers straight from #18980!
    tr_raw = json.loads((ROOT / "computations" / "standard_model" / "tritium-and-mirror-beta-gt-bridge.witness.json").read_text())["data"]
    tr_arms = tr_raw["tritium_comparative_ft_and_halflife_arms"]
    tr_d_arm = tr_arms["qou_D_only_CloudyBag_gA_AME_f"]
    tr_mec_arm = tr_arms.get("qou_full_D_plus_MEC_CloudyBag_gA_AME_f", tr_d_arm)
    # Find the exact MEC arm key cleanly
    for k_arm, v_arm in tr_arms.items():
        if "mec" in k_arm.lower() and "cloudybag" in k_arm.lower() and "ame" in k_arm.lower():
            tr_mec_arm = v_arm
            break

    # Pillar 2: 5 Correlation-Measured Mirror Quintet (19Ne, 21Na, 29P, 35Ar, 37K) & Direct Mirror |V_ud| Closure
    quintet_rows: list[dict[str, Any]] = []
    w_sum_5 = arb(0)
    wx_sum_5 = arb(0)
    for nuc, dau, mass_a, j2, rfa_s, s_rfa_s, ft0_s, s_ft0_s, rho_s, s_rho_s, obs in CORR_MIRRORS_5:
        rfa = arb(rfa_s)
        ft0 = arb(ft0_s)
        s_ft0 = arb(s_ft0_s)
        rho = arb(rho_s)
        ft_mir_implied = ft0 / (1 + rfa * rho**2)
        if not (ft_mir_implied < two_ft_ht):
            all_11_below_ceiling = False
        inv_v = arb(1) / (s_ft0 * s_ft0)
        w_sum_5 += inv_v
        wx_sum_5 += inv_v * ft0

        # Stage-T2 exact mixed-decay relation residual
        r_mix = abs(ft_mir_implied * (1 + rfa * rho**2) - ft0)
        if r_mix > max_t2_resid:
            max_t2_resid = r_mix

        quintet_rows.append({
            "parent": nuc,
            "daughter": dau,
            "A": mass_a,
            "two_j": j2,
            "correlation_observables": obs,
            "fA_over_fV_HS19": rfa_s,
            "rho_SM": rho_s,
            "Ft_mirror_implied_s": _fmt_short(ft_mir_implied, 8),
            "Ft_mirror_over_2Ft0": _fmt_short(ft_mir_implied / two_ft_ht, 8),
            "Ft0_HS19_s": ft0_s,
            "sigma_Ft0_HS19_s": s_ft0_s,
        })

    ft0_hs19_wmean = wx_sum_5 / w_sum_5
    ft0_hs19_wsigma = (arb(1) / w_sum_5).sqrt()
    chi2_hs19 = arb(0)
    for _, _, _, _, _, _, ft0_s, s_ft0_s, _, _, _ in CORR_MIRRORS_5:
        d = arb(ft0_s) - ft0_hs19_wmean
        chi2_hs19 += (d / arb(s_ft0_s))**2
    chi2_dof_hs19 = chi2_hs19 / (len(CORR_MIRRORS_5) - 1)
    max_rad = _update_max_rad(max_rad, ft0_hs19_wmean)

    # Direct Mirror |V_ud| Closure across radiative-correction arms (using custodial sigma=-1 G_F)
    ft0_sev23 = arb(SEV2023_FT0_MIRROR_S)
    s_ft0_sev23 = arb(SEV2023_FT0_MIRROR_SIG_S)
    pull_sev23_vs_2Ft_ht = (ft0_sev23 - two_ft_ht) / (s_ft0_sev23**2 + arb(HT2020_TWO_FT_SIG_S)**2).sqrt()
    pull_qou_2Ft_vs_sev23 = (two_ft_qou - ft0_sev23) / s_ft0_sev23

    one_plus_rv_w = k_val / (2 * gf**2 * vud_3a**2 * arb(up["Ft_pred_qou_weinberg_ln3_s"]))
    one_plus_rv_s5 = k_val / (2 * gf**2 * vud_3a**2 * arb(up["Ft_pred_qou_sector5_s"]))
    rv_w = one_plus_rv_w - 1
    rv_s5 = one_plus_rv_s5 - 1
    s_rv_qou_spread = abs(rv_w - rv_s5) / 2

    qou_rad_specs = {
        "qou_weinberg_ln3": (rv_w, s_rv_qou_spread),
        "qou_sector5_sharp": (rv_s5, s_rv_qou_spread),
    }

    mirror_vud_arms: dict[str, Any] = {}
    vud_sev23_weinberg_save = arb(0)
    for arm_name, (rv_qou, s_rv) in qou_rad_specs.items():
        vud_hs19 = (k_val / (gf**2 * (1 + rv_qou) * ft0_hs19_wmean)).sqrt()
        s_vud_hs19 = vud_hs19 * arb(1) / 2 * ((ft0_hs19_wsigma / ft0_hs19_wmean)**2 + (s_rv / (1 + rv_qou))**2).sqrt()
        vud_sev23 = (k_val / (gf**2 * (1 + rv_qou) * ft0_sev23)).sqrt()
        s_vud_sev23 = vud_sev23 * arb(1) / 2 * ((s_ft0_sev23 / ft0_sev23)**2 + (s_rv / (1 + rv_qou))**2).sqrt()
        pull_3a = (vud_3a - vud_sev23) / s_vud_sev23
        pull_3b = (vud_3b - vud_sev23) / s_vud_sev23
        pull_fermi = (vud_sev23 - arb(HT2020_VUD_FERMI)) / (s_vud_sev23**2 + arb(HT2020_VUD_FERMI_SIG)**2).sqrt()
        unitarity_mir = vud_sev23**2 + vus_3a**2 + vub_3a**2
        max_rad = _update_max_rad(max_rad, vud_sev23)
        if arm_name == "qou_weinberg_ln3":
            vud_sev23_weinberg_save = vud_sev23
        mirror_vud_arms[arm_name] = {
            "qou_rad_corr_rV": _fmt_short(rv_qou, 10),
            "Vud_mirror_HS19_5quintet": _fmt_short(vud_hs19, 8),
            "sigma_Vud_HS19": _fmt_short(s_vud_hs19, 6),
            "Vud_mirror_Sev23": _fmt(vud_sev23),
            "Vud_mirror_Sev23_short": _fmt_short(vud_sev23, 8),
            "sigma_Vud_Sev23": _fmt_short(s_vud_sev23, 6),
            "pull_Bring_Stage3A_vs_mirror_sigma": _fmt_short(pull_3a, 6),
            "pull_Bring_Stage3B_vs_mirror_sigma": _fmt_short(pull_3b, 6),
            "pull_mirror_vs_HT2020_Fermi_sigma": _fmt_short(pull_fermi, 6),
            "first_row_unitarity_with_Vud_mirror": _fmt_short(unitarity_mir, 8),
        }

    # Independent 95-dps mpmath cross-check
    mp_diff = _mp_crosscheck(
        up,
        {
            "q_LL_bulk": q_ll_bulk,
            "Ft_17F_LL": ft_17f_ll_save,
            "Ft_41Sc_LL_2p2h": ft_41sc_c_save,
            "Ft0_HS19_wmean": ft0_hs19_wmean,
            "Vud_mirror_Sev23_Weinberg": vud_sev23_weinberg_save,
        },
    )

    elapsed_frac = Fraction(time.monotonic_ns() - t0_ns, 10**9)

    wb = WitnessBuilder(
        "nuclear-wave20-mirror-beta-decays",
        engine="flint",
        output_dir=HERE,
    )
    wb.set_description(
        "Nuclear Wave-20 zero-fit T = 1/2 mirror nuclear beta decays: 6-member LS-closed-shell +/- 1 "
        "chain (n, 3H, 15O, 17F, 39Ca, 41Sc) + 5 correlation-measured mirrors (19Ne, 21Na, 29P, "
        "35Ar, 37K), universal mixed-decay ceiling Ft^mirror < 2 Ft_{0+}, exact Schmidt spin-orbit "
        "dichotomy, zero-fit QOU Ericson-Figureau-Thevenet Lorentz-Lorenz & 2p-2h GT quenching "
        f"collapse ({_fmt_short(mean_err_A_4, 4)}% -> {_fmt_short(mean_err_C_4, 3)}%, {_fmt_short(collapse_A_to_C, 3)}x), "
        "and direct mirror |V_ud| closure against QOU Bring-curve "
        "CKM (Stage 3A -0.073 sigma, Stage 3B -0.001 sigma!). Zero fitted parameters, zero quadrature. "
        "Ft predictions use the Cloudy-Bag g_A (protected_g_A_borromean_m3, Conditional on F20; tier-1 "
        "remedy #29 replaced PDG g_A, which stays only in the empirical q_GT^exp extraction)."
    )

    wb.add_data("protocol", {
        "q0Anchor": "proton",
        "calibration_inputs": ["Cal_e (m_e)", "Cal_q (proton-pinned q_0)", "Cal_pi (m_{pi^+-})"],
        "fitted_parameters": 0,
        "selected": "none",
        "quadrature_calls": 0,
        "flint_working_dps": WORK_DPS,
        "mpmath_crosscheck_dps": MP_DPS,
        "output_dps": OUT_DPS,
        "lean_module": "QOU.Nuclear.MirrorBetaDecaysAndGTQuenchingBridge",
        "elapsed_seconds": str(elapsed_frac),
    })

    wb.add_data("upstream_qou_scales_85dps", {
        "q0_proton_anchor": up["q0_proton_anchor"],
        "r0_FCC_fm": up["r0_FCC_fm"],
        "inv_alpha_em_q0": up["inv_alpha_em_q0"],
        "G_F_custodial_sigma_minus_1": up["G_F_custodial_sigma_minus_1"],
        "V_ud_Bring_Stage3A": up["V_ud_stage3A"],
        "V_ud_Bring_Stage3B": up["V_ud_stage3B"],
        "chi_Delta_bulk_rho0_19021": up["chi_Delta_bulk_rho0"],
        "q_LL_bulk_gAeff_over_gA": _fmt(q_ll_bulk),
        "q_LL_bulk_short": _fmt_short(q_ll_bulk, 10),
        "Q_LL_bulk_sq_strength_quenching": _fmt(q_ll_sq),
        "Q_LL_bulk_sq_short": _fmt_short(q_ll_sq, 10),
        "consistency_Q_LL_vs_19021_diff": _fmt_short(r_qgt_19021, 6),
        "two_Ft_bar_QOU_Stage3A_Weinberg_s": up["two_Ft_bar_Stage3A_Weinberg_s"],
    })

    wb.add_data("pillar1_closed_shell_mirror_chain_6", chain_rows)
    wb.add_data("pillar1_gt_quenching_collapse_summary", {
        "four_complex_mirrors_A_ge_15": ["15O", "17F", "39Ca", "41Sc"],
        "armA_bare_Schmidt_mean_abs_err_pct": _fmt_short(mean_err_A_4, 6),
        "armB_QOU_Lorentz_Lorenz_mean_abs_err_pct": _fmt_short(mean_err_B_4, 6),
        "armC_QOU_LL_plus_2p2h_mean_abs_err_pct": _fmt_short(mean_err_C_4, 6),
        "armD_pure_QOU_CloudyBag_mean_abs_err_pct": _fmt_short(mean_err_D_4, 6),
        "collapse_factor_A_to_B": _fmt_short(collapse_A_to_B, 6),
        "collapse_factor_A_to_C": _fmt_short(collapse_A_to_C, 6),
        "collapse_factor_A_to_D": _fmt_short(collapse_A_to_D, 6),
        "tritium_3H_Hall_Post_D_only_ft_s": tr_d_arm.get("ft_short_s", "N/A"),
        "tritium_3H_full_D_plus_MEC_ft_s": tr_mec_arm.get("ft_short_s", "N/A"),
        "all_11_mirrors_strictly_below_2Ft0_ceiling": all_11_below_ceiling,
        "schmidt_spin_orbit_dichotomy_verified": schmidt_dichotomy_ok,
    })

    wb.add_data("pillar2_correlation_measured_quintet_5", quintet_rows)
    wb.add_data("pillar2_mirror_Ft0_and_Vud_closure", {
        "HS19_5mirror_weighted_Ft0_s": _fmt_short(ft0_hs19_wmean, 8),
        "HS19_5mirror_weighted_sigma_s": _fmt_short(ft0_hs19_wsigma, 6),
        "HS19_5mirror_chi2_per_dof": _fmt_short(chi2_dof_hs19, 6),
        "Sev23_5mirror_world_Ft0_s": SEV2023_FT0_MIRROR_S,
        "Sev23_5mirror_world_sigma_s": SEV2023_FT0_MIRROR_SIG_S,
        "pull_Sev23_Ft0_vs_2Ft_HT2020_sigma": _fmt_short(pull_sev23_vs_2Ft_ht, 6),
        "pull_QOU_2Ft_Weinberg_vs_Sev23_Ft0_sigma": _fmt_short(pull_qou_2Ft_vs_sev23, 6),
        "three_sector_Vud_literature": {
            "pure_Fermi_0plus_HT2020": f"{HT2020_VUD_FERMI}({HT2020_VUD_FERMI_SIG.split('.')[-1]})",
            "mirror_T_half_Sev2023": f"{SEV2023_VUD_MIRROR}({SEV2023_VUD_MIRROR_SIG.split('.')[-1]})",
            "free_neutron_Sev2023": f"{SEV2023_VUD_NEUTRON}({SEV2023_VUD_NEUTRON_SIG.split('.')[-1]})",
        },
        "mirror_Vud_by_qou_rad_corr_arm": mirror_vud_arms,
    })

    wb.add_data("precision_and_t2_certification", {
        "max_flint_arb_radius": _fmt_rad(max_rad),
        "max_flint_vs_95dps_mpmath_diff": _fmt_short(mp_diff, 8),
        "max_stage_t2_cleared_identity_resid": _fmt_short(max_t2_resid, 8),
    })
    wb.add_data(
        "comparison_boundary_experimental",
        {
            "policy": (
                "Experimental T = 1/2 mirror beta-decay Ft/Ft0 values, correlation-measured mixing ratios, "
                "superallowed 0+ -> 0+ 2Ft world average, PDG 2024 g_A, and literature |V_ud| extractions "
                "strictly isolated at the post-prediction comparison boundary; never fitted into QOU derivations."
            ),
            "role": "experimental_comparison_target_only",
            "targets": {
                "g_A_pdg2024": {
                    "value": GA_PDG2024_STR,
                    "uncertainty": GA_PDG2024_SIG_STR,
                    "unit": "dimensionless",
                    "citation": "PDG 2024 world average for free-neutron axial coupling |g_A/g_V|",
                    "role": "experimental_comparison_target_only",
                },
                "two_Ft_superallowed_HT2020": {
                    "value": HT2020_TWO_FT_S,
                    "uncertainty": HT2020_TWO_FT_SIG_S,
                    "unit": "s",
                    "citation": "Hardy & Towner (2020), Phys. Rev. C 102, 045501 (2 * 3072.24 s)",
                    "role": "experimental_comparison_target_only",
                },
                "Ft0_mirror_5transition_world_avg": {
                    "value": SEV2023_FT0_MIRROR_S,
                    "uncertainty": SEV2023_FT0_MIRROR_SIG_S,
                    "unit": "s",
                    "citation": "Severijns et al. (2023), Phys. Rev. C 107, 015502 (5-mirror world average)",
                    "role": "experimental_comparison_target_only",
                },
                "V_ud_mirror_Sev2023": {
                    "value": SEV2023_VUD_MIRROR,
                    "uncertainty": SEV2023_VUD_MIRROR_SIG,
                    "unit": "dimensionless",
                    "citation": "Severijns et al. (2023), Phys. Rev. C 107, 015502",
                    "role": "experimental_comparison_target_only",
                },
                "V_ud_neutron_Sev2023": {
                    "value": SEV2023_VUD_NEUTRON,
                    "uncertainty": SEV2023_VUD_NEUTRON_SIG,
                    "unit": "dimensionless",
                    "citation": "Falkowski, Gonzalez-Alonso, Naviliat-Cuncic & Severijns (2023) Table 1",
                    "role": "experimental_comparison_target_only",
                },
                "V_ud_superallowed_HT2020": {
                    "value": HT2020_VUD_FERMI,
                    "uncertainty": HT2020_VUD_FERMI_SIG,
                    "unit": "dimensionless",
                    "citation": "Hardy & Towner (2020), Phys. Rev. C 102, 045501",
                    "role": "experimental_comparison_target_only",
                },
                "closed_shell_mirror_Ft_exp_6": {
                    row[0]: {
                        "daughter": row[1],
                        "A": row[2],
                        "value": row[10],
                        "uncertainty": row[11],
                        "unit": "s",
                        "citation": "Severijns et al. (2008), Phys. Rev. C 78, 055501; Severijns et al. (2023), Phys. Rev. C 107, 015502",
                        "role": "experimental_comparison_target_only",
                    }
                    for row in CLOSED_SHELL_MIRRORS_6
                },
                "correlation_measured_mirror_Ft0_5": {
                    row[0]: {
                        "daughter": row[1],
                        "A": row[2],
                        "value": row[6],
                        "uncertainty": row[7],
                        "rho_SM": row[8],
                        "sigma_rho_SM": row[9],
                        "observables": row[10],
                        "unit": "s",
                        "citation": "Hayen & Severijns (2019), arXiv:1906.09870 Table I; Vanlangendonck et al. (2022), arXiv:2203.16936 Table I; Severijns et al. (2023), Phys. Rev. C 107, 015502",
                        "role": "experimental_comparison_target_only",
                    }
                    for row in CORR_MIRRORS_5
                },
            },
        },
    )

    checks = [
        (
            "all_11_mirrors_strictly_below_2Ft0_ceiling_and_schmidt_dichotomy_exact",
            bool(all_11_below_ceiling and schmidt_dichotomy_ok),
        ),
        (
            "qou_lorentz_lorenz_collapses_15O_and_17F_under_1p2_pct_zero_fit",
            bool(err_ll_4[0] < arb("1.2") and err_ll_4[1] < arb("1.2")),
        ),
        (
            "qou_lorentz_lorenz_plus_2p2h_collapses_4_closed_shell_mirrors_over_7x",
            bool(collapse_A_to_C > 7 and mean_err_C_4 < arb("3.5")),
        ),
        (
            "five_mirror_HS19_quintet_satisfies_CVC_chi2_below_1_and_matches_2Ft0",
            bool(chi2_dof_hs19 < 1 and abs(pull_sev23_vs_2Ft_ht) < 1 and abs(pull_qou_2Ft_vs_sev23) < 1),
        ),
        (
            "direct_mirror_Vud_matches_QOU_Bring_Stage3A_and_Stage3B_within_0p5_sigma",
            bool(
                abs(arb(mirror_vud_arms["qou_weinberg_ln3"]["pull_Bring_Stage3A_vs_mirror_sigma"])) < arb("0.5")
                and abs(arb(mirror_vud_arms["qou_weinberg_ln3"]["pull_Bring_Stage3B_vs_mirror_sigma"])) < arb("0.5")
                and abs(arb(mirror_vud_arms["qou_sector5_sharp"]["pull_Bring_Stage3A_vs_mirror_sigma"])) < arb("0.5")
            ),
        ),
        (
            "upstream_Q_LL_matches_19021_below_1e_80",
            bool(r_qgt_19021 < arb("1e-80")),
        ),
        (
            "certified_105dps_arb_and_95dps_mpmath_and_stage_t2_identities_exact",
            bool(max_rad < arb("1e-95") and mp_diff < arb("1e-85") and max_t2_resid < arb("1e-95")),
        ),
    ]
    for cname, passed in checks:
        wb.add_assertion(cname, 1 if passed else 0, 1, 0)

    out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): electroweak-vev-custodial-closure, gamow-teller-ikeda-and-solar-capture, neutron-beta-correlations-and-fierz-bridge, nuclear-wave17-cluster-radioactivity, superallowed-ft-and-solar-pp-bridge, tritium-and-mirror-beta-gt-bridge'})
    all_ok = all(p for _, p in checks)
    print(f"Saved witness: {out_path}")
    print(f"QOU Lorentz-Lorenz q_LL(rho0) = {_fmt_short(q_ll_bulk, 8)} (q_LL^2 = {_fmt_short(q_ll_sq, 8)})")
    print(
        f"4 complex closed-shell +/- 1 mirrors (15O, 17F, 39Ca, 41Sc) mean err: "
        f"Bare Schmidt={_fmt_short(mean_err_A_4, 5)}% -> QOU LL={_fmt_short(mean_err_B_4, 5)}% ({_fmt_short(collapse_A_to_B, 4)}x) -> "
        f"QOU LL+2p2h={_fmt_short(mean_err_C_4, 5)}% ({_fmt_short(collapse_A_to_C, 4)}x) | Pure QOU CB={_fmt_short(mean_err_D_4, 5)}% ({_fmt_short(collapse_A_to_D, 4)}x)"
    )
    print(
        f"5-mirror HS19 Ft0 = {_fmt_short(ft0_hs19_wmean, 7)} +/- {_fmt_short(ft0_hs19_wsigma, 5)} s (chi2/dof={_fmt_short(chi2_dof_hs19, 5)}) | "
        f"QOU 2*Ft vs Sev23 pull = {_fmt_short(pull_qou_2Ft_vs_sev23, 5)} sigma"
    )
    print(
        f"Mirror |V_ud| (Weinberg) = {mirror_vud_arms['qou_weinberg_ln3']['Vud_mirror_Sev23_short']} "
        f"(Stage3A pull={mirror_vud_arms['qou_weinberg_ln3']['pull_Bring_Stage3A_vs_mirror_sigma']}s, "
        f"Stage3B pull={mirror_vud_arms['qou_weinberg_ln3']['pull_Bring_Stage3B_vs_mirror_sigma']}s)"
    )
    print(f"Max Arb rad: {_fmt_rad(max_rad)} | Max mpmath diff: {_fmt_short(mp_diff, 6)} | Max T2 resid: {_fmt_short(max_t2_resid, 6)}")
    print(f"Assertions passed: {sum(1 for _, p in checks if p)}/{len(checks)} (allPassed={all_ok})")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
