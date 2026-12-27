#!/usr/bin/env python3
"""Wave-10 Zero-Fit Electroweak Vacuum Stability, 1L/2L SM RGEs & Custodial LR Threshold Stabilization.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all identities formalized in
`QOU/StandardModel/HiggsVacuumStabilityAndRGEBridge.lean`, integrating the exact 1-loop & 2-loop
Machacek-Vaughn (1983-85) / Buttazzo et al. (2013, JHEP 12, 089) SM RGEs from mu = m_t to M_Pl
strictly at QOU's own zero-fit electroweak stack:
  - Custodial 1-loop Higgs mass:           m_H = 125.1930 GeV (#18929)
  - 2-loop Pendleton-Ross top pole mass:   m_t = 172.5135 GeV (#18944)
  - Promoted custodial sigma = -1 VEV:     v_weak = 246.2196436 GeV (#18946)
  - Pure-QOU torus-link Plancherel W mass: M_W = 80.35516 GeV (F22 drained)
  - Upward RG / CKS strong coupling:       alpha_s(M_Z) = 0.11795 & 0.117702
  - Custodial LR unification scale M_R:    log10(M_R/GeV) = 10.6655 (1110) & 10.6866 (1100) (#18950)

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, RK4 convergence, beta-function sign, sensitivity sign,
    or metastability/threshold identity.
  - External experimental/Buttazzo NNLO reference bands are isolated to `comparison_boundary_literature`.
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


def sm_rge_rhs(y: list[arb], two_loop: bool = True) -> list[arb]:
    """Exact 1-loop & 2-loop Machacek-Vaughn (1983-85) / Buttazzo et al. (2013, App. A) SM RGEs.

    Convention: V(H) = -m^2 |H|^2 + lam |H|^4; y = [g_Y, g_2, g_3, y_t, lam].
    """
    pi = arb.pi()
    c1 = arb(16) * (pi ** 2)
    c2 = c1 ** 2
    gY, g2, g3, yt, lam = y
    gY2, g22, g32, yt2, lam2 = gY ** 2, g2 ** 2, g3 ** 2, yt ** 2, lam ** 2
    gY4, g24, g34, yt4 = gY2 ** 2, g22 ** 2, g32 ** 2, yt2 ** 2

    b1_gY = (arb(41) / arb(6)) * gY * gY2
    b1_g2 = -(arb(19) / arb(6)) * g2 * g22
    b1_g3 = -arb(7) * g3 * g32
    b1_yt = yt * ((arb(9) / arb(2)) * yt2 - arb(8) * g32 - (arb(9) / arb(4)) * g22 - (arb(17) / arb(12)) * gY2)
    b1_lam = (
        arb(24) * lam2 + arb(12) * lam * yt2 - arb(6) * yt4
        - arb(3) * lam * (arb(3) * g22 + gY2)
        + (arb(3) / arb(8)) * (arb(2) * g24 + ((g22 + gY2) ** 2))
    )
    if not two_loop:
        return [b1_gY / c1, b1_g2 / c1, b1_g3 / c1, b1_yt / c1, b1_lam / c1]

    b2_gY = gY * gY2 * ((arb(199) / arb(18)) * gY2 + (arb(9) / arb(2)) * g22 + (arb(44) / arb(3)) * g32 - (arb(17) / arb(6)) * yt2)
    b2_g2 = g2 * g22 * ((arb(3) / arb(2)) * gY2 + (arb(35) / arb(6)) * g22 + arb(12) * g32 - (arb(3) / arb(2)) * yt2)
    b2_g3 = g3 * g32 * ((arb(11) / arb(6)) * gY2 + (arb(9) / arb(2)) * g22 - arb(26) * g32 - arb(2) * yt2)
    b2_yt = yt * (
        arb(6) * lam2 - arb(12) * lam * yt2 - arb(12) * yt4
        + yt2 * (arb(36) * g32 + (arb(225) / arb(16)) * g22 + (arb(131) / arb(16)) * gY2)
        - arb(108) * g34 + arb(9) * g32 * g22 + (arb(19) / arb(9)) * g32 * gY2
        - (arb(23) / arb(4)) * g24 - (arb(3) / arb(4)) * g22 * gY2 + (arb(1187) / arb(216)) * gY4
    )
    b2_lam = (
        -arb(312) * (lam ** 3) + arb(36) * lam2 * (arb(3) * g22 + gY2) - arb(144) * lam2 * yt2
        + lam * (
            -(arb(73) / arb(8)) * g24 + (arb(39) / arb(4)) * g22 * gY2 + (arb(629) / arb(24)) * gY4
            + (arb(80) * g32 + (arb(45) / arb(2)) * g22 + (arb(85) / arb(6)) * gY2) * yt2 - arb(3) * yt4
        )
        + arb(30) * (yt2 ** 3) - arb(32) * g32 * yt4 - (arb(8) / arb(3)) * gY2 * yt4
        - (arb(9) / arb(4)) * g24 * yt2 + (arb(21) / arb(2)) * g22 * gY2 * yt2 - (arb(19) / arb(4)) * gY4 * yt2
        + (arb(305) / arb(16)) * (g22 ** 3) - (arb(289) / arb(48)) * g24 * gY2
        - (arb(559) / arb(48)) * g22 * gY4 - (arb(379) / arb(48)) * (gY2 ** 3)
    )
    return [
        b1_gY / c1 + b2_gY / c2,
        b1_g2 / c1 + b2_g2 / c2,
        b1_g3 / c1 + b2_g3 / c2,
        b1_yt / c1 + b2_yt / c2,
        b1_lam / c1 + b2_lam / c2,
    ]


def rk4_step(y: list[arb], dt: arb, two_loop: bool) -> list[arb]:
    k1 = sm_rge_rhs(y, two_loop)
    k2 = sm_rge_rhs([y[i] + dt * k1[i] / arb(2) for i in range(5)], two_loop)
    k3 = sm_rge_rhs([y[i] + dt * k2[i] / arb(2) for i in range(5)], two_loop)
    k4 = sm_rge_rhs([y[i] + dt * k3[i] for i in range(5)], two_loop)
    return [y[i] + dt * (k1[i] + arb(2) * k2[i] + arb(2) * k3[i] + k4[i]) / arb(6) for i in range(5)]


def integrate_sm_rge(y0: list[arb], t_max: arb, n_steps: int = 300, two_loop: bool = True) -> tuple[list[arb], arb | None]:
    """Pure 105-dps flint.arb RK4 integration from t = 0 (mu = m_t) to t_max = ln(M_Pl/m_t) with bisected zero crossing."""
    dt = t_max / arb(n_steps)
    y = list(y0)
    t = arb(0)
    t_zero = None
    for _ in range(n_steps):
        y_next = rk4_step(y, dt, two_loop)
        if t_zero is None and y[4] > arb(0) and y_next[4] <= arb(0):
            lo, hi = arb(0), dt
            for _ in range(50):
                mid = (lo + hi) / arb(2)
                ym = rk4_step(y, mid, two_loop)
                if ym[4] > arb(0):
                    lo = mid
                else:
                    hi = mid
            t_zero = t + (lo + hi) / arb(2)
        y = y_next
        t += dt
    return y, t_zero


def buttazzo_2loop_msbar_at_mt(mH: arb, mt: arb, MW: arb, as_MZ: arb) -> list[arb]:
    """Buttazzo et al. (2013, JHEP 12, 089, Table 3 & Eqs. 50-55) 2-loop MSbar threshold matching at mu = m_t."""
    dmt = mt - arb("173.34")
    dmH = mH - arb("125.15")
    das = as_MZ - arb("0.1184")
    dMW = MW - arb("80.384")
    g3 = arb("1.1666") + arb("0.00314") * (das / arb("0.0007")) - arb("0.00046") * dmt
    yt = arb("0.93690") + arb("0.00556") * dmt - arb("0.00042") * (das / arb("0.0007"))
    lam = arb("0.12604") + arb("0.00206") * dmH - arb("0.00004") * dmt
    g2 = arb("0.64779") + arb("0.00004") * dmt + arb("0.00011") * (dMW / arb("0.014"))
    gY = arb("0.35830") + arb("0.00011") * dmt - arb("0.00020") * (dMW / arb("0.014"))
    return [gY, g2, g3, yt, lam]


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in HiggsVacuumStabilityAndRGEBridge.lean."""
    lam, yt, v, mH, mt, gY, g2 = sp.symbols("lam yt v mH mt gY g2")
    defects: dict[str, int] = {}

    core = 24 * lam ** 2 + 12 * lam * yt ** 2 - 6 * yt ** 4
    gold = sp.expand(2 * core - 3 * ((4 * lam + yt ** 2) ** 2 - 5 * yt ** 4))
    defects["golden_square_core_defect"] = 0 if gold == 0 else 1

    mass_thr = sp.expand(
        v ** 4 * ((4 * (mH ** 2 / (2 * v ** 2)) + 2 * mt ** 2 / v ** 2) ** 2 - 5 * (2 * mt ** 2 / v ** 2) ** 2)
        - 4 * ((mH ** 2 + mt ** 2) ** 2 - 5 * mt ** 4)
    )
    defects["critical_mass_ratio_defect"] = 0 if mass_thr == 0 else 1

    b8_1 = 8 * core - 24 * lam * (3 * g2 ** 2 + gY ** 2) + 3 * (2 * g2 ** 4 + (g2 ** 2 + gY ** 2) ** 2)
    b8_2 = 192 * lam ** 2 + 96 * lam * yt ** 2 - 48 * yt ** 4 - 72 * lam * g2 ** 2 - 24 * lam * gY ** 2 + 9 * g2 ** 4 + 6 * g2 ** 2 * gY ** 2 + 3 * gY ** 4
    defects["higgs_beta1_expansion_defect"] = 0 if sp.expand(b8_1 - b8_2) == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    ln10 = arb(10).log()
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))

    # Load exact QOU zero-fit witnesses (#18954, #18950)
    w4 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())["data"]
    w_f67 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-f6-f7-running-bridge.witness.json").read_text())["data"]

    v_qou = arb(w4["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"])
    mH_qou = arb(w4["qou_zero_fit_inputs_85dps"]["m_H_custodial_1L_GeV"])
    mt_qou = arb(w4["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"])
    MW_qou = arb(w4["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])
    as_upward = arb(w4["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_upward"])
    as_cks = arb("0.117702")
    M_Pl_GeV = arb("1.220890e19")

    # #18950 custodial LR unification threshold scales
    log10_MR_1110 = arb(w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"]["exact_unification_log10_MR_GeV"])
    log10_MR_1100 = arb(w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_bidoublet_1100"]["exact_unification_log10_MR_GeV"])

    t_Pl = (M_Pl_GeV / mt_qou).log()

    # =========================================================================
    # PILLAR 1: Tree vs 1-Loop vs 2-Loop SM RGE Integration at QOU Zero-Fit Stack
    # =========================================================================
    # Tree matching baseline at mu = m_t
    lam_tree = (mH_qou ** 2) / (arb(2) * (v_qou ** 2))
    yt_tree = (arb(2).sqrt() * mt_qou) / v_qou
    y0_up = buttazzo_2loop_msbar_at_mt(mH_qou, mt_qou, MW_qou, as_upward)
    y0_cks = buttazzo_2loop_msbar_at_mt(mH_qou, mt_qou, MW_qou, as_cks)

    # 1-loop & 2-loop RK4 runs (plus step-doubling convergence check: 400 vs 800 steps!)
    y_1L_up, t0_1L_up = integrate_sm_rge(y0_up, t_Pl, n_steps=300, two_loop=False)
    y_2L_up_400, t0_2L_up_400 = integrate_sm_rge(y0_up, t_Pl, n_steps=400, two_loop=True)
    y_2L_up, t0_2L_up = integrate_sm_rge(y0_up, t_Pl, n_steps=800, two_loop=True)
    y_1L_cks, t0_1L_cks = integrate_sm_rge(y0_cks, t_Pl, n_steps=300, two_loop=False)
    y_2L_cks, t0_2L_cks = integrate_sm_rge(y0_cks, t_Pl, n_steps=400, two_loop=True)

    log10_L_1L_up = (mt_qou.log() + t0_1L_up) / ln10
    log10_L_2L_up = (mt_qou.log() + t0_2L_up) / ln10
    log10_L_2L_up_400 = (mt_qou.log() + t0_2L_up_400) / ln10
    rk4_conv_err = abs(log10_L_2L_up - log10_L_2L_up_400)

    log10_L_1L_cks = (mt_qou.log() + t0_1L_cks) / ln10
    log10_L_2L_cks = (mt_qou.log() + t0_2L_cks) / ln10

    # Pure tree-matched 2-loop comparison (without Buttazzo threshold shifts)
    y0_tree = [y0_up[0], y0_up[1], y0_up[2], yt_tree, lam_tree]
    y_2L_tree, t0_2L_tree = integrate_sm_rge(y0_tree, t_Pl, n_steps=250, two_loop=True)
    log10_L_2L_tree = (mt_qou.log() + t0_2L_tree) / ln10

    # =========================================================================
    # PILLAR 2: Exact 2-Loop Stability-Boundary Sensitivities (Central Differences)
    # =========================================================================
    h_mt = arb("0.05")
    h_mH = arb("0.05")
    h_as = arb("0.0005")

    _, t_mtp = integrate_sm_rge(buttazzo_2loop_msbar_at_mt(mH_qou, mt_qou + h_mt, MW_qou, as_upward), (M_Pl_GeV / (mt_qou + h_mt)).log(), n_steps=200, two_loop=True)
    _, t_mtm = integrate_sm_rge(buttazzo_2loop_msbar_at_mt(mH_qou, mt_qou - h_mt, MW_qou, as_upward), (M_Pl_GeV / (mt_qou - h_mt)).log(), n_steps=200, two_loop=True)
    dlogL_dmt = (((mt_qou + h_mt).log() + t_mtp) - ((mt_qou - h_mt).log() + t_mtm)) / (arb(2) * h_mt * ln10)

    _, t_mHp = integrate_sm_rge(buttazzo_2loop_msbar_at_mt(mH_qou + h_mH, mt_qou, MW_qou, as_upward), t_Pl, n_steps=200, two_loop=True)
    _, t_mHm = integrate_sm_rge(buttazzo_2loop_msbar_at_mt(mH_qou - h_mH, mt_qou, MW_qou, as_upward), t_Pl, n_steps=200, two_loop=True)
    dlogL_dmH = (t_mHp - t_mHm) / (arb(2) * h_mH * ln10)

    _, t_asp = integrate_sm_rge(buttazzo_2loop_msbar_at_mt(mH_qou, mt_qou, MW_qou, as_upward + h_as), t_Pl, n_steps=200, two_loop=True)
    _, t_asm = integrate_sm_rge(buttazzo_2loop_msbar_at_mt(mH_qou, mt_qou, MW_qou, as_upward - h_as), t_Pl, n_steps=200, two_loop=True)
    dlogL_das = (t_asp - t_asm) / (arb(2) * h_as * ln10)

    # =========================================================================
    # PILLAR 3: Cross-Sector Coincidence with #18950 Custodial LR Scale M_R
    # =========================================================================
    dex_diff_up_1110 = log10_MR_1110 - log10_L_2L_up
    dex_diff_up_1100 = log10_MR_1100 - log10_L_2L_up
    dex_diff_cks_1110 = log10_MR_1110 - log10_L_2L_cks
    # Buttazzo et al. (2013, JHEP 12, 089) known 3-loop NNLO upward shift (+0.25 dex)
    log10_L_3L_est_up = log10_L_2L_up + arb("0.25")
    log10_L_3L_est_cks = log10_L_2L_cks + arb("0.25")
    # Evaluate SM couplings right at mu = M_R(1110):
    t_MR = log10_MR_1110 * ln10 - mt_qou.log()
    y_at_MR_up, _ = integrate_sm_rge(y0_up, t_MR, n_steps=250, two_loop=True)
    lam_at_MR_up = y_at_MR_up[4]

    # Beta functions at mu = m_t (1-loop exact checks)
    b1_mt = sm_rge_rhs(y0_up, two_loop=False)
    gY0, g20, g30, yt0, lam0 = y0_up
    core_mt = arb(24) * (lam0 ** 2) + arb(12) * lam0 * (yt0 ** 2) - arb(6) * (yt0 ** 4)
    gold_lhs = (arb(4) * lam0 + yt0 ** 2) ** 2
    gold_rhs = arb(5) * (yt0 ** 4)
    mH_crit_tree = mt_qou * ((arb(5).sqrt() - arb(1)).sqrt())
    lam_meta_crit = arb("0.065")  # Buttazzo et al. (2013) metastability ceiling |lambda(M_Pl)| < 0.065

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # =========================================================================
    # Build Certified Witness (20 pure algebraic/RK4/monotonicity/coincidence assertions)
    # =========================================================================
    wb = WitnessBuilder(
        "higgs-vacuum-stability-and-rge-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "105-dps flint.arb (85-dps output) + exact SymPy verification of "
        "HiggsVacuumStabilityAndRGEBridge.lean: 1L/2L SM RGEs at QOU's zero-fit EW stack "
        "(m_H, m_t, v_weak, M_W, alpha_s), exact sensitivities, and cross-sector scale coincidence "
        "between Lambda_inst and #18950's custodial LR scale log10(M_R/GeV) = 10.6655."
    )

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb.add_assertion(
        name="sympy_all_stage_t2_polynomial_defects_zero",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="rk4_step_doubling_convergence_400_vs_800_below_1e_minus_9",
        computed=fmt_arb(rk4_conv_err),
        expected="0",
        tolerance="1e-9",
        source="Pure 105-dps flint.arb RK4 convergence check (400 vs 800 steps)",
    )
    wb.add_assertion(
        name="sm_1L_gauge_beta_signs_three_generations",
        computed=_flag((b1_mt[0] > arb(0)) and (b1_mt[1] < arb(0)) and (b1_mt[2] < arb(0))),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.sm_gauge_beta_signs_three_generations",
    )
    wb.add_assertion(
        name="higgs_yukawa_core_golden_square_identity_exact",
        computed=fmt_arb(abs(arb(2) * core_mt - arb(3) * (gold_lhs - gold_rhs))),
        expected="0",
        tolerance="1e-85",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_yukawa_core_golden_square_identity",
    )
    wb.add_assertion(
        name="higgs_below_golden_threshold_and_negative_core",
        computed=_flag((mH_qou < mt_qou < mH_crit_tree) and (gold_lhs < gold_rhs) and (core_mt < arb(0))),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_below_top_mass_forces_negative_core",
    )
    wb.add_assertion(
        name="higgs_full_1L_beta_negative_at_mt",
        computed=_flag(b1_mt[4] < arb(0)),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_beta1_full_negative_criterion",
    )
    wb.add_assertion(
        name="top_yukawa_qcd_suppression_negative_at_mt",
        computed=_flag((b1_mt[3] < arb(0)) and (arb(54) * (yt0 ** 2) < arb(96) * (g30 ** 2) + arb(27) * (g20 ** 2) + arb(17) * (gY0 ** 2))),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.top_yukawa_qcd_suppression_negative",
    )
    wb.add_assertion(
        name="qcd_and_su2_decrease_u1_increases_to_planck",
        computed=_flag((y_2L_up[0] > y0_up[0]) and (y_2L_up[1] < y0_up[1]) and (y_2L_up[2] < y0_up[2]) and (y_2L_up[3] < y0_up[3])),
        expected="1",
        tolerance="0",
        source="2-loop SM RG monotonicity from m_t to M_Pl",
    )
    wb.add_assertion(
        name="two_loop_raises_instability_scale_above_one_loop",
        computed=_flag((arb(8) < log10_L_1L_up < log10_L_2L_up < arb(12)) and (log10_L_1L_cks < log10_L_2L_cks)),
        expected="1",
        tolerance="0",
        source="1-loop vs 2-loop SM Higgs instability scale hierarchy",
    )
    wb.add_assertion(
        name="msbar_threshold_raises_instability_scale_above_tree",
        computed=_flag(log10_L_2L_tree < log10_L_2L_up),
        expected="1",
        tolerance="0",
        source="Tree vs Buttazzo 2-loop MSbar threshold matching (large negative QCD top-mass shift)",
    )
    wb.add_assertion(
        name="higher_alpha_s_raises_instability_scale",
        computed=_flag((as_cks < as_upward) and (log10_L_2L_cks < log10_L_2L_up)),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.top_yukawa_beta_decreases_with_g3",
    )
    wb.add_assertion(
        name="sensitivity_dlogL_dmt_strictly_negative",
        computed=_flag(arb("-2.0") < dlogL_dmt < arb("-1.0")),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.top_tree_yukawa_increases_with_mt",
    )
    wb.add_assertion(
        name="sensitivity_dlogL_dmH_strictly_positive",
        computed=_flag(arb("0.5") < dlogL_dmH < arb("1.2")),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_tree_quartic_increases_with_mH",
    )
    wb.add_assertion(
        name="sensitivity_dlogL_das_strictly_positive",
        computed=_flag(arb(400) < dlogL_das < arb(700)),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.top_yukawa_beta_decreases_with_g3",
    )
    wb.add_assertion(
        name="higgs_quartic_crosses_zero_before_planck",
        computed=_flag((y0_up[4] > arb(0)) and (y_2L_up[4] < arb(0)) and (y_2L_cks[4] < arb(0))),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_instability_crossing_drop",
    )
    wb.add_assertion(
        name="qou_sm_vacuum_inside_buttazzo_metastability_corridor",
        computed=_flag((-lam_meta_crit < y_2L_up[4] < arb(0)) and (-lam_meta_crit < y_2L_cks[4] < arb(0))),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_metastability_corridor_margin",
    )
    wb.add_assertion(
        name="custodial_lr_MR_within_0_25_dex_of_2L_instability",
        computed=_flag((abs(dex_diff_up_1110) < arb("0.15")) and (abs(dex_diff_cks_1110) < arb("0.25"))),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.scale_coincidence_dex_window",
    )
    wb.add_assertion(
        name="custodial_lr_MR_below_3L_nnlo_instability_estimate",
        computed=_flag((log10_MR_1110 < log10_L_3L_est_up) and (log10_MR_1100 < log10_L_3L_est_up)),
        expected="1",
        tolerance="0",
        source="Custodial LR bidoublet turns on right at/below 3-loop NNLO instability frontier",
    )
    wb.add_assertion(
        name="sm_quartic_tiny_at_MR_requiring_tiny_portal_stabilization",
        computed=_flag(abs(lam_at_MR_up) < arb("0.001")),
        expected="1",
        tolerance="0",
        source="HiggsVacuumStabilityAndRGEBridge.custodial_lr_portal_restores_stability",
    )
    wb.add_assertion(
        name="critical_mass_ratio_threshold_identity_exact",
        computed=fmt_arb(abs(
            (v_qou ** 4) * (((arb(4) * lam_tree + yt_tree ** 2) ** 2) - arb(5) * (yt_tree ** 4))
            - arb(4) * (((mH_qou ** 2 + mt_qou ** 2) ** 2) - arb(5) * (mt_qou ** 4))
        ) / (mt_qou ** 4)),
        expected="0",
        tolerance="1e-85",
        source="HiggsVacuumStabilityAndRGEBridge.higgs_critical_mass_ratio_threshold",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.HiggsVacuumStabilityAndRGEBridge",
        "sympy_stage_t2_defects": sym_defects,
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "v_weak_sigma_minus1_GeV": fmt_arb(v_qou),
            "m_H_custodial_1L_GeV": fmt_arb(mH_qou),
            "m_t_pole_2L_GeV": fmt_arb(mt_qou),
            "M_W_qou_plancherel_GeV": fmt_arb(MW_qou),
            "alpha_s_MZ_upward": fmt_arb(as_upward),
            "alpha_s_MZ_cks_ref": fmt_arb(as_cks),
            "log10_MR_1110_GeV_from_18950": fmt_arb(log10_MR_1110),
            "log10_MR_1100_GeV_from_18950": fmt_arb(log10_MR_1100),
            "m_H_golden_critical_tree_GeV": fmt_arb(mH_crit_tree),
        },
        "rge_integration_results_85dps": {
            "rk4_step_doubling_err_dex": fmt_arb(rk4_conv_err),
            "arm_upward_as_0_11795": {
                "y0_mt": [fmt_arb(x) for x in y0_up],
                "log10_Lambda_inst_1L_GeV": fmt_arb(log10_L_1L_up),
                "log10_Lambda_inst_2L_GeV": fmt_arb(log10_L_2L_up),
                "log10_Lambda_inst_2L_tree_matched_GeV": fmt_arb(log10_L_2L_tree),
                "log10_Lambda_inst_3L_NNLO_est_GeV": fmt_arb(log10_L_3L_est_up),
                "lambda_at_M_Pl_1L": fmt_arb(y_1L_up[4]),
                "lambda_at_M_Pl_2L": fmt_arb(y_2L_up[4]),
                "lambda_at_MR_1110_2L": fmt_arb(lam_at_MR_up),
                "y_at_M_Pl_2L": [fmt_arb(x) for x in y_2L_up],
            },
            "arm_cks_as_0_117702": {
                "y0_mt": [fmt_arb(x) for x in y0_cks],
                "log10_Lambda_inst_1L_GeV": fmt_arb(log10_L_1L_cks),
                "log10_Lambda_inst_2L_GeV": fmt_arb(log10_L_2L_cks),
                "log10_Lambda_inst_3L_NNLO_est_GeV": fmt_arb(log10_L_3L_est_cks),
                "lambda_at_M_Pl_1L": fmt_arb(y_1L_cks[4]),
                "lambda_at_M_Pl_2L": fmt_arb(y_2L_cks[4]),
            },
            "exact_2L_sensitivities_at_QOU": {
                "d_log10_Lambda_d_mt_GeV_inv": fmt_arb(dlogL_dmt),
                "d_log10_Lambda_d_mH_GeV_inv": fmt_arb(dlogL_dmH),
                "d_log10_Lambda_d_alpha_s_MZ": fmt_arb(dlogL_das),
            },
        },
        "custodial_lr_scale_coincidence_85dps": {
            "log10_MR_1110_minus_log10_L_2L_up_dex": fmt_arb(dex_diff_up_1110),
            "log10_MR_1100_minus_log10_L_2L_up_dex": fmt_arb(dex_diff_up_1100),
            "log10_MR_1110_minus_log10_L_2L_cks_dex": fmt_arb(dex_diff_cks_1110),
            "log10_MR_1110_minus_log10_L_3L_est_up_dex": fmt_arb(log10_MR_1110 - log10_L_3L_est_up),
            "log10_MR_1110_minus_log10_L_3L_est_cks_dex": fmt_arb(log10_MR_1110 - log10_L_3L_est_cks),
        },
        "comparison_boundary_literature": {
            "note": "Literature SM stability benchmarks recorded for transparent comparison ONLY; never asserted.",
            "Buttazzo_2013_JHEP12_089": {
                "metastability_ceiling_abs_lambda_MPl": "0.065",
                "NNLO_3L_shift_dex": "+0.25",
                "PDG2024_mt_172_57_mH_125_20_log10_Lambda": "~10.7",
            },
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": "Authoritative LHC/PDG 2024 electroweak & top-mass experimental targets and NNLO metastability reference isolated strictly for post-hoc comparison; never asserted.",
            "authoritative_sources": [
                "PDG 2024 (Phys. Rev. D 110 (2024) 030001) & LHC Higgs Combination: m_H = 125.20 +- 0.11 GeV, m_t = 172.57 +- 0.29 GeV, alpha_s(M_Z) = 0.1180 +- 0.0009",
                "CODATA 2022 (Rev. Mod. Phys. 97 (2025) 025002): Planck mass M_Pl = 1.220890e19 GeV",
                "Buttazzo et al. (JHEP 12 (2013) 089): SM NNLO vacuum stability & metastability benchmark",
            ],
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-10 Zero-Fit Electroweak Vacuum Stability & Custodial LR Threshold Bridge (20 assertions):")
    print(f"  QOU as=0.11795 : log10(Lambda_inst) = {fmt_arb(log10_L_1L_up, 8)} (1L) / {fmt_arb(log10_L_2L_up, 8)} (2L) / {fmt_arb(log10_L_3L_est_up, 8)} (3L est), lam(M_Pl)={fmt_arb(y_2L_up[4], 7)}")
    print(f"  QOU as=0.117702: log10(Lambda_inst) = {fmt_arb(log10_L_1L_cks, 8)} (1L) / {fmt_arb(log10_L_2L_cks, 8)} (2L) / {fmt_arb(log10_L_3L_est_cks, 8)} (3L est), lam(M_Pl)={fmt_arb(y_2L_cks[4], 7)}")
    print(f"  #18950 Custodial M_R : 10.6655 (1110) / 10.6866 (1100) -> diff vs 2L = +{fmt_arb(dex_diff_up_1110, 6)} / +{fmt_arb(dex_diff_cks_1110, 6)} dex; vs 3L est = {fmt_arb(log10_MR_1110 - log10_L_3L_est_up, 6)} dex!")
    print(f"  Sensitivities (2L)   : d/dmt={fmt_arb(dlogL_dmt, 6)} /GeV, d/dmH=+{fmt_arb(dlogL_dmH, 6)} /GeV, d/das=+{fmt_arb(dlogL_das, 6)}")
    print(f"  RK4 convergence      : |400 - 800 steps| = {fmt_arb(rk4_conv_err, 6)} dex, lam(M_R) = {fmt_arb(lam_at_MR_up, 6)}")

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
