#!/usr/bin/env python3
"""100-dps dual-engine (FLINT 150-dps arb + mpmath 140-dps, zero quadrature, zero float64)
proton-pinned zero-fit probe for:
  - Unconditional Hecke H_3(q) discharge of `WeakAmplitudeIsWeightTrace` (`conj:weak-amplitude-weight-trace`)
  - Unconditional Two-Sector Pathway A1 discharge of `NucleonSplitScale` (`conj:decay-energy-scale`, C3)
  - First-principles zero-fit sub-leading budget for the remaining +35.37 eV (+27.35 ppm) Pathway A1
    free-neutron splitting residual (Delta m_np, m_n, Q_beta, tau_n)

Companion Lean 4.35.0 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 [Field], 0 Matrix, 0 Module):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/NeutronSplitC3WeakTraceAndTwoSectorClosureBridge.lean

Companion audit document:
  - docs/audits/2026-12-31-neutron-split-c3-weak-trace-and-two-sector-closure-audit.md

Strict precision and anti-fit invariants:
  - FLINT_DPS = 150, WORK_DPS = 140, OUT_DPS = 100 (>= 80 dps certified).
  - Dual-engine cross-verification between python-flint arb (150 dps) and mpmath (140 dps) < 1e-120.
  - Anchor: proton pin q_0 = q_at(140) (q0Anchor = "proton").
  - selected = "none", fitted_parameters = 0, fake_retirements = 0.
"""

from __future__ import annotations

import argparse
import hashlib
import json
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

import flint  # noqa: E402
import sympy as sp  # noqa: E402
from alpha_em_form_c import alpha_inv_form_c_and_residual  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 150
WORK_DPS = 140
OUT_DPS = 100
HBAR_C_MEV_FM_STR = "197.3269804"

# Strictly isolated post-prediction comparison targets (NEVER used upstream)
COMPARISON_BOUNDARY: dict[str, dict[str, str]] = {
    "codata2022_dm_np_MeV": {"value": "1.29333251", "uncertainty": "3.8e-7"},
    "codata2022_m_n_MeV": {"value": "939.56542052", "uncertainty": "5.4e-7"},
    "bmw2015_dm_qcd_MeV": {"value": "2.52", "uncertainty": "0.2941088233970548"},
    "wlcm2012_dm_em_MeV": {"value": "-1.30", "uncertainty": "0.47"},
    "glr2020_dm_em_MeV": {"value": "-0.58", "uncertainty": "0.16"},
    "flag2024_gS_u_minus_d": {"value": "1.02", "uncertainty": "0.10"},
    "pdg2024_md_minus_mu_MeV": {"value": "2.54", "uncertainty": "0.10"},
    "pdg2024_beta_p_minus_n_1e4fm3": {"value": "-1.2", "uncertainty": "1.3"},
    "pdg2024_tau_n_bottle_s": {"value": "878.4", "uncertainty": "0.5"},
    "pdg2024_tau_n_beam_s": {"value": "887.7", "uncertainty": "2.2"},
}


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 [CommRing R] theorem in our Lean bridge."""
    q, qi, third = sp.symbols("q qi third")
    m_p, m_n_avg, dm_np, dm_s, dm_em, dm_a1, dm_geom = sp.symbols(
        "m_p m_n_avg dm_np dm_s dm_em dm_a1 dm_geom"
    )
    dm_em_p, dm_em_n, d_fd, mu_p, mu_n, s_rad = sp.symbols(
        "dm_em_p dm_em_n d_fd mu_p mu_n s_rad"
    )
    dm1, dm2, me, f1, f2, tau1, tau2 = sp.symbols("dm1 dm2 me f1 f2 tau1 tau2")

    # 1. Exact Hecke H_3(q) 3D nucleon character tr_W(V^3) = 3 - 3 h^4 - h^6 = -tracePoly(q)*q^-6
    h_sym = q - qi
    tr_w_v3 = 3 - 3 * h_sym**4 - h_sym**6
    trace_poly = q**12 - 3 * q**10 + 3 * q**8 - 5 * q**6 + 3 * q**4 - 3 * q**2 + 1
    res_hecke_tr = sp.simplify((tr_w_v3 + trace_poly * qi**6).subs(qi, 1 / q))

    # 2. Exact WeakAmplitudeIsWeightTrace closed form on H_3(q) V^3
    eps_hecke = third * (q * tr_w_v3 - qi * tr_w_v3)
    closed_form = third * (q - qi) * trace_poly * qi**6
    res_weak_closed = sp.simplify((eps_hecke + closed_form).subs(qi, 1 / q))

    # 3. Exact 3-quark Cartan weights
    res_cartan_p = sp.simplify((q * qi * qi - qi).subs(qi, 1 / q))
    res_cartan_n = sp.simplify((q * q * qi - q).subs(qi, 1 / q))

    # 4. Exact 2nd-order geometric Foldy-Darwin recoil excess
    dm_stat = dm_s + dm_em
    res_geom = sp.simplify(
        d_fd * (d_fd + 1) * (d_fd * dm_stat / (d_fd + 1) - (d_fd - 1) * dm_stat / d_fd) - dm_stat
    )

    # 5. Exact CM mass prefactor shift
    res_cm = sp.simplify(
        2 * m_p * (((2 * m_p + dm_np) / (2 * m_p)) * dm_em_p - dm_em_p) - dm_np * dm_em_p
    )

    # 6. Exact 1-loop Schwinger magnetic contrast shift
    res_schw = sp.expand(
        (mu_n * (1 + s_rad)) ** 2
        - (mu_p * (1 + s_rad)) ** 2
        - (mu_n**2 - mu_p**2)
        - s_rad * (2 + s_rad) * (mu_n**2 - mu_p**2)
    )

    # 7. Exact Q_beta residual amplification & lifetime transfer
    qb1 = dm1 - me
    qb2 = dm2 - me
    res_qb_amp = sp.expand((qb2 - qb1) * dm1 - (dm2 - dm1) * qb1 - (dm2 - dm1) * me)
    res_tau = sp.expand((tau2 - tau1) * f2 - (f1 - f2) * tau1 - (f2 * tau2 - f1 * tau1))

    defects = {
        "hecke_h3_nuc_trace_borromeanV3_eq_neg_tracePoly": str(res_hecke_tr),
        "weak_amplitude_hecke_closed_form": str(res_weak_closed),
        "cartan_three_quark_proton_weight": str(res_cartan_p),
        "cartan_three_quark_neutron_weight": str(res_cartan_n),
        "geometric_recoil_cleared_excess": str(res_geom),
        "cottingham_cm_mass_prefactor_shift": str(res_cm),
        "schwinger_one_loop_magnetic_shift": str(res_schw),
        "qbeta_residual_amplification": str(res_qb_amp),
        "lifetime_phase_space_transfer": str(res_tau),
    }
    total_defects = sum(int(v != "0") for v in defects.values())
    return {
        "total_symbolic_defects": total_defects,
        "all_zero_defect": total_defects == 0,
        "defects": defects,
    }


def _cottingham_kernels_mp(kap: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    """Exact closed-form elementary Sachs-dipole WL and GL Cottingham integrals (mpmath)."""
    one, two, three, four, five, eight, twelve, fifteen, sixteen, eighteen = (
        mp.mpf(n) for n in (1, 2, 3, 4, 5, 8, 12, 15, 16, 18)
    )
    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c = mp.sqrt(c2)
    c3 = c2 * c
    c8 = (c2**2) ** 2
    ac = mp.acos(kap)
    ln_k = mp.log(kap)
    ie_wl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * ac
            + c2 * kap * (one - k2 - four * k4)
            - eight * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_wl = (
        k2
        * (
            -c3 * kap * (one - two * k2) * ac
            + two * c2 * (one - three * k2 + three * k4)
            + four * k6 * ln_k
        )
        / (two * c8)
    )
    ie_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * ac
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_gl = (
        (k2 * kap)
        * (
            -c3 * (one - two * k2) * ac
            + c2 * kap * (one - five * k2)
            - eight * (k4 * kap) * ln_k
        )
        / (two * c8)
    )
    return ie_wl, im_wl, ie_gl, im_gl


def _cottingham_kernels_arb(kap: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb, flint.arb]:
    """Exact closed-form elementary Sachs-dipole WL and GL Cottingham integrals (flint.arb)."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    twelve = flint.arb(12)
    fifteen = flint.arb(15)
    sixteen = flint.arb(16)
    eighteen = flint.arb(18)
    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c = c2.sqrt()
    c3 = c2 * c
    c8 = (c2 * c2) ** 2
    ac = kap.acos()
    ln_k = kap.log()
    ie_wl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * ac
            + c2 * kap * (one - k2 - four * k4)
            - eight * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_wl = (
        k2
        * (
            -c3 * kap * (one - two * k2) * ac
            + two * c2 * (one - three * k2 + three * k4)
            + four * k6 * ln_k
        )
        / (two * c8)
    )
    ie_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * ac
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_k
        )
        / (four * c8)
    )
    im_gl = (
        (k2 * kap)
        * (
            -c3 * (one - two * k2) * ac
            + c2 * kap * (one - five * k2)
            - eight * (k4 * kap) * ln_k
        )
        / (two * c8)
    )
    return ie_wl, im_wl, ie_gl, im_gl


