#!/usr/bin/env python3
"""Strangler Drain F25 (Part 1) — First-Principles QOU Inner Weak Radiative Correction
delta_rv (No External Dispersion, No Published Fit).

Measured input (tier-1 remedy #10, owner ruling 2026-12-25): the measured PDG M_Z = 91.1876 GeV
(`M_Z_anchor_GeV_85dps` of the qcd-running witness) enters log(M_Z/m_p), the alpha running and
alpha_s(M_W), so Delta_R^V is not a pure-QOU number (row F25, External input; F22 M_Z). The
witness key `M_Z_QOU_GeV` is kept only as a read alias for existing consumers; it holds the
PDG M_Z, written also under the honest key `M_Z_anchor_measured_GeV`.

Replaces external dispersive inner-radiative-correction inputs (Seng, Gorchtein, Patel &
Ramsey-Musolf 2018) with a 100% closed-form first-principles derivation from QOU's own
certified constants plus the measured PDG M_Z (`alpha(0)`, `M_W^Planch`, `M_Z` (PDG), `m_rho_ksrf`, Weinberg sum rule
`m_a1 = sqrt(2) * m_rho_ksrf`, `s0_SVZ`, `alpha_s(M_Z)^QOU`, `m_p`, `g_A^QOU`, `mu_S^QOU`):

  1. Exact universal short-distance electroweak logarithm (Sirlin 1978 charge-averaging law
     `3 + 6 Qbar = 4` for beta decay vs `0` for muon decay) plus exact closed-form QED RG
     leading-log resummation `S_QED(m_p, M_Z)` across QOU's four active-flavor intervals
     `[m_p, m_c, m_tau, m_b, M_Z]` (`3 b_QED in {12, 16, 19, 20}`) using QOU's running
     `alpha(M_Z)^QOU` from `qou-hadronic-dispersion-and-analytical-sirlin-mw`.
  2. Exact Sakurai-VMD axial-vector `(rho, a_1)` non-perturbative `gamma W`-box dispersion
     integral below QOU's SVZ duality scale `s0_SVZ = 1.92605 GeV^2`:
       (a) Elastic Born contribution with QOU Sakurai-VMD dipoles (`Lambda_V = m_rho_ksrf`,
           `Lambda_A = m_a1 = sqrt(2) * m_rho_ksrf`, QOU Cloudy-Bag `g_A^QOU`, `mu_S^QOU`),
           evaluated in 100% elementary closed form via exact 5-pole even/odd partial-fraction
           reduction in `u = x^2 = Q^2 / (Q^2 + 4 m_p^2)` and independently verified against
           `flint.acb.integral` to `< 1e-90`.
       (b) Inelastic Weinberg two-pole `(rho, a_1)` dispersion integral on `[0, s0_SVZ]` with
           exact finite-`M_W` propagator partial fractions:
           `int_0^{s0} dQ^2 [M_W^2/(M_W^2+Q^2)] * [2/(Q^2+m_rho^2) - 1/(Q^2+m_a1^2)]`.
  3. Exact closed-form 3-loop running-QCD perturbative `gamma W`-box integral above `s0_SVZ`
     across `N_f = 4` (`[sqrt(s0_SVZ), m_b]`) and `N_f = 5` (`[m_b, M_W^Planch]`) using the
     exact Larin & Vermaseren (1991) GLS antiderivative:
     `int (a + g2 a^2 + g3 a^3) dQ^2/Q^2 = (4/b0) ln(a1/a2) + (4 g2/b0)(a1 - a2) + (2 g3/b0)(a1^2 - a2^2)`.

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`,
`0` custom axioms, `0 [Field]`, `0 R/C/Q`, `0 Matrix`, `0 Classical`):
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/QOUInnerRadiativeDeltaRV.lean`

Strict provenance & precision contract:
  - Internal `flint.arb` precision `110` dps, independently cross-checked against `mpmath`
    inside `with mp.workdps(110):`, witness serialized at `85` dps, zero float64, zero `math`,
    zero global precision mutation.
  - `fitted_parameters = 0`, `selected = "none"`.
  - All external literature benchmarks (Seng et al. 2018, Ma et al. Lattice 2024,
    Cirigliano et al. 2023, Marciano & Sirlin 2006) are strictly isolated inside
    `comparison_boundary_experimental` with explicit citations and provenance.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import acb, arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial & antiderivative identities."""
    q2, mrho2, mw2, x, mus = sp.symbols("q2 mrho2 mw2 x mus")
    a_s, b0_s, g2_s, g3_s = sp.symbols("a_s b0_s g2_s g3_s", positive=True)
    defects: dict[str, int] = {}

    # 1. Sirlin 6x-cleared charge-averaging identity (muon=0 vs beta=6*4)
    defects["sirlin_charge_averaging_defect"] = (
        0 if (6 * 3 + 3 * (0 - 6) == 0 and 6 * 3 + 3 * (4 - 2) == 24) else 1
    )

    # 2. Weinberg two-pole (rho, a1) complement & partial fraction under m_a1^2 = 2 m_rho^2
    ma12 = 2 * mrho2
    d_comp = sp.expand((q2 + mrho2) * (q2 + ma12) - mrho2 * ma12 - q2 * (q2 + 3 * mrho2))
    d_pf = sp.expand(2 * (q2 + ma12) - (q2 + mrho2) - (q2 + 3 * mrho2))
    defects["weinberg_vmd_two_pole_defect"] = 0 if (d_comp == 0 and d_pf == 0) else 1

    # 3. Finite-M_W propagator partial fraction
    d_mw = sp.expand(mw2 * ((q2 + mw2) - (q2 + mrho2)) - (mw2 - mrho2) * mw2)
    defects["finite_mw_propagator_pf_defect"] = 0 if d_mw == 0 else 1

    # 4. Elastic Born rationalized kernel even/odd polynomial decomposition
    lhs_born = sp.expand(
        2 * ((2 * x + 1) * mus + (1 - x) * ((1 - x ** 2) + x ** 2 * mus))
        * ((1 - x) ** 3) * (1 + x) * (1 - x ** 2)
    )
    u = x ** 2
    p_even = (2 + 2 * mus) - 8 * mus * u + (16 * mus - 12) * u ** 2 + (16 - 16 * mus) * u ** 3 + (6 * mus - 6) * u ** 4
    p_odd = -6 + (16 - 2 * mus) * u + (2 * mus - 12) * u ** 2 + 2 * mus * u ** 3 + (2 - 2 * mus) * u ** 4
    defects["born_even_odd_split_defect"] = 0 if sp.expand(lhs_born - (p_even + x * p_odd)) == 0 else 1

    # 5. Exact 3-loop running-QCD GLS dispersion antiderivative:
    #    d/d(ln Q^2) [ -(4/b0) ln(a) - (4 g2/b0) a - (2 g3/b0) a^2 ] = a + g2 a^2 + g3 a^3
    #    with da/d(ln Q^2) = -(b0 / 4) * a^2
    F_gls = -(4 / b0_s) * sp.log(a_s) - (4 * g2_s / b0_s) * a_s - (2 * g3_s / b0_s) * a_s ** 2
    dF_dlnq2 = sp.simplify(sp.diff(F_gls, a_s) * (-b0_s / 4 * a_s ** 2))
    defects["gls_3loop_running_qcd_antiderivative_defect"] = (
        0 if sp.simplify(dF_dlnq2 - (a_s + g2_s * a_s ** 2 + g3_s * a_s ** 3)) == 0 else 1
    )

    return defects


