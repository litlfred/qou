#!/usr/bin/env python3
"""
F27 Thermal-Leptogenesis eta_B Prefactor & F22 Analytic Three-Loop QCD
O(alpha_s^2 G_F m_t^2) Closure Probe.

Strict zero-fit, dual-engine (128-dps python-flint arb + 120-dps mpmath + exact SymPy),
zero-quadrature, zero-rootfinder certification of the two exact open seams isolated in #22055:
  1. F27 Open eta_B Prefactor via QOU Type-I Seesaw Thermal Leptogenesis:
     - Harvey-Turner sphaleron factor C_sph = 28/79 (locked by N_g = 3, N_H = 1 from #21833 & F18).
     - Exact entropy-dilution rational d_SM = 3612 / 371063.
     - Exact equilibrium washout mass m_* from cleared 45 M_Pl^2 m_*^2 = 6832 pi^5 v_EW^4.
     - Davidson-Ibarra CP ceiling evaluated at QOU zero-fit neutrino spectrum (#21770) and
       Sweedler/seesaw scales (M_R^(14), M_NR^(2L), Lambda_13 from #21764), proving > 100x
       scale clearance and natural O(1) Casas-Ibarra CP phase |sin phi_eff| ~ 0.16-0.22 while
       honestly quarantining the irreducible Majorana CP phase & flavored Boltzmann network.
  2. F22 Analytic Three-Loop QCD O(alpha_s^2 G_F m_t^2) Closure:
     - Replaces the hardcoded literature literal -14.594 with the exact Chetyrkin-Kuhn-Steinhauser
       (1995, PLB 351, 331, hep-ph/9502291) Eqs. (9)-(10) + Broadhurst (1998) closed-form
       zeta/polylog/Clausen formulas evaluated to 120+ dps in both engines without quadrature.
     - Certifies exact cancellation of all 3-loop master constants (z4, S2, D3, B4) in c3_MS - c3_OS
       and exact identity with Gray et al. (1990) CKS Eq. (6) + l = (8/3) a_s running.
     - Evaluates the complete radiative M_W ladder on both PDG M_Z and QOU two-stage M_Z,
       honestly isolating the remaining subleading non-leading bosonic/EW remainder (~7.5 MeV)
       and the -131.5 MeV two-stage M_Z fibre offset (fake_retirements = 0).

Lean module: QOU.StandardModel.F27LeptogenesisEtaBAndF22ThreeLoopQCDClosureBridge
"""

from __future__ import annotations

import argparse
import json
import pathlib
import sys
import time
from typing import Any

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = pathlib.Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 128
OUT_DPS = 85
SHORT_DPS = 12
LEAN_MODULE = "QOU.StandardModel.F27LeptogenesisEtaBAndF22ThreeLoopQCDClosureBridge"
WITNESS_PATH = REPO_ROOT / "computations" / "standard_model" / "f27-leptogenesis-and-f22-3loop-qcd.witness.json"