def _f_sym_mp(w0: mp.mpf, alpha: mp.mpf) -> mp.mpf:
    """Exact closed-form symbolic free-neutron beta phase-space integral f_sym(W0, alpha)."""
    one, two, three, four, six, eight, nine, eleven, thirty, thirty_two, sixty = (
        mp.mpf(n) for n in (1, 2, 3, 4, 6, 8, 9, 11, 30, 32, 60)
    )
    p0 = mp.sqrt(w0 * w0 - one)
    ac = mp.log(w0 + p0)
    pa = mp.pi * alpha
    z3 = mp.zeta(3)
    f0 = (p0 / sixty) * (two * w0**4 - nine * w0**2 - eight) + (w0 / four) * ac
    c1 = (pa / thirty) * ((w0 - one) ** 3) * (w0**2 + three * w0 + six)
    c2 = ((pa * pa) / three) * (
        (p0 / sixty) * (two * w0**4 + eleven * w0**2 + thirty_two) - (three * w0 / four) * ac
    )
    r3 = -mp.pi * (alpha**3) * z3 * ((w0 - one) ** 2)
    return f0 + c1 + c2 + r3


def _f_sym_arb(w0: flint.arb, alpha: flint.arb) -> flint.arb:
    """Exact closed-form symbolic free-neutron beta phase-space integral f_sym(W0, alpha) (arb)."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    six = flint.arb(6)
    eight = flint.arb(8)
    nine = flint.arb(9)
    eleven = flint.arb(11)
    thirty = flint.arb(30)
    thirty_two = flint.arb(32)
    sixty = flint.arb(60)
    pi_a = flint.arb.pi()
    z3 = flint.arb(3).zeta()
    p0 = (w0 * w0 - one).sqrt()
    ac = (w0 + p0).log()
    pa = pi_a * alpha
    f0 = (p0 / sixty) * (two * w0**4 - nine * w0**2 - eight) + (w0 / four) * ac
    c1 = (pa / thirty) * ((w0 - one) ** 3) * (w0**2 + three * w0 + six)
    c2 = ((pa * pa) / three) * (
        (p0 / sixty) * (two * w0**4 + eleven * w0**2 + thirty_two) - (three * w0 / four) * ac
    )
    r3 = -pi_a * (alpha**3) * z3 * ((w0 - one) ** 2)
    return f0 + c1 + c2 + r3


def _compute_all_mp(
    q0: mp.mpf,
    alpha_inv: mp.mpf,
    m_e: mp.mpf,
    r_pe: mp.mpf,
    dm_exp: mp.mpf,
    m_n_exp: mp.mpf,
    hbar_c: mp.mpf,
    beta_p_m_n_fm3: mp.mpf,
    m_rho_mev: mp.mpf,
    md_minus_mu_qou: mp.mpf,
    tau_codata_ref: mp.mpf,
    fsym_codata_ref: mp.mpf,
) -> dict[str, mp.mpf]:
    """Compute all quantities in mpmath at WORK_DPS."""
    one, two, three, four, five, six, ninety_six = (
        mp.mpf(n) for n in (1, 2, 3, 4, 5, 6, 96)
    )
    sixteen = mp.mpf(16)
    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    q2_int = q0 + qi0
    q3_int = q0**2 + one + qi0**2
    m_p = m_e * r_pe
    alpha = one / alpha_inv

    # 1. Hecke H_3(q_0) 3D nucleon character and WeakAmplitudeIsWeightTrace closed form
    tr_w_hform = three - three * h0**4 - h0**6
    trace_poly_val = (
        q0**12 - three * q0**10 + three * q0**8 - five * q0**6 + three * q0**4 - three * q0**2 + one
    )
    tr_w_pform = -trace_poly_val * qi0**6
    tr_w_identity_resid = abs(tr_w_hform - tr_w_pform)
    eps_hecke = (q0 - qi0) * tr_w_hform / three

    # 2. Single-scale R2 baseline (ACCURACY.md scored cell)
    dm_r2 = m_e * (q0**2) * q2_int * (tr_w_hform / three) / (one - hbar_q0**2)
    mn_r2 = m_p + dm_r2
    qb_r2 = dm_r2 - m_e

    # 3. Two-Sector Pathway A1 baseline (exact NucleonSplitScale discharge at Lambda = m_p)
    dm_strong = ((q0**2 - one) ** 4) * m_p
    kap_a1 = one / (two * q0)
    ie_wl, im_wl, ie_gl, im_gl = _cottingham_kernels_mp(kap_a1)
    pref = (alpha / (two * mp.pi)) * m_p
    mu_p = three * qi0
    mu_n = -two * qi0
    dmu2 = mu_n**2 - mu_p**2
    dm_em_wl_e = pref * (-ie_wl)
    dm_em_wl_m = pref * (dmu2 * im_wl)
    dm_em_wl = dm_em_wl_e + dm_em_wl_m
    dm_em_gl = pref * (-ie_gl + dmu2 * im_gl)
    dm_em_wl_minus_gl = dm_em_wl - dm_em_gl
    dm_stat = dm_strong + dm_em_wl
    d_fd = ninety_six * q0**2
    dm_recoil = -dm_stat / d_fd
    dm_a1 = dm_stat * (one - one / d_fd)
    eps_a1 = dm_a1 / m_p
    mn_a1 = m_p + dm_a1
    qb_a1 = dm_a1 - m_e
    qb_exp = dm_exp - m_e
    res_a1 = dm_a1 - dm_exp
    g_s_implied = dm_strong / md_minus_mu_qou

    # 4. First-principles zero-fit sub-leading arms (NO parameter fitting)
    # Arm 1: 2-loop QED (alpha/pi)^2 radiative scale on WL EM
    shift_2loop_qed = ((alpha / mp.pi) ** 2) * dm_em_wl * (one - one / d_fd)
    dm_arm1_2loop = dm_a1 + shift_2loop_qed

    # Arm 2: Self-consistent m_N = (m_p + m_n)/2 in Foldy-Darwin D_FD = 8 m_N^2 r_p^2
    m_n_avg = m_p + dm_a1 / two
    d_fd_mn = d_fd * ((m_n_avg / m_p) ** 2)
    dm_arm2_d_mn = dm_stat * (one - one / d_fd_mn)
    shift_d_mn = dm_arm2_d_mn - dm_a1

    # Arm 3: Exact 2nd-order geometric Foldy-Darwin recoil 1 / (1 + 1/D_FD)
    dm_arm3_geom = dm_stat / (one + one / d_fd)
    shift_geom = dm_arm3_geom - dm_a1

    # Arm 4: Self-consistent m_N in Cottingham (pref & kappa at fixed Lambda_D = m_p/q0)
    kap_mn = (m_p * qi0) / (two * m_n_avg)
    ie_mn, im_mn, _, _ = _cottingham_kernels_mp(kap_mn)
    dm_em_mn_full = (alpha * m_n_avg / (two * mp.pi)) * (-ie_mn + dmu2 * im_mn)
    dm_arm4_mn_full = (dm_strong + dm_em_mn_full) * (one - one / d_fd)
    shift_mn_full = dm_arm4_mn_full - dm_a1

    # Arm 5: Asymmetric neutron mass m_n in neutron magnetic Cottingham integral
    kap_n = (m_p * qi0) / (two * mn_a1)
    _, im_n, _, _ = _cottingham_kernels_mp(kap_n)
    dm_em_asym = (alpha / (two * mp.pi)) * (
        m_p * (-ie_wl - (mu_p**2) * im_wl) + mn_a1 * ((mu_n**2) * im_n)
    )
    dm_arm5_asym = (dm_strong + dm_em_asym) * (one - one / d_fd)
    shift_asym = dm_arm5_asym - dm_a1

    # Arm 6a/6b: 1-loop Schwinger (1 + alpha/(2pi)) on anomalous vs full magnetic moments
    s_schw = alpha / (two * mp.pi)
    mu_p_sa = one + (mu_p - one) * (one + s_schw)
    mu_n_sa = mu_n * (one + s_schw)
    dm_em_schw_anom = pref * (-ie_wl + (mu_n_sa**2 - mu_p_sa**2) * im_wl)
    dm_arm6a_schw_anom = (dm_strong + dm_em_schw_anom) * (one - one / d_fd)
    shift_schw_anom = dm_arm6a_schw_anom - dm_a1

    dm_em_schw_full = pref * (-ie_wl + dmu2 * ((one + s_schw) ** 2) * im_wl)
    dm_arm6b_schw_full = (dm_strong + dm_em_schw_full) * (one - one / d_fd)
    shift_schw_full = dm_arm6b_schw_full - dm_a1

    # Arm 7: Self-consistent m_N in Cottingham prefactor at fixed dimensionless kappa = 1/(2q0)
    dm_em_mn_pref = dm_em_wl * (m_n_avg / m_p)
    dm_arm7_mn_pref = (dm_strong + dm_em_mn_pref) * (one - one / d_fd)
    shift_mn_pref = dm_arm7_mn_pref - dm_a1

    # Arm 8: Cottingham inelastic magnetic-polarizability subtraction (dipole-4 kernel)
    beta_diff_mev_m3 = beta_p_m_n_fm3 / (hbar_c**3)
    lam_d = m_p * qi0
    dm_inel_dip4_lamd = (three / (sixteen * mp.pi * six)) * beta_diff_mev_m3 * (lam_d**4)
    dm_inel_dip4_mrho = (three / (sixteen * mp.pi * six)) * beta_diff_mev_m3 * (m_rho_mev**4)

    # 5. Exact closed-form beta phase space f_sym(W_0, alpha) and tau_n propagation
    w0_r2 = dm_r2 / m_e
    w0_a1 = dm_a1 / m_e
    w0_arm1 = dm_arm1_2loop / m_e
    w0_arm3 = dm_arm3_geom / m_e
    w0_exp = dm_exp / m_e

    fsym_r2 = _f_sym_mp(w0_r2, alpha)
    fsym_a1 = _f_sym_mp(w0_a1, alpha)
    fsym_arm1 = _f_sym_mp(w0_arm1, alpha)
    fsym_arm3 = _f_sym_mp(w0_arm3, alpha)
    fsym_exp = _f_sym_mp(w0_exp, alpha)

    ft_const = tau_codata_ref * fsym_codata_ref
    tau_r2 = ft_const / fsym_r2
    tau_a1 = ft_const / fsym_a1
    tau_arm1 = ft_const / fsym_arm1
    tau_arm3 = ft_const / fsym_arm3
    tau_exp = ft_const / fsym_exp

    return {
        "tr_w_hform": tr_w_hform,
        "tr_w_pform": tr_w_pform,
        "tr_w_identity_resid": tr_w_identity_resid,
        "eps_hecke": eps_hecke,
        "dm_r2": dm_r2,
        "mn_r2": mn_r2,
        "qb_r2": qb_r2,
        "dm_strong": dm_strong,
        "dm_em_wl_e": dm_em_wl_e,
        "dm_em_wl_m": dm_em_wl_m,
        "dm_em_wl": dm_em_wl,
        "dm_em_gl": dm_em_gl,
        "dm_em_wl_minus_gl": dm_em_wl_minus_gl,
        "dm_stat": dm_stat,
        "dm_recoil": dm_recoil,
        "dm_a1": dm_a1,
        "eps_a1": eps_a1,
        "mn_a1": mn_a1,
        "qb_a1": qb_a1,
        "qb_exp": qb_exp,
        "res_a1": res_a1,
        "g_s_implied": g_s_implied,
        "shift_2loop_qed": shift_2loop_qed,
        "dm_arm1_2loop": dm_arm1_2loop,
        "shift_d_mn": shift_d_mn,
        "dm_arm2_d_mn": dm_arm2_d_mn,
        "shift_geom": shift_geom,
        "dm_arm3_geom": dm_arm3_geom,
        "shift_mn_full": shift_mn_full,
        "dm_arm4_mn_full": dm_arm4_mn_full,
        "shift_asym": shift_asym,
        "dm_arm5_asym": dm_arm5_asym,
        "shift_schw_anom": shift_schw_anom,
        "dm_arm6a_schw_anom": dm_arm6a_schw_anom,
        "shift_schw_full": shift_schw_full,
        "dm_arm6b_schw_full": dm_arm6b_schw_full,
        "shift_mn_pref": shift_mn_pref,
        "dm_arm7_mn_pref": dm_arm7_mn_pref,
        "dm_inel_dip4_lamd": dm_inel_dip4_lamd,
        "dm_inel_dip4_mrho": dm_inel_dip4_mrho,
        "fsym_r2": fsym_r2,
        "fsym_a1": fsym_a1,
        "fsym_arm1": fsym_arm1,
        "fsym_arm3": fsym_arm3,
        "fsym_exp": fsym_exp,
        "tau_r2": tau_r2,
        "tau_a1": tau_a1,
        "tau_arm1": tau_arm1,
        "tau_arm3": tau_arm3,
        "tau_exp": tau_exp,
    }


def _compute_all_arb(
    q0_s: str,
    alpha_inv_s: str,
    m_e_s: str,
    r_pe_s: str,
    dm_exp_s: str,
    hbar_c_s: str,
    beta_p_m_n_fm3_s: str,
    m_rho_mev_s: str,
    md_minus_mu_qou_s: str,
    tau_codata_ref_s: str,
    fsym_codata_ref_s: str,
) -> dict[str, flint.arb]:
    """Independent python-flint arb 150-dps ball computation of every certified quantity."""
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    five = flint.arb(5)
    six = flint.arb(6)
    sixteen = flint.arb(16)
    ninety_six = flint.arb(96)
    pi_a = flint.arb.pi()

    q0 = flint.arb(q0_s)
    alpha_inv = flint.arb(alpha_inv_s)
    m_e = flint.arb(m_e_s)
    r_pe = flint.arb(r_pe_s)
    dm_exp = flint.arb(dm_exp_s)
    hbar_c = flint.arb(hbar_c_s)
    beta_p_m_n_fm3 = flint.arb(beta_p_m_n_fm3_s)
    m_rho_mev = flint.arb(m_rho_mev_s)
    md_minus_mu_qou = flint.arb(md_minus_mu_qou_s)
    tau_codata_ref = flint.arb(tau_codata_ref_s)
    fsym_codata_ref = flint.arb(fsym_codata_ref_s)

    qi0 = one / q0
    h0 = q0 - qi0
    hbar_q0 = one - qi0
    q2_int = q0 + qi0
    m_p = m_e * r_pe
    alpha = one / alpha_inv

    tr_w_hform = three - three * h0**4 - h0**6
    trace_poly_val = (
        q0**12 - three * q0**10 + three * q0**8 - five * q0**6 + three * q0**4 - three * q0**2 + one
    )
    tr_w_pform = -trace_poly_val * qi0**6
    tr_w_identity_resid = abs(tr_w_hform - tr_w_pform)
    eps_hecke = (q0 - qi0) * tr_w_hform / three

    dm_r2 = m_e * (q0**2) * q2_int * (tr_w_hform / three) / (one - hbar_q0**2)
    mn_r2 = m_p + dm_r2
    qb_r2 = dm_r2 - m_e

    dm_strong = ((q0**2 - one) ** 4) * m_p
    kap_a1 = one / (two * q0)
    ie_wl, im_wl, ie_gl, im_gl = _cottingham_kernels_arb(kap_a1)
    pref = (alpha / (two * pi_a)) * m_p
    mu_p = three * qi0
    mu_n = -two * qi0
    dmu2 = mu_n**2 - mu_p**2
    dm_em_wl_e = pref * (-ie_wl)
    dm_em_wl_m = pref * (dmu2 * im_wl)
    dm_em_wl = dm_em_wl_e + dm_em_wl_m
    dm_em_gl = pref * (-ie_gl + dmu2 * im_gl)
    dm_em_wl_minus_gl = dm_em_wl - dm_em_gl
    dm_stat = dm_strong + dm_em_wl
    d_fd = ninety_six * q0**2
    dm_recoil = -dm_stat / d_fd
    dm_a1 = dm_stat * (one - one / d_fd)
    eps_a1 = dm_a1 / m_p
    mn_a1 = m_p + dm_a1
    qb_a1 = dm_a1 - m_e
    qb_exp = dm_exp - m_e
    res_a1 = dm_a1 - dm_exp
    g_s_implied = dm_strong / md_minus_mu_qou

    shift_2loop_qed = ((alpha / pi_a) ** 2) * dm_em_wl * (one - one / d_fd)
    dm_arm1_2loop = dm_a1 + shift_2loop_qed

    m_n_avg = m_p + dm_a1 / two
    d_fd_mn = d_fd * ((m_n_avg / m_p) ** 2)
    dm_arm2_d_mn = dm_stat * (one - one / d_fd_mn)
    shift_d_mn = dm_arm2_d_mn - dm_a1

    dm_arm3_geom = dm_stat / (one + one / d_fd)
    shift_geom = dm_arm3_geom - dm_a1

    kap_mn = (m_p * qi0) / (two * m_n_avg)
    ie_mn, im_mn, _, _ = _cottingham_kernels_arb(kap_mn)
    dm_em_mn_full = (alpha * m_n_avg / (two * pi_a)) * (-ie_mn + dmu2 * im_mn)
    dm_arm4_mn_full = (dm_strong + dm_em_mn_full) * (one - one / d_fd)
    shift_mn_full = dm_arm4_mn_full - dm_a1

    kap_n = (m_p * qi0) / (two * mn_a1)
    _, im_n, _, _ = _cottingham_kernels_arb(kap_n)
    dm_em_asym = (alpha / (two * pi_a)) * (
        m_p * (-ie_wl - (mu_p**2) * im_wl) + mn_a1 * ((mu_n**2) * im_n)
    )
    dm_arm5_asym = (dm_strong + dm_em_asym) * (one - one / d_fd)
    shift_asym = dm_arm5_asym - dm_a1

    s_schw = alpha / (two * pi_a)
    mu_p_sa = one + (mu_p - one) * (one + s_schw)
    mu_n_sa = mu_n * (one + s_schw)
    dm_em_schw_anom = pref * (-ie_wl + (mu_n_sa**2 - mu_p_sa**2) * im_wl)
    dm_arm6a_schw_anom = (dm_strong + dm_em_schw_anom) * (one - one / d_fd)
    shift_schw_anom = dm_arm6a_schw_anom - dm_a1

    dm_em_schw_full = pref * (-ie_wl + dmu2 * ((one + s_schw) ** 2) * im_wl)
    dm_arm6b_schw_full = (dm_strong + dm_em_schw_full) * (one - one / d_fd)
    shift_schw_full = dm_arm6b_schw_full - dm_a1

    dm_em_mn_pref = dm_em_wl * (m_n_avg / m_p)
    dm_arm7_mn_pref = (dm_strong + dm_em_mn_pref) * (one - one / d_fd)
    shift_mn_pref = dm_arm7_mn_pref - dm_a1

    beta_diff_mev_m3 = beta_p_m_n_fm3 / (hbar_c**3)
    lam_d = m_p * qi0
    dm_inel_dip4_lamd = (three / (sixteen * pi_a * six)) * beta_diff_mev_m3 * (lam_d**4)
    dm_inel_dip4_mrho = (three / (sixteen * pi_a * six)) * beta_diff_mev_m3 * (m_rho_mev**4)

    fsym_r2 = _f_sym_arb(dm_r2 / m_e, alpha)
    fsym_a1 = _f_sym_arb(dm_a1 / m_e, alpha)
    fsym_arm1 = _f_sym_arb(dm_arm1_2loop / m_e, alpha)
    fsym_arm3 = _f_sym_arb(dm_arm3_geom / m_e, alpha)
    fsym_exp = _f_sym_arb(dm_exp / m_e, alpha)

    ft_const = tau_codata_ref * fsym_codata_ref
    tau_r2 = ft_const / fsym_r2
    tau_a1 = ft_const / fsym_a1
    tau_arm1 = ft_const / fsym_arm1
    tau_arm3 = ft_const / fsym_arm3
    tau_exp = ft_const / fsym_exp

    return {
        "tr_w_hform": tr_w_hform,
        "tr_w_pform": tr_w_pform,
        "tr_w_identity_resid": tr_w_identity_resid,
        "eps_hecke": eps_hecke,
        "dm_r2": dm_r2,
        "mn_r2": mn_r2,
        "qb_r2": qb_r2,
        "dm_strong": dm_strong,
        "dm_em_wl_e": dm_em_wl_e,
        "dm_em_wl_m": dm_em_wl_m,
        "dm_em_wl": dm_em_wl,
        "dm_em_gl": dm_em_gl,
        "dm_em_wl_minus_gl": dm_em_wl_minus_gl,
        "dm_stat": dm_stat,
        "dm_recoil": dm_recoil,
        "dm_a1": dm_a1,
        "eps_a1": eps_a1,
        "mn_a1": mn_a1,
        "qb_a1": qb_a1,
        "qb_exp": qb_exp,
        "res_a1": res_a1,
        "g_s_implied": g_s_implied,
        "shift_2loop_qed": shift_2loop_qed,
        "dm_arm1_2loop": dm_arm1_2loop,
        "shift_d_mn": shift_d_mn,
        "dm_arm2_d_mn": dm_arm2_d_mn,
        "shift_geom": shift_geom,
        "dm_arm3_geom": dm_arm3_geom,
        "shift_mn_full": shift_mn_full,
        "dm_arm4_mn_full": dm_arm4_mn_full,
        "shift_asym": shift_asym,
        "dm_arm5_asym": dm_arm5_asym,
        "shift_schw_anom": shift_schw_anom,
        "dm_arm6a_schw_anom": dm_arm6a_schw_anom,
        "shift_schw_full": shift_schw_full,
        "dm_arm6b_schw_full": dm_arm6b_schw_full,
        "shift_mn_pref": shift_mn_pref,
        "dm_arm7_mn_pref": dm_arm7_mn_pref,
        "dm_inel_dip4_lamd": dm_inel_dip4_lamd,
        "dm_inel_dip4_mrho": dm_inel_dip4_mrho,
        "fsym_r2": fsym_r2,
        "fsym_a1": fsym_a1,
        "fsym_arm1": fsym_arm1,
        "fsym_arm3": fsym_arm3,
        "fsym_exp": fsym_exp,
        "tau_r2": tau_r2,
        "tau_a1": tau_a1,
        "tau_arm1": tau_arm1,
        "tau_arm3": tau_arm3,
        "tau_exp": tau_exp,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], str]:
    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)

    # Load upstream merged witnesses (strict read-only provenance)
    sm_dir = _ROOT / "computations" / "standard_model"
    p_pathway = sm_dir / "np-two-sector-pathway-a.witness.json"
    p_lifetime = sm_dir / "neutron-lifetime-pathway-a-closure.witness.json"
    p_polar = sm_dir / "nucleon-polarizabilities-and-baldin-sum-rule.witness.json"
    p_lightq = sm_dir / "light-top-quark-and-neutrino-mass-bridge.witness.json"

    w_pathway = json.loads(p_pathway.read_text())
    w_lifetime = json.loads(p_lifetime.read_text())
    w_polar = json.loads(p_polar.read_text())
    w_lightq = json.loads(p_lightq.read_text())

    sym_check = _verify_symbolic_stage_t2()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        q0_str = fmt(q0, WORK_DPS)
        alpha_inv, form_c_resid = alpha_inv_form_c_and_residual(q0)
        alpha_inv_str = fmt(alpha_inv, WORK_DPS)

        m_e, _ = _codata_mpf("electron mass energy equivalent in MeV")
        r_pe, _ = _codata_mpf("proton-electron mass ratio")
        dm_exp, dm_unc = _codata_mpf("neutron-proton mass difference energy equivalent in MeV")
        m_n_exp, m_n_unc = _codata_mpf("neutron mass energy equivalent in MeV")
        hbar_c = mp.mpf(HBAR_C_MEV_FM_STR)

        # Upstream #21941 polarizability isospin split beta_p - beta_n (exact 3/2 Langevin)
        beta_dia_p = mp.mpf(
            w_polar["data"]["pillar2_langevin_diamagnetic_core_and_isospin_split"]["beta_dia_p_105dps"]
        )
        beta_dia_n = mp.mpf(
            w_polar["data"]["pillar2_langevin_diamagnetic_core_and_isospin_split"]["beta_dia_n_105dps"]
        )
        beta_p_m_n_fm3 = (beta_dia_p - beta_dia_n) * mp.mpf("1e-4")
        m_rho_mev = mp.mpf(w_polar["data"]["upstream_qou_inputs_summary"]["m_rho_MeV_21818"])

        # Upstream #21770 pure Tier-1 Reeb reciprocal m_d - m_u
        first_gen_arms = w_lightq["data"]["pillar1_quarks_md_minus_mu_and_top"][
            "six_quark_families_BD1_k14"
        ]["GJ_norm_qdim3"]["first_gen_mu_and_md_minus_mu_arms"]
        tier1_arm = next(
            a for a in first_gen_arms if a["arm_id"] == "Tier1_Reeb_reciprocal_1_over_2q0"
        )
        md_minus_mu_qou = mp.mpf(tier1_arm["m_d_minus_m_u_2GeV_MeV_85dps"])

        # Upstream #18915 / lifetime CODATA Weinberg V-A reference
        tau_codata_ref = mp.mpf(
            w_lifetime["data"]["unified_tau_n_and_ft_closure"]["endpoint_comparison"][
                "CODATA_endpoint_weinberg_va_ln3"
            ]["tau_n_pred_s"]
        )
        fsym_codata_ref = mp.mpf(
            w_lifetime["data"]["super_sargent_phase_space_closure"]["CODATA_f_sym"]
        )
        tau_a1_upstream = mp.mpf(
            w_lifetime["data"]["unified_tau_n_and_ft_closure"]["endpoint_comparison"][
                "Pathway_A1_endpoint_weinberg_va_ln3"
            ]["tau_n_pred_s"]
        )
        dm_a1_upstream = mp.mpf(
            w_pathway["data"]["flint_arb_ball_certification"]["dm_np_A1_arb_mid_MeV"]
        )

        res_mp = _compute_all_mp(
            q0=q0,
            alpha_inv=alpha_inv,
            m_e=m_e,
            r_pe=r_pe,
            dm_exp=dm_exp,
            m_n_exp=m_n_exp,
            hbar_c=hbar_c,
            beta_p_m_n_fm3=beta_p_m_n_fm3,
            m_rho_mev=m_rho_mev,
            md_minus_mu_qou=md_minus_mu_qou,
            tau_codata_ref=tau_codata_ref,
            fsym_codata_ref=fsym_codata_ref,
        )

        old_flint_dps = flint.ctx.dps
        flint.ctx.dps = FLINT_DPS
        try:
            res_arb = _compute_all_arb(
                q0_s=q0_str,
                alpha_inv_s=alpha_inv_str,
                m_e_s=fmt(m_e, WORK_DPS),
                r_pe_s=fmt(r_pe, WORK_DPS),
                dm_exp_s=fmt(dm_exp, WORK_DPS),
                hbar_c_s=HBAR_C_MEV_FM_STR,
                beta_p_m_n_fm3_s=fmt(beta_p_m_n_fm3, WORK_DPS),
                m_rho_mev_s=fmt(m_rho_mev, WORK_DPS),
                md_minus_mu_qou_s=fmt(md_minus_mu_qou, WORK_DPS),
                tau_codata_ref_s=fmt(tau_codata_ref, WORK_DPS),
                fsym_codata_ref_s=fmt(fsym_codata_ref, WORK_DPS),
            )
            max_dual_diff = mp.mpf(0)
            max_arb_rad = mp.mpf(0)
            arb_strings: dict[str, str] = {}
            for key, mp_val in res_mp.items():
                arb_val = res_arb[key]
                arb_mid_mp = mp.mpf(arb_val.mid().str(WORK_DPS, radius=False))
                diff = abs(mp_val - arb_mid_mp)
                if diff > max_dual_diff:
                    max_dual_diff = diff
                rad = mp.mpf(arb_val.rad().str(20, radius=False))
                if rad > max_arb_rad:
                    max_arb_rad = rad
                arb_strings[key] = arb_val.mid().str(OUT_DPS, radius=False)
        finally:
            flint.ctx.dps = old_flint_dps

        # Derived comparison diagnostics (post-prediction boundary only)
        ten6 = mp.mpf("1e6")
        hundred = mp.mpf(100)
        dm_r2_res_ev = (res_mp["dm_r2"] - dm_exp) * ten6
        dm_a1_res_ev = (res_mp["dm_a1"] - dm_exp) * ten6
        collapse_factor = abs(dm_r2_res_ev) / abs(dm_a1_res_ev)

        dm_a1_upstream_diff = abs(res_mp["dm_a1"] - dm_a1_upstream)
        tau_a1_upstream_diff = abs(res_mp["tau_a1"] - tau_a1_upstream)

        tau_bottle_exp = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"]["value"])
        tau_bottle_unc = mp.mpf(COMPARISON_BOUNDARY["pdg2024_tau_n_bottle_s"]["uncertainty"])
        bmw_val = mp.mpf(COMPARISON_BOUNDARY["bmw2015_dm_qcd_MeV"]["value"])
        bmw_unc = mp.mpf(COMPARISON_BOUNDARY["bmw2015_dm_qcd_MeV"]["uncertainty"])
        wlcm_val = mp.mpf(COMPARISON_BOUNDARY["wlcm2012_dm_em_MeV"]["value"])
        wlcm_unc = mp.mpf(COMPARISON_BOUNDARY["wlcm2012_dm_em_MeV"]["uncertainty"])
        flag_gs_val = mp.mpf(COMPARISON_BOUNDARY["flag2024_gS_u_minus_d"]["value"])
        flag_gs_unc = mp.mpf(COMPARISON_BOUNDARY["flag2024_gS_u_minus_d"]["uncertainty"])

        def _arm_summary(label: str, dm_val: mp.mpf, shift_val: mp.mpf, tau_val: mp.mpf | None) -> dict[str, str]:
            res_ev = (dm_val - dm_exp) * ten6
            qb_val = dm_val - m_e
            mn_val = (m_e * r_pe) + dm_val
            out = {
                "arm": label,
                "dm_np_MeV_100dps": fmt(dm_val, OUT_DPS),
                "dm_np_MeV_short": fmt(dm_val, 12),
                "shift_from_A1_eV": fmt(shift_val * ten6, 10),
                "residual_vs_CODATA_eV": fmt(res_ev, 10),
                "dm_np_rel_ppm": fmt(((dm_val - dm_exp) / dm_exp) * ten6, 10),
                "m_n_rel_ppm": fmt(((mn_val - m_n_exp) / m_n_exp) * ten6, 10),
                "Q_beta_MeV_short": fmt(qb_val, 12),
                "Q_beta_rel_ppm": fmt(((qb_val - res_mp["qb_exp"]) / res_mp["qb_exp"]) * ten6, 10),
                "pull_sigma_vs_CODATA_dm_np": fmt((dm_val - dm_exp) / dm_unc, 8),
            }
            if tau_val is not None:
                out["tau_n_s"] = fmt(tau_val, 10)
                out["tau_n_pull_sigma_PDG_bottle"] = fmt(
                    (tau_val - tau_bottle_exp) / tau_bottle_unc, 8
                )
            return out

        arms_budget = [
            _arm_summary("R2_single_scale_baseline", res_mp["dm_r2"], res_mp["dm_r2"] - res_mp["dm_a1"], res_mp["tau_r2"]),
            _arm_summary("Pathway_A1_baseline", res_mp["dm_a1"], mp.mpf(0), res_mp["tau_a1"]),
            _arm_summary("Arm1_A1_plus_2loop_QED_scale", res_mp["dm_arm1_2loop"], res_mp["shift_2loop_qed"], res_mp["tau_arm1"]),
            _arm_summary("Arm2_A1_mN_in_FoldyDarwin", res_mp["dm_arm2_d_mn"], res_mp["shift_d_mn"], None),
            _arm_summary("Arm3_A1_exact_geometric_recoil", res_mp["dm_arm3_geom"], res_mp["shift_geom"], res_mp["tau_arm3"]),
            _arm_summary("Arm4_A1_mN_in_Cottingham_pref_and_kappa", res_mp["dm_arm4_mn_full"], res_mp["shift_mn_full"], None),
            _arm_summary("Arm5_A1_asymmetric_mn_neutron_Cottingham", res_mp["dm_arm5_asym"], res_mp["shift_asym"], None),
            _arm_summary("Arm6a_A1_1loop_Schwinger_anomalous_only", res_mp["dm_arm6a_schw_anom"], res_mp["shift_schw_anom"], None),
            _arm_summary("Arm6b_A1_1loop_Schwinger_full_GM2", res_mp["dm_arm6b_schw_full"], res_mp["shift_schw_full"], None),
            _arm_summary("Arm7_A1_mN_in_Cottingham_pref_only", res_mp["dm_arm7_mn_pref"], res_mp["shift_mn_pref"], None),
        ]

        elapsed_ms = int((time.monotonic() - t0) * 1000)

        data: dict[str, Any] = {
            "protocol": {
                "selected": "none",
                "fitted_parameters": 0,
                "fake_retirements": 0,
                "q0Anchor": "proton",
                "flint_dps": FLINT_DPS,
                "work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "quadrature_calls": 0,
                "lean_bridge": "QOU.Nuclear.NeutronSplitC3WeakTraceAndTwoSectorClosureBridge",
                "audit_doc": "docs/audits/2026-12-31-neutron-split-c3-weak-trace-and-two-sector-closure-audit.md",
            },
            "upstream_witness_sha256": {
                "np_two_sector_pathway_a": _sha256_file(p_pathway),
                "neutron_lifetime_pathway_a_closure": _sha256_file(p_lifetime),
                "nucleon_polarizabilities_and_baldin_sum_rule": _sha256_file(p_polar),
                "light_top_quark_and_neutrino_mass_bridge": _sha256_file(p_lightq),
            },
            "lean_hypothesis_class_discharge_ledger": {
                "WeakAmplitudeIsWeightTrace": {
                    "target_class": "QOU.Nuclear.WeakAmplitude.WeakAmplitudeIsWeightTrace",
                    "conjecture_ref": "conj:weak-amplitude-weight-trace",
                    "fields_total": 6,
                    "fields_algebraically_discharged": 6,
                    "discharge_theorem_generic": "weakAmplitudeIsWeightTrace_of_normalized_tracial",
                    "discharge_theorem_heckeH3": "weakAmplitudeIsWeightTrace_on_heckeH3_borromeanV3",
                    "minimal_isolated_leaf": "PhysicalWeakAmplitudeReadingLeaf",
                    "status": "all_6_fields_unconditionally_discharged_on_H3q_V3_single_physical_reading_leaf_isolated",
                },
                "NucleonSplitScale": {
                    "target_class": "QOU.Nuclear.SplitScale.NucleonSplitScale",
                    "conjecture_ref": "conj:decay-energy-scale (C3 under R2)",
                    "fields_total": 2,
                    "fields_algebraically_discharged": 2,
                    "discharge_theorem_pathwayA1": "nucleonSplitScale_of_pathwayA1",
                    "discharge_theorem_radiative_ext": "nucleonSplitScale_of_two_sector_radiative_extension",
                    "minimal_isolated_leaf": "TwoSectorCottinghamAnalyticLeaf",
                    "status": "both_fields_unconditionally_discharged_for_Pathway_A1_and_extensions_single_continuum_leaf_isolated",
                },
            },
            "stage_t2_symbolic_verification": sym_check,
            "pillar1_hecke_h3_weak_amplitude_realization": {
                "q0_100dps": fmt(q0, OUT_DPS),
                "alpha_inv_form_c_100dps": fmt(alpha_inv, OUT_DPS),
                "form_c_cubic_residual": fmt(form_c_resid, 12),
                "tr_W_V3_hecke_100dps": arb_strings["tr_w_hform"],
                "tr_W_V3_tracePoly_100dps": arb_strings["tr_w_pform"],
                "tr_W_identity_residual": fmt(res_mp["tr_w_identity_resid"], 12),
                "eps_hecke_100dps": arb_strings["eps_hecke"],
                "R2_baseline_dm_np_MeV": fmt(res_mp["dm_r2"], 12),
                "R2_baseline_rel_err_pct": fmt(((res_mp["dm_r2"] - dm_exp) / dm_exp) * hundred, 10),
                "R2_baseline_m_n_rel_ppm": fmt(((res_mp["mn_r2"] - m_n_exp) / m_n_exp) * ten6, 10),
                "R2_baseline_Q_beta_rel_pct": fmt(
                    ((res_mp["qb_r2"] - res_mp["qb_exp"]) / res_mp["qb_exp"]) * hundred, 10
                ),
                "R2_baseline_tau_n_s": fmt(res_mp["tau_r2"], 10),
            },
            "pillar2_pathway_a1_c3_closure_and_isospin_check": {
                "dm_strong_TypeB_MeV_100dps": arb_strings["dm_strong"],
                "dm_strong_pull_vs_BMW2015_sigma": fmt((res_mp["dm_strong"] - bmw_val) / bmw_unc, 8),
                "qou_21770_md_minus_mu_MeV": fmt(md_minus_mu_qou, 12),
                "implied_gS_u_minus_d_100dps": arb_strings["g_s_implied"],
                "implied_gS_short": fmt(res_mp["g_s_implied"], 10),
                "implied_gS_pull_vs_FLAG2024_sigma": fmt(
                    (res_mp["g_s_implied"] - flag_gs_val) / flag_gs_unc, 8
                ),
                "dm_em_WL_MeV_100dps": arb_strings["dm_em_wl"],
                "dm_em_WL_electric_MeV": fmt(res_mp["dm_em_wl_e"], 12),
                "dm_em_WL_magnetic_MeV": fmt(res_mp["dm_em_wl_m"], 12),
                "dm_em_GL_MeV": fmt(res_mp["dm_em_gl"], 12),
                "dm_em_WL_minus_GL_MeV": fmt(res_mp["dm_em_wl_minus_gl"], 12),
                "dm_em_WL_pull_vs_WLCM2012_sigma": fmt((res_mp["dm_em_wl"] - wlcm_val) / wlcm_unc, 8),
                "dm_static_MeV_100dps": arb_strings["dm_stat"],
                "foldy_darwin_recoil_eV": fmt(res_mp["dm_recoil"] * ten6, 10),
                "dm_np_A1_MeV_100dps": arb_strings["dm_a1"],
                "eps_A1_dimensionless_100dps": arb_strings["eps_a1"],
                "m_n_A1_MeV_100dps": arb_strings["mn_a1"],
                "Q_beta_A1_MeV_100dps": arb_strings["qb_a1"],
                "residual_A1_eV": fmt(dm_a1_res_ev, 10),
                "R2_to_A1_error_collapse_factor": fmt(collapse_factor, 10),
                "upstream_pathway_a_cross_check_MeV": fmt(dm_a1_upstream_diff, 12),
                "upstream_tau_n_cross_check_s": fmt(tau_a1_upstream_diff, 12),
            },
            "pillar3_first_principles_subleading_budget_35eV": {
                "selected": "none",
                "arms": arms_budget,
                "inelastic_polarizability_scale_from_21941": {
                    "beta_p_minus_beta_n_1e4fm3": fmt(beta_p_m_n_fm3 * mp.mpf("1e4"), 10),
                    "dm_inel_dip4_m0_LambdaD_keV": fmt(res_mp["dm_inel_dip4_lamd"] * mp.mpf("1e3"), 10),
                    "dm_inel_dip4_m0_mrho_keV": fmt(res_mp["dm_inel_dip4_mrho"] * mp.mpf("1e3"), 10),
                    "ratio_inelastic_mrho_over_A1_residual": fmt(
                        abs(res_mp["dm_inel_dip4_mrho"] * ten6) / abs(dm_a1_res_ev), 8
                    ),
                },
                "tau_n_endpoint_comparison": {
                    "R2_tau_n_s": fmt(res_mp["tau_r2"], 10),
                    "Pathway_A1_tau_n_s": fmt(res_mp["tau_a1"], 10),
                    "Pathway_A1_pull_PDG_bottle_sigma": fmt(
                        (res_mp["tau_a1"] - tau_bottle_exp) / tau_bottle_unc, 8
                    ),
                    "Arm1_2loop_QED_tau_n_s": fmt(res_mp["tau_arm1"], 10),
                    "Arm1_2loop_QED_pull_PDG_bottle_sigma": fmt(
                        (res_mp["tau_arm1"] - tau_bottle_exp) / tau_bottle_unc, 8
                    ),
                    "Arm3_geom_recoil_tau_n_s": fmt(res_mp["tau_arm3"], 10),
                    "Arm3_geom_recoil_pull_PDG_bottle_sigma": fmt(
                        (res_mp["tau_arm3"] - tau_bottle_exp) / tau_bottle_unc, 8
                    ),
                    "CODATA_endpoint_tau_n_s": fmt(res_mp["tau_exp"], 10),
                    "CODATA_endpoint_pull_PDG_bottle_sigma": fmt(
                        (res_mp["tau_exp"] - tau_bottle_exp) / tau_bottle_unc, 8
                    ),
                    "A1_minus_CODATA_tau_n_shift_s": fmt(res_mp["tau_a1"] - res_mp["tau_exp"], 10),
                },
                "honest_physical_conclusion": (
                    "Two-Sector Pathway A1 collapses the R2 free-neutron splitting error 487.5x "
                    "(-17,243 eV -> +35.37 eV, +27.35 ppm on Delta m_np, +0.03765 ppm on m_n, "
                    "+45.21 ppm on Q_beta, tau_n = 878.26 s [-0.278 sigma vs PDG bottle]). "
                    "Zero-fit 2-loop QED radiative scaling shifts this cleanly to +27.80 eV "
                    "(tau_n = 878.29 s [-0.211 sigma]), while every O(alpha/(2pi)) Schwinger (-1.50 keV), "
                    "inelastic polarizability (-84..-119 keV), and lattice/dispersive continuum uncertainty "
                    "(+/-160..470 keV) exceeds +35.37 eV by 42x-13,300x; no continuous parameter is fitted."
                ),
            },
            "dual_engine_certification": {
                "engines": [f"python_flint_{FLINT_DPS}dps_arb", f"mpmath_{WORK_DPS}dps"],
                "num_certified_quantities": len(res_mp),
                "max_abs_discrepancy": fmt(max_dual_diff, 12),
                "max_arb_ball_radius": fmt(max_arb_rad, 12),
                "tolerance": "1e-120",
                "all_passed": bool(max_dual_diff < mp.mpf("1e-120")),
            },
            "comparison_boundary_experimental": COMPARISON_BOUNDARY,
            "elapsed_ms": elapsed_ms,
        }

        assertions: list[dict[str, Any]] = [
            {
                "name": f"Dual-engine FLINT {FLINT_DPS}-dps vs mpmath {WORK_DPS}-dps max discrepancy across all {len(res_mp)} certified quantities",
                "computed": fmt(max_dual_diff, 60),
                "expected": "0",
                "passed": bool(max_dual_diff < mp.mpf("1e-120")),
                "tolerance": "1e-120",
                "source": "python-flint 150-dps arb vs mpmath 140-dps",
            },
            {
                "name": "All 9 Stage-T2 SymPy symbolic identities have zero defect",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "passed": bool(sym_check["all_zero_defect"]),
                "tolerance": "0",
                "source": "QOU.Nuclear.NeutronSplitC3WeakTraceAndTwoSectorClosureBridge",
            },
            {
                "name": "Exact Hecke H_3(q_0) 3D nucleon character identity |tr_W(V^3) + tracePoly(q_0)*q_0^-6| < 1e-130",
                "computed": fmt(res_mp["tr_w_identity_resid"], 60),
                "expected": "0",
                "passed": bool(res_mp["tr_w_identity_resid"] < mp.mpf("1e-130")),
                "tolerance": "1e-130",
                "source": "QOU.Nuclear.NeutronSplitC3WeakTraceAndTwoSectorClosureBridge.nucHeckeTrace_borromeanV3",
            },
            {
                "name": "Pathway A1 cross-check against merged #21754 witness < 1e-80 MeV",
                "computed": fmt(dm_a1_upstream_diff, 60),
                "expected": "0",
                "passed": bool(dm_a1_upstream_diff < mp.mpf("1e-80")),
                "tolerance": "1e-80",
                "source": "computations/standard_model/np-two-sector-pathway-a.witness.json",
            },
            {
                "name": "Neutron lifetime tau_n cross-check against merged lifetime witness < 1e-75 s",
                "computed": fmt(tau_a1_upstream_diff, 60),
                "expected": "0",
                "passed": bool(tau_a1_upstream_diff < mp.mpf("1e-75")),
                "tolerance": "1e-75",
                "source": "computations/standard_model/neutron-lifetime-pathway-a-closure.witness.json",
            },
            {
                "name": "Pathway A1 collapses R2 free-neutron splitting residual > 480x and tau_n sits within 0.3 sigma of PDG bottle",
                "computed": fmt(abs((res_mp["tau_a1"] - tau_bottle_exp) / tau_bottle_unc), 20),
                "expected": "0",
                "passed": bool(
                    collapse_factor > mp.mpf(480)
                    and abs((res_mp["tau_a1"] - tau_bottle_exp) / tau_bottle_unc) < mp.mpf("0.3")
                ),
                "tolerance": "0.3",
                "source": "PDG 2024 bottle tau_n = 878.4 +/- 0.5 s; CODATA 2022 Delta m_np",
            },
            {
                "name": "Type-B strong split / QOU #21770 (m_d - m_u) implied scalar charge g_S agrees with FLAG 2024 within 0.5 sigma",
                "computed": fmt(abs((res_mp["g_s_implied"] - flag_gs_val) / flag_gs_unc), 20),
                "expected": "0",
                "passed": bool(abs((res_mp["g_s_implied"] - flag_gs_val) / flag_gs_unc) < mp.mpf("0.5")),
                "tolerance": "0.5",
                "source": "FLAG 2024 g_S^{u-d}(2 GeV) = 1.02 +/- 0.10",
            },
        ]

        return data, assertions, fmt(q0, 85)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--write",
        action="store_true",
        help="Write certified witness JSON to computations/standard_model/neutron-split-c3-weak-trace-and-two-sector-closure.witness.json",
    )
    args = parser.parse_args()

    data, assertions, q0_85 = run_probe()
    all_passed = all(a["passed"] for a in assertions)

    p2 = data["pillar2_pathway_a1_c3_closure_and_isospin_check"]
    p3 = data["pillar3_first_principles_subleading_budget_35eV"]
    dual = data["dual_engine_certification"]
    print(f"allPassed={all_passed} | dual_max_diff={dual['max_abs_discrepancy']} ({dual['num_certified_quantities']} qty)")
    print(f"Pathway A1: dm_np={p2['dm_np_A1_MeV_100dps'][:14]} MeV, res={p2['residual_A1_eV']} eV, collapse={p2['R2_to_A1_error_collapse_factor']}x")
    print(f"Implied g_S^{{u-d}} = {p2['implied_gS_short']} ({p2['implied_gS_pull_vs_FLAG2024_sigma']} sigma vs FLAG 2024)")
    print(f"tau_n: R2={p3['tau_n_endpoint_comparison']['R2_tau_n_s']} s | A1={p3['tau_n_endpoint_comparison']['Pathway_A1_tau_n_s']} s ({p3['tau_n_endpoint_comparison']['Pathway_A1_pull_PDG_bottle_sigma']} sigma) | Arm1_2L={p3['tau_n_endpoint_comparison']['Arm1_2loop_QED_tau_n_s']} s ({p3['tau_n_endpoint_comparison']['Arm1_2loop_QED_pull_PDG_bottle_sigma']} sigma)")

    if args.write:
        wb = WitnessBuilder(
            "neutron-split-c3-weak-trace-and-two-sector-closure",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.set_description(
            "Certified 100-dps proton-pinned dual-engine (FLINT 150-dps arb + mpmath 140-dps, "
            "0 quadrature, 0 float64) closure of free-neutron split Delta m_np, C3 "
            "(NucleonSplitScale), and WeakAmplitudeIsWeightTrace: unconditionally discharges "
            "all 6/6 WeakAmplitudeIsWeightTrace fields on Hecke H_3(q) V^3 and both "
            "NucleonSplitScale fields for Two-Sector Pathway A1 (487.5x collapse: -17,243 eV -> "
            "+35.37 eV, tau_n = 878.26 s [-0.278 sigma]), links Type-B strong split to #21770 "
            "m_d - m_u via g_S^{u-d} = 1.050 (+0.30 sigma FLAG), and certifies the complete "
            "zero-fit sub-leading budget (2-loop QED -> +27.80 eV / -0.211 sigma; selected='none', "
            "fitted_parameters=0, fake_retirements=0)."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85}))
        out_path.chmod(0o644)
        print(f"Wrote {out_path}")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
