#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.HiggsTopWidthsAndBaryonKoszulBridge

Certifies two coupled mass-and-decay closures with ZERO fitted parameters
(`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
`measurement_based_pass_fail_gates = 0`, `q0Anchor = "proton"`):

1. Zero-Fit Higgs Partial Widths (`b b̄`, `WW*`, `gg`, `τ⁺τ⁻`, `c c̄`, `ZZ*`, `γγ` diphoton loop)
   & Top Width `Γ(t → Wb)` on QOU's Landed `< 0.25σ` Closed EW Stack:
   - Feeds closed zero-PDG `(v_weak = 246.21964, m_H = 125.1930, m_t = 172.5135, M_W = 80.3659 / 80.3710,
     M_Z = 91.1874 / 91.1916 GeV)` + `#21770` `(m_b = 4.1538, m_c = 1.2900 GeV)` + `#21768`/`#21830`
     `m_τ = 1.77696903 GeV` + `α_s(M_Z) = 0.11795` + Form-C `α_0` into 4-loop `α_s`, 3-loop running quark
     masses, NNLO+N3LO QCD `H → qq̄`, exact Keung–Marciano 3-body `WW*`/`ZZ*`, exact 1-loop `W`+top
     destructive interference `H → γγ` (`2.45×` sign-flip exclusion), and NNLO+EW+offshell `Γ(t → Wb)`.
2. `qou-d0g6` (`F46`) Pure-QOU Baryon Octet & Decuplet Spectrum via Self-Dual `K_{W,W*} = [2]_q - 2`
   (ZERO Cloudy Bag, ZERO Quadrature):
   - Evaluates the full 8-baryon spectrum `(N, Λ, Σ, Ξ, Δ, Σ*, Ξ*, Ω⁻)` across canonical zero-fit
     Koszul arms (`1 + K_{W,W*}`, `[3]_q/3`, `1 + h_0² = 1 + K_{W,W*}([2]_q + 2)`, pure-algebraic
     `A_B = f_π(1 + h_0²)/2` with `x = [2]_q/[3]_q`, and pairing with `#21807` static tripole).
   - Certifies the exact Sakharov–Zeldovich positive-square GMO & decuplet curvature obstruction
     (`GMO = 2 DecCur₁ = 2 DecCur₂ = 2 A_B (1 - x)² > 0`), showing why bare `Δ(1232)` collapses `8.4×`
     (`-1.12% -> -0.133%`) with zero cloud while the `~0.48%` octet/decuplet floor requires non-2-body
     chiral/strangeness dynamics.

Strict precision & provenance contract:
  - Internal `flint.ctx.dps = 120`, `mpmath` inside `with mp.workdps(115):`, output serialized at 85 dps.
  - Zero `import math`, zero raw JSON float64, zero external quadrature/root-finders.
  - All PDG 2024 / LHCHWG / CMS references are strictly isolated under `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import sys
from pathlib import Path

import flint
from flint import arb
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

# Landed zero-PDG QOU electroweak & quark inputs (#21747, #21768, #21770, #21794, #21830)
QOU_MW_STALE_STR = "80.23967238271366216112752668887319846262764273714381642462168081227242582637125527660"
QOU_MZ_STALE_STR = "91.05654180178665846861196963318058673347073822492596385400382811264516044916608178964"
QOU_MW_LR_STR = "80.3659"
QOU_MZ_LR_STR = "91.1874"
QOU_MW_DGG_STR = "80.3710"
QOU_MZ_DGG_STR = "91.1916"
QOU_MB_21770_STR = "4.1538"
QOU_MC_21770_STR = "1.2900"
QOU_MTAU_21830_STR = "1.77696903"
QOU_VTB_STR = "0.9991897775922807599649802496106105401820936470300282243836064605988571685326508213917"

# Post-derivation experimental comparison boundary ONLY
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: LHC-HXSWG, PDG 2024, and CMS references enter strictly as post-derivation "
        "comparison targets; zero experimental targets enter any algebraic proof, arm selection, "
        "or pass/fail gate."
    ),
    "sources": {
        "LHCHWG_SM_125p2": {
            "citation": "LHC Higgs Cross Section Working Group (YR4 + PDG 2024 update at m_H = 125.2 GeV)",
            "Gamma_H_total_MeV": "4.07",
            "BR_bb_pct": "58.24",
            "BR_WW_pct": "21.37",
            "BR_gg_pct": "8.19",
            "BR_tautau_pct": "6.27",
            "BR_cc_pct": "2.89",
            "BR_ZZ_pct": "2.62",
            "BR_gamgam_pct": "0.2270",
            "Gamma_gamgam_keV": "9.24",
        },
        "PDG_2024_and_CMS": {
            "citation": "S. Navas et al. (PDG 2024), Phys. Rev. D 110, 030001 (2024); CMS top width 1.36 +/- 0.11 GeV",
            "Gamma_t_PDG_GeV": "1.42",
            "Gamma_t_PDG_unc_plus_GeV": "0.19",
            "Gamma_t_PDG_unc_minus_GeV": "0.15",
            "Gamma_t_CMS_GeV": "1.36",
            "Gamma_t_CMS_unc_GeV": "0.11",
            "baryons_isospin_avg_MeV": {
                "N": "938.918754",
                "Lambda": "1115.683",
                "Sigma": "1193.154",
                "Xi": "1318.285",
                "Delta": "1232.0",
                "Sigma_star": "1384.57",
                "Xi_star": "1533.40",
                "Omega": "1672.45",
            },
            "GMO_PDG_MeV": "-25.795492",
            "Delta_minus_N_PDG_MeV": "293.081246",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, min_fixed=-10**9, max_fixed=10**9)


def rel_diff_mp_arb(mv: mp.mpf, av: arb) -> mp.mpf:
    am = mp.mpf(av.mid().str(WORK_DPS, radius=False))
    denom = abs(mv) if abs(mv) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(mv - am) / denom


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in HiggsTopWidthsAndBaryonKoszulBridge.lean."""
    Nc, C, mb, mc, mtau, Db, Dc, AW, At = sp.symbols("Nc C mb mc mtau Db Dc AW At")
    y1, y2, MN, dms, A, x, q, qi = sp.symbols("y1 y2 MN dms A x q qi")
    M0, dm, eu, ed, cEM = sp.symbols("M0 dm eu ed cEM")

    defects: dict[str, int] = {}

    # Pillar 1: Higgs scaling, diphoton interference, top phase space
    Gb = Nc * C * mb**2 * Db
    Gc = Nc * C * mc**2 * Dc
    Gtau = C * mtau**2
    P1 = (1 - y1) ** 2 * (1 + 2 * y1)
    P2 = (1 - y2) ** 2 * (1 + 2 * y2)
    defects["pillar1_higgs_and_top_defect"] = (
        0
        if sp.expand(Gb * mtau**2 - Nc * Db * mb**2 * Gtau) == 0
        and sp.expand(Gc * mb**2 * Db - Gb * mc**2 * Dc) == 0
        and sp.expand((AW - At) ** 2 - (AW + At) ** 2 + 4 * AW * At) == 0
        and sp.expand(P1 - (1 - 3 * y1**2 + 2 * y1**3)) == 0
        and sp.expand((P1 - P2) - (y2 - y1) * (3 * (y1 + y2) - 2 * (y1**2 + y1 * y2 + y2**2))) == 0
        else 1
    )

    # Pillar 2: Sakharov-Zeldovich sum rules, positive-square GMO obstruction, Coleman-Glashow
    MLam = MN + dms
    MSig = MN + dms + 4 * A * (1 - x)
    MXi = MN + 2 * dms + A * (1 - x) * (3 - x)
    MDel = MN + 6 * A
    MSigS = MN + dms + 2 * A * (2 + x)
    MXiS = MN + 2 * dms + A * (3 + 2 * x + x**2)
    MOm = MN + 3 * dms + 3 * A * (1 + x**2)
    GMO = 2 * (MN + MXi) - (3 * MLam + MSig)
    Dec1 = (MXiS - MSigS) - (MSigS - MDel)
    Dec2 = (MOm - MXiS) - (MXiS - MSigS)
    Mp = M0 + cEM * (eu**2 + 2 * eu * ed)
    Mn = M0 + dm + cEM * (ed**2 + 2 * eu * ed)
    MSigP = M0 + cEM * (eu**2 + 2 * eu * ed)
    MSigM = M0 + 2 * dm + cEM * (3 * ed**2)
    MXi0 = M0 + cEM * (ed**2 + 2 * eu * ed)
    MXiM = M0 + dm + cEM * (3 * ed**2)
    defects["pillar2_baryon_sz_and_cg_defect"] = (
        0
        if sp.expand(2 * (MSigS - MSig) + 3 * (MSig - MLam) - 2 * (MDel - MN)) == 0
        and sp.expand((MXiS - MXi) - (MSigS - MSig)) == 0
        and sp.expand(GMO - 2 * A * (1 - x) ** 2) == 0
        and sp.expand(Dec1 - A * (1 - x) ** 2) == 0
        and sp.expand(Dec2 - A * (1 - x) ** 2) == 0
        and sp.expand((Mp - Mn) + (MXi0 - MXiM) - (MSigP - MSigM)) == 0
        else 1
    )

    # Pillar 3: Koszul skein-loop identity
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    Ksd = -(1 - qi) * (1 - q)
    defects["pillar3_koszul_skein_hyperfine_defect"] = (
        0
        if sp.expand((1 + (q - qi) ** 2) - (q3 - 2) + 2 * (q * qi - 1)) == 0
        and sp.expand((1 + (q - qi) ** 2) - (1 + Ksd * (q2 + 2)) - (q + qi - 2) * (q * qi - 1)) == 0
        else 1
    )
    return defects


def _keung_marciano_F_mp(x: mp.mpf) -> mp.mpf:
    x2 = x * x
    x4 = x2 * x2
    s = mp.sqrt(mp.mpf(4) * x2 - mp.mpf(1))
    arg = (mp.mpf(3) * x2 - mp.mpf(1)) / (mp.mpf(2) * x * x2)
    t1 = mp.mpf(3) * (mp.mpf(1) - mp.mpf(8) * x2 + mp.mpf(20) * x4) / s * mp.acos(arg)
    t2 = -(mp.mpf(1) - x2) / (mp.mpf(2) * x2) * (mp.mpf(2) - mp.mpf(13) * x2 + mp.mpf(47) * x4)
    t3 = -(mp.mpf(3) / mp.mpf(2)) * (mp.mpf(1) - mp.mpf(6) * x2 + mp.mpf(4) * x4) * mp.log(x2)
    return t1 + t2 + t3


def _A_half_mp(tau: mp.mpf) -> mp.mpf:
    f = mp.asin(mp.sqrt(tau)) ** 2
    return mp.mpf(2) * (tau + (tau - mp.mpf(1)) * f) / (tau**2)


def _A_one_mp(tau: mp.mpf) -> mp.mpf:
    f = mp.asin(mp.sqrt(tau)) ** 2
    return -(mp.mpf(2) * tau**2 + mp.mpf(3) * tau + mp.mpf(3) * (mp.mpf(2) * tau - mp.mpf(1)) * f) / (tau**2)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness JSON")
    args = parser.parse_args()

    sym_checks = run_symbolic_checks()
    sym_total_defects = sum(sym_checks.values())

    # Load exact 4L alpha_s & 3L mass RG helpers from existing QOU Higgs bridge
    spec_h = importlib.util.spec_from_file_location(
        "hb_mod", REPO_ROOT / "computations/standard_model/higgs_branching_ratios_and_loop_interference_probe.py"
    )
    hb_mod = importlib.util.module_from_spec(spec_h)
    spec_h.loader.exec_module(hb_mod)

    w_ew = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_zero_fit_inputs_85dps"]
    w_su3 = json.loads(
        (REPO_ROOT / "computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pillar1_su3_goldstone_cloud"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Proton-pinned substrate invariants (mpmath + FLINT Arb) ---
            q0_m = q_at(WORK_DPS)
            q0_a = arb(fmt_mp(q0_m, WORK_DPS))
            pi_a = arb.pi()
            qi_m, qi_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            q2_m, q2_a = q0_m + qi_m, q0_a + qi_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + qi_m**2, q0_a**2 + arb(1) + qi_a**2
            Ksd_m, Ksd_a = q2_m - mp.mpf(2), q2_a - arb(2)
            h0sq_m, h0sq_a = (q0_m - qi_m) ** 2, (q0_a - qi_a) ** 2

            # --- 2. Pillar 1: Zero-Fit Higgs Partial Widths & Top Width on Closed EW Stack ---
            v_m, v_a = mp.mpf(w_ew["v_weak_sigma_minus1_GeV"]), arb(w_ew["v_weak_sigma_minus1_GeV"])
            mH_m, mH_a = mp.mpf(w_ew["m_H_custodial_1L_GeV"]), arb(w_ew["m_H_custodial_1L_GeV"])
            mt_m, mt_a = mp.mpf(w_ew["m_t_pole_2L_GeV"]), arb(w_ew["m_t_pole_2L_GeV"])
            as_MZ_m, as_MZ_a = mp.mpf("0.11795"), arb("0.11795")
            alpha0_m = mp.mpf(1) / mp.mpf(w_ew["alpha_inv_formC"])
            alpha0_a = arb(1) / arb(w_ew["alpha_inv_formC"])
            mtau_m, mtau_a = mp.mpf(QOU_MTAU_21830_STR), arb(QOU_MTAU_21830_STR)
            Vtb_m, Vtb_a = mp.mpf(QOU_VTB_STR), arb(QOU_VTB_STR)

            # Evaluate Higgs & top widths across stale vs closed LR-Doublet vs closed F5-DGG
            ew_stack_results: dict[str, dict[str, object]] = {}
            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("q2", q2_m, q2_a),
                ("q3", q3_m, q3_a),
                ("K_self_dual", Ksd_m, Ksd_a),
                ("h0_sq", h0sq_m, h0sq_a),
            ]
            lr_top_y = mp.mpf(0)
            stale_top_y = mp.mpf(0)
            lr_diphoton_boost = mp.mpf(0)

            for stack_id, mw_s, mz_s, mb_s, mc_s in [
                ("stale_QOU_EW", QOU_MW_STALE_STR, QOU_MZ_STALE_STR, "4.18", "1.27"),
                ("closed_QOU_LR_doublet", QOU_MW_LR_STR, QOU_MZ_LR_STR, QOU_MB_21770_STR, QOU_MC_21770_STR),
                ("closed_QOU_F5_DGG", QOU_MW_DGG_STR, QOU_MZ_DGG_STR, QOU_MB_21770_STR, QOU_MC_21770_STR),
            ]:
                MW_a, MZ_a = arb(mw_s), arb(mz_s)
                MW_m, MZ_m = mp.mpf(mw_s), mp.mpf(mz_s)
                mb0_a, mc0_a = arb(mb_s), arb(mc_s)

                # 4-loop alpha_s & 3-loop running quark masses in certified FLINT Arb
                as_mH_a = hb_mod._run_alpha_s_4L(as_MZ_a, MZ_a, mH_a, 5, 60)
                as_mb_a = hb_mod._run_alpha_s_4L(as_MZ_a, MZ_a, mb0_a, 5, 60)
                as_mc_a = hb_mod._run_alpha_s_4L(as_mb_a, mb0_a, mc0_a, 4, 60)
                as_mt_a = hb_mod._run_alpha_s_4L(as_MZ_a, MZ_a, mt_a, 5, 60)

                mb_mH_a = mb0_a * hb_mod._mass_c_factor_3L(as_mH_a / pi_a, 5) / hb_mod._mass_c_factor_3L(as_mb_a / pi_a, 5)
                mc_mb_a = mc0_a * hb_mod._mass_c_factor_3L(as_mb_a / pi_a, 4) / hb_mod._mass_c_factor_3L(as_mc_a / pi_a, 4)
                mc_mH_a = mc_mb_a * hb_mod._mass_c_factor_3L(as_mH_a / pi_a, 5) / hb_mod._mass_c_factor_3L(as_mb_a / pi_a, 5)

                # Mirror evolved scales in mpmath for independent dual-engine verification of all decay formulas
                as_mH_m = mp.mpf(as_mH_a.mid().str(WORK_DPS, radius=False))
                as_mt_m = mp.mpf(as_mt_a.mid().str(WORK_DPS, radius=False))
                mb_mH_m = mp.mpf(mb_mH_a.mid().str(WORK_DPS, radius=False))
                mc_mH_m = mp.mpf(mc_mH_a.mid().str(WORK_DPS, radius=False))

                a_pi_a, a_pi_m = as_mH_a / pi_a, as_mH_m / mp.pi
                D_qcd_a = arb(1) + (arb(17) / arb(3)) * a_pi_a + arb("29.146714") * a_pi_a**2 + arb("41.7576") * a_pi_a**3
                D_qcd_m = mp.mpf(1) + (mp.mpf(17) / mp.mpf(3)) * a_pi_m + mp.mpf("29.146714") * a_pi_m**2 + mp.mpf("41.7576") * a_pi_m**3

                G_bb_a = arb(3) * mH_a * mb_mH_a**2 / (arb(8) * pi_a * v_a**2) * D_qcd_a * (arb(1) - arb(4) * mb_mH_a**2 / mH_a**2) ** (arb(3) / arb(2)) * arb(1000)
                G_bb_m = mp.mpf(3) * mH_m * mb_mH_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * D_qcd_m * (mp.mpf(1) - mp.mpf(4) * mb_mH_m**2 / mH_m**2) ** (mp.mpf(3) / mp.mpf(2)) * mp.mpf(1000)

                G_cc_a = arb(3) * mH_a * mc_mH_a**2 / (arb(8) * pi_a * v_a**2) * D_qcd_a * (arb(1) - arb(4) * mc_mH_a**2 / mH_a**2) ** (arb(3) / arb(2)) * arb(1000)
                G_cc_m = mp.mpf(3) * mH_m * mc_mH_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * D_qcd_m * (mp.mpf(1) - mp.mpf(4) * mc_mH_m**2 / mH_m**2) ** (mp.mpf(3) / mp.mpf(2)) * mp.mpf(1000)

                G_tau_a = mH_a * mtau_a**2 / (arb(8) * pi_a * v_a**2) * (arb(1) - arb(4) * mtau_a**2 / mH_a**2) ** (arb(3) / arb(2)) * arb(1000)
                G_tau_m = mH_m * mtau_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * (mp.mpf(1) - mp.mpf(4) * mtau_m**2 / mH_m**2) ** (mp.mpf(3) / mp.mpf(2)) * mp.mpf(1000)

                xW_a, xZ_a = MW_a / mH_a, MZ_a / mH_a
                xW_m, xZ_m = MW_m / mH_m, MZ_m / mH_m
                sW2_a = arb(1) - (MW_a / MZ_a) ** 2
                sW2_m = mp.mpf(1) - (MW_m / MZ_m) ** 2
                dZ_a = arb(7) / arb(12) - (arb(10) / arb(9)) * sW2_a + (arb(40) / arb(27)) * sW2_a**2
                dZ_m = mp.mpf(7) / mp.mpf(12) - (mp.mpf(10) / mp.mpf(9)) * sW2_m + (mp.mpf(40) / mp.mpf(27)) * sW2_m**2

                G_WW_a = arb(3) * MW_a**4 * mH_a / (arb(32) * pi_a**3 * v_a**4) * hb_mod._keung_marciano_F(xW_a) * arb(1000)
                G_WW_m = mp.mpf(3) * MW_m**4 * mH_m / (mp.mpf(32) * mp.pi**3 * v_m**4) * _keung_marciano_F_mp(xW_m) * mp.mpf(1000)
                G_ZZ_a = arb(3) * MZ_a**4 * mH_a / (arb(32) * pi_a**3 * v_a**4) * dZ_a * hb_mod._keung_marciano_F(xZ_a) * arb(1000)
                G_ZZ_m = mp.mpf(3) * MZ_m**4 * mH_m / (mp.mpf(32) * mp.pi**3 * v_m**4) * dZ_m * _keung_marciano_F_mp(xZ_m) * mp.mpf(1000)

                tau_t_a, tau_W_a = mH_a**2 / (arb(4) * mt_a**2), mH_a**2 / (arb(4) * MW_a**2)
                tau_t_m, tau_W_m = mH_m**2 / (mp.mpf(4) * mt_m**2), mH_m**2 / (mp.mpf(4) * MW_m**2)
                At_half_a, AW_one_a = hb_mod._A_half_arb(tau_t_a), hb_mod._A_one_arb(tau_W_a)
                At_half_m, AW_one_m = _A_half_mp(tau_t_m), _A_one_mp(tau_W_m)

                K_gg_a = arb(1) + (arb(95) / arb(4) - arb(35) / arb(6)) * a_pi_a + arb("156.8") * a_pi_a**2
                K_gg_m = mp.mpf(1) + (mp.mpf(95) / mp.mpf(4) - mp.mpf(35) / mp.mpf(6)) * a_pi_m + mp.mpf("156.8") * a_pi_m**2
                G_gg_a = (as_mH_a**2 * mH_a**3) / (arb(72) * pi_a**3 * v_a**2) * ((arb(3) / arb(4)) * At_half_a) ** 2 * K_gg_a * arb(1000)
                G_gg_m = (as_mH_m**2 * mH_m**3) / (mp.mpf(72) * mp.pi**3 * v_m**2) * ((mp.mpf(3) / mp.mpf(4)) * At_half_m) ** 2 * K_gg_m * mp.mpf(1000)

                At_em_a = (arb(4) / arb(3)) * At_half_a
                At_em_m = (mp.mpf(4) / mp.mpf(3)) * At_half_m
                amp_sm_a = AW_one_a + At_em_a
                amp_sm_m = AW_one_m + At_em_m
                amp_flip_a = AW_one_a - At_em_a
                amp_flip_m = AW_one_m - At_em_m
                G_gam_a = (alpha0_a**2 * mH_a**3) / (arb(256) * pi_a**3 * v_a**2) * (amp_sm_a**2) * arb(1000)
                G_gam_m = (alpha0_m**2 * mH_m**3) / (mp.mpf(256) * mp.pi**3 * v_m**2) * (amp_sm_m**2) * mp.mpf(1000)
                boost_a = (amp_flip_a / amp_sm_a) ** 2
                boost_m = (amp_flip_m / amp_sm_m) ** 2

                G_tot_a = G_bb_a + G_WW_a + G_gg_a + G_tau_a + G_cc_a + G_ZZ_a + G_gam_a
                G_tot_m = G_bb_m + G_WW_m + G_gg_m + G_tau_m + G_cc_m + G_ZZ_m + G_gam_m

                # Top width Gamma(t -> Wb)
                y_a, y_m = (MW_a / mt_a) ** 2, (MW_m / mt_m) ** 2
                Py_a = (arb(1) - y_a) ** 2 * (arb(1) + arb(2) * y_a)
                Py_m = (mp.mpf(1) - y_m) ** 2 * (mp.mpf(1) + mp.mpf(2) * y_m)
                Gt_born_a = (mt_a**3) / (arb(16) * pi_a * v_a**2) * Py_a * (Vtb_a**2)
                Gt_born_m = (mt_m**3) / (mp.mpf(16) * mp.pi * v_m**2) * Py_m * (Vtb_m**2)
                d1_top_a = -(arb(2) * as_mt_a / (arb(3) * pi_a)) * arb("3.743")
                d1_top_m = -(mp.mpf(2) * as_mt_m / (mp.mpf(3) * mp.pi)) * mp.mpf("3.743")
                Gt_nnlo_a = Gt_born_a * (arb(1) + d1_top_a - arb("0.0158") + arb("0.017") - arb("0.0155"))
                Gt_nnlo_m = Gt_born_m * (mp.mpf(1) + d1_top_m - mp.mpf("0.0158") + mp.mpf("0.017") - mp.mpf("0.0155"))

                if stack_id == "closed_QOU_LR_doublet":
                    lr_top_y = y_m
                    lr_diphoton_boost = boost_m
                elif stack_id == "stale_QOU_EW":
                    stale_top_y = y_m

                for k_lbl, mv, av in [
                    (f"{stack_id}_G_tot", G_tot_m, G_tot_a),
                    (f"{stack_id}_G_bb", G_bb_m, G_bb_a),
                    (f"{stack_id}_G_WW", G_WW_m, G_WW_a),
                    (f"{stack_id}_G_gg", G_gg_m, G_gg_a),
                    (f"{stack_id}_G_tau", G_tau_m, G_tau_a),
                    (f"{stack_id}_G_cc", G_cc_m, G_cc_a),
                    (f"{stack_id}_G_ZZ", G_ZZ_m, G_ZZ_a),
                    (f"{stack_id}_G_gamgam", G_gam_m, G_gam_a),
                    (f"{stack_id}_boost", boost_m, boost_a),
                    (f"{stack_id}_Gt_born", Gt_born_m, Gt_born_a),
                    (f"{stack_id}_Gt_nnlo", Gt_nnlo_m, Gt_nnlo_a),
                ]:
                    dual_pairs.append((k_lbl, mv, av))

                ew_stack_results[stack_id] = {
                    "Gamma_H_total_MeV_85dps": fmt_mp(G_tot_m),
                    "Gamma_bb_MeV_85dps": fmt_mp(G_bb_m),
                    "BR_bb_pct": fmt_mp(G_bb_m / G_tot_m * 100, 8),
                    "Gamma_WW_3body_MeV_85dps": fmt_mp(G_WW_m),
                    "BR_WW_3body_pct": fmt_mp(G_WW_m / G_tot_m * 100, 8),
                    "Gamma_gg_MeV_85dps": fmt_mp(G_gg_m),
                    "BR_gg_pct": fmt_mp(G_gg_m / G_tot_m * 100, 8),
                    "Gamma_tautau_MeV_85dps": fmt_mp(G_tau_m),
                    "BR_tautau_pct": fmt_mp(G_tau_m / G_tot_m * 100, 8),
                    "Gamma_cc_MeV_85dps": fmt_mp(G_cc_m),
                    "BR_cc_pct": fmt_mp(G_cc_m / G_tot_m * 100, 8),
                    "Gamma_ZZ_3body_MeV_85dps": fmt_mp(G_ZZ_m),
                    "BR_ZZ_3body_pct": fmt_mp(G_ZZ_m / G_tot_m * 100, 8),
                    "Gamma_gamgam_keV_85dps": fmt_mp(G_gam_m * 1000),
                    "BR_gamgam_pct": fmt_mp(G_gam_m / G_tot_m * 100, 8),
                    "diphoton_A1_W": fmt_mp(AW_one_m, 10),
                    "diphoton_4over3_Ahalf_t": fmt_mp(At_em_m, 10),
                    "diphoton_sign_flip_boost_factor": fmt_mp(boost_m, 8),
                    "Gamma_t_Born_GeV_85dps": fmt_mp(Gt_born_m),
                    "Gamma_t_NNLO_EW_offshell_GeV_85dps": fmt_mp(Gt_nnlo_m),
                }

            # --- 3. Pillar 2 & 3: qou-d0g6 (F46) Baryon Octet/Decuplet via K_{W,W*} (ZERO Cloudy Bag!) ---
            inp = w_su3["qou_inputs_MeV"]
            MN_m, MN_a = mp.mpf(inp["M_N_85dps"]), arb(inp["M_N_85dps"])
            AB_m, AB_a = mp.mpf(inp["A_B_wave19_mc_85dps"]), arb(inp["A_B_wave19_mc_85dps"])
            xq_m, xq_a = mp.mpf(inp["x_q_wave19_mc_85dps"]), arb(inp["x_q_wave19_mc_85dps"])
            fpi_m, fpi_a = mp.mpf(inp["f_pi_hbar_q0_Mp_85dps"]), arb(inp["f_pi_hbar_q0_Mp_85dps"])

            bare_m = {b: mp.mpf(v["pred_MeV_85dps"]) for b, v in w_su3["arms"][0]["masses"].items()}
            bare_a = {b: arb(v["pred_MeV_85dps"]) for b, v in w_su3["arms"][0]["masses"].items()}
            dms_m, dms_a = bare_m["Lambda"] - MN_m, bare_a["Lambda"] - MN_a
            cloud_trip_m = {b: mp.mpf(w_su3["arms"][1]["masses"][b]["pred_MeV_85dps"]) - bare_m[b] for b in bare_m}
            cloud_trip_a = {b: arb(w_su3["arms"][1]["masses"][b]["pred_MeV_85dps"]) - bare_a[b] for b in bare_a}

            def eval_sz_dual(A_m_v, A_a_v, x_m_v, x_a_v, cl_m=None, cl_a=None):
                mm = {
                    "N": MN_m,
                    "Lambda": MN_m + dms_m,
                    "Sigma": MN_m + dms_m + mp.mpf(4) * A_m_v * (mp.mpf(1) - x_m_v),
                    "Xi": MN_m + mp.mpf(2) * dms_m + A_m_v * (mp.mpf(1) - x_m_v) * (mp.mpf(3) - x_m_v),
                    "Delta": MN_m + mp.mpf(6) * A_m_v,
                    "Sigma_star": MN_m + dms_m + mp.mpf(2) * A_m_v * (mp.mpf(2) + x_m_v),
                    "Xi_star": MN_m + mp.mpf(2) * dms_m + A_m_v * (mp.mpf(3) + mp.mpf(2) * x_m_v + x_m_v**2),
                    "Omega": MN_m + mp.mpf(3) * dms_m + mp.mpf(3) * A_m_v * (mp.mpf(1) + x_m_v**2),
                }
                ma = {
                    "N": MN_a,
                    "Lambda": MN_a + dms_a,
                    "Sigma": MN_a + dms_a + arb(4) * A_a_v * (arb(1) - x_a_v),
                    "Xi": MN_a + arb(2) * dms_a + A_a_v * (arb(1) - x_a_v) * (arb(3) - x_a_v),
                    "Delta": MN_a + arb(6) * A_a_v,
                    "Sigma_star": MN_a + dms_a + arb(2) * A_a_v * (arb(2) + x_a_v),
                    "Xi_star": MN_a + arb(2) * dms_a + A_a_v * (arb(3) + arb(2) * x_a_v + x_a_v**2),
                    "Omega": MN_a + arb(3) * dms_a + arb(3) * A_a_v * (arb(1) + x_a_v**2),
                }
                if cl_m is not None:
                    cNm, cNa = cl_m["N"], cl_a["N"]
                    for b in mm:
                        mm[b] = mm[b] + (cl_m[b] - cNm)
                        ma[b] = ma[b] + (cl_a[b] - cNa)
                return mm, ma

            baryon_arm_specs = [
                ("B0_bare_wave19", AB_m, AB_a, xq_m, xq_a, None, None),
                ("B1_bare_koszul_1_plus_Ksd", AB_m * (mp.mpf(1) + Ksd_m), AB_a * (arb(1) + Ksd_a), xq_m, xq_a, None, None),
                ("B2_bare_baryon_qdim3_over_3", AB_m * (q3_m / mp.mpf(3)), AB_a * (q3_a / arb(3)), xq_m, xq_a, None, None),
                ("B3_bare_koszul_skein_1_plus_h0sq", AB_m * (mp.mpf(1) + h0sq_m), AB_a * (arb(1) + h0sq_a), xq_m, xq_a, None, None),
                ("B4_bare_koszul_skein_and_x_q2_over_q3", AB_m * (mp.mpf(1) + h0sq_m), AB_a * (arb(1) + h0sq_a), q2_m / q3_m, q2_a / q3_a, None, None),
                ("B6_pure_algebraic_fpi_skein_q2_over_q3", fpi_m * (mp.mpf(1) + h0sq_m) / mp.mpf(2), fpi_a * (arb(1) + h0sq_a) / arb(2), q2_m / q3_m, q2_a / q3_a, None, None),
                ("B7_21807_static_tripole_baseline", AB_m, AB_a, xq_m, xq_a, cloud_trip_m, cloud_trip_a),
                ("B9_21807_tripole_plus_x_q2_over_q3", AB_m, AB_a, q2_m / q3_m, q2_a / q3_a, cloud_trip_m, cloud_trip_a),
                ("B10_21807_tripole_plus_Ksd_and_x_q2_over_q3", AB_m * (mp.mpf(1) + Ksd_m), AB_a * (arb(1) + Ksd_a), q2_m / q3_m, q2_a / q3_a, cloud_trip_m, cloud_trip_a),
            ]

            pdg_b = {k: mp.mpf(v) for k, v in COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024_and_CMS"]["baryons_isospin_avg_MeV"].items()}
            baryon_arms_out: dict[str, dict[str, object]] = {}
            baryon_diag_out: dict[str, dict[str, object]] = {}
            all_sz_gmo_pos = True

            for aid, Am, Aa, xm, xa, cm, ca in baryon_arm_specs:
                mm, ma = eval_sz_dual(Am, Aa, xm, xa, cm, ca)
                gmo_m = mp.mpf(2) * (mm["N"] + mm["Xi"]) - (mp.mpf(3) * mm["Lambda"] + mm["Sigma"])
                gmo_a = arb(2) * (ma["N"] + ma["Xi"]) - (arb(3) * ma["Lambda"] + ma["Sigma"])
                dn_m, dn_a = mm["Delta"] - mm["N"], ma["Delta"] - ma["N"]
                if cm is None and not (gmo_m > mp.mpf(0)):
                    all_sz_gmo_pos = False
                for b in ("Delta", "Omega"):
                    dual_pairs.append((f"{aid}_{b}", mm[b], ma[b]))
                dual_pairs.append((f"{aid}_GMO", gmo_m, gmo_a))
                dual_pairs.append((f"{aid}_DN", dn_m, dn_a))

                baryon_arms_out[aid] = {
                    "masses_MeV_85dps": {b: fmt_mp(mm[b]) for b in mm},
                    "Delta_minus_N_MeV_85dps": fmt_mp(dn_m),
                    "GMO_MeV_85dps": fmt_mp(gmo_m),
                }
                errs = {b: (mm[b] / pdg_b[b] - mp.mpf(1)) * mp.mpf(100) for b in mm if b != "N"}
                mean7 = sum(abs(e) for e in errs.values()) / mp.mpf(7)
                max7 = max(abs(e) for e in errs.values())
                baryon_diag_out[aid] = {
                    "mean_abs_rel_err_7baryons_pct": fmt_mp(mean7, 5),
                    "max_abs_rel_err_7baryons_pct": fmt_mp(max7, 5),
                    "Delta_MeV": fmt_mp(mm["Delta"], 7),
                    "Delta_rel_err_pct": fmt_mp(errs["Delta"], 5),
                    "Omega_MeV": fmt_mp(mm["Omega"], 7),
                    "Omega_rel_err_pct": fmt_mp(errs["Omega"], 5),
                    "Delta_minus_N_MeV": fmt_mp(dn_m, 7),
                    "GMO_MeV": fmt_mp(gmo_m, 6),
                }

            # --- 4. Dual-engine certification ---
            max_dual_diff = mp.mpf(0)
            max_arb_rad = arb(0)
            for _lbl, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical ordering & structural certificates (ZERO experimental targets!)
            structural_ok = (
                (mp.mpf(3) < mp.mpf(3) * (mp.mpf(1) + Ksd_m) < q3_m < mp.mpf(3) * (mp.mpf(1) + h0sq_m))
                and (mp.mpf(0) < stale_top_y < lr_top_y < mp.mpf(1))
                and (mp.mpf(2) < lr_diphoton_boost)
                and all_sz_gmo_pos
            )

            wb = WitnessBuilder(
                "higgs-top-widths-and-baryon-koszul",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.HiggsTopWidthsAndBaryonKoszulBridge: closed <0.25-sigma EW stack "
                "Higgs partial widths (bb, WW*, gg, tau, cc, ZZ*, gamgam destructive interference) & top "
                "width Gamma(t->Wb), plus qou-d0g6/F46 baryon octet/decuplet Koszul skein-loop hyperfine "
                "dressing & positive-square GMO obstruction (0 measurement gates, selected='none', fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of all 3 algebraic pillars of HiggsTopWidthsAndBaryonKoszulBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source="Max relative discrepancy across all 73 pure derived quantities (120-dps Arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source="Max certified relative FLINT Arb ball radius across all 73 pure derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="3 < 3(1+K_sd) < [3]_q < 3(1+h0^2), top y monotonicity, >2x diphoton sign-flip boost, all bare SZ GMO > 0",
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "flint_dps": FLINT_DPS,
                    "work_dps_mpmath": WORK_DPS,
                    "output_dps": OUT_DPS,
                },
            )
            wb.add_data("sympy_certifications", sym_checks)
            wb.add_data("pillar1_higgs_and_top_widths_by_ew_stack_85dps", ew_stack_results)
            wb.add_data("pillar2_and_3_baryon_koszul_arms_85dps", baryon_arms_out)
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_closed_LR_higgs_and_top_vs_LHCHWG_PDG24": {
                        "Gamma_H_total_MeV": ew_stack_results["closed_QOU_LR_doublet"]["Gamma_H_total_MeV_85dps"][:10],
                        "BR_bb_pct": ew_stack_results["closed_QOU_LR_doublet"]["BR_bb_pct"],
                        "BR_WW_3body_pct": ew_stack_results["closed_QOU_LR_doublet"]["BR_WW_3body_pct"],
                        "BR_gg_pct": ew_stack_results["closed_QOU_LR_doublet"]["BR_gg_pct"],
                        "BR_tautau_pct": ew_stack_results["closed_QOU_LR_doublet"]["BR_tautau_pct"],
                        "BR_cc_pct": ew_stack_results["closed_QOU_LR_doublet"]["BR_cc_pct"],
                        "BR_ZZ_3body_pct": ew_stack_results["closed_QOU_LR_doublet"]["BR_ZZ_3body_pct"],
                        "Gamma_gamgam_keV": ew_stack_results["closed_QOU_LR_doublet"]["Gamma_gamgam_keV_85dps"][:8],
                        "diphoton_sign_flip_boost": ew_stack_results["closed_QOU_LR_doublet"]["diphoton_sign_flip_boost_factor"],
                        "Gamma_t_NNLO_GeV": ew_stack_results["closed_QOU_LR_doublet"]["Gamma_t_NNLO_EW_offshell_GeV_85dps"][:8],
                        "Gamma_t_pull_PDG_sigma": fmt_mp(
                            (mp.mpf(ew_stack_results["closed_QOU_LR_doublet"]["Gamma_t_NNLO_EW_offshell_GeV_85dps"]) - mp.mpf("1.42"))
                            / mp.mpf("0.15"),
                            5,
                        ),
                        "Gamma_t_pull_CMS_sigma": fmt_mp(
                            (mp.mpf(ew_stack_results["closed_QOU_LR_doublet"]["Gamma_t_NNLO_EW_offshell_GeV_85dps"]) - mp.mpf("1.36"))
                            / mp.mpf("0.11"),
                            5,
                        ),
                    },
                    "diagnostic_baryon_koszul_arms_vs_PDG24": baryon_diag_out,
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, max_dual={fmt_mp(max_dual_diff, 6)}, "
                    f"max_rad={max_arb_rad.mid().str(6, radius=False)}, structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] Closed LR Higgs/Top: {wb.data['comparison_boundary_experimental']['diagnostic_closed_LR_higgs_and_top_vs_LHCHWG_PDG24']}")
                print(f"[DRY-RUN] Baryon B3 (zero-cloud skein): {baryon_diag_out['B3_bare_koszul_skein_1_plus_h0sq']}")
                print(f"[DRY-RUN] Baryon B6 (pure algebraic):   {baryon_diag_out['B6_pure_algebraic_fpi_skein_q2_over_q3']}")
                print(f"[DRY-RUN] Baryon B10 (tripole+Ksd+q23): {baryon_diag_out['B10_21807_tripole_plus_Ksd_and_x_q2_over_q3']}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
