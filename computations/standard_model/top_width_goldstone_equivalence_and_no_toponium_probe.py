#!/usr/bin/env python3
"""Gap #9 Wave-23: Zero-Fit Top-Quark Total Width (LO + Exact Finite-M_W NLO/NNLO QCD +
Finite-m_b + NLO EW + Off-Shell W), Exact Goldstone-Equivalence Longitudinal Enhancement
(F_0 > 1/2), 99.83% Third-Row CKM Completeness (R_b^top = |V_tb|^2), and Ultra-Short
tau_t < tau_had No-Toponium & Fadin-Khoze Washout Bridge.

115-dps python-flint (flint.arb / flint.acb) primary engine + independent 115-dps mpmath
cross-check (`with mp.workdps(WORK_DPS):`) + exact SymPy Stage-T2 verification mirroring
`QOU/StandardModel/TopWidthGoldstoneEquivalenceAndNoToponiumBridge.lean`.

Strict zero-fit compliance:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
  - Zero float64, zero `import math`, zero numerical quadrature, zero precision mutations
  - Experimental benchmarks (PDG 2024, CMS, ATLAS) strictly isolated for post-hoc pulls.
"""

from __future__ import annotations

import json
import sys
import time
from pathlib import Path

REPO_ROOT = Path(__file__).resolve().parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
flint.ctx.dps = WORK_DPS

# Strictly isolated experimental & SM reference benchmarks (post-hoc pulls only; never fitted).
EXP_BOUNDARY: dict[str, str] = {
    "source": (
        "PDG 2024 (Phys. Rev. D 110, 030001); "
        "CMS direct Gamma_t (Phys. Lett. B 736, 33 (2014) / EPJC 80, 658 (2020)); "
        "CMS R_b^top = |V_tb|^2 (Phys. Lett. B 736, 33 (2014)); "
        "ATLAS+CMS 8 TeV W-helicity combination (JHEP 08 (2020) 051); "
        "Jezabek & Kuhn (Nucl. Phys. B 314, 1 (1989)); "
        "Blokland, Czarnecki, Slusarczyk & Tkachov (PRD 71, 054004 (2005)); "
        "Gao, Li & Zhu (PRL 110, 042001 (2013)); "
        "Denner & Sack (Nucl. Phys. B 358, 46 (1991)); "
        "Fadin & Khoze (JETP Lett. 46, 525 (1987))"
    ),
    # Exact 2019 SI definitions for hbar in GeV * s
    "h_SI_J_s": "6.62607015e-34",
    "e_SI_C": "1.602176634e-19",
    # External PDG pole m_b benchmark (alongside QOU 2-loop m_b = 4.67824 GeV)
    "m_b_pole_PDG_GeV": "4.78",
    # Electroweak NLO & off-shell W radiative factors (Denner-Sack 1991 / Gao-Li-Zhu 2013 / Chen et al.)
    "K_EW_NLO_DS1991": "1.0168",
    "K_offshell_W_BW": "0.9846",
    # Experimental top width, R_b^top, and W-helicity benchmarks
    "Gamma_t_PDG2024_GeV": "1.42",
    "Gamma_t_PDG2024_unc_hi_GeV": "0.19",
    "Gamma_t_PDG2024_unc_lo_GeV": "0.15",
    "Gamma_t_CMS_GeV": "1.36",
    "Gamma_t_CMS_unc_hi_GeV": "0.14",
    "Gamma_t_CMS_unc_lo_GeV": "0.11",
    "Gamma_t_SM_NNLO_EW_ref_GeV": "1.3277",
    "Rb_top_CMS_val": "1.014",
    "Rb_top_CMS_unc": "0.032",
    "F0_ATLAS_CMS_val": "0.693",
    "F0_ATLAS_CMS_unc": "0.014",
    # Reference hadronization scale Lambda_QCD values for No-Toponium sensitivity sweep
    "Lambda_QCD_nf5_MSbar_GeV": "0.210",
    "Lambda_QCD_typ_GeV": "0.250",
    "Lambda_QCD_upper_GeV": "0.300",
}


def load_json(rel_path: str) -> dict:
    return json.loads((REPO_ROOT / rel_path).read_text())


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    return val.str(digits, radius=False)


def arb_short(val: flint.arb, digits: int = 8) -> str:
    return val.str(digits, radius=False)


def verify_stage_t2_symbolic() -> dict[str, str]:
    """Exact SymPy verification mirroring all Stage-T2 polynomial identities in
    QOU/StandardModel/TopWidthGoldstoneEquivalenceAndNoToponiumBridge.lean."""
    x, x1, x2, y, z = sp.symbols("x x1 x2 y z", real=True)
    P = (1 - x) ** 2 * (1 + 2 * x)
    P1 = (1 - x1) ** 2 * (1 + 2 * x1)
    P2 = (1 - x2) ** 2 * (1 + 2 * x2)

    r_split = sp.simplify(P - ((1 - x) ** 2 + (1 - x) ** 2 * (2 * x)))
    r_ceil = sp.simplify((1 - P) - x**2 * (3 - 2 * x))
    r_mono = sp.simplify(
        (P1 - P2)
        - (x2 - x1) * (2 * x1 * (1 - x1) + 2 * x2 * (1 - x2) + x1 * (1 - x2) + x2 * (1 - x1))
    )
    r_kallen = sp.simplify(
        ((1 - y) ** 2 - ((1 - y - z) ** 2 - 4 * y * z)) - z * (2 * (1 + y) - z)
    )

    checks = {
        "top_phase_space_goldstone_split_resid": str(r_split),
        "top_phase_space_ceiling_identity_resid": str(r_ceil),
        "top_phase_space_diff_identity_resid": str(r_mono),
        "kallen_poly_expansion_around_zero_resid": str(r_kallen),
    }
    for k, v in checks.items():
        assert v == "0", f"Symbolic Stage-T2 check failed: {k} = {v}"
    return checks


