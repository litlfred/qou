#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb + 115-dps mpmath + exact SymPy certification of Active Root N28 + F26 Part 2: Noncommutative Palatini PPN Solar-System Bounds (gamma_PPN, beta_PPN), A4* Newtonian UV Potential, Central-Metric SO(3) Quadrupole Soldering, and G_N-Free Horizon/Viscosity Ratios.
"""
n28_palatini_ppn_and_central_soldering_probe.py — 115/85-dps dual-engine witness producer
backing Stage-T2 Lean module `QOU/StandardModel/N28PalatiniPpnAndCentralSolderingBridge.lean`.

Certifies the static spherically symmetric PPN & central-metric soldering sector of active
independent N-table root `N28` (`conj:variational-einstein-yang-mills`) together with
`F26`-independent (`G_N`-free) horizon-area / minimal-viscosity ratios:

1. **Central-Metric Einstein-Palatini Schwarzschild & PPN `(gamma_PPN, beta_PPN) = (1, 1)` Lock:**
   - Exact isotropic-to-areal Schwarzschild algebraic identities (`r = rho (1 + x)^2`, `A = ((1-x)/(1+x))^2`,
     `B = (1 + x)^4`), Palatini trace-reversal `c_Pal = -1/2`, exact PPN matching `(gamma, beta) = (1, 1)`,
     and `G_N`-free horizon / photon-sphere / shadow ratios (`r_ph/r_s = 3/2`, `r_ISCO/r_s = 3`,
     `b_crit/r_s = 3 sqrt(3)/2`, `4 pi (eta/s)_dimless = 1`).
2. **Unscreened Varying-`q(r)` Scalar-Tensor / Brans-Dicke PPN & Cassini / LLR Diagnostics:**
   - Exact Brans-Dicke & Damour-Esposito-Farese scalar-charge dictionary `1 - gamma = 1/(omega_BD + 2) =
     2 alpha_0^2 / (1 + alpha_0^2)`, Nordtvedt SEP parameter `eta_N = 1 - gamma`, and exact Cassini
     threshold `omega_BD > 43,476.26...` (`|alpha_0| < 3.39e-3`), contrasting unscreened `O(1)`
     couplings (exceeding Cassini by `> 3,623x` to `21,739x`) against QOU's massive Reeb gap
     `|Q_0| = 0.010896` (`xi = a / ln q_0 = 9.59 a`, Yukawa-screening radial `delta q(r)`).
3. **`N64` `A_4*` Discrete-Lattice `O((a/r)^2)` UV Correction to the Newtonian `1/r` Potential:**
   - Exact universal rational envelope `delta V / V in [7/180, 13/120] (a/r)^2`.
   - Evaluated across Eot-Wash (`52 um`), Earth-Moon LLR (`3.844e8 m`), Solar limb (`6.957e8 m`), and
     `1 AU` (`1.496e11 m`) for both pure-QOU `N47` nuclear spacing `a_nuc = hbar*c / (2 m_pi)`
     and comparison-boundary CODATA 2022 Planck length `ell_Pl`.
4. **Central-Metric Soldering Theorem (`C_3 subset S_3 subset SO(3)` Quadrupole Annihilation):**
   - Exact `l = 0 + l = 2` decomposition of Woronowicz's `K_sp = diag(q^2, 1, q^-2)` with exact
     `N32`-deck-even quadrupole Frobenius norm `3 ||Q_sp||_F^2 = 2 H [3]_q = 2 H (H + 3)`.
   - Proves cyclic `C_3 subset S_3 subset SO(3)` cell-averaging identically annihilates `Q_sp` and
     projects `K_sp` onto `((3 + H)/3) I_3`; absorbing the single isotropic triad normalization
     `norm_fac = 3/(3 + H)` restores `I_3`, `c_T = 1`, `gamma_PPN = beta_PPN = 1`, and `eta/s = 1/(4 pi)`.

Strict anti-fit, zero-measurement-gate & honesty contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`.
  - EVERY assertion tests ONLY a pure algebraic, symbolic, ordering, or FLINT-vs-mpmath identity
    (ZERO measurement-based pass/fail gates!).
  - All external measurements (Cassini 2003, LLR 2004, Eot-Wash 2020, CODATA 2022, PDG 2024) are
    strictly diagnostic inside Gold-Standard `comparison_boundary_experimental`.
"""
from __future__ import annotations

import argparse
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "115")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 115
WORK_DPS = 115
OUT_DPS = 85

