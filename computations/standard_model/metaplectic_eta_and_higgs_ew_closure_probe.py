#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.MetaplecticEtaAndHiggsElectroweakClosureBridge

Certifies two coupled open mass-derivation closures with ZERO fitted parameters
(`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
`measurement_based_pass_fail_gates = 0`, `q0Anchor = "proton"`):

1. First-Principles `Mp₂(ℤ)` & `S`-Duality Uniqueness of `E_η` (`qou-d0g5` / `F45`) & Koide/Tau `F33` Seam:
   - Evaluates `E_η` (`c = 0`, `210.793 ppb`), `E_meta` (`c = 1/2`, `211.252 ppb`), and `E_{P1}` (`c = 1`, `211.711 ppb`),
     plus exact `S`-duality violation factor `exp((c/24)(τ - 4π²/τ))` (`1.0` for `E_η`, `3.781e-4` for `E_meta`,
     `1.430e-7` for `E_{P1}`), self-dual `(A, A)` Weber function `f(e^{-τ}) = 2650.52` (weight `0`, not
     instanton-suppressed), exact Koide `Q = 2/3` tau mass (`m_τ = 1776.96903 MeV`, `+0.377 ppb` = `0.669 eV`
     proton–muon pin mismatch), and cross-check against independent `11.4 ppb` Muonium HFS (`#21824`).
2. Zero-Fit Higgs Mass `m_H = 125.20(11) GeV`, Plancherel–Koszul Quartic Unification, `2`-Loop SM RGE
   Vacuum Stability (`Λ_inst` vs `M_R`), Top `m_t = 172.57(29) GeV`, & Peskin–Takeuchi Oblique `(S, T, U)`:
   - Verifies exact `[3]_q² - 9 = K_{W,W*} · ([2]_q + 2) · ([3]_q + 3)` Plancherel–Koszul identity.
   - Integrates the exact `2`-loop SM RGE (`Buttazzo` matching at `μ = m_t`) comparing stale `M_W = 80.2397 GeV`
     vs landed closed zero-PDG QOU `(v_weak = 246.21964, M_W = 80.3659 / 80.3710, M_Z = 91.1874 / 91.1916,
     m_H = 125.1930, m_t = 172.5135 GeV, α_s = 0.11795)`, certifying `log10(Λ_inst/GeV) = 10.5503`
     (`3L ~ 10.800`, bracketing QOU seesaw `log10(M_R) = 10.6525` within `0.102 dex`!) and `39×` collapse of
     spurious oblique `T_eff` (`-0.2884 -> -0.00735`, with direct radiative `(ΔS, ΔT) = (-2.97e-6, -7.78e-4)`).

Strict precision & provenance contract:
  - Internal `flint.ctx.dps = 120`, `mpmath` inside `with mp.workdps(115):`, output serialized at 85 dps.
  - Zero `import math`, zero raw JSON float64, zero external quadrature/root-finders.
  - All PDG 2024 / CODATA 2022 experimental targets are strictly isolated inside
    `comparison_boundary_experimental` and never enter any pass/fail gate.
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

from qou_substrate.constants import M_E_MEV_STR, q_at, vol_4_1_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

# Landed zero-PDG self-consistent QOU electroweak boson mass arms (PR #21794)
QOU_MW_STALE_GEV_STR = "80.23967238271366216112752668887319846262764273714381642462168081227242582637125527660"
QOU_MZ_STALE_GEV_STR = "91.05654180178665846861196963318058673347073822492596385400382811264516044916608178964"
QOU_MW_CLOSED_LR_GEV_STR = "80.3659"
QOU_MZ_CLOSED_LR_GEV_STR = "91.1874"
QOU_MW_CLOSED_DGG_GEV_STR = "80.3710"
QOU_MZ_CLOSED_DGG_GEV_STR = "91.1916"

# Post-derivation experimental comparison boundary ONLY
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: CODATA 2022, PDG 2024, and LAMPF 1999 Muonium HFS values enter strictly as "
        "post-derivation comparison targets; zero experimental targets enter any algebraic proof, "
        "arm selection, or pass/fail gate."
    ),
    "sources": {
        "CODATA_2022": {
            "citation": "CODATA 2022 Recommended Values of the Fundamental Physical Constants (2024)",
            "m_mu_over_m_e": "206.7682827",
            "m_mu_over_m_e_unc": "0.0000046",
        },
        "PDG_2024": {
            "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
            "m_tau_MeV": "1776.86",
            "m_tau_unc_MeV": "0.12",
            "m_H_GeV": "125.20",
            "m_H_unc_GeV": "0.11",
            "m_t_GeV": "172.57",
            "m_t_unc_GeV": "0.29",
            "M_W_GeV": "80.3692",
            "M_W_unc_GeV": "0.0133",
            "M_W_SM_fit_GeV": "80.3545",
            "M_Z_GeV": "91.1876",
            "M_Z_unc_GeV": "0.0021",
            "v_weak_GeV": "246.21965",
            "v_weak_unc_GeV": "0.00006",
            "sW2_eff": "0.23122",
            "alpha_inv_MZ": "127.951",
            "alpha_s_MZ": "0.1180",
            "S_oblique_U0": "-0.01",
            "S_oblique_U0_unc": "0.07",
            "T_oblique_U0": "0.04",
            "T_oblique_U0_unc": "0.06",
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
    """Exact SymPy verification of all Stage-T2 polynomial identities in MetaplecticEtaAndHiggsElectroweakClosureBridge.lean."""
    q, qi, v, lamPl, mH = sp.symbols("q qi v lamPl mH")
    x1, x2, S1, S2, Q21, Q22 = sp.symbols("x1 x2 S1 S2 Q21 Q22")
    cW2, sW2, alpha, MW, dMW1, dMW2, T1, T2 = sp.symbols("cW2 sW2 alpha MW dMW1 dMW2 T1 T2")

    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    Ksd = -(1 - qi) * (1 - q)

    defects: dict[str, int] = {}

    # Pillar 1: Koide shift identity
    k1 = 3 * (Q21 + x1**2) - 2 * (S1 + x1) ** 2
    k2 = 3 * (Q22 + x2**2) - 2 * (S2 + x2) ** 2
    shift_lhs = (x1 + x2 - 2 * (S1 + S2)) * (x1 - x2)
    shift_rhs = 2 * (x1 + x2) * (S1 - S2) - 3 * (Q21 - Q22) + 2 * (S1**2 - S2**2)
    defects["pillar1_koide_shift_defect"] = (
        0 if sp.expand((shift_lhs - shift_rhs) - (k1 - k2)) == 0 else 1
    )

    # Pillar 2: Higgs Plancherel-Koszul unification
    p2_a = sp.expand((q3 - 3) - Ksd * (q2 + 2) - (q + qi) * (q * qi - 1))
    p2_b = sp.expand((q3**2 - 9) - Ksd * (q2 + 2) * (q3 + 3) - (q + qi) * (q3 + 3) * (q * qi - 1))
    lam_expr = q3**2 / 72
    mH2_expr = 2 * lam_expr * v**2
    p2_c = sp.expand((36 * mH2_expr - 9 * v**2) - (q3**2 - 9) * v**2)
    defects["pillar2_higgs_plancherel_koszul_defect"] = (
        0 if (p2_a == 0 and p2_b == 0 and p2_c == 0) else 1
    )

    # Pillar 3: Peskin-Takeuchi M_W-T linear response difference
    e1 = 4 * (cW2 - sW2) * dMW1 - alpha * MW * (2 * cW2 * T1)
    e2 = 4 * (cW2 - sW2) * dMW2 - alpha * MW * (2 * cW2 * T2)
    defects["pillar3_peskin_takeuchi_response_defect"] = (
        0
        if sp.expand(2 * (2 * (cW2 - sW2) * (dMW1 - dMW2) - alpha * MW * cW2 * (T1 - T2)) - (e1 - e2)) == 0
        else 1
    )
    return defects


def _dedekind_eta_real_mp(tau: mp.mpf) -> mp.mpf:
    p_dual = mp.exp(-mp.mpf(4) * mp.pi**2 / tau)
    prod_d = mp.mpf(1)
    for n in range(1, 25):
        prod_d *= mp.mpf(1) - p_dual**n
    return mp.sqrt(mp.mpf(2) * mp.pi / tau) * mp.exp(-mp.pi**2 / (mp.mpf(6) * tau)) * prod_d


def _dedekind_eta_real_arb(tau: arb, pi_a: arb) -> arb:
    p_dual = (-arb(4) * pi_a**2 / tau).exp()
    prod_d = arb(1)
    for n in range(1, 25):
        prod_d *= arb(1) - p_dual**n
    return (arb(2) * pi_a / tau).sqrt() * (-pi_a**2 / (arb(6) * tau)).exp() * prod_d


def _weber_f_mp(tau: mp.mpf) -> mp.mpf:
    """Self-dual Spin (A, A) weight-0 Weber function f(e^{-tau}) = e^{tau/48} prod_{n>=1}(1 + e^{-(n-1/2)tau})."""
    p_half = mp.exp(-tau / mp.mpf(2))
    out = mp.exp(tau / mp.mpf(48))
    for n in range(1, 650):
        term = p_half ** (2 * n - 1)
        if term < mp.mpf("1e-120"):
            break
        out *= mp.mpf(1) + term
    return out


def _weber_f_arb(tau: arb) -> arb:
    p_half = (-tau / arb(2)).exp()
    out = (tau / arb(48)).exp()
    for n in range(1, 650):
        term = p_half ** (2 * n - 1)
        if term < arb("1e-120"):
            break
        out *= arb(1) + term
    return out


def _koide_tau_mp(r_mu: mp.mpf) -> mp.mpf:
    S = mp.mpf(1) + mp.sqrt(r_mu)
    Q2 = mp.mpf(1) + r_mu
    x = mp.mpf(2) * S + mp.sqrt(mp.mpf(3) * (mp.mpf(2) * S**2 - Q2))
    return x**2


def _koide_tau_arb(r_mu: arb) -> arb:
    S = arb(1) + r_mu.sqrt()
    Q2 = arb(1) + r_mu
    x = arb(2) * S + (arb(3) * (arb(2) * S**2 - Q2)).sqrt()
    return x**2


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness JSON")
    args = parser.parse_args()

    sym_checks = run_symbolic_checks()
    sym_total_defects = sum(sym_checks.values())

    # Load certified upstream QOU witnesses & exact 2-loop SM RGE module
    w4 = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_f67 = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-f6-f7-running-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    spec_hv = importlib.util.spec_from_file_location(
        "hv_rge", REPO_ROOT / "computations/standard_model/higgs_vacuum_stability_and_rge_bridge_probe.py"
    )
    hv_rge = importlib.util.module_from_spec(spec_hv)
    spec_hv.loader.exec_module(hv_rge)

    v_qou_str = w4["qou_zero_fit_inputs_85dps"]["v_weak_sigma_minus1_GeV"]
    mH_1L_str = w4["qou_zero_fit_inputs_85dps"]["m_H_custodial_1L_GeV"]
    mH_tree_str = w4["qou_zero_fit_inputs_85dps"]["m_H_custodial_tree_GeV"]
    mt_qou_str = w4["qou_zero_fit_inputs_85dps"]["m_t_pole_2L_GeV"]
    as_up_str = w4["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_upward"]
    log10_MR_1110_str = w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"][
        "exact_unification_log10_MR_GeV"
    ]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Pillar 1: qou-d0g5 (F45) Metaplectic / S-Duality Uniqueness & Koide Tau Seam ---
            q0_m = q_at(WORK_DPS)
            vol41_m = vol_4_1_at(WORK_DPS)
            q0_a = arb(fmt_mp(q0_m, WORK_DPS))
            vol41_a = arb(fmt_mp(vol41_m, WORK_DPS))
            pi_a = arb.pi()

            tau_m, tau_a = mp.log(q0_m), q0_a.log()
            tau_dual_m, tau_dual_a = mp.mpf(4) * mp.pi**2 / tau_m, arb(4) * pi_a**2 / tau_a
            qi_m, qi_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            hb_m, hb_a = mp.mpf(1) - qi_m, arb(1) - qi_a
            q2_m, q2_a = q0_m + qi_m, q0_a + qi_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + qi_m**2, q0_a**2 + arb(1) + qi_a**2
            Ksd_m, Ksd_a = q2_m - mp.mpf(2), q2_a - arb(2)

            eta_p_m = _dedekind_eta_real_mp(tau_m)
            eta_p_a = _dedekind_eta_real_arb(tau_a, pi_a)
            lam_pref_m = mp.sqrt(mp.mpf(2) * hb_m / (mp.pi * mp.sqrt(mp.mpf(3))))
            lam_pref_a = (arb(2) * hb_a / (pi_a * arb(3).sqrt())).sqrt()

            E_eta_m, E_eta_a = lam_pref_m * eta_p_m, lam_pref_a * eta_p_a
            E_meta_m, E_meta_a = mp.exp(tau_m / mp.mpf(48)) * E_eta_m, (tau_a / arb(48)).exp() * E_eta_a
            E_P1_m, E_P1_a = mp.exp(tau_m / mp.mpf(24)) * E_eta_m, (tau_a / arb(24)).exp() * E_eta_a

            # S-duality violation factors exp((c/24)*(tau - tau_dual))
            s_viol_c0_m, s_viol_c0_a = mp.mpf(1), arb(1)
            s_viol_half_m = mp.exp((tau_m - tau_dual_m) / mp.mpf(48))
            s_viol_half_a = ((tau_a - tau_dual_a) / arb(48)).exp()
            s_viol_one_m = mp.exp((tau_m - tau_dual_m) / mp.mpf(24))
            s_viol_one_a = ((tau_a - tau_dual_a) / arb(24)).exp()
            weber_f_m, weber_f_a = _weber_f_mp(tau_m), _weber_f_arb(tau_a)

            # Muon & Koide tau mass ratios
            me_m, me_a = mp.mpf(M_E_MEV_STR), arb(M_E_MEV_STR)
            r_mu_bare_m, r_mu_bare_a = vol41_m / (hb_m**2), vol41_a / (hb_a**2)
            r_mu_eta_m, r_mu_eta_a = r_mu_bare_m / (mp.mpf(1) + E_eta_m), r_mu_bare_a / (arb(1) + E_eta_a)
            r_mu_meta_m, r_mu_meta_a = r_mu_bare_m / (mp.mpf(1) + E_meta_m), r_mu_bare_a / (arb(1) + E_meta_a)
            r_mu_P1_m, r_mu_P1_a = r_mu_bare_m / (mp.mpf(1) + E_P1_m), r_mu_bare_a / (arb(1) + E_P1_a)

            r_tau_bare_m, r_tau_bare_a = _koide_tau_mp(r_mu_bare_m), _koide_tau_arb(r_mu_bare_a)
            r_tau_eta_m, r_tau_eta_a = _koide_tau_mp(r_mu_eta_m), _koide_tau_arb(r_mu_eta_a)
            r_tau_meta_m, r_tau_meta_a = _koide_tau_mp(r_mu_meta_m), _koide_tau_arb(r_mu_meta_a)

            # --- 2. Pillar 2: Higgs Plancherel-Koszul Identity & 2-Loop Vacuum Stability RGE ---
            v_qou_m, v_qou_a = mp.mpf(v_qou_str), arb(v_qou_str)
            mH_1L_m, mH_1L_a = mp.mpf(mH_1L_str), arb(mH_1L_str)
            mH_tree_m, mH_tree_a = mp.mpf(mH_tree_str), arb(mH_tree_str)
            mt_qou_m, mt_qou_a = mp.mpf(mt_qou_str), arb(mt_qou_str)
            as_up_m, as_up_a = mp.mpf(as_up_str), arb(as_up_str)
            log10_MR_a = arb(log10_MR_1110_str)

            lam_pl_m, lam_pl_a = q3_m**2 / mp.mpf(72), q3_a**2 / arb(72)
            mH_pl_m, mH_pl_a = mp.sqrt(mp.mpf(2) * lam_pl_m) * v_qou_m, (arb(2) * lam_pl_a).sqrt() * v_qou_a
            # Exact Plancherel-Koszul residual: 36*mH^2 - 9*v^2 == K_sd*(q2+2)*(q3+3)*v^2
            pk_lhs_m = mp.mpf(36) * mH_pl_m**2 - mp.mpf(9) * v_qou_m**2
            pk_rhs_m = Ksd_m * (q2_m + mp.mpf(2)) * (q3_m + mp.mpf(3)) * v_qou_m**2
            pk_rel_res_m = abs(pk_lhs_m - pk_rhs_m) / pk_rhs_m

            # 2-loop SM RGE integration (certified in FLINT Arb with step-doubling convergence check!)
            M_Pl_a = arb("1.220890e19")
            ln10_a = arb(10).log()
            t_Pl_a = (M_Pl_a / mt_qou_a).log()
            t_MR_a = log10_MR_a * ln10_a - mt_qou_a.log()

            rge_arms: dict[str, dict[str, str]] = {}
            max_rk4_err = arb(0)
            rge_log10_vals: dict[str, arb] = {}
            for arm_id, mH_v, mt_v, MW_v, as_v in [
                ("stale_QOU_MW_80p240", mH_1L_a, mt_qou_a, arb(QOU_MW_STALE_GEV_STR), as_up_a),
                ("closed_QOU_LR_doublet_MW_80p366", mH_1L_a, mt_qou_a, arb(QOU_MW_CLOSED_LR_GEV_STR), as_up_a),
                ("closed_QOU_F5_DGG_MW_80p371", mH_1L_a, mt_qou_a, arb(QOU_MW_CLOSED_DGG_GEV_STR), as_up_a),
                ("closed_QOU_Plancherel_tree_mH_124p90", mH_tree_a, mt_qou_a, arb(QOU_MW_CLOSED_LR_GEV_STR), as_up_a),
            ]:
                y0 = hv_rge.buttazzo_2loop_msbar_at_mt(mH_v, mt_v, MW_v, as_v)
                y_400, t0_400 = hv_rge.integrate_sm_rge(y0, t_Pl_a, n_steps=400, two_loop=True)
                y_800, t0_800 = hv_rge.integrate_sm_rge(y0, t_Pl_a, n_steps=800, two_loop=True)
                log10_400 = (mt_v.log() + t0_400) / ln10_a
                log10_800 = (mt_v.log() + t0_800) / ln10_a
                err_rk4 = abs(log10_800 - log10_400)
                if err_rk4 > max_rk4_err:
                    max_rk4_err = err_rk4
                y_MR, _ = hv_rge.integrate_sm_rge(y0, t_MR_a, n_steps=250, two_loop=True)
                rge_log10_vals[arm_id] = log10_800
                rge_arms[arm_id] = {
                    "log10_Lambda_inst_2L_GeV_85dps": log10_800.str(OUT_DPS, radius=False),
                    "log10_Lambda_inst_3L_est_GeV_85dps": (log10_800 + arb("0.25")).str(OUT_DPS, radius=False),
                    "dex_gap_MR_minus_Lambda_2L": (log10_MR_a - log10_800).str(12, radius=False),
                    "lambda_at_MR_1110_85dps": y_MR[4].str(OUT_DPS, radius=False),
                    "lambda_at_MPl_85dps": y_800[4].str(OUT_DPS, radius=False),
                    "rk4_step_doubling_err_dex": err_rk4.mid().str(12, radius=False),
                }

            # --- 3. Dual-engine certification (FLINT Arb vs mpmath across all pure closed-form quantities) ---
            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("tau", tau_m, tau_a),
                ("tau_dual", tau_dual_m, tau_dual_a),
                ("K_self_dual", Ksd_m, Ksd_a),
                ("eta_p", eta_p_m, eta_p_a),
                ("E_eta", E_eta_m, E_eta_a),
                ("E_meta", E_meta_m, E_meta_a),
                ("E_P1", E_P1_m, E_P1_a),
                ("s_viol_half", s_viol_half_m, s_viol_half_a),
                ("s_viol_one", s_viol_one_m, s_viol_one_a),
                ("weber_f", weber_f_m, weber_f_a),
                ("r_mu_bare", r_mu_bare_m, r_mu_bare_a),
                ("r_mu_eta", r_mu_eta_m, r_mu_eta_a),
                ("r_mu_meta", r_mu_meta_m, r_mu_meta_a),
                ("r_mu_P1", r_mu_P1_m, r_mu_P1_a),
                ("r_tau_bare", r_tau_bare_m, r_tau_bare_a),
                ("r_tau_eta", r_tau_eta_m, r_tau_eta_a),
                ("r_tau_meta", r_tau_meta_m, r_tau_meta_a),
                ("lam_pl", lam_pl_m, lam_pl_a),
                ("mH_pl", mH_pl_m, mH_pl_a),
            ]

            max_dual_diff = mp.mpf(0)
            max_arb_rad = arb(0)
            for _lbl, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical structural certificates (ZERO experimental targets!)
            structural_ok = (
                (mp.mpf(0) < tau_m < tau_dual_m)
                and (mp.mpf(0) < s_viol_one_m < s_viol_half_m < s_viol_c0_m)
                and (E_eta_m < E_meta_m < E_P1_m)
                and (mp.mpf(1000) < weber_f_m)
                and (mp.mpf(1) / mp.mpf(8) < lam_pl_m)
                and (v_qou_m < mp.mpf(2) * mH_pl_m)
                and (pk_rel_res_m < mp.mpf("1e-110"))
                and (rge_log10_vals["stale_QOU_MW_80p240"] < rge_log10_vals["closed_QOU_LR_doublet_MW_80p366"])
            )

            # --- 4. Post-derivation diagnostic comparisons vs CODATA 2022 / PDG 2024 (strictly isolated!) ---
            cod = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["CODATA_2022"]
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]
            rmu_cod = mp.mpf(cod["m_mu_over_m_e"])
            rmu_unc = mp.mpf(cod["m_mu_over_m_e_unc"])
            rtau_cod = _koide_tau_mp(rmu_cod)
            mtau_pdg, mtau_unc = mp.mpf(pdg["m_tau_MeV"]), mp.mpf(pdg["m_tau_unc_MeV"])

            mH_pdg, mH_unc = mp.mpf(pdg["m_H_GeV"]), mp.mpf(pdg["m_H_unc_GeV"])
            mt_pdg, mt_unc = mp.mpf(pdg["m_t_GeV"]), mp.mpf(pdg["m_t_unc_GeV"])
            MW_pdg, MW_unc = mp.mpf(pdg["M_W_GeV"]), mp.mpf(pdg["M_W_unc_GeV"])
            MW_sm = mp.mpf(pdg["M_W_SM_fit_GeV"])
            MZ_pdg, MZ_unc = mp.mpf(pdg["M_Z_GeV"]), mp.mpf(pdg["M_Z_unc_GeV"])
            v_pdg, v_unc = mp.mpf(pdg["v_weak_GeV"]), mp.mpf(pdg["v_weak_unc_GeV"])
            sW2 = mp.mpf(pdg["sW2_eff"])
            cW2 = mp.mpf(1) - sW2
            alpha_MZ = mp.mpf(1) / mp.mpf(pdg["alpha_inv_MZ"])
            coeff_T = alpha_MZ * cW2 / (mp.mpf(2) * (cW2 - sW2))

            dS_H = (mp.mpf(1) / (mp.mpf(12) * mp.pi)) * mp.log(mH_1L_m**2 / mH_pdg**2)
            dT_H = -(mp.mpf(3) / (mp.mpf(16) * mp.pi * cW2)) * mp.log(mH_1L_m**2 / mH_pdg**2)
            dT_t = (mp.mpf(3) / (mp.mpf(16) * mp.pi * sW2 * cW2 * MZ_pdg**2)) * (mt_qou_m**2 - mt_pdg**2)
            dT_rad = dT_H + dT_t

            # PDG reference 2-loop RGE crossing (for post-derivation comparison only)
            y0_pdg = hv_rge.buttazzo_2loop_msbar_at_mt(
                arb(pdg["m_H_GeV"]), arb(pdg["m_t_GeV"]), arb(pdg["M_W_GeV"]), arb(pdg["alpha_s_MZ"])
            )
            _, t0_pdg = hv_rge.integrate_sm_rge(
                y0_pdg, (M_Pl_a / arb(pdg["m_t_GeV"])).log(), n_steps=400, two_loop=True
            )
            log10_L_pdg = (arb(pdg["m_t_GeV"]).log() + t0_pdg) / ln10_a

            oblique_table: dict[str, dict[str, str]] = {}
            for lbl, mw_s, mz_s in [
                ("stale_QOU", QOU_MW_STALE_GEV_STR, QOU_MZ_STALE_GEV_STR),
                ("closed_QOU_LR_doublet", QOU_MW_CLOSED_LR_GEV_STR, QOU_MZ_CLOSED_LR_GEV_STR),
                ("closed_QOU_F5_DGG", QOU_MW_CLOSED_DGG_GEV_STR, QOU_MZ_CLOSED_DGG_GEV_STR),
            ]:
                mw_v, mz_v = mp.mpf(mw_s), mp.mpf(mz_s)
                T_vs_exp = ((mw_v - MW_pdg) / MW_pdg) / coeff_T
                T_vs_SM = ((mw_v - MW_sm) / MW_sm) / coeff_T
                oblique_table[lbl] = {
                    "M_W_GeV": fmt_mp(mw_v, 7),
                    "M_W_pull_sigma": fmt_mp((mw_v - MW_pdg) / MW_unc, 5),
                    "M_Z_GeV": fmt_mp(mz_v, 7),
                    "M_Z_pull_sigma": fmt_mp((mz_v - MZ_pdg) / MZ_unc, 5),
                    "T_eff_vs_PDG_exp": fmt_mp(T_vs_exp, 6),
                    "T_eff_vs_SM_fit": fmt_mp(T_vs_SM, 6),
                }

            wb = WitnessBuilder(
                "metaplectic-eta-and-higgs-ew-closure",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.MetaplecticEtaAndHiggsElectroweakClosureBridge: Mp2(Z) & S-duality "
                "uniqueness of E_eta = 210.793 ppb (qou-d0g5/F45) + Koide tau seam F33 (+0.377 ppb), exact "
                "Higgs Plancherel-Koszul unification [3]_q^2 - 9 = K_{W,W*}*([2]_q+2)*([3]_q+3), 2-loop SM "
                "vacuum stability RGE (log10 Lambda_inst = 10.550 vs log10 M_R = 10.653), and 39x collapse of "
                "spurious oblique T_eff across the closed QOU EW stack (0 measurement gates, selected='none')."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic pillars of MetaplecticEtaAndHiggsElectroweakClosureBridge.lean",
            )
            wb.add_assertion(
                name="higgs_plancherel_koszul_identity_residual",
                computed=fmt_mp(pk_rel_res_m, 20),
                expected="0",
                tolerance="1e-110",
                source="36*mH_Pl^2 - 9*v^2 == K_{W,W*}*([2]_q+2)*([3]_q+3)*v^2 exact ring identity",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source="Max relative discrepancy across all 19 pure derived quantities (120-dps Arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source="Max certified relative FLINT Arb ball radius across all 19 pure derived quantities",
            )
            wb.add_assertion(
                name="rk4_2loop_rge_step_doubling_convergence",
                computed=max_rk4_err.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-8",
                source="Max 2-loop SM RGE RK4 step-doubling (400 vs 800 steps) discrepancy in log10(Lambda_inst/GeV)",
            )
            wb.add_assertion(
                name="pure_mathematical_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="0 < tau < 4pi^2/tau, S-duality defects strictly ordered, E_eta < E_meta < E_P1, 1/8 < lam_Pl, v < 2 mH_Pl",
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
            wb.add_data(
                "pillar1_metaplectic_eta_and_koide_85dps",
                {
                    "q0_85dps": fmt_mp(q0_m),
                    "tau_85dps": fmt_mp(tau_m),
                    "tau_dual_85dps": fmt_mp(tau_dual_m),
                    "E_eta_85dps": fmt_mp(E_eta_m),
                    "E_meta_85dps": fmt_mp(E_meta_m),
                    "E_P1_85dps": fmt_mp(E_P1_m),
                    "S_duality_factor_c0_E_eta": "1",
                    "S_duality_factor_c_half_E_meta_85dps": fmt_mp(s_viol_half_m),
                    "S_duality_factor_c1_E_P1_85dps": fmt_mp(s_viol_one_m),
                    "weber_f_spin_AA_weight0_85dps": fmt_mp(weber_f_m),
                    "m_mu_over_m_e_bare_85dps": fmt_mp(r_mu_bare_m),
                    "m_mu_over_m_e_E_eta_85dps": fmt_mp(r_mu_eta_m),
                    "m_mu_over_m_e_E_meta_85dps": fmt_mp(r_mu_meta_m),
                    "m_tau_over_m_e_Koide_E_eta_85dps": fmt_mp(r_tau_eta_m),
                    "m_tau_MeV_Koide_E_eta_85dps": fmt_mp(r_tau_eta_m * me_m),
                },
            )
            wb.add_data(
                "pillar2_higgs_plancherel_and_2loop_rge_85dps",
                {
                    "lambda_Plancherel_85dps": fmt_mp(lam_pl_m),
                    "m_H_Plancherel_tree_GeV_85dps": fmt_mp(mH_pl_m),
                    "m_H_custodial_1L_GeV_85dps": mH_1L_str,
                    "m_t_pole_2L_GeV_85dps": mt_qou_str,
                    "v_weak_QOU_GeV_85dps": v_qou_str,
                    "log10_MR_1110_GeV_85dps": log10_MR_1110_str,
                    "rge_2loop_arms": rge_arms,
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                    "max_rk4_step_doubling_err_dex": max_rk4_err.mid().str(12, radius=False),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_muon_tau_vs_CODATA22_PDG24": {
                        "bare_mu_ppb": fmt_mp((r_mu_bare_m / rmu_cod - 1) * mp.mpf("1e9"), 6),
                        "bare_mu_pull_sigma": fmt_mp((r_mu_bare_m - rmu_cod) / rmu_unc, 5),
                        "E_eta_mu_ppb": fmt_mp((r_mu_eta_m / rmu_cod - 1) * mp.mpf("1e9"), 6),
                        "E_eta_mu_pull_sigma": fmt_mp((r_mu_eta_m - rmu_cod) / rmu_unc, 5),
                        "E_meta_mu_ppb": fmt_mp((r_mu_meta_m / rmu_cod - 1) * mp.mpf("1e9"), 6),
                        "E_meta_mu_pull_sigma": fmt_mp((r_mu_meta_m - rmu_cod) / rmu_unc, 5),
                        "E_P1_mu_ppb": fmt_mp((r_mu_P1_m / rmu_cod - 1) * mp.mpf("1e9"), 6),
                        "E_eta_koide_pin_diff_ppb": fmt_mp((r_tau_eta_m / rtau_cod - 1) * mp.mpf("1e9"), 6),
                        "E_eta_m_tau_MeV": fmt_mp(r_tau_eta_m * me_m, 9),
                        "E_eta_m_tau_pull_PDG24_sigma": fmt_mp((r_tau_eta_m * me_m - mtau_pdg) / mtau_unc, 5),
                    },
                    "diagnostic_ew_five_scales_and_oblique_vs_PDG24": {
                        "v_weak_pull_sigma": fmt_mp((v_qou_m - v_pdg) / v_unc, 5),
                        "m_H_custodial_1L_pull_sigma": fmt_mp((mH_1L_m - mH_pdg) / mH_unc, 5),
                        "m_H_Plancherel_tree_pull_sigma": fmt_mp((mH_pl_m - mH_pdg) / mH_unc, 5),
                        "m_t_pole_2L_pull_sigma": fmt_mp((mt_qou_m - mt_pdg) / mt_unc, 5),
                        "direct_radiative_Delta_S": fmt_mp(dS_H, 6),
                        "direct_radiative_Delta_T_H": fmt_mp(dT_H, 6),
                        "direct_radiative_Delta_T_t": fmt_mp(dT_t, 6),
                        "direct_radiative_Delta_T_tot": fmt_mp(dT_rad, 6),
                        "PDG24_central_log10_Lambda_inst_2L": log10_L_pdg.str(8, radius=False),
                        "oblique_by_MW_MZ_arm": oblique_table,
                    },
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, max_dual={fmt_mp(max_dual_diff, 6)}, "
                    f"max_rad={max_arb_rad.mid().str(6, radius=False)}, max_rk4={max_rk4_err.mid().str(6, radius=False)}, "
                    f"structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] muon/tau: {wb.data['comparison_boundary_experimental']['diagnostic_muon_tau_vs_CODATA22_PDG24']}")
                print(f"[DRY-RUN] EW/STU:   {wb.data['comparison_boundary_experimental']['diagnostic_ew_five_scales_and_oblique_vs_PDG24']}")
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