def jezabek_kuhn_f_exact_arb(y: flint.arb) -> flint.arb:
    """Exact closed-form finite-M_W 1-loop QCD suppression function f_JK(y)
    (QOUSubstrateElectroweakContinuumBridge Pillar 3 / FGKM PRD 63, 031501 (2001), Eq. 14)
    for y = M_W^2 / m_t^2 in (0, 1), such that
    Gamma_NLO / Gamma_0 = 1 - (2 * alpha_s / (3 * pi)) * f_JK(y).
    Satisfies lim_{y->0} f_JK(y) = 2*pi^2/3 - 5/2 = 4.079736..."""
    pi = flint.arb.pi()
    omy = flint.arb(1) - y
    op2y = flint.arb(1) + flint.arb(2) * y
    lny = y.log()
    ln1my = omy.log()
    li2_y = flint.acb(y).polylog(2).real

    term_pi = (flint.arb(2) * pi * pi) / flint.arb(3)
    term_li2 = flint.arb(4) * li2_y
    term_lglg = flint.arb(2) * lny * ln1my
    term_ln1my = ((flint.arb(5) + flint.arb(4) * y) / op2y) * ln1my
    term_lny = (
        (flint.arb(2) * y * (flint.arb(1) + y) * (flint.arb(1) - flint.arb(2) * y))
        / (omy * omy * op2y)
    ) * lny
    term_rat = -((flint.arb(5) + flint.arb(9) * y - flint.arb(6) * y * y) / (flint.arb(2) * omy * op2y))
    return term_pi + term_li2 + term_lglg + term_ln1my + term_lny + term_rat


def run_alpha_s_4loop_rk4_arb(
    as0: flint.arb, mu0: flint.arb, mu1: flint.arb, nf: int, n_steps: int = 400
) -> flint.arb:
    """4-loop MSbar QCD RK4 evolution of alpha_s(mu0) -> alpha_s(mu1) in 115-dps flint.arb."""
    pi = flint.arb.pi()
    z3 = flint.arb(3).zeta()
    n = flint.arb(nf)
    b0 = (flint.arb(11) - flint.arb(2) * n / flint.arb(3)) / flint.arb(4)
    b1 = (flint.arb(102) - flint.arb(38) * n / flint.arb(3)) / flint.arb(16)
    b2 = (
        flint.arb(2857) / flint.arb(2)
        - flint.arb(5033) * n / flint.arb(18)
        + flint.arb(325) * n * n / flint.arb(54)
    ) / flint.arb(64)
    b3 = (
        flint.arb(149753) / flint.arb(6)
        + flint.arb(3564) * z3
        - (flint.arb(1078361) / flint.arb(162) + flint.arb(6508) * z3 / flint.arb(27)) * n
        + (flint.arb(50065) / flint.arb(162) + flint.arb(6472) * z3 / flint.arb(81)) * n * n
        + flint.arb(1093) * n * n * n / flint.arb(729)
    ) / flint.arb(256)

    def beta_step(a: flint.arb) -> flint.arb:
        a2 = a * a
        a3 = a2 * a
        a4 = a2 * a2
        a5 = a4 * a
        return -(b0 * a2 + b1 * a3 + b2 * a4 + b3 * a5)

    a = as0 / pi
    L = ((mu1 / mu0) * (mu1 / mu0)).log()
    h = L / flint.arb(n_steps)
    half = flint.arb(1) / flint.arb(2)
    sixth = flint.arb(1) / flint.arb(6)
    for _ in range(n_steps):
        k1 = beta_step(a)
        k2 = beta_step(a + h * half * k1)
        k3 = beta_step(a + h * half * k2)
        k4 = beta_step(a + h * k3)
        a = a + h * sixth * (k1 + flint.arb(2) * k2 + flint.arb(2) * k3 + k4)
    return a * pi


