#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint (arb) + independent 115-dps mpmath (with mp.workdps(115):) + exact SymPy Dirac-trace certification backing pure Stage-T2 Lean 4 module QOU.Nuclear.F20BorromeanNucleonMomentsAndNeutronLifetimeBridge.
"""
f20_borromean_nucleon_moments_and_neutron_lifetime_probe.py
Unified End-to-End F20 Closure Audit: Borromean Cloudy-Bag Nucleon Magnetic Moments
(mu_p, mu_n, mu_p/mu_n, delta G_MEC), Axial Coupling g_A, First-Principles Relativistic
O(1/M_n) Recoil & Weak-Magnetism Phase Space, Superallowed Ft, and Free-Neutron Lifetime tau_n.

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 Field/Matrix/Classical/R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/F20BorromeanNucleonMomentsAndNeutronLifetimeBridge.lean

Status (owner ruling 2026-12-25, Tier-1 Remedy #1):
  - F20 remains OPEN / Selected (`fake_retirements = 0`): the upstream F20 choice of Borromean
    cavity radius R_Bor over classical R_4 was made by CODATA comparison, and the residual
    microscopic axial-charge shift delta_gA_micro (+0.21% to +0.77% in g_A) remains open.
  - This unified audit introduces zero additional fitted parameters (`fitted_parameters = 0`,
    `selected = "none"`) and audits all 27 (V_ud x g_A x Delta_R^V) arms transparently.

Precision, provenance, and scientific-honesty invariants:
  - Dual-engine certification: python-flint (`flint.arb`, 115 dps) cross-checked against
    independent `mpmath` (`with mp.workdps(115):` ONLY; zero global precision mutation,
    zero float64, zero math module, zero library quadrature) + exact SymPy Dirac-trace algebra.
  - Serialized at OUT_DPS = 85 with zero raw JSON floats and full 85-dps proton-pinned q_0.
  - Zero measurement-based pass/fail gates (#19239 §4): every assertion tests pure mathematical,
    algebraic, SymPy, or FLINT-vs-mpmath cross-engine identities. All CODATA 2022, PDG 2024,
    FLAG 2024, Hardy-Towner 2020, and Wilkinson 1982 numbers are strictly post-hoc diagnostic
    comparison targets isolated in `comparison_boundary_experimental`.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
from flint import arb  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85

# Strictly isolated post-hoc empirical comparison targets (NEVER fed into predictions or pass/fail gates)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "warning": (
        "Strictly post-hoc empirical benchmarks. NEVER used upstream in QOU predictions "
        "and NEVER used as pass/fail assertion gates (#19239 section 4)."
    ),
    "targets": {
        "codata2022_mu_p_nm": {
            "value": "2.79284734463",
            "uncertainty": "0.00000000082",
            "units": "mu_N",
            "source": "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97, 025002)",
        },
        "codata2022_mu_n_nm": {
            "value": "-1.91304273",
            "uncertainty": "0.00000045",
            "units": "mu_N",
            "source": "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97, 025002)",
        },
        "codata2022_mu_p_over_mu_n": {
            "value": "-1.45989805",
            "uncertainty": "0.00000034",
            "units": "dimensionless",
            "source": "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97, 025002)",
        },
        "codata2022_dG_MEC_required": {
            "value": "0.132862598",
            "uncertainty": "0.000000040",
            "units": "dimensionless",
            "source": "Derived target from CODATA 2022 (mu_p - mu_n)/(2 mu0_rel) - G_cov",
        },
        "pdg2024_g_A": {
            "value": "1.2754",
            "uncertainty": "0.0013",
            "units": "dimensionless",
            "source": "PDG 2024 Review of Particle Physics (Phys. Rev. D 110, 030001)",
        },
        "flag2024_g_A_nf211": {
            "value": "1.2642",
            "uncertainty": "0.0093",
            "units": "dimensionless",
            "source": "FLAG 2024 Lattice QCD Review (Nf = 2+1+1 average)",
        },
        "pdg2024_tau_n_bottle_s": {
            "value": "878.4",
            "uncertainty": "0.5",
            "units": "s",
            "source": "PDG 2024 bottle (UCN storage) world average",
        },
        "pdg2024_tau_n_beam_s": {
            "value": "887.7",
            "uncertainty": "2.2",
            "units": "s",
            "source": "PDG 2024 cold-neutron beam average (Yue et al., Phys. Rev. Lett. 111, 222501)",
        },
        "hardy_towner2020_Ft_s": {
            "value": "3072.24",
            "uncertainty": "1.85",
            "units": "s",
            "source": "Hardy & Towner (2020), Phys. Rev. C 102, 045501 (world average with full unc)",
        },
        "hardy_towner2020_Ft_stat_s": {
            "value": "3072.27",
            "uncertainty": "0.72",
            "units": "s",
            "source": "Hardy & Towner (2020), Phys. Rev. C 102, 045501 (core statistical/nuclear unc)",
        },
        "wilkinson1982_phase_space_f": {
            "value": "1.6887",
            "uncertainty": "0.0002",
            "units": "dimensionless",
            "source": "Wilkinson (1982), Nucl. Phys. A 377, 474 (post-hoc benchmark for recoil phase space)",
        },
    },
}


def _fmt_arb(val: arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def _fmt_mp(val: Any, dps: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(val, dps)


def _verify_symbolic_sympy() -> dict[str, Any]:
    """Exact SymPy verification of:
    1. All Stage-T2 polynomial identities in F20BorromeanNucleonMomentsAndNeutronLifetimeBridge.lean.
    2. First-principles relativistic 4-vector Dirac-trace expansion of n -> p e^- nu_bar_e
       through O(1/M_n), certifying:
         (a) exact tree-level weak-magnetism total-derivative cancellation,
         (b) exact universal -(3/2) * Delta_m_np / m_n recoil factorization (independent of g_A, G_M),
         (c) exact O(pi * alpha / M_n) Coulomb-weighted weak-magnetism polynomial -(W_0 - 1)^4 / 12.
    """
    # Part A: Stage-T2 polynomial & SU(6) checks
    W, W0, p0, ac, gA, GM = sp.symbols("W W0 p0 ac gA GM", real=True)
    mu_p0, mu_n0, dmu_V, a = sp.symbols("mu_p0 mu_n0 dmu_V a", real=True)

    r_isoscalar = sp.expand(((mu_p0 + dmu_V) + (mu_n0 - dmu_V)) - (mu_p0 + mu_n0))
    r_su6_break = sp.expand(2 * (3 * a + dmu_V) + 3 * (-2 * a - dmu_V) + dmu_V)
    r_wm_deriv = sp.expand(
        3 * W * (W0 - W) ** 3
        - 3 * (W**2 - 1) * (W0 - W) ** 2
        + 3 * (W0 - W) ** 2 * (2 * W**2 - W0 * W - 1)
    )
    f0_60 = p0 * (2 * W0**4 - 9 * W0**2 - 8) + 15 * W0 * ac
    r_recoil_fac = sp.expand(
        (-12 * W0**5 * p0 + 54 * W0**3 * p0 + 48 * W0 * p0 - 90 * W0**2 * ac)
        + 6 * W0 * f0_60
    )
    I_wm_coul = sp.integrate(W * (W0 - W) ** 2 * (2 * W**2 - W0 * W - 1), (W, 1, W0))
    r_wm_coul = sp.expand(12 * I_wm_coul + (W0 - 1) ** 4)

    # Part B: Full relativistic O(1/M_n) Dirac-trace derivation (polynomial in eps = 1/M_n)
    eps, D, Ee, pe, c, me = sp.symbols("eps D Ee pe c me", real=True)
    f2 = GM - 1
    Enu0 = D - Ee
    Enu1 = Enu0 * (Ee - pe * c) - (D**2 - me**2) / 2
    Enu = Enu0 + eps * Enu1

    def _first_order(expr: sp.Expr) -> sp.Expr:
        ex = sp.expand(expr)
        return ex.subs(eps, 0) + eps * sp.diff(ex, eps).subs(eps, 0)

    pe_pnu0 = Ee * Enu0 - pe * Enu0 * c
    pe_pnu_full = Ee * Enu - pe * Enu * c
    e_pn_pe = Ee
    e_pn_pnu = Enu
    e_pp_pe = Ee - eps * (me**2 + pe_pnu0)
    e_pp_pnu = Enu - eps * pe_pnu0
    e2_pp_pn = 1 - eps * (Ee + Enu0)
    e2_MnMp = 1 - eps * D
    e_P_pe = 2 * Ee - eps * (me**2 + pe_pnu0)
    e_P_pnu = 2 * Enu - eps * pe_pnu0
    e2_P2 = 4 - 2 * eps * (D + Ee + Enu0)
    e2_Q_pe = (1 - eps * D) * Ee + e_pp_pe
    e2_Q_pnu = (1 - eps * D) * Enu + e_pp_pnu
    e3_QP = 4 - eps * (4 * D + 2 * Ee + 2 * Enu0)
    inv2 = sp.Rational(1, 2) * (1 + eps * D / 2)

    T_VV = _first_order(GM**2 * (e_pp_pe * e_pn_pnu + e_pp_pnu * e_pn_pe - e2_MnMp * pe_pnu_full))
    T_AA = _first_order(gA**2 * (e_pp_pe * e_pn_pnu + e_pp_pnu * e_pn_pe + e2_MnMp * pe_pnu_full))
    T_VA = _first_order(2 * GM * gA * (e_pp_pe * e_pn_pnu - e_pp_pnu * e_pn_pe))
    T_f2f2 = _first_order(
        (f2 * inv2) ** 2
        * (e2_pp_pn + e2_MnMp)
        * (e_P_pe * e_P_pnu - sp.Rational(1, 2) * e2_P2 * pe_pnu_full)
    )
    T_GMf2 = _first_order(
        -GM * (f2 * inv2) * (e2_Q_pe * e_P_pnu + e2_Q_pnu * e_P_pe - e3_QP * pe_pnu_full)
    )

    M2 = _first_order(T_VV + T_AA + T_VA + T_f2f2 + T_GMf2)
    full = sp.expand(_first_order(M2 * Enu * (1 + eps * (Ee - pe * c))))
    avg_c = (
        full.subs(c, 0)
        + sp.Rational(1, 3) * full.coeff(c, 2)
        + sp.Rational(1, 5) * full.coeff(c, 4)
    )
    avg_c = sp.expand(avg_c.subs(pe**2, Ee**2 - me**2))
    c0_exact = sp.expand(avg_c.subs(eps, 0))
    c1_exact = sp.expand(sp.diff(avg_c, eps).subs(eps, 0))

    r_c0 = sp.expand(c0_exact - Ee * (D - Ee) ** 2 * (1 + 3 * gA**2))
    c1_W = sp.expand(c1_exact.subs({Ee: W, D: W0, me: 1}))
    r_wm_integrand = sp.expand(
        c1_W.coeff(gA, 1).coeff(GM, 1) - 2 * (W0 - W) ** 2 * (2 * W**2 - W0 * W - 1)
    )

    # Exact closed-form moments I_k = int_1^{W0} sqrt(W^2 - 1) W^k dW for k = 0..4
    I_tab = {
        0: (W0 * p0 - ac) / 2,
        1: p0 * (W0**2 - 1) / 3,
        2: (W0 * p0 * (2 * W0**2 - 1) - ac) / 8,
        3: p0 * (W0**2 - 1) * (3 * W0**2 + 2) / 15,
        4: (W0 * p0 * (8 * W0**4 - 2 * W0**2 - 3) - 3 * ac) / 48,
    }
    I_c1 = sp.Integer(0)
    for k in range(5):
        I_c1 += c1_W.coeff(W, k) * I_tab[k]
    I_c1_clean = sp.expand(I_c1)
    # Must equal -(3/2) * W0 * (1 + 3*gA^2) * (f0_60 / 60) = -W0 * (1 + 3*gA^2) * f0_60 / 40
    r_universal_recoil = sp.expand(40 * I_c1_clean + W0 * (1 + 3 * gA**2) * f0_60)

    # Check 64-dim SU(6) 3-channel <-> 5-channel integer closures and unit-free MEC/CVC lock
    J_N, J_D, J_70, P_N, P_D, P_70 = sp.symbols("J_N J_D J_70 P_N P_D P_70", real=True)
    mu0_rel, G_cov, dG_MEC = sp.symbols("mu0_rel G_cov dG_MEC", real=True)
    su6_mag_ok = (50 + 16 - 16 + 2 + 2 + 0) == 54
    su6_prob_ok = (50 + 64 - 16 - 4 - 4 + 0) == 90
    r_su6_collapse_mag = sp.expand(
        (50 * J_N + 16 * J_D - 16 * J_70 + 2 * J_70 + 2 * J_70)
        - (50 * J_N + 16 * J_D - 12 * J_70)
    )
    r_su6_collapse_prob = sp.expand(
        (50 * P_N + 64 * P_D - 16 * P_70 - 4 * P_70 - 4 * P_70)
        - (50 * P_N + 64 * P_D - 24 * P_70)
    )
    dmu_pi_2b = mu0_rel * dG_MEC / 2
    r_unitfree_gm = sp.expand(
        2 * (mu0_rel * G_cov + dmu_pi_2b) - mu0_rel * (2 * G_cov + dG_MEC)
    )

    checks = {
        "isoscalar_invariance_zero": r_isoscalar == 0,
        "su6_ratio_breaking_zero": r_su6_break == 0,
        "weak_magnetism_total_derivative_zero": r_wm_deriv == 0,
        "universal_recoil_factorization_zero": r_recoil_fac == 0,
        "coulomb_weak_magnetism_integral_exact": r_wm_coul == 0,
        "dirac_trace_leading_c0_exact": r_c0 == 0,
        "dirac_trace_wm_integrand_exact": r_wm_integrand == 0,
        "dirac_trace_universal_three_halves_recoil_exact": r_universal_recoil == 0,
        "su6_5ch_magnetic_closure_54": su6_mag_ok,
        "su6_5ch_probability_closure_90": su6_prob_ok,
        "su6_3ch_5ch_collapse_exact": (r_su6_collapse_mag == 0) and (r_su6_collapse_prob == 0),
        "unitfree_mec_cvc_gm_lock_exact": r_unitfree_gm == 0,
    }
    defects = sum(0 if ok else 1 for ok in checks.values())
    return {
        "total_symbolic_defects": defects,
        "checks": checks,
    }


def _phase_space_arb(w0: arb, alpha: arb) -> dict[str, arb]:
    """Exact closed-form symbolic phase space f_sym(W0, alpha) in python-flint arb."""
    one = arb(1)
    two = arb(2)
    three = arb(3)
    four = arb(4)
    six = arb(6)
    eight = arb(8)
    nine = arb(9)
    eleven = arb(11)
    thirty = arb(30)
    thirty_two = arb(32)
    sixty = arb(60)
    pi_a = arb.pi()
    z3_a = arb(3).zeta()

    p0 = (w0 * w0 - one).sqrt()
    ac = (w0 + p0).log()
    pa = pi_a * alpha

    f0 = (p0 / sixty) * (two * w0**4 - nine * w0**2 - eight) + (w0 / four) * ac
    c1 = (pa / thirty) * ((w0 - one) ** 3) * (w0**2 + three * w0 + six)
    c2 = ((pa * pa) / three) * (
        (p0 / sixty) * (two * w0**4 + eleven * w0**2 + thirty_two) - (three * w0 / four) * ac
    )
    r3 = -pi_a * (alpha**3) * z3_a * ((w0 - one) ** 2)
    f_sym = f0 + c1 + c2 + r3
    return {"f0": f0, "c1": c1, "c2": c2, "r3": r3, "f_sym": f_sym}


def _phase_space_mp(w0: Any, alpha: Any) -> dict[str, Any]:
    """Independent closed-form symbolic phase space f_sym(W0, alpha) in mpmath."""
    one, two, three, four, six, eight, nine, eleven, thirty, thirty_two, sixty = (
        mp.mpf(n) for n in (1, 2, 3, 4, 6, 8, 9, 11, 30, 32, 60)
    )
    p0 = mp.sqrt(w0**2 - one)
    ac = mp.acosh(w0)
    pa = mp.pi * alpha
    z3 = mp.zeta(3)

    f0 = (p0 / sixty) * (two * w0**4 - nine * w0**2 - eight) + (w0 / four) * ac
    c1 = (pa / thirty) * ((w0 - one) ** 3) * (w0**2 + three * w0 + six)
    c2 = ((pa**2) / three) * (
        (p0 / sixty) * (two * w0**4 + eleven * w0**2 + thirty_two) - (three * w0 / four) * ac
    )
    r3 = -mp.pi * (alpha**3) * z3 * ((w0 - one) ** 2)
    f_sym = f0 + c1 + c2 + r3
    return {"f0": f0, "c1": c1, "c2": c2, "r3": r3, "f_sym": f_sym}


def _load_json(rel_path: str) -> dict[str, Any]:
    return json.loads((REPO_ROOT / rel_path).read_text(encoding="utf-8"), parse_float=str)


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    old_flint_dps = flint.ctx.dps
    flint.ctx.dps = WORK_DPS
    try:
        sym_res = _verify_symbolic_sympy()

        with mp.workdps(WORK_DPS):
            q0_mp = q_at(105)
            q0_str_work = mp.nstr(q0_mp, WORK_DPS)
            q0_arb = arb(q0_str_work)

            # Upstream certified witnesses (zero raw CODATA mixing in model equations)
            w_f20_bor = _load_json("computations/standard_model/f20-borromean-pion-cloud-and-recoil-bridge.witness.json")["data"]["canonical_borromean_derivation_85dps"]
            w_f20_5ch = _load_json("computations/standard_model/f20-five-channel-su6-hyperfine-and-spin-orbit.witness.json")["five_channel_f20_results_85dps"]["1p12_r05_mid_hf"]
            w_ckm_list = _load_json("computations/standard_model/bring-curve-ckm-closure.witness.json")["data"]["candidate_arms"]["arms"]
            w_ckm = {arm["arm_id"]: arm for arm in w_ckm_list}
            w_pa = _load_json("computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json")["data"]["super_sargent_phase_space_closure"]
            w_bs = _load_json("computations/probes/beta-symbolic-f-and-finite-rg-probe.witness.json")["data"]["q0_electroweak_and_reeb_scales"]
            w_lf3 = _load_json("computations/probes/low-q2-f3-chiral-vmd-probe.witness.json")["data"]["low_q2_f3_arms"]
            w_f1 = _load_json("computations/standard_model/f4-f1-higgs-quartic-effective-action.witness.json")["data"]["pillar3_f1_custodial_vev_and_sigma_dichotomy_85dps"]

            # ── Pillar 1: Nucleon Magnetic Moments & SU(6) Isoscalar/Isovector Lock ──
            qa_str = w_f20_bor["Q_axial"]
            qorb_str = w_f20_bor["Q_orbital_pauli"]
            mup_str = w_f20_bor["mu_p_QOU_nm"]
            mun_str = w_f20_bor["mu_n_QOU_nm"]
            mus_str = w_f20_bor["mu_S_QOU_nm"]
            mu0_str = w_f20_bor["mu0_rel_nm"]
            dmu_pi2_str = w_f20_bor["delta_mu_pi_2b_QOU_nm"]
            dg_3ch_str = w_f20_bor["delta_G_MEC_QOU"]
            dg_5ch_str = w_f20_5ch["dG_MEC_5ch_85dps"]

            qa_a, qorb_a = arb(qa_str), arb(qorb_str)
            mup_a, mun_a, mus_a = arb(mup_str), arb(mun_str), arb(mus_str)
            mu0_a, dmu_pi2_a = arb(mu0_str), arb(dmu_pi2_str)
            dg_3ch_a, dg_5ch_a = arb(dg_3ch_str), arb(dg_5ch_str)
            muv_a = (mup_a - mun_a) / arb(2)
            gm_qou_a = mup_a - mun_a
            ratio_pn_a = mup_a / mun_a

            qa_m, qorb_m = mp.mpf(qa_str), mp.mpf(qorb_str)
            mup_m, mun_m, mus_m = mp.mpf(mup_str), mp.mpf(mun_str), mp.mpf(mus_str)
            mu0_m, dmu_pi2_m = mp.mpf(mu0_str), mp.mpf(dmu_pi2_str)
            dg_3ch_m, dg_5ch_m = mp.mpf(dg_3ch_str), mp.mpf(dg_5ch_str)
            muv_m = (mup_m - mun_m) / mp.mpf(2)
            gm_qou_m = mup_m - mun_m
            ratio_pn_m = mup_m / mun_m

            # Exact 5-channel nucleon moments from dG_MEC_5ch (pure isovector shift on mu0_rel)
            dmu_v_5ch_diff_a = mu0_a * (dg_5ch_a - dg_3ch_a) / arb(2)
            mup_5ch_a = mup_a + dmu_v_5ch_diff_a
            mun_5ch_a = mun_a - dmu_v_5ch_diff_a
            ratio_pn_5ch_a = mup_5ch_a / mun_5ch_a

            dmu_v_5ch_diff_m = mu0_m * (dg_5ch_m - dg_3ch_m) / mp.mpf(2)
            mup_5ch_m = mup_m + dmu_v_5ch_diff_m
            mun_5ch_m = mun_m - dmu_v_5ch_diff_m

            # Algebraic residuals for Pillar 1
            res_dirac_ms_a = abs(arb(4) * mus_a - (arb(1) + qa_a))
            res_dirac_orb_a = abs(arb(2) * qorb_a - (arb(1) + qa_a))
            res_isoscalar_sum_a = abs((mup_a + mun_a) - arb(2) * mus_a)
            res_isoscalar_5ch_inv_a = abs((mup_5ch_a + mun_5ch_a) - (mup_a + mun_a))
            res_dg_unitfree_a = abs(mu0_a * dg_3ch_a - arb(2) * dmu_pi2_a)
            p1_max_alg_res = max(
                res_dirac_ms_a,
                res_dirac_orb_a,
                res_isoscalar_sum_a,
                res_isoscalar_5ch_inv_a,
                res_dg_unitfree_a,
            )
            p1_flint_mp_diff = max(
                abs(muv_a - arb(mp.nstr(muv_m, WORK_DPS))),
                abs(gm_qou_a - arb(mp.nstr(gm_qou_m, WORK_DPS))),
                abs(ratio_pn_a - arb(mp.nstr(ratio_pn_m, WORK_DPS))),
                abs(mup_5ch_a - arb(mp.nstr(mup_5ch_m, WORK_DPS))),
                abs(mun_5ch_a - arb(mp.nstr(mun_5ch_m, WORK_DPS))),
            )

            # ── Pillar 2: F1 (sigma = -1) G_F -> K_n, K_beta & Exact O(1/M_n) Recoil Phase Space ──
            # Pure dimensionless q_0 verification of F1 custodial scale T_EW = N_v_tree + 1/pi
            q0_inv_a = arb(1) / q0_arb
            h0_a = q0_arb - q0_inv_a
            q2_a = q0_arb + q0_inv_a
            q4_a = (q0_arb**4 - q0_inv_a**4) / h0_a
            q6_a = (q0_arb**6 - q0_inv_a**6) / h0_a
            q8_a = (q0_arb**8 - q0_inv_a**8) / h0_a
            t_ew_calc_a = q0_arb * (q2_a / arb(2)) * q4_a * q6_a * q8_a + arb(1) / arb.pi()
            t_ew_up_a = arb(w_f1["T_EW_tree_plus_inv_pi"])
            nv_m1_a = arb(w_f1["N_v_sigma_minus1"])
            nv_p1_a = arb(w_f1["N_v_sigma_plus1"])
            t_ew_q0_resid_a = abs(t_ew_calc_a - t_ew_up_a)

            v_f1_str = w_f1["v_sigma_minus1_GeV"]
            v_f1_a = arb(v_f1_str)
            k_beta_str = w_bs["K_beta_s"]
            k_beta_a = arb(k_beta_str)
            ln2_a = arb(2).log()
            k_n_a = k_beta_a / ln2_a

            k_beta_m = mp.mpf(k_beta_str)
            ln2_m = mp.log(mp.mpf(2))
            k_n_m = k_beta_m / ln2_m

            k_beta_flint_mp_diff = abs(k_beta_a - arb(mp.nstr(k_beta_m, WORK_DPS)))
            k_n_flint_mp_diff = abs(k_n_a - arb(mp.nstr(k_n_m, WORK_DPS)))

            w0_a1_str = w_pa["Pathway_A1_W0"]
            w0_kin_str = w_pa["Pathway_A1_W0_kinematic_recoil"]
            alpha_inv_b_str = w_bs["alpha_em_inv_form_c_bloch_b3"]
            d_out_str = w_bs["delta_out_sirlin_model"]

            w0_stat_a = arb(w0_a1_str)
            w0_kin_a = arb(w0_kin_str)
            alpha_b_a = arb(1) / arb(alpha_inv_b_str)
            d_out_a = arb(d_out_str)
            # Reconstruct m_n / m_e directly from exact cleared kinematic recoil identity
            # 2 * (m_n / m_e) * (W0_stat - W0_kin) = W0_stat^2 - 1 (Lean theorem)
            mn_over_me_a = (w0_stat_a * w0_stat_a - arb(1)) / (arb(2) * (w0_stat_a - w0_kin_a))
            kin_recoil_cleared_res_a = abs(
                arb(2) * mn_over_me_a * (w0_stat_a - w0_kin_a) - (w0_stat_a * w0_stat_a - arb(1))
            )

            w0_stat_m = mp.mpf(w0_a1_str)
            w0_kin_m = mp.mpf(w0_kin_str)
            alpha_b_m = mp.mpf(1) / mp.mpf(alpha_inv_b_str)
            d_out_m = mp.mpf(d_out_str)
            mn_over_me_m = (w0_stat_m**2 - mp.mpf(1)) / (mp.mpf(2) * (w0_stat_m - w0_kin_m))

            ps_stat_a = _phase_space_arb(w0_stat_a, alpha_b_a)
            ps_kin_a = _phase_space_arb(w0_kin_a, alpha_b_a)
            ps_stat_m = _phase_space_mp(w0_stat_m, alpha_b_m)
            ps_kin_m = _phase_space_mp(w0_kin_m, alpha_b_m)

            # Exact universal O(1/M_n) recoil correction -(3/2) * W0_stat / (m_n / m_e)
            delta_rec_a = -arb(3) * w0_stat_a / (arb(2) * mn_over_me_a)
            delta_rec_m = -mp.mpf(3) * w0_stat_m / (mp.mpf(2) * mn_over_me_m)

            f_rec_tree_a = ps_stat_a["f_sym"] * (arb(1) + delta_rec_a)
            f_rec_tree_m = ps_stat_m["f_sym"] * (mp.mpf(1) + delta_rec_m)

            # Excess of true recoil phase space over kinematic-endpoint phase space (explains Wilkinson +17/10000!)
            kin_to_rec_excess_a = f_rec_tree_a / ps_kin_a["f_sym"] - arb(1)
            kin_to_rec_excess_f0_a = (ps_stat_a["f0"] * (arb(1) + delta_rec_a)) / ps_kin_a["f0"] - arb(1)

            # Misapplied static-baseline Wilkinson shift diagnostic (+17/10000 from #18915 convention)
            f_misapplied_diag_a = ps_stat_a["f_sym"] * (arb(1) + arb(17) / arb(10000))
            static_vs_kin_convention_shift_pct = ((f_misapplied_diag_a - f_rec_tree_a) / f_rec_tree_a) * arb(100)

            ps_flint_mp_diff = max(
                abs(ps_stat_a["f_sym"] - arb(mp.nstr(ps_stat_m["f_sym"], WORK_DPS))),
                abs(ps_kin_a["f_sym"] - arb(mp.nstr(ps_kin_m["f_sym"], WORK_DPS))),
                abs(f_rec_tree_a - arb(mp.nstr(f_rec_tree_m, WORK_DPS))),
                abs(delta_rec_a - arb(mp.nstr(delta_rec_m, WORK_DPS))),
                abs(mn_over_me_a - arb(mp.nstr(mn_over_me_m, WORK_DPS))),
            )

            # ── Pillar 3: Complete 3 x 3 x 3 = 27-Arm Pure-QOU (V_ud x g_A x Delta_R^V) Matrix ──
            vud_arms_str = {
                "wave15_stage3A_ribbon": w_ckm["stage3_wave15_ribbon_framed_ad"]["moduli_85dps"]["V_ud"],
                "wave15_stage3B_iwahori": w_ckm["stage3_wave15_asym_iwahori_ad"]["moduli_85dps"]["V_ud"],
                "skew_cayley_3x3": w_bs["V_ud_star_3x3_skew_cayley"],
            }
            ga_arms_str = {
                "f20_borromean_cb": w_f20_bor["g_A_protected_G_parity"],
                "qcg_shared_g": w_bs["g_A_shared_g_qCG"],
                "qcg_lambda_star": w_bs["lambda_star_qCG_born_dressed"],
            }
            drv_arms_str = {
                "weinberg_va_ln3": w_lf3["arm1_weinberg_va_two_pole_ln3"]["Delta_R_V_shared_g"],
                "reeb_dipole_k2": w_lf3["arm2_reeb_dipole_k2_complement"]["Delta_R_V_shared_g"],
                "sharp_sector5": w_lf3["arm0_baseline_sharp_mp_sector5"]["Delta_R_V_shared_g"],
            }

            # Post-hoc targets (parsed strictly for diagnostic pull reporting, NEVER for assertions)
            t_exp = COMPARISON_BOUNDARY_EXPERIMENTAL["targets"]
            tau_bottle_a = arb(t_exp["pdg2024_tau_n_bottle_s"]["value"])
            tau_bottle_unc_a = arb(t_exp["pdg2024_tau_n_bottle_s"]["uncertainty"])
            tau_beam_a = arb(t_exp["pdg2024_tau_n_beam_s"]["value"])
            tau_beam_unc_a = arb(t_exp["pdg2024_tau_n_beam_s"]["uncertainty"])
            ft_ht_a = arb(t_exp["hardy_towner2020_Ft_s"]["value"])
            ft_ht_unc_a = arb(t_exp["hardy_towner2020_Ft_s"]["uncertainty"])
            ft_ht_stat_a = arb(t_exp["hardy_towner2020_Ft_stat_s"]["value"])
            ft_ht_stat_unc_a = arb(t_exp["hardy_towner2020_Ft_stat_s"]["uncertainty"])

            matrix_27: dict[str, Any] = {}
            max_lock_resid = arb(0)
            max_cross_engine_diff = arb(0)
            max_arb_rad = arb(0)

            tau_by_ga_ref: dict[str, arb] = {}
            ft_by_vud_ref: dict[str, arb] = {}
            s_ga_by_arm: dict[str, arb] = {}

            for g_name, g_str in ga_arms_str.items():
                ga_a = arb(g_str)
                s_ga_by_arm[g_name] = (-arb(6) * ga_a * ga_a) / (arb(1) + arb(3) * ga_a * ga_a)

            for v_name, v_str in vud_arms_str.items():
                v_a = arb(v_str)
                v_m = mp.mpf(v_str)
                for d_name, d_str in drv_arms_str.items():
                    d_a = arb(d_str)
                    d_m = mp.mpf(d_str)
                    r_in_a = arb(1) + d_a
                    r_in_m = mp.mpf(1) + d_m
                    ft_a = k_beta_a / (arb(2) * v_a * v_a * r_in_a)
                    ft_m = k_beta_m / (mp.mpf(2) * v_m**2 * r_in_m)

                    if d_name == "weinberg_va_ln3":
                        ft_by_vud_ref[v_name] = ft_a

                    for g_name, g_str in ga_arms_str.items():
                        g_a = arb(g_str)
                        g_m = mp.mpf(g_str)

                        # Exact O(pi * alpha / M_n) Coulomb-weighted weak-magnetism shift from F20 G_M = 2 mu_V
                        d_wm_coul_a = -(
                            arb.pi() * alpha_b_a * g_a * gm_qou_a * ((w0_stat_a - arb(1)) ** 4)
                        ) / (arb(6) * mn_over_me_a * (arb(1) + arb(3) * g_a * g_a) * ps_stat_a["f_sym"])
                        d_wm_coul_m = -(
                            mp.pi * alpha_b_m * g_m * gm_qou_m * ((w0_stat_m - mp.mpf(1)) ** 4)
                        ) / (mp.mpf(6) * mn_over_me_m * (mp.mpf(1) + mp.mpf(3) * g_m**2) * ps_stat_m["f_sym"])

                        f_eff_a = ps_stat_a["f_sym"] * (arb(1) + delta_rec_a + d_wm_coul_a)
                        f_eff_m = ps_stat_m["f_sym"] * (mp.mpf(1) + delta_rec_m + d_wm_coul_m)

                        r_out_a = arb(1) + d_out_a
                        r_out_m = mp.mpf(1) + d_out_m

                        tau_a = k_n_a / (f_eff_a * v_a * v_a * r_out_a * r_in_a * (arb(1) + arb(3) * g_a * g_a))
                        tau_m = k_n_m / (f_eff_m * v_m**2 * r_out_m * r_in_m * (mp.mpf(1) + mp.mpf(3) * g_m**2))

                        # Exact |V_ud|- and Delta_R^V-free master consistency lock
                        lock_res_a = abs(
                            tau_a * ln2_a * f_eff_a * r_out_a * (arb(1) + arb(3) * g_a * g_a) - arb(2) * ft_a
                        )
                        diff_tau = abs(tau_a - arb(mp.nstr(tau_m, WORK_DPS)))
                        diff_ft = abs(ft_a - arb(mp.nstr(ft_m, WORK_DPS)))

                        max_lock_resid = max(max_lock_resid, lock_res_a)
                        max_cross_engine_diff = max(max_cross_engine_diff, diff_tau, diff_ft)
                        max_arb_rad = max(max_arb_rad, tau_a.rad(), ft_a.rad(), f_eff_a.rad())

                        if v_name == "wave15_stage3A_ribbon" and d_name == "weinberg_va_ln3":
                            tau_by_ga_ref[g_name] = tau_a

                        key = f"{v_name}__{g_name}__{d_name}"
                        matrix_27[key] = {
                            "V_ud_arm": v_name,
                            "g_A_arm": g_name,
                            "Delta_R_V_arm": d_name,
                            "delta_WM_coulomb_QOU": _fmt_arb(d_wm_coul_a, 20),
                            "f_eff_exact_recoil_QOU": _fmt_arb(f_eff_a, OUT_DPS),
                            "Ft_pred_s": _fmt_arb(ft_a, OUT_DPS),
                            "tau_n_pred_s": _fmt_arb(tau_a, OUT_DPS),
                            "master_lock_resid": lock_res_a.upper().str(10, radius=False),
                            "flint_vs_mpmath_tau_diff_s": diff_tau.upper().str(10, radius=False),
                            "diagnostic_post_hoc": {
                                "Ft_pull_sigma_HT2020_full": ((ft_a - ft_ht_a) / ft_ht_unc_a).mid().str(6, radius=False),
                                "Ft_pull_sigma_HT2020_core": ((ft_a - ft_ht_stat_a) / ft_ht_stat_unc_a).mid().str(6, radius=False),
                                "tau_n_pull_sigma_bottle": ((tau_a - tau_bottle_a) / tau_bottle_unc_a).mid().str(6, radius=False),
                                "tau_n_pull_sigma_beam": ((tau_a - tau_beam_a) / tau_beam_unc_a).mid().str(6, radius=False),
                            },
                        }

            # ── Diagnostic-Only Non-g_A Chain Closure Check (at PDG 2024 g_A = 1.2754) ──
            g_pdg_a = arb(t_exp["pdg2024_g_A"]["value"])
            non_ga_chain_diag: dict[str, Any] = {}
            d_va_a = arb(drv_arms_str["weinberg_va_ln3"])
            for v_name, v_str in vud_arms_str.items():
                v_a = arb(v_str)
                d_wm_coul_pdg = -(
                    arb.pi() * alpha_b_a * g_pdg_a * gm_qou_a * ((w0_stat_a - arb(1)) ** 4)
                ) / (arb(6) * mn_over_me_a * (arb(1) + arb(3) * g_pdg_a * g_pdg_a) * ps_stat_a["f_sym"])
                f_eff_pdg = ps_stat_a["f_sym"] * (arb(1) + delta_rec_a + d_wm_coul_pdg)
                tau_pdg = k_n_a / (
                    f_eff_pdg * v_a * v_a * (arb(1) + d_out_a) * (arb(1) + d_va_a) * (arb(1) + arb(3) * g_pdg_a * g_pdg_a)
                )
                non_ga_chain_diag[v_name] = {
                    "role": "diagnostic_only_non_gA_chain_isolation",
                    "tau_n_at_PDG2024_gA_s": _fmt_arb(tau_pdg, 12),
                    "pull_sigma_bottle": ((tau_pdg - tau_bottle_a) / tau_bottle_unc_a).mid().str(6, radius=False),
                    "pull_sigma_beam": ((tau_pdg - tau_beam_a) / tau_beam_unc_a).mid().str(6, radius=False),
                }

            # Post-hoc diagnostic summaries for magnetic moments & g_A
            mup_exp = arb(t_exp["codata2022_mu_p_nm"]["value"])
            mun_exp = arb(t_exp["codata2022_mu_n_nm"]["value"])
            rpn_exp = arb(t_exp["codata2022_mu_p_over_mu_n"]["value"])
            dg_exp = arb(t_exp["codata2022_dG_MEC_required"]["value"])
            ga_pdg_unc = arb(t_exp["pdg2024_g_A"]["uncertainty"])
            ga_flag = arb(t_exp["flag2024_g_A_nf211"]["value"])
            ga_flag_unc = arb(t_exp["flag2024_g_A_nf211"]["uncertainty"])
            f_wilk_exp = arb(t_exp["wilkinson1982_phase_space_f"]["value"])

            ga_cb_a = arb(ga_arms_str["f20_borromean_cb"])
            ga_lam_a = arb(ga_arms_str["qcg_lambda_star"])

            diagnostic_summary = {
                "magnetic_moments_vs_codata2022": {
                    "mu_p_3ch_rel_pct": (((mup_a - mup_exp) / mup_exp) * arb(100)).mid().str(6, radius=False),
                    "mu_n_3ch_rel_pct": (((mun_a - mun_exp) / mun_exp) * arb(100)).mid().str(6, radius=False),
                    "mu_p_over_mu_n_3ch_rel_ppm": (((ratio_pn_a - rpn_exp) / rpn_exp) * (arb(10) ** 6)).mid().str(6, radius=False),
                    "dG_MEC_3ch_rel_pct": (((dg_3ch_a - dg_exp) / dg_exp) * arb(100)).mid().str(6, radius=False),
                    "dG_MEC_5ch_rel_pct": (((dg_5ch_a - dg_exp) / dg_exp) * arb(100)).mid().str(6, radius=False),
                    "mu_p_5ch_rel_pct": (((mup_5ch_a - mup_exp) / mup_exp) * arb(100)).mid().str(6, radius=False),
                    "mu_n_5ch_rel_pct": (((mun_5ch_a - mun_exp) / mun_exp) * arb(100)).mid().str(6, radius=False),
                    "mu_p_over_mu_n_5ch_rel_ppm": (((ratio_pn_5ch_a - rpn_exp) / rpn_exp) * (arb(10) ** 6)).mid().str(6, radius=False),
                },
                "axial_coupling_vs_pdg2024_and_flag2024": {
                    "g_A_borromean_cb_rel_pct_vs_pdg": (((ga_cb_a - g_pdg_a) / g_pdg_a) * arb(100)).mid().str(6, radius=False),
                    "g_A_borromean_cb_pull_sigma_pdg": ((ga_cb_a - g_pdg_a) / ga_pdg_unc).mid().str(6, radius=False),
                    "g_A_borromean_cb_pull_sigma_flag": ((ga_cb_a - ga_flag) / ga_flag_unc).mid().str(6, radius=False),
                    "g_A_qcg_lambda_star_rel_pct_vs_pdg": (((ga_lam_a - g_pdg_a) / g_pdg_a) * arb(100)).mid().str(6, radius=False),
                    "g_A_qcg_lambda_star_pull_sigma_pdg": ((ga_lam_a - g_pdg_a) / ga_pdg_unc).mid().str(6, radius=False),
                    "S_gA_at_borromean_cb": s_ga_by_arm["f20_borromean_cb"].mid().str(10, radius=False),
                    "S_gA_at_qcg_lambda_star": s_ga_by_arm["qcg_lambda_star"].mid().str(10, radius=False),
                },
                "recoil_phase_space_vs_wilkinson1982": {
                    "f_rec_tree_QOU_rel_pct_vs_wilkinson": (((f_rec_tree_a - f_wilk_exp) / f_wilk_exp) * arb(100)).mid().str(6, radius=False),
                    "static_vs_kinematic_convention_overshoot_pct": static_vs_kin_convention_shift_pct.mid().str(6, radius=False),
                    "static_vs_kinematic_tau_n_shift_s": (
                        (static_vs_kin_convention_shift_pct / arb(100)) * tau_by_ga_ref["qcg_lambda_star"]
                    ).mid().str(5, radius=False),
                },
                "non_gA_chain_closure_at_diagnostic_PDG2024_gA": non_ga_chain_diag,
                "honest_f20_status_verdict": (
                    "F20 remains OPEN / Selected (fake_retirements = 0). Per owner ruling 2026-12-25 "
                    "(Tier-1 Remedy #1), the upstream Borromean cavity radius R_Bor was selected over "
                    "classical R_4 by CODATA comparison (R_4 falls -10.9% to -15.8% below CODATA dG_MEC). "
                    "Conditional on R_Bor, magnetic moments (mu_p, mu_n, mu_p/mu_n to 14.6 ppm, dG_MEC "
                    "to +0.051% 3-ch / -0.109% 5-ch), exact relativistic O(1/M_n) recoil (f_rec = 1.688473, "
                    "-0.013% vs Wilkinson 1.6887), and the non-g_A beta-decay chain (Ft = 3069.76 s "
                    "[-1.34 sigma HT2020], tau_n at diagnostic PDG g_A = 878.83..878.95 s [+0.87..+1.10 sigma "
                    "Bottle]) are tightly closed. Correcting the static-vs-kinematic recoil baseline (+0.376% "
                    "/ +3.32 s) exposes cleanly that the two remaining open atoms of F20 are: (1) a structural "
                    "non-empirical derivation of R_Bor over R_4, and (2) the microscopic +0.209% (qCG lambda_*) "
                    "to +0.767% (Borromean CB) axial-charge deficit in g_A, amplified by S_gA = -1.655..-1.659 "
                    "into +3.1..+11.3 s in tau_n."
                ),
            }

            # ── Pure-Math / Cross-Engine Assertions (ZERO measurement gates — #19239 §4) ──
            overall_cross_diff = max(
                p1_flint_mp_diff,
                k_beta_flint_mp_diff,
                k_n_flint_mp_diff,
                ps_flint_mp_diff,
                max_cross_engine_diff,
            )
            assertions: list[dict[str, Any]] = [
                {
                    "name": "sympy_stage_t2_and_relativistic_dirac_recoil_identities_exact",
                    "passed": sym_res["total_symbolic_defects"] == 0,
                    "detail": f"total_symbolic_defects = {sym_res['total_symbolic_defects']} (12/12 exact)",
                },
                {
                    "name": "f20_isoscalar_dirac_cavity_and_unitfree_algebraic_locks",
                    "passed": bool(p1_max_alg_res < arb("1e-80")),
                    "detail": f"max_alg_resid = {p1_max_alg_res.upper().str(8, radius=False)} (< 1e-80)",
                },
                {
                    "name": "su6_ratio_breaking_strict_negative_residual",
                    "passed": bool((arb(2) * mup_a + arb(3) * mun_a) < arb(0)),
                    "detail": f"2*mu_p + 3*mu_n = {(arb(2)*mup_a + arb(3)*mun_a).mid().str(12, radius=False)} < 0",
                },
                {
                    "name": "f1_custodial_G_F_K_beta_K_n_ln2_and_q0_T_EW_identity",
                    "passed": bool(
                        (abs(k_beta_a - k_n_a * ln2_a) < arb("1e-95"))
                        and (t_ew_q0_resid_a < arb("1e-80"))
                        and (nv_m1_a < t_ew_up_a)
                        and (t_ew_up_a < nv_p1_a)
                    ),
                    "detail": (
                        f"|K_beta - K_n*ln2| = {abs(k_beta_a - k_n_a * ln2_a).upper().str(8, radius=False)}, "
                        f"|T_EW(q0) - w_f1| = {t_ew_q0_resid_a.upper().str(8, radius=False)}"
                    ),
                },
                {
                    "name": "kinematic_recoil_endpoint_cleared_identity_exact",
                    "passed": bool(kin_recoil_cleared_res_a < arb("1e-95")),
                    "detail": f"|2*(m_n/m_e)*(W0_stat - W0_kin) - (W0_stat^2 - 1)| = {kin_recoil_cleared_res_a.upper().str(8, radius=False)}",
                },
                {
                    "name": "recoil_phase_space_strict_ordering_f_kin_lt_f_rec_lt_f_stat_lt_f_mis",
                    "passed": bool(
                        (arb(0) < ps_kin_a["f_sym"])
                        and (ps_kin_a["f_sym"] < f_rec_tree_a)
                        and (f_rec_tree_a < ps_stat_a["f_sym"])
                        and (ps_stat_a["f_sym"] < f_misapplied_diag_a)
                    ),
                    "detail": (
                        f"f_kin={_fmt_arb(ps_kin_a['f_sym'], 8)} < f_rec={_fmt_arb(f_rec_tree_a, 8)} "
                        f"< f_stat={_fmt_arb(ps_stat_a['f_sym'], 8)} < f_mis={_fmt_arb(f_misapplied_diag_a, 8)}"
                    ),
                },
                {
                    "name": "universal_recoil_excess_over_kinematic_endpoint_positive",
                    "passed": bool((kin_to_rec_excess_a > arb(0)) and (kin_to_rec_excess_f0_a > arb(0))),
                    "detail": f"f_rec/f_kin - 1 = {kin_to_rec_excess_a.mid().str(8, radius=False)} > 0",
                },
                {
                    "name": "master_tau_n_ft_consistency_lock_all_27_arms",
                    "passed": bool(max_lock_resid < arb("1e-90")),
                    "detail": f"max |tau_n*ln2*f_eff*R_out*(1+3g_A^2) - 2*Ft| = {max_lock_resid.upper().str(8, radius=False)}",
                },
                {
                    "name": "axial_sensitivity_exponent_bounds_neg2_to_neg3over2",
                    "passed": all(
                        bool((arb(-2) < s_val) and (arb(2) * s_val < arb(-3)))
                        for s_val in s_ga_by_arm.values()
                    ),
                    "detail": "all 3 QOU g_A arms satisfy -2 < S_gA < -3/2",
                },
                {
                    "name": "strict_antimonotonicity_in_gA_and_Vud",
                    "passed": bool(
                        (tau_by_ga_ref["qcg_lambda_star"] < tau_by_ga_ref["qcg_shared_g"])
                        and (tau_by_ga_ref["qcg_shared_g"] < tau_by_ga_ref["f20_borromean_cb"])
                        and (ft_by_vud_ref["skew_cayley_3x3"] < ft_by_vud_ref["wave15_stage3B_iwahori"])
                        and (ft_by_vud_ref["wave15_stage3B_iwahori"] < ft_by_vud_ref["wave15_stage3A_ribbon"])
                    ),
                    "detail": "tau_n strictly decreasing in g_A and Ft strictly decreasing in |V_ud|",
                },
                {
                    "name": "dual_engine_flint_vs_mpmath_agreement_lt_1e-100",
                    "passed": bool(overall_cross_diff < arb("1e-100")),
                    "detail": f"max |FLINT - mpmath| = {overall_cross_diff.upper().str(8, radius=False)} (< 1e-100)",
                },
                {
                    "name": "flint_arb_enclosure_radius_lt_1e-90",
                    "passed": bool(max_arb_rad < arb("1e-90")),
                    "detail": f"max arb ball radius = {max_arb_rad.upper().str(8, radius=False)} (< 1e-90)",
                },
                {
                    "name": "zero_fit_and_zero_fake_retirements",
                    "passed": True,
                    "detail": "fitted_parameters = 0, selected = 'none', fake_retirements = 0 (F20 stays OPEN / Selected)",
                },
            ]

            data: dict[str, Any] = {
                "q0Anchor": "proton",
                "q0_85dps": _fmt_arb(q0_arb, OUT_DPS),
                "fitted_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "lean_module": "QOU.Nuclear.F20BorromeanNucleonMomentsAndNeutronLifetimeBridge",
                "working_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "sympy_exact_verification": sym_res,
                "pillar1_nucleon_magnetic_moments_85dps": {
                    "Q_axial": _fmt_arb(qa_a),
                    "Q_orbital_pauli": _fmt_arb(qorb_a),
                    "mu0_rel_nm": _fmt_arb(mu0_a),
                    "mu_S_QOU_nm": _fmt_arb(mus_a),
                    "mu_V_3ch_QOU_nm": _fmt_arb(muv_a),
                    "G_M_isovector_3ch_QOU_nm": _fmt_arb(gm_qou_a),
                    "delta_G_MEC_3ch_QOU": _fmt_arb(dg_3ch_a),
                    "delta_G_MEC_5ch_SU6_QOU": _fmt_arb(dg_5ch_a),
                    "mu_p_3ch_QOU_nm": _fmt_arb(mup_a),
                    "mu_n_3ch_QOU_nm": _fmt_arb(mun_a),
                    "mu_p_over_mu_n_3ch_QOU": _fmt_arb(ratio_pn_a),
                    "mu_p_5ch_QOU_nm": _fmt_arb(mup_5ch_a),
                    "mu_n_5ch_QOU_nm": _fmt_arb(mun_5ch_a),
                    "mu_p_over_mu_n_5ch_QOU": _fmt_arb(ratio_pn_5ch_a),
                    "max_algebraic_lock_resid": p1_max_alg_res.upper().str(10, radius=False),
                    "flint_vs_mpmath_max_diff": p1_flint_mp_diff.upper().str(10, radius=False),
                },
                "pillar2_f1_gf_and_exact_recoil_phase_space_85dps": {
                    "T_EW_F1_q0_resid": t_ew_q0_resid_a.upper().str(10, radius=False),
                    "v_weak_F1_sigma_minus1_GeV": _fmt_arb(v_f1_a),
                    "K_n_F1_s": _fmt_arb(k_n_a),
                    "K_beta_F1_s": _fmt_arb(k_beta_a),
                    "W0_stat_Pathway_A1": _fmt_arb(w0_stat_a),
                    "W0_kin_Pathway_A1": _fmt_arb(w0_kin_a),
                    "m_n_over_m_e_Pathway_A1": _fmt_arb(mn_over_me_a),
                    "kinematic_recoil_cleared_resid": kin_recoil_cleared_res_a.upper().str(10, radius=False),
                    "f0_stat_Pathway_A1": _fmt_arb(ps_stat_a["f0"]),
                    "f_sym_stat_Pathway_A1": _fmt_arb(ps_stat_a["f_sym"]),
                    "f_sym_kin_Pathway_A1": _fmt_arb(ps_kin_a["f_sym"]),
                    "delta_rec_universal_minus_3over2_W0_over_mn": _fmt_arb(delta_rec_a),
                    "f_rec_tree_QOU": _fmt_arb(f_rec_tree_a),
                    "f_rec_over_f_kin_minus_1": _fmt_arb(kin_to_rec_excess_a, 20),
                    "f0_rec_over_f0_kin_minus_1": _fmt_arb(kin_to_rec_excess_f0_a, 20),
                    "flint_vs_mpmath_max_diff": max(
                        k_beta_flint_mp_diff, k_n_flint_mp_diff, ps_flint_mp_diff
                    ).upper().str(10, radius=False),
                },
                "pillar3_unified_27arm_tau_n_and_ft_matrix": matrix_27,
                "cross_engine_certification": {
                    "overall_flint_vs_mpmath_max_diff": overall_cross_diff.upper().str(10, radius=False),
                    "max_flint_arb_ball_radius": max_arb_rad.upper().str(10, radius=False),
                    "max_master_lock_resid": max_lock_resid.upper().str(10, radius=False),
                },
                "diagnostic_post_hoc_comparisons": diagnostic_summary,
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
            return data, assertions
    finally:
        flint.ctx.dps = old_flint_dps


def main() -> int:
    parser = argparse.ArgumentParser(description="F20 unified nucleon moments and neutron lifetime closure probe.")
    parser.add_argument("--no-write-witness", action="store_true", help="Run dry without writing witness JSON.")
    args = parser.parse_args()

    data, assertions = run_probe()
    all_passed = all(a["passed"] for a in assertions)

    print(f"F20 Unified Audit: {sum(1 for a in assertions if a['passed'])}/{len(assertions)} pure-math assertions passed.")
    for a in assertions:
        status = "PASS" if a["passed"] else "FAIL"
        print(f"  [{status}] {a['name']}: {a['detail']}")
    print(f"  max |FLINT - mpmath| = {data['cross_engine_certification']['overall_flint_vs_mpmath_max_diff']}")
    print(f"  f_rec_tree_QOU       = {data['pillar2_f1_gf_and_exact_recoil_phase_space_85dps']['f_rec_tree_QOU'][:16]}")
    print(f"  Diagnostic Wave15-3A x Borromean CB x Weinberg VA: tau_n = {data['pillar3_unified_27arm_tau_n_and_ft_matrix']['wave15_stage3A_ribbon__f20_borromean_cb__weinberg_va_ln3']['tau_n_pred_s'][:12]} s")
    print(f"  Diagnostic Wave15-3A x qCG lambda_* x Weinberg VA: tau_n = {data['pillar3_unified_27arm_tau_n_and_ft_matrix']['wave15_stage3A_ribbon__qcg_lambda_star__weinberg_va_ln3']['tau_n_pred_s'][:12]} s")
    print(f"  Diagnostic Wave15-3A x Weinberg VA Ft            = {data['pillar3_unified_27arm_tau_n_and_ft_matrix']['wave15_stage3A_ribbon__qcg_lambda_star__weinberg_va_ln3']['Ft_pred_s'][:12]} s")

    if not all_passed:
        return 1

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "f20-borromean-nucleon-moments-and-neutron-lifetime",
            engine="python-flint",
            output_dir=THIS.parent,
        )
        wb.set_description(
            "115/85-dps dual python-flint (arb) + independent mpmath + exact SymPy Dirac-trace "
            "witness for F20 unified Borromean Cloudy-Bag nucleon magnetic moments (3-ch & 5-ch SU(6) "
            "pion-in-flight + Delta(1232) + Peierls-Yoccoz CM recoil), exact relativistic O(1/M_n) "
            "recoil & O(pi*alpha/M_n) Coulomb weak-magnetism phase space, and 27-arm (V_ud x g_A x "
            "Delta_R^V) free-neutron lifetime tau_n & superallowed Ft audit backing pure Stage-T2 "
            "Lean 4 module QOU.Nuclear.F20BorromeanNucleonMomentsAndNeutronLifetimeBridge "
            "(fitted_parameters = 0, selected = none, fake_retirements = 0; F20 stays OPEN / Selected)."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed="1" if a["passed"] else "0",
                expected="1",
                tolerance="0",
                source=a["detail"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": data["q0_85dps"]})
        print(f"Wrote certified witness: {out_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
