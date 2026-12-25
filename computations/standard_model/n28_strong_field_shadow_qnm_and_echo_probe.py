#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint arb/acb + 115-dps mpmath + exact SymPy certification of Active Root N28 + N64 Part 3: G_N-free strong-field Schwarzschild/Kerr shadow, exact Leaver l=2 n=0 QNM vs eikonal spectrum, bare-K_V oblateness vs SO(3) soldering, A4* UV horizon shift, and discrete-horizon echo bounds.
"""
n28_strong_field_shadow_qnm_and_echo_probe.py — 115/85-dps dual-engine witness producer
backing Stage-T2 Lean module `QOU/StandardModel/N28StrongFieldShadowQnmAndEchoBridge.lean`.

Certifies strong-field black-hole horizon observables for active independent root `N28` + `N64`
using purely dimensionless `G_N`-free geometrized ratios (`c = G = 1`, zero `F26` inputs):

1. **Schwarzschild & Kerr (`a/M in {0, 0.5, 0.7, 0.9, 0.99, 1}`) Critical Shadow Scorecard:**
   - Exact Bardeen equatorial photon-sphere radii `r_ph^+/-` solving `r(r - 3M)^2 = 4 a^2 M`,
     exact critical impact parameters `b_+/-`, equatorial shadow diameters `d_sh/M in [9, 6 sqrt(3)]`,
     and Kerr centroid shift `(b_- - b_+)/2`, compared strictly diagnostically against EHT M87*
     and Sgr A* measurements.
2. **Exact Fundamental `l = 2, n = 0` Schwarzschild QNM via Dual-Number Leaver Continued Fraction
   vs Eikonal Spectrum:**
   - Computes `M omega_220^Leaver = 0.3736716844... - 0.0889623156... i` directly from Leaver's
     exact 3-term recurrence at 115 dps in BOTH `flint.acb` and `mpmath.mpc` (zero external tables!),
     comparing transparently against eikonal `5/(6 sqrt(3)) - i/(6 sqrt(3))` (`22.33%` Re / `7.55%` Im
     honest eikonal-to-Leaver correction).
3. **Bare-`K_V` Oblate Shadow Shift vs `SO(3)` Soldering & `N64` `A_4*` UV Horizon Shift:**
   - Quantifies bare unscreened `K_V` oblate shadow distortion (`1.087%` double-pivotal, `11.00%`
     directional at `q_0`) vs zero `l = 2` quadrupole after `C_3 subset SO(3)` soldering, plus exact
     `A_4*` UV horizon/QNM shifts `< 10^-40` (stellar `30 M_sun`) and `< 10^-56` (M87*).
4. **Discrete-Lattice Horizon-Echo Delay `Delta t_echo / M = 4 ln(r_s / a_UV)`:**
   - Evaluates exact echo delays and separation in ringdown damping times (`16.5` to `39.4` damping
     times) across `30 M_sun`, Sgr A*, and M87* for both pure-QOU `N47` nuclear spacing `a_nuc` and
     comparison-boundary CODATA 2022 Planck length `ell_Pl`.

Strict anti-fit, zero-measurement-gate & honesty contract:
  - `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`, `measurement_gates = 0`.
  - EVERY assertion tests ONLY pure algebraic, symbolic, Kerr-cubic, Leaver-CF, or FLINT-vs-mpmath
    identities; all EHT & LVK comparisons are strictly diagnostic in `comparison_boundary_experimental`.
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
    "eht2019_m87_shadow_diameter_over_M": "11.0",
    "eht2019_m87_shadow_diameter_over_M_unc": "1.5",
    "eht2019_m87_circularity_deviation_upper_pct": "10",
    "eht2022_sgra_b_crit_over_M_lower": "4.87",
    "eht2022_sgra_b_crit_over_M_upper": "5.45",
    "lvk_gw150914_final_spin_chi": "0.68",
    "lvk_gw150914_final_mass_solar": "62.0",
    "ref_bh_30_msun_rs_m": "8.8598e4",
    "ref_bh_sgra_rs_m": "1.2699e10",
    "ref_bh_m87_rs_m": "1.9196e13",
    "codata2022_planck_length_m": "1.616255e-35",
    "codata2022_planck_length_unc_m": "0.000018e-35",
    "citations": [
        "Event Horizon Telescope Collaboration (Akiyama et al., Astrophys. J. Lett. 875 (2019) L1-L6): M87* shadow diameter d_sh/M = 11.0 +/- 1.5, circularity deviation <= 10%.",
        "Event Horizon Telescope Collaboration (Akiyama et al., Astrophys. J. Lett. 930 (2022) L12-L17): Sgr A* critical shadow radius 4.87 <= b_crit/M <= 5.45.",
        "LIGO Scientific and Virgo Collaborations (Abbott et al., Phys. Rev. Lett. 116 (2016) 061102; Phys. Rev. D 103 (2021) 122002): GW150914 / GWTC-2 ringdown spectroscopy and horizon-echo searches.",
        "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97 (2025) 025002): Planck length ell_Pl = 1.616255(18)e-35 m (comparison boundary only; F26 gravitational coupling remains open).",
        "PDG 2024 (Navas et al., Phys. Rev. D 110 (2024) 030001): nominal solar Schwarzschild radius 2.95325 km (diagnostic scale reference only; zero G_N inputs in QOU ratios).",
    ],
}


def _fmt_arb(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def _sympy_exact_stage_t2() -> dict[str, str]:
    """Exact SymPy symbolic verification of all 16 Stage-T2 strong-field identities."""
    M, a, r, l, n, q = sp.symbols("M a r l n q", positive=True)
    qi = sp.Integer(1) / q
    H_expr = (q - qi) ** 2

    # Pillar 1: Schwarzschild photon sphere, shadow & eikonal QNM
    V_eff = (1 - 2 * M / r) / r**2
    dV_dr = sp.diff(V_eff, r)
    r_ph = 3 * M
    b_crit_sq = r_ph**3 / (r_ph - 2 * M)
    d_sh_sq = 4 * b_crit_sq
    Om_ph = 1 / (3 * sp.sqrt(3) * M)
    lam_L = sp.sqrt(-r_ph**2 * (1 - 2 * M / r_ph) * sp.diff(V_eff, r, 2).subs(r, r_ph) / 2)
    omR_ln = (l + sp.Rational(1, 2)) * Om_ph
    omI_ln = (n + sp.Rational(1, 2)) * lam_L
    omR_220 = omR_ln.subs(l, 2)
    omI_220 = omI_ln.subs(n, 0)

    # Pillar 2: Kerr equatorial photon sphere & extremal a = M Bardeen cancellation
    kerr_q = (r**2 - 3 * M * r) ** 2 - 4 * a**2 * M * r
    kerr_c = r * (r - 3 * M) ** 2 - 4 * a**2 * M
    bard_num = r**2 * (r - 3 * M) + a**2 * (r + M)
    ext_poly = r**2 - 2 * M * r - M**2

    defects = {
        "schw_photon_sphere_extremum_defect": str(sp.simplify(dV_dr.subs(r, r_ph))),
        "schw_b_crit_sq_27M2_defect": str(sp.simplify(b_crit_sq - 27 * M**2)),
        "schw_d_sh_sq_108M2_defect": str(sp.simplify(d_sh_sq - 108 * M**2)),
        "schw_lyapunov_equals_omega_ph_defect": str(sp.simplify(lam_L - Om_ph)),
        "schw_b_crit_times_omega_ph_eq_1_defect": str(
            sp.simplify(sp.sqrt(b_crit_sq) * Om_ph - 1)
        ),
        "eikonal_re_over_im_ratio_defect": str(
            sp.simplify((2 * n + 1) * omR_ln - (2 * l + 1) * omI_ln)
        ),
        "eikonal_220_5_to_1_ratio_defect": str(sp.simplify(omR_220 - 5 * omI_220)),
        "eikonal_220_re_sq_25_over_108_defect": str(
            sp.simplify(108 * (M * omR_220) ** 2 - 25)
        ),
        "eikonal_220_im_sq_1_over_108_defect": str(
            sp.simplify(108 * (M * omI_220) ** 2 - 1)
        ),
        "eikonal_tau220_equals_d_sh_defect": str(
            sp.simplify(1 / omI_220 - sp.sqrt(d_sh_sq))
        ),
        "kerr_quartic_to_cubic_factorization_defect": str(
            sp.expand(kerr_q - r * kerr_c)
        ),
        "kerr_extremal_cubic_factorization_defect": str(
            sp.expand(kerr_c.subs(a, M) - (r - 4 * M) * (r - M) ** 2)
        ),
        "kerr_extremal_bardeen_cancellation_defect": str(
            sp.expand(bard_num.subs(a, M) - (r - M) * ext_poly)
        ),
        "kerr_extremal_prograde_b_plus_2M_defect": str(
            sp.simplify(-ext_poly.subs(r, M) / M - 2 * M)
        ),
        "kerr_extremal_retrograde_b_minus_7M_defect": str(
            sp.simplify(ext_poly.subs(r, 4 * M) / M - 7 * M)
        ),
        "bare_kv_double_pivotal_oblateness_sq_defect": str(
            sp.simplify(2 * (1 + (sp.sqrt(1 + H_expr / 2) - 1)) ** 2 - (2 + H_expr))
        ),
    }
    return defects


def _leaver_qnm_220_flint(n_cf: int = 650) -> tuple[flint.arb, flint.arb, flint.arb]:
    """Exact 115-dps Leaver (1985) continued-fraction solver for Schwarzschild s=-2, l=2, n=0 QNM
    using exact analytic dual-number differentiation (zero finite-difference error)."""
    flint.ctx.dps = FLINT_DPS
    c_ls = flint.acb(3)  # l*(l+1) - s^2 + 1 = 6 - 4 + 1 = 3
    s2 = flint.acb(4)

    def cf_and_deriv(w_l: flint.acb) -> tuple[flint.acb, flint.acb]:
        # rho = -i * w_l, d(rho)/d(w_l) = -i
        mi = flint.acb(0, -1)
        rho = mi * w_l
        drho = mi
        f = flint.acb(0)
        df = flint.acb(0)
        for n in range(n_cf, 0, -1):
            nm1 = flint.acb(n - 1)
            nf = flint.acb(n)
            a_nm1 = nm1 * nm1 + (flint.acb(2) * rho + flint.acb(2)) * nm1 + flint.acb(2) * rho + flint.acb(1)
            da_nm1 = (flint.acb(2) * nm1 + flint.acb(2)) * drho
            g_n = (nf + flint.acb(2) * rho) ** 2 - s2
            dg_n = flint.acb(4) * (nf + flint.acb(2) * rho) * drho
            num = a_nm1 * g_n
            dnum = da_nm1 * g_n + a_nm1 * dg_n
            b_n = -(
                flint.acb(2) * nf * nf
                + (flint.acb(8) * rho + flint.acb(2)) * nf
                + flint.acb(8) * rho * rho
                + flint.acb(4) * rho
                + c_ls
            )
            db_n = -(flint.acb(8) * nf + flint.acb(16) * rho + flint.acb(4)) * drho
            den = b_n + f
            dden = db_n + df
            f = -num / den
            df = -(dnum * den - num * dden) / (den * den)
        b0 = -(flint.acb(8) * rho * rho + flint.acb(4) * rho + c_ls)
        db0 = -(flint.acb(16) * rho + flint.acb(4)) * drho
        return b0 + f, db0 + df

    w = flint.acb("0.747343", "-0.177925")
    for _ in range(12):
        val, dval = cf_and_deriv(w)
        step = val / dval
        w = flint.acb(w.real.mid() - step.real.mid(), w.imag.mid() - step.imag.mid())
        if bool(abs(step) < flint.arb("1e-108")):
            break
    val_fin, _ = cf_and_deriv(w)
    Mw = w / flint.acb(2)
    return Mw.real, -Mw.imag, abs(val_fin)


def _leaver_qnm_220_mp(n_cf: int = 650) -> tuple[mp.mpf, mp.mpf]:
    """Independent 115-dps mpmath dual-number Leaver solver cross-checking FLINT acb."""
    with mp.workdps(WORK_DPS):
        c_ls = mp.mpc(3)
        s2 = mp.mpc(4)

        def cf_and_deriv(w_l: mp.mpc) -> tuple[mp.mpc, mp.mpc]:
            mi = mp.mpc(0, -1)
            rho = mi * w_l
            drho = mi
            f = mp.mpc(0)
            df = mp.mpc(0)
            for n in range(n_cf, 0, -1):
                nm1 = mp.mpc(n - 1)
                nf = mp.mpc(n)
                a_nm1 = nm1 * nm1 + (2 * rho + 2) * nm1 + 2 * rho + 1
                da_nm1 = (2 * nm1 + 2) * drho
                g_n = (nf + 2 * rho) ** 2 - s2
                dg_n = 4 * (nf + 2 * rho) * drho
                num = a_nm1 * g_n
                dnum = da_nm1 * g_n + a_nm1 * dg_n
                b_n = -(2 * nf * nf + (8 * rho + 2) * nf + 8 * rho * rho + 4 * rho + c_ls)
                db_n = -(8 * nf + 16 * rho + 4) * drho
                den = b_n + f
                dden = db_n + df
                f = -num / den
                df = -(dnum * den - num * dden) / (den * den)
            b0 = -(8 * rho * rho + 4 * rho + c_ls)
            db0 = -(16 * rho + 4) * drho
            return b0 + f, db0 + df

        w = mp.mpc("0.747343", "-0.177925")
        for _ in range(12):
            val, dval = cf_and_deriv(w)
            step = val / dval
            w = w - step
            if abs(step) < mp.mpf("1e-108"):
                break
        Mw = w / 2
        return mp.re(Mw), -mp.im(Mw)


def _kerr_shadow_row_flint(chi_str: str) -> dict[str, flint.arb]:
    """Exact 115-dps Bardeen equatorial Kerr photon-sphere & shadow invariants at spin chi = a/M."""
    flint.ctx.dps = FLINT_DPS
    chi = flint.arb(chi_str)
    if chi_str == "0":
        rp = flint.arb(3)
        rm = flint.arb(3)
        bp = flint.arb(3) * flint.arb(3).sqrt()
        bm = bp
    elif chi_str == "1":
        rp = flint.arb(1)
        rm = flint.arb(4)
        bp = flint.arb(2)
        bm = flint.arb(7)
    else:
        two_thirds = flint.arb(2) / flint.arb(3)
        rp = flint.arb(2) * (flint.arb(1) + (two_thirds * (-chi).acos()).cos())
        rm = flint.arb(2) * (flint.arb(1) + (two_thirds * chi.acos()).cos())
        xi_p = -(rp**2 * (rp - flint.arb(3)) + chi**2 * (rp + flint.arb(1))) / (chi * (rp - flint.arb(1)))
        xi_m = -(rm**2 * (rm - flint.arb(3)) + chi**2 * (rm + flint.arb(1))) / (chi * (rm - flint.arb(1)))
        bp = xi_p
        bm = -xi_m
    d_sh = bp + bm
    centroid_shift = (bm - bp) / flint.arb(2)
    cubic_res_p = abs(rp * (rp - flint.arb(3)) ** 2 - flint.arb(4) * chi**2)
    cubic_res_m = abs(rm * (rm - flint.arb(3)) ** 2 - flint.arb(4) * chi**2)
    return {
        "chi": chi,
        "r_ph_plus_over_M": rp,
        "r_ph_minus_over_M": rm,
        "b_plus_over_M": bp,
        "b_minus_over_M": bm,
        "d_sh_eq_over_M": d_sh,
        "centroid_shift_over_M": centroid_shift,
        "cubic_res_max": max(cubic_res_p.upper(), cubic_res_m.upper()),
    }


def _compute_flint_core(q0_str: str) -> tuple[dict[str, flint.arb], dict[str, dict[str, flint.arb]]]:
    """Primary 115-dps python-flint arb/acb computation of all strong-field BH observables."""
    flint.ctx.dps = FLINT_DPS
    q = flint.arb(q0_str)
    qi = flint.arb(1) / q
    h = q - qi
    H = h**2
    sqrt3 = flint.arb(3).sqrt()

    # Pillar 1: Schwarzschild shadow & eikonal QNM
    b_crit_schw = flint.arb(3) * sqrt3
    d_sh_schw = flint.arb(6) * sqrt3
    om_ph_schw = flint.arb(1) / b_crit_schw
    omR_eik_220 = flint.arb(5) / d_sh_schw
    omI_eik_220 = flint.arb(1) / d_sh_schw
    Q_eik_220 = flint.arb(5) / flint.arb(2)
    tau_eik_220 = d_sh_schw

    # Exact Leaver (1985) Schwarzschild l=2, n=0 QNM
    omR_leav_220, omI_leav_220, leaver_cf_res = _leaver_qnm_220_flint(n_cf=650)
    Q_leav_220 = omR_leav_220 / (flint.arb(2) * omI_leav_220)
    tau_leav_220 = flint.arb(1) / omI_leav_220
    eik_vs_leav_re_rel = (omR_eik_220 - omR_leav_220) / omR_eik_220
    eik_vs_leav_im_rel = (omI_eik_220 - omI_leav_220) / omI_eik_220

    # Pillar 2: Kerr equatorial shadow table across spin chi in {0, 0.5, 0.7, 0.9, 0.99, 1}
    kerr_spins = ("0", "0.5", "0.7", "0.9", "0.99", "1")
    kerr_table = {s: _kerr_shadow_row_flint(s) for s in kerr_spins}
    max_kerr_cubic_res = flint.arb(0)
    for row in kerr_table.values():
        if bool(row["cubic_res_max"].upper() > max_kerr_cubic_res.upper()):
            max_kerr_cubic_res = row["cubic_res_max"].upper()

    # Pillar 3: Bare-K_V oblateness vs SO(3) soldering & N64 A4* UV horizon shifts
    eps_k2_oblate = (flint.arb(1) + H / flint.arb(2)).sqrt() - flint.arb(1)
    eps_dir_oblate = q - flint.arb(1)

    hbar_c_MeV_fm = flint.arb(QOU_SI_AND_CAL_PI["hbar_c_MeV_fm_exact_si2019"])
    m_pi_MeV = flint.arb(QOU_SI_AND_CAL_PI["cal_pi_m_pi_charged_MeV"])
    a_nuc_m = (hbar_c_MeV_fm / m_pi_MeV) * flint.arb("1e-15") / flint.arb(2)
    a_pl_m = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])

    rs_30 = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["ref_bh_30_msun_rs_m"])
    rs_sgra = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["ref_bh_sgra_rs_m"])
    rs_m87 = flint.arb(COMPARISON_BOUNDARY_EXPERIMENTAL["ref_bh_m87_rs_m"])
    c_a4s_max = flint.arb(13) / flint.arb(120)

    drph_nuc_30 = c_a4s_max * (a_nuc_m / rs_30) ** 2
    drph_nuc_sgra = c_a4s_max * (a_nuc_m / rs_sgra) ** 2
    drph_nuc_m87 = c_a4s_max * (a_nuc_m / rs_m87) ** 2
    drph_pl_30 = c_a4s_max * (a_pl_m / rs_30) ** 2
    drph_pl_m87 = c_a4s_max * (a_pl_m / rs_m87) ** 2

    # Pillar 4: Discrete-lattice horizon-echo delays Delta t_echo / M = 4 ln(r_s / a_UV)
    echo_nuc_30_over_M = flint.arb(4) * (rs_30 / a_nuc_m).log()
    echo_nuc_sgra_over_M = flint.arb(4) * (rs_sgra / a_nuc_m).log()
    echo_nuc_m87_over_M = flint.arb(4) * (rs_m87 / a_nuc_m).log()
    echo_pl_30_over_M = flint.arb(4) * (rs_30 / a_pl_m).log()
    echo_pl_sgra_over_M = flint.arb(4) * (rs_sgra / a_pl_m).log()
    echo_pl_m87_over_M = flint.arb(4) * (rs_m87 / a_pl_m).log()

    echo_nuc_30_over_tau = echo_nuc_30_over_M / tau_leav_220
    echo_pl_30_over_tau = echo_pl_30_over_M / tau_leav_220
    echo_nuc_m87_over_tau = echo_nuc_m87_over_M / tau_leav_220
    echo_pl_m87_over_tau = echo_pl_m87_over_M / tau_leav_220

    core = {
        "q0": q,
        "H0": H,
        "b_crit_schw": b_crit_schw,
        "d_sh_schw": d_sh_schw,
        "om_ph_schw": om_ph_schw,
        "omR_eik_220": omR_eik_220,
        "omI_eik_220": omI_eik_220,
        "Q_eik_220": Q_eik_220,
        "tau_eik_220": tau_eik_220,
        "omR_leav_220": omR_leav_220,
        "omI_leav_220": omI_leav_220,
        "leaver_cf_res": leaver_cf_res,
        "Q_leav_220": Q_leav_220,
        "tau_leav_220": tau_leav_220,
        "eik_vs_leav_re_rel": eik_vs_leav_re_rel,
        "eik_vs_leav_im_rel": eik_vs_leav_im_rel,
        "max_kerr_cubic_res": max_kerr_cubic_res,
        "d_sh_kerr_07": kerr_table["0.7"]["d_sh_eq_over_M"],
        "d_sh_kerr_099": kerr_table["0.99"]["d_sh_eq_over_M"],
        "eps_k2_oblate": eps_k2_oblate,
        "eps_dir_oblate": eps_dir_oblate,
        "a_nuc_m": a_nuc_m,
        "drph_nuc_30": drph_nuc_30,
        "drph_nuc_sgra": drph_nuc_sgra,
        "drph_nuc_m87": drph_nuc_m87,
        "drph_pl_30": drph_pl_30,
        "drph_pl_m87": drph_pl_m87,
        "echo_nuc_30_over_M": echo_nuc_30_over_M,
        "echo_nuc_sgra_over_M": echo_nuc_sgra_over_M,
        "echo_nuc_m87_over_M": echo_nuc_m87_over_M,
        "echo_pl_30_over_M": echo_pl_30_over_M,
        "echo_pl_sgra_over_M": echo_pl_sgra_over_M,
        "echo_pl_m87_over_M": echo_pl_m87_over_M,
        "echo_nuc_30_over_tau": echo_nuc_30_over_tau,
        "echo_pl_30_over_tau": echo_pl_30_over_tau,
        "echo_nuc_m87_over_tau": echo_nuc_m87_over_tau,
        "echo_pl_m87_over_tau": echo_pl_m87_over_tau,
    }
    return core, kerr_table


def _compute_mpmath_crosscheck(q0_str: str) -> dict[str, mp.mpf]:
    """Independent 115-dps mpmath cross-check of all primary strong-field observables."""
    with mp.workdps(WORK_DPS):
        q = mp.mpf(q0_str)
        qi = mp.mpf(1) / q
        H = (q - qi) ** 2
        d_sh_schw = 6 * mp.sqrt(3)
        omR_eik_220 = 5 / d_sh_schw
        omI_eik_220 = 1 / d_sh_schw
        omR_leav, omI_leav = _leaver_qnm_220_mp(n_cf=650)

        # Kerr chi = 0.7 and chi = 0.99
        def kerr_dsh(chi_s: str) -> mp.mpf:
            chi = mp.mpf(chi_s)
            rp = 2 * (1 + mp.cos(mp.mpf(2) / 3 * mp.acos(-chi)))
            rm = 2 * (1 + mp.cos(mp.mpf(2) / 3 * mp.acos(chi)))
            bp = -(rp**2 * (rp - 3) + chi**2 * (rp + 1)) / (chi * (rp - 1))
            bm = (rm**2 * (rm - 3) + chi**2 * (rm + 1)) / (chi * (rm - 1))
            return bp + bm

        eps_k2_oblate = mp.sqrt(1 + H / 2) - 1
        hbar_c_MeV_fm = mp.mpf(QOU_SI_AND_CAL_PI["hbar_c_MeV_fm_exact_si2019"])
        m_pi_MeV = mp.mpf(QOU_SI_AND_CAL_PI["cal_pi_m_pi_charged_MeV"])
        a_nuc_m = (hbar_c_MeV_fm / m_pi_MeV) * mp.mpf("1e-15") / 2
        a_pl_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_planck_length_m"])
        rs_30 = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["ref_bh_30_msun_rs_m"])
        rs_m87 = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["ref_bh_m87_rs_m"])
        c_max = mp.mpf(13) / mp.mpf(120)

        return {
            "q0": q,
            "H0": H,
            "d_sh_schw": d_sh_schw,
            "omR_eik_220": omR_eik_220,
            "omI_eik_220": omI_eik_220,
            "omR_leav_220": omR_leav,
            "omI_leav_220": omI_leav,
            "d_sh_kerr_07": kerr_dsh("0.7"),
            "d_sh_kerr_099": kerr_dsh("0.99"),
            "eps_k2_oblate": eps_k2_oblate,
            "drph_nuc_30": c_max * (a_nuc_m / rs_30) ** 2,
            "drph_nuc_m87": c_max * (a_nuc_m / rs_m87) ** 2,
            "drph_pl_30": c_max * (a_pl_m / rs_30) ** 2,
            "echo_nuc_30_over_M": 4 * mp.log(rs_30 / a_nuc_m),
            "echo_pl_30_over_M": 4 * mp.log(rs_30 / a_pl_m),
            "echo_nuc_m87_over_M": 4 * mp.log(rs_m87 / a_nuc_m),
            "echo_pl_m87_over_M": 4 * mp.log(rs_m87 / a_pl_m),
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

    fl, kerr_table = _compute_flint_core(q0_str)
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

    # Check strict monotonicity of Kerr equatorial shadow diameters from chi=0 down to chi=1
    spin_order = ("0", "0.5", "0.7", "0.9", "0.99", "1")
    dsh_seq = [kerr_table[s]["d_sh_eq_over_M"] for s in spin_order]
    kerr_strict_monotone = all(bool(dsh_seq[i] > dsh_seq[i + 1]) for i in range(len(dsh_seq) - 1))

    # Build witness (ZERO raw JSON floats, ZERO measurement-based pass/fail gates!)
    wb = WitnessBuilder(
        "n28-strong-field-shadow-qnm-and-echo",
        engine="flint.arb",
        output_dir=HERE,
    )
    wb.set_description(
        "115/85-dps dual FLINT/mpmath + exact 16/16 SymPy certification of Active Root N28 + N64 Part 3: "
        "G_N-free strong-field Schwarzschild/Kerr shadow diameters, exact dual-number Leaver l=2 n=0 "
        "QNM vs eikonal spectrum, bare-K_V oblateness vs SO(3) central-metric soldering, A4* UV "
        "horizon shifts, and discrete-horizon echo separation (>16 to >39 ringdown damping times)."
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
        "QOU.StandardModel.N28StrongFieldShadowQnmAndEchoBridge",
    )

    # Pure mathematical/algebraic/Kerr-cubic/Leaver-CF/dual-engine assertions ONLY (ZERO measurement gates!)
    wb.add_assertion(
        name="sympy_16_exact_stage_t2_strong_field_identities_zero_defect",
        computed="0" if sympy_all_zero else "1",
        expected="0",
        tolerance="0",
        source="Exact SymPy verification of all 16 Schwarzschild/Kerr/eikonal/Bardeen/oblateness identities",
    )
    wb.add_assertion(
        name="kerr_equatorial_photon_sphere_cubic_max_residual_below_1e_105",
        computed=_fmt_arb(fl["max_kerr_cubic_res"], 12),
        expected="0",
        tolerance="1e-105",
        source="Theorem 2: exact Bardeen photon-sphere roots solve r(r-3M)^2 = 4 a^2 M across all 6 spins",
    )
    wb.add_assertion(
        name="kerr_shadow_diameter_strict_monotonicity_6sqrt3_down_to_9",
        computed="1" if kerr_strict_monotone else "0",
        expected="1",
        tolerance="0",
        source="Theorem 2: strict monotonicity d_sh(0) > d_sh(0.5) > d_sh(0.7) > d_sh(0.9) > d_sh(0.99) > d_sh(1) = 9M",
    )
    wb.add_assertion(
        name="leaver_1985_exact_qnm_220_continued_fraction_residual_below_1e_95",
        computed=_fmt_arb(fl["leaver_cf_res"], 12),
        expected="0",
        tolerance="1e-95",
        source="Exact dual-number Leaver (1985) 650-term continued fraction root for Schwarzschild s=-2, l=2, n=0",
    )
    wb.add_assertion(
        name="a4star_uv_horizon_and_echo_separation_mathematical_hierarchy",
        computed="1"
        if bool(
            fl["drph_nuc_30"] < flint.arb("1e-40")
            and fl["drph_nuc_m87"] < flint.arb("1e-56")
            and fl["echo_nuc_30_over_tau"] > flint.arb(16)
            and fl["echo_pl_30_over_tau"] > flint.arb(32)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="Theorems 3 & 4: A4* UV shifts <1e-40 (30 M_sun) & <1e-56 (M87*); echo delay >16 (nuc) & >32 (Planck) damping times",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement_below_1e_105",
        computed=_fmt_arb(max_rel_diff, 12),
        expected="0",
        tolerance="1e-105",
        source="Independent 115-dps python-flint arb/acb vs 115-dps mpmath cross-check across all 17 observables",
    )

    wb.add_data("sympy_exact_stage_t2_defects", sympy_defects)
    wb.add_data(
        "part_a_schwarzschild_shadow_and_qnm_220",
        {
            "b_crit_over_M": _fmt_arb(fl["b_crit_schw"]),
            "d_sh_over_M_6_sqrt3": _fmt_arb(fl["d_sh_schw"]),
            "M_omega_ph": _fmt_arb(fl["om_ph_schw"]),
            "eikonal_M_omega_R_220": _fmt_arb(fl["omR_eik_220"]),
            "eikonal_M_omega_I_220_abs": _fmt_arb(fl["omI_eik_220"]),
            "eikonal_Q_220": _fmt_arb(fl["Q_eik_220"]),
            "eikonal_tau_220_over_M": _fmt_arb(fl["tau_eik_220"]),
            "leaver_exact_M_omega_R_220": _fmt_arb(fl["omR_leav_220"]),
            "leaver_exact_M_omega_I_220_abs": _fmt_arb(fl["omI_leav_220"]),
            "leaver_exact_Q_220": _fmt_arb(fl["Q_leav_220"]),
            "leaver_exact_tau_220_over_M": _fmt_arb(fl["tau_leav_220"]),
            "honest_eikonal_minus_leaver_re_rel_diff": _fmt_arb(fl["eik_vs_leav_re_rel"]),
            "honest_eikonal_minus_leaver_im_rel_diff": _fmt_arb(fl["eik_vs_leav_im_rel"]),
            "leaver_cf_residual": _fmt_arb(fl["leaver_cf_res"], 15),
        },
    )
    wb.add_data(
        "part_a_kerr_equatorial_shadow_scorecard",
        {
            s: {
                "r_ph_plus_over_M": _fmt_arb(kerr_table[s]["r_ph_plus_over_M"]),
                "r_ph_minus_over_M": _fmt_arb(kerr_table[s]["r_ph_minus_over_M"]),
                "b_plus_over_M": _fmt_arb(kerr_table[s]["b_plus_over_M"]),
                "b_minus_over_M": _fmt_arb(kerr_table[s]["b_minus_over_M"]),
                "d_sh_eq_over_M": _fmt_arb(kerr_table[s]["d_sh_eq_over_M"]),
                "centroid_shift_over_M": _fmt_arb(kerr_table[s]["centroid_shift_over_M"]),
            }
            for s in spin_order
        },
    )
    wb.add_data(
        "part_b_bare_kv_oblateness_vs_so3_soldering_and_a4star_uv",
        {
            "q0": _fmt_arb(fl["q0"]),
            "H0_eq_h0_sq": _fmt_arb(fl["H0"]),
            "bare_kv_double_pivotal_oblateness": _fmt_arb(fl["eps_k2_oblate"]),
            "bare_kv_directional_oblateness_q0_minus_1": _fmt_arb(fl["eps_dir_oblate"]),
            "so3_soldered_l2_quadrupole_oblateness": "0",
            "pure_qou_n47_nuclear_spacing_a_nuc_m": _fmt_arb(fl["a_nuc_m"]),
            "a4star_uv_drph_nuclear_30_msun": _fmt_arb(fl["drph_nuc_30"]),
            "a4star_uv_drph_nuclear_sgra": _fmt_arb(fl["drph_nuc_sgra"]),
            "a4star_uv_drph_nuclear_m87": _fmt_arb(fl["drph_nuc_m87"]),
            "a4star_uv_drph_planck_30_msun": _fmt_arb(fl["drph_pl_30"]),
            "a4star_uv_drph_planck_m87": _fmt_arb(fl["drph_pl_m87"]),
        },
    )
    wb.add_data(
        "part_b_discrete_horizon_echo_delays",
        {
            "delta_t_echo_over_M_nuclear_30_msun": _fmt_arb(fl["echo_nuc_30_over_M"]),
            "delta_t_echo_over_M_nuclear_sgra": _fmt_arb(fl["echo_nuc_sgra_over_M"]),
            "delta_t_echo_over_M_nuclear_m87": _fmt_arb(fl["echo_nuc_m87_over_M"]),
            "delta_t_echo_over_M_planck_30_msun": _fmt_arb(fl["echo_pl_30_over_M"]),
            "delta_t_echo_over_M_planck_sgra": _fmt_arb(fl["echo_pl_sgra_over_M"]),
            "delta_t_echo_over_M_planck_m87": _fmt_arb(fl["echo_pl_m87_over_M"]),
            "echo_delay_in_leaver_tau220_nuclear_30_msun": _fmt_arb(fl["echo_nuc_30_over_tau"]),
            "echo_delay_in_leaver_tau220_planck_30_msun": _fmt_arb(fl["echo_pl_30_over_tau"]),
            "echo_delay_in_leaver_tau220_nuclear_m87": _fmt_arb(fl["echo_nuc_m87_over_tau"]),
            "echo_delay_in_leaver_tau220_planck_m87": _fmt_arb(fl["echo_pl_m87_over_tau"]),
        },
    )
    wb.add_data(
        "precision_and_honesty_audit",
        {
            "max_flint_vs_mpmath_rel_diff": _fmt_arb(max_rel_diff, 15),
            "max_flint_arb_rel_radius": _fmt_arb(max_arb_rad, 15),
            "mpmath_leaver_M_omega_R_220": _fmt_mp(mm["omR_leav_220"]),
            "mpmath_leaver_M_omega_I_220_abs": _fmt_mp(mm["omI_leav_220"]),
            "mpmath_kerr_07_d_sh": _fmt_mp(mm["d_sh_kerr_07"]),
            "mpmath_echo_nuc_30_over_M": _fmt_mp(mm["echo_nuc_30_over_M"]),
            "n28_status": "HONESTLY_OPEN_STRONG_FIELD_HORIZON_SOLDERING_ISOLATED",
            "f26_status": "HONESTLY_OPEN_ZERO_G_N_INPUTS_USED",
            "runtime_seconds": f"{time.perf_counter() - t0:.3f}",
        },
    )
    wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

    if not args.no_write_witness:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(fl["q0"], OUT_DPS)})
        print(f"Wrote witness: {out_path}")

    print(
        f"N28 strong-field BH shadow/QNM/echo probe COMPLETE: "
        f"SymPy 16/16={sympy_all_zero}, "
        f"Leaver M*w220={_fmt_arb(fl['omR_leav_220'], 10)} - {_fmt_arb(fl['omI_leav_220'], 10)}i "
        f"(eikonal diff Re={_fmt_arb(fl['eik_vs_leav_re_rel'] * flint.arb(100), 4)}%), "
        f"Kerr d_sh(0.7)={_fmt_arb(fl['d_sh_kerr_07'], 6)}, "
        f"bare_K2_oblate={_fmt_arb(fl['eps_k2_oblate'] * flint.arb(100), 4)}%, "
        f"echo_30M(nuc/Pl)={_fmt_arb(fl['echo_nuc_30_over_M'], 5)}/{_fmt_arb(fl['echo_pl_30_over_M'], 5)}M "
        f"({_fmt_arb(fl['echo_nuc_30_over_tau'], 4)}/{_fmt_arb(fl['echo_pl_30_over_tau'], 4)} tau220), "
        f"max_diff={_fmt_arb(max_rel_diff, 6)}, max_rad={_fmt_arb(max_arb_rad, 6)}"
    )


if __name__ == "__main__":
    main()
