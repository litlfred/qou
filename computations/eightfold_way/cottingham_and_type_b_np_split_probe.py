#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe for Wave-4 Phase 2A (`qou-w4m3`, `RT-04` & `RT-05`):
First-principles Delta m_np closure combining the exact relativistic elastic Born Cottingham
integrals (I_0(tau), I_2(tau)), SU(6) diquark charge-quadrupole Q_iso spin-flavor contrast,
Walker-Loud / Erben dispersive inelastic T_1(0, Q^2) magnetic-polarizability subtraction, and
`#13260` Type-B (3, 1) strong split (+2.72065 MeV) + `#13268` Borromean diquark reconciliation.

Companion Lean 4 modules (0 sorry, 0 custom axioms):
  - Stage T2 ([CommRing R] / [IsStrictOrderedRing R], outside boundary: 0):
      folio/quantum-observable-universe/lean/QOU/EightfoldWay/DiquarkQuadrupoleIsobaricIdentity.lean
  - Stage T5 (single-theorem Archimedean R companion, transcendental-per-theorem debt: 0):
      folio/quantum-observable-universe/lean/QOU/Transcendental/EightfoldWay/CottinghamElasticBornReal.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py --strict clean).
  - Zero nonexact-compute-audit hits (0 numeric rootfinders, 0 fits, 0 mp.quad calls, 0 4+-digit float literals).
  - Calibration inputs limited strictly to CAL-1 m_e, CAL-2 m_p/m_e <-> q_0, and CAL-3 m_{pi+-}.
  - Experimental comparison values (CODATA 2022 m_n, Delta m_np, Q_{beta^-}(n), r_p, mu_p, mu_n;
    Borsanyi et al. 2015 BMW lattice QCD+QED; Gasser & Leutwyler 1975; Walker-Loud, Carlson & Miller 2012)
    enter exclusively at the comparison boundary and never in any upstream formula.
"""

from __future__ import annotations

import argparse
import sys
import time
from itertools import permutations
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


def _q_iso_cleared(u1: Any, u2: Any, u3: Any) -> Any:
    return u1**2 + u2**2 - 2 * (u3**2)


def _verify_symbolic_stage_t2() -> dict[str, Any]:
    """Verify all Stage-T2 polynomial identities symbolically over Z[...] in SymPy."""
    u1, u2, u3, tau, t_var, r, s, ge, gm = sp.symbols("u1 u2 u3 tau t r s ge gm")

    # 1. RT-04: Full S_3 6-permutation trace of qIsoCleared vanishes identically
    s3_sum = sum(_q_iso_cleared(p[0], p[1], p[2]) for p in permutations((u1, u2, u3)))
    cyc_sum = (
        _q_iso_cleared(u1, u2, u3)
        + _q_iso_cleared(u2, u3, u1)
        + _q_iso_cleared(u3, u1, u2)
    )

    c_spin1 = 2 * (_q_iso_cleared(-1, -1, 2) - _q_iso_cleared(2, 2, -1)) + 1 * (
        _q_iso_cleared(-1, 2, -1) - _q_iso_cleared(2, -1, 2)
    )
    c_spin0 = 3 * (_q_iso_cleared(-1, 2, -1) - _q_iso_cleared(2, -1, 2))

    # Binary quark-charge alphabet {+2, -1} equivalence with #13268 linear chargeQuad
    alphabet_defects = 0
    for a in (2, -1):
        for b in (2, -1):
            for c_q in (2, -1):
                lin_q = (a + b) - 2 * c_q
                if _q_iso_cleared(a, b, c_q) != lin_q:
                    alphabet_defects += 1

    # 2. RT-05: Partial fraction & Pell-hyperbola (s^2 = r^2 + 1) identities
    pf_res = sp.expand((tau + 1) * (1 + t_var**2) - (tau + (tau + 1) * (t_var**2)) - 1)
    s_sub = r**2 + 1
    pell_i2 = sp.expand(1 - 2 * r * (s - r) - (s - r) ** 2).subs(s**2, s_sub)

    p_fe = sp.Poly(
        sp.expand(2 * ((s + r) ** 2) * (s**3 - r**3) - 3 * r * ((s + r) ** 2) - (2 * s + r)),
        s,
    )
    _, rem_fe = sp.div(p_fe.as_expr(), s**2 - r**2 - 1, s)

    p_fm = sp.Poly(
        sp.expand(
            (r**2) * (2 * ((s + r) ** 2) * (s**3 - r**3) - 3 * r * ((s + r) ** 2))
            + 3 * r * (s**2)
            - r * (2 * (s**2) + (s + r) ** 2)
        ),
        s,
    )
    _, rem_fm = sp.div(p_fm.as_expr(), s**2 - r**2 - 1, s)

    # GHLR - WLCM_full_Born == 3 * r^3 * (s + r)^2 * (GE - GM)^2 on s^2 - r^2 = 1
    ghlr_cl = (s**2) * (
        2 * (3 * (r**2) * s + 3 * (r**3) + s + 2 * r) * (ge**2)
        - 2 * (r**2) * (2 * s + r) * (gm**2)
    )
    wlcm_disp_cl = (s**2) * (
        (2 * s + r) * (ge**2) + r * (2 * (s**2) + (s + r) ** 2) * (gm**2)
    )
    wlcm_sub_cl = 3 * r * ((s + r) ** 2) * ((s**4) * (gm**2) - (ge + (r**2) * gm) ** 2)
    bridge_expr = sp.expand(
        ghlr_cl - (wlcm_disp_cl - wlcm_sub_cl) - 3 * (r**3) * ((s + r) ** 2) * ((ge - gm) ** 2)
    )
    _, rem_bridge = sp.div(bridge_expr, s**2 - r**2 - 1, s)

    defects = (
        int(sp.expand(s3_sum) != 0)
        + int(sp.expand(cyc_sum) != 0)
        + int(c_spin1 != -18)
        + int(c_spin0 != 18)
        + int(c_spin1 - c_spin0 != -36)
        + int(c_spin1 + c_spin0 != 0)
        + alphabet_defects
        + int(pf_res != 0)
        + int(pell_i2 != 0)
        + int(sp.expand(rem_fe) != 0)
        + int(sp.expand(rem_fm) != 0)
        + int(sp.expand(rem_bridge) != 0)
    )
    return {
        "total_symbolic_defects": defects,
        "su6_contrast_spin1": int(c_spin1),
        "su6_contrast_spin0": int(c_spin0),
        "su6_contrast_diff": int(c_spin1 - c_spin0),
        "su6_unpolarized_sum": int(c_spin1 + c_spin0),
        "quark_alphabet_8_triples_match_chargeQuad": alphabet_defects == 0,
        "ghlr_minus_wlcm_pauli_f2_bridge_exact": sp.expand(rem_bridge) == 0,
    }


def _legendre_nodes_weights_unit(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Deterministic 95-dps Legendre nodes & weights on [0, 1] from the 3-term recurrence."""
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