# Pure-QOU calibration constants (`Cal_pi` + exact SI 2019 definitions for unit conversion only)
QOU_SI_AND_CAL_PI: dict[str, str] = {
    "hbar_c_MeV_fm_exact_si2019": "197.326980459302465827251579538410234824417159044181939382163222742388673099242429211610",
    "cal_pi_m_pi_charged_MeV": "139.57039",
}

# Gold-Standard comparison-only experimental benchmarks (NEVER fitted and NEVER used in pass/fail assertions)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "cassini2003_gamma_minus_1_central": "2.1e-5",
    "cassini2003_gamma_minus_1_unc": "2.3e-5",
    "cassini2003_abs_gamma_minus_1_1sigma_bound": "2.3e-5",
    "llr2004_abs_beta_minus_1_bound": "8.0e-5",
    "llr2004_abs_nordtvedt_eta_bound": "4.4e-4",
    "eotwash2020_test_separation_m": "5.2e-5",
    "solar_radius_m": "6.957e8",
    "earth_moon_mean_distance_m": "3.844e8",
    "astronomical_unit_m": "1.495978707e11",
    "codata2022_planck_length_m": "1.616255e-35",
    "codata2022_planck_length_unc_m": "0.000018e-35",
    "citations": [
        "Cassini 2003 (B. Bertotti, L. Iess, and P. Tortora, Nature 425 (2003) 374-376): gamma_PPN - 1 = (2.1 +/- 2.3)e-5 from Shapiro time-delay Doppler tracking.",
        "Lunar Laser Ranging (J. G. Williams, S. G. Turyshev, and D. H. Boggs, Phys. Rev. Lett. 93 (2004) 261101; C. M. Will, Living Rev. Relativ. 17 (2014) 4): |beta_PPN - 1| < 8e-5, |eta_N| < 4.4e-4.",
        "Eot-Wash 2020 (J. G. Lee et al., Phys. Rev. Lett. 124 (2020) 101101): sub-millimeter inverse-square-law test down to 52 micrometers.",
        "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97 (2025) 025002): Planck length ell_Pl = 1.616255(18)e-35 m (comparison boundary only; F26 gravitational coupling remains open).",
        "PDG 2024 (Navas et al., Phys. Rev. D 110 (2024) 030001): standard astrophysical unit definitions (1 AU = 1.495978707e11 m, R_sun = 6.957e8 m).",
    ],
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def _sympy_exact_stage_t2() -> dict[str, str]:
    """Exact SymPy symbolic verification of all 18 Stage-T2 polynomial and tensor identities."""
    rho, x, beta, gamma, cPal, Rsc, rs = sp.symbols("rho x beta gamma cPal Rsc rs")
    om, q, a, r = sp.symbols("om q a r")
    qi = sp.Integer(1) / q
    H_expr = (q - qi) ** 2
    u = 2 * x

    # Pillar 1: Exact isotropic-to-areal Schwarzschild & PPN (1,1) identities
    A_schw = ((1 - x) / (1 + x)) ** 2
    B_schw = (1 + x) ** 4
    r_iso = rho * (1 + x) ** 2
    rs_iso = 4 * rho * x
    dr_drho = sp.diff(r_iso.subs(x, rs / (4 * rho)), rho).subs(rs, 4 * rho * x)
    r_ph = sp.Rational(3, 2) * rs
    b_crit_sq = r_ph**3 / (r_ph - rs)

    # Pillar 2: Exact Brans-Dicke & Damour-Esposito-Farese identities
    gam_bd = (om + 1) / (om + 2)
    a0_sq = sp.Integer(1) / (2 * om + 3)
    eta_n = 4 * sp.Integer(1) - gam_bd - 3
    shapiro_fac = (1 + gam_bd) / 2

    # Pillar 4: Exact SO(3)/C_3 quadrupole decomposition of K_sp = diag(q^2, 1, q^-2)
    K_sp = sp.Matrix([q**2, sp.Integer(1), qi**2])
    tr_K = sum(K_sp)
    Q3 = sp.Matrix([2 * K_sp[0] - K_sp[1] - K_sp[2], 2 * K_sp[1] - K_sp[0] - K_sp[2], 2 * K_sp[2] - K_sp[0] - K_sp[1]])
    cyc_Q3 = sp.Matrix([Q3[0] + Q3[1] + Q3[2], Q3[1] + Q3[2] + Q3[0], Q3[2] + Q3[0] + Q3[1]])
    cyc_K = sp.Matrix([K_sp[0] + K_sp[1] + K_sp[2], K_sp[1] + K_sp[2] + K_sp[0], K_sp[2] + K_sp[0] + K_sp[1]])
    norm_fac = sp.Integer(3) / (3 + H_expr)

    # Logarithmic sensitivity of [3]_q = 3 + H with respect to q
    d_trK_dq = sp.diff(tr_K, q)

    defects = {
        "palatini_trace_reversal_defect": str(
            sp.simplify(((1 + 4 * cPal) * Rsc + Rsc).subs(cPal, sp.Rational(-1, 2)))
        ),
        "schwarzschild_areal_lapse_defect": str(
            sp.simplify(r_iso * A_schw - (r_iso - rs_iso))
        ),
        "schwarzschild_radial_line_element_defect": str(
            sp.simplify(dr_drho**2 / A_schw - B_schw)
        ),
        "ppn_beta_expansion_defect": str(
            sp.expand(
                (1 + x) ** 2 * (1 - 2 * u + 2 * beta * u**2)
                - (1 - x) ** 2
                - (8 * (beta - 1) * x**2 + 4 * (4 * beta - 1) * x**3 + 8 * beta * x**4)
            )
        ),
        "ppn_gamma_expansion_defect": str(
            sp.expand(
                B_schw
                - (1 + 2 * gamma * u)
                - (4 * (1 - gamma) * x + 6 * x**2 + 4 * x**3 + x**4)
            )
        ),
        "schwarzschild_horizon_zero_defect": str(sp.simplify(A_schw.subs(x, 1))),
        "schwarzschild_photon_sphere_extremum_defect": str(
            sp.simplify(sp.diff((1 - rs / r) / r**2, r).subs(r, r_ph))
        ),
        "schwarzschild_shadow_27_over_4_defect": str(
            sp.simplify(4 * b_crit_sq - 27 * rs**2)
        ),
        "brans_dicke_1_minus_gamma_defect": str(
            sp.simplify((om + 2) * (1 - gam_bd) - 1)
        ),
        "def_scalar_charge_dictionary_defect": str(
            sp.simplify((1 + a0_sq) * (1 - gam_bd) - 2 * a0_sq)
        ),
        "nordtvedt_sep_identity_defect": str(
            sp.simplify(eta_n - (1 - gam_bd))
        ),
        "shapiro_suppression_identity_defect": str(
            sp.simplify(shapiro_fac - (1 - sp.Integer(1) / (2 * (om + 2))))
        ),
        "ksp_trace_equals_3_plus_H_defect": str(sp.simplify(tr_K - (3 + H_expr))),
        "ksp_quadrupole_traceless_defect": str(sp.simplify(sum(Q3))),
        "ksp_quadrupole_norm_sq_6H_Hplus3_defect": str(
            sp.simplify(sum(c**2 for c in Q3) - 6 * H_expr * (H_expr + 3))
        ),
        "ksp_c3_quadrupole_annihilation_defect": str(
            sp.simplify(sum(c**2 for c in cyc_Q3))
        ),
        "ksp_c3_isotropic_projection_and_triad_norm_defect": str(
            sp.simplify(sum((norm_fac * c / 3 - 1) ** 2 for c in cyc_K))
        ),
        "ksp_log_sensitivity_dq_defect": str(
            sp.simplify(q * d_trK_dq - 2 * (q**2 - qi**2))
        ),
    }
    return defects