def _as_1L(Q: arb, nf: int, Q_ref: arb, as_ref: arb, pi: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return as_ref / (arb(1) + (b0 / (arb(2) * pi)) * as_ref * (Q / Q_ref).log())


def _run_alpha_down(a_hi: arb, mu_hi: arb, mu_lo: arb, b_qed: arb, pi: arb) -> arb:
    return arb(1) / (arb(1) / a_hi + (arb(2) * b_qed / (arb(3) * pi)) * (mu_hi / mu_lo).log())


def _born_closed_form_arb(c1: arb, c2: arb, c3: arb, mus: arb) -> arb:
    """Exact zero-quadrature elementary closed form for the elastic Born gamma-W box integral."""

    def p_even(u: arb) -> arb:
        return (
            (arb(2) + arb(2) * mus)
            - arb(8) * mus * u
            + (arb(16) * mus - arb(12)) * (u ** 2)
            + (arb(16) - arb(16) * mus) * (u ** 3)
            + (arb(6) * mus - arb(6)) * (u ** 4)
        )

    def dp_even(u: arb) -> arb:
        return (
            -arb(8) * mus
            + arb(2) * (arb(16) * mus - arb(12)) * u
            + arb(3) * (arb(16) - arb(16) * mus) * (u ** 2)
            + arb(4) * (arb(6) * mus - arb(6)) * (u ** 3)
        )

    def p_odd(u: arb) -> arb:
        return (
            -arb(6)
            + (arb(16) - arb(2) * mus) * u
            + (arb(2) * mus - arb(12)) * (u ** 2)
            + arb(2) * mus * (u ** 3)
            + (arb(2) - arb(2) * mus) * (u ** 4)
        )

    def dp_odd(u: arb) -> arb:
        return (
            (arb(16) - arb(2) * mus)
            + arb(2) * (arb(2) * mus - arb(12)) * u
            + arb(6) * mus * (u ** 2)
            + arb(4) * (arb(2) - arb(2) * mus) * (u ** 3)
        )

    def pf_coeffs(P, dP) -> tuple[arb, arb, arb, arb, arb]:
        def dbl(ca: arb, cb: arb, cc: arb) -> tuple[arb, arb]:
            u0 = -arb(1) / ca
            q1 = arb(1) + cb * u0
            q2 = arb(1) + cc * u0
            Q = q1 * q1 * q2
            dQ = arb(2) * cb * q1 * q2 + cc * q1 * q1
            B = P(u0) / Q
            A = (dP(u0) * Q - P(u0) * dQ) / (ca * Q * Q)
            return A, B

        A1, B1 = dbl(c1, c2, c3)
        A2, B2 = dbl(c2, c1, c3)
        u3 = -arb(1) / c3
        A3 = P(u3) / (((arb(1) + c1 * u3) ** 2) * ((arb(1) + c2 * u3) ** 2))
        return A1, B1, A2, B2, A3

    def J1_even(c: arb) -> arb:
        if c > arb(0):
            sc = c.sqrt()
            return sc.atan() / sc
        sc = (-c).sqrt()
        return sc.atanh() / sc

    def J2_even(c: arb) -> arb:
        return (arb(1) / (arb(1) + c) + J1_even(c)) / arb(2)

    def J1_odd(c: arb) -> arb:
        return (arb(1) + c).log() / (arb(2) * c)

    def J2_odd(c: arb) -> arb:
        return arb(1) / (arb(2) * (arb(1) + c))

    Ae1, Be1, Ae2, Be2, Ae3 = pf_coeffs(p_even, dp_even)
    Ao1, Bo1, Ao2, Bo2, Ao3 = pf_coeffs(p_odd, dp_odd)
    return (
        Ae1 * J1_even(c1) + Be1 * J2_even(c1)
        + Ae2 * J1_even(c2) + Be2 * J2_even(c2)
        + Ae3 * J1_even(c3)
        + Ao1 * J1_odd(c1) + Bo1 * J2_odd(c1)
        + Ao2 * J1_odd(c2) + Bo2 * J2_odd(c2)
        + Ao3 * J1_odd(c3)
    )


def _born_closed_form_mp(c1, c2, c3, mus):
    """Independent mpmath closed-form evaluation inside caller's `with mp.workdps(110):`."""

    def p_even(u):
        return (
            (2 + 2 * mus)
            - 8 * mus * u
            + (16 * mus - 12) * (u ** 2)
            + (16 - 16 * mus) * (u ** 3)
            + (6 * mus - 6) * (u ** 4)
        )

    def dp_even(u):
        return (
            -8 * mus
            + 2 * (16 * mus - 12) * u
            + 3 * (16 - 16 * mus) * (u ** 2)
            + 4 * (6 * mus - 6) * (u ** 3)
        )

    def p_odd(u):
        return (
            -6
            + (16 - 2 * mus) * u
            + (2 * mus - 12) * (u ** 2)
            + 2 * mus * (u ** 3)
            + (2 - 2 * mus) * (u ** 4)
        )

    def dp_odd(u):
        return (
            (16 - 2 * mus)
            + 2 * (2 * mus - 12) * u
            + 6 * mus * (u ** 2)
            + 4 * (2 - 2 * mus) * (u ** 3)
        )

    def pf_coeffs(P, dP):
        def dbl(ca, cb, cc):
            u0 = -mp.mpf(1) / ca
            q1 = 1 + cb * u0
            q2 = 1 + cc * u0
            Q = q1 * q1 * q2
            dQ = 2 * cb * q1 * q2 + cc * q1 * q1
            B = P(u0) / Q
            A = (dP(u0) * Q - P(u0) * dQ) / (ca * Q * Q)
            return A, B

        A1, B1 = dbl(c1, c2, c3)
        A2, B2 = dbl(c2, c1, c3)
        u3 = -mp.mpf(1) / c3
        A3 = P(u3) / (((1 + c1 * u3) ** 2) * ((1 + c2 * u3) ** 2))
        return A1, B1, A2, B2, A3

    def J1_even(c):
        if c > 0:
            sc = mp.sqrt(c)
            return mp.atan(sc) / sc
        sc = mp.sqrt(-c)
        return mp.atanh(sc) / sc

    def J2_even(c):
        return (1 / (1 + c) + J1_even(c)) / 2

    def J1_odd(c):
        return mp.log(1 + c) / (2 * c)

    def J2_odd(c):
        return 1 / (2 * (1 + c))

    Ae1, Be1, Ae2, Be2, Ae3 = pf_coeffs(p_even, dp_even)
    Ao1, Bo1, Ao2, Bo2, Ao3 = pf_coeffs(p_odd, dp_odd)
    return (
        Ae1 * J1_even(c1) + Be1 * J2_even(c1)
        + Ae2 * J1_even(c2) + Be2 * J2_even(c2)
        + Ae3 * J1_even(c3)
        + Ao1 * J1_odd(c1) + Bo1 * J2_odd(c1)
        + Ao2 * J1_odd(c2) + Bo2 * J2_odd(c2)
        + Ao3 * J1_odd(c3)
    )


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    # Load ONLY certified QOU upstream witnesses (ZERO external dispersive inner-RC inputs!)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_qcd = json.loads(
        (REPO_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_dis = json.loads(
        (REPO_ROOT / "computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_had = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_sir = json.loads(
        (REPO_ROOT / "computations/standard_model/sirlin-delta-r-veltman-top-screening-and-mw-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )
    w_atl = json.loads(
        (REPO_ROOT / "computations/master-atlas-80dps.witness.json").read_text(encoding="utf-8")
    )["data"]
    w_ga = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()

    # Pure QOU certified inputs
    alpha_inv_0_str = w_met["qou_inputs_85dps"]["alpha_inv_formC"]
    MZ_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"]
    MW_planch_str = w_sir["three_tier_sirlin_mw_collapse_85dps"]["Tier3B_plancherel_QOU_MW_GeV"]
    mc_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"]
    mb_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"]
    mtau_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_tau_QOU_Koide_GeV_85dps"]
    as_MZ_str = w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]
    mp_MeV_str = w_atl["observables"]["m_p_MeV"]["pred"]
    m_rho_str = w_had["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["m_rho_ksrf_QOU_GeV"]
    sqrt_s0_str = w_had["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["sqrt_s0_SVZ_QOU_GeV"]
    alpha_inv_MZ_str = w_had["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["alpha_inv_MZ_QOU"]
    g_A_str = w_ga["headline_before_after_summary"]["protected_g_A_borromean_m3"]
    mu_p_str = w_ga["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_p"]
    mu_n_str = w_ga["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_n"]

    ck_bck = w_dis["generalized_crewther_broadhurst_kataev_4loop"]
    g2_4_str = ck_bck["nf_4"]["c2_Bjp_85dps"]
    g3_4_str = ck_bck["nf_4"]["c3_GLS_total_85dps"]
    g2_5_str = ck_bck["nf_5"]["c2_Bjp_85dps"]
    g3_5_str = ck_bck["nf_5"]["c3_GLS_total_85dps"]

    alpha0 = arb(1) / arb(alpha_inv_0_str)
    M_Z = arb(MZ_str)
    M_W = arb(MW_planch_str)
    m_c = arb(mc_str)
    m_b = arb(mb_str)
    m_tau = arb(mtau_str)
    as_MZ = arb(as_MZ_str)
    m_p = arb(mp_MeV_str) / arb(1000)
    m_rho = arb(m_rho_str)
    m_a1 = sqrt2 * m_rho
    sqrt_s0 = arb(sqrt_s0_str)
    s0 = sqrt_s0 * sqrt_s0
    a_MZ = arb(1) / arb(alpha_inv_MZ_str)
    g_A = arb(g_A_str)
    mu_S = arb(mu_p_str) + arb(mu_n_str)

    # 1. Exact Universal EW 1-loop log + QED RG Leading-Log Resummation S_QED(m_p, M_Z)
    univ_1L_3ln = (alpha0 / (arb(2) * pi)) * arb(3) * (M_Z / m_p).log()
    univ_1L_zw = (alpha0 / (arb(2) * pi)) * (M_Z / M_W).log()
    univ_1L = univ_1L_3ln + univ_1L_zw

    a_mb = _run_alpha_down(a_MZ, M_Z, m_b, arb(20) / arb(3), pi)
    a_mtau = _run_alpha_down(a_mb, m_b, m_tau, arb(19) / arb(3), pi)
    a_mc = _run_alpha_down(a_mtau, m_tau, m_c, arb(16) / arb(3), pi)
    a_mp = _run_alpha_down(a_mc, m_c, m_p, arb(4), pi)

    S_qed_c4 = (
        ((a_MZ / a_mb) ** (arb(9) / arb(20)))
        * ((a_mb / a_mtau) ** (arb(9) / arb(19)))
        * ((a_mtau / a_mc) ** (arb(9) / arb(16)))
        * ((a_mc / a_mp) ** (arb(3) / arb(4)))
    )
    delta_ho_qed = (S_qed_c4 - arb(1)) - (arb(4) * alpha0 / (arb(2) * pi)) * (M_Z / m_p).log()
    delta_univ_total = univ_1L + delta_ho_qed

    # 2A. Exact Elastic Born gamma-W box (Sakurai-VMD dipoles Lambda_V = m_rho_ksrf, Lambda_A = m_a1)
    c1 = arb(4) * ((m_p / m_rho) ** 2) - arb(1)
    c2 = arb(4) * ((m_p / m_a1) ** 2) - arb(1)
    c3 = arb(4) * ((m_p / M_W) ** 2) - arb(1)
    I_born_closed = _born_closed_form_arb(c1, c2, c3, mu_S)

    # Independent flint.acb.integral verification of the closed-form elastic Born integral
    lv2_c = acb((m_rho / m_p) ** 2)
    la2_c = acb((m_a1 / m_p) ** 2)
    mus_c = acb(mu_S)
    mwr2_c = acb((M_W / m_p) ** 2)

    def _born_integrand_acb(xv: acb, _analytic: bool = False) -> acb:
        omx2 = 1 - xv * xv
        f1_rel = omx2 + (xv * xv) * mus_c
        ker_poly = (2 * xv + 1) * mus_c + (1 - xv) * f1_rel
        num = 2 * ker_poly * ((1 - xv) ** 3) * (1 + xv) * omx2
        den = (
            ((omx2 + 4 * xv * xv / lv2_c) ** 2)
            * ((omx2 + 4 * xv * xv / la2_c) ** 2)
            * (omx2 + 4 * xv * xv / mwr2_c)
        )
        return num / den

    I_born_ball = acb.integral(_born_integrand_acb, acb(0), acb(1), rel_tol=arb("1e-95")).real
    born_closed_vs_ball_err = abs(I_born_closed - I_born_ball)
    two_box_born = (alpha0 / pi) * g_A * I_born_closed

    # 2B. Exact Inelastic Weinberg two-pole (rho, a1) VMD dispersion integral on [0, s0_SVZ]
    MW2 = M_W * M_W
    mrho2 = m_rho * m_rho
    ma12 = m_a1 * m_a1

    def _I_pole_s0(m2: arb) -> arb:
        return (MW2 / (MW2 - m2)) * (((s0 + m2) / m2).log() - ((s0 + MW2) / MW2).log())

    I_vmd_s0 = arb(2) * _I_pole_s0(mrho2) - _I_pole_s0(ma12)
    two_box_vmd = (alpha0 / (arb(4) * pi)) * I_vmd_s0

    # 3. Exact Closed-Form Running-QCD Perturbative gamma-W Box above s0_SVZ (2L & 3L GLS)
    as_MW = _as_1L(M_W, 5, M_Z, as_MZ, pi)
    as_mb = _as_1L(m_b, 5, M_Z, as_MZ, pi)
    as_s0 = _as_1L(sqrt_s0, 4, m_b, as_mb, pi)

    b0_4 = arb(25) / arb(3)
    b0_5 = arb(23) / arb(3)
    g2_4 = -arb(g2_4_str)
    g3_4 = -arb(g3_4_str)
    g2_5 = -arb(g2_5_str)
    g3_5 = -arb(g3_5_str)

    def _I_gls_2L(as1: arb, as2: arb, b0: arb, g2: arb) -> arb:
        a1, a2 = as1 / pi, as2 / pi
        return (arb(4) / b0) * (a1 / a2).log() + (arb(4) * g2 / b0) * (a1 - a2)

    def _I_gls_3L(as1: arb, as2: arb, b0: arb, g2: arb, g3: arb) -> arb:
        a1, a2 = as1 / pi, as2 / pi
        return _I_gls_2L(as1, as2, b0, g2) + (arb(2) * g3 / b0) * (a1 * a1 - a2 * a2)

    log_parton_s0 = ((MW2 + s0) / s0).log()
    I_gls_2L_tot = _I_gls_2L(as_s0, as_mb, b0_4, g2_4) + _I_gls_2L(as_mb, as_MW, b0_5, g2_5)
    I_gls_3L_tot = _I_gls_3L(as_s0, as_mb, b0_4, g2_4, g3_4) + _I_gls_3L(as_mb, as_MW, b0_5, g2_5, g3_5)

    two_box_pqcd_parton = (alpha0 / (arb(4) * pi)) * log_parton_s0
    two_box_pqcd_2L = (alpha0 / (arb(4) * pi)) * (log_parton_s0 - I_gls_2L_tot)
    two_box_pqcd_3L = (alpha0 / (arb(4) * pi)) * (log_parton_s0 - I_gls_3L_tot)

    # Continuity check at Q^2 = s0_SVZ between VMD from below and 2L GLS from above
    vmd_at_s0 = s0 * (arb(2) / (s0 + mrho2) - arb(1) / (s0 + ma12))
    pqcd_at_s0 = arb(1) - as_s0 / pi - g2_4 * ((as_s0 / pi) ** 2)
    svz_duality_continuity_rel_pct = (vmd_at_s0 / pqcd_at_s0 - arb(1)) * arb(100)

    # Total axial gamma-W box and total QOU inner weak radiative correction delta_rv^QOU
    two_box_tot_3L = two_box_born + two_box_vmd + two_box_pqcd_3L
    box_va_tot_3L = two_box_tot_3L / arb(2)
    delta_rv_qou_3L = delta_univ_total + two_box_tot_3L
    delta_rv_qou_2L = delta_univ_total + two_box_born + two_box_vmd + two_box_pqcd_2L

    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    with mp.workdps(110):
        pi_m = mp.pi
        a0_m = mp.mpf(1) / mp.mpf(alpha_inv_0_str)
        MZ_m = mp.mpf(MZ_str)
        MW_m = mp.mpf(MW_planch_str)
        mc_m = mp.mpf(mc_str)
        mb_m = mp.mpf(mb_str)
        mtau_m = mp.mpf(mtau_str)
        asMZ_m = mp.mpf(as_MZ_str)
        mp_m = mp.mpf(mp_MeV_str) / mp.mpf(1000)
        mrho_m = mp.mpf(m_rho_str)
        ma1_m = mp.sqrt(2) * mrho_m
        sqrt_s0_m = mp.mpf(sqrt_s0_str)
        s0_m = sqrt_s0_m ** 2
        aMZ_m = mp.mpf(1) / mp.mpf(alpha_inv_MZ_str)
        gA_m = mp.mpf(g_A_str)
        muS_m = mp.mpf(mu_p_str) + mp.mpf(mu_n_str)

        def run_a_m(ahi, mhi, mlo, bq):
            return 1 / (1 / ahi + (2 * bq / (3 * pi_m)) * mp.log(mhi / mlo))

        amb_m = run_a_m(aMZ_m, MZ_m, mb_m, mp.mpf(20) / 3)
        amtau_m = run_a_m(amb_m, mb_m, mtau_m, mp.mpf(19) / 3)
        amc_m = run_a_m(amtau_m, mtau_m, mc_m, mp.mpf(16) / 3)
        amp_m = run_a_m(amc_m, mc_m, mp_m, mp.mpf(4))
        S_m = (
            ((aMZ_m / amb_m) ** (mp.mpf(9) / 20))
            * ((amb_m / amtau_m) ** (mp.mpf(9) / 19))
            * ((amtau_m / amc_m) ** (mp.mpf(9) / 16))
            * ((amc_m / amp_m) ** (mp.mpf(3) / 4))
        )
        d_univ_m = (
            (a0_m / (2 * pi_m)) * (3 * mp.log(MZ_m / mp_m) + mp.log(MZ_m / MW_m))
            + (S_m - 1)
            - (4 * a0_m / (2 * pi_m)) * mp.log(MZ_m / mp_m)
        )

        c1_m = 4 * (mp_m / mrho_m) ** 2 - 1
        c2_m = 4 * (mp_m / ma1_m) ** 2 - 1
        c3_m = 4 * (mp_m / MW_m) ** 2 - 1
        I_born_m = _born_closed_form_mp(c1_m, c2_m, c3_m, muS_m)
        two_born_m = (a0_m / pi_m) * gA_m * I_born_m

        def ipole_m(m2):
            return (MW_m ** 2 / (MW_m ** 2 - m2)) * (
                mp.log((s0_m + m2) / m2) - mp.log((s0_m + MW_m ** 2) / (MW_m ** 2))
            )

        two_vmd_m = (a0_m / (4 * pi_m)) * (2 * ipole_m(mrho_m ** 2) - ipole_m(ma1_m ** 2))

        def as1L_m(Q, nf, Qr, asr):
            b0 = mp.mpf(33 - 2 * nf) / 3
            return asr / (1 + (b0 / (2 * pi_m)) * asr * mp.log(Q / Qr))

        asMW_m = as1L_m(MW_m, 5, MZ_m, asMZ_m)
        asmb_m = as1L_m(mb_m, 5, MZ_m, asMZ_m)
        ass0_m = as1L_m(sqrt_s0_m, 4, mb_m, asmb_m)

        def igls3_m(as1, as2, b0, g2, g3):
            a1, a2 = as1 / pi_m, as2 / pi_m
            return (4 / b0) * mp.log(a1 / a2) + (4 * g2 / b0) * (a1 - a2) + (2 * g3 / b0) * (a1 ** 2 - a2 ** 2)

        igls3_tot_m = (
            igls3_m(ass0_m, asmb_m, mp.mpf(25) / 3, -mp.mpf(g2_4_str), -mp.mpf(g3_4_str))
            + igls3_m(asmb_m, asMW_m, mp.mpf(23) / 3, -mp.mpf(g2_5_str), -mp.mpf(g3_5_str))
        )
        two_pqcd_m = (a0_m / (4 * pi_m)) * (mp.log((MW_m ** 2 + s0_m) / s0_m) - igls3_tot_m)
        drv_m = d_univ_m + two_born_m + two_vmd_m + two_pqcd_m
        mp_err_drv = abs(arb(mp.nstr(drv_m, 100)) / delta_rv_qou_3L - arb(1))

    sympy_defects = run_symbolic_checks()

    # Strictly isolated external literature/experimental comparison boundary (NEVER fed upstream!)
    seng18_drv = arb("0.02467")
    seng18_unc = arb("0.00022")
    seng18_box = arb("0.00379")
    seng18_box_unc = arb("0.00010")
    seng18_born = arb("0.00106")
    seng18_born_unc = arb("0.00006")
    ma24_drv = arb("0.02439")
    ma24_unc = arb("0.00019")
    ciri23_drv = arb("0.02426")
    ciri23_unc = arb("0.00032")
    ms06_drv = arb("0.02361")
    ms06_unc = arb("0.00038")

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "qou-inner-radiative-correction-delta-rv",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Strangler Drain F25 (Part 1) — First-principles QOU universal EW log + QED RG resummation "
        "+ Sakurai-VMD (rho, a1) non-perturbative + 3-loop running-QCD GLS gamma-W box inner weak "
        "radiative correction delta_rv without external dispersion inputs (110/85-dps); uses measured "
        "PDG M_Z (M_Z_anchor of the qcd-running witness; row F25 External input, tier-1 remedy #10)"
    )

    wb.add_assertion(
        name="sympy_all_five_stage_t2_and_gls_antiderivative_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="QOUInnerRadiativeDeltaRV (SymPy exact algebraic & antiderivative verification)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_below_1e_minus_84",
        computed=fmt_arb(mp_err_drv, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (with mp.workdps(110)) cross-check for delta_rv^QOU",
    )
    wb.add_assertion(
        name="elastic_born_closed_form_matches_flint_acb_ball_below_1e_minus_90",
        computed=fmt_arb(born_closed_vs_ball_err, 20),
        expected="0",
        tolerance="1e-90",
        source="QOUInnerRadiativeDeltaRV.born_rational_kernel_even_odd_split vs flint.acb.integral",
    )
    wb.add_assertion(
        name="strict_qou_inner_radiative_scale_hierarchy",
        computed=_flag(bool(arb(0) < mrho2 < m_p * m_p < ma12 < s0 < MW2 < M_Z * M_Z)),
        expected="1",
        tolerance="0",
        source="QOUInnerRadiativeDeltaRV.qou_inner_radiative_scale_hierarchy",
    )
    wb.add_assertion(
        name="pqcd_gls_strictly_lowers_axial_box_below_free_parton",
        computed=_flag(bool(arb(0) < two_box_pqcd_3L < two_box_pqcd_2L < two_box_pqcd_parton)),
        expected="1",
        tolerance="0",
        source="QOUInnerRadiativeDeltaRV.pqcd_gls_strictly_lowers_axial_box",
    )
    wb.add_assertion(
        name="qou_delta_rv_within_1sigma_of_seng2018_comparison_boundary",
        computed=fmt_arb(abs((delta_rv_qou_3L - seng18_drv) / seng18_unc), 12),
        expected="0",
        tolerance="1.0",
        source="Comparison-boundary check vs Seng, Gorchtein, Patel & Ramsey-Musolf (2018) PRL 121, 241804: 0.02467 +/- 0.00022",
    )

    payload = {
        "protocol": {
            "strangler_gap_addressed": "F25",
            "q0Anchor": "proton",
            "work_dps": 110,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "uses_external_dispersive_delta_rv": False,
            "measured_inputs": "PDG M_Z = 91.1876 GeV (M_Z_anchor_GeV_85dps of the qcd-running witness)",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/QOUInnerRadiativeDeltaRV.lean",
        },
        "symbolic_verification": sympy_defects,
        "upstream_qou_certified_scales_85dps": {
            "alpha_inv_0_QOU": fmt_arb(arb(1) / alpha0),
            "alpha_inv_MZ_QOU": fmt_arb(arb(1) / a_MZ),
            "M_W_plancherel_QOU_GeV": fmt_arb(M_W),
            "M_Z_QOU_GeV": fmt_arb(M_Z),  # misnamed alias kept for existing consumers; PDG M_Z
            "M_Z_anchor_measured_GeV": fmt_arb(M_Z),
            "M_Z_key_note": (
                "M_Z_QOU_GeV is a legacy alias: the value is the measured PDG M_Z anchor, not a QOU "
                "prediction (tier-1 remedy #10, 2026-12-25); read M_Z_anchor_measured_GeV."
            ),
            "m_p_QOU_GeV": fmt_arb(m_p),
            "m_rho_ksrf_QOU_GeV": fmt_arb(m_rho),
            "m_a1_weinberg_QOU_GeV": fmt_arb(m_a1),
            "sqrt_s0_SVZ_QOU_GeV": fmt_arb(sqrt_s0),
            "s0_SVZ_QOU_GeV2": fmt_arb(s0),
            "alpha_s_MZ_QOU": fmt_arb(as_MZ),
            "alpha_s_at_sqrt_s0_nf4_QOU": fmt_arb(as_s0),
            "g_A_cloudy_bag_QOU": fmt_arb(g_A),
            "mu_S_isoscalar_QOU": fmt_arb(mu_S),
        },
        "inner_radiative_delta_rv_qou_85dps": {
            "univ_ew_1L_3ln_MZ_mp": fmt_arb(univ_1L_3ln),
            "univ_ew_1L_ln_MZ_MW": fmt_arb(univ_1L_zw),
            "S_qed_RG_factor_mp_to_MZ": fmt_arb(S_qed_c4),
            "delta_HO_QED_RG_resummation": fmt_arb(delta_ho_qed),
            "delta_univ_ew_total": fmt_arb(delta_univ_total),
            "I_born_vmd_closed_form": fmt_arb(I_born_closed),
            "I_born_closed_vs_flint_acb_err": fmt_arb(born_closed_vs_ball_err, 20),
            "two_box_VA_born_vmd": fmt_arb(two_box_born),
            "two_box_VA_inelastic_vmd_rho_a1": fmt_arb(two_box_vmd),
            "two_box_VA_pqcd_free_parton": fmt_arb(two_box_pqcd_parton),
            "two_box_VA_pqcd_2L_GLS": fmt_arb(two_box_pqcd_2L),
            "two_box_VA_pqcd_3L_GLS": fmt_arb(two_box_pqcd_3L),
            "svz_vmd_vs_pqcd_continuity_rel_pct": fmt_arb(svz_duality_continuity_rel_pct, 6),
            "box_VA_QOU_total_3L": fmt_arb(box_va_tot_3L),
            "two_box_VA_QOU_total_3L": fmt_arb(two_box_tot_3L),
            "delta_rv_QOU_2L_GLS": fmt_arb(delta_rv_qou_2L),
            "delta_rv_QOU_total": fmt_arb(delta_rv_qou_3L),
        },
        "comparison_boundary_experimental": {
            "provenance_note": "Observed/external dispersion & lattice benchmarks strictly for comparison; NEVER fed into predictions.",
            "seng_gorchtein_patel_ramsey_musolf_2018": "0.02467 +/- 0.00022 (PRL 121, 241804, 2018)",
            "qou_rel_pct_vs_seng2018": fmt_arb((delta_rv_qou_3L / seng18_drv - arb(1)) * arb(100), 6),
            "qou_pull_sigma_vs_seng2018": fmt_arb((delta_rv_qou_3L - seng18_drv) / seng18_unc, 6),
            "seng2018_box_VA_total": "0.00379 +/- 0.00010 (PRL 121, 241804, 2018)",
            "qou_box_VA_pull_sigma_vs_seng2018": fmt_arb((box_va_tot_3L - seng18_box) / seng18_box_unc, 6),
            "seng2018_box_VA_born": "0.00106 +/- 0.00006 (PRL 121, 241804, 2018)",
            "qou_box_born_pull_sigma_vs_seng2018": fmt_arb((two_box_born / arb(2) - seng18_born) / seng18_born_unc, 6),
            "ma_et_al_lattice_2024": "0.02439 +/- 0.00019 (PRL 132, 041901, 2024)",
            "qou_pull_sigma_vs_ma2024": fmt_arb((delta_rv_qou_3L - ma24_drv) / ma24_unc, 6),
            "cirigliano_et_al_2023": "0.02426 +/- 0.00032 (PLB 838, 137748, 2023)",
            "qou_pull_sigma_vs_cirigliano2023": fmt_arb((delta_rv_qou_3L - ciri23_drv) / ciri23_unc, 6),
            "marciano_and_sirlin_2006": "0.02361 +/- 0.00038 (PRL 96, 032002, 2006)",
            "qou_pull_sigma_vs_ms2006": fmt_arb((delta_rv_qou_3L - ms06_drv) / ms06_unc, 6),
        },
    }
    for k, v in payload.items():
        wb.add_data(k, v)

    if args.no_write_witness:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"DRY-RUN PASS ({len(wb.assertions)}/{len(wb.assertions)} assertions, F25 QOU Inner Radiative Correction)")
    else:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): dis-sum-rules-and-crewther-bridge, nucleon-two-body-pion-cloud-moments, qcd-running-alpha-s-and-r-ratio-bridge, qou-hadronic-dispersion-and-analytical-sirlin-mw, quantum-metrology-and-alpha-recoil-bridge, sirlin-delta-r-veltman-top-screening-and-mw-bridge'})
        print(f"Wrote {out_path}")
    print(f"  delta_rv^QOU (3L GLS) = {fmt_arb(delta_rv_qou_3L, 8)} (vs Seng 2018 0.02467 +/- 0.00022: {fmt_arb((delta_rv_qou_3L - seng18_drv)/seng18_unc, 4)} sigma)")
    print(f"  Box_gW^VA,QOU         = {fmt_arb(box_va_tot_3L, 8)} (vs Seng 2018 0.00379 +/- 0.00010: {fmt_arb((box_va_tot_3L - seng18_box)/seng18_box_unc, 4)} sigma)")


if __name__ == "__main__":
    main()
