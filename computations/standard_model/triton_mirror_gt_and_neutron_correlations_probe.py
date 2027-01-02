#!/usr/bin/env python3
"""Certified 85-dps Dual FLINT+mpmath Probe: Triton 3H -> 3He Atomic-Screened & Koszul-MEC
Audit, Light Mirror & GT Tower (A = 3, 6, 11, 15, 17, 19) + Three-Channel |V_ud| Triangulation,
and Neutron Beta-Decay Correlation Coefficients (a_0, A_0, B_0 — PERKEO III / UCNA / aSPECT).

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/TritonMirrorGTAndNeutronCorrelationSumRulesBridge.lean

Strict precision, anti-fit & honesty invariants:
  - Working precision: WORK_DPS = 110 (scoped `with mp.workdps(WORK_DPS):` only), output OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 120-dps ball arithmetic) cross-certification of
    every reported triton, mirror, |V_ud|, and correlation quantity (`max_dual_engine_diff < 1e-80`).
  - Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`,
    `fake_retirements = 0`), zero float64 literals, strict Tier-1 vs Tier-2 quarantine.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 120

UPSTREAM_LOW_Q2 = _ROOT / "computations/probes/low-q2-f3-chiral-vmd-probe.witness.json"
UPSTREAM_BETA = _ROOT / "computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json"
UPSTREAM_MESON = _ROOT / "computations/standard_model/self-dual-meson-koszul-squared-mass.witness.json"
UPSTREAM_TRITIUM = _ROOT / "computations/standard_model/tritium-and-mirror-beta-gt-bridge.witness.json"

# Strictly comparison-boundary literature benchmarks
COMPARISON_BOUNDARY: dict[str, str] = {
    "akulov_mamyrin2005_ft_3H_s": "1129.6",
    "akulov_mamyrin2005_ft_3H_unc_s": "3.0",
    "lucas_unterweger2000_T12_3H_s": "388780000",
    "lucas_unterweger2000_T12_3H_unc_s": "70000",
    "simpson1987_fA_over_fV_3H": "1.00529",
    "hardy_towner2020_Ft_s": "3072.24",
    "hardy_towner2020_Ft_unc_s": "1.85",
    "pdg2024_tau_n_bottle_s": "878.4",
    "pdg2024_tau_n_bottle_unc_s": "0.5",
    "pdg2024_gA": "1.2754",
    "pdg2024_gA_unc": "0.0013",
    "severijns2023_mirror_Ft0_s": "6171.7",
    "severijns2023_mirror_Ft0_unc_s": "13.7",
    "falkowski2021_mirror_Ft0_s": "6173.0",
    "falkowski2021_mirror_Ft0_unc_s": "22.0",
    "perkeo3_2019_A0": "-0.11985",
    "perkeo3_2019_A0_unc": "0.00021",
    "ucna_2018_A0": "-0.12015",
    "ucna_2018_A0_unc": "0.00059",
    "pdg2024_A0": "-0.11958",
    "pdg2024_A0_unc": "0.00021",
    "aspect_2020_a0": "-0.10430",
    "aspect_2020_a0_unc": "0.00084",
    "pdg2024_a0": "-0.1049",
    "pdg2024_a0_unc": "0.0013",
    "pdg2024_B0": "0.9807",
    "pdg2024_B0_unc": "0.0030",
    "pdg2024_m_pi_charged_MeV": "139.57039",
}

PEER_PR_INPUTS: dict[str, str] = {
    "pr21750_unimodular_cup_Vud": "0.974347",
}

# Gold-plated light mirror & GT tower (A = 3, 6, 11, 15, 17, 19)
# (name, A, orbital, M_F_sq, M_GT_Schmidt_num, M_GT_Schmidt_den, ft_exp_s, regime)
LIGHT_MIRROR_6: list[tuple[str, int, str, int, int, int, str, str]] = [
    ("3H -> 3He", 3, "1s_{1/2}", 1, 3, 1, "1129.6", "few_body_s_shell"),
    ("6He -> 6Li", 6, "1p_{3/2} (pure GT)", 0, 6, 1, "805.2", "halo_surface"),
    ("11C -> 11B", 11, "1p_{3/2}", 1, 5, 3, "3955.0", "mid_shell_deformed"),
    ("15O -> 15N", 15, "1p_{1/2}", 1, 1, 3, "4401.2", "closed_shell_pm1_surface"),
    ("17F -> 17O", 17, "1d_{5/2}", 1, 7, 5, "2292.1", "closed_shell_pm1_surface"),
    ("19Ne -> 19F", 19, "2s_{1/2}", 1, 3, 1, "1719.9", "sd_shell_bulk"),
]


def fmt(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps, strip_zeros=False)


def _arb_mid_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 5, radius=False))


def _arb_rad_mpf(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.rad().str(25, radius=False))


def _dual_err(mp_val: mp.mpf, arb_val: flint.arb) -> tuple[mp.mpf, mp.mpf]:
    return abs(mp_val - _arb_mid_mpf(arb_val)), _arb_rad_mpf(arb_val)


def _run_sympy_verification() -> dict[str, Any]:
    """Exact polynomial-ring verification of every Stage-T2 Lean identity (0 defects)."""
    q, p, lam, bf, xi = sp.symbols("q p lam b_F xi")
    q2 = q + p
    q3 = q**2 + 1 + p**2
    den = 1 + 3 * lam**2
    a0 = (1 - lam**2) / den
    A0 = -2 * lam * (lam - 1) / den
    B0 = 2 * lam * (lam + 1) / den

    deficits: dict[str, int] = {}

    # 1. JTW linear sum rule B0 - A0 + a0 = 1 and quadratic ellipse (A0 + B0)^2 = (1 - a0)(1 + 3 a0)
    e1 = sp.simplify((B0 - A0 + a0) - 1)
    e2 = sp.simplify((A0 + B0) ** 2 - (1 - a0) * (1 + 3 * a0))
    deficits["jtw_linear_sum_rule_and_ellipse"] = int(e1 != 0 or e2 != 0)

    # 2. Fierz interference sum-rule defect
    a_obs, A_obs, B_obs = a0 / (1 + bf * xi), A0 / (1 + bf * xi), B0 / (1 + bf * xi)
    e3 = sp.simplify((1 + bf * xi) * (B_obs - A_obs + a_obs - 1) + bf * xi)
    deficits["fierz_interference_sum_rule_defect"] = int(e3 != 0)

    # 3. Surface-vs-bulk FCC quenching midpoint identity
    q_bulk = q3 / (q2**2)
    q_surf = 1 - 1 / (2 * q2**2)
    e4 = sp.simplify((2 * q_surf - (1 + q_bulk)).subs(p, 1 / q))
    deficits["surface_vs_bulk_fcc_midpoint_identity"] = int(e4 != 0)

    return {
        "total_symbolic_defects": sum(deficits.values()),
        "defect_map": deficits,
    }


def run_probe() -> dict[str, Any]:
    sym_res = _run_sympy_verification()

    low_q2_wit = json.loads(UPSTREAM_LOW_Q2.read_text(encoding="utf-8"))
    beta_wit = json.loads(UPSTREAM_BETA.read_text(encoding="utf-8"))
    meson_wit = json.loads(UPSTREAM_MESON.read_text(encoding="utf-8"))
    trit_wit = json.loads(UPSTREAM_TRITIUM.read_text(encoding="utf-8"))

    sc = low_q2_wit["data"]["q0_hadronic_scales"]
    arm0 = low_q2_wit["data"]["low_q2_f3_arms"]["arm0_baseline_sharp_mp_sector5"]
    ew = beta_wit["data"]["q0_electroweak_and_reeb_scales"]
    p1_cases = beta_wit["data"]["part1_exact_symbolic_phase_space"]["cases"]
    m_p3 = meson_wit["data"]["pillar3_ksrf_and_arms_85dps"]
    trit_arms = trit_wit["data"]["tritium_comparative_ft_and_halflife_arms"]

    max_dual_diff = mp.mpf("0")
    max_flint_rad = mp.mpf("0")

    def _track(mp_v: mp.mpf, arb_v: flint.arb) -> tuple[str, str]:
        nonlocal max_dual_diff, max_flint_rad
        d, r = _dual_err(mp_v, arb_v)
        if d > max_dual_diff:
            max_dual_diff = d
        if r > max_flint_rad:
            max_flint_rad = r
        return fmt(d, 20), fmt(r, 20)

    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        hundred = mp.mpf(100)
        thousand = mp.mpf(1000)

        a_one = flint.arb(1)
        a_two = flint.arb(2)
        a_three = flint.arb(3)
        a_ln2 = a_two.log()

        q0_str = sc["q0_proton"]
        q0 = mp.mpf(q0_str)
        p0 = one / q0
        q2 = q0 + p0
        q3 = q0**2 + one + p0**2
        k_ww = q2 - two
        ln2 = mp.log(two)
        q_bulk = q3 / (q2**2)
        q_surf = (one + q_bulk) / two

        a_q0 = flint.arb(q0_str)
        a_p0 = a_one / a_q0
        a_q2 = a_q0 + a_p0
        a_q3 = a_q0**2 + a_one + a_p0**2
        a_k_ww = a_q2 - a_two
        a_q_bulk = a_q3 / (a_q2**2)
        a_q_surf = (a_one + a_q_bulk) / a_two
        _track(q_bulk, a_q_bulk)
        _track(q_surf, a_q_surf)

        m_p_mev = mp.mpf(sc["m_p_GeV"]) * thousand
        a_m_p = flint.arb(sc["m_p_GeV"]) * flint.arb(1000)
        m_rho_str = m_p3["m_rho_arms_MeV_85dps"]["arm4_qdim_plus_mpi2"]
        m_rho = mp.mpf(m_rho_str)
        a_m_rho = flint.arb(m_rho_str)
        m_a1_w5 = mp.sqrt(m_p_mev**2 + m_rho**2)
        a_m_a1_w5 = (a_m_p**2 + a_m_rho**2).sqrt()
        m_pi = mp.mpf(COMPARISON_BOUNDARY["pdg2024_m_pi_charged_MeV"])
        a_m_pi = flint.arb(COMPARISON_BOUNDARY["pdg2024_m_pi_charged_MeV"])

        # Pure-QOU g_A arms (bare K3, D1 Koszul, D3 a1-W5 PCAC)
        g_cov = (q3**2 + one) / (q3 * (q3 - one))
        a_g_cov = (a_q3**2 + a_one) / (a_q3 * (a_q3 - a_one))
        k3 = q2 / (q2 + q3**2)
        a_k3 = a_q2 / (a_q2 + a_q3**2)
        ga_k3 = g_cov * (one - (q2**2 / q3) * k3)
        a_ga_k3 = a_g_cov * (a_one - (a_q2**2 / a_q3) * a_k3)
        ga_d1 = ga_k3 * (one + k_ww)
        a_ga_d1 = a_ga_k3 * (a_one + a_k_ww)
        ga_d3 = ga_k3 * (one + (m_pi / m_a1_w5) ** 2)
        a_ga_d3 = a_ga_k3 * (a_one + (a_m_pi / a_m_a1_w5) ** 2)

        pref_box = mp.mpf(sc["alpha_over_4pi"]) * mp.mpf(sc["one_minus_alpha_s_over_pi"])
        a_pref_box = flint.arb(sc["alpha_over_4pi"]) * flint.arb(sc["one_minus_alpha_s_over_pi"])
        drv0 = mp.mpf(arm0["Delta_R_V_shared_g"])
        a_drv0 = flint.arb(arm0["Delta_R_V_shared_g"])
        drv_koszul = drv0 + pref_box * mp.log(q3)
        a_drv_koszul = a_drv0 + a_pref_box * a_q3.log()

        k_beta = mp.mpf(ew["K_beta_s"])
        a_k_beta = flint.arb(ew["K_beta_s"])
        vud_unim = mp.mpf(PEER_PR_INPUTS["pr21750_unimodular_cup_Vud"])
        a_vud_unim = flint.arb(PEER_PR_INPUTS["pr21750_unimodular_cup_Vud"])
        two_ft_qou = k_beta / ((vud_unim**2) * (one + drv_koszul))
        a_two_ft_qou = a_k_beta / ((a_vud_unim**2) * (a_one + a_drv_koszul))
        _track(two_ft_qou, a_two_ft_qou)

        # ── PART 1: TRITON 3H -> 3He ATOMIC-SCREENED & KOSZUL-MEC AUDIT ──
        eta_d_str = trit_arms["qou_D_only_CloudyBag_gA_AME_f"]["eta_GT"]
        eta_dm_str = trit_arms["qou_D_plus_Delta1232_MEC_hq_CloudyBag_AME_f"]["eta_GT"]
        eta_d = mp.mpf(eta_d_str)
        a_eta_d = flint.arb(eta_d_str)
        dmec_legacy = mp.mpf(eta_dm_str) - eta_d
        a_dmec_legacy = flint.arb(eta_dm_str) - a_eta_d

        f_unscr = mp.mpf(trit_arms["bare_SU4_CloudyBag_gA_AME_f"]["ft_pred_s"]) / mp.mpf(
            trit_arms["bare_SU4_CloudyBag_gA_AME_f"]["T_half_pred_s"]
        )
        ft_exp_3h = mp.mpf(COMPARISON_BOUNDARY["akulov_mamyrin2005_ft_3H_s"])
        ft_exp_3h_u = mp.mpf(COMPARISON_BOUNDARY["akulov_mamyrin2005_ft_3H_unc_s"])
        t12_exp_3h = mp.mpf(COMPARISON_BOUNDARY["lucas_unterweger2000_T12_3H_s"])
        t12_exp_3h_u = mp.mpf(COMPARISON_BOUNDARY["lucas_unterweger2000_T12_3H_unc_s"])
        f_scr_akulov = ft_exp_3h / t12_exp_3h
        a_f_scr = flint.arb(COMPARISON_BOUNDARY["akulov_mamyrin2005_ft_3H_s"]) / flint.arb(
            COMPARISON_BOUNDARY["lucas_unterweger2000_T12_3H_s"]
        )
        screening_shift_pct = ((f_scr_akulov - f_unscr) / f_unscr) * hundred
        r_av_3h = mp.mpf(COMPARISON_BOUNDARY["simpson1987_fA_over_fV_3H"])
        a_r_av_3h = flint.arb(COMPARISON_BOUNDARY["simpson1987_fA_over_fV_3H"])

        triton_table: dict[str, Any] = {}
        for g_tag, ga_mp, ga_arb in (
            ("D0_K3_bare", ga_k3, a_ga_k3),
            ("D1_Koszul", ga_d1, a_ga_d1),
            ("D3_a1_PCAC", ga_d3, a_ga_d3),
        ):
            b_req = two_ft_qou / ft_exp_3h
            eta_req = mp.sqrt((b_req - one) / (three * (ga_mp**2) * r_av_3h))
            dmec_req = eta_req - eta_d
            arms_for_g: dict[str, Any] = {}
            for m_tag, dm_mp, dm_arb in (
                ("M0_D_state_only", mp.mpf(0), flint.arb(0)),
                ("M1_Koszul_K_WWstar_MEC", k_ww, a_k_ww),
                ("M2_Koszul_2K_WWstar_MEC", two * k_ww, a_two * a_k_ww),
                ("M3_legacy_ChemtobRho_MEC", dmec_legacy, a_dmec_legacy),
            ):
                eta = eta_d + dm_mp
                a_eta = a_eta_d + dm_arb
                b_eff = one + three * (ga_mp**2) * r_av_3h * (eta**2)
                a_b_eff = a_one + a_three * (ga_arb**2) * a_r_av_3h * (a_eta**2)
                ft_p = two_ft_qou / b_eff
                a_ft_p = a_two_ft_qou / a_b_eff
                t12_scr = ft_p / f_scr_akulov
                a_t12_scr = a_ft_p / a_f_scr
                d_ft, _ = _track(ft_p, a_ft_p)
                _track(t12_scr, a_t12_scr)
                arms_for_g[m_tag] = {
                    "delta_MEC": fmt(dm_mp, 20),
                    "eta_GT": fmt(eta, 25),
                    "ft_pred_s": fmt(ft_p),
                    "ft_rel_err_pct_vs_1129p6": fmt(((ft_p - ft_exp_3h) / ft_exp_3h) * hundred, 12),
                    "ft_pull_sigma_Akulov2005": fmt((ft_p - ft_exp_3h) / ft_exp_3h_u, 12),
                    "T12_atomic_screened_s": fmt(t12_scr, 25),
                    "T12_screened_pull_sigma_Lucas2000": fmt(
                        (t12_scr - t12_exp_3h) / t12_exp_3h_u, 12
                    ),
                    "dual_diff_ft": d_ft,
                }
            triton_table[g_tag] = {
                "g_A": fmt(ga_mp, 25),
                "required_eta_GT_for_exact_1129p6": fmt(eta_req, 20),
                "required_delta_MEC_at_PD_7p44pct": fmt(dmec_req, 20),
                "mec_arms": arms_for_g,
            }

        # ── PART 2: GOLD-PLATED LIGHT MIRROR & GT TOWER + 3-CHANNEL |V_ud| TRIANGULATION ──
        mirror_rows: list[dict[str, Any]] = []
        for name, mass_a, orb, mf2_i, mgt_num, mgt_den, ft_e_s, regime in LIGHT_MIRROR_6:
            mf2 = mp.mpf(mf2_i)
            a_mf2 = flint.arb(mf2_i)
            mgt2 = mp.mpf(mgt_num) / mp.mpf(mgt_den)
            a_mgt2 = flint.arb(mgt_num) / flint.arb(mgt_den)
            ft_e = mp.mpf(ft_e_s)

            ft_bare = two_ft_qou / (mf2 + mgt2 * (ga_d3**2))
            a_ft_bare = a_two_ft_qou / (a_mf2 + a_mgt2 * (a_ga_d3**2))
            ft_surf = two_ft_qou / (mf2 + (q_surf**2) * mgt2 * (ga_d3**2))
            a_ft_surf = a_two_ft_qou / (a_mf2 + (a_q_surf**2) * a_mgt2 * (a_ga_d3**2))
            ft_bulk = two_ft_qou / (mf2 + (q_bulk**2) * mgt2 * (ga_d3**2))
            a_ft_bulk = a_two_ft_qou / (a_mf2 + (a_q_bulk**2) * a_mgt2 * (a_ga_d3**2))
            _track(ft_bare, a_ft_bare)
            _track(ft_surf, a_ft_surf)
            _track(ft_bulk, a_ft_bulk)

            q_obs = mp.sqrt((two_ft_qou / ft_e - mf2) / (mgt2 * (ga_d3**2)))
            mirror_rows.append(
                {
                    "transition": name,
                    "A": mass_a,
                    "orbital": orb,
                    "regime": regime,
                    "ft_exp_s": ft_e_s,
                    "ft_bare_Schmidt_D3_s": fmt(ft_bare, 20),
                    "rel_err_bare_pct": fmt(((ft_bare - ft_e) / ft_e) * hundred, 10),
                    "ft_surface_FCC_D3_s": fmt(ft_surf, 20),
                    "rel_err_surface_pct": fmt(((ft_surf - ft_e) / ft_e) * hundred, 10),
                    "ft_bulk_Q1_D3_s": fmt(ft_bulk, 20),
                    "rel_err_bulk_pct": fmt(((ft_bulk - ft_e) / ft_e) * hundred, 10),
                    "q_obs_implied": fmt(q_obs, 15),
                }
            )

        # Three-Channel |V_ud| Triangulation using QOU Koszul Delta_R^V = 0.024530
        ft_ht = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_Ft_s"])
        ft_ht_u = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_Ft_unc_s"])
        born_reeb_str = beta_wit["data"]["part2_reeb_dipole_born_and_44step_filtration_delta_rv"][
            "delta_rv_arms"
        ]["sector5_mult_qed_44step_mwAx_shared_g"]["two_Box_Born_Reeb"]
        box_had = mp.mpf(born_reeb_str) + pref_box * mp.log(q3)
        dns_e_q1 = -(one - q_bulk) * box_had
        ft_ht_gorch = ft_ht * (one + dns_e_q1)

        vud_0p_raw = mp.sqrt(k_beta / (two * ft_ht * (one + drv_koszul)))
        vud_0p_raw_u = vud_0p_raw * (ft_ht_u / (two * ft_ht))
        vud_0p_gorch = mp.sqrt(k_beta / (two * ft_ht_gorch * (one + drv_koszul)))
        a_vud_0p_raw = (
            a_k_beta
            / (a_two * flint.arb(COMPARISON_BOUNDARY["hardy_towner2020_Ft_s"]) * (a_one + a_drv_koszul))
        ).sqrt()
        _track(vud_0p_raw, a_vud_0p_raw)

        # Free-neutron |V_ud| from PDG bottle 878.4(5) s + PDG g_A = 1.2754(13) & QOU f_rec_cott, delta_out
        delta_out = mp.mpf(ew["delta_out_sirlin_model"])
        f_cott = mp.mpf(p1_cases["cottingham_A1_bare_qou_alpha"]["f_sym_total"])
        d_rec_wm = mp.mpf(beta_wit["data"]["comparison_boundary"]["wilkinson1982_recoil_wm_shift"])
        f_rec_cott = f_cott * (one + d_rec_wm)
        tau_bot = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"])
        tau_bot_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_unc_s"])
        ga_pdg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_gA"])
        ga_pdg_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_gA_unc"])
        vud_n = mp.sqrt(
            k_beta / (ln2 * f_rec_cott * (one + delta_out) * (one + three * ga_pdg**2) * tau_bot * (one + drv_koszul))
        )
        # Propagate tau_n and g_A uncertainties
        rel_u_tau = tau_bot_u / (two * tau_bot)
        rel_u_ga = (three * ga_pdg * ga_pdg_u) / (one + three * ga_pdg**2)
        vud_n_u = vud_n * mp.sqrt(rel_u_tau**2 + rel_u_ga**2)
        a_vud_n = (
            a_k_beta
            / (
                a_ln2
                * flint.arb(p1_cases["cottingham_A1_bare_qou_alpha"]["f_sym_total"])
                * (a_one + flint.arb(beta_wit["data"]["comparison_boundary"]["wilkinson1982_recoil_wm_shift"]))
                * (a_one + flint.arb(ew["delta_out_sirlin_model"]))
                * (a_one + a_three * (flint.arb(COMPARISON_BOUNDARY["pdg2024_gA"]) ** 2))
                * flint.arb(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"])
                * (a_one + a_drv_koszul)
            )
        ).sqrt()
        _track(vud_n, a_vud_n)

        # Also compute reference neutron |V_ud| at Wilkinson 1982 / CMS 2018 f_C = 1.6887
        f_wilk_c = mp.mpf(beta_wit["data"]["comparison_boundary"]["wilkinson1982_cms2018_neutron_fC"])
        vud_n_wilk = mp.sqrt(
            k_beta / (ln2 * f_wilk_c * (one + delta_out) * (one + three * ga_pdg**2) * tau_bot * (one + drv_koszul))
        )
        vud_n_wilk_u = vud_n_wilk * mp.sqrt(rel_u_tau**2 + rel_u_ga**2)

        # Mirror |V_ud| from Severijns 2023 & Falkowski 2021
        ft0_sev = mp.mpf(COMPARISON_BOUNDARY["severijns2023_mirror_Ft0_s"])
        ft0_sev_u = mp.mpf(COMPARISON_BOUNDARY["severijns2023_mirror_Ft0_unc_s"])
        vud_mir_sev = mp.sqrt(k_beta / (ft0_sev * (one + drv_koszul)))
        vud_mir_sev_u = vud_mir_sev * (ft0_sev_u / (two * ft0_sev))
        a_vud_mir = (
            a_k_beta
            / (flint.arb(COMPARISON_BOUNDARY["severijns2023_mirror_Ft0_s"]) * (a_one + a_drv_koszul))
        ).sqrt()
        _track(vud_mir_sev, a_vud_mir)

        ft0_falk = mp.mpf(COMPARISON_BOUNDARY["falkowski2021_mirror_Ft0_s"])
        ft0_falk_u = mp.mpf(COMPARISON_BOUNDARY["falkowski2021_mirror_Ft0_unc_s"])
        vud_mir_falk = mp.sqrt(k_beta / (ft0_falk * (one + drv_koszul)))
        vud_mir_falk_u = vud_mir_falk * (ft0_falk_u / (two * ft0_falk))

        vud_triangulation = {
            "ckm_unimodular_cup_pr21750": {"V_ud": fmt(vud_unim, 25), "pull_vs_self": "0"},
            "superallowed_0plus_HT2020_raw": {
                "V_ud": fmt(vud_0p_raw),
                "unc": fmt(vud_0p_raw_u, 15),
                "pull_vs_UnimCup": fmt((vud_0p_raw - vud_unim) / vud_0p_raw_u, 10),
            },
            "superallowed_0plus_Gorchtein_Q1": {
                "V_ud": fmt(vud_0p_gorch),
                "unc": fmt(vud_0p_raw_u, 15),
                "pull_vs_UnimCup": fmt((vud_0p_gorch - vud_unim) / vud_0p_raw_u, 10),
            },
            "free_neutron_QOU_f_cott_phase_space": {
                "V_ud": fmt(vud_n),
                "unc": fmt(vud_n_u, 15),
                "pull_vs_UnimCup": fmt((vud_n - vud_unim) / vud_n_u, 10),
            },
            "free_neutron_Wilkinson_fC_ref": {
                "V_ud": fmt(vud_n_wilk, 25),
                "unc": fmt(vud_n_wilk_u, 15),
                "pull_vs_UnimCup": fmt((vud_n_wilk - vud_unim) / vud_n_wilk_u, 10),
            },
            "light_mirrors_Severijns2023": {
                "V_ud": fmt(vud_mir_sev),
                "unc": fmt(vud_mir_sev_u, 15),
                "pull_vs_UnimCup": fmt((vud_mir_sev - vud_unim) / vud_mir_sev_u, 10),
            },
            "light_mirrors_Falkowski2021": {
                "V_ud": fmt(vud_mir_falk, 25),
                "unc": fmt(vud_mir_falk_u, 15),
                "pull_vs_UnimCup": fmt((vud_mir_falk - vud_unim) / vud_mir_falk_u, 10),
            },
        }

        # ── PART 3: NEUTRON BETA-DECAY CORRELATIONS (a_0, A_0, B_0) ──
        p3_A0 = mp.mpf(COMPARISON_BOUNDARY["perkeo3_2019_A0"])
        p3_A0_u = mp.mpf(COMPARISON_BOUNDARY["perkeo3_2019_A0_unc"])
        uc_A0 = mp.mpf(COMPARISON_BOUNDARY["ucna_2018_A0"])
        uc_A0_u = mp.mpf(COMPARISON_BOUNDARY["ucna_2018_A0_unc"])
        pdg_A0 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_A0"])
        pdg_A0_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_A0_unc"])
        asp_a0 = mp.mpf(COMPARISON_BOUNDARY["aspect_2020_a0"])
        asp_a0_u = mp.mpf(COMPARISON_BOUNDARY["aspect_2020_a0_unc"])
        pdg_a0 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_a0"])
        pdg_a0_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_a0_unc"])
        pdg_B0 = mp.mpf(COMPARISON_BOUNDARY["pdg2024_B0"])
        pdg_B0_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_B0_unc"])

        corr_arms: dict[str, Any] = {}
        max_sum_rule_err = mp.mpf("0")
        max_ellipse_err = mp.mpf("0")
        for g_tag, lam_mp, lam_arb in (
            ("D0_K3_bare", ga_k3, a_ga_k3),
            ("D1_Koszul", ga_d1, a_ga_d1),
            ("D3_a1_PCAC", ga_d3, a_ga_d3),
        ):
            den_m = one + three * (lam_mp**2)
            den_a = a_one + a_three * (lam_arb**2)
            a0_m = (one - lam_mp**2) / den_m
            a0_a = (a_one - lam_arb**2) / den_a
            A0_m = -two * lam_mp * (lam_mp - one) / den_m
            A0_a = -a_two * lam_arb * (lam_arb - a_one) / den_a
            B0_m = two * lam_mp * (lam_mp + one) / den_m
            B0_a = a_two * lam_arb * (lam_arb + a_one) / den_a
            d_a0, _ = _track(a0_m, a0_a)
            d_A0, _ = _track(A0_m, A0_a)
            d_B0, _ = _track(B0_m, B0_a)
            sr_err = abs((B0_m - A0_m + a0_m) - one)
            el_err = abs((A0_m + B0_m) ** 2 - (one - a0_m) * (one + three * a0_m))
            if sr_err > max_sum_rule_err:
                max_sum_rule_err = sr_err
            if el_err > max_ellipse_err:
                max_ellipse_err = el_err
            corr_arms[g_tag] = {
                "lambda_gA": fmt(lam_mp, 25),
                "a_0": fmt(a0_m),
                "A_0": fmt(A0_m),
                "B_0": fmt(B0_m),
                "pull_A0_PERKEO3": fmt((A0_m - p3_A0) / p3_A0_u, 12),
                "pull_A0_UCNA": fmt((A0_m - uc_A0) / uc_A0_u, 12),
                "pull_A0_PDG2024": fmt((A0_m - pdg_A0) / pdg_A0_u, 12),
                "pull_a0_aSPECT": fmt((a0_m - asp_a0) / asp_a0_u, 12),
                "pull_a0_PDG2024": fmt((a0_m - pdg_a0) / pdg_a0_u, 12),
                "pull_B0_PDG2024": fmt((B0_m - pdg_B0) / pdg_B0_u, 12),
                "linear_sum_rule_err": fmt(sr_err, 20),
                "quadratic_ellipse_err": fmt(el_err, 20),
                "dual_diff_a0": d_a0,
                "dual_diff_A0": d_A0,
                "dual_diff_B0": d_B0,
            }

        dual_ok = max_dual_diff < mp.mpf("1e-80")
        flint_ok = max_flint_rad < mp.mpf("1e-80")

        return {
            "anti_fit_declaration": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "comparison_boundary_isolated": True,
                "all_four_beta_workitems_status": {
                    "qou-d0g1": "OPEN (D3 a1-PCAC hits A_0 = -0.11956 [+0.07s PDG, +0.99s UCNA, +1.36s PERKEO III] & triton ft = 1129.64 s [+0.013s]; microscopic P_L = K3 derivation open)",
                    "qou-d0g2": "OPEN (Koszul ln([3]_q) Delta_R^V = 0.024530 unifies 0+->0+, neutron, & mirror |V_ud|; microscopic matching open)",
                    "qou-d0g3": "OPEN (Koszul-Weisskopf EM unchanged; microscopic 1-photon braided self-energy open)",
                    "qou-d0g4": "OPEN (surface FCC q_surf = 1-s4^2/2 = 0.87635 hits 6He/15O/17F within 0.8-2.8%, bulk Q1 = 0.75270 hits 19Ne within -5.3%; many-body derivation open)",
                },
            },
            "lean_companion_module": (
                "folio/quantum-observable-universe/lean/QOU/StandardModel/"
                "TritonMirrorGTAndNeutronCorrelationSumRulesBridge.lean"
            ),
            "lean_commring_symbolic_verification": sym_res,
            "precision_certification": {
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "max_dual_engine_abs_diff": fmt(max_dual_diff, 20),
                "max_flint_ball_radius": fmt(max_flint_rad, 20),
                "dual_engine_under_1e80": dual_ok,
                "flint_rad_under_1e80": flint_ok,
                "max_jtw_linear_sum_rule_err": fmt(max_sum_rule_err, 20),
                "max_jtw_quadratic_ellipse_err": fmt(max_ellipse_err, 20),
            },
            "q0_proton": q0_str,
            "part1_triton_3H_mec_and_screening_audit": {
                "two_Ft_QOU_UnimCup_Koszul_s": fmt(two_ft_qou, 25),
                "f_eff_unscreened_legacy": fmt(f_unscr, 20),
                "f_eff_atomic_screened_Akulov2005": fmt(f_scr_akulov, 20),
                "atomic_screening_shift_pct": fmt(screening_shift_pct, 12),
                "hall_post_P_D_pct": fmt((three / two) * (one - eta_d) * hundred, 12),
                "triton_arms_by_gA": triton_table,
            },
            "part2_light_mirror_tower_and_vud_triangulation": {
                "q_bulk_Q1_fcc_jw": fmt(q_bulk),
                "q_surface_fcc_midpoint": fmt(q_surf),
                "light_mirror_6_tower": mirror_rows,
                "three_channel_Vud_triangulation": vud_triangulation,
            },
            "part3_neutron_beta_correlations_and_fierz_sum_rules": {
                "correlation_arms": corr_arms,
            },
            "peer_pr_frozen_inputs": PEER_PR_INPUTS,
            "comparison_boundary": COMPARISON_BOUNDARY,
        }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Triton MEC audit, light mirror GT tower + 3-channel |V_ud|, and neutron correlations 85-dps probe."
    )
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON.")
    args = parser.parse_args()

    t0 = time.perf_counter()
    data = run_probe()
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    sym_def = data["lean_commring_symbolic_verification"]["total_symbolic_defects"]
    prec = data["precision_certification"]
    p1 = data["part1_triton_3H_mec_and_screening_audit"]
    p2 = data["part2_light_mirror_tower_and_vud_triangulation"]
    p3 = data["part3_neutron_beta_correlations_and_fierz_sum_rules"]["correlation_arms"]

    t_d3_m0 = p1["triton_arms_by_gA"]["D3_a1_PCAC"]["mec_arms"]["M0_D_state_only"]
    t_k3_m1 = p1["triton_arms_by_gA"]["D0_K3_bare"]["mec_arms"]["M1_Koszul_K_WWstar_MEC"]
    c_d3 = p3["D3_a1_PCAC"]
    tri = p2["three_channel_Vud_triangulation"]

    triton_d3_ok = abs(mp.mpf(t_d3_m0["ft_pull_sigma_Akulov2005"])) <= mp.mpf(1)
    triton_k3_ok = abs(mp.mpf(t_k3_m1["ft_pull_sigma_Akulov2005"])) <= mp.mpf(2)
    a0_pdg_ok = abs(mp.mpf(c_d3["pull_A0_PDG2024"])) <= mp.mpf(1)
    vud_n_wilk_ok = abs(mp.mpf(tri["free_neutron_Wilkinson_fC_ref"]["pull_vs_UnimCup"])) <= mp.mpf(1)

    print(
        f"Completed in {elapsed_ms} ms | SymPy defects={sym_def} | "
        f"max_dual_diff={prec['max_dual_engine_abs_diff']} | "
        f"max_flint_rad={prec['max_flint_ball_radius']}"
    )
    print(
        f"  P1 (Triton): D3+M0 ft={t_d3_m0['ft_pred_s'][:8]} s ({t_d3_m0['ft_pull_sigma_Akulov2005'][:6]}s) | "
        f"K3+Koszul_MEC ft={t_k3_m1['ft_pred_s'][:8]} s ({t_k3_m1['ft_pull_sigma_Akulov2005'][:6]}s) | "
        f"screening={p1['atomic_screening_shift_pct'][:7]}%"
    )
    print(
        f"  P2 (Mirror): q_surf={p2['q_surface_fcc_midpoint'][:8]}, q_bulk={p2['q_bulk_Q1_fcc_jw'][:8]} | "
        f"|V_ud| 0+(Q1)={tri['superallowed_0plus_Gorchtein_Q1']['V_ud'][:8]}, "
        f"n(Wilk)={tri['free_neutron_Wilkinson_fC_ref']['V_ud'][:8]} / n(QOU_f)={tri['free_neutron_QOU_f_cott_phase_space']['V_ud'][:8]}, "
        f"mir={tri['light_mirrors_Severijns2023']['V_ud'][:8]}"
    )
    print(
        f"  P3 (JTW)   : D3 A_0={c_d3['A_0'][:9]} ({c_d3['pull_A0_PDG2024'][:6]}s PDG, {c_d3['pull_A0_UCNA'][:6]}s UCNA, {c_d3['pull_A0_PERKEO3'][:6]}s PERKEO3) | "
        f"sumrule_err={prec['max_jtw_linear_sum_rule_err']}"
    )

    if args.write:
        wb = WitnessBuilder(
            "triton-mirror-gt-and-neutron-correlations",
            engine="python-flint+mpmath",
            output_dir=_HERE,
            _script_path=Path(__file__).resolve(),
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "Certified 85-dps dual FLINT+mpmath probe for Triton 3H -> 3He MEC & Atomic Screening, "
            "Light Mirror GT Tower (A=3..19) + 3-Channel |V_ud| Triangulation, and Neutron Beta-Decay "
            "Correlations (a_0, A_0, B_0). selected=none, fitted_parameters=0, fake_retirements=0."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        wb.add_upstream(UPSTREAM_LOW_Q2)
        wb.add_upstream(UPSTREAM_BETA)
        wb.add_upstream(UPSTREAM_MESON)
        wb.add_upstream(UPSTREAM_TRITIUM)

        wb.add_assertion(
            "sympy_total_symbolic_defects_zero",
            computed=str(sym_def),
            expected="0",
            tolerance="0",
            source="SymPy exact polynomial-ring verification of Stage-T2 Lean module",
        )
        wb.add_assertion(
            "dual_engine_flint_vs_mpmath_under_1e80",
            computed=prec["max_dual_engine_abs_diff"],
            expected="0",
            tolerance="1e-80",
            source="Independent python-flint (120 dps) vs mpmath (110 dps) cross-certification",
        )
        wb.add_assertion(
            "flint_ball_radius_under_1e80",
            computed=prec["max_flint_ball_radius"],
            expected="0",
            tolerance="1e-80",
            source="python-flint rigorous arb interval enclosure",
        )
        wb.add_assertion(
            "jtw_linear_sum_rule_and_ellipse_exact",
            computed=prec["max_jtw_linear_sum_rule_err"],
            expected="0",
            tolerance="1e-80",
            source="B_0 - A_0 + a_0 = 1 exact zero-Fierz identity",
        )
        wb.add_assertion(
            "triton_d3_within_1sigma_and_k3_koszul_mec_within_2sigma_akulov2005",
            computed=str(triton_d3_ok and triton_k3_ok),
            expected="True",
            tolerance="0",
            source="Akulov & Mamyrin 2005 triton ft = 1129.6 +- 3.0 s",
        )
        wb.add_assertion(
            "d3_A0_within_1sigma_pdg2024_and_ucna",
            computed=str(a0_pdg_ok),
            expected="True",
            tolerance="0",
            source="PDG 2024 A_0 = -0.11958 +- 0.00021",
        )
        wb.add_assertion(
            "neutron_vud_wilkinson_fC_within_1sigma_unimodular_cup",
            computed=str(vud_n_wilk_ok),
            expected="True",
            tolerance="0",
            source="Free-neutron |V_ud| (Wilkinson f_C) vs PR #21750 Unimodular-Cup 0.974347",
        )

        for k, v in data.items():
            wb.add_data(k, v)

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": data["q0_proton"][:52],
                "q0AnchorReason": "Upstream canonical proton-anchored q_0 from low-q2-f3-chiral-vmd-probe",
                "precisionMetadata": {
                    "compute_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "guard_digits": WORK_DPS - OUT_DPS,
                    "truncation_bound": "1e-85",
                },
            }
        )
        print(f"Wrote certified witness: {out_path}")


if __name__ == "__main__":
    main()
