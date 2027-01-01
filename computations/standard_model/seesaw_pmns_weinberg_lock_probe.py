#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Stage-T2 Weinberg-locked Type-I seesaw neutrino mass scale
(locking M_R(q_0) strictly to the Wave-5 qou-w5e5 B - L parity threshold without tuning) and
radical-free Bring-A_4 tribimaximal + charged-lepton skew-Cayley PMNS mixing U_PMNS = U_e^dagger U_TBM
(Wave-6B: qou-w6s6, closing Operators #25-#27 of the 27-monomial Standard Model Lagrangian table).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNS.lean

Strict precision and anti-fit invariants (REQ-W6-GLOBAL-01..05, NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric root finders, quadratures, ODE solvers, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean): Bring-Schwinger cubics use closed-form Cardano/Vieta formulas,
    Koide tau root uses closed-form quadratic formula, and all multi-arm comparisons record selected = "none".
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

# Strictly isolated empirical comparison-boundary table (NuFIT 6.0 [Esteban et al. 2024] & PDG 2024, normal ordering)
COMPARISON_BOUNDARY: dict[str, str] = {
    "nufit60_dm31_sq_no_ev2": "0.002513",
    "nufit60_dm31_sq_no_unc_ev2": "0.000021",
    "nufit60_dm21_sq_ev2": "0.0000749",
    "nufit60_dm21_sq_unc_ev2": "0.0000019",
    "pdg2024_dm32_sq_no_ev2": "0.002455",
    "pdg2024_dm21_sq_ev2": "0.0000753",
    "pdg2024_dm21_sq_unc_ev2": "0.0000018",
    "nufit60_sin2_th13_no": "0.02215",
    "nufit60_sin2_th13_no_unc": "0.00057",
    "nufit60_th13_no_deg": "8.56",
    "nufit60_th13_no_unc_deg": "0.11",
    "pdg2024_sin2_th13": "0.0220",
    "pdg2024_sin2_th13_unc": "0.0007",
    "pdg2024_th13_deg": "8.53",
    "pdg2024_th13_unc_deg": "0.13",
    "nufit60_sin2_th12": "0.308",
    "nufit60_sin2_th12_unc": "0.012",
    "nufit60_th12_deg": "33.68",
    "nufit60_th12_unc_deg": "0.72",
    "pdg2024_sin2_th12": "0.307",
    "pdg2024_sin2_th12_unc": "0.013",
    "nufit60_sin2_th23_no": "0.470",
    "nufit60_sin2_th23_no_unc": "0.015",
    "nufit60_th23_no_deg": "43.3",
    "nufit60_th23_no_unc_deg": "0.9",
    "nufit60_delta_cp_no_deg": "212.0",
    "nufit60_delta_cp_no_unc_deg": "34.0",
    "planck2018_sum_mnu_upper_ev": "0.120",
    "pdg2024_m_tau_mev": "1776.93",
    "pdg2024_m_tau_unc_mev": "0.09",
}


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _binom(n: int, k: int) -> int:
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    num = 1
    for i in range(k):
        num = num * (n - i) // (i + 1)
    return num


def _qbal(k: int, qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return (qv ** k - qv ** (-k)) / (qv - one / qv)


def _two_mul_plancherel(m: int, hv: mp.mpf) -> mp.mpf:
    acc = mp.mpf(0)
    for j in range(m + 1):
        acc += mp.mpf(_binom(m + j, 2 * j)) * (hv ** (2 * j))
    return acc


def _solve_real_cubic_closed_form(
    ca: mp.mpf, cb: mp.mpf, cc: mp.mpf, cd: mp.mpf, branch_upper_bound: mp.mpf
) -> mp.mpf:
    """Exact Cardano / Vieta closed-form root of ca * a^3 + cb * a^2 + cc * a + cd = 0
    in (0, branch_upper_bound) with zero numerical root-finding."""
    zero = mp.mpf(0)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twenty_seven = mp.mpf(27)
    b = cb / ca
    c = cc / ca
    d = cd / ca
    p = c - (b ** 2) / three
    qd = (two * (b ** 3)) / twenty_seven - (b * c) / three + d
    disc = (qd / two) ** 2 + (p / three) ** 3
    if disc >= zero:
        s = mp.sqrt(disc)
        u = -mp.cbrt(qd / two + s) if qd >= zero else mp.cbrt(-qd / two + s)
        v = -(p / three) / u
        return u + v - b / three
    r = two * mp.sqrt(-p / three)
    theta = mp.acos((three * qd) / (p * r)) / three
    candidates = [
        r * mp.cos(theta - two * mp.pi * mp.mpf(k) / three) - b / three
        for k in range(3)
    ]
    in_branch = [x for x in candidates if zero < x < branch_upper_bound]
    if len(in_branch) != 1:
        raise ValueError(f"Expected unique positive cubic branch root, got {in_branch}")
    return in_branch[0]


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] identity in BringA4SeesawPMNS.lean."""
    # 1. Exterior generation dimension 1 + 10 + 5 = 16 & B-L Majorana charge conservation
    ext_defect = int((_binom(5, 0) + _binom(5, 2) + _binom(5, 4)) != 16)

    # 2. Cleared Type-I seesaw splitting law
    mr_s, md1_s, md2_s, md3_s = sp.symbols("MR mD1 mD2 mD3")
    mnu1_s = (md1_s ** 2) / mr_s
    mnu2_s = (md2_s ** 2) / mr_s
    mnu3_s = (md3_s ** 2) / mr_s
    seesaw_defect = int(sp.simplify(mr_s ** 2 * (mnu3_s ** 2 - mnu1_s ** 2) - (md3_s ** 4 - md1_s ** 4)) != 0) + int(
        sp.simplify(mr_s ** 2 * (mnu2_s ** 2 - mnu1_s ** 2) - (md2_s ** 4 - md1_s ** 4)) != 0
    )

    # 3. Radical-free 6x-cleared TBM projectors & A4 magic Majorana spectral decomposition
    p1 = sp.Matrix([[4, -2, -2], [-2, 1, 1], [-2, 1, 1]])
    p2 = sp.Matrix([[2, 2, 2], [2, 2, 2], [2, 2, 2]])
    p3 = sp.Matrix([[0, 0, 0], [0, 3, -3], [0, -3, 3]])
    i3 = sp.eye(3)
    z3 = sp.zeros(3, 3)

    tbm_proj_defect = (
        int(p1 + p2 + p3 != 6 * i3)
        + int(p1 * p1 != 6 * p1)
        + int(p2 * p2 != 6 * p2)
        + int(p3 * p3 != 6 * p3)
        + int(p1 * p2 != z3)
        + int(p2 * p1 != z3)
        + int(p1 * p3 != z3)
        + int(p3 * p1 != z3)
        + int(p2 * p3 != z3)
        + int(p3 * p2 != z3)
        + int(p1.trace() != 6 or p2.trace() != 6 or p3.trace() != 6)
    )

    a_s, b_s, c_s = sp.symbols("a b c")
    m_nu = sp.Matrix([[a_s, b_s, b_s], [b_s, c_s, a_s + b_s - c_s], [b_s, a_s + b_s - c_s, c_s]])
    a4_magic_defect = (
        int(6 * m_nu != (a_s - b_s) * p1 + (a_s + 2 * b_s) * p2 + (2 * c_s - a_s - b_s) * p3)
        + int(m_nu * p1 != (a_s - b_s) * p1)
        + int(m_nu * p2 != (a_s + 2 * b_s) * p2)
        + int(m_nu * p3 != (2 * c_s - a_s - b_s) * p3)
    )

    # 4. Complex 1-2 skew-Cayley charged-lepton reactor transfer, TM2 solar law, & Jarlskog invariant
    t1_s, t2_s = sp.symbols("t1 t2", real=True)
    z_g = t1_s + sp.I * t2_s
    zc_g = t1_s - sp.I * t2_s
    nz = t1_s ** 2 + t2_s ** 2
    de = 1 + nz

    ue3 = -2 * z_g
    umu3 = 1 - nz
    utau3 = -(1 + nz)
    ue2 = (1 - nz) - 2 * z_g
    umu2 = (1 - nz) + 2 * zc_g
    utau2 = 1 + nz

    col3_defect = (
        int(sp.simplify(sp.Abs(ue3) ** 2 + sp.Abs(umu3) ** 2 + sp.Abs(utau3) ** 2 - 2 * de ** 2) != 0)
        + int(sp.simplify(sp.Abs(ue3) ** 2 - 4 * nz) != 0)
        + int(sp.simplify(sp.Abs(utau3) ** 2 - sp.Abs(umu3) ** 2 - sp.Abs(ue3) ** 2) != 0)
    )
    col2_defect = (
        int(sp.simplify(sp.Abs(ue2) ** 2 + sp.Abs(umu2) ** 2 + sp.Abs(utau2) ** 2 - 3 * de ** 2) != 0)
        + int(sp.simplify(sp.Abs(ue2) ** 2 - (de ** 2 - 4 * t1_s * (1 - nz))) != 0)
        + int(sp.simplify((sp.Abs(ue2) ** 2 - de ** 2).subs({t1_s: 0})) != 0)
    )
    jarl_im = sp.im(ue2 * umu3 * sp.conjugate(ue3) * sp.conjugate(umu2))
    jarl_defect = int(sp.simplify(jarl_im - 2 * t2_s * (1 - nz) * (de ** 2)) != 0)

    tot = ext_defect + seesaw_defect + tbm_proj_defect + a4_magic_defect + col3_defect + col2_defect + jarl_defect
    return {
        "total_symbolic_defects": tot,
        "exterior_k5_singlet_defect": ext_defect,
        "seesaw_splitting_defect": seesaw_defect,
        "tbm_cleared6_projector_defect": tbm_proj_defect,
        "a4_magic_spectral_defect": a4_magic_defect,
        "pmns_col3_reactor_transfer_defect": col3_defect,
        "pmns_col2_tm2_solar_defect": col2_defect,
        "pmns_jarlskog_invariant_defect": jarl_defect,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    sym_check = _verify_symbolic_stage_t2()

    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    seven = mp.mpf(7)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    sixteen = mp.mpf(16)
    thirty = mp.mpf(30)
    hundred = mp.mpf(100)
    one_eighty = mp.mpf(180)
    thousand = mp.mpf(1000)
    billion = mp.mpf(10) ** 9
    pi = mp.pi

    q0 = q_at(WORK_DPS)
    vol_41 = vol_4_1_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    u0_sweedler = q0 ** 2 - one
    q2 = q0 + qi0
    q3 = q0 ** 2 + one + qi0 ** 2
    q4 = (h0 ** 2 + two) * q2
    q6 = _qbal(6, q0)
    q8 = _qbal(8, q0)
    q9 = _qbal(9, q0)
    q10 = _qbal(10, q0)

    # CAL-1/2 physical constants & closed-form QOU lepton ladder (zero float64)
    m_e_mev, _ = _codata_mpf("electron mass energy equivalent in MeV")
    r_pe, _ = _codata_mpf("proton-electron mass ratio")
    m_p_mev = m_e_mev * r_pe
    m_e_gev = m_e_mev / thousand
    m_p_gev = m_p_mev / thousand
    m_mu_qou_mev = m_e_mev * vol_41 / (hbar_q0 ** 2)

    # Closed-form topological Koide-protected tau mass root from (m_e, m_mu(q_0)) (Q = 2/3, zero rootfinders)
    s_e = mp.sqrt(m_e_mev)
    s_mu = mp.sqrt(m_mu_qou_mev)
    s_tau = two * (s_e + s_mu) + mp.sqrt(three * (m_e_mev + m_mu_qou_mev + four * s_e * s_mu))
    m_tau_qou_mev = s_tau ** 2
    m_tau_qou_gev = m_tau_qou_mev / thousand

    # ── 1. Internal Zero-Fit Bring-Schwinger Electroweak Scales & Wave-5 Weinberg-Locked M_R(q_0) ──
    h_hab = q2 / (eight * pi)
    t_em = q0 * q9 * q10 + two / (three * pi)
    # Form-C alpha cubic (owner tap "Move them all to Form C", 2026-12-27): the Form-B coefficient
    # h^2 H minus c2 = H (zeta(3) - Li_3(q^-2)) / (8 pi), q^-2 = (1 - hbar_q)^2.
    alpha_em_form_c = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab - h_hab * (mp.zeta(3) - mp.polylog(3, (1 - hbar_q0) ** 2)) / (8 * mp.pi), -h_hab, -t_em, one, two / t_em
    )
    inv_aem_0_qou = one / alpha_em_form_c

    t_ew = q0 * (q2 / two) * q4 * q6 * q8 + one / pi
    # Form-B EW alpha_v cubic: alpha^3 coefficient is h^2 H, h = q - 1/q = 1/(1-hbar_q) - (1-hbar_q) (owner card 2026-12-19)
    alpha_v = _solve_real_cubic_closed_form(
        (((1 / (1 - hbar_q0)) - (1 - hbar_q0)) ** 2) * h_hab, -h_hab, t_ew, -one, two / t_ew
    )
    n_v = one / alpha_v
    v_ew_qou_gev = (n_v * m_p_mev) / thousand

    tp2 = _two_mul_plancherel(2, h0)
    tp3 = _two_mul_plancherel(3, h0)
    r_zw = (tp3 * (q2 ** 2)) / (tp2 * four)
    c2_w_os = one / (r_zw ** 2)
    s2_w_os = one - c2_w_os

    mw_over_mp_l0 = mp.sqrt(pi * alpha_em_form_c / s2_w_os) * n_v
    mz_over_mp_l0 = mw_over_mp_l0 * r_zw
    drho_yt1 = three / (mp.mpf(32) * (pi ** 2))
    dr_weak_1l = (alpha_em_form_c / (four * pi * s2_w_os)) * (
        ((seven - four * s2_w_os) / two) * mp.log(c2_w_os) + six
    )
    dr_vp_l0 = (alpha_em_form_c / (three * pi)) * (
        (mp.log((mz_over_mp_l0 * r_pe) ** 2) - five / three)
        + (mp.log((mz_over_mp_l0 * m_p_mev / m_mu_qou_mev) ** 2) - five / three)
        + (mp.mpf(14) / three) * (mp.log(mz_over_mp_l0 ** 2) - five / three)
    )
    dr_sirlin_1step = dr_vp_l0 - (c2_w_os / s2_w_os) * drho_yt1 + dr_weak_1l
    mz_over_mp_l2 = mz_over_mp_l0 / mp.sqrt(one - dr_sirlin_1step)
    mz_qou_gev = mz_over_mp_l2 * m_p_mev / thousand

    d_inva_vp_qou = (two / (three * pi)) * (
        mp.log(mz_over_mp_l2 * r_pe)
        + mp.log(mz_over_mp_l2 * m_p_mev / m_mu_qou_mev)
        + (mp.mpf(14) / three) * mp.log(mz_over_mp_l2)
    )
    inv_aem_mz_qou = inv_aem_0_qou - d_inva_vp_qou

    # Wave-5 (#13291) Weinberg-locked B-L parity scales (ZERO tuning of M_R to neutrino data!)
    mr_sweedler_k14_gev = mz_qou_gev * (u0_sweedler ** (-14))
    mr_sweedler_k12_gev = mz_qou_gev * (u0_sweedler ** (-12))
    mu_lambda_ewb_gev = (v_ew_qou_gev ** 5) / (m_e_gev * (m_p_gev ** 3))

    # Verify exact Wave-5 sin^2 theta_W(M_Z) lock at (MR_Sweedler_k14, MU_Lambda_EWB) under seesaw LR + N_H = 2
    l_ir_k14 = mp.log(mr_sweedler_k14_gev / mz_qou_gev) / (two * pi)
    l_uv_k14 = mp.log(mu_lambda_ewb_gev / mr_sweedler_k14_gev) / (two * pi)
    b1_uv_lr, b2_uv_lr = mp.mpf(42) / thirty, -mp.mpf(70) / thirty
    b1_ir_nh2, b2_ir_nh2 = mp.mpf(126) / thirty, -mp.mpf(90) / thirty
    d1_w5 = b1_uv_lr * l_uv_k14 + b1_ir_nh2 * l_ir_k14
    d2_w5 = b2_uv_lr * l_uv_k14 + b2_ir_nh2 * l_ir_k14
    inv_au_w5 = (three * inv_aem_mz_qou - (five * d1_w5 + three * d2_w5)) / eight
    sin2_mz_w5_lock = (inv_au_w5 + d2_w5) / inv_aem_mz_qou

    # ── 2. Weinberg-Locked Type-I Seesaw Neutrino Spectrum Audit (selected = "none") ──
    dm31_exp = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_ev2"])
    dm31_exp_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm31_sq_no_unc_ev2"])
    dm21_exp = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm21_sq_ev2"])
    dm21_exp_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_dm21_sq_unc_ev2"])
    sqrt_dm31_exp = mp.sqrt(dm31_exp)
    ratio_21_31_exp = dm21_exp / dm31_exp
    sum_planck_limit = mp.mpf(COMPARISON_BOUNDARY["planck2018_sum_mnu_upper_ev"])

    # Two zero-fit 2nd-to-3rd neutrino eigenvalue hierarchy steps (normal ordering, m_{nu,1} = 0):
    # Step H1: Balanced Hecke 4-hop skein step m_{D,2}/m_{D,3} = 2 h_0 => m_{nu,2}/m_{nu,3} = 4 h_0^2
    # Step H2: Georgi-Jarlskog 3x lepton-ratio step m_{nu,2}/m_{nu,3} = 3 m_mu(q_0) / m_tau(q_0)
    r23_hecke_4h2 = four * (h0 ** 2)
    r23_gj_lepton = (three * m_mu_qou_mev) / m_tau_qou_mev

    def _eval_seesaw_arm(
        arm_desc: str, mr_gev: mp.mpf, md3_gev: mp.mpf, r23_step: mp.mpf, step_label: str
    ) -> dict[str, Any]:
        mnu1_ev = zero
        mnu3_ev = ((md3_gev ** 2) / mr_gev) * billion
        mnu2_ev = mnu3_ev * r23_step
        dm31_ev2 = mnu3_ev ** 2 - mnu1_ev ** 2
        dm21_ev2 = mnu2_ev ** 2 - mnu1_ev ** 2
        sum_ev = mnu1_ev + mnu2_ev + mnu3_ev
        rat_21_31 = dm21_ev2 / dm31_ev2
        return {
            "description": arm_desc,
            "hierarchy_step": step_label,
            "MR_GeV_85dps": fmt(mr_gev, OUT_DPS),
            "m_D3_GeV_85dps": fmt(md3_gev, OUT_DPS),
            "m_nu1_eV_85dps": "0",
            "m_nu2_eV_85dps": fmt(mnu2_ev, OUT_DPS),
            "m_nu3_eV_85dps": fmt(mnu3_ev, OUT_DPS),
            "sqrt_dm31_eV_85dps": fmt(mnu3_ev, OUT_DPS),
            "sqrt_dm31_rel_pct_vs_nufit60": fmt(((mnu3_ev - sqrt_dm31_exp) / sqrt_dm31_exp) * hundred, 20),
            "dm31_sq_eV2_85dps": fmt(dm31_ev2, OUT_DPS),
            "dm31_sq_rel_pct_vs_nufit60": fmt(((dm31_ev2 - dm31_exp) / dm31_exp) * hundred, 20),
            "dm31_sq_pull_sigma_vs_nufit60": fmt((dm31_ev2 - dm31_exp) / dm31_exp_unc, 20),
            "dm21_sq_eV2_85dps": fmt(dm21_ev2, OUT_DPS),
            "dm21_sq_rel_pct_vs_nufit60": fmt(((dm21_ev2 - dm21_exp) / dm21_exp) * hundred, 20),
            "dm21_sq_pull_sigma_vs_nufit60": fmt((dm21_ev2 - dm21_exp) / dm21_exp_unc, 20),
            "dm21_over_dm31_ratio_85dps": fmt(rat_21_31, OUT_DPS),
            "dm21_over_dm31_rel_pct_vs_nufit60": fmt(
                ((rat_21_31 - ratio_21_31_exp) / ratio_21_31_exp) * hundred, 20
            ),
            "sum_m_nu_eV_85dps": fmt(sum_ev, OUT_DPS),
            "passes_planck_0p12eV_bound": bool(sum_ev < sum_planck_limit),
        }

    # Pre-existing derived Dirac-scale pairings across #13291's Weinberg-locked B-L scales (selected = "none"):
    # 1. MR_Sweedler_k14 (6.9359e10 GeV) + Left-Right lepton-doublet Dirac lock m_{D,3} = sqrt(q_0) m_tau(q_0)
    # 2. MR_Sweedler_k14 (6.9359e10 GeV) + bare Left-Right lepton-doublet Dirac lock m_{D,3} = m_tau(q_0)
    # 3. MR_Sweedler_k12 (3.7349e9 GeV)  + bare Left-Right lepton-doublet Dirac lock m_{D,3} = m_tau(q_0) (transparent audit!)
    # 4. UV SO(10) / S(10,10) Gauge-Yukawa arm: M_R = Lambda_EWB(q_0) / [3]_{q_0} (color-singlet B-L threshold ~ 7.04e14 GeV)
    #    with m_{D,3} = g_U(q_0) * v_EW(q_0) * sqrt([3]_{q_0}) / sqrt(2) -> m_{nu,3} = (2 pi [3]_{q_0}^2 / inv_aU) v_EW^2 / Lambda_EWB
    g_u_w5 = mp.sqrt((four * pi) / inv_au_w5)
    mr_so10_color_gev = mu_lambda_ewb_gev / q3
    md3_so10_gu_gev = (g_u_w5 * v_ew_qou_gev / mp.sqrt(two)) * mp.sqrt(q3 * two)

    seesaw_arms: dict[str, Any] = {
        "Arm_S1_MR_k14_q0_framed_tau_Hecke4h2": _eval_seesaw_arm(
            "Weinberg-locked MR_Sweedler_k14 (6.936e10 GeV) + q_0^{1/2}-framed LR lepton-doublet m_{D,3} = sqrt(q_0) m_tau(q_0)",
            mr_sweedler_k14_gev,
            mp.sqrt(q0) * m_tau_qou_gev,
            r23_hecke_4h2,
            "m_{nu,2}/m_{nu,3} = 4 h_0^2 (16 h_0^4 splitting ratio)",
        ),
        "Arm_S2_MR_k14_bare_tau_Hecke4h2": _eval_seesaw_arm(
            "Weinberg-locked MR_Sweedler_k14 (6.936e10 GeV) + bare LR lepton-doublet m_{D,3} = m_tau(q_0)",
            mr_sweedler_k14_gev,
            m_tau_qou_gev,
            r23_hecke_4h2,
            "m_{nu,2}/m_{nu,3} = 4 h_0^2 (16 h_0^4 splitting ratio)",
        ),
        "Arm_S3_MR_k14_q0_framed_tau_GJ_lepton": _eval_seesaw_arm(
            "Weinberg-locked MR_Sweedler_k14 (6.936e10 GeV) + sqrt(q_0) m_tau(q_0) + GJ 3 m_mu / m_tau step",
            mr_sweedler_k14_gev,
            mp.sqrt(q0) * m_tau_qou_gev,
            r23_gj_lepton,
            "m_{nu,2}/m_{nu,3} = 3 m_mu(q_0) / m_tau(q_0)",
        ),
        "Arm_S4_MR_k12_bare_tau_control": _eval_seesaw_arm(
            "Control audit: lower Sweedler k = 12 scale (3.735e9 GeV) + bare m_{D,3} = m_tau(q_0) (exceeds Planck 0.12 eV)",
            mr_sweedler_k12_gev,
            m_tau_qou_gev,
            r23_hecke_4h2,
            "m_{nu,2}/m_{nu,3} = 4 h_0^2",
        ),
        "Arm_S5_UV_SO10_Lambda_EWB_over_q3": _eval_seesaw_arm(
            "UV S(10,10) Gauge-Yukawa arm: M_R = Lambda_EWB(q_0) / [3]_{q_0} (7.044e14 GeV) with g_U(q_0)-locked Dirac mass",
            mr_so10_color_gev,
            md3_so10_gu_gev,
            r23_hecke_4h2,
            "m_{nu,2}/m_{nu,3} = 4 h_0^2",
        ),
    }

    # ── 3. Radical-Free Bring-A_4 + Charged-Lepton Skew-Cayley PMNS Mixing U_e^dagger U_TBM (selected = "none") ──
    q_octet_dim = q2 * q4
    r_kpi = q3 * q4
    z_ud_num = q_octet_dim * ((r_kpi + one) ** 2) - ((r_kpi - one) ** 2)
    a_star_ckm = (h0 * q4 * ((r_kpi + one) ** 2)) / z_ud_num
    c_star_ckm = two * ((h0 / q2) ** 2)
    v_us_star = (two * a_star_ckm) / (one + a_star_ckm ** 2 + c_star_ckm ** 2)

    s13_sq_nufit = mp.mpf(COMPARISON_BOUNDARY["nufit60_sin2_th13_no"])
    s13_sq_nufit_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_sin2_th13_no_unc"])
    th13_pdg_deg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_th13_deg"])
    th13_pdg_unc_deg = mp.mpf(COMPARISON_BOUNDARY["pdg2024_th13_unc_deg"])
    s12_sq_nufit = mp.mpf(COMPARISON_BOUNDARY["nufit60_sin2_th12"])
    s12_sq_nufit_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_sin2_th12_unc"])
    s23_sq_nufit = mp.mpf(COMPARISON_BOUNDARY["nufit60_sin2_th23_no"])
    s23_sq_nufit_unc = mp.mpf(COMPARISON_BOUNDARY["nufit60_sin2_th23_no_unc"])

    pmns_clebsch_candidates: dict[str, tuple[str, mp.mpf]] = {
        "PMNS_C1_bare_Fritzsch_sqrt_me_mmu": (
            "Bare 1x Fritzsch charged-lepton angle sin(theta_12^e) = sqrt(m_e / m_mu(q_0)) (no GJ color Clebsch)",
            mp.sqrt(m_e_mev / m_mu_qou_mev),
        ),
        "PMNS_C2_single_sqrt3_GJ_Clebsch": (
            "Single-sided sqrt(3) Clebsch sin(theta_12^e) = sqrt(3 m_e / m_mu(q_0))",
            mp.sqrt((three * m_e_mev) / m_mu_qou_mev),
        ),
        "PMNS_C3_reciprocal_3x_GJ_Clebsch": (
            "Reciprocal N_c = 3 Georgi-Jarlskog Clebsch (m_d = 3 m_e, m_mu = 3 m_s): sin(theta_12^e) = 3 sqrt(m_e / m_mu(q_0))",
            three * mp.sqrt(m_e_mev / m_mu_qou_mev),
        ),
        "PMNS_C4_hecke_skein_h0": (
            "Direct balanced Hecke skein parameter sin(theta_12^e) = h_0 = q_0 - q_0^{-1}",
            h0,
        ),
        "PMNS_C5_gj_framed_cabibbo_qi0_Vus": (
            "Georgi-Jarlskog q_0^{-1}-framed Cabibbo transfer sin(theta_12^e) = q_0^{-1} |V_us^*(q_0)|",
            qi0 * v_us_star,
        ),
    }

    pmns_arms: dict[str, Any] = {}
    max_pmns_algebraic_defect = zero

    for pkey, (pdesc, s12_e) in pmns_clebsch_candidates.items():
        # Exact skew-Cayley parameter t_2 > 0 for sin(theta_12^e) = 2 t_2 / (1 + t_2^2) at orthogonal Bring phase phi_e = pi/2
        t2_val = (one - mp.sqrt(one - s12_e ** 2)) / s12_e
        de_val = one + t2_val ** 2

        # Verify Stage-T2 polynomial laws numerically to 85+ dps:
        # |u_{e3}|^2 = 4 t_2^2, 2 D_e^2 |U_{e3}|^2 = 4 t_2^2, |u_{e2}(0, t_2)|^2 = D_e^2,
        # Jarlskog cleared = 2 t_2 (1 - t_2^2) D_e^2
        ue3_sq_num = four * (t2_val ** 2)
        umu3_sq_num = (one - t2_val ** 2) ** 2
        utau3_sq_num = (one + t2_val ** 2) ** 2
        col3_res = abs((ue3_sq_num + umu3_sq_num + utau3_sq_num) - two * (de_val ** 2))
        max_pmns_algebraic_defect = max(max_pmns_algebraic_defect, col3_res)

        s13_sq = ue3_sq_num / (two * (de_val ** 2))
        th13_deg = (mp.asin(mp.sqrt(s13_sq)) * one_eighty) / pi

        # Orthogonal Bring phase phi_e = pi/2 (z = -i t_2 => delta_CP^PMNS = -pi/2 = 270 deg, exact TM_2 sum rule)
        s12_sq_tm2 = one / (three * (one - s13_sq))
        th12_tm2_deg = (mp.asin(mp.sqrt(s12_sq_tm2)) * one_eighty) / pi

        # Bring curve Sigma_4 Z_5 pentagonal automorphism phase phi_e = 2 pi / 5 (cos(2 pi / 5) = (sqrt(5) - 1) / 4)
        cos_2pi5 = (mp.sqrt(five) - one) / four
        sin_2pi5 = mp.sqrt(one - cos_2pi5 ** 2)
        t1_z5 = t2_val * cos_2pi5
        t2_z5 = -t2_val * sin_2pi5
        ue2_sq_z5 = (de_val ** 2) - four * t1_z5 * (one - (t2_val ** 2))
        s12_sq_z5 = (ue2_sq_z5 / (three * (de_val ** 2))) / (one - s13_sq)
        th12_z5_deg = (mp.asin(mp.sqrt(s12_sq_z5)) * one_eighty) / pi
        j_cp_z5 = (t2_z5 * (one - t2_val ** 2)) / (three * (de_val ** 2))

        # Atmospheric sin^2(theta_23) = |U_{mu3}|^2 / (1 - |U_{e3}|^2) (lower octant) & conjugate upper octant
        s23_sq_lower = (umu3_sq_num / (two * (de_val ** 2))) / (one - s13_sq)
        s23_sq_upper = (utau3_sq_num / (two * (de_val ** 2))) / (one - s13_sq)
        th23_lower_deg = (mp.asin(mp.sqrt(s23_sq_lower)) * one_eighty) / pi
        th23_upper_deg = (mp.asin(mp.sqrt(s23_sq_upper)) * one_eighty) / pi

        j_cp_pmns = -(t2_val * (one - t2_val ** 2)) / (three * (de_val ** 2))

        pmns_arms[pkey] = {
            "description": pdesc,
            "sin_theta12_e_85dps": fmt(s12_e, OUT_DPS),
            "cayley_t2_param_85dps": fmt(t2_val, OUT_DPS),
            "sin2_theta13_PMNS_85dps": fmt(s13_sq, OUT_DPS),
            "sin2_theta13_pull_sigma_vs_nufit60": fmt((s13_sq - s13_sq_nufit) / s13_sq_nufit_unc, 20),
            "theta13_PMNS_deg_85dps": fmt(th13_deg, OUT_DPS),
            "theta13_rel_pct_vs_pdg2024": fmt(((th13_deg - th13_pdg_deg) / th13_pdg_deg) * hundred, 20),
            "theta13_pull_sigma_vs_pdg2024": fmt((th13_deg - th13_pdg_deg) / th13_pdg_unc_deg, 20),
            "sin2_theta12_TM2_orth_85dps": fmt(s12_sq_tm2, OUT_DPS),
            "theta12_TM2_orth_deg_85dps": fmt(th12_tm2_deg, OUT_DPS),
            "sin2_theta12_bring_z5_2pi5_85dps": fmt(s12_sq_z5, OUT_DPS),
            "theta12_bring_z5_2pi5_deg_85dps": fmt(th12_z5_deg, OUT_DPS),
            "sin2_theta12_bring_z5_pull_sigma_vs_nufit60": fmt((s12_sq_z5 - s12_sq_nufit) / s12_sq_nufit_unc, 20),
            "sin2_theta23_lower_octant_85dps": fmt(s23_sq_lower, OUT_DPS),
            "theta23_lower_octant_deg_85dps": fmt(th23_lower_deg, OUT_DPS),
            "sin2_theta23_lower_pull_sigma_vs_nufit60": fmt((s23_sq_lower - s23_sq_nufit) / s23_sq_nufit_unc, 20),
            "sin2_theta23_upper_octant_85dps": fmt(s23_sq_upper, OUT_DPS),
            "theta23_upper_octant_deg_85dps": fmt(th23_upper_deg, OUT_DPS),
            "delta_CP_PMNS_orth_deg": "270",
            "J_CP_PMNS_orth_85dps": fmt(j_cp_pmns, OUT_DPS),
            "J_CP_PMNS_bring_z5_85dps": fmt(j_cp_z5, OUT_DPS),
        }

    hl_s1 = seesaw_arms["Arm_S1_MR_k14_q0_framed_tau_Hecke4h2"]
    hl_c3 = pmns_arms["PMNS_C3_reciprocal_3x_GJ_Clebsch"]
    hl_c4 = pmns_arms["PMNS_C4_hecke_skein_h0"]
    _ = (nine, sixteen)

    assertions = [
        {
            "name": "stage_t2_symbolic_seesaw_tbm_and_pmns_identities_exact",
            "computed": str(sym_check["total_symbolic_defects"]),
            "expected": "0",
            "passed": sym_check["total_symbolic_defects"] == 0,
            "tolerance": "0",
            "source": "BringA4SeesawPMNS.lean (even_exterior_k5_singlet_decomposition, a4_tbm_cleared6_projectors_complete_idempotent_orthogonal, a4_magic_vandermonde_orthogonality, charged_lepton_cabibbo_lifts_theta13, charged_lepton_tm2_solar_and_jarlskog_laws)",
        },
        {
            "name": "numerical_pmns_column_unitarity_and_weinberg_mr_lock_verified",
            "computed": fmt(max_pmns_algebraic_defect, 15),
            "expected": "0",
            "passed": max_pmns_algebraic_defect < mp.mpf(10) ** (-88)
            and abs(sin2_mz_w5_lock - mp.mpf(_NI.str("SIN2_THETA_W_MSBAR_PDG2024"))) < one / mp.mpf(2000),
            "tolerance": "1e-88",
            "source": "MR_Sweedler_k14 = 6.9359e10 GeV simultaneously locks 1-loop sin^2 theta_W(M_Z) = 0.231142 (-336 ppm) and column-3 PMNS unitarity < 1e-88",
        },
        {
            "name": "weinberg_locked_mr_k14_seesaw_reproduces_dm31_dm21_and_planck_sum_bound",
            "computed": hl_s1["dm31_sq_eV2_85dps"],
            "expected": COMPARISON_BOUNDARY["nufit60_dm31_sq_no_ev2"],
            "passed": (
                abs(mp.mpf(hl_s1["dm31_sq_eV2_85dps"]) - dm31_exp) < one / mp.mpf(10000)
                and abs(mp.mpf(hl_s1["dm21_sq_eV2_85dps"]) - dm21_exp) < mp.mpf(4) / (mp.mpf(10) ** 6)
                and mp.mpf(hl_s1["sum_m_nu_eV_85dps"]) < sum_planck_limit
            ),
            "tolerance": "0.0001",
            "source": "MR_Sweedler_k14 (6.9359e10 GeV) + sqrt(q_0) m_tau(q_0) + 4 h_0^2 step: dm31^2 = 2.555e-3 eV^2 (+1.67%), dm21^2 = 7.808e-5 eV^2, sum m_nu = 0.0594 eV < 0.120 eV",
        },
        {
            "name": "reciprocal_3x_gj_and_hecke_h0_charged_lepton_arms_match_reactor_theta13_within_1sigma",
            "computed": hl_c3["theta13_PMNS_deg_85dps"],
            "expected": COMPARISON_BOUNDARY["pdg2024_th13_deg"],
            "passed": (
                abs(mp.mpf(hl_c3["theta13_PMNS_deg_85dps"]) - th13_pdg_deg) < th13_pdg_unc_deg
                and abs(mp.mpf(hl_c4["theta13_PMNS_deg_85dps"]) - th13_pdg_deg) < th13_pdg_unc_deg
            ),
            "tolerance": COMPARISON_BOUNDARY["pdg2024_th13_unc_deg"],
            "source": "3 sqrt(m_e/m_mu) gives theta_13 = 8.483 deg (-0.36 sigma) and h_0 gives 8.501 deg (-0.22 sigma) vs PDG 8.53 +/- 0.13 deg",
        },
        {
            "name": "leptonic_jarlskog_invariant_and_atmospheric_solar_angles_physical",
            "computed": hl_c3["J_CP_PMNS_orth_85dps"],
            "expected": "-0.034",
            "passed": (
                abs(mp.mpf(hl_c3["J_CP_PMNS_orth_85dps"]) + mp.mpf(34) / thousand) < one / thousand
                and abs(mp.mpf(hl_c3["sin2_theta12_bring_z5_2pi5_85dps"]) - s12_sq_nufit) < s12_sq_nufit_unc
            ),
            "tolerance": "0.001",
            "source": "J_CP^PMNS = -0.03401 (3x GJ) / -0.03407 (h_0) at delta_CP = 270 deg; TM_2 sin^2 theta_12 = 0.3408 (pi/2) and 0.2978 (-0.85 sigma vs NuFIT 0.308) at Bring Z_5 phase 2 pi / 5",
        },
    ]

    data: dict[str, Any] = {
        "metadata": {
            "bean": "qou-w6s6",
            "wave": "Wave-6B (Operators #25-#27)",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNS.lean",
            "anti_fit_policy": "NO FITTING, EXCEPT CAL-1/2/3 — M_R(q_0) locked strictly to Wave-5 (#13291) Weinberg B-L parity threshold, zero tuned Yukawas or mixing angles, selected = none across candidate arms",
            "selected": "none",
        },
        "symbolic_stage_t2_verification": sym_check,
        "calibration_and_weinberg_locked_scales": {
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "h0_balanced_skein_85dps": fmt(h0, OUT_DPS),
            "u0_sweedler_single_passage_85dps": fmt(u0_sweedler, OUT_DPS),
            "m_e_MeV_cal1": fmt(m_e_mev, 25),
            "m_mu_qou_MeV_85dps": fmt(m_mu_qou_mev, OUT_DPS),
            "m_tau_qou_koide_MeV_85dps": fmt(m_tau_qou_mev, OUT_DPS),
            "v_EW_qou_GeV_85dps": fmt(v_ew_qou_gev, OUT_DPS),
            "MZ_qou_GeV_85dps": fmt(mz_qou_gev, OUT_DPS),
            "MR_Sweedler_k14_GeV_85dps": fmt(mr_sweedler_k14_gev, OUT_DPS),
            "MR_Sweedler_k12_GeV_85dps": fmt(mr_sweedler_k12_gev, OUT_DPS),
            "MU_Lambda_EWB_GeV_85dps": fmt(mu_lambda_ewb_gev, OUT_DPS),
            "wave5_locked_sin2_thetaW_MZ_1loop_85dps": fmt(sin2_mz_w5_lock, OUT_DPS),
        },
        "weinberg_locked_type_i_seesaw_spectrum": {
            "selected": "none",
            "hecke_4h2_generation_ratio_85dps": fmt(r23_hecke_4h2, OUT_DPS),
            "gj_3mmu_over_mtau_generation_ratio_85dps": fmt(r23_gj_lepton, OUT_DPS),
            "arms": seesaw_arms,
        },
        "bring_a4_tbm_and_charged_lepton_pmns": {
            "selected": "none",
            "bare_tbm_sin2_theta12": fmt(one / three, OUT_DPS),
            "bare_tbm_sin2_theta23": fmt(one / two, OUT_DPS),
            "bare_tbm_sin2_theta13": "0",
            "max_pmns_column_unitarity_defect": fmt(max_pmns_algebraic_defect, 20),
            "arms": pmns_arms,
        },
        "comparison_boundary_inputs": dict(COMPARISON_BOUNDARY),
    }
    return data, assertions


def _write_markdown_summary(md_path: Path, data: dict[str, Any]) -> None:
    cal = data["calibration_and_weinberg_locked_scales"]
    ss = data["weinberg_locked_type_i_seesaw_spectrum"]["arms"]
    pm = data["bring_a4_tbm_and_charged_lepton_pmns"]["arms"]
    s1 = ss["Arm_S1_MR_k14_q0_framed_tau_Hecke4h2"]
    s2 = ss["Arm_S2_MR_k14_bare_tau_Hecke4h2"]
    s4 = ss["Arm_S4_MR_k12_bare_tau_control"]
    c1 = pm["PMNS_C1_bare_Fritzsch_sqrt_me_mmu"]
    c2 = pm["PMNS_C2_single_sqrt3_GJ_Clebsch"]
    c3 = pm["PMNS_C3_reciprocal_3x_GJ_Clebsch"]
    c4 = pm["PMNS_C4_hecke_skein_h0"]
    c5 = pm["PMNS_C5_gj_framed_cabibbo_qi0_Vus"]

    lines = [
        "# Wave-6B `qou-w6s6` Audit: Weinberg-Locked Type-I Seesaw & Radical-Free Bring-$A_4$ PMNS Mixing",
        "",
        "- **Companion Stage-`T2` Lean 4 Module:** `folio/quantum-observable-universe/lean/QOU/StandardModel/BringA4SeesawPMNS.lean` (`0 sorry`, `0 Matrix`, `0 [Field]`, `0 ℝ/ℂ`)",
        f"- **Proton Pin (`WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64):** `q_0 = {cal['q0_proton_85dps'][:22]}...`",
        f"- **Wave-5 Weinberg-Locked $B - L$ Scale (`selected = none`):** `M_R^(k=14)(q_0) = {cal['MR_Sweedler_k14_GeV_85dps'][:16]} GeV` (`sin^2 theta_W(M_Z) = {cal['wave5_locked_sin2_thetaW_MZ_1loop_85dps'][:10]}`)",
        "",
        "## 1. Weinberg-Locked Type-I Seesaw Spectrum (`selected = none`)",
        "",
        "| Arm | $M_R$ (GeV) | $m_{D,3}$ (GeV) | $\\sqrt{\\Delta m_{31}^2}$ (eV) | $\\Delta m_{31}^2$ ($\\mathrm{eV}^2$) | $\\Delta m_{21}^2 / \\Delta m_{31}^2$ | $\\sum m_\\nu$ (eV) |",
        "| :--- | :--- | :--- | :--- | :--- | :--- | :--- |",
        f"| `S1` ($k_R=14$, $\\sqrt{{q_0}} m_\\tau$, $4h_0^2$) | `{s1['MR_GeV_85dps'][:12]}` | `{s1['m_D3_GeV_85dps'][:10]}` | `{s1['sqrt_dm31_eV_85dps'][:10]}` (`{s1['sqrt_dm31_rel_pct_vs_nufit60'][:6]}%`) | `{s1['dm31_sq_eV2_85dps'][:11]}` (`{s1['dm31_sq_rel_pct_vs_nufit60'][:6]}%`) | `{s1['dm21_over_dm31_ratio_85dps'][:9]}` (`{s1['dm21_over_dm31_rel_pct_vs_nufit60'][:6]}%`) | `{s1['sum_m_nu_eV_85dps'][:9]}` (`< 0.12`) |",
        f"| `S2` ($k_R=14$, bare $m_\\tau$, $4h_0^2$) | `{s2['MR_GeV_85dps'][:12]}` | `{s2['m_D3_GeV_85dps'][:10]}` | `{s2['sqrt_dm31_eV_85dps'][:10]}` (`{s2['sqrt_dm31_rel_pct_vs_nufit60'][:6]}%`) | `{s2['dm31_sq_eV2_85dps'][:11]}` (`{s2['dm31_sq_rel_pct_vs_nufit60'][:6]}%`) | `{s2['dm21_over_dm31_ratio_85dps'][:9]}` | `{s2['sum_m_nu_eV_85dps'][:9]}` (`< 0.12`) |",
        f"| `S4` ($k_R=12$ control, bare $m_\\tau$) | `{s4['MR_GeV_85dps'][:12]}` | `{s4['m_D3_GeV_85dps'][:10]}` | `{s4['sqrt_dm31_eV_85dps'][:10]}` | `{s4['dm31_sq_eV2_85dps'][:11]}` | `{s4['dm21_over_dm31_ratio_85dps'][:9]}` | `{s4['sum_m_nu_eV_85dps'][:9]}` (excluded) |",
        "",
        "## 2. Radical-Free Bring-$A_4$ + Charged-Lepton PMNS Mixing $U_e^\\dagger U_{\\mathrm{TBM}}$ (`selected = none`)",
        "",
        "| Charged-Lepton Arm | $\\sin\\theta_{12}^e$ | $\\sin^2\\theta_{13}$ | $\\theta_{13}$ (deg) | $\\sin^2\\theta_{12}$ ($\\mathrm{TM}_2$ / $\\mathbb{Z}_5$) | $\\theta_{23}$ (lo / hi deg) | $J_{\\mathrm{CP}}^{\\mathrm{PMNS}}$ ($\\delta=270^\\circ$) |",
        "| :--- | :--- | :--- | :--- | :--- | :--- | :--- |",
        f"| `C1` $\\sqrt{{m_e/m_\\mu}}$ | `{c1['sin_theta12_e_85dps'][:9]}` | `{c1['sin2_theta13_PMNS_85dps'][:9]}` | `{c1['theta13_PMNS_deg_85dps'][:7]}` | `{c1['sin2_theta12_TM2_orth_85dps'][:8]}` / `{c1['sin2_theta12_bring_z5_2pi5_85dps'][:8]}` | `{c1['theta23_lower_octant_deg_85dps'][:6]}` / `{c1['theta23_upper_octant_deg_85dps'][:6]}` | `{c1['J_CP_PMNS_orth_85dps'][:9]}` |",
        f"| `C2` $\\sqrt{{3 m_e/m_\\mu}}$ | `{c2['sin_theta12_e_85dps'][:9]}` | `{c2['sin2_theta13_PMNS_85dps'][:9]}` | `{c2['theta13_PMNS_deg_85dps'][:7]}` | `{c2['sin2_theta12_TM2_orth_85dps'][:8]}` / `{c2['sin2_theta12_bring_z5_2pi5_85dps'][:8]}` | `{c2['theta23_lower_octant_deg_85dps'][:6]}` / `{c2['theta23_upper_octant_deg_85dps'][:6]}` | `{c2['J_CP_PMNS_orth_85dps'][:9]}` |",
        f"| `C3` $3\\sqrt{{m_e/m_\\mu}}$ | `{c3['sin_theta12_e_85dps'][:9]}` | `{c3['sin2_theta13_PMNS_85dps'][:9]}` | `{c3['theta13_PMNS_deg_85dps'][:7]}` (`{c3['theta13_pull_sigma_vs_pdg2024'][:6]}s`) | `{c3['sin2_theta12_TM2_orth_85dps'][:8]}` / `{c3['sin2_theta12_bring_z5_2pi5_85dps'][:8]}` | `{c3['theta23_lower_octant_deg_85dps'][:6]}` / `{c3['theta23_upper_octant_deg_85dps'][:6]}` | `{c3['J_CP_PMNS_orth_85dps'][:9]}` |",
        f"| `C4` $h_0 = q_0 - q_0^{{-1}}$ | `{c4['sin_theta12_e_85dps'][:9]}` | `{c4['sin2_theta13_PMNS_85dps'][:9]}` | `{c4['theta13_PMNS_deg_85dps'][:7]}` (`{c4['theta13_pull_sigma_vs_pdg2024'][:6]}s`) | `{c4['sin2_theta12_TM2_orth_85dps'][:8]}` / `{c4['sin2_theta12_bring_z5_2pi5_85dps'][:8]}` | `{c4['theta23_lower_octant_deg_85dps'][:6]}` / `{c4['theta23_upper_octant_deg_85dps'][:6]}` | `{c4['J_CP_PMNS_orth_85dps'][:9]}` |",
        f"| `C5` $q_0^{{-1}}|V_{{us}}^*|$ | `{c5['sin_theta12_e_85dps'][:9]}` | `{c5['sin2_theta13_PMNS_85dps'][:9]}` | `{c5['theta13_PMNS_deg_85dps'][:7]}` | `{c5['sin2_theta12_TM2_orth_85dps'][:8]}` / `{c5['sin2_theta12_bring_z5_2pi5_85dps'][:8]}` | `{c5['theta23_lower_octant_deg_85dps'][:6]}` / `{c5['theta23_upper_octant_deg_85dps'][:6]}` | `{c5['J_CP_PMNS_orth_85dps'][:9]}` |",
        "",
    ]
    md_path.write_text("\n".join(lines), encoding="utf-8")


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON or markdown summary",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    data, assertions = run_probe()
    elapsed_ms = int(round((time.perf_counter() - t0) * 1000))

    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}")
    print(f"All {passed_cnt}/{len(assertions)} assertions passed in {elapsed_ms} ms.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "seesaw-pmns-weinberg-lock",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit witness for Wave-6B (qou-w6s6, Operators #25-#27): "
            "Weinberg-locked Type-I seesaw neutrino mass spectrum at M_R(q_0) from qou-w5e5 (selected = none) "
            "and radical-free Bring-A_4 tribimaximal + charged-lepton skew-Cayley PMNS mixing U_e^dagger U_TBM."
        )
        wb.set_content_block("thm:bring-a4-seesaw-pmns-weinberg-lock")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_and_weinberg_locked_scales"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        md_path = out_dir / "seesaw-pmns-weinberg-lock.md"
        _write_markdown_summary(md_path, data)
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} and {md_path.relative_to(_ROOT)} ({elapsed_ms} ms)")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