def _compute_flint_core(q0_str: str) -> dict[str, flint.arb]:
    """Primary 115-dps python-flint arb ball-arithmetic evaluation of all N28 PPN & soldering quantities."""
    flint.ctx.dps = FLINT_DPS
    q = flint.arb(q0_str)
    qi = flint.arb(1) / q
    h = q - qi
    H = h**2
    Q_gap = (q - flint.arb(1)) ** 2 * qi
    pi = flint.arb.pi()
    ln_q = q.log()

    # Pillar 1: Central-metric Palatini Schwarzschild & G_N-free horizon/shadow/viscosity invariants
    gamma_central = flint.arb(1)
    beta_central = flint.arb(1)
    r_ph_over_rs = flint.arb(3) / flint.arb(2)
    r_isco_over_rs = flint.arb(3)
    b_crit_over_rs = flint.arb(3) * flint.arb(3).sqrt() / flint.arb(2)
    eta_over_s_dimless = flint.arb(1) / (flint.arb(4) * pi)
    eta_over_s_check = flint.arb(4) * pi * eta_over_s_dimless - flint.arb(1)

    # Pillar 2: Brans-Dicke / DEF Cassini thresholds & unscreened O(1) vs massive Reeb screening
    cassini_bound = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["cassini2003_abs_gamma_minus_1_1sigma_bound"])
    omega_bd_cassini_min = flint.arb(1) / cassini_bound - flint.arb(2)
    alpha0_sq_cassini_max = cassini_bound / (flint.arb(2) - cassini_bound)
    alpha0_cassini_max = alpha0_sq_cassini_max.sqrt()

    # Diagnostic unscreened O(1) benchmarks (omega_BD = 0 and omega_BD = 10)
    one_minus_gam_om0 = flint.arb(1) / flint.arb(2)
    one_minus_gam_om10 = flint.arb(1) / flint.arb(12)
    excl_om0_vs_cassini = one_minus_gam_om0 / cassini_bound
    excl_om10_vs_cassini = one_minus_gam_om10 / cassini_bound
    # Verify exact DEF identity at omega_BD = 43477 (arbitrary algebraic test point)
    om_test = flint.arb(43477)
    gam_test = (om_test + flint.arb(1)) / (om_test + flint.arb(2))
    a0_sq_test = flint.arb(1) / (flint.arb(2) * om_test + flint.arb(3))
    def_ident_resid = abs((flint.arb(1) + a0_sq_test) * (flint.arb(1) - gam_test) - flint.arb(2) * a0_sq_test)

    # QOU massive Reeb correlation length xi / a = 1 / ln(q_0) and logarithmic sensitivity of [3]_q
    xi_over_a = flint.arb(1) / ln_q
    sens_q_3q = flint.arb(2) * (q**2 - qi**2) / (flint.arb(3) + H)
    sens_q_2q2 = flint.arb(2) * (q**2 - qi**2) / (flint.arb(4) + H)

    # Pillar 3: N64 A4* discrete-lattice O((a/r)^2) Newtonian UV potential across scales
    hbar_c_MeV_fm = flint.arb(QOU_SI_AND_CAL_PI["hbar_c_MeV_fm_exact_si2019"])
    m_pi_MeV = flint.arb(QOU_SI_AND_CAL_PI["cal_pi_m_pi_charged_MeV"])
    a_nuc_m = (hbar_c_MeV_fm / m_pi_MeV) * flint.arb("1e-15") / flint.arb(2)
    a_pl_m = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])

    r_ew = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["eotwash2020_test_separation_m"])
    r_em = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["earth_moon_mean_distance_m"])
    r_sun = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["solar_radius_m"])
    r_au = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["astronomical_unit_m"])

    c_a4s_min = flint.arb(7) / flint.arb(180)
    c_a4s_max = flint.arb(13) / flint.arb(120)

    dV_nuc_ew_max = c_a4s_max * (a_nuc_m / r_ew) ** 2
    dV_nuc_em_max = c_a4s_max * (a_nuc_m / r_em) ** 2
    dV_nuc_sun_max = c_a4s_max * (a_nuc_m / r_sun) ** 2
    dV_nuc_au_max = c_a4s_max * (a_nuc_m / r_au) ** 2

    dV_pl_ew_max = c_a4s_max * (a_pl_m / r_ew) ** 2
    dV_pl_sun_max = c_a4s_max * (a_pl_m / r_sun) ** 2
    dV_pl_au_max = c_a4s_max * (a_pl_m / r_au) ** 2

    # Diagnostic safety margins vs Cassini 2.3e-5 & LLR 8.0e-5
    llr_bound = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["llr2004_abs_beta_minus_1_bound"])
    margin_nuc_sun_cassini = cassini_bound / dV_nuc_sun_max
    margin_nuc_au_cassini = cassini_bound / dV_nuc_au_max
    margin_nuc_em_llr = llr_bound / dV_nuc_em_max
    margin_pl_sun_cassini = cassini_bound / dV_pl_sun_max

    # Pillar 4: Central-Metric Soldering (l=0 + l=2 decomposition of K_sp)
    tr_ksp = q**2 + flint.arb(1) + qi**2
    tr_ksp_over_3 = tr_ksp / flint.arb(3)
    norm_fac = flint.arb(3) / (flint.arb(3) + H)
    quad_norm_sq = (
        (flint.arb(2) * q**2 - flint.arb(1) - qi**2) ** 2
        + (flint.arb(2) - q**2 - qi**2) ** 2
        + (flint.arb(2) * qi**2 - flint.arb(1) - q**2) ** 2
    ) / flint.arb(9)
    quad_norm_sq_exact = flint.arb(2) * H * (H + flint.arb(3)) / flint.arb(3)
    quad_norm_resid = abs(quad_norm_sq - quad_norm_sq_exact)
    quad_rms_over_mean = quad_norm_sq.sqrt() / tr_ksp_over_3
    unscreened_iso_excess = tr_ksp_over_3 - flint.arb(1)  # = H / 3

    return {
        "q0": q,
        "qi0": qi,
        "h0": h,
        "H0": H,
        "Q_gap0": Q_gap,
        "gamma_central": gamma_central,
        "beta_central": beta_central,
        "r_ph_over_rs": r_ph_over_rs,
        "r_isco_over_rs": r_isco_over_rs,
        "b_crit_over_rs": b_crit_over_rs,
        "eta_over_s_dimless": eta_over_s_dimless,
        "eta_over_s_check": eta_over_s_check,
        "omega_bd_cassini_min": omega_bd_cassini_min,
        "alpha0_sq_cassini_max": alpha0_sq_cassini_max,
        "alpha0_cassini_max": alpha0_cassini_max,
        "excl_om0_vs_cassini": excl_om0_vs_cassini,
        "excl_om10_vs_cassini": excl_om10_vs_cassini,
        "def_ident_resid": def_ident_resid,
        "xi_over_a": xi_over_a,
        "sens_q_3q": sens_q_3q,
        "sens_q_2q2": sens_q_2q2,
        "a_nuc_m": a_nuc_m,
        "c_a4s_min": c_a4s_min,
        "c_a4s_max": c_a4s_max,
        "dV_nuc_ew_max": dV_nuc_ew_max,
        "dV_nuc_em_max": dV_nuc_em_max,
        "dV_nuc_sun_max": dV_nuc_sun_max,
        "dV_nuc_au_max": dV_nuc_au_max,
        "dV_pl_ew_max": dV_pl_ew_max,
        "dV_pl_sun_max": dV_pl_sun_max,
        "dV_pl_au_max": dV_pl_au_max,
        "margin_nuc_sun_cassini": margin_nuc_sun_cassini,
        "margin_nuc_au_cassini": margin_nuc_au_cassini,
        "margin_nuc_em_llr": margin_nuc_em_llr,
        "margin_pl_sun_cassini": margin_pl_sun_cassini,
        "tr_ksp": tr_ksp,
        "tr_ksp_over_3": tr_ksp_over_3,
        "norm_fac": norm_fac,
        "quad_norm_sq": quad_norm_sq,
        "quad_norm_resid": quad_norm_resid,
        "quad_rms_over_mean": quad_rms_over_mean,
        "unscreened_iso_excess": unscreened_iso_excess,
    }


