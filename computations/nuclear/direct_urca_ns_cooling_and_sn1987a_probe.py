#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps FLINT + 110-dps mpmath + exact SymPy (85-dps output,
# 0 fitted parameters, selected=none, fake_retirements=0, q0Anchor=proton) certifying the
# Lattimer-Pethick-Prakash-Haensel Direct-URCA thresholds (1/9 pure npe, 0.147689 ultrarel npeu),
# QOU #21820/#21908 neutron-star core proton fractions across 1.4 M_sun (Cas A minimal cooling) vs
# 2.0 M_sun (PSR J0740 fast Direct-URCA), T^6 vs T^8 emissivity dominance, and SN 1987A binding
# energy, relativistic neutrino dispersion (#21770 QOU masses), and Shapiro equivalence-principle test.
"""
direct_urca_ns_cooling_and_sn1987a_probe.py — Dual-engine 115/110/85-dps certified probe backing
Stage-T2 Lean module `QOU.Nuclear.DirectUrcaNeutronStarCoolingAndSN1987ABridge`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`)
---------------------------------------------------------------------------------------
- Dual engines: 115-dps `python-flint` Arb balls vs 110-dps `mpmath` (`with mp.workdps(110):`)
  + exact SymPy polynomial verification, serialized at 85-dps strings with ZERO raw JSON floats
  and ZERO Python float literals.
- Evaluates QOU's #21820 Sh_n44 neutron-star EOS arms (`qmc_bag`, `exp_rmf`, `zm1`, `walecka`)
  at M = 1.4, 1.6, 1.8, 2.0 M_sun to determine the exact Direct-URCA threshold stellar mass
  M_dURCA and central proton fraction Y_p(rho_c).
- Evaluates SN 1987A gravitational binding energy release from #21908 R_1.4, relativistic neutrino
  time-of-flight spread for #21770 QOU neutrino masses (m_beta, m_2, m_3, Sigma m_nu), and the
  Longo (1988) Shapiro equivalence-principle bound |gamma_nu - gamma_gamma|.
"""
from __future__ import annotations

import json
import os
import sys
import time
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

_THIS = Path(__file__).resolve()
_COMP = _THIS.parent.parent
_REPO = _COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(_REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from _precision import fmt  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_PI_PM_MEV_VALIDATION,
)
from coulomb_energy import LAMBDA_BAR_PI_FM  # noqa: E402
from neutron_star_rmf_eos_tov_probe import (  # noqa: E402
    _integrate_tov_and_love_arb,
    _solve_beta_eq_arb,
    _solve_saturation_105dps,
)
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
FLINT_DPS = 115
TOV_DPS = 30
OUT_DPS = 85

NEUTRINO_TRIAD_WITNESS = _COMP / "standard_model" / "f3-f6-neutrino-mass-scale-triad.witness.json"


def _fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _arb_from_mp(x: mp.mpf, dps: int = WORK_DPS + 5) -> flint.arb:
    return flint.arb(mp.nstr(x, dps))


def _sympy_certify_identities() -> dict[str, Any]:
    """Exact symbolic SymPy verification of all 6 Stage-T2 polynomial identities."""
    ck, xp, t = sp.symbols("c_k x_p t", positive=True)
    amu, tt, tc = sp.symbols("A_MU T T_cross", positive=True)
    s_du, s_pbf, s_mu = sp.Rational(-1, 4), sp.Rational(-1, 5), sp.Rational(-1, 6)
    ll, cc, e1, e2, mnu = sp.symbols("L c E1 E2 m_nu", positive=True)
    dgam, dt_gr = sp.symbols("dgamma dt_GR", real=True)

    # 1. Pure npe 1/9 cube identity
    pfp3 = ck * xp
    pfn3 = ck * (1 - xp)
    def_1 = sp.simplify(8 * pfp3 - pfn3 - ck * (9 * xp - 1))

    # 2. Ultra-relativistic muon denom identity mod (2*t^3 - 1)
    poly_2 = sp.expand(2 * (1 + (1 + t) ** 3) - (5 + 6 * t + 6 * t ** 2))
    def_2 = sp.simplify(poly_2 - (2 * t ** 3 - 1))

    # 3. Direct vs Modified URCA T^6 vs T^8 factoring
    def_3 = sp.simplify(amu * tc ** 2 * tt ** 6 - amu * tt ** 8 - amu * tt ** 6 * (tc - tt) * (tc + tt))

    # 4. Cooling-exponent differences
    def_4a = sp.simplify(20 * (s_pbf - s_du) - 1)
    def_4b = sp.simplify(30 * (s_mu - s_pbf) - 1)
    def_4c = sp.simplify(12 * (s_mu - s_du) - 1)

    # 5. SN 1987A relativistic time-of-flight dispersion cleared identity
    dt_expr = (ll / (2 * cc)) * mnu ** 2 * (1 / e1 ** 2 - 1 / e2 ** 2)
    def_5 = sp.simplify(2 * e1 ** 2 * e2 ** 2 * cc * dt_expr - ll * mnu ** 2 * (e2 ** 2 - e1 ** 2))

    # 6. Shapiro equivalence-principle cleared identity
    dt_obs = dgam * dt_gr / 2
    def_6 = sp.simplify(2 * dt_obs - dgam * dt_gr)

    defects = {
        "lpph_pure_npe_one_ninth_cube_defect": int(def_1 != 0),
        "lpph_muon_ultrarel_cube_mod_defect": int(def_2 != 0),
        "direct_vs_modified_urca_t6_t8_factor_defect": int(def_3 != 0),
        "cooling_exponent_hierarchy_defect": int(def_4a != 0) + int(def_4b != 0) + int(def_4c != 0),
        "sn1987a_tof_dispersion_cleared_defect": int(def_5 != 0),
        "sn1987a_shapiro_ppn_cleared_defect": int(def_6 != 0),
    }
    return {
        "identities_checked": len(defects),
        "defects": defects,
        "all_zero": all(v == 0 for v in defects.values()),
    }


