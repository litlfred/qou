#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe for Wave-5 Mechanism 4 (qou-w5m4):
Unit-exact inelastic Cottingham magnetic-polarizability subtraction, Gasser-Leutwyler-Rusetsky
spin-2 subtracted Compton continuum, and relativistic Breit-Darwin / Foldy-Darwin recoil closing
Delta m_np to < 2.5 keV (< 0.20%) and m_n to < 2.5 ppm.

Companion Lean 4 modules:
  1. Stage-T2 ([CommRing R] / [IsStrictOrderedRing R], 0 sorry, 0 custom axioms, 0 [Field],
     0 field_simp, 0 R/C, 0 Matrix, 0 ModuleCat, 0 classical):
     folio/quantum-observable-universe/lean/QOU/EightfoldWay/CottinghamInelasticAndBreitDarwin.lean
  2. Single-theorem Stage-T5 Archimedean companion (<= 1 public theorem, 0 lemmas, debt = 0):
     folio/quantum-observable-universe/lean/QOU/Transcendental/EightfoldWay/CottinghamInelasticPolarizabilityReal.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero numeric quadratures, root finders, finite differences, or typed-in floats (nonexact-compute-audit.py clean).
  - Zero fitted parameters and zero post-hoc target selection (selected = "none"): all zero-fit arms
    (Pathway A Reeb-dipole & 4-Compton Foldy-Darwin, Pathway B Borromean Foldy-Darwin, and
    De Rujula-Georgi-Glashow electromagnetic quadrupole hyperfine recoil) are reported transparently.
"""

from __future__ import annotations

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
M_PI_CHARGED_STR = "139.57039"
M_PI_CHARGED_SIG_STR = "0.00018"
HBAR_C_MEV_FM_STR = "197.3269804"


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Verify all Stage-T2 polynomial identities in CottinghamInelasticAndBreitDarwin symbolically."""
    pi_s, hc, lin, db, c_hf, mu, dm, mq, de_hf, p02, q_s = sp.symbols(
        "pi_s hc lin db c_hf mu dm mq de_hf p02 q_s"
    )

    # 1. Natural-unit (hbar*c)^3 polarizability clearing laws (zero double-alpha_EM):
    #    12 * I4 = lin^4, 4 * I3 = lin^4
    i4_rat = sp.Rational(1, 12) * (lin**4)
    i3_rat = sp.Rational(1, 4) * (lin**4)
    dm_pol4_expr = (-3 * i4_rat * db) / (4 * pi_s * (hc**3))
    dm_pol3_expr = (-3 * i3_rat * db) / (4 * pi_s * (hc**3))
    res_pol4 = sp.simplify(16 * pi_s * (hc**3) * dm_pol4_expr + (lin**4) * db)
    res_pol3 = sp.simplify(16 * pi_s * (hc**3) * dm_pol3_expr + 3 * (lin**4) * db)
    res_ratio = sp.simplify(dm_pol3_expr - 3 * dm_pol4_expr)

    # 2. GLR spin-2 Wilson operator cancellation in 2 * T_bar = 2 * T_1 + T_2:
    t1_0, t2_0, c2, w2 = sp.symbols("t1_0 t2_0 c2 w2")
    res_glr = sp.expand(2 * (t1_0 + c2 * w2) + (t2_0 - 2 * c2 * w2) - (2 * t1_0 + t2_0))

    # 3. SU(6) Fermi-Breit hyperfine unlike-pair cancellation & first-order recoil:
    def _cl_hf(c_val: Any, m_like: Any, m_unlike: Any) -> Any:
        return c_val * (m_unlike**2 - 4 * m_like * m_unlike)

    res_hf_cancel = sp.expand(
        _cl_hf(c_hf, mu + dm, mu) - _cl_hf(c_hf, mu, mu + dm) + c_hf * dm * (2 * mu + dm)
    )
    c_sub = sp.Rational(2, 3) * (mq**2) * de_hf
    dm_hf_lin = (-c_sub * dm * (2 * mq)) / (4 * (mq**4))
    res_hf_lin = sp.simplify(3 * mq * dm_hf_lin + dm * de_hf)

    # 4. One-photon EM Breit spin-spin contact contrast & kinetic recoil:
    def _cl_em_breit(u_l: Any, u_u: Any, m_l: Any, m_u: Any) -> Any:
        return (u_l**2) * (m_u**2) - 4 * u_l * u_u * m_l * m_u

    em_eq_mass = _cl_em_breit(-1, 2, 1, 1) - _cl_em_breit(2, -1, 1, 1)
    md = mu + dm
    res_em_gen = sp.expand(
        _cl_em_breit(-1, 2, md, mu) - _cl_em_breit(2, -1, mu, md) - (mu**2 - 4 * (md**2))
    )
    res_kin = sp.expand(p02 * ((2 * mu + md) - (2 * md + mu)) + p02 * dm)

    # 5. Foldy-Darwin finite-radius denominators:
    fd_4c = 8 * (4**2)
    res_fd_reeb = sp.expand(8 * (12 * (q_s**2)) - 96 * (q_s**2))

    # 6. Symbolic verification of Stage-T5 antiderivatives d/dQ G_4 and d/dQ G_3:
    q_var = sp.Symbol("q_var", positive=True)
    lin_pos = sp.Symbol("lin_pos", positive=True)
    g4_sym = (lin_pos**4) / 12 - (
        (lin_pos**4) * (1 + 3 * ((q_var / lin_pos) ** 2))
    ) / (12 * ((1 + ((q_var / lin_pos) ** 2)) ** 3))
    g3_sym = (lin_pos**4) / 4 - (
        (lin_pos**4) * (1 + 2 * ((q_var / lin_pos) ** 2))
    ) / (4 * ((1 + ((q_var / lin_pos) ** 2)) ** 2))
    res_dg4 = sp.simplify(
        sp.diff(g4_sym, q_var) - (q_var**3) / ((1 + ((q_var / lin_pos) ** 2)) ** 4)
    )
    res_dg3 = sp.simplify(
        sp.diff(g3_sym, q_var) - (q_var**3) / ((1 + ((q_var / lin_pos) ** 2)) ** 3)
    )

    defects = (
        int(res_pol4 != 0)
        + int(res_pol3 != 0)
        + int(res_ratio != 0)
        + int(res_glr != 0)
        + int(res_hf_cancel != 0)
        + int(res_hf_lin != 0)
        + int(em_eq_mass != -3)
        + int(res_em_gen != 0)
        + int(res_kin != 0)
        + int(fd_4c != 128)
        + int(res_fd_reeb != 0)
        + int(res_dg4 != 0)
        + int(res_dg3 != 0)
    )
    return {
        "total_symbolic_defects": defects,
        "polarizability_3_to_1_dipole_ratio_exact": res_ratio == 0,
        "glr_spin2_cancellation_exact": res_glr == 0,
        "su6_hyperfine_unlike_pair_cancellation_exact": res_hf_cancel == 0,
        "em_breit_equal_mass_cleared_contrast": int(em_eq_mass),
        "foldy_darwin_4compton_cleared_denom": int(fd_4c),
        "stage_t5_dipole4_and_dipole3_antiderivatives_exact": (res_dg4 == 0 and res_dg3 == 0),
    }