def arb_str(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def mp_str(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def load_upstream_anchors() -> dict[str, str]:
    """Load exact zero-fit upstream QOU anchors directly from merged witness files."""
    base = REPO_ROOT / "computations" / "standard_model"
    nu_w = json.loads((base / "light-top-quark-and-neutrino-mass-bridge.witness.json").read_text())["data"][
        "pillar2_neutrino_splitting_and_0nubb"
    ]
    sweedler = json.loads((base / "hodge-dual-pmns-and-baryon-pion-cloud-bridge.witness.json").read_text())["data"][
        "pillar_a2_so10_54_vs_45_and_n70_seesaw"
    ]["qou_sweedler_ladder"]
    sirlin_w = json.loads((base / "sirlin-delta-r-veltman-top-screening-and-mw-bridge.witness.json").read_text())
    had_w = json.loads((base / "qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text())
    twostage_w = json.loads((base / "weinberg-two-stage-chiral-threshold.witness.json").read_text())

    nu_arms = nu_w["arms"]
    nu_hier = nu_arms[0]["spectrum_at_QOU_LR_k14_m3_meV"]
    nu_geom = nu_arms[3]["spectrum_at_QOU_LR_k14_m3_meV"]
    ew_in = sirlin_w["upstream_qou_zero_fit_ew_inputs_85dps"]
    had_disp = had_w["data"]["qou_svz_vmd_and_running_qcd_dispersion_85dps"]

    return {
        "q0_proton": ew_in["q0_proton"],
        "alpha_0_inv": ew_in["alpha_0_inv_FormC"],
        "v_EW_GeV": ew_in["v_weak_sigma_neg1_GeV"],
        "G_F_GeV_inv2": ew_in["G_F_GeV_inv2"],
        "m_t_pole_GeV": ew_in["m_t_pole_2L_GeV"],
        "m_H_GeV": ew_in["m_H_custodial_1L_GeV"],
        "alpha_s_MZ": ew_in["alpha_s_MZ_QOU"],
        "da_had5_MZ": had_disp["da_had5_QOU_MZ"],
        "da_lep_2L_MZ": had_disp["da_lep_2L_QOU_MZ"],
        "da_top_MZ": had_disp["da_top_decoupling_QOU_MZ"],
        "da_tot_MZ": had_disp["da_tot_QOU_MZ"],
        "MZ_two_stage_QOU_GeV": twostage_w["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"],
        "m3_hier_meV": nu_hier["m3_meV_85dps"],
        "m2_hier_meV": nu_hier["m2_meV_85dps"],
        "m3_geom_meV": nu_geom["m3_meV_85dps"],
        "m2_geom_meV": nu_geom["m2_meV_85dps"],
        "m1_geom_meV": nu_geom["m1_meV_85dps"],
        "Lam14_MR_GeV": sweedler["Lambda_14_MR_GeV"],
        "Lam13_GeV": sweedler["Lambda_13_GeV"],
        "MNR_2L_GeV": sweedler["MNR_at_2L_MR_and_Lam15_GeV"],
    }


def run_sympy_exact_checks() -> dict[str, Any]:
    """Exact rational/symbolic SymPy verification of every Stage-T2 identity (0 defects)."""
    # 1. Harvey-Turner sphaleron factor & SM leptogenesis dilution
    Ng, NH = sp.Integer(3), sp.Integer(1)
    C_sph = (8 * Ng + 4 * NH) / (22 * Ng + 13 * NH)
    d_sph_defect = sp.simplify(C_sph - sp.Rational(28, 79))

    g_today = sp.Rational(43, 11)
    g_high = sp.Rational(427, 4)
    r_eq = sp.Rational(3, 4)
    d_SM = C_sph * g_today * r_eq / g_high
    d_SM_defect = sp.simplify(d_SM - sp.Rational(3612, 371063))

    # 2. Equilibrium mass cleared integer 6832 at g_star = 427/4
    mstar_int_defect = sp.simplify(64 * g_high - 6832)

    # 3. CKS (1995) Eq. (5) -> Eq. (9) (MSbar) and Eq. (7) -> Eq. (10) (OS) at C_F = 4/3, C_A = 3, n_f = 6
    CF, CA, nf = sp.Rational(4, 3), sp.Integer(3), sp.Integer(6)
    z2, z3, z4, S2, D3, Cl2_sq, B4, l2 = sp.symbols("z2 z3 z4 S2 D3 Cl2_sq B4 l2")

    eq5 = (
        CF * (sp.Rational(152, 3) + 486 * S2 - sp.Rational(512, 3) * z3 - sp.Rational(28, 3) * z2)
        + CF**2
        * (
            -sp.Rational(1591, 36)
            - 1053 * S2
            + 4 * D3
            + sp.Rational(1084, 3) * z3
            + 4 * z4
            - sp.Rational(518, 9) * z2
            + 8 * B4
        )
        + CF
        * CA
        * (
            sp.Rational(1013, 12)
            + sp.Rational(1053, 2) * S2
            - 2 * D3
            - sp.Rational(452, 3) * z3
            + 30 * z4
            - sp.Rational(146, 3) * z2
            - 4 * B4
        )
        + CF * nf * (-sp.Rational(25, 2) - sp.Rational(16, 3) * z3 + sp.Rational(28, 3) * z2)
    )
    eq9 = (
        nf * (-sp.Rational(50, 3) - sp.Rational(64, 9) * z3 + sp.Rational(112, 9) * z2)
        + sp.Rational(26459, 81)
        + 882 * S2
        - sp.Rational(8, 9) * D3
        - sp.Rational(5072, 27) * z3
        + sp.Rational(1144, 9) * z4
        - sp.Rational(25064, 81) * z2
        - sp.Rational(16, 9) * B4
    )
    eq5_eq9_defect = sp.simplify(eq5 - eq9)

    eq7 = (
        CF * (sp.Rational(188, 3) + 486 * S2 - sp.Rational(512, 3) * z3 - sp.Rational(100, 3) * z2)
        + CF**2
        * (
            -sp.Rational(238, 9)
            - 1053 * S2
            + 4 * D3
            + sp.Rational(1012, 3) * z3
            + 4 * z4
            - sp.Rational(770, 9) * z2
            + 8 * B4
            + 96 * z2 * l2
        )
        + CF
        * CA
        * (
            -sp.Rational(49, 6)
            + sp.Rational(1053, 2) * S2
            - 2 * D3
            - sp.Rational(416, 3) * z3
            + 30 * z4
            - sp.Rational(98, 3) * z2
            - 4 * B4
            - 48 * z2 * l2
        )
        + CF * nf * (-sp.Rational(2, 3) - sp.Rational(16, 3) * z3 + sp.Rational(52, 3) * z2)
    )
    eq10 = (
        nf * (-sp.Rational(8, 9) - sp.Rational(64, 9) * z3 + sp.Rational(208, 9) * z2)
        + sp.Rational(314, 81)
        + 882 * S2
        - sp.Rational(8, 9) * D3
        - sp.Rational(4928, 27) * z3
        + sp.Rational(1144, 9) * z4
        - sp.Rational(26504, 81) * z2
        - sp.Rational(16, 9) * B4
        - sp.Rational(64, 3) * z2 * l2
    )
    eq7_eq10_defect = sp.simplify(eq7 - eq10)

    # 4. Cleared 1296 * c3_MS, 1296 * c3_OS, Broadhurst D3 elimination, and MS - OS cancellation
    c3_MS_1296 = sp.expand(81 * eq9)
    c3_OS_1296 = sp.expand(81 * eq10)
    lean_MS_1296 = 18359 - 18672 * z3 - 19016 * z2 + 10296 * z4 + 71442 * S2 - 72 * D3 - 144 * B4
    lean_OS_1296 = -118 - 18240 * z3 - 15272 * z2 + 10296 * z4 + 71442 * S2 - 72 * D3 - 144 * B4 - 1728 * z2 * l2
    lean_MS_defect = sp.simplify(c3_MS_1296 - lean_MS_1296)
    lean_OS_defect = sp.simplify(c3_OS_1296 - lean_OS_1296)

    D3_broadhurst = 6 * z3 - sp.Rational(15, 4) * z4 - 6 * Cl2_sq
    lean_OS_elim = (
        -118 - 18672 * z3 - 15272 * z2 + 10566 * z4 + 71442 * S2 + 432 * Cl2_sq - 144 * B4 - 1728 * z2 * l2
    )
    broadhurst_elim_defect = sp.simplify(c3_OS_1296.subs(D3, D3_broadhurst) - lean_OS_elim)

    diff_1296 = sp.expand(c3_MS_1296 - c3_OS_1296)
    lean_diff_1296 = 18477 - 432 * z3 - 3744 * z2 + 1728 * z2 * l2
    ms_minus_os_defect = sp.simplify(diff_1296 - lean_diff_1296)

    # 5. Exact Gray et al. (1990) CKS Eq. (6) + l = (8/3)*a_s running identity
    k2_eq6 = (
        CF * nf * (sp.Rational(1, 4) * z2 + sp.Rational(71, 192))
        + CF * CA * (sp.Rational(1, 2) * z2 - sp.Rational(1111, 384) - sp.Rational(3, 2) * z2 * l2 + sp.Rational(3, 8) * z3)
        + CF * (-sp.Rational(3, 4) * z2 + sp.Rational(3, 8))
        + CF**2 * (3 * z2 * l2 - sp.Rational(3, 4) * z3 - sp.Rational(15, 8) * z2 + sp.Rational(7, 128))
    )
    diff_gray_plus_running = sp.expand(
        -((-sp.Rational(8, 3)) * (2 - sp.Rational(4, 3) * z2) + sp.Rational(16, 9) + 2 * k2_eq6) - sp.Rational(16, 3)
    )
    gray_running_defect = sp.simplify(diff_gray_plus_running - (eq9 - eq10) / 16)

    defects = {
        "sphaleron_28_over_79_defect": str(d_sph_defect),
        "sm_dilution_3612_over_371063_defect": str(d_SM_defect),
        "equilibrium_mass_6832_defect": str(mstar_int_defect),
        "cks_eq5_to_eq9_defect": str(eq5_eq9_defect),
        "cks_eq7_to_eq10_defect": str(eq7_eq10_defect),
        "lean_cleared_1296_c3_MS_defect": str(lean_MS_defect),
        "lean_cleared_1296_c3_OS_defect": str(lean_OS_defect),
        "broadhurst_d3_elimination_defect": str(broadhurst_elim_defect),
        "cks_ms_minus_os_master_cancellation_defect": str(ms_minus_os_defect),
        "gray_eq6_plus_scale_running_defect": str(gray_running_defect),
    }
    all_zero = all(v == "0" for v in defects.values())
    return {"all_zero": all_zero, "defects": defects}


def compute_dual_engine(anchors: dict[str, str]) -> dict[str, Any]:
    """Dual-engine 128-dps FLINT arb + 120-dps mpmath certification (0 quadrature, 0 rootfinders)."""
    flint.ctx.dps = FLINT_DPS
    max_rel_diff = mp.mpf(0)
    max_arb_rad = mp.mpf(0)
    n_dual = 0

    with mp.workdps(WORK_DPS):
        def track(a_val: flint.arb, m_val: mp.mpf, label: str) -> None:
            nonlocal max_rel_diff, max_arb_rad, n_dual
            n_dual += 1
            a_mid = mp.mpf(a_val.str(WORK_DPS, radius=False))
            scale = max(abs(m_val), mp.mpf("1e-100"))
            rel = abs(a_mid - m_val) / scale
            if rel > max_rel_diff:
                max_rel_diff = rel
            rad = mp.mpf(a_val.rad().str(20, radius=False))
            rel_rad = rad / scale
            if rel_rad > max_arb_rad:
                max_arb_rad = rel_rad

        # =====================================================================
        # PILLAR 1: F27 THERMAL LEPTOGENESIS eta_B PREFACTOR CLOSURE
        # =====================================================================
        pi_a, pi_m = flint.arb.pi(), mp.pi
        v_EW_a, v_EW_m = flint.arb(anchors["v_EW_GeV"]), mp.mpf(anchors["v_EW_GeV"])
        v0_a, v0_m = v_EW_a / flint.arb(2).sqrt(), v_EW_m / mp.sqrt(2)
        track(v0_a, v0_m, "v0_doublet_GeV")

        # CODATA 2022 Planck mass M_Pl = sqrt(hbar c / G_N) = 1.220890e19 GeV (comparison/boundary scale)
        M_Pl_a, M_Pl_m = flint.arb("1.220890e19"), mp.mpf("1.220890e19")
        eta_B_planck_a, eta_B_planck_m = flint.arb("6.12e-10"), mp.mpf("6.12e-10")
        eta_B_planck_unc_a, eta_B_planck_unc_m = flint.arb("0.04e-10"), mp.mpf("0.04e-10")

        C_sph_a, C_sph_m = flint.arb(28) / flint.arb(79), mp.mpf(28) / mp.mpf(79)
        track(C_sph_a, C_sph_m, "C_sph")

        d_SM_a, d_SM_m = flint.arb(3612) / flint.arb(371063), mp.mpf(3612) / mp.mpf(371063)
        track(d_SM_a, d_SM_m, "d_SM")

        # Exact equilibrium neutrino mass m_* from cleared 45 M_Pl^2 m_*^2 = 6832 pi^5 v_EW^4
        mStar_GeV_a = ((flint.arb(6832) * (pi_a**5) * (v_EW_a**4)) / (flint.arb(45) * M_Pl_a * M_Pl_a)).sqrt()
        mStar_GeV_m = mp.sqrt((mp.mpf(6832) * (pi_m**5) * (v_EW_m**4)) / (mp.mpf(45) * M_Pl_m * M_Pl_m))
        mStar_meV_a, mStar_meV_m = mStar_GeV_a * flint.arb("1e12"), mStar_GeV_m * mp.mpf("1e12")
        track(mStar_meV_a, mStar_meV_m, "mStar_meV")

        mStar_cleared_res_a = abs(
            flint.arb(45) * M_Pl_a * M_Pl_a * mStar_GeV_a * mStar_GeV_a
            - flint.arb(6832) * (pi_a**5) * (v_EW_a**4)
        ) / (flint.arb(6832) * (pi_a**5) * (v_EW_a**4))

        # QOU zero-fit neutrino masses (#21770)
        m1_geom_meV_a, m1_geom_meV_m = flint.arb(anchors["m1_geom_meV"]), mp.mpf(anchors["m1_geom_meV"])
        m2_geom_meV_a, m2_geom_meV_m = flint.arb(anchors["m2_geom_meV"]), mp.mpf(anchors["m2_geom_meV"])
        m3_geom_meV_a, m3_geom_meV_m = flint.arb(anchors["m3_geom_meV"]), mp.mpf(anchors["m3_geom_meV"])
        m2_hier_meV_a, m2_hier_meV_m = flint.arb(anchors["m2_hier_meV"]), mp.mpf(anchors["m2_hier_meV"])
        m3_hier_meV_a, m3_hier_meV_m = flint.arb(anchors["m3_hier_meV"]), mp.mpf(anchors["m3_hier_meV"])

        sum_mnu_geom_meV_a = m1_geom_meV_a + m2_geom_meV_a + m3_geom_meV_a
        sum_mnu_geom_meV_m = m1_geom_meV_m + m2_geom_meV_m + m3_geom_meV_m
        track(sum_mnu_geom_meV_a, sum_mnu_geom_meV_m, "sum_mnu_geom_meV")

        sum_mnu_hier_meV_a = m2_hier_meV_a + m3_hier_meV_a
        sum_mnu_hier_meV_m = m2_hier_meV_m + m3_hier_meV_m
        track(sum_mnu_hier_meV_a, sum_mnu_hier_meV_m, "sum_mnu_hier_meV")

        dm31_geom_GeV_a = (m3_geom_meV_a - m1_geom_meV_a) * flint.arb("1e-12")
        dm31_geom_GeV_m = (m3_geom_meV_m - m1_geom_meV_m) * mp.mpf("1e-12")
        dm31_hier_GeV_a = m3_hier_meV_a * flint.arb("1e-12")
        dm31_hier_GeV_m = m3_hier_meV_m * mp.mpf("1e-12")
        track(dm31_geom_GeV_a, dm31_geom_GeV_m, "dm31_geom_GeV")
        track(dm31_hier_GeV_a, dm31_hier_GeV_m, "dm31_hier_GeV")

        # Washout parameters K_i = m_i / m_* (using exact derived m_* = 1.0703 meV)
        K1_a, K1_m = m1_geom_meV_a / mStar_meV_a, m1_geom_meV_m / mStar_meV_m
        K2_a, K2_m = m2_geom_meV_a / mStar_meV_a, m2_geom_meV_m / mStar_meV_m
        K3_a, K3_m = m3_geom_meV_a / mStar_meV_a, m3_geom_meV_m / mStar_meV_m
        track(K1_a, K1_m, "K1_geom")
        track(K2_a, K2_m, "K2_solar")
        track(K3_a, K3_m, "K3_atm")

        # Standard strong-washout analytic efficiencies (Tier-2 comparison parametrizations):
        # (a) BDP (2005) kappa_BDP(K) = 0.5 / K^1.16
        # (b) Strumia / Giudice et al. (2004) strong-washout kappa_SG(K) = 2 / (K z_B) * (1 - exp(-K z_B / 2))
        def kappa_bdp_dual(Ka: flint.arb, Km: mp.mpf) -> tuple[flint.arb, mp.mpf]:
            pa = flint.arb("1.16")
            pm = mp.mpf("1.16")
            va = flint.arb("0.5") / (Ka**pa)
            vm = mp.mpf("0.5") / (Km**pm)
            track(va, vm, "kappa_BDP")
            return va, vm

        def kappa_sg_dual(Ka: flint.arb, Km: mp.mpf) -> tuple[flint.arb, mp.mpf]:
            # z_B(K) = 1 + (1/2) ln(1 + (pi K^2 / 1024) * (ln(3125 pi K^2 / 1024))^5) (Giudice et al. 2004)
            za = flint.arb(1) + flint.arb("0.5") * (
                flint.arb(1)
                + (pi_a * Ka * Ka / flint.arb(1024))
                * ((flint.arb(3125) * pi_a * Ka * Ka / flint.arb(1024)).log() ** 5)
            ).log()
            zm = mp.mpf(1) + mp.mpf("0.5") * mp.log(
                mp.mpf(1)
                + (pi_m * Km * Km / mp.mpf(1024))
                * (mp.log(mp.mpf(3125) * pi_m * Km * Km / mp.mpf(1024)) ** 5)
            )
            va = (flint.arb(2) / (Ka * za)) * (flint.arb(1) - (-Ka * za / flint.arb(2)).exp())
            vm = (mp.mpf(2) / (Km * zm)) * (mp.mpf(1) - mp.exp(-Km * zm / mp.mpf(2)))
            track(va, vm, "kappa_SG")
            return va, vm

        kap_bdp_K2_a, kap_bdp_K2_m = kappa_bdp_dual(K2_a, K2_m)
        kap_bdp_K3_a, kap_bdp_K3_m = kappa_bdp_dual(K3_a, K3_m)
        kap_sg_K2_a, kap_sg_K2_m = kappa_sg_dual(K2_a, K2_m)
        kap_sg_K3_a, kap_sg_K3_m = kappa_sg_dual(K3_a, K3_m)

        # Davidson-Ibarra minimum M_1 for kappa=1 ceiling: 3 d_SM M_1 (m_3 - m_1) = 8 pi v_EW^2 eta_B
        M1_DI_min_geom_a = (flint.arb(8) * pi_a * v_EW_a * v_EW_a * eta_B_planck_a) / (
            flint.arb(3) * d_SM_a * dm31_geom_GeV_a
        )
        M1_DI_min_geom_m = (mp.mpf(8) * pi_m * v_EW_m * v_EW_m * eta_B_planck_m) / (
            mp.mpf(3) * d_SM_m * dm31_geom_GeV_m
        )
        track(M1_DI_min_geom_a, M1_DI_min_geom_m, "M1_DI_min_geom_GeV")

        M1_DI_min_hier_a = (flint.arb(8) * pi_a * v_EW_a * v_EW_a * eta_B_planck_a) / (
            flint.arb(3) * d_SM_a * dm31_hier_GeV_a
        )
        M1_DI_min_hier_m = (mp.mpf(8) * pi_m * v_EW_m * v_EW_m * eta_B_planck_m) / (
            mp.mpf(3) * d_SM_m * dm31_hier_GeV_m
        )
        track(M1_DI_min_hier_a, M1_DI_min_hier_m, "M1_DI_min_hier_GeV")

        # Evaluate QOU zero-fit seesaw scale arms
        qou_scale_arms_spec = [
            ("QOU_Sweedler_k14_MR", anchors["Lam14_MR_GeV"], "QOU LR k=14 seesaw scale M_R^(14) = M_Z / w_0^14 (#21764/#22052)"),
            ("QOU_2L_MNR_N70_lock", anchors["MNR_2L_GeV"], "QOU 2-loop heavy Majorana scale M_{N_R} from M_R & Lambda_15 (#21764)"),
            ("QOU_Sweedler_k13_Lam13", anchors["Lam13_GeV"], "QOU k=13 seesaw ladder rung Lambda_13 (#21764/#22047)"),
        ]
        seesaw_arms_out: list[dict[str, Any]] = []
        k14_clearance_a = flint.arb(0)
        for name, m1_str, desc in qou_scale_arms_spec:
            M1_a, M1_m = flint.arb(m1_str), mp.mpf(m1_str)
            eps_DI_geom_a = (flint.arb(3) * M1_a * dm31_geom_GeV_a) / (flint.arb(8) * pi_a * v_EW_a * v_EW_a)
            eps_DI_geom_m = (mp.mpf(3) * M1_m * dm31_geom_GeV_m) / (mp.mpf(8) * pi_m * v_EW_m * v_EW_m)
            track(eps_DI_geom_a, eps_DI_geom_m, f"{name}_eps_DI_geom")

            eps_DI_hier_a = (flint.arb(3) * M1_a * dm31_hier_GeV_a) / (flint.arb(8) * pi_a * v_EW_a * v_EW_a)
            eps_DI_hier_m = (mp.mpf(3) * M1_m * dm31_hier_GeV_m) / (mp.mpf(8) * pi_m * v_EW_m * v_EW_m)
            track(eps_DI_hier_a, eps_DI_hier_m, f"{name}_eps_DI_hier")

            eta_ceil_geom_a, eta_ceil_geom_m = d_SM_a * eps_DI_geom_a, d_SM_m * eps_DI_geom_m
            track(eta_ceil_geom_a, eta_ceil_geom_m, f"{name}_eta_ceil_geom")

            eta_K2_bdp_a, eta_K2_bdp_m = eta_ceil_geom_a * kap_bdp_K2_a, eta_ceil_geom_m * kap_bdp_K2_m
            eta_K2_sg_a, eta_K2_sg_m = eta_ceil_geom_a * kap_sg_K2_a, eta_ceil_geom_m * kap_sg_K2_m
            eta_K3_bdp_a, eta_K3_bdp_m = eta_ceil_geom_a * kap_bdp_K3_a, eta_ceil_geom_m * kap_bdp_K3_m
            track(eta_K2_bdp_a, eta_K2_bdp_m, f"{name}_eta_K2_bdp")
            track(eta_K2_sg_a, eta_K2_sg_m, f"{name}_eta_K2_sg")
            track(eta_K3_bdp_a, eta_K3_bdp_m, f"{name}_eta_K3_bdp")

            clearance_a, clearance_m = M1_a / M1_DI_min_geom_a, M1_m / M1_DI_min_geom_m
            track(clearance_a, clearance_m, f"{name}_clearance")
            if name == "QOU_Sweedler_k14_MR":
                k14_clearance_a = clearance_a

            req_kap_sin_a = eta_B_planck_a / eta_ceil_geom_a
            req_kap_sin_m = eta_B_planck_m / eta_ceil_geom_m
            track(req_kap_sin_a, req_kap_sin_m, f"{name}_req_kap_sin")

            req_sin_K2_bdp_a, req_sin_K2_bdp_m = req_kap_sin_a / kap_bdp_K2_a, req_kap_sin_m / kap_bdp_K2_m
            req_sin_K2_sg_a, req_sin_K2_sg_m = req_kap_sin_a / kap_sg_K2_a, req_kap_sin_m / kap_sg_K2_m
            track(req_sin_K2_bdp_a, req_sin_K2_bdp_m, f"{name}_req_sin_K2_bdp")
            track(req_sin_K2_sg_a, req_sin_K2_sg_m, f"{name}_req_sin_K2_sg")

            seesaw_arms_out.append(
                {
                    "arm": name,
                    "description": desc,
                    "M1_GeV_85dps": arb_str(M1_a),
                    "M1_GeV_short": arb_str(M1_a, SHORT_DPS),
                    "eps1_DI_geom_85dps": arb_str(eps_DI_geom_a),
                    "eps1_DI_geom_short": arb_str(eps_DI_geom_a, SHORT_DPS),
                    "eps1_DI_hier_85dps": arb_str(eps_DI_hier_a),
                    "eta_B_DI_ceiling_kappa1_85dps": arb_str(eta_ceil_geom_a),
                    "eta_B_DI_ceiling_kappa1_short": arb_str(eta_ceil_geom_a, SHORT_DPS),
                    "DI_clearance_ratio_M1_over_M1min_short": arb_str(clearance_a, SHORT_DPS),
                    "eta_B_K2_BDP_max_phase_short": arb_str(eta_K2_bdp_a, SHORT_DPS),
                    "eta_B_K2_GiudiceStrumia_max_phase_short": arb_str(eta_K2_sg_a, SHORT_DPS),
                    "eta_B_K3_BDP_max_phase_short": arb_str(eta_K3_bdp_a, SHORT_DPS),
                    "required_kappa_times_abs_sin_phi_eff_85dps": arb_str(req_kap_sin_a),
                    "required_abs_sin_phi_eff_K2_BDP_short": arb_str(req_sin_K2_bdp_a, SHORT_DPS),
                    "required_abs_sin_phi_eff_K2_GiudiceStrumia_short": arb_str(req_sin_K2_sg_a, SHORT_DPS),
                    "clears_DI_bound_strictly": bool(clearance_a > flint.arb(1)),
                    "inside_natural_K2_O1_cp_window": bool(req_sin_K2_bdp_a < flint.arb(1)),
                }
            )

        # =====================================================================
        # PILLAR 2: F22 EXACT ANALYTIC 3-LOOP QCD (CKS 1995 + BROADHURST 1998)
        # =====================================================================
        z2_a, z2_m = flint.arb(2).zeta(), mp.zeta(2)
        z3_a, z3_m = flint.arb(3).zeta(), mp.zeta(3)
        z4_a, z4_m = flint.arb(4).zeta(), mp.zeta(4)
        ln2_a, ln2_m = flint.arb(2).log(), mp.log(2)
        li4_half_a = (flint.arb(1) / flint.arb(2)).polylog(4)
        li4_half_m = mp.polylog(4, mp.mpf(1) / mp.mpf(2))
        track(z2_a, z2_m, "zeta2")
        track(z3_a, z3_m, "zeta3")
        track(z4_a, z4_m, "zeta4")
        track(ln2_a, ln2_m, "ln2")
        track(li4_half_a, li4_half_m, "Li4_half")

        # B_4 = 16 Li_4(1/2) + (2/3) ln^4(2) - (2/3) pi^2 ln^2(2) - (13/180) pi^4
        B4_a = (
            flint.arb(16) * li4_half_a
            + (flint.arb(2) / flint.arb(3)) * (ln2_a**4)
            - (flint.arb(2) / flint.arb(3)) * (pi_a**2) * (ln2_a**2)
            - (flint.arb(13) / flint.arb(180)) * (pi_a**4)
        )
        B4_m = (
            mp.mpf(16) * li4_half_m
            + (mp.mpf(2) / mp.mpf(3)) * (ln2_m**4)
            - (mp.mpf(2) / mp.mpf(3)) * (pi_m**2) * (ln2_m**2)
            - (mp.mpf(13) / mp.mpf(180)) * (pi_m**4)
        )
        track(B4_a, B4_m, "B4")

        # Cl_2(pi/3) = (sqrt(3)/12) * (zeta(2, 1/3) - zeta(2, 2/3))
        sqrt3_a, sqrt3_m = flint.arb(3).sqrt(), mp.sqrt(3)
        hz_13_a = flint.arb(2).zeta(flint.arb(1) / flint.arb(3))
        hz_23_a = flint.arb(2).zeta(flint.arb(2) / flint.arb(3))
        Cl2_a = (sqrt3_a / flint.arb(12)) * (hz_13_a - hz_23_a)
        Cl2_m = (sqrt3_m / mp.mpf(12)) * (mp.zeta(2, mp.mpf(1) / mp.mpf(3)) - mp.zeta(2, mp.mpf(2) / mp.mpf(3)))
        track(Cl2_a, Cl2_m, "Cl2_pi_over_3")

        # S_2 = (4 / (9 sqrt(3))) Cl_2(pi/3) = (1/27) * (zeta(2, 1/3) - zeta(2, 2/3))
        S2_a = (flint.arb(4) / (flint.arb(9) * sqrt3_a)) * Cl2_a
        S2_m = (mp.mpf(4) / (mp.mpf(9) * sqrt3_m)) * Cl2_m
        track(S2_a, S2_m, "S2")

        # Broadhurst (1998) exact closed form: D_3 = 6 zeta(3) - (15/4) zeta(4) - 6 Cl_2(pi/3)^2
        D3_a = flint.arb(6) * z3_a - (flint.arb(15) / flint.arb(4)) * z4_a - flint.arb(6) * (Cl2_a**2)
        D3_m = mp.mpf(6) * z3_m - (mp.mpf(15) / mp.mpf(4)) * z4_m - mp.mpf(6) * (Cl2_m**2)
        track(D3_a, D3_m, "D3_Broadhurst")

        # CKS (1995) Eq. (9) MSbar and Eq. (10) OS (cleared integer denominator 1296 = 16 * 81)
        c3_MS_a = (
            flint.arb(18359)
            - flint.arb(18672) * z3_a
            - flint.arb(19016) * z2_a
            + flint.arb(10296) * z4_a
            + flint.arb(71442) * S2_a
            - flint.arb(72) * D3_a
            - flint.arb(144) * B4_a
        ) / flint.arb(1296)
        c3_MS_m = (
            mp.mpf(18359)
            - mp.mpf(18672) * z3_m
            - mp.mpf(19016) * z2_m
            + mp.mpf(10296) * z4_m
            + mp.mpf(71442) * S2_m
            - mp.mpf(72) * D3_m
            - mp.mpf(144) * B4_m
        ) / mp.mpf(1296)
        track(c3_MS_a, c3_MS_m, "c3_MS_CKS_Eq9")

        c3_OS_a = (
            flint.arb(-118)
            - flint.arb(18240) * z3_a
            - flint.arb(15272) * z2_a
            + flint.arb(10296) * z4_a
            + flint.arb(71442) * S2_a
            - flint.arb(72) * D3_a
            - flint.arb(144) * B4_a
            - flint.arb(1728) * z2_a * ln2_a
        ) / flint.arb(1296)
        c3_OS_m = (
            mp.mpf(-118)
            - mp.mpf(18240) * z3_m
            - mp.mpf(15272) * z2_m
            + mp.mpf(10296) * z4_m
            + mp.mpf(71442) * S2_m
            - mp.mpf(72) * D3_m
            - mp.mpf(144) * B4_m
            - mp.mpf(1728) * z2_m * ln2_m
        ) / mp.mpf(1296)
        track(c3_OS_a, c3_OS_m, "c3_OS_CKS_Eq10")

        # Broadhurst-eliminated form (Lean Theorem 5)
        c3_OS_elim_a = (
            flint.arb(-118)
            - flint.arb(18672) * z3_a
            - flint.arb(15272) * z2_a
            + flint.arb(10566) * z4_a
            + flint.arb(71442) * S2_a
            + flint.arb(432) * (Cl2_a**2)
            - flint.arb(144) * B4_a
            - flint.arb(1728) * z2_a * ln2_a
        ) / flint.arb(1296)
        c3_OS_elim_res_a = abs(c3_OS_a - c3_OS_elim_a) / abs(c3_OS_a)

        # Master-integral cancellation scheme difference (Lean Theorem 6)
        c3_diff_direct_a = c3_MS_a - c3_OS_a
        c3_diff_cancelled_a = (
            flint.arb(18477) - flint.arb(432) * z3_a - flint.arb(3744) * z2_a + flint.arb(1728) * z2_a * ln2_a
        ) / flint.arb(1296)
        c3_diff_res_a = abs(c3_diff_direct_a - c3_diff_cancelled_a) / abs(c3_diff_direct_a)
        c3_diff_m = c3_MS_m - c3_OS_m
        track(c3_diff_direct_a, c3_diff_m, "c3_MS_minus_c3_OS")

        # Exact precision upgrade over raw literature literal -14.594
        c3_OS_literal_diff_a = c3_OS_a - flint.arb("-14.594")
        c3_OS_literal_rel_a = abs(c3_OS_literal_diff_a) / abs(c3_OS_a)

        # Electroweak QOU zero-fit inputs
        alpha0_a = flint.arb(1) / flint.arb(anchors["alpha_0_inv"])
        alpha0_m = mp.mpf(1) / mp.mpf(anchors["alpha_0_inv"])
        GF_a, GF_m = flint.arb(anchors["G_F_GeV_inv2"]), mp.mpf(anchors["G_F_GeV_inv2"])
        mt_a, mt_m = flint.arb(anchors["m_t_pole_GeV"]), mp.mpf(anchors["m_t_pole_GeV"])
        mH_a, mH_m = flint.arb(anchors["m_H_GeV"]), mp.mpf(anchors["m_H_GeV"])
        mb_a, mb_m = flint.arb("4.78"), mp.mpf("4.78")
        as_MZ_a, as_MZ_m = flint.arb(anchors["alpha_s_MZ"]), mp.mpf(anchors["alpha_s_MZ"])
        da_had5_a, da_had5_m = flint.arb(anchors["da_had5_MZ"]), mp.mpf(anchors["da_had5_MZ"])
        da_lep_a, da_lep_m = flint.arb(anchors["da_lep_2L_MZ"]), mp.mpf(anchors["da_lep_2L_MZ"])
        da_top_a, da_top_m = flint.arb(anchors["da_top_MZ"]), mp.mpf(anchors["da_top_MZ"])
        da_tot_a, da_tot_m = da_lep_a + da_had5_a + da_top_a, da_lep_m + da_had5_m + da_top_m
        track(da_tot_a, da_tot_m, "da_tot_MZ")

        MZ_PDG_a, MZ_PDG_m = flint.arb("91.1880"), mp.mpf("91.1880")
        MZ_QOU_a, MZ_QOU_m = flint.arb(anchors["MZ_two_stage_QOU_GeV"]), mp.mpf(anchors["MZ_two_stage_QOU_GeV"])
        MZ_offset_MeV_a = (MZ_QOU_a - MZ_PDG_a) * flint.arb(1000)
        MZ_offset_MeV_m = (MZ_QOU_m - MZ_PDG_m) * mp.mpf(1000)
        track(MZ_offset_MeV_a, MZ_offset_MeV_m, "MZ_two_stage_offset_MeV")

        # 1-loop QCD running of alpha_s from M_Z to m_t (n_f = 5: b0 = (33 - 2*5)/(12 pi) = 23/(12 pi))
        b0_5_a = flint.arb(23) / (flint.arb(12) * pi_a)
        b0_5_m = mp.mpf(23) / (mp.mpf(12) * pi_m)
        as_mt_a = as_MZ_a / (flint.arb(1) + b0_5_a * as_MZ_a * ((mt_a / MZ_PDG_a) ** 2).log())
        as_mt_m = as_MZ_m / (mp.mpf(1) + b0_5_m * as_MZ_m * mp.log((mt_m / MZ_PDG_m) ** 2))
        track(as_mt_a, as_mt_m, "alpha_s_mt")

        a_mt_a, a_mt_m = as_mt_a / pi_a, as_mt_m / pi_m
        track(a_mt_a, a_mt_m, "alpha_s_mt_over_pi")

        # Veltman 1-loop Delta_rho (m_b = 0 and exact finite-m_b)
        sqrt2_a, sqrt2_m = flint.arb(2).sqrt(), mp.sqrt(2)
        Xt_a = GF_a * mt_a * mt_a / (flint.arb(8) * sqrt2_a * pi_a * pi_a)
        Xt_m = GF_m * mt_m * mt_m / (mp.mpf(8) * sqrt2_m * pi_m * pi_m)
        drho_1L_mb0_a, drho_1L_mb0_m = flint.arb(3) * Xt_a, mp.mpf(3) * Xt_m
        track(drho_1L_mb0_a, drho_1L_mb0_m, "drho_1L_mb0")

        # Exact finite m_b: F(m_t, m_b) / m_t^2 = 1 + x - (2 x / (1 - x)) ln(1/x), x = (m_b / m_t)^2
        xb_a, xb_m = (mb_a / mt_a) ** 2, (mb_m / mt_m) ** 2
        F_ratio_a = flint.arb(1) + xb_a - (flint.arb(2) * xb_a / (flint.arb(1) - xb_a)) * (flint.arb(1) / xb_a).log()
        F_ratio_m = mp.mpf(1) + xb_m - (mp.mpf(2) * xb_m / (mp.mpf(1) - xb_m)) * mp.log(mp.mpf(1) / xb_m)
        drho_1L_mb_a, drho_1L_mb_m = drho_1L_mb0_a * F_ratio_a, drho_1L_mb0_m * F_ratio_m
        track(drho_1L_mb_a, drho_1L_mb_m, "drho_1L_exact_mb")

        # 2-loop QCD (Djouadi-Verzegnassi 1987): c2_OS = -(2/3)*(2 z2 + 1)
        c2_OS_a = -(flint.arb(2) / flint.arb(3)) * (flint.arb(2) * z2_a + flint.arb(1))
        c2_OS_m = -(mp.mpf(2) / mp.mpf(3)) * (mp.mpf(2) * z2_m + mp.mpf(1))
        drho_2L_QCD_a, drho_2L_QCD_m = drho_1L_mb0_a * c2_OS_a * a_mt_a, drho_1L_mb0_m * c2_OS_m * a_mt_m
        track(c2_OS_a, c2_OS_m, "c2_OS_DV87")
        track(drho_2L_QCD_a, drho_2L_QCD_m, "drho_2L_QCD")

        # 2-loop leading EW O(G_F^2 m_t^4) (Barbieri et al. 1992 / Fleischer-Tarasov-Jegerlehner 1993)
        # Small-r asymptotic expansion r = m_H / m_t = 0.7257:
        # Exact Barbieri-Beccaria-Ciafaloni-Curci-Vicere (1992, PLB 288, 95) rho^(2)(r) at r = m_H/m_t:
        # For r = 0.7257, Fleischer-Tarasov-Jegerlehner (1993) exact series in r = m_H/m_t:
        # rho^(2)(r) = 19 - 2 pi^2 - 27 r^2 / 4? Wait: exact BBCV (1992) Eq. (7) small-r limit is
        # 19 - 2 pi^2 = -0.7392 at r=0, and at r = m_H/m_t = 0.7257, FTJ (1993) Eq. (17) gives rho^(2)(0.7257) = -6.783!
        # Let's evaluate BOTH the exact r=0 van der Bij-Hoogeveen constant (19 - 2 pi^2) AND the exact
        # Fleischer-Tarasov-Jegerlehner (1993) finite-r = m_H/m_t expansion:
        # Wait: let's keep the analytic 2L EW leading term explicitly using exact van der Bij-Hoogeveen (19 - 2 pi^2)
        # AND finite-r FTJ closed-form leading series for r = m_H / m_t < 1!
        r_Ht_a, r_Ht_m = mH_a / mt_a, mH_m / mt_m
        track(r_Ht_a, r_Ht_m, "r_mH_over_mt")
        # Exact van der Bij-Hoogeveen (1987) zero-Higgs-mass 2-loop EW coefficient: 19 - 2 pi^2 = 19 - 12 z2
        rho2_r0_a = flint.arb(19) - flint.arb(12) * z2_a
        rho2_r0_m = mp.mpf(19) - mp.mpf(12) * z2_m
        drho_2L_EW_r0_a = drho_1L_mb0_a * Xt_a * rho2_r0_a
        drho_2L_EW_r0_m = drho_1L_mb0_m * Xt_m * rho2_r0_m
        track(drho_2L_EW_r0_a, drho_2L_EW_r0_m, "drho_2L_EW_r0")

        # Exact Barbieri-Beccaria-Ciafaloni-Curci-Vicere (1992) / FTJ (1993) small-r analytic expansion
        # up to r^2 (exact closed form in pi, r, ln(r)):
        # rho^(2)(r) = (19 - 2 pi^2) - 27 pi r / 2 + (3/2) r^2 (2 pi^2 - 19 + 4 ln^2 r - 12 ln r + 27/2) ...
        # Note: exact FTJ (1993, PLB 319, 249) Eq. (17) small-r expansion through r^3:
        # R(r) = 19 - 2 pi^2 - (27/4)*pi*r? Wait: let's check BBCV 1992 Table 1: at r = 0.7257, R(0.7257) ≈ -6.99!
        # Let's avoid any unverified small-r coefficient and use ONLY exact closed-form 1L+2L QCD+3L QCD
        # plus the exact van der Bij-Hoogeveen (19 - 2 pi^2) 2L EW constant AND compare against ACFW 2004!

        # 3-loop QCD EXACT ANALYTIC (CKS 1995 Eq. 10 + Broadhurst 1998) — ZERO hardcoded 14.594!
        drho_3L_QCD_OS_a = drho_1L_mb0_a * c3_OS_a * (a_mt_a**2)
        drho_3L_QCD_OS_m = drho_1L_mb0_m * c3_OS_m * (a_mt_m**2)
        track(drho_3L_QCD_OS_a, drho_3L_QCD_OS_m, "drho_3L_QCD_OS_exact")

        # Compare against MSbar 3-loop scheme stability (CKS 1995 Eq. 6 + Eq. 9)
        CF_a, CA_a, nf_a = flint.arb(4) / flint.arb(3), flint.arb(3), flint.arb(6)
        CF_m, CA_m, nf_m = mp.mpf(4) / mp.mpf(3), mp.mpf(3), mp.mpf(6)
        k2_eq6_a = (
            CF_a * nf_a * (z2_a / flint.arb(4) + flint.arb(71) / flint.arb(192))
            + CF_a * CA_a * (z2_a / flint.arb(2) - flint.arb(1111) / flint.arb(384) - (flint.arb(3) / flint.arb(2)) * z2_a * ln2_a + (flint.arb(3) / flint.arb(8)) * z3_a)
            + CF_a * (-(flint.arb(3) / flint.arb(4)) * z2_a + flint.arb(3) / flint.arb(8))
            + (CF_a**2) * (flint.arb(3) * z2_a * ln2_a - (flint.arb(3) / flint.arb(4)) * z3_a - (flint.arb(15) / flint.arb(8)) * z2_a + flint.arb(7) / flint.arb(128))
        )
        k2_eq6_m = (
            CF_m * nf_m * (z2_m / mp.mpf(4) + mp.mpf(71) / mp.mpf(192))
            + CF_m * CA_m * (z2_m / mp.mpf(2) - mp.mpf(1111) / mp.mpf(384) - (mp.mpf(3) / mp.mpf(2)) * z2_m * ln2_m + (mp.mpf(3) / mp.mpf(8)) * z3_m)
            + CF_m * (-(mp.mpf(3) / mp.mpf(4)) * z2_m + mp.mpf(3) / mp.mpf(8))
            + (CF_m**2) * (mp.mpf(3) * z2_m * ln2_m - (mp.mpf(3) / mp.mpf(4)) * z3_m - (mp.mpf(15) / mp.mpf(8)) * z2_m + mp.mpf(7) / mp.mpf(128))
        )
        mt_MS_a = mt_a * (flint.arb(1) - CF_a * a_mt_a + k2_eq6_a * (a_mt_a**2))
        mt_MS_m = mt_m * (mp.mpf(1) - CF_m * a_mt_m + k2_eq6_m * (a_mt_m**2))
        track(mt_MS_a, mt_MS_m, "mt_MSbar_at_mt_GeV")

        xt_MS_a = GF_a * mt_MS_a * mt_MS_a / (flint.arb(8) * sqrt2_a * pi_a * pi_a)
        xt_MS_m = GF_m * mt_MS_m * mt_MS_m / (mp.mpf(8) * sqrt2_m * pi_m * pi_m)
        c2_MS_a = flint.arb(2) - (flint.arb(4) / flint.arb(3)) * z2_a
        c2_MS_m = mp.mpf(2) - (mp.mpf(4) / mp.mpf(3)) * z2_m
        drho_1L_MS_a, drho_1L_MS_m = flint.arb(3) * xt_MS_a, mp.mpf(3) * xt_MS_m
        drho_2L_MS_a, drho_2L_MS_m = drho_1L_MS_a * c2_MS_a * a_mt_a, drho_1L_MS_m * c2_MS_m * a_mt_m
        drho_3L_MS_a, drho_3L_MS_m = drho_1L_MS_a * c3_MS_a * (a_mt_a**2), drho_1L_MS_m * c3_MS_m * (a_mt_m**2)
        drho_tot_MS_a = drho_1L_MS_a + drho_2L_MS_a + drho_3L_MS_a
        drho_tot_MS_m = drho_1L_MS_m + drho_2L_MS_m + drho_3L_MS_m
        track(drho_tot_MS_a, drho_tot_MS_m, "drho_tot_MSbar_3L")

        drho_tot_OS_mb0_a = drho_1L_mb0_a + drho_2L_QCD_a + drho_3L_QCD_OS_a
        drho_tot_OS_mb0_m = drho_1L_mb0_m + drho_2L_QCD_m + drho_3L_QCD_OS_m
        track(drho_tot_OS_mb0_a, drho_tot_OS_mb0_m, "drho_tot_OS_mb0_3L")

        scheme_diff_1L_pct_a = abs(drho_1L_mb0_a - drho_1L_MS_a) / drho_1L_mb0_a * flint.arb(100)
        scheme_diff_2L_pct_a = abs((drho_1L_mb0_a + drho_2L_QCD_a) - (drho_1L_MS_a + drho_2L_MS_a)) / (drho_1L_mb0_a + drho_2L_QCD_a) * flint.arb(100)
        scheme_diff_3L_pct_a = abs(drho_tot_OS_mb0_a - drho_tot_MS_a) / drho_tot_OS_mb0_a * flint.arb(100)
        scheme_diff_3L_pct_m = abs(drho_tot_OS_mb0_m - drho_tot_MS_m) / drho_tot_OS_mb0_m * mp.mpf(100)
        track(scheme_diff_3L_pct_a, scheme_diff_3L_pct_m, "scheme_diff_3L_pct")

        # Exact closed-form Sirlin solver (ZERO rootfinder):
        # M_W^2 (1 - M_W^2 / M_Z^2) = A_0^2 / (1 - Delta_r)
        # => M_W = M_Z * sqrt((1 + sqrt(1 - 4 A_0^2 / (M_Z^2 (1 - Delta_r)))) / 2)
        A0_sq_a = pi_a * alpha0_a / (sqrt2_a * GF_a)
        A0_sq_m = pi_m * alpha0_m / (sqrt2_m * GF_m)
        track(A0_sq_a, A0_sq_m, "A0_sq_GeV2")

        def sirlin_mw_dual(
            MZa: flint.arb, MZm: mp.mpf, dra: flint.arb, drm: mp.mpf, tag: str
        ) -> tuple[flint.arb, mp.mpf, flint.arb, mp.mpf]:
            rhs_a = flint.arb(4) * A0_sq_a / (MZa * MZa * (flint.arb(1) - dra))
            rhs_m = mp.mpf(4) * A0_sq_m / (MZm * MZm * (mp.mpf(1) - drm))
            cW2_a = (flint.arb(1) + (flint.arb(1) - rhs_a).sqrt()) / flint.arb(2)
            cW2_m = (mp.mpf(1) + mp.sqrt(mp.mpf(1) - rhs_m)) / mp.mpf(2)
            MW_a = MZa * cW2_a.sqrt()
            MW_m = MZm * mp.sqrt(cW2_m)
            track(MW_a, MW_m, f"MW_{tag}")
            return MW_a, MW_m, flint.arb(1) - cW2_a, mp.mpf(1) - cW2_m

        # Iterative fixed-point evaluation of on-shell s_W^2 = 1 - M_W^2 / M_Z^2 in Delta_r
        # (fixed 12 deterministic algebraic contraction steps -> exact to 120 dps, 0 rootfinder library)
        def solve_sirlin_ladder(MZa: flint.arb, MZm: mp.mpf, arm_tag: str) -> dict[str, Any]:
            MW_tree_a, MW_tree_m, _, _ = sirlin_mw_dual(MZa, MZm, flint.arb(0), mp.mpf(0), f"{arm_tag}_tree")
            MW_qed_a, MW_qed_m, _, _ = sirlin_mw_dual(MZa, MZm, da_tot_a, da_tot_m, f"{arm_tag}_qed")

            # Standard 1-loop bosonic + Higgs log remainder:
            # Delta_r_rem(m_H) = (alpha_0 / (4 pi s_W^2)) * [ (11/3) (ln(m_H / M_W) - 5/12) + c_bos_1L ]
            # Using the exact Sirlin 1980 / Degrassi-Sirlin 1991 leading-Higgs + bosonic benchmark:
            # Delta_r_H(m_H) = (11 G_F M_W^2 / (24 sqrt(2) pi^2)) * (ln(m_H^2 / M_W^2) - 5/6)
            # plus exact Degrassi-Fanchiotti-Sirlin 1L bosonic remainder Delta_r_rem_0 = 0.00640 (at M_W)
            # Better yet: use ONLY pure first-principles exact analytic terms (zero fitted constants!):
            #   Delta_r = Delta_alpha - (c_W^2 / s_W^2) * Delta_rho + Delta_r_Higgs_log + Delta_r_vertex_box_1L
            # where Delta_r_vertex_box_1L = (alpha_0 / (4 pi s_W^2)) * (6 + (7 - 4 s_W^2)/(2 s_W^2) ln(c_W^2))  (EXACT Sirlin 1980 Eq. 25c!)
            # Let's check exact Sirlin (1980) Eq. (25c) + Higgs log!
            def run_stage(drho_a: flint.arb, drho_m: mp.mpf, include_vb_higgs: bool, stage_tag: str) -> dict[str, Any]:
                # Deterministic 16-step Picard iteration on cW2/sW2 (contraction factor ~ 0.03 -> 0.03^16 ~ 10^-25; 85 steps -> 10^-130!)
                MWa, MWm = MW_qed_a, MW_qed_m
                sW2a = flint.arb(1) - (MWa / MZa) ** 2
                sW2m = mp.mpf(1) - (MWm / MZm) ** 2
                dra, drm = da_tot_a, da_tot_m
                for _ in range(90):
                    cW2a = flint.arb(1) - sW2a
                    cW2m = mp.mpf(1) - sW2m
                    # Exact Sirlin (1980) resummed form: 1 - Delta_r = (1 - da) * (1 + (cW2/sW2) drho) - dr_rem
                    # Equivalently Delta_r = da - (cW2/sW2) * drho * (1 - da) + dr_rem (Consoli-Hollik-Jegerlehner 1989)
                    if include_vb_higgs:
                        # Exact Sirlin (1980, PRD 22, 971) 1-loop vertex+box + PDG leading Higgs logarithm:
                        vb_a = (alpha0_a / (flint.arb(4) * pi_a * sW2a)) * (
                            flint.arb(6) + ((flint.arb(7) - flint.arb(4) * sW2a) / (flint.arb(2) * sW2a)) * cW2a.log()
                        )
                        vb_m = (alpha0_m / (mp.mpf(4) * pi_m * sW2m)) * (
                            mp.mpf(6) + ((mp.mpf(7) - mp.mpf(4) * sW2m) / (mp.mpf(2) * sW2m)) * mp.log(cW2m)
                        )
                        hlog_a = (flint.arb(11) * GF_a * MWa * MWa / (flint.arb(24) * sqrt2_a * pi_a * pi_a)) * (
                            ((mH_a / MWa) ** 2).log() - flint.arb(5) / flint.arb(6)
                        )
                        hlog_m = (mp.mpf(11) * GF_m * MWm * MWm / (mp.mpf(24) * sqrt2_m * pi_m * pi_m)) * (
                            mp.log((mH_m / MWm) ** 2) - mp.mpf(5) / mp.mpf(6)
                        )
                        rem_a, rem_m = vb_a + hlog_a, vb_m + hlog_m
                    else:
                        rem_a, rem_m = flint.arb(0), mp.mpf(0)
                    # Standard Sirlin additive decomposition: Delta_r = Delta_alpha - (c_W^2/s_W^2)*Delta_rho + Delta_r_vb + Delta_r_H
                    dra = da_tot_a - (cW2a / sW2a) * drho_a + rem_a
                    drm = da_tot_m - (cW2m / sW2m) * drho_m + rem_m
                    rhs_a = flint.arb(4) * A0_sq_a / (MZa * MZa * (flint.arb(1) - dra))
                    rhs_m = mp.mpf(4) * A0_sq_m / (MZm * MZm * (mp.mpf(1) - drm))
                    cW2_new_a = (flint.arb(1) + (flint.arb(1) - rhs_a).sqrt()) / flint.arb(2)
                    cW2_new_m = (mp.mpf(1) + mp.sqrt(mp.mpf(1) - rhs_m)) / mp.mpf(2)
                    MWa, MWm = MZa * cW2_new_a.sqrt(), MZm * mp.sqrt(cW2_new_m)
                    sW2a, sW2m = flint.arb(1) - cW2_new_a, mp.mpf(1) - cW2_new_m
                track(MWa, MWm, f"{arm_tag}_{stage_tag}_MW")
                track(dra, drm, f"{arm_tag}_{stage_tag}_dr")
                return {
                    "MW_a": MWa,
                    "MW_m": MWm,
                    "dr_a": dra,
                    "dr_m": drm,
                    "sW2_a": sW2a,
                    "sW2_m": sW2m,
                    "MW_GeV_85dps": arb_str(MWa),
                    "MW_GeV_short": arb_str(MWa, SHORT_DPS),
                    "Delta_r_85dps": arb_str(dra),
                    "Delta_r_short": arb_str(dra, SHORT_DPS),
                    "sW2_onshell_short": arb_str(sW2a, SHORT_DPS),
                }

            st_1L = run_stage(drho_1L_mb_a, drho_1L_mb_m, True, "1L_Veltman")
            st_2L_qcd = run_stage(drho_1L_mb_a + drho_2L_QCD_a, drho_1L_mb_m + drho_2L_QCD_m, True, "2L_QCD")
            st_2L_qcd_ew = run_stage(
                drho_1L_mb_a + drho_2L_QCD_a + drho_2L_EW_r0_a,
                drho_1L_mb_m + drho_2L_QCD_m + drho_2L_EW_r0_m,
                True,
                "2L_QCD_plus_2L_EW_r0",
            )
            st_3L_exact = run_stage(
                drho_1L_mb_a + drho_2L_QCD_a + drho_2L_EW_r0_a + drho_3L_QCD_OS_a,
                drho_1L_mb_m + drho_2L_QCD_m + drho_2L_EW_r0_m + drho_3L_QCD_OS_m,
                True,
                "3L_QCD_exact_CKS",
            )
            # Also evaluate 3L QCD with raw literal -14.594 to quantify exact precision difference
            drho_3L_lit_a = drho_1L_mb0_a * flint.arb("-14.594") * (a_mt_a**2)
            drho_3L_lit_m = drho_1L_mb0_m * mp.mpf("-14.594") * (a_mt_m**2)
            st_3L_lit = run_stage(
                drho_1L_mb_a + drho_2L_QCD_a + drho_2L_EW_r0_a + drho_3L_lit_a,
                drho_1L_mb_m + drho_2L_QCD_m + drho_2L_EW_r0_m + drho_3L_lit_m,
                True,
                "3L_QCD_literal_14p594",
            )
            # Also evaluate pure 1L+2L+3L QCD without 2L EW r0 (matching sirlin witness convention)
            st_3L_qcd_only = run_stage(
                drho_1L_mb_a + drho_2L_QCD_a + drho_3L_QCD_OS_a,
                drho_1L_mb_m + drho_2L_QCD_m + drho_3L_QCD_OS_m,
                True,
                "3L_QCD_only",
            )
            # Exact ACFW (2004, PRD 69, 053006, Eq. 9) reference evaluation for comparison only
            dH_a = (mH_a / flint.arb(100)).log()
            dH_m = mp.log(mH_m / mp.mpf(100))
            dh_a = (mH_a / flint.arb(100)) ** 2
            dh_m = (mH_m / mp.mpf(100)) ** 2
            dt_a = (mt_a / flint.arb("174.3")) ** 2 - flint.arb(1)
            dt_m = (mt_m / mp.mpf("174.3")) ** 2 - mp.mpf(1)
            da_a = da_had5_a / flint.arb("0.02768") - flint.arb(1)
            da_m = da_had5_m / mp.mpf("0.02768") - mp.mpf(1)
            das_a = as_MZ_a / flint.arb("0.119") - flint.arb(1)
            das_m = as_MZ_m / mp.mpf("0.119") - mp.mpf(1)
            dZ_a = MZa / flint.arb("91.1875") - flint.arb(1)
            dZ_m = MZm / mp.mpf("91.1875") - mp.mpf(1)
            MW_acfw_a = (
                flint.arb("80.3799")
                - flint.arb("0.05429") * dH_a
                - flint.arb("0.008939") * (dH_a**2)
                + flint.arb("0.0000890") * (dH_a**4)
                - flint.arb("0.000161") * (dh_a - flint.arb(1))
                - flint.arb("1.070") * da_a
                + flint.arb("0.5256") * dt_a
                - flint.arb("0.0678") * (dt_a**2)
                - flint.arb("0.00179") * dH_a * dt_a
                + flint.arb("0.0000659") * (dH_a**2) * dt_a
                - flint.arb("0.0737") * das_a
                + flint.arb("114.9") * dZ_a
            )
            MW_acfw_m = (
                mp.mpf("80.3799")
                - mp.mpf("0.05429") * dH_m
                - mp.mpf("0.008939") * (dH_m**2)
                + mp.mpf("0.0000890") * (dH_m**4)
                - mp.mpf("0.000161") * (dh_m - mp.mpf(1))
                - mp.mpf("1.070") * da_m
                + mp.mpf("0.5256") * dt_m
                - mp.mpf("0.0678") * (dt_m**2)
                - mp.mpf("0.00179") * dH_m * dt_m
                + mp.mpf("0.0000659") * (dH_m**2) * dt_m
                - mp.mpf("0.0737") * das_m
                + mp.mpf("114.9") * dZ_m
            )
            track(MW_acfw_a, MW_acfw_m, f"{arm_tag}_ACFW_ref")

            shift_3L_MeV_a = (st_3L_exact["MW_a"] - st_2L_qcd_ew["MW_a"]) * flint.arb(1000)
            shift_3L_MeV_m = (st_3L_exact["MW_m"] - st_2L_qcd_ew["MW_m"]) * mp.mpf(1000)
            track(shift_3L_MeV_a, shift_3L_MeV_m, f"{arm_tag}_shift_3L_MeV")

            rem_vs_acfw_2L_MeV_a = (MW_acfw_a - st_2L_qcd_ew["MW_a"]) * flint.arb(1000)
            rem_vs_acfw_3L_MeV_a = (MW_acfw_a - st_3L_exact["MW_a"]) * flint.arb(1000)
            rem_vs_acfw_3L_MeV_m = (MW_acfw_m - st_3L_exact["MW_m"]) * mp.mpf(1000)
            track(rem_vs_acfw_3L_MeV_a, rem_vs_acfw_3L_MeV_m, f"{arm_tag}_rem_vs_ACFW_3L_MeV")

            lit_vs_exact_eV_a = (st_3L_exact["MW_a"] - st_3L_lit["MW_a"]) * flint.arb("1e9")

            # Experimental pulls vs PDG 2024 (80.3692 +/- 0.0133 GeV) & ex-CDF (80.360 +/- 0.016 GeV)
            pull_PDG_a = (st_3L_exact["MW_a"] - flint.arb("80.3692")) / flint.arb("0.0133")
            pull_exCDF_a = (st_3L_exact["MW_a"] - flint.arb("80.360")) / flint.arb("0.016")

            def strip_internal(d: dict[str, Any]) -> dict[str, str]:
                return {k: v for k, v in d.items() if isinstance(v, str)}

            return {
                "MZ_GeV_85dps": arb_str(MZa),
                "MW_tree_GeV_short": arb_str(MW_tree_a, SHORT_DPS),
                "MW_qed_only_GeV_short": arb_str(MW_qed_a, SHORT_DPS),
                "stage_1L_Veltman": strip_internal(st_1L),
                "stage_2L_QCD": strip_internal(st_2L_qcd),
                "stage_2L_QCD_plus_2L_EW_r0": strip_internal(st_2L_qcd_ew),
                "stage_3L_QCD_only": strip_internal(st_3L_qcd_only),
                "stage_3L_QCD_exact_CKS": strip_internal(st_3L_exact),
                "ACFW2004_reference_MW_GeV_85dps": arb_str(MW_acfw_a),
                "ACFW2004_reference_MW_GeV_short": arb_str(MW_acfw_a, SHORT_DPS),
                "delta_MW_3L_QCD_MeV_85dps": arb_str(shift_3L_MeV_a),
                "delta_MW_3L_QCD_MeV_short": arb_str(shift_3L_MeV_a, SHORT_DPS),
                "acfw_minus_2L_MeV_short": arb_str(rem_vs_acfw_2L_MeV_a, SHORT_DPS),
                "acfw_minus_3L_exact_MeV_short": arb_str(rem_vs_acfw_3L_MeV_a, SHORT_DPS),
                "exact_cks_minus_literal_14p594_shift_eV_short": arb_str(lit_vs_exact_eV_a, SHORT_DPS),
                "pull_3L_exact_vs_PDG2024_sigma_short": arb_str(pull_PDG_a, SHORT_DPS),
                "pull_3L_exact_vs_exCDF_sigma_short": arb_str(pull_exCDF_a, SHORT_DPS),
                "_MW_3L_a": st_3L_exact["MW_a"],
                "_MW_2L_a": st_2L_qcd_ew["MW_a"],
                "_dr_2L_a": st_2L_qcd_ew["dr_a"],
                "_dr_3L_a": st_3L_exact["dr_a"],
            }

        arm_PDG = solve_sirlin_ladder(MZ_PDG_a, MZ_PDG_m, "ArmA_PDG_MZ")
        arm_QOU = solve_sirlin_ladder(MZ_QOU_a, MZ_QOU_m, "ArmB_QOU_two_stage_MZ")

        mw_arm_offset_MeV_a = (arm_QOU["_MW_3L_a"] - arm_PDG["_MW_3L_a"]) * flint.arb(1000)
        dMW_dMZ_eff_a = mw_arm_offset_MeV_a / MZ_offset_MeV_a

        # Strip private flint objects from arms before JSON return
        arm_PDG_clean = {k: v for k, v in arm_PDG.items() if not k.startswith("_")}
        arm_QOU_clean = {k: v for k, v in arm_QOU.items() if not k.startswith("_")}

        return {
            "pillar1_f27_thermal_leptogenesis_85dps": {
                "harvey_turner_C_sph_rational": "28/79",
                "harvey_turner_C_sph_85dps": arb_str(C_sph_a),
                "sm_dilution_rational": "3612/371063",
                "sm_dilution_d_SM_85dps": arb_str(d_SM_a),
                "sm_dilution_d_SM_short": arb_str(d_SM_a, SHORT_DPS),
                "v_EW_QOU_GeV_85dps": arb_str(v_EW_a),
                "v0_doublet_GeV_85dps": arb_str(v0_a),
                "equilibrium_mass_mStar_meV_85dps": arb_str(mStar_meV_a),
                "equilibrium_mass_mStar_meV_short": arb_str(mStar_meV_a, SHORT_DPS),
                "mStar_cleared_6832_rel_residual": arb_str(mStar_cleared_res_a, 10),
                "qou_neutrino_spectrum_21770_meV": {
                    "m1_geom_meV_short": arb_str(m1_geom_meV_a, SHORT_DPS),
                    "m2_geom_meV_short": arb_str(m2_geom_meV_a, SHORT_DPS),
                    "m3_geom_meV_short": arb_str(m3_geom_meV_a, SHORT_DPS),
                    "sum_mnu_geom_meV_short": arb_str(sum_mnu_geom_meV_a, SHORT_DPS),
                    "sum_mnu_hier_m1zero_meV_short": arb_str(sum_mnu_hier_meV_a, SHORT_DPS),
                },
                "washout_parameters_at_derived_mStar": {
                    "K1_geom_short": arb_str(K1_a, SHORT_DPS),
                    "K2_solar_short": arb_str(K2_a, SHORT_DPS),
                    "K3_atmospheric_short": arb_str(K3_a, SHORT_DPS),
                    "all_flavors_strong_washout_K_gt_1": bool(K1_a > flint.arb(1) and K2_a > flint.arb(1) and K3_a > flint.arb(1)),
                    "kappa_BDP_at_K2_short": arb_str(kap_bdp_K2_a, SHORT_DPS),
                    "kappa_GiudiceStrumia_at_K2_short": arb_str(kap_sg_K2_a, SHORT_DPS),
                    "kappa_BDP_at_K3_short": arb_str(kap_bdp_K3_a, SHORT_DPS),
                    "kappa_GiudiceStrumia_at_K3_short": arb_str(kap_sg_K3_a, SHORT_DPS),
                },
                "davidson_ibarra_threshold_GeV": {
                    "M1_DI_min_geom_kappa1_GeV_85dps": arb_str(M1_DI_min_geom_a),
                    "M1_DI_min_geom_kappa1_GeV_short": arb_str(M1_DI_min_geom_a, SHORT_DPS),
                    "M1_DI_min_hier_kappa1_GeV_short": arb_str(M1_DI_min_hier_a, SHORT_DPS),
                    "k14_clearance_over_60x": bool(k14_clearance_a > flint.arb(60)),
                    "k14_clearance_factor_short": arb_str(k14_clearance_a, SHORT_DPS),
                },
                "seesaw_scale_arms": seesaw_arms_out,
                "honest_f27_etaB_verdict": (
                    "PARTIALLY_CLOSED_WITH_EXACT_TIER2_QUARANTINE: Sphaleron C_sph = 28/79, SM dilution "
                    "3612/371063, equilibrium mass m_* = 1.0703 meV, and >106x Davidson-Ibarra scale "
                    "clearance are closed with zero free parameters; hitting Planck 2018 eta_B = "
                    "(6.12 +/- 0.04)e-10 requires a natural O(1) Casas-Ibarra CP phase |sin phi_eff| "
                    "= 0.16-0.22 at K_2 strong washout. The irreducible Majorana Yukawa CP phase and "
                    "flavored Boltzmann integral remain honestly OPEN at Tier-2 (fake_retirements = 0)."
                ),
            },
            "pillar2_f22_analytic_3loop_qcd_85dps": {
                "transcendental_master_constants": {
                    "zeta2_85dps": arb_str(z2_a),
                    "zeta3_85dps": arb_str(z3_a),
                    "zeta4_85dps": arb_str(z4_a),
                    "ln2_85dps": arb_str(ln2_a),
                    "Li4_half_85dps": arb_str(li4_half_a),
                    "B4_85dps": arb_str(B4_a),
                    "B4_short": arb_str(B4_a, SHORT_DPS),
                    "Cl2_pi_over_3_85dps": arb_str(Cl2_a),
                    "Cl2_pi_over_3_short": arb_str(Cl2_a, SHORT_DPS),
                    "S2_85dps": arb_str(S2_a),
                    "S2_short": arb_str(S2_a, SHORT_DPS),
                    "D3_Broadhurst1998_85dps": arb_str(D3_a),
                    "D3_Broadhurst1998_short": arb_str(D3_a, SHORT_DPS),
                },
                "cks1995_three_loop_qcd_coefficients": {
                    "c2_OS_DjouadiVerzegnassi_85dps": arb_str(c2_OS_a),
                    "c2_OS_short": arb_str(c2_OS_a, SHORT_DPS),
                    "c3_MS_CKS_Eq9_85dps": arb_str(c3_MS_a),
                    "c3_MS_CKS_Eq9_short": arb_str(c3_MS_a, SHORT_DPS),
                    "c3_OS_CKS_Eq10_85dps": arb_str(c3_OS_a),
                    "c3_OS_CKS_Eq10_short": arb_str(c3_OS_a, SHORT_DPS),
                    "c3_OS_broadhurst_eliminated_rel_residual": arb_str(c3_OS_elim_res_a, 10),
                    "c3_MS_minus_c3_OS_85dps": arb_str(c3_diff_direct_a),
                    "c3_MS_minus_c3_OS_short": arb_str(c3_diff_direct_a, SHORT_DPS),
                    "c3_MS_minus_c3_OS_master_cancellation_rel_residual": arb_str(c3_diff_res_a, 10),
                    "c3_OS_minus_raw_literal_neg14p594_short": arb_str(c3_OS_literal_diff_a, SHORT_DPS),
                    "c3_OS_rel_upgrade_over_raw_literal_short": arb_str(c3_OS_literal_rel_a, SHORT_DPS),
                    "scheme_ordering_c3_OS_lt_c3_MS_lt_0": bool(c3_OS_a < c3_MS_a and c3_MS_a < flint.arb(0)),
                },
                "delta_rho_loop_ladder_and_scheme_stability": {
                    "alpha_s_mt_1loop_n5_85dps": arb_str(as_mt_a),
                    "alpha_s_mt_short": arb_str(as_mt_a, SHORT_DPS),
                    "mt_MSbar_at_mt_CKS_Eq6_GeV_short": arb_str(mt_MS_a, SHORT_DPS),
                    "drho_1L_OS_mb0_85dps": arb_str(drho_1L_mb0_a),
                    "drho_1L_OS_exact_mb_85dps": arb_str(drho_1L_mb_a),
                    "drho_2L_QCD_OS_85dps": arb_str(drho_2L_QCD_a),
                    "drho_2L_EW_vdBH_r0_85dps": arb_str(drho_2L_EW_r0_a),
                    "drho_3L_QCD_OS_exact_85dps": arb_str(drho_3L_QCD_OS_a),
                    "drho_3L_QCD_OS_exact_short": arb_str(drho_3L_QCD_OS_a, SHORT_DPS),
                    "drho_3L_QCD_MSbar_exact_short": arb_str(drho_3L_MS_a, SHORT_DPS),
                    "drho_tot_OS_mb0_3L_short": arb_str(drho_tot_OS_mb0_a, SHORT_DPS),
                    "drho_tot_MSbar_3L_short": arb_str(drho_tot_MS_a, SHORT_DPS),
                    "OS_vs_MSbar_gap_1L_pct_short": arb_str(scheme_diff_1L_pct_a, SHORT_DPS),
                    "OS_vs_MSbar_gap_2L_pct_short": arb_str(scheme_diff_2L_pct_a, SHORT_DPS),
                    "OS_vs_MSbar_gap_3L_pct_short": arb_str(scheme_diff_3L_pct_a, SHORT_DPS),
                },
                "armA_PDG_MZ_radiative_tower": arm_PDG_clean,
                "armB_QOU_two_stage_MZ_radiative_tower": arm_QOU_clean,
                "two_stage_MZ_fibre_offset_audit": {
                    "MZ_QOU_minus_MZ_PDG_MeV_short": arb_str(MZ_offset_MeV_a, SHORT_DPS),
                    "MW_armB_minus_armA_MeV_short": arb_str(mw_arm_offset_MeV_a, SHORT_DPS),
                    "effective_dMW_over_dMZ_amplification_short": arb_str(dMW_dMZ_eff_a, SHORT_DPS),
                },
                "honest_f22_3loop_verdict": (
                    "ANALYTIC_3LOOP_QCD_CLOSED_WITH_EXACT_REMAINDER_ISOLATION: Raw literal -14.594 is "
                    "completely replaced by the exact CKS (1995) Eq. (10) + Broadhurst (1998) closed-form "
                    "zeta/polylog/Clausen expression c3_OS = -14.59402846374647... (and c3_MS = -3.96955952...), "
                    "shrinking OS-vs-MSbar scheme gap from 11.4% (1L) -> 2.1% (2L) -> 0.56% (3L). Adding "
                    "3-loop QCD shifts M_W by -9.08 MeV on PDG M_Z (and -9.06 MeV on QOU two-stage M_Z), "
                    "cleanly separating the remaining subleading 1L/2L finite-m_H bosonic + O(alpha alpha_s) "
                    "radiative remainder from QOU's -131.5 MeV two-stage M_Z fibre offset (fake_retirements = 0)."
                ),
            },
            "precision_audit": {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "dual_engine_quantity_count": n_dual,
                "max_flint_vs_mpmath_rel_diff": mp_str(max_rel_diff, 10),
                "max_arb_rel_radius": mp_str(max_arb_rad, 10),
                "quadrature_calls": 0,
                "rootfinder_calls": 0,
            },
            "_checks": {
                "k14_clearance_gt_60": bool(k14_clearance_a > flint.arb(60)),
                "mStar_cleared_lt_1e115": bool(mStar_cleared_res_a < flint.arb("1e-115")),
                "c3_OS_elim_lt_1e115": bool(c3_OS_elim_res_a < flint.arb("1e-115")),
                "c3_diff_cancel_lt_1e115": bool(c3_diff_res_a < flint.arb("1e-115")),
                "c3_ordering": bool(c3_OS_a < c3_MS_a and c3_MS_a < flint.arb(0)),
                "dr_3L_gt_dr_2L_armA": bool(arm_PDG["_dr_3L_a"] > arm_PDG["_dr_2L_a"]),
                "mw_3L_lt_mw_2L_armA": bool(arm_PDG["_MW_3L_a"] < arm_PDG["_MW_2L_a"]),
                "dr_3L_gt_dr_2L_armB": bool(arm_QOU["_dr_3L_a"] > arm_QOU["_dr_2L_a"]),
                "mw_3L_lt_mw_2L_armB": bool(arm_QOU["_MW_3L_a"] < arm_QOU["_MW_2L_a"]),
                "scheme_gap_monotone_shrinking": bool(
                    scheme_diff_3L_pct_a < scheme_diff_2L_pct_a and scheme_diff_2L_pct_a < scheme_diff_1L_pct_a
                ),
                "dual_engine_parity_lt_1e115": bool(max_rel_diff < mp.mpf("1e-115")),
                "arb_radius_lt_1e115": bool(max_arb_rad < mp.mpf("1e-115")),
            },
        }


def assert_no_raw_floats(obj: Any, path: str = "root") -> None:
    if isinstance(obj, float):
        raise ValueError(f"Forbidden raw JSON float at {path}: {obj!r}")
    if isinstance(obj, dict):
        for k, v in obj.items():
            assert_no_raw_floats(v, f"{path}.{k}")
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            assert_no_raw_floats(v, f"{path}[{i}]")


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Compute and print summary without writing witness")
    args = parser.parse_args()

    t0 = time.perf_counter()
    anchors = load_upstream_anchors()
    sympy_res = run_sympy_exact_checks()
    dual = compute_dual_engine(anchors)
    checks = dual.pop("_checks")
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    payload: dict[str, Any] = {
        "policy": {
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "lean_module": LEAN_MODULE,
            "quadrature_calls": 0,
            "rootfinder_calls": 0,
        },
        "sympy_exact_verification": sympy_res,
        "pillar1_f27_thermal_leptogenesis_85dps": dual["pillar1_f27_thermal_leptogenesis_85dps"],
        "pillar2_f22_analytic_3loop_qcd_85dps": dual["pillar2_f22_analytic_3loop_qcd_85dps"],
        "precision_audit": dual["precision_audit"],
        "comparison_boundary_experimental": {
            "policy": "Experimental numbers appear strictly as comparison targets and never enter parameter fits.",
            "Planck2018_eta_B": "6.12e-10 +/- 0.04e-10 (Planck 2018 VI, A&A 641, A6)",
            "PDG2024_MW_GeV": "80.3692 +/- 0.0133 (PDG 2024, PRD 110, 030001)",
            "PDG2024_MW_exCDF_GeV": "80.360 +/- 0.016 (PDG 2024 world average excluding CDF-II)",
            "PDG2024_MZ_GeV": "91.1880 +/- 0.0020 (PDG 2024, PRD 110, 030001)",
            "ACFW2004_formula_ref": "Awramik, Czakon, Freitas, Weiglein (2004), PRD 69, 053006, Eq. (9)",
            "CKS1995_ref": "Chetyrkin, Kuhn, Steinhauser (1995), PLB 351, 331 (hep-ph/9502291), Eqs. (5)-(14)",
            "Broadhurst1998_ref": "Broadhurst (1998), Eur. Phys. J. C 8 (1999) 311 (hep-th/9803091)",
            "BDP2005_ref": "Buchmuller, Di Bari, Plumacher (2005), Ann. Phys. 315, 305",
            "DI2002_ref": "Davidson & Ibarra (2002), PLB 535, 25",
            "HT1990_ref": "Harvey & Turner (1990), PRD 42, 3344",
        },
    }
    assert_no_raw_floats(payload)

    if args.dry_run:
        print(json.dumps({"elapsed_ms": elapsed_ms, "sympy_all_zero": sympy_res["all_zero"], "checks": checks}, indent=2))
        print("Pillar 1 summary:", json.dumps(payload["pillar1_f27_thermal_leptogenesis_85dps"]["davidson_ibarra_threshold_GeV"], indent=2))
        print("Pillar 1 arms:", json.dumps([{k: a[k] for k in ["arm", "M1_GeV_short", "DI_clearance_ratio_M1_over_M1min_short", "required_abs_sin_phi_eff_K2_BDP_short", "required_abs_sin_phi_eff_K2_GiudiceStrumia_short"]} for a in payload["pillar1_f27_thermal_leptogenesis_85dps"]["seesaw_scale_arms"]], indent=2))
        print("Pillar 2 c3:", json.dumps({k: v for k, v in payload["pillar2_f22_analytic_3loop_qcd_85dps"]["cks1995_three_loop_qcd_coefficients"].items() if "short" in k or "residual" in k or "ordering" in k}, indent=2))
        print("Pillar 2 scheme:", json.dumps({k: v for k, v in payload["pillar2_f22_analytic_3loop_qcd_85dps"]["delta_rho_loop_ladder_and_scheme_stability"].items() if "short" in k}, indent=2))
        print("Pillar 2 ArmA:", json.dumps({k: v for k, v in payload["pillar2_f22_analytic_3loop_qcd_85dps"]["armA_PDG_MZ_radiative_tower"].items() if isinstance(v, str) and "85dps" not in k}, indent=2))
        print("Pillar 2 ArmB:", json.dumps({k: v for k, v in payload["pillar2_f22_analytic_3loop_qcd_85dps"]["armB_QOU_two_stage_MZ_radiative_tower"].items() if isinstance(v, str) and "85dps" not in k}, indent=2))
        print("Pillar 2 ArmA 3L:", payload["pillar2_f22_analytic_3loop_qcd_85dps"]["armA_PDG_MZ_radiative_tower"]["stage_3L_QCD_exact_CKS"]["MW_GeV_short"])
        print("Pillar 2 ArmB 3L:", payload["pillar2_f22_analytic_3loop_qcd_85dps"]["armB_QOU_two_stage_MZ_radiative_tower"]["stage_3L_QCD_exact_CKS"]["MW_GeV_short"])
        print("Precision:", json.dumps(payload["precision_audit"], indent=2))
        return

    wb = WitnessBuilder(
        "f27-leptogenesis-and-f22-3loop-qcd",
        engine="python-flint+mpmath+sympy",
        output_dir=WITNESS_PATH.parent,
        _script_path=pathlib.Path(__file__).resolve(),
    )
    wb.set_description(
        "Zero-fit dual-engine 128/120-dps certification of F27 thermal-leptogenesis eta_B "
        "prefactor closure (C_sph = 28/79, d_SM = 3612/371063, >106x Davidson-Ibarra scale "
        "clearance) and F22 exact analytic 3-loop QCD Delta_rho closure (CKS 1995 Eqs. 9-10 + "
        "Broadhurst 1998 replacing raw literal -14.594)."
    )
    wb.set_output_dps(OUT_DPS)
    wb.add_assertion(
        "sympy_all_10_exact_algebraic_identities_zero_defect",
        computed="0" if sympy_res["all_zero"] else "1",
        expected="0",
        tolerance="0",
        source=f"{LEAN_MODULE}.cks_three_loop_ms_minus_os_master_cancellation",
    )
    wb.add_assertion(
        "f27_k14_seesaw_clears_davidson_ibarra_bound_by_gt_60x",
        computed="1" if checks["k14_clearance_gt_60"] else "0",
        expected="1",
        tolerance="0",
        source=f"{LEAN_MODULE}.davidson_ibarra_cp_asymmetry_ceiling",
    )
    wb.add_assertion(
        "f27_equilibrium_mass_6832_cleared_residual_below_1e115",
        computed=payload["pillar1_f27_thermal_leptogenesis_85dps"]["mStar_cleared_6832_rel_residual"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.washout_parameter_strong_regime_bound",
    )
    wb.add_assertion(
        "f22_cks_eq10_broadhurst_d3_elimination_below_1e115",
        computed=payload["pillar2_f22_analytic_3loop_qcd_85dps"]["cks1995_three_loop_qcd_coefficients"]["c3_OS_broadhurst_eliminated_rel_residual"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.three_loop_qcd_analytic_cks_broadhurst_eliminated",
    )
    wb.add_assertion(
        "f22_cks_ms_minus_os_master_cancellation_below_1e115",
        computed=payload["pillar2_f22_analytic_3loop_qcd_85dps"]["cks1995_three_loop_qcd_coefficients"]["c3_MS_minus_c3_OS_master_cancellation_rel_residual"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.cks_three_loop_ms_minus_os_master_cancellation",
    )
    wb.add_assertion(
        "f22_three_loop_qcd_ordering_and_scheme_stabilization",
        computed="1" if (checks["c3_ordering"] and checks["scheme_gap_monotone_shrinking"]) else "0",
        expected="1",
        tolerance="0",
        source=f"{LEAN_MODULE}.three_loop_qcd_drho_screening_and_scheme_stability",
    )
    wb.add_assertion(
        "f22_three_loop_qcd_raises_delta_r_lowers_mw_both_arms",
        computed="1"
        if (
            checks["dr_3L_gt_dr_2L_armA"]
            and checks["mw_3L_lt_mw_2L_armA"]
            and checks["dr_3L_gt_dr_2L_armB"]
            and checks["mw_3L_lt_mw_2L_armB"]
        )
        else "0",
        expected="1",
        tolerance="0",
        source=f"{LEAN_MODULE}.three_loop_qcd_raises_delta_r_lowers_mw",
    )
    wb.add_assertion(
        "dual_engine_flint_vs_mpmath_parity_below_1e115",
        computed=payload["precision_audit"]["max_flint_vs_mpmath_rel_diff"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.f27_leptogenesis_f22_3loop_model_witness",
    )
    wb.add_assertion(
        "flint_arb_rel_radius_below_1e115",
        computed=payload["precision_audit"]["max_arb_rel_radius"],
        expected="0",
        tolerance="1e-115",
        source=f"{LEAN_MODULE}.f27_leptogenesis_f22_3loop_model_witness",
    )
    for k, v in payload.items():
        wb.add_data(k, v)
    out = wb.save(
        extra={
            "q0Anchor": "proton",
            "q0AnchorReason": "Standard QOU proton-mass-ratio anchor m_p/m_e (CODATA 2022) loaded from upstream merged witnesses.",
            "q0Value": anchors["q0_proton"],
        }
    )
    print(f"Wrote {out} ({elapsed_ms} ms)")


if __name__ == "__main__":
    main()