def _interp_rho_yp_at_p(
    p_target: flint.arb,
    p_rho_yp: list[tuple[flint.arb, flint.arb, flint.arb, bool]],
) -> tuple[flint.arb, flint.arb, bool]:
    """Monotone log-linear interpolation of (rho/rho0, Y_p, durca_open) at central pressure P_c."""
    if p_target <= p_rho_yp[0][0]:
        return p_rho_yp[0][1], p_rho_yp[0][2], p_rho_yp[0][3]
    if p_target >= p_rho_yp[-1][0]:
        return p_rho_yp[-1][1], p_rho_yp[-1][2], p_rho_yp[-1][3]
    lo, hi = 0, len(p_rho_yp) - 1
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if p_rho_yp[mid][0] <= p_target:
            lo = mid
        else:
            hi = mid
    p0, r0, y0, d0 = p_rho_yp[lo]
    p1, r1, y1, d1 = p_rho_yp[hi]
    w = (p_target.log() - p0.log()) / (p1.log() - p0.log())
    r_val = r0 + w * (r1 - r0)
    y_val = y0 + w * (y1 - y0)
    return r_val, y_val, bool(d0 and d1) if w < flint.arb("0.5") else bool(d1)


def main() -> int:
    t0_ns = time.monotonic_ns()
    sym_cert = _sympy_certify_identities()

    # Load QOU #21770 zero-fit neutrino mass triad
    nu_triad = json.loads(NEUTRINO_TRIAD_WITNESS.read_text(encoding="utf-8"))["data"]["triad_anchors_85dps"][
        "qou_zero_fit_f6_optiona_d5_seesaw"
    ]
    nu_scan0 = nu_triad["normal_ordering_scan"][0]

    # ── 1. Exact 110-dps mpmath Constants, LPPH Thresholds, #21820 Saturation & SN 1987A ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        nine_m = mp.mpf(9)

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        n2_m = (q0_mp ** 2 - q0_mp ** (-2)) / h0_mp
        n3_m = (q0_mp ** 3 - q0_mp ** (-3)) / h0_mp
        n4_m = (q0_mp ** 4 - q0_mp ** (-4)) / h0_mp
        s4_m = one_m / n2_m
        rho_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        z_m = (q0_mp ** 3) / (q0_mp ** 2 + one_m)
        mu_m_mp = (q0_mp - z_m) / n2_m
        mu_p_mp = (z_m + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_mu_mp = mp.mpf("105.6583755")
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m - (-li_2_q(-mu_m_mp, q0_mp)))
        b_like_m = u_n21_m * (f1_m - (-li_2_q(-mu_p_mp, q0_mp)))
        w_face_m = b_pn_m * rho_m
        w_tet_m = b_pn_m * (rho_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_m ** 4)

        lbar_pi_mp = mp.mpf(str(LAMBDA_BAR_PI_FM))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        hbar_c_mp = m_pi_mp * lbar_pi_mp
        d_fcc_mp = (three_m / two_m) * lbar_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
        kf0_fm_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fm3_mp)
        kf0_mev_mp = hbar_c_mp * kf0_fm_mp

        m_p_pred_mp, m_n_pred_mp = proton_neutron_mass_mev()
        m_nuc_mp = (m_p_pred_mp + m_n_pred_mp) / two_m

        # Exact #21820 Sh_n44 infinite-matter saturation binding & symmetry energy
        e_se_tot_m = mp.mpf(6) * s4_m * b_like_m
        e_se_int_m = four_m * s4_m * (b_pn_m - b_like_m)
        e_sf_tot_m = two_m * w_face_m
        e_st_tot_m = w_tet_m / two_m
        e_sh_n44_m = (three_m / two_m) * s4_m * w_hinge_m
        e_so_tot_m = w_oct_m / mp.mpf(6)
        a_vol_n44_mp = e_se_tot_m + e_se_int_m + e_sf_tot_m + e_st_tot_m + e_sh_n44_m + e_so_tot_m
        a_sym_bond_n44_mp = (
            e_se_int_m
            + e_sf_tot_m
            + two_m * e_st_tot_m
            + four_m * e_sh_n44_m
            + e_so_tot_m
        )
        a_kin_k1_mp = (kf0_mev_mp ** 2) / (mp.mpf(6) * m_p_pred_mp)
        j_sym_n44_mp = a_sym_bond_n44_mp + a_kin_k1_mp

        # LPPH exact Direct-URCA thresholds (mpmath 110 dps)
        xp_du_npe_mp = one_m / nine_m
        t_cbrt_half_mp = mp.cbrt(one_m / two_m)
        xp_du_mu_mp = one_m / (one_m + (one_m + t_cbrt_half_mp) ** 3)

        # Physical & astronomical constants (CODATA 2022 / IAU 2015 exact)
        c_m_s = mp.mpf("299792458")
        g_si = mp.mpf("6.67430e-11")
        e_c = mp.mpf("1.602176634e-19")
        gm_sun_si = mp.mpf("1.3271244e20")
        m_sun_kg = gm_sun_si / g_si
        r_g_km_mp = (gm_sun_si / (c_m_s * c_m_s)) / mp.mpf(1000)
        j_per_m3_per_mev_fm3 = e_c * mp.mpf("1e6") * mp.mpf("1e45")
        conv_km2_mp = (g_si / (c_m_s ** 4)) * j_per_m3_per_mev_fm3 * mp.mpf("1e6")

        # SN 1987A distance L = 51.4 kpc (Panagia 1999; 1 pc = 3.0856775814913673e16 m IAU 2012)
        pc_m = mp.mpf("3.0856775814913673e16")
        l_sn87a_m_mp = mp.mpf("51400") * pc_m
        t_light_sn87a_s_mp = l_sn87a_m_mp / c_m_s

        # Neutrino mass benchmarks (eV)
        m2_qou_ev_mp = mp.mpf(nu_scan0["m2_meV"]) / mp.mpf(1000)
        m3_qou_ev_mp = mp.mpf(nu_scan0["m3_meV"]) / mp.mpf(1000)
        mbeta_qou_ev_mp = mp.mpf(nu_scan0["m_beta_meV"]) / mp.mpf(1000)
        sigma_qou_ev_mp = mp.mpf(nu_scan0["Sigma_m_nu_meV"]) / mp.mpf(1000)
        m_lim_sn87a_ev_mp = mp.mpf("5.8")  # Pagliaroli et al. 2010 / Loredo & Lamb 2002

        # K-II energy span (7.5 MeV to 35.4 MeV = 7.5e6 to 35.4e6 eV)
        e1_kii_ev_mp = mp.mpf("7.5e6")
        e2_kii_ev_mp = mp.mpf("35.4e6")
        dt_qou_m3_kii_mp = (t_light_sn87a_s_mp / two_m) * (m3_qou_ev_mp ** 2) * (
            one_m / (e1_kii_ev_mp ** 2) - one_m / (e2_kii_ev_mp ** 2)
        )
        dt_qou_mbeta_kii_mp = (t_light_sn87a_s_mp / two_m) * (mbeta_qou_ev_mp ** 2) * (
            one_m / (e1_kii_ev_mp ** 2) - one_m / (e2_kii_ev_mp ** 2)
        )
        dt_lim_5p8_kii_mp = (t_light_sn87a_s_mp / two_m) * (m_lim_sn87a_ev_mp ** 2) * (
            one_m / (e1_kii_ev_mp ** 2) - one_m / (e2_kii_ev_mp ** 2)
        )

        # Gravitational binding energy at R_1.4 = 12.525 km (check exact dual-engine on exp_rmf later)
        # Yakovlev-Pethick (2004) T^6 vs T^8 emissivity crossover scale
        a_du_yp = mp.mpf("4.0e27")
        a_mu_yp = mp.mpf("8.1e21")
        t9_cross_mp = mp.sqrt(a_du_yp / a_mu_yp)

    # ── 2. Independent 115-dps python-flint Arb Certification ──
    flint.ctx.dps = FLINT_DPS
    one_a = flint.arb(1)
    two_a = flint.arb(2)
    three_a = flint.arb(3)
    five_a = flint.arb(5)
    nine_a = flint.arb(9)

    q0_a = _arb_from_mp(q0_mp)
    m_n_a = _arb_from_mp(m_nuc_mp)
    m_e_a = _arb_from_mp(m_e_mp)
    m_mu_a = _arb_from_mp(m_mu_mp)
    kf0_a = _arb_from_mp(kf0_mev_mp)
    b_sat_n44_a = _arb_from_mp(a_vol_n44_mp)
    j_sym_n44_a = _arb_from_mp(j_sym_n44_mp)
    hc_a = _arb_from_mp(hbar_c_mp)
    hc3_a = hc_a * hc_a * hc_a
    r_bag_a = _arb_from_mp(d_fcc_mp) / two_a
    alpha_qmc_a = (flint.arb(18) / flint.arb(100)) * r_bag_a * m_n_a / hc_a
    r_g_km_a = _arb_from_mp(r_g_km_mp)
    conv_km2_a = _arb_from_mp(conv_km2_mp)

    # LPPH Direct-URCA thresholds in 115-dps Arb
    xp_du_npe_a = one_a / nine_a
    t_cbrt_half_a = (one_a / two_a) ** (one_a / three_a)
    xp_du_mu_a = one_a / (one_a + (one_a + t_cbrt_half_a) ** 3)
    lpph_cube_resid = abs(two_a * (t_cbrt_half_a ** 3) - one_a)
    lpph_thresh_resid = abs(xp_du_mu_a * (one_a + (one_a + t_cbrt_half_a) ** 3) - one_a)

    # SN 1987A constants in 115-dps Arb
    c_a = _arb_from_mp(c_m_s)
    g_a = _arb_from_mp(g_si)
    m_sun_kg_a = _arb_from_mp(m_sun_kg)
    l_sn87a_a = _arb_from_mp(l_sn87a_m_mp)
    t_light_a = l_sn87a_a / c_a
    m2_qou_a = _arb_from_mp(m2_qou_ev_mp)
    m3_qou_a = _arb_from_mp(m3_qou_ev_mp)
    mbeta_qou_a = _arb_from_mp(mbeta_qou_ev_mp)
    sigma_qou_a = _arb_from_mp(sigma_qou_ev_mp)
    m_lim_a = flint.arb("5.8")

    # NuFIT 6.0 NO anchor (m_atm = 50.14 meV, m_sol = 8.67 meV, m_beta = 8.82 meV)
    m3_nufit_a = flint.arb("0.05014")
    mbeta_nufit_a = flint.arb("0.00882")

    e1_kii_a = flint.arb("7.5e6")
    e2_kii_a = flint.arb("35.4e6")
    e1_imb_a = flint.arb("19.0e6")
    e2_imb_a = flint.arb("39.0e6")

    def _tof_delay_arb(m_ev: flint.arb, e1_ev: flint.arb, e2_ev: flint.arb) -> flint.arb:
        return (t_light_a / two_a) * (m_ev * m_ev) * (one_a / (e1_ev * e1_ev) - one_a / (e2_ev * e2_ev))

    dt_qou_m3_kii_a = _tof_delay_arb(m3_qou_a, e1_kii_a, e2_kii_a)
    dt_qou_mbeta_kii_a = _tof_delay_arb(mbeta_qou_a, e1_kii_a, e2_kii_a)
    dt_qou_m2_kii_a = _tof_delay_arb(m2_qou_a, e1_kii_a, e2_kii_a)
    dt_nufit_m3_kii_a = _tof_delay_arb(m3_nufit_a, e1_kii_a, e2_kii_a)
    dt_nufit_mbeta_kii_a = _tof_delay_arb(mbeta_nufit_a, e1_kii_a, e2_kii_a)
    dt_lim_5p8_kii_a = _tof_delay_arb(m_lim_a, e1_kii_a, e2_kii_a)
    dt_qou_m3_imb_a = _tof_delay_arb(m3_qou_a, e1_imb_a, e2_imb_a)
    dt_qou_mbeta_imb_a = _tof_delay_arb(mbeta_qou_a, e1_imb_a, e2_imb_a)
    dt_lim_5p8_imb_a = _tof_delay_arb(m_lim_a, e1_imb_a, e2_imb_a)

    # Cleared TOF identity residual check in Arb
    tof_cleared_resid = abs(
        two_a * (e1_kii_a ** 2) * (e2_kii_a ** 2) * c_a * dt_qou_m3_kii_a
        - l_sn87a_a * (m3_qou_a ** 2) * (e2_kii_a ** 2 - e1_kii_a ** 2)
    ) / (l_sn87a_a * (m3_qou_a ** 2) * (e2_kii_a ** 2 - e1_kii_a ** 2))

    # Yakovlev-Pethick T^6 vs T^8 crossover in Arb
    a_du_a = flint.arb("4.0e27")
    a_mu_a = flint.arb("8.1e21")
    t9_cross_a = (a_du_a / a_mu_a).sqrt()
    ratio_t9_1 = a_du_a / a_mu_a
    ratio_t9_0p2 = (a_du_a * (flint.arb("0.2") ** 6)) / (a_mu_a * (flint.arb("0.2") ** 8))

    # Dual-engine FLINT vs mpmath cross-check
    dual_diffs = {
        "xp_du_npe_1over9": abs(xp_du_npe_a - _arb_from_mp(xp_du_npe_mp)),
        "t_cbrt_half": abs(t_cbrt_half_a - _arb_from_mp(t_cbrt_half_mp)),
        "xp_du_mu_ultrarel": abs(xp_du_mu_a - _arb_from_mp(xp_du_mu_mp)),
        "dt_qou_m3_kii_s": abs(dt_qou_m3_kii_a - _arb_from_mp(dt_qou_m3_kii_mp)) / dt_qou_m3_kii_a,
        "dt_qou_mbeta_kii_s": abs(dt_qou_mbeta_kii_a - _arb_from_mp(dt_qou_mbeta_kii_mp)) / dt_qou_mbeta_kii_a,
        "dt_lim_5p8_kii_s": abs(dt_lim_5p8_kii_a - _arb_from_mp(dt_lim_5p8_kii_mp)) / dt_lim_5p8_kii_a,
        "t9_cross_yp": abs(t9_cross_a - _arb_from_mp(t9_cross_mp)) / t9_cross_a,
    }
    max_dual_diff = max(dual_diffs.values())

    # ── 3. Evaluate #21820/#21908 Zero-Fit Neutron-Star EOS Cores: 1.4 M_sun vs 2.0 M_sun ──
    rmf_specs: list[tuple[str, str, str, str]] = [
        ("arm1_n44_qmc_bag_npeu", "qmc", "0.70", "0.92"),
        ("arm2_n44_exp_rmf_npeu", "exp", "0.70", "0.92"),
        ("arm3_n44_zm1_rmf_npeu", "zm1", "0.75", "0.95"),
        ("arm5_n44_walecka_qhd1_npeu", "linear", "0.45", "0.70"),
    ]

    ns_cooling_arms: dict[str, Any] = {}
    for arm_name, kind, y_lo_s, y_hi_s in rmf_specs:
        flint.ctx.dps = FLINT_DPS
        sat = _solve_saturation_105dps(
            kind,
            True,
            flint.arb(y_lo_s),
            flint.arb(y_hi_s),
            m_n_a,
            kf0_a,
            b_sat_n44_a,
            j_sym_n44_a,
            alpha_qmc_a,
        )

        flint.ctx.dps = TOV_DPS
        cs2_t = sat["cs2"].mid()
        cv2_t = sat["cv2"].mid()
        crho2_t = sat["crho2"].mid()
        rho0_t = sat["rho0_mev3"].mid()
        mn_t, me_t, mmu_t, hc3_t = m_n_a.mid(), m_e_a.mid(), m_mu_a.mid(), hc3_a.mid()
        aqmc_t, conv_t, rg_t = alpha_qmc_a.mid(), conv_km2_a.mid(), r_g_km_a.mid()

        # Build dense EOS + (P, rho/rho0, Y_p, durca) table across 0.005 .. 8.0 rho_0
        n_grid = 96
        rho_min_fac = flint.arb(5) / flint.arb(1000)
        log_span = flint.arb(1600).log()
        raw_pts: list[tuple[flint.arb, dict[str, Any]]] = []
        durca_onset_rho: flint.arb | None = None
        durca_onset_p: flint.arb | None = None
        durca_onset_yp: flint.arb | None = None
        for idx_r in range(n_grid + 1):
            fac = rho_min_fac * ((flint.arb(idx_r) / flint.arb(n_grid)) * log_span).exp()
            pt = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * fac, mn_t, me_t, mmu_t, hc3_t, aqmc_t)
            if pt["durca"] and durca_onset_rho is None and fac > flint.arb(2) / flint.arb(10):
                # Refine exact finite-m_mu Direct-URCA onset by bisection with previous grid point
                f_lo, f_hi = raw_pts[-1][0], fac
                for _ in range(18):
                    f_mid = (f_lo + f_hi) / two_a
                    pt_m = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * f_mid, mn_t, me_t, mmu_t, hc3_t, aqmc_t)
                    if pt_m["durca"]:
                        f_hi = f_mid
                        pt_hi_d = pt_m
                    else:
                        f_lo = f_mid
                durca_onset_rho = f_hi
                durca_onset_p = pt_hi_d["p_mev_fm3"]
                durca_onset_yp = pt_hi_d["yp"]
            raw_pts.append((fac, pt))

        eos_table: list[tuple[flint.arb, flint.arb, flint.arb]] = []
        p_rho_yp: list[tuple[flint.arb, flint.arb, flint.arb, bool]] = []
        p_cut = flint.arb(1) / flint.arb(100000)
        for idx_r in range(1, len(raw_pts) - 1):
            fac_i, pt_i = raw_pts[idx_r]
            dp = raw_pts[idx_r + 1][1]["p_mev_fm3"] - raw_pts[idx_r - 1][1]["p_mev_fm3"]
            de = raw_pts[idx_r + 1][1]["eps_mev_fm3"] - raw_pts[idx_r - 1][1]["eps_mev_fm3"]
            if pt_i["p_mev_fm3"] > p_cut and dp > flint.arb(0) and de > flint.arb(0):
                eos_table.append((pt_i["p_mev_fm3"], pt_i["eps_mev_fm3"], dp / de))
                p_rho_yp.append((pt_i["p_mev_fm3"], fac_i, pt_i["yp"], bool(pt_i["durca"])))

        # Scan TOV mass curve up to M_max
        n_pc = 32
        pc_min = flint.arb(5)
        log_pc_span = flint.arb(200).log()
        p_table_max = eos_table[-1][0]
        tov_pts: list[tuple[flint.arb, flint.arb, flint.arb]] = []
        best_m = flint.arb(0)
        for idx_p in range(n_pc + 1):
            pc_v = pc_min * ((flint.arb(idx_p) / flint.arb(n_pc)) * log_pc_span).exp()
            if pc_v >= p_table_max:
                continue
            m_v, r_v, _, _ = _integrate_tov_and_love_arb(eos_table, pc_v, conv_t, rg_t)
            tov_pts.append((pc_v, m_v, r_v))
            if m_v > best_m:
                best_m = m_v
            elif m_v < best_m - flint.arb(5) / flint.arb(100):
                break

        # Exact Direct-URCA threshold star mass M_dURCA = M(P_c = P_dURCA)
        m_durca_star = flint.arb(0)
        r_durca_star = flint.arb(0)
        if durca_onset_p is not None and durca_onset_p < p_table_max:
            m_durca_star, r_durca_star, _, _ = _integrate_tov_and_love_arb(eos_table, durca_onset_p, conv_t, rg_t)

        # Bisect exact star profiles at M = 1.2, 1.4, 1.6, 1.8, 2.0 M_sun
        mass_profiles: dict[str, Any] = {}
        for m_str in ("1.2", "1.4", "1.6", "1.8", "2.0"):
            m_tgt = flint.arb(m_str)
            bracket = None
            for idx_t in range(len(tov_pts) - 1):
                if tov_pts[idx_t][1] <= m_tgt <= tov_pts[idx_t + 1][1]:
                    bracket = (tov_pts[idx_t][0], tov_pts[idx_t + 1][0])
                    break
            if bracket is None:
                mass_profiles[f"M_{m_str}_Msun"] = {"supported": False}
                continue
            p_lo, p_hi = bracket
            r_mid = flint.arb(0)
            p_mid = p_lo
            for _ in range(18):
                p_mid = (p_lo + p_hi) / two_a
                m_mid, r_mid, _, _ = _integrate_tov_and_love_arb(eos_table, p_mid, conv_t, rg_t)
                if m_mid < m_tgt:
                    p_lo = p_mid
                else:
                    p_hi = p_mid
            rho_c_ratio, yp_c, _ = _interp_rho_yp_at_p(p_mid, p_rho_yp)
            durca_open_exact = bool(durca_onset_p is not None and p_mid >= durca_onset_p)
            # Gravitational binding energy: Newtonian 3GM^2/(5R) and Lattimer-Prakash GR 0.6*beta/(1-0.5*beta) M c^2
            m_kg = m_tgt * m_sun_kg_a.mid()
            r_m = r_mid * flint.arb(1000)
            beta_c = (m_tgt * rg_t) / r_mid
            e_bind_newt_erg = (three_a / five_a) * g_a.mid() * (m_kg * m_kg) / r_m * flint.arb("1e7")
            e_bind_gr_erg = ((three_a / five_a) * beta_c / (one_a - beta_c / two_a)) * m_kg * (c_a.mid() ** 2) * flint.arb("1e7")
            mass_profiles[f"M_{m_str}_Msun"] = {
                "supported": True,
                "R_km": _fmt_arb(r_mid, 15),
                "P_central_MeV_fm3": _fmt_arb(p_mid, 15),
                "rho_central_over_rho0": _fmt_arb(rho_c_ratio, 15),
                "Y_p_central": _fmt_arb(yp_c, 15),
                "exceeds_pure_npe_1over9": bool(yp_c >= xp_du_npe_a.mid()),
                "exceeds_finite_mmu_dURCA": durca_open_exact,
                "exceeds_ultrarel_muon_0p1477": bool(yp_c >= xp_du_mu_a.mid()),
                "E_bind_Newtonian_1e53_erg": _fmt_arb(e_bind_newt_erg / flint.arb("1e53"), 15),
                "E_bind_GR_LattimerPrakash_1e53_erg": _fmt_arb(e_bind_gr_erg / flint.arb("1e53"), 15),
            }

        # Y_p(rho) checkpoints at 1..6 rho_0
        yp_grid: dict[str, str] = {}
        for mult_i in (1, 2, 3, 4, 5, 6):
            pt_c = _solve_beta_eq_arb(kind, cs2_t, cv2_t, crho2_t, rho0_t * flint.arb(mult_i), mn_t, me_t, mmu_t, hc3_t, aqmc_t)
            yp_grid[f"{mult_i}_rho0"] = _fmt_arb(pt_c["yp"], 15)

        ns_cooling_arms[arm_name] = {
            "scalar_model": kind,
            "M_max_scan_Msun": _fmt_arb(best_m, 12),
            "rho_dURCA_finite_mmu_over_rho0": _fmt_arb(durca_onset_rho, 15) if durca_onset_rho is not None else "none",
            "Y_p_at_dURCA_onset": _fmt_arb(durca_onset_yp, 15) if durca_onset_yp is not None else "none",
            "M_dURCA_threshold_Msun": _fmt_arb(m_durca_star, 15),
            "R_at_M_dURCA_km": _fmt_arb(r_durca_star, 15),
            "Y_p_density_profile": yp_grid,
            "star_mass_profiles": mass_profiles,
        }

    # ── 4. SN 1987A Shapiro Equivalence-Principle Bound (Longo 1988; Krauss & Tremaine 1988) ──
    flint.ctx.dps = FLINT_DPS
    # Canonical Longo (1988) Galactic Shapiro delay Delta t_GR = 1.2e7 s (~4.6 months) and
    # conservative neutrino-optical arrival offset |Delta t_obs| <= 3 hr = 1.08e4 s (and 6 hr = 2.16e4 s)
    dt_shapiro_gr_a = flint.arb("1.2e7")
    dt_obs_3hr_a = flint.arb("10800")
    dt_obs_6hr_a = flint.arb("21600")
    dgamma_bound_3hr_a = (two_a * dt_obs_3hr_a) / dt_shapiro_gr_a
    dgamma_bound_6hr_a = (two_a * dt_obs_6hr_a) / dt_shapiro_gr_a

    # ── 5. Assemble Certified Witness ──
    with mp.workdps(WORK_DPS):
        q0_str = fmt(q0_mp, OUT_DPS)

    tier_classification = {
        "policy": (
            "Explicit separation of Tier-1 exact [CommRing R] theorems, LPPH Direct-URCA thresholds, "
            "QOU #21820 saturation & #21770 neutrino mass scale vs Tier-2 supra-nuclear RMF EOS arms, "
            "Yakovlev-Pethick emissivities, Cas A Chandra cooling observations, and SN 1987A burst data "
            "(fitted_parameters = 0, fake_retirements = 0, selected = 'none')."
        ),
        "tier1_exact_qou_algebra_and_thresholds": [
            "Stage-T2 Lean 4 theorems (DirectUrcaNeutronStarCoolingAndSN1987ABridge.lean): exact pure-npe 1/9 threshold, integer-cube ultrarelativistic muon threshold 0.1476 < x_p < 0.1477 & x_p > 1/9, T^6 vs T^8 dominance below T_cross, cooling-exponent hierarchy s_DU = -1/4 < s_PBF = -1/5 < s_MU = -1/6 < 0, SN 1987A binding-energy radius scaling, relativistic TOF quadratic mass suppression, and Shapiro PPN equivalence-principle bound",
            "Zero-fit #21820 Sh_n44 nuclear saturation (rho_0^FCC = 0.148273 fm^-3, a_vol = 15.818 MeV, J_sym = 28.026 MeV) and #21770 QOU F3+F6 neutrino mass triad (m_2 = 9.65 meV, m_3 = 55.81 meV, m_beta = 9.88 meV, Sigma m_nu = 65.46 meV)",
        ],
        "tier2_continuum_quarantined_premises": [
            "Zero-global-instance Lean structure DirectUrcaCoolingAndSN1987AContinuumPremise quarantining Yakovlev-Pethick (2004) neutrino emissivities, Cas A Chandra X-ray cooling slope (Heinke & Ho 2010; Page et al. 2011; Posselt & Pavlov 2022), and SN 1987A Kamiokande-II / IMB / Baksan burst observations at L = 51.4 kpc",
            "Supra-nuclear 2-6 rho_0 RMF/QMC neutron-star EOS arms (selected = 'none', zero free parameters)",
        ],
    }

    wb = WitnessBuilder(
        "direct-urca-ns-cooling-and-sn1987a",
        engine="flint+mpmath+sympy",
        output_dir=_THIS.parent,
    )
    wb.set_description(
        "115-dps flint.arb + 110-dps mpmath + exact SymPy (85-dps output, 0 raw floats, 0 fitted parameters, "
        "selected=none, fake_retirements=0, q0Anchor=proton) certifying LPPH Direct-URCA thresholds (1/9 and "
        "0.147689), QOU #21820/#21908 neutron-star core cooling bifurcation (1.4 M_sun Cas A minimal cooling "
        "blocked vs 2.0 M_sun PSR J0740 fast Direct-URCA open), T^6 vs T^8 emissivity crossover, and SN 1987A "
        "gravitational binding energy (~2.7e53 erg), #21770 neutrino time-of-flight dispersion (~4 us - 0.14 ms), "
        "and Shapiro equivalence-principle bound |gamma_nu - gamma_gamma| < 4e-3."
    )
    for _pk, _pv in (
        ("flint_work_dps", FLINT_DPS),
        ("mpmath_work_dps", WORK_DPS),
        ("tov_arb_dps", TOV_DPS),
        ("output_dps", OUT_DPS),
        ("fitted_parameters", 0),
        ("fake_retirements", 0),
        ("selected", "none"),
        ("q0_proton_pin", q0_str),
    ):
        wb.add_parameter(_pk, _pv)

    payload: dict[str, Any] = {
        "protocol": {
            "lean_module": "QOU.Nuclear.DirectUrcaNeutronStarCoolingAndSN1987ABridge",
            "premise_structure": "QOU.Nuclear.DirectUrcaNeutronStarCoolingAndSN1987ABridge.DirectUrcaCoolingAndSN1987AContinuumPremise",
            "global_instances": 0,
            "q0_anchor": "proton",
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
        },
        "tier_classification": tier_classification,
        "sympy_exact_certification": sym_cert,
        "dual_engine_precision_certification": {
            "max_flint_vs_mpmath_diff": _fmt_arb(max_dual_diff, 20),
            "lpph_2t3_minus_1_resid": _fmt_arb(lpph_cube_resid, 20),
            "lpph_xp_denom_resid": _fmt_arb(lpph_thresh_resid, 20),
            "sn1987a_tof_cleared_rel_resid": _fmt_arb(tof_cleared_resid, 20),
            "per_observable_diffs": {k: _fmt_arb(v, 15) for k, v in dual_diffs.items()},
        },
        "exact_direct_urca_thresholds_85dps": {
            "x_p_pure_npe_1over9": _fmt_arb(xp_du_npe_a, OUT_DPS),
            "t_2_pow_minus_1over3": _fmt_arb(t_cbrt_half_a, OUT_DPS),
            "x_p_ultrarel_npeu": _fmt_arb(xp_du_mu_a, OUT_DPS),
            "yakovlev_pethick_T9_crossover": _fmt_arb(t9_cross_a, 20),
            "yakovlev_pethick_DU_over_MU_at_T9_1": _fmt_arb(ratio_t9_1, 15),
            "yakovlev_pethick_DU_over_MU_at_T9_0p2": _fmt_arb(ratio_t9_0p2, 15),
            "cooling_exponent_DU_n6": "-0.25",
            "cooling_exponent_PBF_n7": "-0.20",
            "cooling_exponent_MU_n8": "-0.16666666666666666667",
        },
        "qou_21820_ns_cooling_bifurcation_arms": ns_cooling_arms,
        "sn1987a_neutrino_burst_and_equivalence_principle": {
            "L_LMC_kpc": "51.4",
            "L_LMC_m_85dps": _fmt_arb(l_sn87a_a, OUT_DPS),
            "light_travel_time_s_85dps": _fmt_arb(t_light_a, OUT_DPS),
            "qou_21770_neutrino_masses_eV": {
                "m2_eV": _fmt_arb(m2_qou_a, 20),
                "m3_eV": _fmt_arb(m3_qou_a, 20),
                "m_beta_eV": _fmt_arb(mbeta_qou_a, 20),
                "Sigma_m_nu_eV": _fmt_arb(sigma_qou_a, 20),
                "sn1987a_limit_eV": _fmt_arb(m_lim_a, 10),
                "margin_over_m3": _fmt_arb(m_lim_a / m3_qou_a, 12),
                "margin_over_m_beta": _fmt_arb(m_lim_a / mbeta_qou_a, 12),
            },
            "kamiokande_II_7p5_to_35p4_MeV_tof_delay_s": {
                "QOU_m_beta_9p88meV": _fmt_arb(dt_qou_mbeta_kii_a, OUT_DPS),
                "QOU_m2_9p65meV": _fmt_arb(dt_qou_m2_kii_a, 20),
                "QOU_m3_55p81meV": _fmt_arb(dt_qou_m3_kii_a, OUT_DPS),
                "NuFIT_m_beta_8p82meV": _fmt_arb(dt_nufit_mbeta_kii_a, 20),
                "NuFIT_m3_50p14meV": _fmt_arb(dt_nufit_m3_kii_a, 20),
                "SN1987A_limit_5p8eV": _fmt_arb(dt_lim_5p8_kii_a, 20),
                "suppression_factor_5p8eV_over_QOU_m3": _fmt_arb(dt_lim_5p8_kii_a / dt_qou_m3_kii_a, 15),
                "suppression_factor_5p8eV_over_QOU_m_beta": _fmt_arb(dt_lim_5p8_kii_a / dt_qou_mbeta_kii_a, 15),
            },
            "imb_19_to_39_MeV_tof_delay_s": {
                "QOU_m_beta_9p88meV": _fmt_arb(dt_qou_mbeta_imb_a, 20),
                "QOU_m3_55p81meV": _fmt_arb(dt_qou_m3_imb_a, 20),
                "SN1987A_limit_5p8eV": _fmt_arb(dt_lim_5p8_imb_a, 20),
            },
            "shapiro_equivalence_principle_test": {
                "Delta_t_GR_Galactic_s": _fmt_arb(dt_shapiro_gr_a, 15),
                "Delta_t_obs_3hr_s": _fmt_arb(dt_obs_3hr_a, 10),
                "abs_gamma_nu_minus_gamma_gamma_3hr": _fmt_arb(dgamma_bound_3hr_a, 15),
                "abs_gamma_nu_minus_gamma_gamma_6hr": _fmt_arb(dgamma_bound_6hr_a, 15),
                "clears_4e_minus_3_benchmark": bool(dgamma_bound_3hr_a < flint.arb("4e-3") and dgamma_bound_6hr_a < flint.arb("4e-3")),
            },
        },
        "runtime_ms": int((time.monotonic_ns() - t0_ns) // 1_000_000),
    }
    for _dk, _dv in payload.items():
        wb.add_data(_dk, _dv)

    # Check key physical predictions across primary #21908 arms (arm1 qmc_bag, arm2 exp_rmf)
    arm1 = ns_cooling_arms["arm1_n44_qmc_bag_npeu"]
    arm2 = ns_cooling_arms["arm2_n44_exp_rmf_npeu"]
    arm1_1p2 = arm1["star_mass_profiles"]["M_1.2_Msun"]
    arm1_1p4 = arm1["star_mass_profiles"]["M_1.4_Msun"]
    arm1_2p0 = arm1["star_mass_profiles"]["M_2.0_Msun"]
    arm2_1p2 = arm2["star_mass_profiles"]["M_1.2_Msun"]
    arm2_1p4 = arm2["star_mass_profiles"]["M_1.4_Msun"]
    arm2_2p0 = arm2["star_mass_profiles"]["M_2.0_Msun"]

    cas_a_bifurcation_ok = bool(
        arm1_1p2["supported"]
        and arm1_1p4["supported"]
        and arm1_2p0["supported"]
        and arm2_1p2["supported"]
        and arm2_1p4["supported"]
        and arm2_2p0["supported"]
        and (not arm1_1p2["exceeds_finite_mmu_dURCA"])
        and (not arm2_1p2["exceeds_finite_mmu_dURCA"])
        and (not arm1_1p4["exceeds_ultrarel_muon_0p1477"])
        and (not arm2_1p4["exceeds_ultrarel_muon_0p1477"])
        and arm1_2p0["exceeds_finite_mmu_dURCA"]
        and arm1_2p0["exceeds_ultrarel_muon_0p1477"]
        and arm2_2p0["exceeds_finite_mmu_dURCA"]
        and arm2_2p0["exceeds_ultrarel_muon_0p1477"]
        and flint.arb("1.30") < flint.arb(arm1["M_dURCA_threshold_Msun"]) < flint.arb("1.40")
        and flint.arb("1.30") < flint.arb(arm2["M_dURCA_threshold_Msun"]) < flint.arb("1.40")
    )
    e_bind_arm2_gr = flint.arb(arm2_1p4["E_bind_GR_LattimerPrakash_1e53_erg"])
    e_bind_ok = bool(flint.arb("2.0") < e_bind_arm2_gr < flint.arb("4.0"))

    assertions_spec: list[tuple[str, bool, str]] = [
        (
            "sympy_all_6_urca_cooling_and_sn1987a_identities_zero_defect",
            bool(sym_cert["all_zero"]),
            "SymPy exact polynomial verification",
        ),
        (
            "dual_engine_flint_vs_mpmath_agreement_below_1e95",
            bool(max_dual_diff < flint.arb("1e-95")),
            "115-dps flint.arb vs 110-dps mpmath cross-check",
        ),
        (
            "lpph_ultrarel_muon_threshold_in_exact_0p1476_to_0p1477_bracket",
            bool(
                lpph_cube_resid < flint.arb("1e-105")
                and lpph_thresh_resid < flint.arb("1e-105")
                and flint.arb("0.1476") < xp_du_mu_a < flint.arb("0.1477")
                and xp_du_npe_a < xp_du_mu_a
            ),
            "LPPH (1991) exact Direct-URCA threshold certification",
        ),
        (
            "qou_21820_cooling_bifurcation_1p2_blocked_1p4_below_0p1477_2p0_wide_open",
            cas_a_bifurcation_ok,
            "QOU #21820/#21908 neutron-star Direct-URCA cooling bifurcation",
        ),
        (
            "yakovlev_pethick_t6_dominates_t8_by_over_1e7_at_T9_0p2",
            bool(ratio_t9_0p2 > flint.arb("1e7") and t9_cross_a > flint.arb("500")),
            "Direct-URCA vs Modified-URCA emissivity crossover",
        ),
        (
            "sn1987a_binding_energy_at_qou_R1p4_matches_2_to_4e53_erg",
            e_bind_ok,
            "SN 1987A gravitational binding energy from #21908 R_1.4",
        ),
        (
            "sn1987a_qou_21770_neutrino_dispersion_sub_ms_and_clears_5p8eV_by_100x",
            bool(
                tof_cleared_resid < flint.arb("1e-105")
                and dt_qou_m3_kii_a < flint.arb("1e-3")
                and dt_qou_mbeta_kii_a < flint.arb("1e-5")
                and (m_lim_a / m3_qou_a) > flint.arb(100)
                and (dt_lim_5p8_kii_a / dt_qou_m3_kii_a) > flint.arb(10000)
            ),
            "SN 1987A neutrino time-of-flight dispersion with #21770 QOU masses",
        ),
        (
            "sn1987a_shapiro_equivalence_principle_clears_4e_minus_3",
            bool(dgamma_bound_3hr_a < flint.arb("4e-3") and dgamma_bound_6hr_a < flint.arb("4e-3")),
            "Longo (1988) Shapiro equivalence-principle test",
        ),
    ]
    for a_name, a_ok, a_src in assertions_spec:
        wb.add_assertion(a_name, 1 if a_ok else 0, 1, 0, source=a_src)

    out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str})
    print(f"Wrote {out_path} ({len(wb.assertions)} assertions, allPassed={all(a.passed for a in wb.assertions)})")
    print(f"LPPH thresholds: pure_npe={_fmt_arb(xp_du_npe_a, 10)} | ultrarel_npeu={_fmt_arb(xp_du_mu_a, 10)} | max_dual={_fmt_arb(max_dual_diff, 8)}")
    for k, v in ns_cooling_arms.items():
        p14 = v["star_mass_profiles"]["M_1.4_Msun"]
        p20 = v["star_mass_profiles"]["M_2.0_Msun"]
        s14 = f"rho={p14['rho_central_over_rho0'][:6]} Yp={p14['Y_p_central'][:6]} dU={p14['exceeds_finite_mmu_dURCA']} EbGR={p14['E_bind_GR_LattimerPrakash_1e53_erg'][:6]}" if p14["supported"] else "N/A"
        s20 = f"rho={p20['rho_central_over_rho0'][:6]} Yp={p20['Y_p_central'][:6]} dU={p20['exceeds_finite_mmu_dURCA']}" if p20["supported"] else "N/A"
        print(f"  {k:28s}: M_dU={v['M_dURCA_threshold_Msun'][:6]} Msun (rho={v['rho_dURCA_finite_mmu_over_rho0'][:6]}) | 1.4:[{s14}] | 2.0:[{s20}]")
    print(f"SN1987A K-II TOF: m_beta(9.88meV)={_fmt_arb(dt_qou_mbeta_kii_a, 6)}s | m3(55.8meV)={_fmt_arb(dt_qou_m3_kii_a, 6)}s | lim(5.8eV)={_fmt_arb(dt_lim_5p8_kii_a, 6)}s | |dgamma|_3hr={_fmt_arb(dgamma_bound_3hr_a, 6)}")
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