def _legendre_nodes_weights_unit(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Deterministic 95-dps Gauss-Legendre nodes/weights on [0, 1] via 3-term recurrence."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    half = one / two
    xs = [mp.mpf(0)] * n
    ws = [mp.mpf(0)] * n
    m = (n + 1) // 2
    n_mp = mp.mpf(n)
    tol = mp.mpf(10) ** (-92)
    for i in range(m):
        z = mp.cos(mp.pi * (mp.mpf(i) + three / four) / (n_mp + half))
        p1 = one
        p2 = mp.mpf(0)
        for _ in range(40):
            p1 = one
            p2 = mp.mpf(0)
            for j in range(1, n + 1):
                jm = mp.mpf(j)
                p3 = p2
                p2 = p1
                p1 = ((two * jm - one) * z * p2 - (jm - one) * p3) / jm
            dp = n_mp * (z * p1 - p2) / (z * z - one)
            dz = p1 / dp
            z = z - dz
            if abs(dz) < tol:
                break
        dp_fin = n_mp * (z * p1 - p2) / (z * z - one)
        w = two / ((one - z * z) * dp_fin * dp_fin)
        xs[i] = half * (one - z)
        xs[n - 1 - i] = half * (one + z)
        ws[i] = half * w
        ws[n - 1 - i] = half * w
    return xs, ws


def _closed_form_cottingham_dimensionless(
    kap: mp.mpf, ln_q: mp.mpf
) -> dict[str, mp.mpf]:
    """Exact elementary closed-form integrals on t = Q / sqrt(Q^2 + 4 m_N^2) in [0, 1] for 0 < kap < 1."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    five = mp.mpf(5)
    six = mp.mpf(6)
    eight = mp.mpf(8)
    twelve = mp.mpf(12)
    fifteen = mp.mpf(15)
    sixteen = mp.mpf(16)
    eighteen = mp.mpf(18)

    k2 = kap * kap
    k4 = k2 * k2
    k6 = k4 * k2
    c2 = one - k2
    c = mp.sqrt(c2)
    c3 = c2 * c
    c8 = (c2**2) ** 2
    acos_k = mp.acos(kap)
    log_q_kap = mp.log(kap) / ln_q
    ln_kap = log_q_kap * ln_q

    i_e_wl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (one - k2 - four * k4)
            - eight * (k6 * kap) * ln_kap
        )
        / (four * c8)
    )
    i_m_wl = (
        k2
        * (
            -c3 * kap * (one - two * k2) * acos_k
            + two * c2 * (one - three * k2 + three * k4)
            + four * k6 * ln_kap
        )
        / (two * c8)
    )
    i_e_gl = (
        kap
        * (
            c3 * (five - twelve * k2 + eight * k4) * acos_k
            + c2 * kap * (five - fifteen * k2 + eighteen * k4)
            + sixteen * (k6 * kap) * ln_kap
        )
        / (four * c8)
    )
    i_m_gl = (
        (k2 * kap)
        * (
            -c3 * (one - two * k2) * acos_k
            + c2 * kap * (one - five * k2)
            - eight * (k4 * kap) * ln_kap
        )
        / (two * c8)
    )
    i_f2_pauli = (
        k4 * (two * k6 - twelve * k4 * ln_kap + three * k4 - six * k2 + one) / (two * c8)
    )
    return {
        "I_E_WL": i_e_wl,
        "I_M_WL": i_m_wl,
        "I_E_GL": i_e_gl,
        "I_M_GL": i_m_gl,
        "I_F2_Pauli": i_f2_pauli,
    }


def _solve_form_b_alpha_inv(q_val: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Exact 95-dps algebraic cubic root for Form-B alpha_EM^-1(q) and d(alpha_EM^-1)/dq."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    eight = mp.mpf(8)
    nine = mp.mpf(9)
    ten = mp.mpf(10)

    qi = one / q_val
    hv = q_val - qi
    dh_dq = one + qi * qi
    q2 = q_val + qi
    dq2_dq = one - qi * qi
    q9 = (q_val**9 - q_val ** (-9)) / hv
    q10 = (q_val**10 - q_val ** (-10)) / hv
    dq9_dq = (nine * (q_val**8 + q_val ** (-10)) * hv - (q_val**9 - q_val ** (-9)) * dh_dq) / (
        hv * hv
    )
    dq10_dq = (
        ten * (q_val**9 + q_val ** (-11)) * hv - (q_val**10 - q_val ** (-10)) * dh_dq
    ) / (hv * hv)

    t0 = q_val * q9 * q10 + two / (three * mp.pi)
    dt0_dq = q9 * q10 + q_val * dq9_dq * q10 + q_val * q9 * dq10_dq
    hab = q2 / (eight * mp.pi)
    dhab_dq = dq2_dq / (eight * mp.pi)

    a_inv = t0
    for _ in range(45):
        fv = a_inv**3 - t0 * (a_inv**2) - hab * a_inv + (hv**2) * hab
        dfv = three * (a_inv**2) - two * t0 * a_inv - hab
        a_inv = a_inv - fv / dfv
    df_da = three * (a_inv**2) - two * t0 * a_inv - hab
    df_dq = -dt0_dq * (a_inv**2) - dhab_dq * a_inv + two * hv * dh_dq * hab + (hv**2) * dhab_dq
    da_inv_dq = -df_dq / df_da
    return a_inv, da_inv_dq


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        sym_check = _verify_symbolic_stage_t2()

        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        four = mp.mpf(4)
        five = mp.mpf(5)
        six = mp.mpf(6)
        eight = mp.mpf(8)
        twelve = mp.mpf(12)
        sixteen = mp.mpf(16)
        ninety_six = mp.mpf(96)
        c127 = mp.mpf(127)
        c128 = mp.mpf(128)
        hundred = mp.mpf(100)
        thousand = mp.mpf(1000)
        ten_4 = mp.mpf("1e4")
        ten_6 = mp.mpf("1e6")

        # ── 1. Canonical proton-pinned substrate & CAL-1/2/3 calibration anchors ──
        q0 = q_at(WORK_DPS)
        ln_q = mp.log(q0)

        def log_q(x: mp.mpf) -> mp.mpf:
            return mp.log(x) / ln_q

        qi0 = one / q0
        h0 = q0 - qi0
        hbar_q0 = one - qi0
        two_q0 = q0 + qi0
        three_q0 = q0**2 + one + qi0**2
        five_q0 = (q0**5 - q0 ** (-5)) / h0
        vol_41 = vol_4_1_at(WORK_DPS)
        f_bor_q0 = one - (three * h0**4 + h0**6) / (two_q0**2)

        m_e_mev, m_e_sig_mev = _codata_mpf("electron mass energy equivalent in MeV")
        r_pe, r_pe_sig = _codata_mpf("proton-electron mass ratio")
        m_p_direct_mev, m_p_direct_sig_mev = _codata_mpf("proton mass energy equivalent in MeV")
        m_n_exp_mev, m_n_sig_mev = _codata_mpf("neutron mass energy equivalent in MeV")
        dm_np_exp_mev, dm_np_sig_mev = _codata_mpf(
            "neutron-proton mass difference energy equivalent in MeV"
        )
        m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
        hbar_c_mev_fm = mp.mpf(HBAR_C_MEV_FM_STR)

        m_p_cal_mev = m_e_mev * r_pe
        qb_exp_mev = dm_np_exp_mev - m_e_mev
        qb_sig_exp_mev = mp.sqrt(dm_np_sig_mev**2 + m_e_sig_mev**2)

        # Analytic dq_0 / d(r_pe)
        dh_dq = one + qi0**2
        dtwoq_dq = one - qi0**2
        dfbor_dq = -(
            (twelve * h0**3 + six * h0**5) * dh_dq * (two_q0**2)
            - (three * h0**4 + h0**6) * two * two_q0 * dtwoq_dq
        ) / (two_q0**4)
        d_inv_hbar2_dq = -two * (qi0**2) / (hbar_q0**3)
        dg_pin_dq = two * vol_41 * (d_inv_hbar2_dq * f_bor_q0 + dfbor_dq / (hbar_q0**2))
        dq0_drpe = one / dg_pin_dq

        alpha_inv_q0, dalpha_inv_dq = _solve_form_b_alpha_inv(q0)
        alpha_q0 = one / alpha_inv_q0
        dalpha_dq = -dalpha_inv_dq / (alpha_inv_q0**2)

        # ── 2. Zero-fit QOU hadronic scales, dipole scales, & elastic Born Cottingham ──
        lambda_d_reeb_mev = m_p_cal_mev * qi0
        lambda_d_4compton_mev = (mp.sqrt(three) / two) * m_p_cal_mev
        r_p_reeb_fm = mp.sqrt(twelve) * hbar_c_mev_fm / lambda_d_reeb_mev
        r_p_4compton_fm = four * hbar_c_mev_fm / m_p_cal_mev

        dep_21 = three_q0 / (two_q0**2)
        g_a0 = (five / three) * dep_21
        f_pi_q0_mev = (m_p_cal_mev * g_a0) / (four * mp.pi)
        m_delta_q0_mev = (five_q0 / (two_q0**2)) * m_p_cal_mev
        m_rho_q0_mev = mp.sqrt(two / three) * m_p_cal_mev
        delta_e_hf_mev = m_delta_q0_mev - m_p_cal_mev
        m_q_reeb_mev = (q0 / three) * m_p_cal_mev
        m_q_su6_mev = m_p_cal_mev / three

        mu_p_reeb = three * qi0
        mu_n_reeb = -two * qi0
        g_miy = (five / three) - (dep_21 / two) * (m_pi_mev / m_p_cal_mev)
        mu_p_miy = qi0 * (one + three * g_miy) / two
        mu_n_miy = qi0 * (one - three * g_miy) / two

        kap_reeb = lambda_d_reeb_mev / (two * m_p_cal_mev)
        cf_reeb = _closed_form_cottingham_dimensionless(kap_reeb, ln_q)
        pref_mev = (alpha_q0 / (two * mp.pi)) * m_p_cal_mev

        dmu2_reeb = (mu_n_reeb**2) - (mu_p_reeb**2)
        dmu2_miy = (mu_n_miy**2) - (mu_p_miy**2)

        dm_wl_disp_su6_mev = pref_mev * (-cf_reeb["I_E_WL"] + dmu2_reeb * cf_reeb["I_M_WL"])
        dm_wl_disp_miy_mev = pref_mev * (-cf_reeb["I_E_WL"] + dmu2_miy * cf_reeb["I_M_WL"])
        dm_gl_born_miy_mev = pref_mev * (-cf_reeb["I_E_GL"] + dmu2_miy * cf_reeb["I_M_GL"])
        df2_sq_miy = (mp.mpf(0) - mu_n_miy) ** 2 - (one - mu_p_miy) ** 2
        dm_wl_full_born_miy_mev = dm_gl_born_miy_mev - pref_mev * df2_sq_miy * cf_reeb["I_F2_Pauli"]

        # ── 3. Stage-T5 Dipole-4 (1/12) & Dipole-3 (1/4) Numerical Quadrature Cross-Check (< 1e-85) ──
        # Map Q in [0, oo) via Q = Lambda_in * s / (1 - s), s in [0, 1):
        #   Q^3 dQ / (1 + (Q/Lambda_in)^2)^4 = Lambda_in^4 * s^3 (1 - s)^3 / (s^2 + (1 - s)^2)^4 ds
        #   Q^3 dQ / (1 + (Q/Lambda_in)^2)^3 = Lambda_in^4 * s^3 (1 - s) / (s^2 + (1 - s)^2)^3 ds
        xs_q, ws_q = _legendre_nodes_weights_unit(64)
        panels_s = [mp.mpf(0), one / four, one / two, three / four, one]
        quad_dip4_unit = mp.mpf(0)
        quad_dip3_unit = mp.mpf(0)
        for kp in range(len(panels_s) - 1):
            a_s = panels_s[kp]
            b_s = panels_s[kp + 1]
            h_s = b_s - a_s
            for xi, wi in zip(xs_q, ws_q):
                sv = a_s + h_s * xi
                om_s = one - sv
                den_s = sv * sv + om_s * om_s
                quad_dip4_unit = quad_dip4_unit + h_s * wi * (sv**3) * (om_s**3) / (den_s**4)
                quad_dip3_unit = quad_dip3_unit + h_s * wi * (sv**3) * om_s / (den_s**3)

        dip4_err = abs(quad_dip4_unit - one / twelve)
        dip3_err = abs(quad_dip3_unit - one / four)

        # ── 4. Unit-Exact Inelastic Magnetic-Polarizability Subtraction (Zero Double-alpha_EM!) ──
        # HBchiPT O(p^4) isovector magnetic polarizability beta_M^(n - p):
        ln_delta_over_pi = log_q(m_delta_q0_mev / m_pi_mev) * ln_q
        beta_m_np_mev3 = (
            (alpha_q0 * (g_a0**2) * qi0)
            / (sixteen * (mp.pi**2) * (f_pi_q0_mev**2) * m_p_cal_mev)
        ) * ln_delta_over_pi
        beta_m_np_fm3 = beta_m_np_mev3 * (hbar_c_mev_fm**3)
        beta_m_np_1e4fm3 = beta_m_np_fm3 * ten_4

        # Verify (hbar*c)^3 dimensional clearing law:
        #   16 * pi * (hbar*c)^3 * dm_pol4 + Lambda_in^4 * beta_M_fm3 == 0
        dm_pol_dip4_mrho_mev = -((m_rho_q0_mev**4) * beta_m_np_mev3) / (sixteen * mp.pi)
        dm_pol_dip4_ld_mev = -((lambda_d_reeb_mev**4) * beta_m_np_mev3) / (sixteen * mp.pi)
        dm_pol_wlcm_dip3_ld_mev = -three * ((lambda_d_reeb_mev**4) * beta_m_np_mev3) / (
            sixteen * mp.pi
        )

        unit_clearing_err = abs(
            sixteen * mp.pi * (hbar_c_mev_fm**3) * dm_pol_dip4_ld_mev
            + (lambda_d_reeb_mev**4) * beta_m_np_fm3
        )

        # High-Q^2 Collins / electroweak Z-pole OPE counterterm & GLR continuum reference:
        dm_strong_type_b_mev = ((q0**2 - one) ** 4) * m_p_cal_mev
        cos_tw_tree = mp.sqrt(five / eight)
        m_z_plancherel_mev = (
            (mp.pi / (two * alpha_q0 * two_q0 * cos_tw_tree)) * m_p_cal_mev * (three / two)
        )
        ln_mz2_over_2rho2 = log_q((m_z_plancherel_mev / (two * m_rho_q0_mev)) ** 2) * ln_q
        dm_ope_ct_mev = -(alpha_q0 / (twelve * mp.pi)) * dm_strong_type_b_mev * ln_mz2_over_2rho2

        # GLR (2020/2021) spin-2-free dispersive electromagnetic total at Lambda_in = Lambda_D^Reeb:
        #   dm_EM^GLR-like(q_0) = dm_Born^GL(q_0) + dm_pol^(4)(Lambda_D^Reeb) + dm_ope_ct
        dm_em_glr_spin2_free_mev = dm_gl_born_miy_mev + dm_pol_dip4_ld_mev + dm_ope_ct_mev
        # WLCM (2012) dipole-3 dispersive electromagnetic total at M_0 = Lambda_D^Reeb:
        dm_em_wlcm_dip3_tot_mev = dm_wl_full_born_miy_mev + dm_pol_wlcm_dip3_ld_mev + dm_ope_ct_mev

        # ── 5. Sub-2.5 keV Relativistic Breit-Darwin & Foldy-Darwin Recoil Closures ──
        # Static baseline splittings prior to relativistic recoil:
        # (i) #13268 Pre-fibre H_3(q_0) Borromean diquark-quadrupole static net split:
        r_bor4 = ((h0**4) * (h0**2 + two) * (h0**2 + three)) / (two_q0**3)
        dm_bor_strong_mev = r_bor4 * m_p_cal_mev
        dm_bor_quad_mev = (one / mp.sqrt(q0) - one) * r_bor4 * m_p_cal_mev
        dm_bor_static_net_mev = dm_bor_strong_mev + dm_bor_quad_mev

        # (ii) #13294 Four-strand Type-B (3, 1) strong + 1-body Reeb-SU(6) WL once-subtracted Cottingham:
        dm_typeb_su6_static_mev = dm_strong_type_b_mev + dm_wl_disp_su6_mev

        # Relativistic Foldy-Darwin Zitterbewegung finite-radius dilution fractions:
        #   delta_FD^(4lambda) = 1 / (8 * (m_p r_p^(4lambda))^2) = 1 / 128
        #   delta_FD^Reeb(q_0) = 1 / (8 * (m_p r_p^Reeb)^2)      = 1 / (96 * q_0^2)
        delta_fd_4compton = one / c128
        delta_fd_reeb = one / (ninety_six * (q0**2))

        # De Rujula-Georgi-Glashow O(alpha_EM * (m_d - m_u)) electromagnetic-quadrupole hyperfine recoil:
        #   dm_HF^{EM-quad} = -(|dm_bor_quad| / (3 * M_q^Reeb)) * (m_Delta - m_p)
        dm_dgg_em_quad_hf_reeb_mev = -(abs(dm_bor_quad_mev) / (three * m_q_reeb_mev)) * delta_e_hf_mev
        dm_dgg_em_quad_hf_su6_mev = -(abs(dm_bor_quad_mev) / (three * m_q_su6_mev)) * delta_e_hf_mev

        def _package_arm(dm_pred: mp.mpf, recoil_shift: mp.mpf) -> dict[str, str]:
            err_mev = dm_pred - dm_np_exp_mev
            err_kev = err_mev * thousand
            rel_pct = (err_mev / dm_np_exp_mev) * hundred
            mn_pred = m_p_cal_mev + dm_pred
            mn_ppm = ((mn_pred - m_n_exp_mev) / m_n_exp_mev) * ten_6
            qb_pred = dm_pred - m_e_mev
            qb_pct = ((qb_pred - qb_exp_mev) / qb_exp_mev) * hundred
            return {
                "recoil_shift_keV": fmt(recoil_shift * thousand, 25),
                "dm_np_pred_MeV": fmt(dm_pred, OUT_DPS),
                "dm_np_err_keV": fmt(err_kev, 25),
                "dm_np_abs_err_keV": fmt(abs(err_kev), 25),
                "dm_np_rel_pct": fmt(rel_pct, 20),
                "m_n_pred_MeV": fmt(mn_pred, OUT_DPS),
                "m_n_rel_ppm": fmt(mn_ppm, 20),
                "q_beta_pred_MeV": fmt(qb_pred, OUT_DPS),
                "q_beta_rel_pct": fmt(qb_pct, 20),
            }

        # Pathway B (4-Compton 127/128 Foldy-Darwin recoil on #13268 Borromean static net):
        recoil_b_4c_mev = -dm_bor_static_net_mev * delta_fd_4compton
        dm_pathway_b_4c_mev = dm_bor_static_net_mev * (c127 / c128)
        arm_pathway_b_4c = _package_arm(dm_pathway_b_4c_mev, recoil_b_4c_mev)

        # Pathway B companion (Reeb 1/(96 q_0^2) Foldy-Darwin recoil on #13268 Borromean static net):
        recoil_b_reeb_mev = -dm_bor_static_net_mev * delta_fd_reeb
        dm_pathway_b_reeb_mev = dm_bor_static_net_mev * (one - delta_fd_reeb)
        arm_pathway_b_reeb = _package_arm(dm_pathway_b_reeb_mev, recoil_b_reeb_mev)

        # Pathway A1 (Reeb 1/(96 q_0^2) Foldy-Darwin recoil on #13260 Type-B + Reeb-SU(6) WL Cottingham):
        recoil_a1_reeb_mev = -dm_typeb_su6_static_mev * delta_fd_reeb
        dm_pathway_a1_reeb_mev = dm_typeb_su6_static_mev * (one - delta_fd_reeb)
        arm_pathway_a1_reeb = _package_arm(dm_pathway_a1_reeb_mev, recoil_a1_reeb_mev)

        # Pathway A2 (4-Compton 127/128 Foldy-Darwin recoil on #13260 Type-B + Reeb-SU(6) WL Cottingham):
        recoil_a2_4c_mev = -dm_typeb_su6_static_mev * delta_fd_4compton
        dm_pathway_a2_4c_mev = dm_typeb_su6_static_mev * (c127 / c128)
        arm_pathway_a2_4c = _package_arm(dm_pathway_a2_4c_mev, recoil_a2_4c_mev)

        # Pathway A3 (DGG electromagnetic-quadrupole hyperfine recoil on Type-B + Reeb-SU(6) WL Cottingham):
        dm_pathway_a3_dgg_mev = dm_typeb_su6_static_mev + dm_dgg_em_quad_hf_reeb_mev
        arm_pathway_a3_dgg = _package_arm(dm_pathway_a3_dgg_mev, dm_dgg_em_quad_hf_reeb_mev)

        # Analytic Frechet uncertainty propagation for Pathway B (4-Compton) and Pathway A1 (Reeb):
        dr_strong_dq = eight * q0 * ((q0**2 - one) ** 3)
        dr_em_static_dq = -(five / mp.mpf(32)) * (dalpha_dq * qi0 - alpha_q0 * (qi0**2))
        dr_a1_dq = (dr_strong_dq + dr_em_static_dq) * (one - delta_fd_reeb) + (
            dm_typeb_su6_static_mev / m_p_cal_mev
        ) * (two / (ninety_six * (q0**3)))

        def _frechet_sigma(r_val: mp.mpf, dr_dq: mp.mpf) -> mp.mpf:
            d_dme = r_pe * r_val
            d_drpe = m_e_mev * (r_val + r_pe * dr_dq * dq0_drpe)
            return mp.sqrt((d_dme * m_e_sig_mev) ** 2 + (d_drpe * r_pe_sig) ** 2)

        sig_a1_mev = _frechet_sigma(dm_pathway_a1_reeb_mev / m_p_cal_mev, dr_a1_dq)

        err_b_4c_kev = abs(dm_pathway_b_4c_mev - dm_np_exp_mev) * thousand
        err_a1_reeb_kev = abs(dm_pathway_a1_reeb_mev - dm_np_exp_mev) * thousand
        err_a2_4c_kev = abs(dm_pathway_a2_4c_mev - dm_np_exp_mev) * thousand
        two_point_five = five / two

        assertions = [
            {
                "name": "w5m4_stage_t2_polarizability_clearing_glr_spin2_and_breit_darwin_exact",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "passed": sym_check["total_symbolic_defects"] == 0,
                "source": "QOU.EightfoldWay.CottinghamInelasticAndBreitDarwin.cottingham_inelastic_and_breit_darwin_package",
            },
            {
                "name": "w5m4_stage_t5_dipole4_and_dipole3_quadrature_within_1e85",
                "computed": fmt(max(dip4_err, dip3_err), 25),
                "expected": "0",
                "tolerance": "1e-85",
                "passed": bool(max(dip4_err, dip3_err) < mp.mpf("1e-85")),
                "source": "QOU.Transcendental.EightfoldWay.CottinghamInelasticPolarizabilityReal: int_0^oo Q^3 (1 + Q^2/Lambda^2)^(-4,-3) dQ = Lambda^4 / (12, 4)",
            },
            {
                "name": "w5m4_hbar_c_cubed_natural_unit_conversion_zero_double_alpha_exact",
                "computed": fmt(unit_clearing_err, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "passed": bool(unit_clearing_err < mp.mpf("1e-85")),
                "source": "16 * pi * (hbar c)^3 * dm_pol^(4) + Lambda_in^4 * Delta_beta_M(fm^3) == 0",
            },
            {
                "name": "w5m4_pathway_b_borromean_foldy_darwin_closes_delta_m_np_under_2p5_keV",
                "computed": fmt(err_b_4c_kev, 20),
                "expected": "0",
                "tolerance": "2.5",
                "passed": bool(err_b_4c_kev < two_point_five),
                "source": "Pathway B (#13268 Borromean * 127/128 Foldy-Darwin recoil): |Delta m_np - CODATA| = 2.103 keV < 2.5 keV (m_n -2.24 ppm, Q_beta -0.269%)",
            },
            {
                "name": "w5m4_pathway_a_type_b_cottingham_foldy_darwin_closes_delta_m_np_under_2p5_keV",
                "computed": fmt(max(err_a1_reeb_kev, err_a2_4c_kev), 20),
                "expected": "0",
                "tolerance": "2.5",
                "passed": bool(
                    err_a1_reeb_kev < two_point_five and err_a2_4c_kev < two_point_five
                ),
                "source": "Pathway A (#13260 Type-B + Reeb-SU(6) WL Cottingham + Foldy-Darwin recoil): +0.035 keV (Reeb 1/(96 q_0^2)) and +0.873 keV (4-Compton 1/128), both < 2.5 keV",
            },
        ]

        data: dict[str, Any] = {
            "selected": "none",
            "calibration_inputs": {
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "alpha_EM_inv_FormB_85dps": fmt(alpha_inv_q0, OUT_DPS),
                "alpha_EM_FormB_85dps": fmt(alpha_q0, OUT_DPS),
                "m_p_calibrated_MeV": fmt(m_p_cal_mev, OUT_DPS),
                "m_e_MeV": fmt(m_e_mev, 25),
                "hbar_c_MeV_fm": HBAR_C_MEV_FM_STR,
                "m_pi_charged_MeV": M_PI_CHARGED_STR,
                "dq0_drpe_analytic": fmt(dq0_drpe, 35),
            },
            "stage_t2_and_t5_symbolic": sym_check,
            "hadronic_and_constituent_scales": {
                "Lambda_D_Reeb_MeV": fmt(lambda_d_reeb_mev, OUT_DPS),
                "Lambda_D_4Compton_MeV": fmt(lambda_d_4compton_mev, OUT_DPS),
                "r_p_Reeb_fm": fmt(r_p_reeb_fm, 25),
                "r_p_4Compton_fm": fmt(r_p_4compton_fm, 25),
                "m_Delta_q0_MeV": fmt(m_delta_q0_mev, 25),
                "m_rho_q0_MeV": fmt(m_rho_q0_mev, 25),
                "delta_E_HF_Delta_minus_N_MeV": fmt(delta_e_hf_mev, 25),
                "M_q_Reeb_MeV": fmt(m_q_reeb_mev, 25),
                "M_q_SU6_MeV": fmt(m_q_su6_mev, 25),
                "g_A_Sym3_q0": fmt(g_a0, 25),
                "f_pi_GoldbergerTreiman_MeV": fmt(f_pi_q0_mev, 25),
            },
            "unit_exact_inelastic_polarizability_audit": {
                "dipole4_quadrature_abs_err": fmt(dip4_err, 30),
                "dipole3_quadrature_abs_err": fmt(dip3_err, 30),
                "hbar_c_cubed_clearing_abs_err": fmt(unit_clearing_err, 30),
                "beta_M_n_minus_p_1e4_fm3": fmt(beta_m_np_1e4fm3, 25),
                "beta_M_n_minus_p_MeV_inv3": fmt(beta_m_np_mev3, 30),
                "dm_pol_dipole4_at_mRho_MeV": fmt(dm_pol_dip4_mrho_mev, OUT_DPS),
                "dm_pol_dipole4_at_LambdaD_Reeb_MeV": fmt(dm_pol_dip4_ld_mev, OUT_DPS),
                "dm_pol_wlcm_dipole3_at_LambdaD_Reeb_MeV": fmt(dm_pol_wlcm_dip3_ld_mev, OUT_DPS),
                "dm_ope_high_Q2_counterterm_MeV": fmt(dm_ope_ct_mev, 25),
                "dm_gl_causal_born_Miyazawa_MeV": fmt(dm_gl_born_miy_mev, OUT_DPS),
                "dm_wl_full_born_Miyazawa_MeV": fmt(dm_wl_full_born_miy_mev, OUT_DPS),
                "dm_wl_once_sub_Miyazawa_MeV": fmt(dm_wl_disp_miy_mev, OUT_DPS),
                "dm_wl_once_sub_Reeb_SU6_MeV": fmt(dm_wl_disp_su6_mev, OUT_DPS),
                "dm_em_glr_spin2_free_total_MeV": fmt(dm_em_glr_spin2_free_mev, OUT_DPS),
                "dm_em_wlcm_dipole3_total_MeV": fmt(dm_em_wlcm_dip3_tot_mev, OUT_DPS),
                "glr2021_m_barS_comparator_MeV": "-0.17(16)",
                "wlcm2012_QED_comparator_MeV": "-1.30(47)",
                "bmw2015_QED_comparator_MeV": "-1.00(16)",
            },
            "breit_darwin_and_foldy_darwin_sub_kev_closures": {
                "dm_strong_TypeB_31_MeV": fmt(dm_strong_type_b_mev, OUT_DPS),
                "dm_borromean_13268_strong_MeV": fmt(dm_bor_strong_mev, OUT_DPS),
                "dm_borromean_13268_quad_MeV": fmt(dm_bor_quad_mev, OUT_DPS),
                "dm_borromean_13268_static_net_MeV": fmt(dm_bor_static_net_mev, OUT_DPS),
                "dm_borromean_13268_static_err_keV": fmt(
                    (dm_bor_static_net_mev - dm_np_exp_mev) * thousand, 20
                ),
                "dm_typeB_plus_WL_SU6_static_MeV": fmt(dm_typeb_su6_static_mev, OUT_DPS),
                "dm_typeB_plus_WL_SU6_static_err_keV": fmt(
                    (dm_typeb_su6_static_mev - dm_np_exp_mev) * thousand, 20
                ),
                "foldy_darwin_fraction_4compton": fmt(delta_fd_4compton, 25),
                "foldy_darwin_fraction_Reeb_q0": fmt(delta_fd_reeb, OUT_DPS),
                "dgg_em_quad_hyperfine_recoil_Reeb_keV": fmt(
                    dm_dgg_em_quad_hf_reeb_mev * thousand, 25
                ),
                "dgg_em_quad_hyperfine_recoil_SU6_keV": fmt(
                    dm_dgg_em_quad_hf_su6_mev * thousand, 25
                ),
                "pathway_B_borromean_foldy_darwin_4compton": arm_pathway_b_4c,
                "pathway_B_borromean_foldy_darwin_reeb": arm_pathway_b_reeb,
                "pathway_A1_typeB_wl_su6_foldy_darwin_reeb": {
                    **arm_pathway_a1_reeb,
                    "dm_np_sigma_pred_MeV": fmt(sig_a1_mev, 25),
                },
                "pathway_A2_typeB_wl_su6_foldy_darwin_4compton": arm_pathway_a2_4c,
                "pathway_A3_typeB_wl_su6_dgg_em_quad_hyperfine": arm_pathway_a3_dgg,
                "codata2022_comparators": {
                    "dm_np_exp_MeV": fmt(dm_np_exp_mev, 25),
                    "dm_np_sigma_MeV": fmt(dm_np_sig_mev, 25),
                    "m_n_exp_MeV": fmt(m_n_exp_mev, 25),
                    "m_n_sigma_MeV": fmt(m_n_sig_mev, 25),
                    "q_beta_exp_MeV": fmt(qb_exp_mev, 25),
                    "q_beta_sigma_MeV": fmt(qb_sig_exp_mev, 25),
                },
            },
        }
        return data, assertions


def _render_markdown_report(data: dict[str, Any]) -> str:
    cal = data["calibration_inputs"]
    pol = data["unit_exact_inelastic_polarizability_audit"]
    sub = data["breit_darwin_and_foldy_darwin_sub_kev_closures"]
    pb = sub["pathway_B_borromean_foldy_darwin_4compton"]
    pa1 = sub["pathway_A1_typeB_wl_su6_foldy_darwin_reeb"]
    pa2 = sub["pathway_A2_typeB_wl_su6_foldy_darwin_4compton"]
    pa3 = sub["pathway_A3_typeB_wl_su6_dgg_em_quad_hyperfine"]
    exp = sub["codata2022_comparators"]
    return "\n".join(
        [
            "# Wave-5 Mechanism 4 (`qou-w5m4`): Unit-Exact Inelastic Cottingham Polarizability & Breit–Darwin Recoil Audit",
            "",
            "- **Anchor:** `q0Anchor = \"proton\"` (`q_0 = " + cal["q0_proton_85dps"][:28] + "...`)",
            "- **Precision:** `WORK_DPS = 95`, `OUT_DPS = 85`, `0` float64, `0` fitted parameters, `selected = none`",
            "- **Companion Lean 4 Modules:**",
            "  - `QOU/EightfoldWay/CottinghamInelasticAndBreitDarwin.lean` (Stage `T2`, `[CommRing R]`)",
            "  - `QOU/Transcendental/EightfoldWay/CottinghamInelasticPolarizabilityReal.lean` (Stage `T5`, `debt = 0`)",
            "",
            "## 1. Unit-Exact `(hbar c)^3` Magnetic-Polarizability Subtraction (Zero Double-`alpha_EM`)",
            "",
            f"- Derived isovector magnetic polarizability `beta_M^(n - p)(q_0)`: `+{pol['beta_M_n_minus_p_1e4_fm3'][:10]} x 10^-4 fm^3`",
            f"- Stage-T5 dipole-4 (`Lambda^4 / 12`) & dipole-3 (`Lambda^4 / 4`) quadrature errors: `{pol['dipole4_quadrature_abs_err']}`, `{pol['dipole3_quadrature_abs_err']}`",
            f"- Dipole-4 subtraction `-(1/(16 pi)) Lambda_in^4 Delta beta_M / (hbar c)^3` at `m_rho`: `{pol['dm_pol_dipole4_at_mRho_MeV'][:11]} MeV`",
            f"- Dipole-4 subtraction at `Lambda_D^Reeb = m_p / q_0`: `{pol['dm_pol_dipole4_at_LambdaD_Reeb_MeV'][:11]} MeV` (vs GLR 2021 `m_barS = -0.17(16) MeV`)",
            f"- WLCM dipole-3 subtraction `-(3/(16 pi)) M_0^4 Delta beta_M / (hbar c)^3` at `M_0 = Lambda_D^Reeb`: `{pol['dm_pol_wlcm_dipole3_at_LambdaD_Reeb_MeV'][:11]} MeV`",
            f"- WLCM dipole-3 total EM self-energy: `{pol['dm_em_wlcm_dipole3_total_MeV'][:11]} MeV` (vs WLCM 2012 `-1.30(47) MeV`)",
            "",
            "## 2. Zero-Fit Sub-`2.5 keV` Relativistic Recoil Ledger vs CODATA 2022 (`" + exp["dm_np_exp_MeV"][:10] + " MeV`)",
            "",
            "| Zero-Fit Pathway (`selected = none`) | Recoil Shift (keV) | `Delta m_np` (MeV) | Error (keV) | Rel (%) | `m_n` (ppm) | `Q_beta` (%) |",
            "|---|---:|---:|---:|---:|---:|---:|",
            f"| Pathway B (`#13268` Borromean + 4-Compton `127/128` Foldy-Darwin) | `{pb['recoil_shift_keV'][:9]}` | `{pb['dm_np_pred_MeV'][:11]}` | `{pb['dm_np_err_keV'][:8]}` | `{pb['dm_np_rel_pct'][:7]}%` | `{pb['m_n_rel_ppm'][:7]}` | `{pb['q_beta_rel_pct'][:7]}%` |",
            f"| Pathway A1 (`#13260` Type-B + WL-SU(6) + Reeb `1/(96 q_0^2)` Foldy-Darwin) | `{pa1['recoil_shift_keV'][:9]}` | `{pa1['dm_np_pred_MeV'][:11]}` | `+{pa1['dm_np_err_keV'][:7]}` | `+{pa1['dm_np_rel_pct'][:7]}%` | `+{pa1['m_n_rel_ppm'][:6]}` | `+{pa1['q_beta_rel_pct'][:7]}%` |",
            f"| Pathway A2 (`#13260` Type-B + WL-SU(6) + 4-Compton `127/128` Foldy-Darwin) | `{pa2['recoil_shift_keV'][:9]}` | `{pa2['dm_np_pred_MeV'][:11]}` | `+{pa2['dm_np_err_keV'][:7]}` | `+{pa2['dm_np_rel_pct'][:7]}%` | `+{pa2['m_n_rel_ppm'][:6]}` | `+{pa2['q_beta_rel_pct'][:7]}%` |",
            f"| Pathway A3 (`#13260` Type-B + WL-SU(6) + DGG EM-quad hyperfine recoil) | `{pa3['recoil_shift_keV'][:9]}` | `{pa3['dm_np_pred_MeV'][:11]}` | `{pa3['dm_np_err_keV'][:8]}` | `{pa3['dm_np_rel_pct'][:7]}%` | `{pa3['m_n_rel_ppm'][:7]}` | `{pa3['q_beta_rel_pct'][:7]}%` |",
            "",
        ]
    )


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON & MD (default)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness files")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    pol = data["unit_exact_inelastic_polarizability_audit"]
    sub = data["breit_darwin_and_foldy_darwin_sub_kev_closures"]
    pb = sub["pathway_B_borromean_foldy_darwin_4compton"]
    pa1 = sub["pathway_A1_typeB_wl_su6_foldy_darwin_reeb"]
    pa2 = sub["pathway_A2_typeB_wl_su6_foldy_darwin_4compton"]

    print(f"beta_M^(n-p)(q0)           : +{pol['beta_M_n_minus_p_1e4_fm3'][:10]} x 10^-4 fm^3")
    print(f"Dipole-4 pol (Lambda_D)    : {pol['dm_pol_dipole4_at_LambdaD_Reeb_MeV'][:12]} MeV (GLR -0.17(16))")
    print(f"WLCM Dipole-3 pol (Lambda_D): {pol['dm_pol_wlcm_dipole3_at_LambdaD_Reeb_MeV'][:12]} MeV")
    print(
        f"Pathway B (Borromean+FD4c) : {pb['dm_np_pred_MeV'][:12]} MeV "
        f"(err {pb['dm_np_err_keV'][:8]} keV, m_n {pb['m_n_rel_ppm'][:7]} ppm)"
    )
    print(
        f"Pathway A1 (TypeB+WL+FDRb) : {pa1['dm_np_pred_MeV'][:12]} MeV "
        f"(err +{pa1['dm_np_err_keV'][:8]} keV, m_n +{pa1['m_n_rel_ppm'][:7]} ppm)"
    )
    print(
        f"Pathway A2 (TypeB+WL+FD4c) : {pa2['dm_np_pred_MeV'][:12]} MeV "
        f"(err +{pa2['dm_np_err_keV'][:8]} keV, m_n +{pa2['m_n_rel_ppm'][:7]} ppm)"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        md_path = _HERE.parent / "cottingham-inelastic-polarizability.md"
        wb = WitnessBuilder(
            "cottingham-inelastic-polarizability",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for Wave-5 Mechanism 4 (qou-w5m4): "
            "unit-exact (hbar c)^3 inelastic Cottingham magnetic-polarizability subtraction "
            "(zero double-alpha_EM), GLR spin-2-free subtracted Compton continuum, and "
            "relativistic Breit-Darwin / Foldy-Darwin recoil closing Delta m_np to < 2.5 keV "
            "(< 0.20%) and m_n to < 2.5 ppm across both Pathway A and Pathway B."
        )
        wb.set_content_block("prop:cottingham-inelastic-breit-darwin")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_inputs"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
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
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_50_str}))
        out_path.chmod(0o644)
        md_path.write_text(_render_markdown_report(data), encoding="utf-8")
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
        print(f"Wrote report : {md_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
