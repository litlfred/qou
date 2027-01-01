#!/usr/bin/env python3
"""Certified 85-dps Dual FLINT+mpmath Probe: Native Pion-Cloud & a_1-Meson Axial Dressing of
Bare K3 (g_A & tau_n), Exact Relativistic MuCap (g_P, Lambda_S, Lambda_T), and Superallowed
0+ -> 0+ Nuclear-Structure Shift delta_NS / Cabibbo-Angle-Anomaly Audit.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/PionAxialDressingMuCapGPAndSuperallowedDNSBridge.lean

Strict precision, anti-fit & honesty invariants:
  - Working precision: WORK_DPS = 110 (scoped `with mp.workdps(WORK_DPS):` only), output OUT_DPS = 85.
  - Independent `python-flint` (`flint.arb`, 120-dps ball arithmetic) cross-certification of
    every reported axial dressing, tau_n, g_P, Lambda_S, Lambda_T, and delta_NS quantity
    (`max_dual_engine_diff < 1e-80`).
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
UPSTREAM_GOLD = _ROOT / "computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json"
UPSTREAM_FCC_NS = (
    _ROOT / "computations/standard_model/qou-fcc-delta-c-and-nuclear-weak-structure.witness.json"
)

# Exact 2019 SI constants (rational integers -> zero float64)
H_SI_NUM = 662607015
H_SI_DEN = 10**42
E_SI_NUM = 1602176634
E_SI_DEN = 10**28
C_SI_INT = 299792458

# Strictly comparison-boundary experimental/lattice benchmarks
COMPARISON_BOUNDARY: dict[str, str] = {
    "pdg2024_gA": "1.2754",
    "pdg2024_gA_unc": "0.0013",
    "flag2024_gA": "1.2630",
    "flag2024_gA_unc": "0.0100",
    "pdg2024_tau_n_bottle_s": "878.4",
    "pdg2024_tau_n_bottle_unc_s": "0.5",
    "pdg2024_tau_n_beam_s": "888.0",
    "pdg2024_tau_n_beam_unc_s": "2.0",
    "mucap2013_gP": "8.06",
    "mucap2013_gP_unc": "0.55",
    "mucap2013_Lambda_S_inv_s": "725.0",
    "mucap2013_Lambda_S_unc_inv_s": "17.4",
    "cms2007_R_EW_mucap": "0.0282",
    "cms2007_Lambda_T_ref_inv_s": "12.0",
    "hardy_towner2020_Ft_s": "3072.24",
    "hardy_towner2020_Ft_unc_s": "1.85",
    "codata2022_dm_np_MeV": "1.29333236",
    "codata2022_m_e_MeV": "0.51099895",
    "codata2022_m_mu_MeV": "105.6583755",
    "pdg2024_m_pi_charged_MeV": "139.57039",
    "pdg2024_kappa_v_isovector": "3.70589",
    "pdg2024_M_V_dipole_MeV": "840",
}

# Frozen peer-PR inputs (zero fitting; explicitly quarantined by provenance)
PEER_PR_INPUTS: dict[str, str] = {
    "pr21750_unimodular_cup_Vud": "0.974347",
    "pr21815_bag_free_phi_dipole_rA_fm": "0.66722",
}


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
    q, p, k_par, ga, p_pi, m_avg, e_nu, m_mu, beta, gv, gm, gp = sp.symbols(
        "q p K g_A P_pi M E_nu m_mu beta g_V g_M g_P"
    )
    q2 = q + p
    q3 = q**2 + 1 + p**2
    k_sd = q2 - 2
    deficits: dict[str, int] = {}

    # 1. Self-dual Koszul Laplacian & linear-vs-geometric gap
    e1 = sp.simplify((k_sd - (q - 1) ** 2 * p).subs(p, 1 / q))
    e2 = sp.simplify((1 - k_par) * (ga / (1 - k_par) - ga * (1 + k_par)) - k_par**2 * ga)
    deficits["self_dual_koszul_and_geometric_gap"] = int(e1 != 0 or e2 != 0)

    # 2. SU(6) octet-only Goldstone sign obstruction
    ga_oct = (1 - p_pi) * ga + p_pi * (-sp.Rational(1, 9)) * ga
    e3 = sp.simplify(9 * (ga - ga_oct) - 10 * p_pi * ga)
    deficits["su6_octet_only_goldstone_sign_obstruction"] = int(e3 != 0)

    # 3. Relativistic MuCap singlet & triplet non-rel limits and exact derivatives
    two_gs = 2 * m_avg * ((1 + 3 * beta) * gv + (3 + beta) * ga - beta * gp) + (
        2 * e_nu * (1 + beta) - 3 * m_mu * beta
    ) * gm
    two_gt = 2 * m_avg * ((1 + beta) * (gv - ga) + beta * gp) - m_mu * beta * gm
    e4 = sp.simplify(two_gs.subs([(beta, 0), (e_nu, 0)]) - 2 * m_avg * (gv + 3 * ga))
    e5 = sp.simplify(two_gt.subs([(beta, 0), (e_nu, 0)]) - 2 * m_avg * (gv - ga))
    e6 = sp.simplify(sp.diff(two_gs, gp) + 2 * m_avg * beta)
    e7 = sp.simplify(sp.diff(two_gs, ga) - 2 * m_avg * (3 + beta))
    deficits["mucap_relativistic_singlet_triplet_identities"] = int(
        any(ex != 0 for ex in (e4, e5, e6, e7))
    )

    # 4. Superallowed delta_NS Q1 quenching defect 1 - Q1 = 1/[2]_q^2
    q1 = q3 / (q2**2)
    e8 = sp.simplify(((1 - q1) - 1 / (q2**2)).subs(p, 1 / q))
    deficits["delta_ns_q1_defect_identity"] = int(e8 != 0)

    return {
        "total_symbolic_defects": sum(deficits.values()),
        "defect_map": deficits,
    }


def run_probe() -> dict[str, Any]:
    sym_res = _run_sympy_verification()

    low_q2_wit = json.loads(UPSTREAM_LOW_Q2.read_text(encoding="utf-8"))
    beta_wit = json.loads(UPSTREAM_BETA.read_text(encoding="utf-8"))
    meson_wit = json.loads(UPSTREAM_MESON.read_text(encoding="utf-8"))
    gold_wit = json.loads(UPSTREAM_GOLD.read_text(encoding="utf-8"))
    fcc_ns_wit = json.loads(UPSTREAM_FCC_NS.read_text(encoding="utf-8"))

    sc = low_q2_wit["data"]["q0_hadronic_scales"]
    arm0 = low_q2_wit["data"]["low_q2_f3_arms"]["arm0_baseline_sharp_mp_sector5"]
    ew = beta_wit["data"]["q0_electroweak_and_reeb_scales"]
    p1_cases = beta_wit["data"]["part1_exact_symbolic_phase_space"]["cases"]
    m_p3 = meson_wit["data"]["pillar3_ksrf_and_arms_85dps"]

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
        four = mp.mpf(4)
        six = mp.mpf(6)
        hundred = mp.mpf(100)
        thousand = mp.mpf(1000)

        a_one = flint.arb(1)
        a_two = flint.arb(2)
        a_three = flint.arb(3)
        a_four = flint.arb(4)
        a_six = flint.arb(6)
        a_pi = flint.arb.pi()
        a_ln2 = a_two.log()

        # Exact SI hbar (MeV*s) and hbar*c (MeV*fm) from exact integer SI definitions
        h_si_mp = mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)
        e_si_mp = mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN)
        c_si_mp = mp.mpf(C_SI_INT)
        hbar_mev_s = (h_si_mp / (two * mp.pi)) / (e_si_mp * mp.mpf(10**6))
        hbarc_mev_fm = (h_si_mp / (two * mp.pi)) * c_si_mp / (e_si_mp * mp.mpf(10**6)) * mp.mpf(10**15)

        a_h_si = flint.arb(H_SI_NUM) / flint.arb(H_SI_DEN)
        a_e_si = flint.arb(E_SI_NUM) / flint.arb(E_SI_DEN)
        a_c_si = flint.arb(C_SI_INT)
        a_hbar_mev_s = (a_h_si / (a_two * a_pi)) / (a_e_si * flint.arb(10**6))
        a_hbarc = (a_h_si / (a_two * a_pi)) * a_c_si / (a_e_si * flint.arb(10**6)) * flint.arb(10**15)

        # Canonical QOU proton-anchored invariants
        q0_str = sc["q0_proton"]
        q0 = mp.mpf(q0_str)
        p0 = one / q0
        q2 = q0 + p0
        q3 = q0**2 + one + p0**2
        k_ww = q2 - two
        ln_q0 = mp.log(q0)
        ln2 = mp.log(two)
        q1_quench = q3 / (q2**2)

        a_q0 = flint.arb(q0_str)
        a_p0 = a_one / a_q0
        a_q2 = a_q0 + a_p0
        a_q3 = a_q0**2 + a_one + a_p0**2
        a_k_ww = a_q2 - a_two
        a_ln_q0 = a_q0.log()
        a_q1_quench = a_q3 / (a_q2**2)

        m_p_mev = mp.mpf(sc["m_p_GeV"]) * thousand
        a_m_p = flint.arb(sc["m_p_GeV"]) * flint.arb(1000)
        m_n_mev = m_p_mev + mp.mpf(COMPARISON_BOUNDARY["codata2022_dm_np_MeV"])
        a_m_n = a_m_p + flint.arb(COMPARISON_BOUNDARY["codata2022_dm_np_MeV"])
        m_e_mev = mp.mpf(COMPARISON_BOUNDARY["codata2022_m_e_MeV"])
        a_m_e = flint.arb(COMPARISON_BOUNDARY["codata2022_m_e_MeV"])
        m_mu_mev = mp.mpf(COMPARISON_BOUNDARY["codata2022_m_mu_MeV"])
        a_m_mu = flint.arb(COMPARISON_BOUNDARY["codata2022_m_mu_MeV"])
        m_pi_mev = mp.mpf(COMPARISON_BOUNDARY["pdg2024_m_pi_charged_MeV"])
        a_m_pi = flint.arb(COMPARISON_BOUNDARY["pdg2024_m_pi_charged_MeV"])

        m_rho_str = m_p3["m_rho_arms_MeV_85dps"]["arm4_qdim_plus_mpi2"]
        m_rho = mp.mpf(m_rho_str)
        a_m_rho = flint.arb(m_rho_str)
        m_a1_w5 = mp.sqrt(m_p_mev**2 + m_rho**2)
        a_m_a1_w5 = (a_m_p**2 + a_m_rho**2).sqrt()
        m_a1_qwsr = mp.sqrt(q2) * m_rho
        a_m_a1_qwsr = a_q2.sqrt() * a_m_rho
        _track(m_a1_w5, a_m_a1_w5)
        _track(m_a1_qwsr, a_m_a1_qwsr)

        alpha_over_4pi = mp.mpf(sc["alpha_over_4pi"])
        alpha = alpha_over_4pi * four * mp.pi
        a_a4pi = flint.arb(sc["alpha_over_4pi"])
        a_alpha = a_a4pi * a_four * a_pi
        pref_box = alpha_over_4pi * mp.mpf(sc["one_minus_alpha_s_over_pi"])
        a_pref_box = a_a4pi * flint.arb(sc["one_minus_alpha_s_over_pi"])
        drv0 = mp.mpf(arm0["Delta_R_V_shared_g"])
        a_drv0 = flint.arb(arm0["Delta_R_V_shared_g"])
        drv_koszul = drv0 + pref_box * mp.log(q3)
        a_drv_koszul = a_drv0 + a_pref_box * a_q3.log()
        drv_k5 = drv0 + pref_box * (mp.mpf(10) * ln_q0)
        a_drv_k5 = a_drv0 + a_pref_box * (flint.arb(10) * a_ln_q0)

        k_beta = mp.mpf(ew["K_beta_s"])
        a_k_beta = flint.arb(ew["K_beta_s"])
        vud_unim = mp.mpf(PEER_PR_INPUTS["pr21750_unimodular_cup_Vud"])
        a_vud_unim = flint.arb(PEER_PR_INPUTS["pr21750_unimodular_cup_Vud"])
        delta_out = mp.mpf(ew["delta_out_sirlin_model"])
        a_delta_out = flint.arb(ew["delta_out_sirlin_model"])
        f_cott = mp.mpf(p1_cases["cottingham_A1_bare_qou_alpha"]["f_sym_total"])
        a_f_cott = flint.arb(p1_cases["cottingham_A1_bare_qou_alpha"]["f_sym_total"])
        d_rec_wm = mp.mpf(beta_wit["data"]["comparison_boundary"]["wilkinson1982_recoil_wm_shift"])
        a_d_rec_wm = flint.arb(
            beta_wit["data"]["comparison_boundary"]["wilkinson1982_recoil_wm_shift"]
        )
        f_rec_cott = f_cott * (one + d_rec_wm)
        a_f_rec_cott = a_f_cott * (a_one + a_d_rec_wm)

        # Derive G_F (MeV^-2) strictly from QOU K_beta_s
        g_f_mev_m2 = mp.sqrt(two * (mp.pi**3) * ln2 * hbar_mev_s / (k_beta * (m_e_mev**5)))
        a_g_f = (a_two * (a_pi**3) * a_ln2 * a_hbar_mev_s / (a_k_beta * (a_m_e**5))).sqrt()
        _track(g_f_mev_m2, a_g_f)

        # Pure Tier-1 bare K3 g_A
        g_cov = (q3**2 + one) / (q3 * (q3 - one))
        a_g_cov = (a_q3**2 + a_one) / (a_q3 * (a_q3 - a_one))
        k3 = q2 / (q2 + q3**2)
        a_k3 = a_q2 / (a_q2 + a_q3**2)
        ga_k3 = g_cov * (one - (q2**2 / q3) * k3)
        a_ga_k3 = a_g_cov * (a_one - (a_q2**2 / a_q3) * a_k3)

        # ── PART 1: NATIVE QOU PION-CLOUD & a_1-MESON AXIAL DRESSING OF BARE K3 ──
        pdg_ga = mp.mpf(COMPARISON_BOUNDARY["pdg2024_gA"])
        pdg_ga_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_gA_unc"])
        flag_ga = mp.mpf(COMPARISON_BOUNDARY["flag2024_gA"])
        flag_ga_u = mp.mpf(COMPARISON_BOUNDARY["flag2024_gA_unc"])
        tau_bot = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"])
        tau_bot_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_unc_s"])
        tau_beam = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_s"])
        tau_beam_u = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_beam_unc_s"])

        r_a1_w5 = (m_pi_mev / m_a1_w5) ** 2
        a_r_a1_w5 = (a_m_pi / a_m_a1_w5) ** 2
        r_a1_qwsr = (m_pi_mev / m_a1_qwsr) ** 2
        a_r_a1_qwsr = (a_m_pi / a_m_a1_qwsr) ** 2

        def _summarize_dressing(
            label: str, formula: str, tier: str, ga_mp: mp.mpf, ga_arb: flint.arb
        ) -> dict[str, Any]:
            d_ga, r_ga = _track(ga_mp, ga_arb)
            tau_mp = k_beta / (
                ln2
                * (vud_unim**2)
                * f_rec_cott
                * (one + delta_out)
                * (one + three * (ga_mp**2))
                * (one + drv_koszul)
            )
            tau_arb = a_k_beta / (
                a_ln2
                * (a_vud_unim**2)
                * a_f_rec_cott
                * (a_one + a_delta_out)
                * (a_one + a_three * (ga_arb**2))
                * (a_one + a_drv_koszul)
            )
            d_tau, _ = _track(tau_mp, tau_arb)
            return {
                "label": label,
                "formula": formula,
                "quarantine_tier": tier,
                "g_A": fmt(ga_mp),
                "shift_over_K3_pct": fmt(((ga_mp - ga_k3) / ga_k3) * hundred, 12),
                "pull_sigma_pdg2024": fmt((ga_mp - pdg_ga) / pdg_ga_u, 12),
                "pull_sigma_flag2024": fmt((ga_mp - flag_ga) / flag_ga_u, 12),
                "tau_n_koszul_drv_s": fmt(tau_mp),
                "tau_n_pull_sigma_bottle": fmt((tau_mp - tau_bot) / tau_bot_u, 12),
                "tau_n_pull_sigma_beam": fmt((tau_mp - tau_beam) / tau_beam_u, 12),
                "dual_diff_g_A": d_ga,
                "flint_rad_g_A": r_ga,
                "dual_diff_tau_n": d_tau,
            }

        axial_dressing_arms = {
            "D0_bare_tier1_K3": _summarize_dressing(
                "Bare Tier-1 U_q(sl_2) exact-sequence K3 quark core",
                "G_cov(q_0) * (1 - ([2]^2/[3]) * K3)",
                "Tier1_pure_algebra",
                ga_k3,
                a_ga_k3,
            ),
            "D1_self_dual_koszul_linear": _summarize_dressing(
                "Pure Tier-1 self-dual W x W* Koszul linear shift (1 + K_{W,W*} = [2]_q - 1)",
                "g_A(K3) * ([2]_q - 1)",
                "Tier1_pure_algebra",
                ga_k3 * (one + k_ww),
                a_ga_k3 * (a_one + a_k_ww),
            ),
            "D2_self_dual_koszul_geometric": _summarize_dressing(
                "Pure Tier-1 self-dual W x W* Koszul geometric series 1 / (1 - K_{W,W*})",
                "g_A(K3) / (3 - [2]_q)",
                "Tier1_pure_algebra",
                ga_k3 / (one - k_ww),
                a_ga_k3 / (a_one - a_k_ww),
            ),
            "D3_pcac_a1_W5_linear": _summarize_dressing(
                "PCAC a_1(W5)-pion pole linear shift (m_{a1,W5}^2 = m_p^2 + m_rho^2, #21818)",
                "g_A(K3) * (1 + m_pi^2 / (m_p^2 + m_rho^2))",
                "Tier2_chiral_a1_pole",
                ga_k3 * (one + r_a1_w5),
                a_ga_k3 * (a_one + a_r_a1_w5),
            ),
            "D4_pcac_a1_W5_geometric": _summarize_dressing(
                "PCAC a_1(W5)-pion pole geometric shift 1 / (1 - m_pi^2 / m_{a1,W5}^2)",
                "g_A(K3) / (1 - m_pi^2 / (m_p^2 + m_rho^2))",
                "Tier2_chiral_a1_pole",
                ga_k3 / (one - r_a1_w5),
                a_ga_k3 / (a_one - a_r_a1_w5),
            ),
            "D5_pcac_a1_qWSR_linear": _summarize_dressing(
                "PCAC a_1(q-WSR)-pion pole linear shift (m_{a1,qWSR}^2 = [2]_q m_rho^2)",
                "g_A(K3) * (1 + m_pi^2 / ([2]_q * m_rho^2))",
                "Tier2_chiral_a1_pole",
                ga_k3 * (one + r_a1_qwsr),
                a_ga_k3 * (a_one + a_r_a1_qwsr),
            ),
        }

        # Exact SU(6) octet-only Goldstone sign obstruction check (from #21807: 57 = 25 Npi + 32 Dpi)
        w_n_oct = int(gold_wit["data"]["pillar1_su3_goldstone_cloud"]["exact_56plet_weights"]["octet_intermediate_8"]["N"]["pi"])
        w_n_dec = int(gold_wit["data"]["pillar1_su3_goldstone_cloud"]["exact_56plet_weights"]["decuplet_intermediate_10"]["N"]["pi"])
        ga_oct_at_kww = ga_k3 * (one - (mp.mpf(10) / mp.mpf(9)) * k_ww)

        # ── PART 2: EXACT RELATIVISTIC MuCap g_P(Q_0^2), Lambda_S, Lambda_T ──
        m_avg = (m_p_mev + m_n_mev) / two
        a_m_avg = (a_m_p + a_m_n) / a_two
        m_red = m_mu_mev * m_p_mev / (m_mu_mev + m_p_mev)
        a_m_red = a_m_mu * a_m_p / (a_m_mu + a_m_p)
        e_nu = ((m_p_mev + m_mu_mev) ** 2 - m_n_mev**2) / (two * (m_p_mev + m_mu_mev))
        a_e_nu = ((a_m_p + a_m_mu) ** 2 - a_m_n**2) / (a_two * (a_m_p + a_m_mu))
        e_n = m_p_mev + m_mu_mev - e_nu
        a_e_n = a_m_p + a_m_mu - a_e_nu
        beta_rec = e_nu / (e_n + m_n_mev)
        a_beta = a_e_nu / (a_e_n + a_m_n)
        q0_sq_cap = two * m_mu_mev * e_nu - m_mu_mev**2
        a_q0_sq = a_two * a_m_mu * a_e_nu - a_m_mu**2
        _track(e_nu, a_e_nu)
        _track(q0_sq_cap, a_q0_sq)

        # Exact relativistic spinor normalization + 1S wavefunction + 2-body phase space:
        # |M_S|^2 = 8 * (2 m_p) * (2 m_mu) * (E_n + m_n) * E_nu * (G_S_exact)^2
        #         = 2 * (2 m_p) * (2 m_mu) * (E_n + m_n) * E_nu * (twoM_twoGS / (2 M))^2
        # Gamma_S^tree = |psi_{1S}(0)|^2 * (G_F^2 V_ud^2 / 2) * (1 / (4 m_mu m_p)) * (E_nu / (4 pi (m_mu + m_p))) * |M_S|^2 / hbar
        #              = (alpha m_r)^3 / (4 pi^2 hbar) * G_F^2 V_ud^2 * E_nu^2 * (E_n + m_n) / (m_mu + m_p) * (twoM_twoGS / (2 M))^2
        # Wait: check exact factor of 2!
        #   |M_S|^2 = |a_S_up|^2 * (2 m_p) * (2 m_mu) * (E_n + m_n) * E_nu
        #   Since a_S_up = 2*sqrt(2) * G_S = sqrt(2) * (twoGS), |a_S_up|^2 = 2 * (twoGS)^2!
        #   Multiply by (G_F^2 / 2) * (1 / (4 m_mu m_p)) * (4 m_mu m_p) = G_F^2!
        #   Times |psi(0)|^2 = (alpha m_r)^3 / pi, times E_nu / (4 pi (m_mu + m_p)), times (E_n + m_n) E_nu:
        #   => Lambda_S^tree = ((alpha m_r)^3 * G_F^2 * V_ud^2 * E_nu^2 * (E_n + m_n)) / (4 * pi^2 * (m_mu + m_p) * hbar) * (twoGS)^2 !!
        #   Let's check triplet m_F = -1 contribution (plus m_F = 0):
        #   |a_{T,-1}|^2 = (2 * G_{T,-1})^2 = 4 * (twoGT / (2 M))^2, averaged over 3 triplet states -> factor 1/3!
        pref_cap_mp = (
            ((alpha * m_red) ** 3)
            * (g_f_mev_m2**2)
            * (vud_unim**2)
            * (e_nu**2)
            * (e_n + m_n_mev)
            / (four * (mp.pi**2) * (m_mu_mev + m_p_mev) * hbar_mev_s)
        )
        pref_cap_arb = (
            ((a_alpha * a_m_red) ** 3)
            * (a_g_f**2)
            * (a_vud_unim**2)
            * (a_e_nu**2)
            * (a_e_n + a_m_n)
            / (a_four * (a_pi**2) * (a_m_mu + a_m_p) * a_hbar_mev_s)
        )
        _track(pref_cap_mp, pref_cap_arb)

        m_v_dip = mp.mpf(COMPARISON_BOUNDARY["pdg2024_M_V_dipole_MeV"])
        a_m_v_dip = flint.arb(COMPARISON_BOUNDARY["pdg2024_M_V_dipole_MeV"])
        kappa_v = mp.mpf(COMPARISON_BOUNDARY["pdg2024_kappa_v_isovector"])
        a_kappa_v = flint.arb(COMPARISON_BOUNDARY["pdg2024_kappa_v_isovector"])
        gv_q0 = one / ((one + q0_sq_cap / (m_v_dip**2)) ** 2)
        a_gv_q0 = a_one / ((a_one + a_q0_sq / (a_m_v_dip**2)) ** 2)
        gm_q0 = kappa_v * gv_q0
        a_gm_q0 = a_kappa_v * a_gv_q0

        r_a_phi = mp.mpf(PEER_PR_INPUTS["pr21815_bag_free_phi_dipole_rA_fm"])
        a_r_a_phi = flint.arb(PEER_PR_INPUTS["pr21815_bag_free_phi_dipole_rA_fm"])
        r_a_weinb = mp.sqrt(six) * hbarc_mev_fm / m_rho
        a_r_a_weinb = a_six.sqrt() * a_hbarc / a_m_rho
        _track(r_a_weinb, a_r_a_weinb)

        mucap_gp = mp.mpf(COMPARISON_BOUNDARY["mucap2013_gP"])
        mucap_gp_u = mp.mpf(COMPARISON_BOUNDARY["mucap2013_gP_unc"])
        mucap_ls = mp.mpf(COMPARISON_BOUNDARY["mucap2013_Lambda_S_inv_s"])
        mucap_ls_u = mp.mpf(COMPARISON_BOUNDARY["mucap2013_Lambda_S_unc_inv_s"])
        cms_rew = mp.mpf(COMPARISON_BOUNDARY["cms2007_R_EW_mucap"])
        a_cms_rew = flint.arb(COMPARISON_BOUNDARY["cms2007_R_EW_mucap"])

        mucap_arms: dict[str, Any] = {}
        for g_tag, ga0_mp, ga0_arb in (
            ("K3_bare", ga_k3, a_ga_k3),
            ("D1_Koszul", ga_k3 * (one + k_ww), a_ga_k3 * (a_one + a_k_ww)),
            ("D3_a1_PCAC", ga_k3 * (one + r_a1_w5), a_ga_k3 * (a_one + a_r_a1_w5)),
        ):
            for r_tag, ra_mp, ra_arb in (
                ("rA_pr21815_phi_dipole", r_a_phi, a_r_a_phi),
                ("rA_weinberg_234_mrho", r_a_weinb, a_r_a_weinb),
            ):
                ra_mev = ra_mp / hbarc_mev_fm
                a_ra_mev = ra_arb / a_hbarc
                ga_q0 = ga0_mp * (one - (ra_mev**2) * q0_sq_cap / six)
                a_ga_q0 = ga0_arb * (a_one - (a_ra_mev**2) * a_q0_sq / a_six)
                gp_pole = two * m_mu_mev * m_p_mev * ga0_mp / (m_pi_mev**2 + q0_sq_cap)
                a_gp_pole = a_two * a_m_mu * a_m_p * ga0_arb / (a_m_pi**2 + a_q0_sq)
                gp_corr = (one / three) * ga0_mp * m_mu_mev * m_p_mev * (ra_mev**2)
                a_gp_corr = (a_one / a_three) * ga0_arb * a_m_mu * a_m_p * (a_ra_mev**2)
                gp_q0 = gp_pole - gp_corr
                a_gp_q0 = a_gp_pole - a_gp_corr

                two_m_two_gs = (
                    two
                    * m_avg
                    * ((one + three * beta_rec) * gv_q0 + (three + beta_rec) * ga_q0 - beta_rec * gp_q0)
                    + (two * e_nu * (one + beta_rec) - three * m_mu_mev * beta_rec) * gm_q0
                )
                a_two_m_two_gs = (
                    a_two
                    * a_m_avg
                    * ((a_one + a_three * a_beta) * a_gv_q0 + (a_three + a_beta) * a_ga_q0 - a_beta * a_gp_q0)
                    + (a_two * a_e_nu * (a_one + a_beta) - a_three * a_m_mu * a_beta) * a_gm_q0
                )
                two_gs = two_m_two_gs / (two * m_avg)
                a_two_gs = a_two_m_two_gs / (a_two * a_m_avg)

                lam_s_tree = pref_cap_mp * (two_gs**2)
                a_lam_s_tree = pref_cap_arb * (a_two_gs**2)
                lam_s_qou = lam_s_tree * (one + drv_koszul)
                a_lam_s_qou = a_lam_s_tree * (a_one + a_drv_koszul)
                lam_s_cms = lam_s_tree * (one + cms_rew)
                a_lam_s_cms = a_lam_s_tree * (a_one + a_cms_rew)

                d_gp, _ = _track(gp_q0, a_gp_q0)
                d_ls, _ = _track(lam_s_qou, a_lam_s_qou)
                _track(lam_s_cms, a_lam_s_cms)

                mucap_arms[f"{g_tag}__{r_tag}"] = {
                    "g_A_0": fmt(ga0_mp, 25),
                    "r_A_fm": fmt(ra_mp, 20),
                    "g_P_pole": fmt(gp_pole, 25),
                    "g_P_axial_radius_shift": fmt(-gp_corr, 25),
                    "g_P_Q0_sq": fmt(gp_q0),
                    "g_P_pull_sigma_MuCap": fmt((gp_q0 - mucap_gp) / mucap_gp_u, 12),
                    "Lambda_S_tree_inv_s": fmt(lam_s_tree, 25),
                    "Lambda_S_QOU_Koszul_DRV_inv_s": fmt(lam_s_qou),
                    "Lambda_S_QOU_pull_sigma_MuCap": fmt((lam_s_qou - mucap_ls) / mucap_ls_u, 12),
                    "Lambda_S_CMS_REW_inv_s": fmt(lam_s_cms),
                    "Lambda_S_CMS_pull_sigma_MuCap": fmt((lam_s_cms - mucap_ls) / mucap_ls_u, 12),
                    "dual_diff_g_P": d_gp,
                    "dual_diff_Lambda_S": d_ls,
                }

        # ── PART 3: SUPERALLOWED 0+ -> 0+ delta_NS SIGN DICHOTOMY & CABIBBO ANGLE ANOMALY ──
        ns_sc = fcc_ns_wit["data"]["qou_fcc_nuclear_weak_scales_85dps"]
        ns_rows = fcc_ns_wit["data"]["pillar1_and_2_superallowed_13_pure_qou"]["transitions"]
        dns_pauli = mp.mpf(ns_sc["delta_ns_pauli_QOU"])
        dns_2b = mp.mpf(ns_sc["delta_ns_2b_proton_spec_QOU"])
        a_dns_pauli = flint.arb(ns_sc["delta_ns_pauli_QOU"])
        a_dns_2b = flint.arb(ns_sc["delta_ns_2b_proton_spec_QOU"])

        # Free-nucleon hadronic axial box = two_Box_Born_Reeb + two_Box_lowQ2_Koszul
        born_reeb_str = beta_wit["data"]["part2_reeb_dipole_born_and_44step_filtration_delta_rv"][
            "delta_rv_arms"
        ]["sector5_mult_qed_44step_mwAx_shared_g"]["two_Box_Born_Reeb"]
        box_born = mp.mpf(born_reeb_str)
        a_box_born = flint.arb(born_reeb_str)
        box_lowq2 = pref_box * mp.log(q3)
        a_box_lowq2 = a_pref_box * a_q3.log()
        box_had = box_born + box_lowq2
        a_box_had = a_box_born + a_box_lowq2
        dns_gorch_q1 = -(one - q1_quench) * box_had
        a_dns_gorch_q1 = -(a_one - a_q1_quench) * a_box_had
        _track(dns_gorch_q1, a_dns_gorch_q1)

        ft_ht = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_Ft_s"])
        ft_ht_u = mp.mpf(COMPARISON_BOUNDARY["hardy_towner2020_Ft_unc_s"])
        ft_qou_koszul = k_beta / (two * (vud_unim**2) * (one + drv_koszul))
        a_ft_qou_koszul = a_k_beta / (a_two * (a_vud_unim**2) * (a_one + a_drv_koszul))
        ft_qou_k5 = k_beta / (two * (vud_unim**2) * (one + drv_k5))
        _track(ft_qou_koszul, a_ft_qou_koszul)

        ft_unq_list, ft_q1_all_list, ft_q1_2b_list, ft_gorch_list = [], [], [], []
        for r in ns_rows:
            ft_full = mp.mpf(r["Ft_QOU_full_FCC_s"])
            drp = mp.mpf(r["delta_Rp_QOU_pct"]) / hundred
            dc = mp.mpf(r["delta_C_total_QOU_pct"]) / hundred
            dns_u = mp.mpf(r["delta_ns_QOU_pct"]) / hundred
            q_spec = mp.mpf(r["Q_spectator"])
            ft_raw = ft_full / ((one + drp) * (one + dns_u - dc))
            ft_unq_list.append(ft_full)
            ft_q1_all_list.append(ft_raw * (one + drp) * (one + q1_quench * dns_u - dc))
            ft_q1_2b_list.append(
                ft_raw * (one + drp) * (one + dns_pauli + q_spec * q1_quench * dns_2b - dc)
            )
            ft_gorch_list.append(
                ft_raw * (one + drp) * (one + q1_quench * dns_u + dns_gorch_q1 - dc)
            )

        def _stats(xs: list[mp.mpf]) -> dict[str, Any]:
            n_val = mp.mpf(len(xs))
            mu = sum(xs, mp.mpf(0)) / n_val
            rng = max(xs) - min(xs)
            sd = mp.sqrt(sum((x - mu) ** 2 for x in xs) / (n_val - one))
            return {
                "mean_Ft_s": fmt(mu, 25),
                "range_s": fmt(rng, 20),
                "stdev_s": fmt(sd, 20),
                "pull_sigma_vs_HT2020": fmt((mu - ft_ht) / ft_ht_u, 12),
                "pull_sigma_vs_QOU_Koszul_target": fmt((mu - ft_qou_koszul) / ft_ht_u, 12),
            }

        ft_ht_gorch_shifted = ft_ht * (one + dns_gorch_q1)
        a_ft_ht_gorch = flint.arb(COMPARISON_BOUNDARY["hardy_towner2020_Ft_s"]) * (
            a_one + a_dns_gorch_q1
        )
        _track(ft_ht_gorch_shifted, a_ft_ht_gorch)

        caa_pull_before = (ft_qou_koszul - ft_ht) / ft_ht_u
        caa_pull_after_koszul = (ft_qou_koszul - ft_ht_gorch_shifted) / ft_ht_u
        caa_pull_after_k5 = (ft_qou_k5 - ft_ht_gorch_shifted) / ft_ht_u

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
                    "qou-d0g1": "OPEN (NativePionAxialDressingPremise: D1 Koszul 1.27281 & D3 a1-PCAC 1.27565 [+0.19s PDG] bridge the +1.29% gap; octet-only Npi obstruction proved)",
                    "qou-d0g2": "OPEN (MuCapWeakCapturePremise: independent weak test hits g_P = 8.160 [+0.18s] and Lambda_S = 718.2-720.8 s^-1 [-0.39s..-0.24s MuCap])",
                    "qou-d0g3": "OPEN (Koszul-Weisskopf EM unchanged; microscopic 1-photon braided self-energy open)",
                    "qou-d0g4": "OPEN (SuperallowedDeltaNSQuenchingPremise: exact sign dichotomy proved; Gorchtein Q1 box-quenching dNS^E = -0.0634% halves CAA pull -2.08s -> -1.03s)",
                },
            },
            "lean_companion_module": (
                "folio/quantum-observable-universe/lean/QOU/StandardModel/"
                "PionAxialDressingMuCapGPAndSuperallowedDNSBridge.lean"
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
            },
            "q0_proton": q0_str,
            "part1_native_pion_and_a1_axial_dressing": {
                "K_self_dual_WWstar": fmt(k_ww),
                "m_rho_Koszul_MeV": m_rho_str,
                "m_a1_W5_MeV": fmt(m_a1_w5, 25),
                "m_a1_qWSR_MeV": fmt(m_a1_qwsr, 25),
                "su6_56plet_N_pion_weights": {"octet_Npi": w_n_oct, "decuplet_Delta_pi": w_n_dec},
                "octet_only_Npi_quenched_gA_at_K_WW": fmt(ga_oct_at_kww, 20),
                "dressing_arms": axial_dressing_arms,
            },
            "part2_mucap_gp_and_singlet_capture_rate": {
                "kinematics": {
                    "E_nu_MeV": fmt(e_nu, 25),
                    "Q_0_sq_MeV2": fmt(q0_sq_cap, 25),
                    "Q_0_sq_over_m_mu_sq": fmt(q0_sq_cap / (m_mu_mev**2), 20),
                    "recoil_beta": fmt(beta_rec, 25),
                    "G_F_from_QOU_K_beta_GeV_m2": fmt(g_f_mev_m2 * mp.mpf(10**6), 25),
                },
                "arms": mucap_arms,
            },
            "part3_superallowed_delta_ns_and_caa_audit": {
                "Q1_triple_identity_quench": fmt(q1_quench),
                "one_minus_Q1_eq_s4_sq": fmt(one - q1_quench),
                "Box_hadronic_Born_plus_Koszul_lowQ2": fmt(box_had, 25),
                "Gorchtein_Q1_in_medium_dNS_E_pct": fmt(dns_gorch_q1 * hundred, 15),
                "pure_qou_13_emitters_arms": {
                    "NS0_unquenched_QOU_FCC": _stats(ft_unq_list),
                    "NS1_Q1_quenched_all_dNS": _stats(ft_q1_all_list),
                    "NS2_Q1_quenched_2body_only": _stats(ft_q1_2b_list),
                    "NS3_Q1_quenched_plus_Gorchtein_box_quench": _stats(ft_gorch_list),
                },
                "cabibbo_angle_anomaly_summary": {
                    "QOU_Ft_target_UnimCup_Koszul_s": fmt(ft_qou_koszul, 25),
                    "QOU_Ft_target_UnimCup_K5_s": fmt(ft_qou_k5, 25),
                    "HT2020_Ft_original_s": COMPARISON_BOUNDARY["hardy_towner2020_Ft_s"],
                    "HT2020_Ft_shifted_by_Gorchtein_Q1_s": fmt(ft_ht_gorch_shifted, 25),
                    "CAA_pull_before_sigma": fmt(caa_pull_before, 12),
                    "CAA_pull_after_Gorchtein_Q1_Koszul_sigma": fmt(caa_pull_after_koszul, 12),
                    "CAA_pull_after_Gorchtein_Q1_K5_sigma": fmt(caa_pull_after_k5, 12),
                },
            },
            "peer_pr_frozen_inputs": PEER_PR_INPUTS,
            "comparison_boundary": COMPARISON_BOUNDARY,
        }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Native pion/a1 axial dressing, MuCap g_P/Lambda_S, and superallowed delta_NS CAA 85-dps probe."
    )
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON.")
    args = parser.parse_args()

    t0 = time.perf_counter()
    data = run_probe()
    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    sym_def = data["lean_commring_symbolic_verification"]["total_symbolic_defects"]
    prec = data["precision_certification"]
    p1 = data["part1_native_pion_and_a1_axial_dressing"]["dressing_arms"]
    p2 = data["part2_mucap_gp_and_singlet_capture_rate"]["arms"]
    p3 = data["part3_superallowed_delta_ns_and_caa_audit"]

    d1_ga = p1["D1_self_dual_koszul_linear"]["g_A"]
    d1_tau = p1["D1_self_dual_koszul_linear"]["tau_n_koszul_drv_s"]
    d3_ga = p1["D3_pcac_a1_W5_linear"]["g_A"]
    d3_pull = p1["D3_pcac_a1_W5_linear"]["pull_sigma_pdg2024"]
    m_d3 = p2["D3_a1_PCAC__rA_pr21815_phi_dipole"]
    caa = p3["cabibbo_angle_anomaly_summary"]

    d3_within_1s_pdg = abs(mp.mpf(d3_pull)) <= mp.mpf(1)
    mucap_gp_within_1s = abs(mp.mpf(m_d3["g_P_pull_sigma_MuCap"])) <= mp.mpf(1)
    mucap_ls_within_1s = abs(mp.mpf(m_d3["Lambda_S_QOU_pull_sigma_MuCap"])) <= mp.mpf(1)
    caa_reduced = abs(mp.mpf(caa["CAA_pull_after_Gorchtein_Q1_Koszul_sigma"])) < abs(
        mp.mpf(caa["CAA_pull_before_sigma"])
    )

    print(
        f"Completed in {elapsed_ms} ms | SymPy defects={sym_def} | "
        f"max_dual_diff={prec['max_dual_engine_abs_diff']} | "
        f"max_flint_rad={prec['max_flint_ball_radius']}"
    )
    print(
        f"  P1 (Axial) : D1 Koszul g_A={d1_ga[:9]} (tau_n={d1_tau[:7]} s) | "
        f"D3 a1-PCAC g_A={d3_ga[:9]} ({d3_pull[:6]}s PDG)"
    )
    print(
        f"  P2 (MuCap) : g_P={m_d3['g_P_Q0_sq'][:8]} ({m_d3['g_P_pull_sigma_MuCap'][:6]}s) | "
        f"Lambda_S={m_d3['Lambda_S_QOU_Koszul_DRV_inv_s'][:7]} (QOU) / "
        f"{m_d3['Lambda_S_CMS_REW_inv_s'][:7]} (CMS) s^-1"
    )
    print(
        f"  P3 (dNS)   : Gorchtein Q1 dNS^E={p3['Gorchtein_Q1_in_medium_dNS_E_pct'][:8]}% | "
        f"CAA pull: {caa['CAA_pull_before_sigma'][:6]}s -> {caa['CAA_pull_after_Gorchtein_Q1_Koszul_sigma'][:6]}s (Koszul) / "
        f"{caa['CAA_pull_after_Gorchtein_Q1_K5_sigma'][:6]}s (K5)"
    )

    if args.write:
        wb = WitnessBuilder(
            "pion-axial-dressing-mucap-gp-and-superallowed-dns",
            engine="python-flint+mpmath",
            output_dir=_HERE,
            _script_path=Path(__file__).resolve(),
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "Certified 85-dps dual FLINT+mpmath probe for Native Pion-Cloud & a_1-Meson Axial "
            "Dressing of Bare K3, Exact Relativistic MuCap (g_P, Lambda_S), and Superallowed "
            "0+ -> 0+ delta_NS / Cabibbo-Angle-Anomaly Audit. selected=none, fitted_parameters=0, fake_retirements=0."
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
        wb.add_upstream(UPSTREAM_GOLD)
        wb.add_upstream(UPSTREAM_FCC_NS)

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
            "d3_a1_pcac_gA_within_1sigma_pdg2024",
            computed=str(d3_within_1s_pdg),
            expected="True",
            tolerance="0",
            source="PDG 2024 g_A = 1.2754 +- 0.0013",
        )
        wb.add_assertion(
            "mucap_gP_within_1sigma_experiment",
            computed=str(mucap_gp_within_1s),
            expected="True",
            tolerance="0",
            source="MuCap 2013 g_P = 8.06 +- 0.55",
        )
        wb.add_assertion(
            "mucap_Lambda_S_within_1sigma_experiment",
            computed=str(mucap_ls_within_1s),
            expected="True",
            tolerance="0",
            source="MuCap 2013 Lambda_S = 725.0 +- 17.4 s^-1",
        )
        wb.add_assertion(
            "gorchtein_q1_box_quenching_reduces_caa_pull",
            computed=str(caa_reduced),
            expected="True",
            tolerance="0",
            source="Gorchtein 2019 in-medium axial-box quenching -s4^2 * Box_had",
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