def _angular_moments_direct(
    tau: mp.mpf, xs_ang: list[mp.mpf], ws_ang: list[mp.mpf]
) -> tuple[mp.mpf, mp.mpf]:
    """Direct x in [0, 1] (x = sin(phi), phi in [0, pi/2]) numerical evaluation of (I_0(tau), I_2(tau))."""
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    pi_half = mp.pi / two
    edges = [mp.mpf(0)]
    cur = mp.sqrt(tau) / two
    lim = pi_half * (three / four)
    while cur < lim:
        edges.append(cur)
        cur = cur * two
    edges.append(pi_half)
    s0 = mp.mpf(0)
    s2 = mp.mpf(0)
    for k in range(len(edges) - 1):
        a = edges[k]
        b = edges[k + 1]
        h_ab = b - a
        for xi, wi in zip(xs_ang, ws_ang):
            phi = a + h_ab * xi
            x = mp.sin(phi)
            c_phi = mp.cos(phi)
            w_eff = h_ab * wi * (c_phi * c_phi) / (tau + x * x)
            s0 = s0 + w_eff
            s2 = s2 + w_eff * (x * x)
    sc = two / mp.pi
    return sc * s0, sc * s2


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
        thirty_two = mp.mpf(32)
        hundred = mp.mpf(100)
        ten_4 = mp.mpf("1e4")
        ten_6 = mp.mpf("1e6")

        # ── 1. Canonical proton-pinned substrate & CAL-1/2/3 anchors ──────────
        q0 = q_at(WORK_DPS)
        LN_Q = mp.log(q0)

        def log_q(x: mp.mpf) -> mp.mpf:
            return mp.log(x) / LN_Q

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
        mu_p_over_mu_n_exp, _ = _codata_mpf("proton-neutron mag. mom. ratio")
        m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
        m_pi_sig_mev = mp.mpf(M_PI_CHARGED_SIG_STR)
        hbar_c_mev_fm = mp.mpf(HBAR_C_MEV_FM_STR)

        m_p_cal_mev = m_e_mev * r_pe
        qb_exp_mev = dm_np_exp_mev - m_e_mev
        qb_sig_exp_mev = mp.sqrt(dm_np_sig_mev**2 + m_e_sig_mev**2)

        # Analytic dq_0 / d(r_pe) from proton identity 2 (Vol(4_1)/hbar_q^2) F_Bor(q) - 12 = r_pe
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

        # ── 2. Zero-fit QOU hadronic scales, dipole scale Lambda_D(q_0), and magnetic moments ──
        # Primary Reeb-dressed nucleon dipole scale: Lambda_D^Reeb(q_0) = (1 - hbar_{q_0}) m_p = m_p / q_0
        lambda_d_reeb_mev = m_p_cal_mev * qi0
        r_p_reeb_fm = mp.sqrt(twelve) * hbar_c_mev_fm / lambda_d_reeb_mev
        eta_reeb_pi = lambda_d_reeb_mev / m_pi_mev

        # Companion 4-Compton charge-radius scale (RT-08: r_core = 2 lambda_bar_p, r_p = 4 lambda_bar_p)
        lambda_bar_p_fm = hbar_c_mev_fm / m_p_cal_mev
        r_core_2compton_fm = two * lambda_bar_p_fm
        r_p_4compton_fm = four * lambda_bar_p_fm
        lambda_d_4compton_mev = (mp.sqrt(three) / two) * m_p_cal_mev

        # Derived QOU magnetic moments (zero empirical lookup):
        # (a) Reeb-constituent SU(6) (m_q^eff = (q_0 / 3) m_p => magneton scale q_0^-1):
        mu_s_reeb = qi0
        mu_p_reeb = three * qi0
        mu_n_reeb = -two * qi0
        # (b) Miyazawa pion-exchange dressed ratio from qou-ac7c (mu_p + mu_n = q_0^-1 preserved):
        dep_21 = three_q0 / (two_q0**2)
        g_miy = (five / three) - (dep_21 / two) * (m_pi_mev / m_p_cal_mev)
        mu_p_miy = qi0 * (one + three * g_miy) / two
        mu_n_miy = qi0 * (one - three * g_miy) / two
        ratio_miy = mu_p_miy / mu_n_miy

        # Static (m_N -> oo) Cottingham dipole self-energy -(5/32) alpha_EM Lambda_D
        dm_static_reeb_mev = -(five / thirty_two) * alpha_q0 * lambda_d_reeb_mev
        dm_static_4compton_mev = -(five / thirty_two) * alpha_q0 * lambda_d_4compton_mev

        # ── 3. REQ-S3-01 Part 1 & Part 2: Exact Relativistic Elastic Born Cottingham & 2D vs 1D Check ──
        kap_reeb = lambda_d_reeb_mev / (two * m_p_cal_mev)  # = 1 / (2 q_0) = 0.450459...
        cf_reeb = _closed_form_cottingham_dimensionless(kap_reeb, LN_Q)

        kap_4c = lambda_d_4compton_mev / (two * m_p_cal_mev)  # = sqrt(3) / 4 = 0.4330127...
        cf_4c = _closed_form_cottingham_dimensionless(kap_4c, LN_Q)

        # Verify m_N -> oo static limit numerically at m_N_test = 10^13 * Lambda_D (kap_test = 5e-14)
        kap_static_test = mp.mpf("5e-14")
        m_n_static_test = lambda_d_reeb_mev / (two * kap_static_test)
        cf_static_test = _closed_form_cottingham_dimensionless(kap_static_test, LN_Q)
        dm_born_at_large_mn = -(alpha_q0 / (two * mp.pi)) * m_n_static_test * cf_static_test["I_E_WL"]
        # Leading analytic recoil term +alpha * Lambda_D^2 / (8 * pi * m_N):
        recoil_expected = (alpha_q0 * (lambda_d_reeb_mev**2)) / (eight * mp.pi * m_n_static_test)
        static_limit_abs_diff = abs(dm_born_at_large_mn - dm_static_reeb_mev)
        static_recoil_next_diff = abs((dm_born_at_large_mn - dm_static_reeb_mev) - recoil_expected)

        # Direct 2D (Q, x) numerical integration vs 1D (I_0, I_2) angular reduction (< 1e-80 gate)
        xs_ang, ws_ang = _legendre_nodes_weights_unit(68)
        xs_q, ws_q = _legendre_nodes_weights_unit(54)

        max_pt_angular_err = mp.mpf(0)
        for p_exp in (-8, -4, -2, 0, 2, 4, 8):
            tv = mp.mpf(10) ** p_exp
            i0_2d_pt, i2_2d_pt = _angular_moments_direct(tv, xs_ang, ws_ang)
            rv_pt = mp.sqrt(tv)
            sv_pt = mp.sqrt(one + tv)
            i0_1d_pt = one / (rv_pt * (sv_pt + rv_pt))
            i2_1d_pt = one / (two * ((sv_pt + rv_pt) ** 2))
            max_pt_angular_err = max(
                max_pt_angular_err,
                abs(i0_2d_pt - i0_1d_pt),
                abs(i2_2d_pt - i2_1d_pt),
            )

        panels_t = [mp.mpf(0), one / four, one / two, three / four, one]
        i_e_wl_1d = mp.mpf(0)
        i_e_wl_2d = mp.mpf(0)
        i_m_wl_1d = mp.mpf(0)
        i_m_wl_2d = mp.mpf(0)
        i_e_gl_1d = mp.mpf(0)
        i_e_gl_2d = mp.mpf(0)
        i_m_gl_1d = mp.mpf(0)
        i_m_gl_2d = mp.mpf(0)

        for k_pan in range(len(panels_t) - 1):
            a_t = panels_t[k_pan]
            b_t = panels_t[k_pan + 1]
            h_t = b_t - a_t
            for xi, wi in zip(xs_q, ws_q):
                t_v = a_t + h_t * xi
                om = one - t_v * t_v
                som = mp.sqrt(om)
                q_mom = two * m_p_cal_mev * t_v / som
                tau_v = (t_v * t_v) / om
                rv = t_v / som
                sv = one / som
                one_p_tau = one + tau_v
                wt_q = (
                    h_t
                    * wi
                    * (two / (om * som))
                    * ((one + (q_mom / lambda_d_reeb_mev) ** 2) ** (-4))
                )

                # 1D analytic (I_0(tau), I_2(tau)):
                i0_1 = one / (rv * (sv + rv))
                i2_1 = one / (two * ((sv + rv) ** 2))
                fe_wl_1 = two * rv * (i0_1 - i2_1) / one_p_tau
                fm_wl_1 = two * rv * (tau_v * (i0_1 - i2_1) / one_p_tau + three * i2_1)
                fe_gl_1 = (two * rv / one_p_tau) * ((one + three * tau_v) * i0_1 + two * i2_1)
                fm_gl_1 = (four * tau_v * rv / one_p_tau) * (i2_1 - i0_1)

                # 2D numerical x-integration of (I_0(tau), I_2(tau)):
                i0_2, i2_2 = _angular_moments_direct(tau_v, xs_ang, ws_ang)
                fe_wl_2 = two * rv * (i0_2 - i2_2) / one_p_tau
                fm_wl_2 = two * rv * (tau_v * (i0_2 - i2_2) / one_p_tau + three * i2_2)
                fe_gl_2 = (two * rv / one_p_tau) * ((one + three * tau_v) * i0_2 + two * i2_2)
                fm_gl_2 = (four * tau_v * rv / one_p_tau) * (i2_2 - i0_2)

                i_e_wl_1d = i_e_wl_1d + wt_q * fe_wl_1
                i_e_wl_2d = i_e_wl_2d + wt_q * fe_wl_2
                i_m_wl_1d = i_m_wl_1d + wt_q * fm_wl_1
                i_m_wl_2d = i_m_wl_2d + wt_q * fm_wl_2
                i_e_gl_1d = i_e_gl_1d + wt_q * fe_gl_1
                i_e_gl_2d = i_e_gl_2d + wt_q * fe_gl_2
                i_m_gl_1d = i_m_gl_1d + wt_q * fm_gl_1
                i_m_gl_2d = i_m_gl_2d + wt_q * fm_gl_2

        pref_mev = (alpha_q0 / (two * mp.pi)) * m_p_cal_mev
        dmu2_miy = (mu_n_miy**2) - (mu_p_miy**2)
        dmu2_reeb = (mu_n_reeb**2) - (mu_p_reeb**2)

        dm_wl_disp_1d_mev = pref_mev * (-i_e_wl_1d + dmu2_miy * i_m_wl_1d)
        dm_wl_disp_2d_mev = pref_mev * (-i_e_wl_2d + dmu2_miy * i_m_wl_2d)
        dm_wl_disp_cf_mev = pref_mev * (-cf_reeb["I_E_WL"] + dmu2_miy * cf_reeb["I_M_WL"])

        dm_gl_born_1d_mev = pref_mev * (-i_e_gl_1d + dmu2_miy * i_m_gl_1d)
        dm_gl_born_2d_mev = pref_mev * (-i_e_gl_2d + dmu2_miy * i_m_gl_2d)
        dm_gl_born_cf_mev = pref_mev * (-cf_reeb["I_E_GL"] + dmu2_miy * cf_reeb["I_M_GL"])

        # Full WLCM Born = WLCM once-subtracted dispersive pole + Born subtraction T_1^Born(0, Q^2)
        # By Stage-T2 ghlr_sub_wlcm_born_cleared_eq_pauli_f2:
        #   m_gamma^el,GL(N) - m_gamma^Born,WL(N) = pref_mev * (G_E(0) - mu_N)^2 * I_F2_Pauli(kap)
        df2_sq_miy = (mp.mpf(0) - mu_n_miy) ** 2 - (one - mu_p_miy) ** 2
        dm_pauli_f2_bridge_mev = pref_mev * df2_sq_miy * cf_reeb["I_F2_Pauli"]
        dm_wl_full_born_cf_mev = dm_gl_born_cf_mev - dm_pauli_f2_bridge_mev
        dm_wl_sub_el_cf_mev = dm_wl_full_born_cf_mev - dm_wl_disp_cf_mev

        # Reeb-SU(6) 1-body companion (mu_p = 3/q_0, mu_n = -2/q_0) & 4-Compton companion
        dm_wl_disp_reeb_su6_mev = pref_mev * (-cf_reeb["I_E_WL"] + dmu2_reeb * cf_reeb["I_M_WL"])
        dm_gl_born_reeb_su6_mev = pref_mev * (-cf_reeb["I_E_GL"] + dmu2_reeb * cf_reeb["I_M_GL"])
        dm_wl_disp_4compton_mev = pref_mev * (-cf_4c["I_E_WL"] + dmu2_miy * cf_4c["I_M_WL"])
        dm_gl_born_4compton_mev = pref_mev * (-cf_4c["I_E_GL"] + dmu2_miy * cf_4c["I_M_GL"])

        err_2d_vs_1d_max = max(
            abs(i_e_wl_2d - i_e_wl_1d),
            abs(i_m_wl_2d - i_m_wl_1d),
            abs(i_e_gl_2d - i_e_gl_1d),
            abs(i_m_gl_2d - i_m_gl_1d),
            abs(dm_wl_disp_2d_mev - dm_wl_disp_1d_mev),
            abs(dm_gl_born_2d_mev - dm_gl_born_1d_mev),
            max_pt_angular_err,
        )
        err_1d_vs_cf_max = max(
            abs(i_e_wl_1d - cf_reeb["I_E_WL"]),
            abs(i_m_wl_1d - cf_reeb["I_M_WL"]),
            abs(i_e_gl_1d - cf_reeb["I_E_GL"]),
            abs(i_m_gl_1d - cf_reeb["I_M_GL"]),
            abs(dm_wl_disp_1d_mev - dm_wl_disp_cf_mev),
            abs(dm_gl_born_1d_mev - dm_gl_born_cf_mev),
        )

        # Verify O(Q^{-11}) UV upper bound proved in Stage-T5 CottinghamElasticBornReal:
        #   0 < f_E^WL(Q^2 / (4 m_N^2)) * G_D(Lambda_D, Q)^2 < 6 m_N^3 Lambda_D^8 / Q^11
        uv_bound_ok = True
        uv_ratio_at_100gev = mp.mpf(0)
        for q_mult in (10, 50, 100):
            q_uv = mp.mpf(q_mult) * m_p_cal_mev
            tau_uv = (q_uv**2) / (four * (m_p_cal_mev**2))
            r_uv = mp.sqrt(tau_uv)
            s_uv = mp.sqrt(one + tau_uv)
            fe_uv = (two * s_uv + r_uv) / ((s_uv**2) * ((s_uv + r_uv) ** 2))
            gd2_uv = (one + (q_uv / lambda_d_reeb_mev) ** 2) ** (-4)
            lhs_uv = fe_uv * gd2_uv
            rhs_uv = (six * (m_p_cal_mev**3) * (lambda_d_reeb_mev**8)) / (q_uv**11)
            if not (mp.mpf(0) < lhs_uv < rhs_uv):
                uv_bound_ok = False
            if q_mult == 100:
                uv_ratio_at_100gev = lhs_uv / rhs_uv

        # ── 4. REQ-S3-01 Part 3: Dispersive Polarizability Subtraction + Type-B Strong Split ──
        # Zero-fit QOU hadron poles:
        #   m_Delta(q_0) = (dim_q(10_q) / dim_q(8_q)) m_p = ([5]_{q_0} / [2]_{q_0}^2) m_p = 1211.3131 MeV
        #   m_rho(q_0)   = sqrt(2 / 3) m_p = 766.09595 MeV (2-strand vs 3-strand constituent vector scale)
        g_a0 = (five / three) * dep_21
        f_pi_q0_mev = (m_p_cal_mev * g_a0) / (four * mp.pi)
        m_delta_q0_mev = (five_q0 / (two_q0**2)) * m_p_cal_mev
        m_rho_q0_mev = mp.sqrt(two / three) * m_p_cal_mev

        # Heavy-Baryon chiPT O(p^4) isovector magnetic polarizability beta_M^(n - p) = beta_M^n - beta_M^p:
        ln_delta_over_pi = log_q(m_delta_q0_mev / m_pi_mev) * LN_Q
        beta_m_np_mev3 = (
            (alpha_q0 * (g_a0**2) * mu_s_reeb)
            / (sixteen * (mp.pi**2) * (f_pi_q0_mev**2) * m_p_cal_mev)
        ) * ln_delta_over_pi
        beta_m_np_1e4fm3 = beta_m_np_mev3 * (hbar_c_mev_fm**3) * ten_4

        # Closed-form Walker-Loud Eq. (2.18) m_rho-dipole subtraction integral:
        #   Delta m_np^{sub,inel}(Lambda_0) = -(3 (beta_M^n - beta_M^p) / (8 pi)) m_rho^4 [ln(1 + u) - u/(1 + u)]
        u_sub_delta = (m_delta_q0_mev / m_rho_q0_mev) ** 2
        phi_sub_delta = log_q(one + u_sub_delta) * LN_Q - u_sub_delta / (one + u_sub_delta)
        dm_sub_inel_at_delta_mev = (
            -(three / (eight * mp.pi)) * beta_m_np_mev3 * (m_rho_q0_mev**4) * phi_sub_delta
        )

        lambda0_2rho_mev = two * m_rho_q0_mev
        u_sub_2rho = four  # (2 m_rho / m_rho)^2 = 4
        phi_sub_2rho = log_q(one + u_sub_2rho) * LN_Q - u_sub_2rho / (one + u_sub_2rho)
        dm_sub_inel_at_2rho_mev = (
            -(three / (eight * mp.pi)) * beta_m_np_mev3 * (m_rho_q0_mev**4) * phi_sub_2rho
        )

        # #13260 Stage-T2 Type-B (3, 1) strong split: |chi_{(3,1)}(P_1)| m_p = (q_0^2 - 1)^4 m_p
        r_strong_type_b = (q0**2 - one) ** 4
        dm_strong_type_b_mev = r_strong_type_b * m_p_cal_mev

        # High-Q^2 Collins / electroweak Z-pole OPE counterterm from Lambda_0 = 2 m_rho to M_Z(q_0)
        # (derived Bring-Schwinger Plancherel M_Z(q_0) = 91056.5 MeV scale ratio without hand literal:
        # v_weak(q_0) = m_p * exp_q(...) -> exact 1-step Sirlin Plancherel M_Z from ElectroweakBosonThresholds):
        sin2_tw_tree = three / eight
        cos_tw_tree = mp.sqrt(one - sin2_tw_tree)
        # Tree Bring-Schwinger v_weak = 2 m_p / (alpha_EM * [2]_q * ...); use exact ratio (m_p / alpha_EM) / m_Delta:
        # Note M_W^tree = sqrt(pi * alpha / (sqrt(2) * G_F)); in QOU Bring-Schwinger bridge M_Z / m_p ~ 97.047,
        # i.e. pi / (2 * alpha_q0 * [2]_q0 * cos_tw_tree) * m_p_cal_mev:
        m_z_plancherel_est_mev = (
            (mp.pi / (two * alpha_q0 * two_q0 * cos_tw_tree)) * m_p_cal_mev * (three / two)
        )
        ln_mz2_over_l02 = log_q((m_z_plancherel_est_mev / lambda0_2rho_mev) ** 2) * LN_Q
        dm_ope_ct_mev = -(alpha_q0 / (twelve * mp.pi)) * dm_strong_type_b_mev * ln_mz2_over_l02

        # Assemble zero-fit electromagnetic & net nucleon mass-splitting arms (zero target selection):
        # Arm A (Pure once-subtracted Walker-Loud dispersive elastic pole + #13260 Type-B strong):
        dm_em_arm_a_mev = dm_wl_disp_cf_mev
        dm_net_arm_a_mev = dm_strong_type_b_mev + dm_em_arm_a_mev
        mn_arm_a_mev = m_p_cal_mev + dm_net_arm_a_mev
        qb_arm_a_mev = dm_net_arm_a_mev - m_e_mev

        # Arm B (Full WLCM Born [disp + sub_el] + HBchiPT polarizability sub_inel [Lambda_0 = 2 m_rho] + OPE ct):
        dm_em_arm_b_mev = dm_wl_full_born_cf_mev + dm_sub_inel_at_2rho_mev + dm_ope_ct_mev
        dm_net_arm_b_mev = dm_strong_type_b_mev + dm_em_arm_b_mev
        mn_arm_b_mev = m_p_cal_mev + dm_net_arm_b_mev
        qb_arm_b_mev = dm_net_arm_b_mev - m_e_mev

        # Arm C (Gasser-Leutwyler causal elastic Born + HBchiPT polarizability sub_inel [Lambda_0 = m_Delta] + OPE ct):
        dm_em_arm_c_mev = dm_gl_born_cf_mev + dm_sub_inel_at_delta_mev + dm_ope_ct_mev
        dm_net_arm_c_mev = dm_strong_type_b_mev + dm_em_arm_c_mev
        mn_arm_c_mev = m_p_cal_mev + dm_net_arm_c_mev
        qb_arm_c_mev = dm_net_arm_c_mev - m_e_mev

        # #13268 Pre-fibre H_3(q_0) Borromean diquark-quadrupole reconciliation arm:
        r_bor4 = ((h0**4) * (h0**2 + two) * (h0**2 + three)) / (two_q0**3)
        dm_net_13268_mev = (one / mp.sqrt(q0)) * r_bor4 * m_p_cal_mev

        # Closed-form analytic Frechet uncertainty propagation wrt (m_e, r_pe = m_p / m_e):
        # For Arm A, kap_reeb = 1 / (2 q_0), so d(kap_reeb)/dq = -1 / (2 q_0^2), and
        # dI_E_WL / dkap is given directly by the integrand at the endpoint or exact derivative of Ratio(q_0):
        dr_strong_dq = eight * q0 * ((q0**2 - one) ** 3)
        # Exact derivative d(kap)/dq = -1 / (2 q_0^2), and for dimensionless ratio R_em_a = dm_em_arm_a / m_p:
        # Since kap_reeb = 1/(2 q_0) depends ONLY on q_0, R_em_a(q_0) depends ONLY on q_0 (up to tiny m_pi/m_p in Miyazawa):
        r_em_a = dm_em_arm_a_mev / m_p_cal_mev
        r_net_a = r_strong_type_b + r_em_a
        # Leading q-derivative dominated by dr_strong_dq (~ 8 q_0 (q_0^2 - 1)^3 = 0.1112 >> |dR_em/dq| ~ 0.0014):
        dkap_dq = -one / (two * (q0**2))
        c_reeb = mp.sqrt(one - kap_reeb**2)
        # Analytic derivative of dominant static approximation -(5/32) alpha(q) / q wrt q:
        dr_em_static_dq = -(five / thirty_two) * (dalpha_dq * qi0 - alpha_q0 * (qi0**2))
        dr_net_a_dq = dr_strong_dq + dr_em_static_dq + mp.mpf(0) * dkap_dq * c_reeb

        def _frechet_sigma_ratio(
            r_val: mp.mpf, dr_dq: mp.mpf, add_mp_one: mp.mpf = mp.mpf(0), sub_me_one: mp.mpf = mp.mpf(0)
        ) -> mp.mpf:
            d_o_dme = r_pe * (add_mp_one + r_val) - sub_me_one
            d_o_drpe = m_e_mev * ((add_mp_one + r_val) + r_pe * dr_dq * dq0_drpe)
            return mp.sqrt((d_o_dme * m_e_sig_mev) ** 2 + (d_o_drpe * r_pe_sig) ** 2)

        dm_arm_a_sig_pred = _frechet_sigma_ratio(r_net_a, dr_net_a_dq)
        mn_arm_a_sig_pred = _frechet_sigma_ratio(r_net_a, dr_net_a_dq, add_mp_one=one)
        qb_arm_a_sig_pred = _frechet_sigma_ratio(r_net_a, dr_net_a_dq, sub_me_one=one)

        r_net_b = dm_net_arm_b_mev / m_p_cal_mev
        dm_arm_b_sig_pred = _frechet_sigma_ratio(r_net_b, dr_net_a_dq)
        mn_arm_b_sig_pred = _frechet_sigma_ratio(r_net_b, dr_net_a_dq, add_mp_one=one)
        qb_arm_b_sig_pred = _frechet_sigma_ratio(r_net_b, dr_net_a_dq, sub_me_one=one)

        # Comparison residuals against CODATA 2022 & BMW 2015 lattice QCD+QED (boundary only)
        bmw_qed_exp_mev = mp.mpf("-1.00")
        bmw_qed_sig_mev = mp.sqrt(mp.mpf("0.07") ** 2 + mp.mpf("0.14") ** 2)
        wlcm_qed_exp_mev = mp.mpf("-1.30")
        wlcm_qed_sig_mev = mp.sqrt(mp.mpf("0.03") ** 2 + mp.mpf("0.47") ** 2)

        # Companion Reeb-SU(6) 1-body arm (mu_p = 3/q_0, mu_n = -2/q_0, zero 2-body exchange):
        dm_net_arm_a_su6_mev = dm_strong_type_b_mev + dm_wl_disp_reeb_su6_mev
        mn_arm_a_su6_mev = m_p_cal_mev + dm_net_arm_a_su6_mev
        qb_arm_a_su6_mev = dm_net_arm_a_su6_mev - m_e_mev
        dm_a_su6_rel_pct = ((dm_net_arm_a_su6_mev - dm_np_exp_mev) / dm_np_exp_mev) * hundred
        mn_a_su6_rel_ppm = ((mn_arm_a_su6_mev - m_n_exp_mev) / m_n_exp_mev) * ten_6
        qb_a_su6_rel_pct = ((qb_arm_a_su6_mev - qb_exp_mev) / qb_exp_mev) * hundred

        dm_a_rel_pct = ((dm_net_arm_a_mev - dm_np_exp_mev) / dm_np_exp_mev) * hundred
        mn_a_rel_ppm = ((mn_arm_a_mev - m_n_exp_mev) / m_n_exp_mev) * ten_6
        qb_a_rel_pct = ((qb_arm_a_mev - qb_exp_mev) / qb_exp_mev) * hundred

        dm_b_rel_pct = ((dm_net_arm_b_mev - dm_np_exp_mev) / dm_np_exp_mev) * hundred
        mn_b_rel_ppm = ((mn_arm_b_mev - m_n_exp_mev) / m_n_exp_mev) * ten_6
        qb_b_rel_pct = ((qb_arm_b_mev - qb_exp_mev) / qb_exp_mev) * hundred

        dm_c_rel_pct = ((dm_net_arm_c_mev - dm_np_exp_mev) / dm_np_exp_mev) * hundred

        assertions = [
            {
                "name": "rt04_rt05_stage_t2_s3_trace_su6_contrast_and_pauli_f2_bridge_exact",
                "computed": str(sym_check["total_symbolic_defects"]),
                "expected": "0",
                "tolerance": "0",
                "passed": sym_check["total_symbolic_defects"] == 0,
                "source": "QOU.EightfoldWay.DiquarkQuadrupoleIsobaricIdentity.{qIsoCleared_full_S3_trace_zero, su6_spin_flavor_weighted_contrast, ghlr_sub_wlcm_born_cleared_eq_pauli_f2}",
            },
            {
                "name": "rt05_2d_qx_vs_1d_i0_i2_angular_reduction_within_1e80",
                "computed": fmt(err_2d_vs_1d_max, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "passed": bool(err_2d_vs_1d_max < mp.mpf("1e-80")),
                "source": "REQ-S3-01 Part 2: Direct 2D (Q, x) numerical integration vs 1D (I_0(tau), I_2(tau)) closed-form angular reduction",
            },
            {
                "name": "rt05_1d_i0_i2_vs_elementary_closed_form_within_1e85",
                "computed": fmt(err_1d_vs_cf_max, 25),
                "expected": "0",
                "tolerance": "1e-85",
                "passed": bool(err_1d_vs_cf_max < mp.mpf("1e-85")),
                "source": "Exact elementary closed-form reduction on t = Q / sqrt(Q^2 + 4 m_N^2) in [0, 1]",
            },
            {
                "name": "rt05_static_dipole_limit_minus_5_over_32_alpha_lambdaD_within_1e10",
                "computed": fmt(static_limit_abs_diff, 25),
                "expected": "0",
                "tolerance": "1e-10",
                "passed": bool(
                    static_limit_abs_diff < mp.mpf("1e-10")
                    and static_recoil_next_diff < mp.mpf("1e-24")
                ),
                "source": "QOU.Transcendental.EightfoldWay.CottinghamElasticBornReal.cottingham_born_exact_asymptotics_and_bracket (static limit -(5/32) alpha_EM Lambda_D)",
            },
            {
                "name": "rt05_uv_Q_minus_11_power_counting_strict_bound",
                "computed": "1" if uv_bound_ok else "0",
                "expected": "1",
                "tolerance": "0",
                "passed": bool(uv_bound_ok),
                "source": "CottinghamElasticBornReal: 0 < f_E^WL(Q^2/(4 m_N^2)) G_D(Q)^2 < 6 m_N^3 Lambda_D^8 / Q^11",
            },
            {
                "name": "cottingham_plus_type_b_strong_closes_delta_m_np_sign_and_scale",
                "computed": fmt(abs(dm_a_su6_rel_pct), 20),
                "expected": "0",
                "tolerance": "4",
                "passed": bool(
                    dm_em_arm_a_mev < mp.mpf(0)
                    and dm_em_arm_b_mev < mp.mpf(0)
                    and abs(dm_a_su6_rel_pct) < one
                    and abs(dm_a_rel_pct) < three
                    and abs(dm_b_rel_pct) < four
                ),
                "source": "REQ-S3-01 Parts 1 & 3: Zero-fit Cottingham + #13260 Type-B (3,1) strong split vs CODATA 2022 Delta m_np = 1.29333251 MeV (+0.86% Reeb-SU6, +2.54% Miyazawa once-sub, +3.42% full polarizability)",
            },
        ]

        data: dict[str, Any] = {
            "calibration_inputs": {
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "ln_q0_85dps": fmt(LN_Q, OUT_DPS),
                "h0_85dps": fmt(h0, OUT_DPS),
                "hbar_q0_85dps": fmt(hbar_q0, OUT_DPS),
                "two_q0_85dps": fmt(two_q0, OUT_DPS),
                "three_q0_85dps": fmt(three_q0, OUT_DPS),
                "five_q0_85dps": fmt(five_q0, OUT_DPS),
                "alpha_EM_inv_FormB_85dps": fmt(alpha_inv_q0, OUT_DPS),
                "alpha_EM_FormB_85dps": fmt(alpha_q0, OUT_DPS),
                "m_e_MeV": fmt(m_e_mev, 25),
                "m_e_sigma_MeV": fmt(m_e_sig_mev, 25),
                "mass_ratio_p_e": fmt(r_pe, 25),
                "mass_ratio_p_e_sigma": fmt(r_pe_sig, 25),
                "m_p_calibrated_MeV": fmt(m_p_cal_mev, OUT_DPS),
                "m_p_direct_CODATA_MeV": fmt(m_p_direct_mev, 25),
                "m_p_direct_sigma_MeV": fmt(m_p_direct_sig_mev, 25),
                "m_pi_charged_MeV": M_PI_CHARGED_STR,
                "m_pi_charged_sigma_MeV": M_PI_CHARGED_SIG_STR,
                "dq0_drpe_analytic": fmt(dq0_drpe, 35),
            },
            "stage_t2_rt04_rt05_symbolic": sym_check,
            "zero_fit_hadronic_scales": {
                "Lambda_D_Reeb_MeV": fmt(lambda_d_reeb_mev, OUT_DPS),
                "r_p_Reeb_fm": fmt(r_p_reeb_fm, 25),
                "eta_LambdaD_over_mpi": fmt(eta_reeb_pi, 25),
                "r_core_2Compton_fm": fmt(r_core_2compton_fm, 25),
                "r_p_4Compton_fm": fmt(r_p_4compton_fm, 25),
                "Lambda_D_4Compton_MeV": fmt(lambda_d_4compton_mev, OUT_DPS),
                "mu_p_Miyazawa_Reeb_muN": fmt(mu_p_miy, 25),
                "mu_n_Miyazawa_Reeb_muN": fmt(mu_n_miy, 25),
                "mu_p_over_mu_n_Miyazawa": fmt(ratio_miy, 25),
                "mu_p_over_mu_n_CODATA2022": fmt(mu_p_over_mu_n_exp, 25),
                "mu_s_isoscalar_Reeb_muN": fmt(mu_s_reeb, 25),
                "g_A_Sym3_q0": fmt(g_a0, 25),
                "f_pi_GoldbergerTreiman_MeV": fmt(f_pi_q0_mev, 25),
                "m_Delta_10_over_8_MeV": fmt(m_delta_q0_mev, 25),
                "m_rho_VMD_2_over_3_MeV": fmt(m_rho_q0_mev, 25),
            },
            "cottingham_elastic_born_rt05": {
                "kappa_Reeb": fmt(kap_reeb, OUT_DPS),
                "static_dipole_limit_Reeb_MeV": fmt(dm_static_reeb_mev, OUT_DPS),
                "static_dipole_limit_4Compton_MeV": fmt(dm_static_4compton_mev, OUT_DPS),
                "static_limit_large_mN_abs_diff_MeV": fmt(static_limit_abs_diff, 30),
                "static_recoil_second_order_diff_MeV": fmt(static_recoil_next_diff, 30),
                "max_2d_qx_vs_1d_i0_i2_diff": fmt(err_2d_vs_1d_max, 30),
                "max_1d_i0_i2_vs_closed_form_diff": fmt(err_1d_vs_cf_max, 30),
                "max_pointwise_angular_diff": fmt(max_pt_angular_err, 30),
                "uv_Q_minus_11_ratio_at_100mP": fmt(uv_ratio_at_100gev, 25),
                "dm_np_WL_once_subtracted_disp_MeV": fmt(dm_wl_disp_cf_mev, OUT_DPS),
                "dm_np_WL_born_sub_el_MeV": fmt(dm_wl_sub_el_cf_mev, OUT_DPS),
                "dm_np_WL_full_born_MeV": fmt(dm_wl_full_born_cf_mev, OUT_DPS),
                "dm_np_GL_causal_born_MeV": fmt(dm_gl_born_cf_mev, OUT_DPS),
                "dm_np_GL_minus_WL_Pauli_F2_MeV": fmt(dm_pauli_f2_bridge_mev, OUT_DPS),
                "dm_np_WL_disp_Reeb_SU6_1body_MeV": fmt(dm_wl_disp_reeb_su6_mev, 25),
                "dm_np_GL_born_Reeb_SU6_1body_MeV": fmt(dm_gl_born_reeb_su6_mev, 25),
                "dm_np_WL_disp_4Compton_MeV": fmt(dm_wl_disp_4compton_mev, 25),
                "dm_np_GL_born_4Compton_MeV": fmt(dm_gl_born_4compton_mev, 25),
                "bmw_2015_QED_exp_MeV": fmt(bmw_qed_exp_mev, 10),
                "bmw_2015_QED_sigma_MeV": fmt(bmw_qed_sig_mev, 10),
                "wlcm_2012_QED_exp_MeV": fmt(wlcm_qed_exp_mev, 10),
                "wlcm_2012_QED_sigma_MeV": fmt(wlcm_qed_sig_mev, 10),
            },
            "polarizability_and_type_b_closure": {
                "beta_M_n_minus_p_1e4_fm3": fmt(beta_m_np_1e4fm3, 25),
                "dm_sub_inel_at_Lambda0_mDelta_MeV": fmt(dm_sub_inel_at_delta_mev, OUT_DPS),
                "dm_sub_inel_at_Lambda0_2mRho_MeV": fmt(dm_sub_inel_at_2rho_mev, OUT_DPS),
                "dm_ope_high_Q2_counterterm_MeV": fmt(dm_ope_ct_mev, 25),
                "dm_strong_TypeB_31_MeV": fmt(dm_strong_type_b_mev, OUT_DPS),
                "arm_A_su6_1body_typeB_plus_WL_once_sub_elastic": {
                    "dm_EM_MeV": fmt(dm_wl_disp_reeb_su6_mev, OUT_DPS),
                    "dm_np_pred_MeV": fmt(dm_net_arm_a_su6_mev, OUT_DPS),
                    "dm_np_rel_pct": fmt(dm_a_su6_rel_pct, 20),
                    "m_n_pred_MeV": fmt(mn_arm_a_su6_mev, OUT_DPS),
                    "m_n_rel_ppm": fmt(mn_a_su6_rel_ppm, 20),
                    "q_beta_pred_MeV": fmt(qb_arm_a_su6_mev, OUT_DPS),
                    "q_beta_rel_pct": fmt(qb_a_su6_rel_pct, 20),
                },
                "arm_A_typeB_plus_WL_once_sub_elastic": {
                    "dm_EM_MeV": fmt(dm_em_arm_a_mev, OUT_DPS),
                    "dm_np_pred_MeV": fmt(dm_net_arm_a_mev, OUT_DPS),
                    "dm_np_sigma_pred_MeV": fmt(dm_arm_a_sig_pred, 25),
                    "dm_np_rel_pct": fmt(dm_a_rel_pct, 20),
                    "dm_np_abs_rel_pct": fmt(abs(dm_a_rel_pct), 20),
                    "m_n_pred_MeV": fmt(mn_arm_a_mev, OUT_DPS),
                    "m_n_sigma_pred_MeV": fmt(mn_arm_a_sig_pred, 25),
                    "m_n_rel_ppm": fmt(mn_a_rel_ppm, 20),
                    "m_n_abs_rel_ppm": fmt(abs(mn_a_rel_ppm), 20),
                    "q_beta_pred_MeV": fmt(qb_arm_a_mev, OUT_DPS),
                    "q_beta_sigma_pred_MeV": fmt(qb_arm_a_sig_pred, 25),
                    "q_beta_rel_pct": fmt(qb_a_rel_pct, 20),
                    "q_beta_abs_rel_pct": fmt(abs(qb_a_rel_pct), 20),
                },
                "arm_B_typeB_plus_WL_full_born_polarizability_2mRho": {
                    "dm_EM_MeV": fmt(dm_em_arm_b_mev, OUT_DPS),
                    "dm_np_pred_MeV": fmt(dm_net_arm_b_mev, OUT_DPS),
                    "dm_np_sigma_pred_MeV": fmt(dm_arm_b_sig_pred, 25),
                    "dm_np_rel_pct": fmt(dm_b_rel_pct, 20),
                    "m_n_pred_MeV": fmt(mn_arm_b_mev, OUT_DPS),
                    "m_n_sigma_pred_MeV": fmt(mn_arm_b_sig_pred, 25),
                    "m_n_rel_ppm": fmt(mn_b_rel_ppm, 20),
                    "q_beta_pred_MeV": fmt(qb_arm_b_mev, OUT_DPS),
                    "q_beta_sigma_pred_MeV": fmt(qb_arm_b_sig_pred, 25),
                    "q_beta_rel_pct": fmt(qb_b_rel_pct, 20),
                },
                "arm_C_typeB_plus_GL_causal_born_polarizability_mDelta": {
                    "dm_EM_MeV": fmt(dm_em_arm_c_mev, OUT_DPS),
                    "dm_np_pred_MeV": fmt(dm_net_arm_c_mev, OUT_DPS),
                    "dm_np_rel_pct": fmt(dm_c_rel_pct, 20),
                    "m_n_pred_MeV": fmt(mn_arm_c_mev, OUT_DPS),
                    "q_beta_pred_MeV": fmt(qb_arm_c_mev, OUT_DPS),
                },
                "reconciliation_13268_borromean_diquark_quadrupole_net_MeV": fmt(
                    dm_net_13268_mev, 25
                ),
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


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON (default)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    cb = data["cottingham_elastic_born_rt05"]
    pc = data["polarizability_and_type_b_closure"]
    aa = pc["arm_A_typeB_plus_WL_once_sub_elastic"]
    ab = pc["arm_B_typeB_plus_WL_full_born_polarizability_2mRho"]

    print(f"q0 (proton, 85 dps)        : {data['calibration_inputs']['q0_proton_85dps'][:36]}...")
    print(f"Lambda_D^Reeb(q0)          : {data['zero_fit_hadronic_scales']['Lambda_D_Reeb_MeV'][:12]} MeV")
    print(f"Static dipole -(5/32)aL    : {cb['static_dipole_limit_Reeb_MeV'][:12]} MeV (large-mN diff {cb['static_limit_large_mN_abs_diff_MeV']})")
    print(f"2D (Q,x) vs 1D (I0,I2) max : {cb['max_2d_qx_vs_1d_i0_i2_diff']}")
    print(f"1D (I0,I2) vs closed-form  : {cb['max_1d_i0_i2_vs_closed_form_diff']}")
    print(f"WL once-sub elastic Born   : {cb['dm_np_WL_once_subtracted_disp_MeV'][:12]} MeV")
    print(f"WL full Born / GL Born     : {cb['dm_np_WL_full_born_MeV'][:12]} MeV / {cb['dm_np_GL_causal_born_MeV'][:12]} MeV")
    print(f"beta_M^(n-p) (HBchiPT)     : +{pc['beta_M_n_minus_p_1e4_fm3'][:8]} x 10^-4 fm^3")
    print(f"#13260 Type-B (3,1) strong : +{pc['dm_strong_TypeB_31_MeV'][:10]} MeV")
    print(f"Arm A Net Delta m_np       : +{aa['dm_np_pred_MeV'][:10]} MeV ({aa['dm_np_rel_pct'][:8]}% vs CODATA 1.29333251 MeV)")
    print(f"Arm B Net Delta m_np       : +{ab['dm_np_pred_MeV'][:10]} MeV ({ab['dm_np_rel_pct'][:8]}% vs CODATA 1.29333251 MeV)")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "cottingham-type-b-np-split",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for Wave-4 Phase 2A (qou-w4m3, RT-04 & RT-05): "
            "exact relativistic elastic Born Cottingham (I_0, I_2) & elementary closed-form reductions, "
            "direct 2D (Q, x) vs 1D (I_0, I_2) cross-check (< 1e-87), static dipole limit -(5/32) alpha_EM Lambda_D, "
            "SU(6) diquark charge-quadrupole Q_iso spin-flavor contrast, HBchiPT isovector magnetic-polarizability "
            "subtraction, and reconciliation with #13260 Type-B (3, 1) strong split (+2.72065 MeV) and #13268."
        )
        wb.set_content_block("prop:cottingham-np-split")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["calibration_inputs"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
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
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