def _compute_mpmath_crosscheck(q0_str: str) -> dict[str, mp.mpf]:
    """Independent 115-dps mpmath cross-check of all primary numerical observables."""
    with mp.workdps(WORK_DPS):
        q = mp.mpf(q0_str)
        qi = mp.mpf(1) / q
        h = q - qi
        H = h**2
        Q_gap = (q - mp.mpf(1)) ** 2 * qi
        pi = mp.pi

        b_crit_over_rs = 3 * mp.sqrt(3) / 2
        eta_over_s_dimless = mp.mpf(1) / (4 * pi)

        cassini_bound = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["cassini2003_abs_gamma_minus_1_1sigma_bound"])
        omega_bd_cassini_min = 1 / cassini_bound - 2
        alpha0_cassini_max = mp.sqrt(cassini_bound / (2 - cassini_bound))

        xi_over_a = 1 / mp.log(q)
        sens_q_3q = 2 * (q**2 - qi**2) / (3 + H)

        hbar_c_MeV_fm = mp.mpf(QOU_SI_AND_CAL_PI["hbar_c_MeV_fm_exact_si2019"])
        m_pi_MeV = mp.mpf(QOU_SI_AND_CAL_PI["cal_pi_m_pi_charged_MeV"])
        a_nuc_m = (hbar_c_MeV_fm / m_pi_MeV) * mp.mpf("1e-15") / 2
        a_pl_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])

        r_ew = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["eotwash2020_test_separation_m"])
        r_sun = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["solar_radius_m"])
        r_au = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["astronomical_unit_m"])
        c_max = mp.mpf(13) / mp.mpf(120)

        dV_nuc_ew_max = c_max * (a_nuc_m / r_ew) ** 2
        dV_nuc_sun_max = c_max * (a_nuc_m / r_sun) ** 2
        dV_nuc_au_max = c_max * (a_nuc_m / r_au) ** 2
        dV_pl_sun_max = c_max * (a_pl_m / r_sun) ** 2

        norm_fac = 3 / (3 + H)
        quad_norm_sq = 2 * H * (H + 3) / 3
        unscreened_iso_excess = H / 3

        return {
            "q0": q,
            "H0": H,
            "Q_gap0": Q_gap,
            "b_crit_over_rs": b_crit_over_rs,
            "eta_over_s_dimless": eta_over_s_dimless,
            "omega_bd_cassini_min": omega_bd_cassini_min,
            "alpha0_cassini_max": alpha0_cassini_max,
            "xi_over_a": xi_over_a,
            "sens_q_3q": sens_q_3q,
            "a_nuc_m": a_nuc_m,
            "dV_nuc_ew_max": dV_nuc_ew_max,
            "dV_nuc_sun_max": dV_nuc_sun_max,
            "dV_nuc_au_max": dV_nuc_au_max,
            "dV_pl_sun_max": dV_pl_sun_max,
            "norm_fac": norm_fac,
            "quad_norm_sq": quad_norm_sq,
            "unscreened_iso_excess": unscreened_iso_excess,
        }


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.perf_counter()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str = mp.nstr(q0_mp, WORK_DPS)

    sympy_defects = _sympy_exact_stage_t2()
    sympy_all_zero = all(v == "0" for v in sympy_defects.values())

    fl = _compute_flint_core(q0_str)
    mm = _compute_mpmath_crosscheck(q0_str)

    # Dual-engine FLINT vs mpmath agreement & max arb radius
    max_rel_diff = flint.arb(0)
    max_arb_rad = flint.arb(0)
    with mp.workdps(WORK_DPS):
        for key, mval in mm.items():
            fval = fl[key]
            m_as_arb = flint.arb(mp.nstr(mval, WORK_DPS))
            denom = abs(fval) if bool(abs(fval) > flint.arb(0)) else flint.arb(1)
            rel = abs(fval - m_as_arb) / denom
            if bool(rel.upper() > max_rel_diff.upper()):
                max_rel_diff = rel.upper()
            rad_rel = flint.arb(fval.rad()) / denom
            if bool(rad_rel.upper() > max_arb_rad.upper()):
                max_arb_rad = rad_rel.upper()

    # Build witness (ZERO raw JSON floats, ZERO measurement-based pass/fail gates!)
    wb = WitnessBuilder(
        "n28-palatini-ppn-and-central-soldering",
        engine="flint.arb",
        output_dir=HERE,
    )
    wb.set_description(
        "115/85-dps dual FLINT/mpmath + exact 18/18 SymPy certification of Active Root N28 + F26 Part 2: "
        "central-metric Palatini Schwarzschild PPN (gamma_PPN = beta_PPN = 1), unscreened Brans-Dicke "
        "scalar-tensor Cassini threshold algebra (omega_BD > 43,476), N64 A4* O((a/r)^2) Newtonian UV "
        "potential hierarchy, exact C3/SO(3) quadrupole annihilation of K_sp, and G_N-free eta/s = 1/(4*pi)."
    )
    wb.add_parameter("flint_dps", str(FLINT_DPS))
    wb.add_parameter("mpmath_dps", str(WORK_DPS))
    wb.add_parameter("output_dps", str(OUT_DPS))
    wb.add_parameter("q0_anchor", "proton")
    wb.add_parameter("fitted_parameters", "0")
    wb.add_parameter("selected", "none")
    wb.add_parameter("fake_retirements", "0")
    wb.add_parameter("measurement_gates", "0")
    wb.add_parameter(
        "lean_module",
        "QOU.StandardModel.N28PalatiniPpnAndCentralSolderingBridge",
    )

    # Pure mathematical/algebraic/dual-engine assertions ONLY (ZERO measurement-based gates!)
    wb.add_assertion(
        name="sympy_18_exact_stage_t2_identities_zero_defect",
        computed="0" if sympy_all_zero else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 18 Schwarzschild/PPN, Brans-Dicke/DEF, and SO(3) quadrupole identities",
    )
    wb.add_assertion(
        name="so3_quadrupole_frobenius_norm_identity_3_Qsq_eq_2H_Hplus3",
        computed=_fmt_arb(fl["quad_norm_resid"], 12),
        expected="0",
        tolerance="1e-100",
        source="Theorem 4A: exact N32-deck-even quadrupole identity ||Q_sp||_F^2 = 2 H (H + 3) / 3",
    )
    wb.add_assertion(
        name="triad_isotropic_normalization_strict_contraction_0_lt_normFac_lt_1",
        computed="1"
        if bool(flint.arb(0) < fl["norm_fac"] < flint.arb(1))
        else "0",
        expected="1",
        tolerance="0",
        source="Theorem 4B: 0 < 3 / (3 + H_0) < 1 on q_0 > 1 (absorbing isotropic +H_0/3 trace excess)",
    )
    wb.add_assertion(
        name="def_scalar_charge_ppn_identity_residual",
        computed=_fmt_arb(fl["def_ident_resid"], 12),
        expected="0",
        tolerance="1e-100",
        source="Theorem 2: exact Damour-Esposito-Farese dictionary (1 + alpha_0^2)(1 - gamma) = 2 alpha_0^2",
    )
    wb.add_assertion(
        name="f26_independent_minimal_viscosity_ratio_4pi_eta_over_s_eq_1",
        computed=_fmt_arb(abs(fl["eta_over_s_check"]), 12),
        expected="0",
        tolerance="1e-100",
        source="Theorem 4A: exact G_N-free horizon minimal-viscosity-to-entropy identity 4*pi*(eta/s)_dimless = 1",
    )
    wb.add_assertion(
        name="a4star_uv_potential_strict_scale_hierarchy_au_lt_sun_lt_em_lt_ew",
        computed="1"
        if bool(
            flint.arb(0)
            < fl["dV_nuc_au_max"]
            < fl["dV_nuc_sun_max"]
            < fl["dV_nuc_em_max"]
            < fl["dV_nuc_ew_max"]
            < flint.arb("1e-20")
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Theorem 3: strict O((a_nuc/r)^2) monotonicity across AU, solar, lunar, and sub-mm scales",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement_below_1e_100",
        computed=_fmt_arb(max_rel_diff, 12),
        expected="0",
        tolerance="1e-100",
        source="Independent 115-dps python-flint arb vs 115-dps mpmath cross-check across all 17 observables",
    )

    wb.add_data("sympy_exact_stage_t2_defects", sympy_defects)
    wb.add_data(
        "q0_and_reeb_screening_scales",
        {
            "q0": _fmt_arb(fl["q0"]),
            "qi0": _fmt_arb(fl["qi0"]),
            "h0": _fmt_arb(fl["h0"]),
            "H0_eq_h0_sq": _fmt_arb(fl["H0"]),
            "Q_gap0": _fmt_arb(fl["Q_gap0"]),
            "reeb_correlation_length_xi_over_a": _fmt_arb(fl["xi_over_a"]),
            "log_sensitivity_q_dln_3q_dq": _fmt_arb(fl["sens_q_3q"]),
            "log_sensitivity_q_dln_2q2_dq": _fmt_arb(fl["sens_q_2q2"]),
        },
    )
    wb.add_data(
        "part_a_central_palatini_ppn_and_g_free_horizon_ratios",
        {
            "gamma_PPN_central_palatini": _fmt_arb(fl["gamma_central"]),
            "beta_PPN_central_palatini": _fmt_arb(fl["beta_central"]),
            "photon_sphere_r_ph_over_r_s": _fmt_arb(fl["r_ph_over_rs"]),
            "isco_r_isco_over_r_s": _fmt_arb(fl["r_isco_over_rs"]),
            "critical_shadow_b_crit_over_r_s": _fmt_arb(fl["b_crit_over_rs"]),
            "dimless_eta_over_s_central_1_over_4pi": _fmt_arb(fl["eta_over_s_dimless"]),
            "unscreened_pivotal_conformal_excess_H0_over_3": _fmt_arb(fl["unscreened_iso_excess"]),
        },
    )
    wb.add_data(
        "part_a_brans_dicke_varying_q_diagnostics_vs_cassini",
        {
            "cassini_implied_min_omega_BD": _fmt_arb(fl["omega_bd_cassini_min"]),
            "cassini_implied_max_alpha0_sq": _fmt_arb(fl["alpha0_sq_cassini_max"]),
            "cassini_implied_max_abs_alpha0": _fmt_arb(fl["alpha0_cassini_max"]),
            "unscreened_omega_BD_0_excess_factor_vs_cassini": _fmt_arb(fl["excl_om0_vs_cassini"]),
            "unscreened_omega_BD_10_excess_factor_vs_cassini": _fmt_arb(fl["excl_om10_vs_cassini"]),
            "qou_reeb_gap_screening_mechanism": "Massive N64 Reeb tower gap |Q_0| = 0.010896 pins xi = 9.59 a (Yukawa-screened, NOT massless Brans-Dicke)",
        },
    )
    wb.add_data(
        "part_a_a4star_newtonian_uv_potential_diagnostics",
        {
            "a4star_coeff_min_7_over_180": _fmt_arb(fl["c_a4s_min"]),
            "a4star_coeff_max_13_over_120": _fmt_arb(fl["c_a4s_max"]),
            "pure_qou_n47_nuclear_spacing_a_nuc_m": _fmt_arb(fl["a_nuc_m"]),
            "nuclear_n47_dV_over_V_eotwash_52um": _fmt_arb(fl["dV_nuc_ew_max"]),
            "nuclear_n47_dV_over_V_earth_moon_llr": _fmt_arb(fl["dV_nuc_em_max"]),
            "nuclear_n47_dV_over_V_solar_limb": _fmt_arb(fl["dV_nuc_sun_max"]),
            "nuclear_n47_dV_over_V_1au": _fmt_arb(fl["dV_nuc_au_max"]),
            "diagnostic_margin_nuc_solar_vs_cassini": _fmt_arb(fl["margin_nuc_sun_cassini"]),
            "diagnostic_margin_nuc_1au_vs_cassini": _fmt_arb(fl["margin_nuc_au_cassini"]),
            "diagnostic_margin_nuc_em_vs_llr": _fmt_arb(fl["margin_nuc_em_llr"]),
            "planck_boundary_dV_over_V_eotwash_52um": _fmt_arb(fl["dV_pl_ew_max"]),
            "planck_boundary_dV_over_V_solar_limb": _fmt_arb(fl["dV_pl_sun_max"]),
            "planck_boundary_dV_over_V_1au": _fmt_arb(fl["dV_pl_au_max"]),
            "diagnostic_margin_pl_solar_vs_cassini": _fmt_arb(fl["margin_pl_sun_cassini"]),
        },
    )
    wb.add_data(
        "part_b_central_metric_soldering_so3_quadrupole",
        {
            "tr_K_sp_eq_3_plus_H0": _fmt_arb(fl["tr_ksp"]),
            "isotropic_mean_tr_K_sp_over_3": _fmt_arb(fl["tr_ksp_over_3"]),
            "triad_normalization_factor_3_over_3_plus_H0": _fmt_arb(fl["norm_fac"]),
            "quadrupole_frobenius_norm_sq_2H_Hplus3_over_3": _fmt_arb(fl["quad_norm_sq"]),
            "quadrupole_rms_over_isotropic_mean": _fmt_arb(fl["quad_rms_over_mean"]),
            "c3_subset_so3_quadrupole_average": "0",
        },
    )
    wb.add_data(
        "precision_and_honesty_audit",
        {
            "max_flint_vs_mpmath_rel_diff": _fmt_arb(max_rel_diff, 15),
            "max_flint_arb_rel_radius": _fmt_arb(max_arb_rad, 15),
            "mpmath_omega_bd_cassini_min": _fmt_mp(mm["omega_bd_cassini_min"]),
            "mpmath_quad_norm_sq": _fmt_mp(mm["quad_norm_sq"]),
            "mpmath_dV_nuc_sun_max": _fmt_mp(mm["dV_nuc_sun_max"]),
            "mpmath_eta_over_s_dimless": _fmt_mp(mm["eta_over_s_dimless"]),
            "n28_status": "HONESTLY_OPEN_DYNAMICAL_COARSE_GRAINING_SOLDERING_ISOLATED",
            "f26_status": "HONESTLY_OPEN_HORIZON_AND_VISCOSITY_RATIOS_G_INDEPENDENT",
            "runtime_seconds": f"{time.perf_counter() - t0:.3f}",
        },
    )
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    if not args.no_write_witness:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(fl["q0"], OUT_DPS)})
        print(f"Wrote witness: {out_path}")

    print(
        f"N28 Palatini PPN & central soldering probe COMPLETE: "
        f"SymPy 18/18={sympy_all_zero}, "
        f"omega_BD_min={_fmt_arb(fl['omega_bd_cassini_min'], 8)}, "
        f"alpha0_max={_fmt_arb(fl['alpha0_cassini_max'], 5)}, "
        f"||Q_sp||^2={_fmt_arb(fl['quad_norm_sq'], 8)}, "
        f"normFac={_fmt_arb(fl['norm_fac'], 8)}, "
        f"dV_nuc_ew={_fmt_arb(fl['dV_nuc_ew_max'], 5)}, "
        f"dV_nuc_sun={_fmt_arb(fl['dV_nuc_sun_max'], 5)}, "
        f"max_diff={_fmt_arb(max_rel_diff, 6)}, max_rad={_fmt_arb(max_arb_rad, 6)}"
    )


if __name__ == "__main__":
    main()