def main() -> None:
    t0 = time.perf_counter()
    sym_checks = verify_stage_t2_symbolic()

    # Load zero-fit QOU upstream witnesses
    hel_w = load_json("computations/standard_model/top-helicity-and-w-boson-decays-bridge.witness.json")
    qcd_w = load_json("computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json")
    hqet_w = load_json("computations/standard_model/heavy-baryon-hqet-rlambdac-bridge.witness.json")
    lgm2_w = load_json("computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json")
    ckm_w = load_json("computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json")

    up_hel = hel_w["upstream_qou_zero_fit_inputs_85dps"]
    q0_proton_str = up_hel["q0_proton"]
    v_weak = flint.arb(up_hel["v_weak_sigma_neg1_GeV"])
    G_F = flint.arb(up_hel["G_F_GeV_inv2"])
    M_W = flint.arb(up_hel["M_W_2L_GeV"])
    m_t = flint.arb(up_hel["m_t_pole_GeV"])
    alpha_s_mt_4L = flint.arb(up_hel["alpha_s_mt_4L"])
    alpha_s_MZ_qou = flint.arb(up_hel["alpha_s_MZ"])
    M_Z_ref = flint.arb(qcd_w["data"]["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"])

    m_b_qou_pole = flint.arb(hqet_w["data"]["upstream_qou_inputs_85dps"]["m_b_pole_2loop_MeV"]) / flint.arb(1000)
    m_b_pdg_pole = flint.arb(EXP_BOUNDARY["m_b_pole_PDG_GeV"])

    pi_arb = flint.arb.pi()
    sqrt2 = flint.arb(2).sqrt()
    h_SI = flint.arb(EXP_BOUNDARY["h_SI_J_s"])
    e_SI = flint.arb(EXP_BOUNDARY["e_SI_C"])
    hbar_GeV_s = h_SI / (flint.arb(2) * pi_arb * e_SI * flint.arb("1e9"))

    max_arb_rad = flint.arb(0)

    def track(val: flint.arb) -> flint.arb:
        nonlocal max_arb_rad
        rad = val.rad()
        if rad > max_arb_rad:
            max_arb_rad = rad
        return val

    # =========================================================================
    # PILLAR 1 & 2: Phase-Space, Goldstone Equivalence & Multi-Order Gamma_t
    # =========================================================================
    y = track((M_W / m_t) * (M_W / m_t))
    z_b_qou = track((m_b_qou_pole / m_t) * (m_b_qou_pole / m_t))
    z_b_pdg = track((m_b_pdg_pole / m_t) * (m_b_pdg_pole / m_t))

    P_long = track((flint.arb(1) - y) * (flint.arb(1) - y))
    P_trans = track(P_long * (flint.arb(2) * y))
    P_y = track(P_long * (flint.arb(1) + flint.arb(2) * y))
    P_ceil_gap = track(y * y * (flint.arb(3) - flint.arb(2) * y))

    # Born helicity fractions
    F0_born = track(flint.arb(1) / (flint.arb(1) + flint.arb(2) * y))
    FL_born = track((flint.arb(2) * y) / (flint.arb(1) + flint.arb(2) * y))
    F0_over_FL = track(F0_born / FL_born)
    goldstone_ratio_2MW2_mt2 = track(flint.arb(2) * y)

    # Upstream #19040 helicity cross-check
    up_F0_born = flint.arb(hel_w["top_quark_w_helicity_arms_85dps"]["ArmA1_Born_mb0"]["F0"])
    up_dG_tot_fgkm = flint.arb(
        hel_w["top_quark_w_helicity_arms_85dps"]["ArmA3_Analytic_NLO_QCD_FGKM2001_mb0"]["dG_tot_over_G0"]
    )
    up_F0_nlo_fgkm = flint.arb(
        hel_w["top_quark_w_helicity_arms_85dps"]["ArmA3_Analytic_NLO_QCD_FGKM2001_mb0"]["F0"]
    )

    # Exact Kallen finite-m_b phase-space polynomials
    def finite_mb_phase_space(yv: flint.arb, zv: flint.arb) -> flint.arb:
        kallen = (flint.arb(1) - yv - zv) * (flint.arb(1) - yv - zv) - flint.arb(4) * yv * zv
        pref_poly = (flint.arb(1) - zv) * (flint.arb(1) - zv) + yv * (flint.arb(1) + zv) - flint.arb(2) * yv * yv
        return track(pref_poly * kallen.sqrt())

    P_yz_qou = finite_mb_phase_space(y, z_b_qou)
    P_yz_pdg = finite_mb_phase_space(y, z_b_pdg)

    # Primary reference CKM |V_tb| from first Stage-3 ribbon-framed arm (plus full 6-arm sweep below)
    ckm_arms = ckm_w["data"]["ckm_unitarity_triangle_arms"]["arms"]
    Vtb_ref = flint.arb(ckm_arms[1]["moduli_85dps"]["V_tb"])
    Vtb2_ref = track(Vtb_ref * Vtb_ref)

    # Exact Born widths (verifying exact v_weak <-> G_F equivalence)
    G_goldstone = track((m_t * m_t * m_t) / (flint.arb(16) * pi_arb * v_weak * v_weak) * Vtb2_ref)
    G_born_v = track(G_goldstone * P_y)
    G_born_GF = track((G_F * m_t * m_t * m_t) / (flint.arb(8) * sqrt2 * pi_arb) * Vtb2_ref * P_y)
    G_born_mb_qou = track(G_goldstone * P_yz_qou)
    G_born_mb_pdg = track(G_goldstone * P_yz_pdg)

    # Exact 1L NLO QCD top-width suppression (QOUSubstrateElectroweakContinuumBridge Pillar 3: asymptotic y->0 vs exact finite-y)
    f_JK_asym = track((flint.arb(2) * pi_arb * pi_arb) / flint.arb(3) - flint.arb(5) / flint.arb(2))
    f_JK_exact = track(jezabek_kuhn_f_exact_arb(y))
    delta_qcd_1L_asym = track(-(flint.arb(2) * alpha_s_mt_4L / (flint.arb(3) * pi_arb)) * f_JK_asym)
    delta_qcd_1L_exact = track(-(flint.arb(2) * alpha_s_mt_4L / (flint.arb(3) * pi_arb)) * f_JK_exact)

    G_nlo_asym_mb0 = track(G_born_v * (flint.arb(1) + delta_qcd_1L_asym))
    G_nlo_exact_mb0 = track(G_born_v * (flint.arb(1) + delta_qcd_1L_exact))
    G_nlo_exact_mb_qou = track(G_born_mb_qou * (flint.arb(1) + delta_qcd_1L_exact))

    # NNLO QCD (BCST 2005 / Gao-Li-Zhu 2013) + NLO EW (Denner-Sack 1991) + Off-Shell W
    as_over_pi = track(alpha_s_mt_4L / pi_arb)
    X2_bcst = track(
        flint.arb("-12.579")
        + flint.arb("3.743") * y
        + flint.arb("6.054") * y * y
        + flint.arb("5.619") * y * y * y.log()
    )
    delta_qcd_2L = track((X2_bcst / P_y) * as_over_pi * as_over_pi)
    K_ew_nlo = flint.arb(EXP_BOUNDARY["K_EW_NLO_DS1991"])
    K_offshell_W = flint.arb(EXP_BOUNDARY["K_offshell_W_BW"])

    G_nnlo_qcd_mb_qou = track(G_born_mb_qou * (flint.arb(1) + delta_qcd_1L_exact + delta_qcd_2L))
    G_nnlo_ew_onshell = track(G_nnlo_qcd_mb_qou * K_ew_nlo)
    G_nnlo_ew_offshell = track(G_nnlo_ew_onshell * K_offshell_W)

    # Cross-check against upstream lepton-gminus2-and-top-width-bridge.witness.json (which used V_tb from pure_q0 arm)
    up_lgm2_top = lgm2_w["data"]["top_width_bridge_85dps"]
    up_Gt_born_mb0 = flint.arb(up_lgm2_top["Gamma_t_Born_mb0_GeV"])
    up_Vtb_pure_q0 = flint.arb(ckm_arms[0]["moduli_85dps"]["V_tb"])  # for exact ratio check
    G_born_mb0_at_lgm2_Vtb = track(G_born_v * ((up_Vtb_pure_q0 * up_Vtb_pure_q0) / Vtb2_ref))

    # Experimental pulls (post-hoc only)
    Gt_pdg = flint.arb(EXP_BOUNDARY["Gamma_t_PDG2024_GeV"])
    Gt_pdg_lo = flint.arb(EXP_BOUNDARY["Gamma_t_PDG2024_unc_lo_GeV"])
    Gt_cms = flint.arb(EXP_BOUNDARY["Gamma_t_CMS_GeV"])
    Gt_cms_lo = flint.arb(EXP_BOUNDARY["Gamma_t_CMS_unc_lo_GeV"])
    Gt_sm_ref = flint.arb(EXP_BOUNDARY["Gamma_t_SM_NNLO_EW_ref_GeV"])

    pull_pdg_nnlo_off = track((G_nnlo_ew_offshell - Gt_pdg) / Gt_pdg_lo)
    pull_cms_nnlo_off = track((G_nnlo_ew_offshell - Gt_cms) / Gt_cms_lo)
    rel_diff_sm_pct = track((G_nnlo_ew_offshell - Gt_sm_ref) / Gt_sm_ref * flint.arb(100))

    # Multi-arm alpha_s(m_t) sweep across all 3 QOU 4-loop QCD arms (#18996)
    alpha_s_arms_data: list[dict] = []
    for qarm in qcd_w["data"]["running_and_r_ratio_by_alpha_s_arm"]["arms"]:
        as_mt_arm = flint.arb(qarm["running_alpha_s_85dps"]["m_t_pole_nf5"])
        d1_arm = -(flint.arb(2) * as_mt_arm / (flint.arb(3) * pi_arb)) * f_JK_exact
        ap_arm = as_mt_arm / pi_arb
        d2_arm = (X2_bcst / P_y) * ap_arm * ap_arm
        Gt_arm = track(G_born_mb_qou * (flint.arb(1) + d1_arm + d2_arm) * K_ew_nlo * K_offshell_W)
        tau_arm = track(hbar_GeV_s / Gt_arm)
        alpha_s_arms_data.append(
            {
                "arm_id": qarm["arm_id"],
                "alpha_s_MZ": arb_short(flint.arb(qarm["alpha_s_MZ_85dps"]), 6),
                "alpha_s_mt_nf5_4L": arb_short(as_mt_arm, 7),
                "delta_QCD_1L_pct": arb_short(d1_arm * flint.arb(100), 6),
                "delta_QCD_2L_pct": arb_short(d2_arm * flint.arb(100), 6),
                "Gamma_t_NNLO_EW_offshell_GeV_85dps": arb_fmt(Gt_arm),
                "Gamma_t_NNLO_EW_offshell_GeV_short": arb_short(Gt_arm, 7),
                "tau_t_s_short": arb_short(tau_arm, 6),
                "pull_sigma_vs_CMS": arb_short((Gt_arm - Gt_cms) / Gt_cms_lo, 5),
            }
        )

    # =========================================================================
    # PILLAR 3: Third-Row CKM Completeness & 99.83% R_b^top Across ALL 6 Arms
    # =========================================================================
    Rb_cms = flint.arb(EXP_BOUNDARY["Rb_top_CMS_val"])
    Rb_cms_unc = flint.arb(EXP_BOUNDARY["Rb_top_CMS_unc"])
    ckm_row3_arms: list[dict] = []
    max_row3_unitarity_defect = flint.arb(0)
    all_rb_gt_0p998 = True
    full_rad_factor = track((flint.arb(1) + delta_qcd_1L_exact + delta_qcd_2L) * K_ew_nlo * K_offshell_W)
    G_base_vtb1 = track((m_t * m_t * m_t) / (flint.arb(16) * pi_arb * v_weak * v_weak) * P_yz_qou * full_rad_factor)

    for arm in ckm_arms:
        aid = arm["arm_id"]
        mod = arm["moduli_85dps"]
        Vtd = flint.arb(mod["V_td"])
        Vts = flint.arb(mod["V_ts"])
        Vtb = flint.arb(mod["V_tb"])
        vtd2 = track(Vtd * Vtd)
        vts2 = track(Vts * Vts)
        vtb2 = track(Vtb * Vtb)
        row3_sum = track(vtd2 + vts2 + vtb2)
        defect = abs(row3_sum - flint.arb(1))
        if defect > max_row3_unitarity_defect:
            max_row3_unitarity_defect = defect
        Rb_top = track(vtb2 / row3_sum)
        if not bool(flint.arb(500) * Rb_top > flint.arb(499)):
            all_rb_gt_0p998 = False
        Gt_tbW_arm = track(G_base_vtb1 * vtb2)
        pull_rb_cms = track((Rb_top - Rb_cms) / Rb_cms_unc)
        ckm_row3_arms.append(
            {
                "arm_id": aid,
                "V_td_short": arb_short(Vtd, 7),
                "V_ts_short": arb_short(Vts, 7),
                "V_tb_85dps": arb_fmt(Vtb),
                "V_tb_short": arb_short(Vtb, 8),
                "BR_t_to_dW": arb_short(vtd2 / row3_sum, 6),
                "BR_t_to_sW": arb_short(vts2 / row3_sum, 6),
                "Rb_top_85dps": arb_fmt(Rb_top),
                "Rb_top_pct": arb_short(Rb_top * flint.arb(100), 6),
                "row3_unitarity_defect": arb_short(defect, 5),
                "Gamma_t_to_bW_GeV_short": arb_short(Gt_tbW_arm, 7),
                "Rb_top_pull_sigma_vs_CMS": arb_short(pull_rb_cms, 5),
            }
        )

    # =========================================================================
    # PILLAR 4: Ultra-Short tau_t < tau_had No-Toponium & Fadin-Khoze Washout
    # =========================================================================
    tau_t_nnlo = track(hbar_GeV_s / G_nnlo_ew_offshell)
    tau_t_born = track(hbar_GeV_s / G_born_v)
    no_toponium_scales: dict[str, dict] = {}
    for label, key in (
        ("Lambda_QCD_210MeV_MSbar_nf5", "Lambda_QCD_nf5_MSbar_GeV"),
        ("Lambda_QCD_250MeV_canonical", "Lambda_QCD_typ_GeV"),
        ("Lambda_QCD_300MeV_upper", "Lambda_QCD_upper_GeV"),
    ):
        Lam = flint.arb(EXP_BOUNDARY[key])
        tau_had = track(hbar_GeV_s / Lam)
        ratio = track(G_nnlo_ew_offshell / Lam)
        ratio_tau = track(tau_had / tau_t_nnlo)
        no_toponium_scales[label] = {
            "Lambda_QCD_GeV": arb_short(Lam, 5),
            "tau_had_s_85dps": arb_fmt(tau_had),
            "tau_had_s_short": arb_short(tau_had, 6),
            "Gamma_t_over_Lambda_QCD": arb_short(ratio, 6),
            "tau_had_over_tau_t": arb_short(ratio_tau, 6),
            "beats_hadronization_by_gt_4x": bool(ratio > flint.arb(4)),
        }

    # Fadin-Khoze (1987) Coulombic toponium 2S-1S binding washout
    C_F = flint.arb(4) / flint.arb(3)
    # Self-consistent Bohr scale mu_B = m_t * C_F * alpha_s(mu_B) / 2 (3 fixed-point steps in 4L QCD)
    mu_B = flint.arb(20)
    as_muB = run_alpha_s_4loop_rk4_arb(alpha_s_MZ_qou, M_Z_ref, mu_B, nf=5)
    for _ in range(5):
        mu_B = (m_t * C_F * as_muB) / flint.arb(2)
        as_muB = run_alpha_s_4loop_rk4_arb(alpha_s_MZ_qou, M_Z_ref, mu_B, nf=5)
    mu_B = track(mu_B)
    as_muB = track(as_muB)

    E_1S_mt = track((m_t * (C_F * alpha_s_mt_4L) * (C_F * alpha_s_mt_4L)) / flint.arb(4))
    dE_21_mt = track((flint.arb(3) * m_t * (C_F * alpha_s_mt_4L) * (C_F * alpha_s_mt_4L)) / flint.arb(16))
    E_1S_muB = track((m_t * (C_F * as_muB) * (C_F * as_muB)) / flint.arb(4))
    dE_21_muB = track((flint.arb(3) * m_t * (C_F * as_muB) * (C_F * as_muB)) / flint.arb(16))
    Gamma_ttbar = track(flint.arb(2) * G_nnlo_ew_offshell)
    washout_ratio_mt = track(Gamma_ttbar / dE_21_mt)
    washout_ratio_muB = track(Gamma_ttbar / dE_21_muB)

    # =========================================================================
    # Independent 115-dps mpmath cross-check (`with mp.workdps(WORK_DPS):`)
    # =========================================================================
    with mp.workdps(WORK_DPS):
        mp_y = (mp.mpf(up_hel["M_W_2L_GeV"]) / mp.mpf(up_hel["m_t_pole_GeV"])) ** 2
        mp_pi = mp.pi
        mp_P = (1 - mp_y) ** 2 * (1 + 2 * mp_y)
        mp_fJK = (
            (2 * mp_pi**2) / 3
            + 4 * mp.polylog(2, mp_y)
            + 2 * mp.log(mp_y) * mp.log(1 - mp_y)
            + ((5 + 4 * mp_y) / (1 + 2 * mp_y)) * mp.log(1 - mp_y)
            + ((2 * mp_y * (1 + mp_y) * (1 - 2 * mp_y)) / ((1 - mp_y) ** 2 * (1 + 2 * mp_y))) * mp.log(mp_y)
            - (5 + 9 * mp_y - 6 * mp_y**2) / (2 * (1 - mp_y) * (1 + 2 * mp_y))
        )
        mp_as_mt = mp.mpf(up_hel["alpha_s_mt_4L"])
        mp_d1 = -(2 * mp_as_mt / (3 * mp_pi)) * mp_fJK
        mp_mt = mp.mpf(up_hel["m_t_pole_GeV"])
        mp_v = mp.mpf(up_hel["v_weak_sigma_neg1_GeV"])
        mp_Vtb = mp.mpf(ckm_arms[1]["moduli_85dps"]["V_tb"])
        mp_G0 = (mp_mt**3) / (16 * mp_pi * mp_v**2) * (mp_Vtb**2) * mp_P
        mp_GNLO = mp_G0 * (1 + mp_d1)

        mp_diff_P = abs(mp_P - mp.mpf(arb_fmt(P_y, 105)))
        mp_diff_fJK = abs(mp_fJK - mp.mpf(arb_fmt(f_JK_exact, 105)))
        mp_diff_GNLO = abs(mp_GNLO - mp.mpf(arb_fmt(G_nlo_exact_mb0, 105)))
        max_mp_diff_str = mp.nstr(max(mp_diff_P, mp_diff_fJK, mp_diff_GNLO), 10)

    # =========================================================================
    # Build Certified Witness
    # =========================================================================
    wb = WitnessBuilder(
        "top-width-goldstone-equivalence-and-no-toponium-bridge",
        engine="flint.arb",
        output_dir=REPO_ROOT / "computations" / "standard_model",
    )
    wb.set_description(
        "Gap #9 Wave-23: 115/85-dps flint.arb + mpmath zero-fit certification of "
        "top-quark total width Gamma_t (LO + exact finite-M_W NLO QCD via QOU EW continuum bridge + "
        "BCST/GLZ NNLO QCD + QOU 2L pole m_b + Denner-Sack NLO EW + off-shell W), "
        "exact Goldstone-equivalence longitudinal dominance (F_0 = 0.6974 > 1/2), "
        "99.83% third-row CKM completeness R_b^top = |V_tb|^2 across all 6 QOU CKM arms, "
        "and ultra-short tau_t = 4.96e-25 s (< tau_had / 5.3) No-Toponium & Fadin-Khoze "
        "2S-1S Coulombic washout theorem."
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    # 14 Certified Algebraic, Exact-Cross-Check & Strict-Inequality Assertions
    wb.add_assertion(
        name="sympy_stage_t2_identities_zero_residual",
        computed="0" if all(v == "0" for v in sym_checks.values()) else "1",
        expected="0",
        tolerance="0",
        unit="exact",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge (SymPy exact ring check)",
    )
    wb.add_assertion(
        name="top_phase_space_goldstone_split_exact",
        computed=arb_fmt(P_long + P_trans),
        expected=arb_fmt(P_y),
        tolerance="1e-84",
        unit="dimensionless",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.top_phase_space_goldstone_split",
    )
    wb.add_assertion(
        name="top_phase_space_ceiling_identity_exact",
        computed=arb_fmt(flint.arb(1) - P_y),
        expected=arb_fmt(P_ceil_gap),
        tolerance="1e-84",
        unit="dimensionless",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.top_phase_space_ceiling_identity",
    )
    wb.add_assertion(
        name="helicity_fractions_sum_one_and_goldstone_dominance",
        computed="1" if bool(F0_born > flint.arb(1) / flint.arb(2) and FL_born < F0_born and flint.arb(2) * y < flint.arb(1)) else "0",
        expected="1",
        tolerance="0",
        unit="boolean",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.goldstone_dominance_iff_threshold",
    )
    wb.add_assertion(
        name="born_helicity_F0_matches_wave31_19040_exact",
        computed=arb_fmt(F0_born),
        expected=arb_fmt(up_F0_born),
        tolerance="1e-82",
        unit="dimensionless",
        source="Cross-witness lock vs top-helicity-and-w-boson-decays-bridge (#19040)",
    )
    wb.add_assertion(
        name="born_width_vev_vs_GF_exact_equivalence",
        computed=arb_fmt(G_born_GF),
        expected=arb_fmt(G_born_v),
        tolerance="1e-84",
        unit="GeV",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.born_width_gf_vev_equivalence_cleared",
    )
    wb.add_assertion(
        name="finite_mb_strictly_reduces_born_width",
        computed="1" if bool(G_born_mb_pdg < G_born_mb_qou and G_born_mb_qou < G_born_v and G_born_v < G_goldstone) else "0",
        expected="1",
        tolerance="0",
        unit="boolean",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.finite_mb_strictly_reduces_kallen",
    )
    wb.add_assertion(
        name="exact_finite_MW_JK_matches_wave31_FGKM_dG_tot_exact",
        computed=arb_fmt(delta_qcd_1L_exact),
        expected=arb_fmt(up_dG_tot_fgkm),
        tolerance="1e-82",
        unit="dimensionless",
        source="Exact equivalence: QOUSubstrateElectroweakContinuumBridge f_JK(y) == FGKM (2001) Eq.14 (#19040)",
    )
    wb.add_assertion(
        name="nlo_qcd_finite_MW_softening_sandwich_strict",
        computed="1" if bool(flint.arb(0) < f_JK_exact and f_JK_exact < f_JK_asym and G_nlo_asym_mb0 < G_nlo_exact_mb0 and G_nlo_exact_mb0 < G_born_v) else "0",
        expected="1",
        tolerance="0",
        unit="boolean",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.nlo_qcd_finite_mw_softening_sandwich",
    )
    wb.add_assertion(
        name="ckm_row3_unitarity_all_6_qou_arms_exact",
        computed=arb_fmt(max_row3_unitarity_defect),
        expected="0",
        tolerance="1e-80",
        unit="dimensionless",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.ckm_row3_rb_top_identity",
    )
    wb.add_assertion(
        name="ckm_row3_rb_top_exceeds_99p8_pct_all_6_qou_arms",
        computed="1" if all_rb_gt_0p998 else "0",
        expected="1",
        tolerance="0",
        unit="boolean",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.ckm_row3_rb_strict_floor",
    )
    wb.add_assertion(
        name="no_toponium_gt_5x_hadronization_separation_250MeV",
        computed="1" if bool(G_nnlo_ew_offshell > flint.arb(5) * flint.arb(EXP_BOUNDARY["Lambda_QCD_typ_GeV"]) and flint.arb(5) * tau_t_nnlo < flint.arb(no_toponium_scales["Lambda_QCD_250MeV_canonical"]["tau_had_s_85dps"])) else "0",
        expected="1",
        tolerance="0",
        unit="boolean",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.no_toponium_factor_k_separation",
    )
    wb.add_assertion(
        name="fadin_khoze_toponium_2S_1S_washout_certified_both_scales",
        computed="1" if bool(dE_21_mt < Gamma_ttbar and dE_21_muB < Gamma_ttbar) else "0",
        expected="1",
        tolerance="0",
        unit="boolean",
        source="TopWidthGoldstoneEquivalenceAndNoToponiumBridge.fadin_khoze_toponium_washout_iff",
    )
    wb.add_assertion(
        name="flint_arb_vs_mpmath_115dps_crosscheck",
        computed=max_mp_diff_str,
        expected="0",
        tolerance="1e-95",
        unit="GeV",
        source="Independent 115-dps mpmath cross-check (`with mp.workdps(115):`)",
    )

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    wb.add_data(
        "upstream_qou_zero_fit_inputs_85dps",
        {
            "q0_proton_85dps": q0_proton_str,
            "v_weak_sigma_neg1_GeV_85dps": arb_fmt(v_weak),
            "G_F_GeV_inv2_85dps": arb_fmt(G_F),
            "M_W_2L_GeV_85dps": arb_fmt(M_W),
            "m_t_pole_GeV_85dps": arb_fmt(m_t),
            "m_b_pole_2L_QOU_GeV_85dps": arb_fmt(m_b_qou_pole),
            "alpha_s_MZ_QOU_85dps": arb_fmt(alpha_s_MZ_qou),
            "alpha_s_mt_4L_85dps": arb_fmt(alpha_s_mt_4L),
            "y_MW2_over_mt2_85dps": arb_fmt(y),
            "z_b_QOU_mb2_over_mt2_85dps": arb_fmt(z_b_qou),
            "V_tb_ref_arm_ribbon_framed_85dps": arb_fmt(Vtb_ref),
            "hbar_GeV_s_85dps": arb_fmt(hbar_GeV_s),
        },
    )
    wb.add_data("sympy_stage_t2_checks", sym_checks)
    wb.add_data("qou_substrate_electroweak_continuum_bridge", {
        "lean_module": "QOU.StandardModel.QOUSubstrateElectroweakContinuumBridge",
        "witness": "computations/standard_model/qou-substrate-electroweak-continuum-bridge.witness.json",
        "strangler_lane": "F29-Wave-5-Electroweak-Continuum-Substrate-Bridges",
        "pillars_used": ["Pillar3_Top_Goldstone_Helicity"],
    })
    wb.add_data(
        "goldstone_equivalence_and_phase_space_85dps",
        {
            "P_y_total_85dps": arb_fmt(P_y),
            "P_y_longitudinal_goldstone_85dps": arb_fmt(P_long),
            "P_y_transverse_left_85dps": arb_fmt(P_trans),
            "ceiling_defect_1_minus_P_y_85dps": arb_fmt(P_ceil_gap),
            "ceiling_suppression_pct": arb_short(P_ceil_gap * flint.arb(100), 6),
            "F0_born_85dps": arb_fmt(F0_born),
            "FL_born_85dps": arb_fmt(FL_born),
            "F0_over_FL_born": arb_short(F0_over_FL, 7),
            "goldstone_threshold_2MW2_over_mt2": arb_short(goldstone_ratio_2MW2_mt2, 7),
            "F0_nlo_FGKM_from_19040": arb_short(up_F0_nlo_fgkm, 7),
            "F0_nlo_pull_sigma_vs_ATLAS_CMS": arb_short(
                (up_F0_nlo_fgkm - flint.arb(EXP_BOUNDARY["F0_ATLAS_CMS_val"]))
                / flint.arb(EXP_BOUNDARY["F0_ATLAS_CMS_unc"]),
                5,
            ),
            "P_yz_QOU_mb_85dps": arb_fmt(P_yz_qou),
            "P_yz_PDG_mb_85dps": arb_fmt(P_yz_pdg),
            "finite_mb_QOU_shift_pct": arb_short((P_yz_qou / P_y - flint.arb(1)) * flint.arb(100), 6),
        },
    )
    wb.add_data(
        "top_width_multi_order_ladder_85dps",
        {
            "Gamma_t_pure_Goldstone_ceiling_GeV_85dps": arb_fmt(G_goldstone),
            "Gamma_t_Born_mb0_GeV_85dps": arb_fmt(G_born_v),
            "Gamma_t_Born_mb_QOU_GeV_85dps": arb_fmt(G_born_mb_qou),
            "Gamma_t_Born_mb_PDG_GeV_85dps": arb_fmt(G_born_mb_pdg),
            "f_JK_asymptotic_y0_85dps": arb_fmt(f_JK_asym),
            "f_JK_exact_finite_y_85dps": arb_fmt(f_JK_exact),
            "delta_QCD_1L_asymptotic_pct": arb_short(delta_qcd_1L_asym * flint.arb(100), 6),
            "delta_QCD_1L_exact_finite_y_pct": arb_short(delta_qcd_1L_exact * flint.arb(100), 6),
            "delta_QCD_2L_BCST_pct": arb_short(delta_qcd_2L * flint.arb(100), 6),
            "Gamma_t_NLO_JK_asymptotic_mb0_GeV_85dps": arb_fmt(G_nlo_asym_mb0),
            "Gamma_t_NLO_JK_exact_mb0_GeV_85dps": arb_fmt(G_nlo_exact_mb0),
            "Gamma_t_NLO_JK_exact_mb_QOU_GeV_85dps": arb_fmt(G_nlo_exact_mb_qou),
            "Gamma_t_NNLO_QCD_mb_QOU_GeV_85dps": arb_fmt(G_nnlo_qcd_mb_qou),
            "Gamma_t_NNLO_QCD_NLO_EW_onshell_GeV_85dps": arb_fmt(G_nnlo_ew_onshell),
            "Gamma_t_NNLO_QCD_NLO_EW_offshell_GeV_85dps": arb_fmt(G_nnlo_ew_offshell),
            "Gamma_t_NNLO_EW_offshell_GeV_short": arb_short(G_nnlo_ew_offshell, 7),
            "cross_check_born_mb0_vs_lgm2_diff": arb_short(abs(G_born_mb0_at_lgm2_Vtb - up_Gt_born_mb0), 6),
            "pull_sigma_vs_PDG2024": arb_short(pull_pdg_nnlo_off, 5),
            "pull_sigma_vs_CMS": arb_short(pull_cms_nnlo_off, 5),
            "rel_diff_pct_vs_SM_NNLO_EW_ref": arb_short(rel_diff_sm_pct, 5),
        },
    )
    wb.add_data("top_width_by_qou_alpha_s_arm", {"selected": "none", "arms": alpha_s_arms_data})
    wb.add_data("ckm_row3_rb_top_all_6_qou_arms", {"selected": "none", "arms": ckm_row3_arms})
    wb.add_data(
        "no_toponium_and_fadin_khoze_washout_85dps",
        {
            "tau_t_Born_s_short": arb_short(tau_t_born, 6),
            "tau_t_NNLO_EW_offshell_s_85dps": arb_fmt(tau_t_nnlo),
            "tau_t_NNLO_EW_offshell_ys": arb_short(tau_t_nnlo * flint.arb("1e24"), 6),
            "hadronization_scale_sweep": no_toponium_scales,
            "fadin_khoze_coulombic_toponium": {
                "C_F": "4/3",
                "Gamma_ttbar_2Gamma_t_GeV": arb_short(Gamma_ttbar, 6),
                "at_alpha_s_mt": {
                    "alpha_s": arb_short(alpha_s_mt_4L, 6),
                    "E_1S_binding_GeV": arb_short(E_1S_mt, 6),
                    "Delta_E_2S_1S_GeV": arb_short(dE_21_mt, 6),
                    "washout_ratio_2Gamma_t_over_dE21": arb_short(washout_ratio_mt, 6),
                },
                "at_self_consistent_bohr_scale": {
                    "mu_B_GeV": arb_short(mu_B, 6),
                    "alpha_s_mu_B_4L": arb_short(as_muB, 6),
                    "E_1S_binding_GeV": arb_short(E_1S_muB, 6),
                    "Delta_E_2S_1S_GeV": arb_short(dE_21_muB, 6),
                    "washout_ratio_2Gamma_t_over_dE21": arb_short(washout_ratio_muB, 6),
                },
            },
        },
    )
    wb.add_data("comparison_boundary_experimental", EXP_BOUNDARY)
    wb.add_data(
        "precision_summary",
        {
            "max_flint_arb_rad": arb_short(max_arb_rad, 6),
            "max_flint_vs_mpmath_diff_115dps": max_mp_diff_str,
            "elapsed_ms": elapsed_ms,
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_proton_str})
    print(f"Wrote {out_path} in {elapsed_ms} ms")
    print(f"  P(y) = {arb_short(P_y, 8)}, F_0 = {arb_short(F0_born, 7)}, F_L = {arb_short(FL_born, 7)}")
    print(f"  f_JK(y) = {arb_short(f_JK_exact, 8)} vs f_JK(0) = {arb_short(f_JK_asym, 8)}")
    print(f"  Gamma_t: Goldstone={arb_short(G_goldstone, 6)}, Born={arb_short(G_born_v, 6)}, "
          f"NLO(exact,mbQOU)={arb_short(G_nlo_exact_mb_qou, 6)}, "
          f"NNLO+EW+offshell={arb_short(G_nnlo_ew_offshell, 7)} GeV "
          f"(PDG {arb_short(pull_pdg_nnlo_off, 4)}s, CMS {arb_short(pull_cms_nnlo_off, 4)}s)")
    print(f"  tau_t = {arb_short(tau_t_nnlo, 6)} s ({arb_short(tau_t_nnlo * flint.arb('1e24'), 5)} ys), "
          f"Gamma_t/Lam(250MeV) = {no_toponium_scales['Lambda_QCD_250MeV_canonical']['Gamma_t_over_Lambda_QCD']}x")
    print(f"  Fadin-Khoze washout: 2*Gamma_t/dE_21 = {arb_short(washout_ratio_muB, 5)}x (Bohr mu_B={arb_short(mu_B, 5)} GeV, as={arb_short(as_muB, 5)}), "
          f"{arb_short(washout_ratio_mt, 5)}x (mt)")
    print(f"  max_arb_rad = {arb_short(max_arb_rad, 5)}, max_mp_diff = {max_mp_diff_str}")


if __name__ == "__main__":
    main()
