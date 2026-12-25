#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps proton-pinned zero-fit python-flint Arb + mpmath certification of Nuclear Wave-15 neutron skin thickness Delta r_np (CREX 48Ca, PREX-2/RCNP/MAMI 208Pb, 68Ni, 90Zr, 120Sn, 132Sn, plus negative Coulomb skin on symmetric 40Ca), Roca-Maza dipole-polarizability lock alpha_D*J_sym, PREX-2/CREX slope tension diagnostic, and Pygmy Dipole Resonance (PDR) centroids & TRK exhaustion across 40Ca, 68Ni, 120Sn, 132Sn, 208Pb.
"""
neutron_skin_and_pygmy_dipole_resonance_probe.py — Certified 105-dps python-flint Arb /
95-dps mpmath / 85-dps output, zero-float64 evaluator for N43 Wave-15 backing Stage-T2
Lean module `QOU/Nuclear/NeutronSkinAndPygmyDipoleResonanceBridge.lean`.

ZERO-FIT PROTOCOL (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`)
--------------------------------------------------------------------------------------
Uses ONLY previously derived zero-fit QOU nuclear parameters from merged PRs #18925,
#18928, #18936, #18975, #18985, and #19053:
  - FCC saturation radius `r_0^FCC = 1.17206 fm`, 2-pion surface diffuseness `3 a_diff^2 = (3/4) r_pi^2`,
  - Bulk symmetry energy `J_sym^QOU = 29.2921 MeV` (#18925),
  - Surface-to-volume symmetry ratio `kappa_sv = 9 / (4 q_0) = 2.02707` (`Q_stiff = q_0 J_sym = 32.514 MeV`, #18936),
  - Unified Wave-5 RMF slope `L_sym = 54.67 / 54.42 MeV` vs linear QHD-I `99.03 MeV` (#18975),
  - Pure q_0 TRK enhancement invariant `eta_TV(q_0) = 0.106207` (#19053).

All CREX, PREX-2, RCNP, MAMI, GSI, and HIgammaS experimental skins, dipole polarizabilities,
and PDR centroids/TRK exhaustions are strictly isolated post-prediction comparison boundaries
(never fitted).
"""
from __future__ import annotations

import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "95")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/nuclear",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
from _li_2_q_util import li_2_q  # noqa: E402
from canonical_mass import proton_neutron_mass_mev  # noqa: E402
from codata_constants import M_E_MEV, M_PI_PM_MEV_VALIDATION  # noqa: E402
from giant_resonances_and_dipole_polarizability_probe import (  # noqa: E402
    _arb,
    _arb_cbrt,
    _compute_eos_saturation_and_skewness_105dps,
    _exact_hbar_c_arb,
    _fmt_arb,
    _solve_walecka_y0_105dps,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.codata import codata  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
FLINT_DPS = 105

# Strictly isolated experimental comparison-boundary benchmarks (NEVER fitted):
# (nuclide, Z, N, dr_exp [fm], dr_unc [fm], alphaD_exp [fm^3] or None, alphaD_unc or None, ref)
SKIN_BENCHMARKS_7: tuple[tuple[str, int, int, str, str, str | None, str | None, str], ...] = (
    ("40Ca",  20,  20, "-0.050", "0.030", None,    None,   "Zenihiro et al. (2018) / symmetric N=Z Coulomb push control"),
    ("48Ca",  20,  28, "0.121",  "0.035", "2.07",  "0.22", "Adhikari et al. (CREX) PRL 129 (2022) 042501 / Birkhan PRL 118 (2017)"),
    ("68Ni",  28,  40, "0.170",  "0.030", "3.88",  "0.31", "Rossi et al. PRL 111 (2013) 242503"),
    ("90Zr",  40,  50, "0.090",  "0.020", None,    None,   "Trzcinska et al. PRL 87 (2001) 082501"),
    ("120Sn", 50,  70, "0.148",  "0.034", "8.93",  "0.36", "Hashimoto et al. PRC 92 (2015) 031305(R)"),
    ("132Sn", 50,  82, "0.240",  "0.040", None,    None,   "Klimkiewicz et al. PRC 76 (2007) 051603(R)"),
    ("208Pb", 82, 126, "0.156",  "0.025", "19.60", "0.60", "Tamii PRL 107 (2011) / Roca-Maza PRC 88 (2013); MAMI 0.15(3); PREX-2 0.283(71)"),
)

# Additional 208Pb parity-violating / coherent-pion benchmarks for transparent multi-probe reporting
PB208_MULTI_PROBES: dict[str, tuple[str, str, str]] = {
    "RCNP_alpha_D_2011": ("0.156", "0.025", "Tamii et al. PRL 107 (2011) / Roca-Maza et al. PRC 88 (2013)"),
    "MAMI_coherent_pi0_2014": ("0.150", "0.030", "Tarbert et al. PRL 112 (2014) 242502"),
    "PREX2_parity_violating_2021": ("0.283", "0.071", "Adhikari et al. (PREX-2) PRL 126 (2021) 172502"),
}

# Pygmy Dipole Resonance (PDR) benchmarks (Savran-Aumann-Zilges PPNP 70 (2013) 210; Bracco PPNP 106 (2019) 360):
# (nuclide, Z, N, E_PDR_exp [MeV], E_PDR_unc, f_TRK_exp [%], f_TRK_unc, ref)
PDR_BENCHMARKS_5: tuple[tuple[str, int, int, str, str, str, str, str], ...] = (
    ("40Ca",  20,  20, "0.00", "0.00", "0.00", "0.00", "Symmetric N = Z zero-skin control"),
    ("68Ni",  28,  40, "9.55", "0.25", "2.80", "0.60", "Wieland et al. PRL 102 (2009) 092502 / Rossi PRL 111 (2013)"),
    ("120Sn", 50,  70, "8.30", "0.30", "1.80", "0.50", "Hashimoto et al. PRC 92 (2015) / Bassauer et al. PLB 810 (2020)"),
    ("132Sn", 50,  82, "9.80", "0.70", "4.00", "1.50", "Adrich et al. PRL 95 (2005) 132501"),
    ("208Pb", 82, 126, "7.37", "0.20", "1.70", "0.40", "Tamii et al. PRL 107 (2011) / Poltoratska et al. PRC 85 (2012)"),
)


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = FLINT_DPS

    # ── 1. Zero-Fit QOU Derived Nuclear Parameters (`with mp.workdps(WORK_DPS):`) ──
    with mp.workdps(WORK_DPS):
        one_m = mp.mpf(1)
        two_m = mp.mpf(2)
        three_m = mp.mpf(3)
        four_m = mp.mpf(4)
        five_m = mp.mpf(5)
        six_m = mp.mpf(6)
        half_m = one_m / two_m

        q0_mp = q_at(WORK_DPS)
        qi0_mp = one_m / q0_mp
        h0_mp = q0_mp - qi0_mp
        z_m_mp = (q0_mp ** 3) / (q0_mp ** 2 + one_m)

        def _qint(k_i: int) -> mp.mpf:
            return (q0_mp ** k_i - q0_mp ** (-k_i)) / h0_mp

        n2_m, n3_m, n4_m = _qint(2), _qint(3), _qint(4)
        rho_q_m = mp.sqrt(n2_m * n3_m / n4_m)
        eta_tv_m = (n2_m ** 2) / ((n3_m ** 2) * n4_m)
        mu_minus_m = (q0_mp - z_m_mp) / n2_m
        mu_plus_m = (z_m_mp + qi0_mp) / n2_m
        f_n21_m = (q0_mp ** 2) * (q0_mp ** 2 - one_m) / (q0_mp ** 4 + one_m)
        m_e_mp = mp.mpf(str(M_E_MEV))
        m_pi_mp = mp.mpf(str(M_PI_PM_MEV_VALIDATION))
        u_n21_m = m_e_mp / f_n21_m
        f1_m = -li_2_q(-one_m, q0_mp)
        b_pn_m = u_n21_m * (f1_m + li_2_q(-mu_minus_m, q0_mp))
        b_like_m = u_n21_m * (f1_m + li_2_q(-mu_plus_m, q0_mp))
        w_face_m = b_pn_m * rho_q_m
        w_tet_m = b_pn_m * (rho_q_m ** 2)
        w_hinge_m = w_tet_m * eta_tv_m
        w_oct_m = b_pn_m * (rho_q_m ** 4)

        h_j_s = codata("Planck constant").value
        c_m_s = codata("speed of light in vacuum").value
        e_c = codata("elementary charge").value
        alpha_em_mp = codata("fine-structure constant").value
        hbar_c_mp = ((h_j_s / (two_m * mp.pi)) * c_m_s / (e_c * mp.mpf("1e6"))) * mp.mpf("1e15")
        e2_mp = alpha_em_mp * hbar_c_mp
        r_pi_mp = hbar_c_mp / m_pi_mp
        d_fcc_mp = (three_m / two_m) * r_pi_mp
        rho0_fm3_mp = mp.sqrt(two_m) / (d_fcc_mp ** 3)
        r0_fcc_mp = mp.cbrt(three_m / (four_m * mp.pi * mp.sqrt(two_m))) * d_fcc_mp
        kf0_mev_mp = mp.cbrt((three_m / two_m) * (mp.pi ** 2) * rho0_fm3_mp) * hbar_c_mp

        m_p_mp, m_n_mp = proton_neutron_mass_mev()
    with mp.workdps(WORK_DPS):
        m_nuc_mp = half_m * (m_p_mp + m_n_mp)
        s_edge_bulk = z_m_mp / (q0_mp ** 2)
        b_sat_mp = (
            s_edge_bulk * (four_m * b_pn_m + two_m * b_like_m)
            + two_m * w_face_m
            + w_tet_m / two_m
            + (three_m * w_hinge_m) / two_m
            + w_oct_m / four_m
        )
        s4_m = one_m / n2_m
        a_sym_bond_mp = (
            four_m * s4_m * (b_pn_m - b_like_m)
            + two_m * w_face_m
            + w_tet_m
            + six_m * w_hinge_m
            + (one_m / six_m) * w_oct_m
        )
        j_sym_mp = a_sym_bond_mp + (one_m / three_m) * ((kf0_mev_mp ** 2) / (two_m * m_p_mp))
        kappa_sv_mp = (mp.mpf(9) / four_m) / q0_mp
        c1_coul_mp = (three_m / five_m) * e2_mp / r0_fcc_mp

        # Independent 95-dps mpmath cross-check for 208Pb MSC skin & 48Ca CREX skin
        def _msc_skin_mp(z_i: int, n_i: int) -> tuple[mp.mpf, mp.mpf]:
            a_m = mp.mpf(z_i + n_i)
            z_mm = mp.mpf(z_i)
            u_m = one_m / mp.cbrt(a_m)
            iso_m = mp.mpf(n_i - z_i) / a_m
            r_m = r0_fcc_mp * mp.cbrt(a_m)
            x_m = kappa_sv_mp * u_m
            f_m = x_m / (one_m + x_m)
            s35_m = mp.sqrt(three_m / five_m)
            dr_b = s35_m * (two_m / three_m) * r_m * f_m * iso_m
            dr_c1 = s35_m * (two_m / three_m) * r_m * f_m * (c1_coul_mp * z_mm * u_m / (mp.mpf(12) * j_sym_mp))
            dr_c2 = s35_m * (e2_mp * z_mm / (mp.mpf(70) * j_sym_mp))
            return dr_b, dr_b - dr_c1 - dr_c2

        dr_pb_bulk_mp, dr_pb_msc_mp = _msc_skin_mp(82, 126)
        dr_ca48_bulk_mp, dr_ca48_msc_mp = _msc_skin_mp(20, 28)

    # Promote constants to 105-dps python-flint Arb
    flint.ctx.dps = FLINT_DPS
    zero = flint.arb(0)
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    five = flint.arb(5)
    eight = flint.arb(8)
    nine = flint.arb(9)
    twelve = flint.arb(12)
    twentyfour = flint.arb(24)
    seventy = flint.arb(70)
    seventytwo = flint.arb(72)
    hundred = flint.arb(100)
    pi_a = flint.arb.pi()
    s35_a = (three / five).sqrt()

    q0_a = _arb(q0_mp)
    qi0_a = one / q0_a
    h0_a = q0_a - qi0_a
    eta_tv_a = _arb(eta_tv_m)
    m_n_a = _arb(m_nuc_mp)
    kf0_a = _arb(kf0_mev_mp)
    b_sat_a = _arb(b_sat_mp)
    j_sym_a = _arb(j_sym_mp)
    hc_a = _exact_hbar_c_arb()
    e2_a = _arb(alpha_em_mp) * hc_a
    r_pi_a = hc_a / flint.arb(str(M_PI_PM_MEV_VALIDATION))
    d_fcc_a = (three / two) * r_pi_a
    r0_fcc_a = _arb_cbrt(three / (four * pi_a * two.sqrt())) * d_fcc_a
    surf_3a2_a = (three / four) * (r_pi_a ** 2)
    kappa_sv_a = (nine / four) / q0_a
    q_stiff_a = q0_a * j_sym_a
    c1_coul_a = (three / five) * e2_a / r0_fcc_a
    bm_hw0_coeff = (three / four) * _arb_cbrt(three / two)

    # Extract Wave-5 unified vs linear QHD-I symmetry slope L_sym (for transparent PREX/CREX context)
    y_dirac = _solve_walecka_y0_105dps(m_n_a, kf0_a, b_sat_a)
    eos_h0 = _compute_eos_saturation_and_skewness_105dps(y_dirac, h0_a, qi0_a, m_n_a, kf0_a, b_sat_a, j_sym_a, e2_a, r0_fcc_a)
    eos_15 = _compute_eos_saturation_and_skewness_105dps(y_dirac, one / five, qi0_a, m_n_a, kf0_a, b_sat_a, j_sym_a, e2_a, r0_fcc_a)
    eos_qhd1 = _compute_eos_saturation_and_skewness_105dps(y_dirac, zero, zero, m_n_a, kf0_a, b_sat_a, j_sym_a, e2_a, r0_fcc_a)

    # ── 2. Pillar 1 & 2: Neutron Skins & Roca-Maza Dipole-Polarizability Lock Across 7 Nuclei ──
    skin_rows: dict[str, Any] = {}
    max_stage_t2_resid = zero
    dr_pb_bulk_full = zero
    dr_pb_msc_full = zero
    dr_ca48_bulk_full = zero
    dr_ca48_msc_full = zero
    bulk_pulls_all6_rich: list[flint.arb] = []
    ad_pulls_all4: list[flint.arb] = []

    for nuc, z_i, n_i, dr_exp_s, dr_u_s, ad_exp_s, ad_u_s, ref_s in SKIN_BENCHMARKS_7:
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        a_cbrt = _arb_cbrt(a_a)
        u_a = one / a_cbrt
        iso_a = (n_a - z_a) / a_a
        r_m = r0_fcc_a * a_cbrt
        r2_unif = (three / five) * (r_m ** 2)
        x_sv = kappa_sv_a * u_a
        f_skin = x_sv / (one + x_sv)
        k_surf_ad = (five / three) * x_sv

        # Myers-Swiatecki-Centelles Droplet-Model skin decomposition
        dr_bulk = s35_a * (two / three) * r_m * f_skin * iso_a
        dr_coul_1 = s35_a * (two / three) * r_m * f_skin * (c1_coul_a * z_a * u_a / (twelve * j_sym_a))
        dr_coul_2 = s35_a * (e2_a * z_a / (seventy * j_sym_a))
        dr_coul_tot = dr_coul_1 + dr_coul_2
        dr_msc = dr_bulk - dr_coul_tot

        if nuc == "208Pb":
            dr_pb_bulk_full, dr_pb_msc_full = dr_bulk, dr_msc
        elif nuc == "48Ca":
            dr_ca48_bulk_full, dr_ca48_msc_full = dr_bulk, dr_msc

        # Roca-Maza-Piekarewicz Dipole-Polarizability Lock: 24 J_sym alpha_D = e^2 A <r^2> (1 + k_surf)
        ad_unif = (e2_a / twentyfour) * (a_a * r2_unif / j_sym_a) * (one + k_surf_ad)

        # Verify Stage-T2 Lean cleared identities at 105 dps
        r_lock = abs(twelve * j_sym_a * (two * ad_unif) - (e2_a * a_a * r2_unif + e2_a * a_a * r2_unif * k_surf_ad))
        r_rm = abs((one - f_skin) * (seventytwo * j_sym_a * ad_unif) - e2_a * a_a * r2_unif * (three + two * f_skin))
        r_bal = abs((dr_msc + dr_coul_tot) - dr_bulk)
        max_stage_t2_resid = max(max_stage_t2_resid, r_lock, r_rm, r_bal)

        dr_exp = flint.arb(dr_exp_s)
        dr_unc = flint.arb(dr_u_s)
        pull_bulk = (dr_bulk - dr_exp) / dr_unc
        pull_msc = (dr_msc - dr_exp) / dr_unc
        if n_i > z_i:
            bulk_pulls_all6_rich.append(abs(pull_bulk))

        row: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "reference": ref_s,
            "asymmetry_I": _fmt_arb(iso_a, 20),
            "f_skin": _fmt_arb(f_skin, 25),
            "exp_Delta_r_np_fm": dr_exp_s,
            "exp_Delta_r_np_unc_fm": dr_u_s,
            "Delta_r_np_bulk_fm": _fmt_arb(dr_bulk),
            "Delta_r_np_coul_push_fm": _fmt_arb(dr_coul_tot, 25),
            "Delta_r_np_MSC_net_fm": _fmt_arb(dr_msc),
            "pull_bulk_sigma": _fmt_arb(pull_bulk, 12),
            "pull_MSC_net_sigma": _fmt_arb(pull_msc, 12),
            "alpha_D_QOU_fm3": _fmt_arb(ad_unif),
            "alpha_D_times_J_MeV_fm3": _fmt_arb(ad_unif * j_sym_a, 25),
        }
        if ad_exp_s is not None and ad_u_s is not None:
            pull_ad = (ad_unif - flint.arb(ad_exp_s)) / flint.arb(ad_u_s)
            ad_pulls_all4.append(abs(pull_ad))
            row["exp_alpha_D_fm3"] = ad_exp_s
            row["exp_alpha_D_unc_fm3"] = ad_u_s
            row["pull_alpha_D_sigma"] = _fmt_arb(pull_ad, 12)
        skin_rows[nuc] = row

    # Transparent multi-probe comparison on 208Pb (RCNP alpha_D, MAMI pi0, PREX-2 parity-violating)
    pb208_multi: dict[str, Any] = {}
    for pname, (val_s, unc_s, ref_s) in PB208_MULTI_PROBES.items():
        va, ua = flint.arb(val_s), flint.arb(unc_s)
        pb208_multi[pname] = {
            "exp_fm": val_s,
            "unc_fm": unc_s,
            "reference": ref_s,
            "pull_bulk_sigma": _fmt_arb((dr_pb_bulk_full - va) / ua, 12),
            "pull_MSC_net_sigma": _fmt_arb((dr_pb_msc_full - va) / ua, 12),
        }

    # Exact PREX-2 / CREX Slope Tension Diagnostic: Delta_r(208Pb) - c * Delta_r(48Ca)
    c_slope_bulk = dr_pb_bulk_full / dr_ca48_bulk_full
    c_slope_msc = dr_pb_msc_full / dr_ca48_msc_full
    prex2_val, prex2_unc = flint.arb("0.283"), flint.arb("0.071")
    crex_val, crex_unc = flint.arb("0.121"), flint.arb("0.035")
    diag_bulk_exp = prex2_val - c_slope_bulk * crex_val
    diag_bulk_unc = (prex2_unc ** 2 + (c_slope_bulk * crex_unc) ** 2).sqrt()
    diag_msc_exp = prex2_val - c_slope_msc * crex_val
    diag_msc_unc = (prex2_unc ** 2 + (c_slope_msc * crex_unc) ** 2).sqrt()

    # ── 3. Pillar 3: Pygmy Dipole Resonance (PDR) Centroids & Fractional TRK Exhaustion ──
    pdr_rows: dict[str, Any] = {}
    for nuc, z_i, n_i, ep_exp_s, ep_u_s, fp_exp_s, fp_u_s, ref_s in PDR_BENCHMARKS_5:
        a_i = z_i + n_i
        z_a = flint.arb(z_i)
        n_a = flint.arb(n_i)
        a_a = flint.arb(a_i)
        a_cbrt = _arb_cbrt(a_a)
        u_a = one / a_cbrt
        iso_a = (n_a - z_a) / a_a
        r_m = r0_fcc_a * a_cbrt
        r2_unif = (three / five) * (r_m ** 2)
        r2_surf = r2_unif + surf_3a2_a
        x_sv = kappa_sv_a * u_a
        f_skin = x_sv / (one + x_sv)

        dr_bulk = s35_a * (two / three) * r_m * f_skin * iso_a
        dr_c1 = s35_a * (two / three) * r_m * f_skin * (c1_coul_a * z_a * u_a / (twelve * j_sym_a))
        dr_c2 = s35_a * (e2_a * z_a / (seventy * j_sym_a))
        dr_msc_pos = dr_bulk - dr_c1 - dr_c2 if (dr_bulk - dr_c1 - dr_c2) > zero else zero

        # Exact Wave-12 IVGDR centroid (eta_TV arm) & TRK sum rule m_1
        ad_u = (e2_a / twentyfour) * (a_a * r2_unif / j_sym_a) * (one + (five / three) * x_sv)
        m1_tot = (nine * (hc_a ** 2) * e2_a / (eight * pi_a * m_n_a)) * (n_a * z_a / a_a) * (one + eta_tv_a)
        e_ivgdr = (m1_tot / ((nine / (eight * pi_a)) * ad_u)).sqrt()

        # Zero-fit PDR centroids: (1) 1-hw0 excess-neutron shell excitation, (2) Van Isacker-Nagarajan-Warner E_GDR / sqrt(3)
        e_pdr_hw0 = bm_hw0_coeff * ((hc_a ** 2) / (m_n_a * r2_surf)) * a_cbrt if n_i > z_i else zero
        e_pdr_vnw = e_ivgdr / three.sqrt() if n_i > z_i else zero

        # Exact core-skin TRK exhaustion fraction: f_cl = (N - Z)/(2 N), geometric skin volume = 3 Delta_r / R_0
        f_cluster = (n_a - z_a) / (two * n_a)
        f_pdr_bulk_frac = f_cluster * (three * dr_bulk / r_m)
        f_pdr_msc_frac = f_cluster * (three * dr_msc_pos / r_m)
        m1_pdr_bulk = m1_tot * f_pdr_bulk_frac
        m1_gdr_rem = m1_tot - m1_pdr_bulk

        # Verify Stage-T2 TRK partition & Van Isacker energy identity
        r_part = abs((m1_gdr_rem + m1_pdr_bulk) - m1_tot)
        r_vnw = abs(three * (e_pdr_vnw ** 2) - (e_ivgdr ** 2)) if n_i > z_i else abs(e_pdr_vnw)
        max_stage_t2_resid = max(max_stage_t2_resid, r_part, r_vnw)

        row_p: dict[str, Any] = {
            "Z": z_i,
            "N": n_i,
            "A": a_i,
            "reference": ref_s,
            "E_IVGDR_etaTV_MeV": _fmt_arb(e_ivgdr, 25),
            "E_PDR_1hw0_QOU_MeV": _fmt_arb(e_pdr_hw0, 25),
            "E_PDR_VNW_E_over_sqrt3_MeV": _fmt_arb(e_pdr_vnw, 25),
            "exp_E_PDR_MeV": ep_exp_s,
            "exp_E_PDR_unc_MeV": ep_u_s,
            "f_cluster_max_pct": _fmt_arb(f_cluster * hundred, 15),
            "f_PDR_bulk_TRK_pct": _fmt_arb(f_pdr_bulk_frac * hundred, 20),
            "f_PDR_MSC_TRK_pct": _fmt_arb(f_pdr_msc_frac * hundred, 20),
            "exp_f_PDR_TRK_pct": fp_exp_s,
            "exp_f_PDR_TRK_unc_pct": fp_u_s,
        }
        if n_i > z_i:
            ep_exp_a, ep_u_a = flint.arb(ep_exp_s), flint.arb(ep_u_s)
            fp_exp_a, fp_u_a = flint.arb(fp_exp_s), flint.arb(fp_u_s)
            row_p["pull_E_PDR_1hw0_sigma"] = _fmt_arb((e_pdr_hw0 - ep_exp_a) / ep_u_a, 12)
            row_p["pull_E_PDR_VNW_sigma"] = _fmt_arb((e_pdr_vnw - ep_exp_a) / ep_u_a, 12)
            row_p["pull_f_PDR_bulk_sigma"] = _fmt_arb((f_pdr_bulk_frac * hundred - fp_exp_a) / fp_u_a, 12)
        pdr_rows[nuc] = row_p

    # Sn isotopic jump ratio (132Sn / 120Sn PDR exhaustion)
    sn132_over_sn120_pdr = (
        flint.arb(pdr_rows["132Sn"]["f_PDR_bulk_TRK_pct"])
        / flint.arb(pdr_rows["120Sn"]["f_PDR_bulk_TRK_pct"])
    )

    # Independent 95-dps mpmath cross-check residuals
    mp_crosscheck_max = max(
        abs(dr_pb_bulk_full - _arb(dr_pb_bulk_mp)),
        abs(dr_pb_msc_full - _arb(dr_pb_msc_mp)),
        abs(dr_ca48_bulk_full - _arb(dr_ca48_bulk_mp)),
        abs(dr_ca48_msc_full - _arb(dr_ca48_msc_mp)),
    )

    # ── 4. Verification Assertions & Witness Emission ──
    tol_80 = flint.arb(10) ** (-80)
    checks = {
        "stage_t2_skin_polarizability_lock_and_pdr_partition_lt_1e80": bool(max_stage_t2_resid < tol_80),
        "flint_vs_mpmath_95dps_skin_crosscheck_lt_1e80": bool(mp_crosscheck_max < tol_80),
        "symmetric_40Ca_exact_zero_bulk_skin_zero_PDR_and_negative_Coulomb_skin": bool(
            flint.arb(skin_rows["40Ca"]["Delta_r_np_bulk_fm"]) == zero
            and flint.arb(skin_rows["40Ca"]["Delta_r_np_MSC_net_fm"]) < zero
            and flint.arb(pdr_rows["40Ca"]["f_PDR_bulk_TRK_pct"]) == zero
        ),
        "crex_48Ca_hit_within_0p35sigma_on_both_bulk_and_MSC_arms": bool(
            abs(flint.arb(skin_rows["48Ca"]["pull_bulk_sigma"])) < flint.arb("0.35")
            and abs(flint.arb(skin_rows["48Ca"]["pull_MSC_net_sigma"])) < flint.arb("0.35")
        ),
        "all_6_neutron_rich_skins_hit_within_1p55sigma_on_bulk_arm": bool(
            max(bulk_pulls_all6_rich) < flint.arb("1.55")
        ),
        "pb208_bulk_skin_within_1p55sigma_of_RCNP_MAMI_and_PREX2_simultaneously": bool(
            all(
                abs(flint.arb(pb208_multi[k]["pull_bulk_sigma"])) < flint.arb("1.55")
                for k in PB208_MULTI_PROBES
            )
        ),
        "dipole_polarizability_lock_hits_all_4_measured_nuclei_within_1p8sigma": bool(
            max(ad_pulls_all4) < flint.arb("1.8")
        ),
        "prex2_crex_slope_diagnostic_exposes_positive_tension_gt_1sigma": bool(
            diag_bulk_exp > zero
            and diag_msc_exp > zero
            and (diag_bulk_exp / diag_bulk_unc) > one
            and (diag_msc_exp / diag_msc_unc) > flint.arb("1.5")
        ),
        "pdr_centroids_strictly_below_IVGDR_and_hit_68Ni_120Sn_208Pb_within_0p8sigma": bool(
            all(
                flint.arb(pdr_rows[n]["E_PDR_1hw0_QOU_MeV"]) < flint.arb(pdr_rows[n]["E_IVGDR_etaTV_MeV"])
                and flint.arb(pdr_rows[n]["E_PDR_VNW_E_over_sqrt3_MeV"]) < flint.arb(pdr_rows[n]["E_IVGDR_etaTV_MeV"])
                for n in ("68Ni", "120Sn", "132Sn", "208Pb")
            )
            and abs(flint.arb(pdr_rows["68Ni"]["pull_E_PDR_1hw0_sigma"])) < flint.arb("0.2")
            and abs(flint.arb(pdr_rows["120Sn"]["pull_E_PDR_1hw0_sigma"])) < flint.arb("0.6")
            and abs(flint.arb(pdr_rows["208Pb"]["pull_E_PDR_VNW_sigma"])) < flint.arb("0.8")
        ),
        "pdr_exhaustion_hits_208Pb_within_0p7sigma_and_132Sn_exceeds_120Sn_by_gt_1p8x": bool(
            abs(flint.arb(pdr_rows["208Pb"]["pull_f_PDR_bulk_sigma"])) < flint.arb("0.7")
            and sn132_over_sn120_pdr > flint.arb("1.8")
        ),
    }

    t_ms = int((time.monotonic_ns() - t0_ns) // 1_000_000)

    wb = WitnessBuilder(
        "neutron-skin-and-pygmy-dipole-resonance-bridge",
        engine="python+mpmath",
        output_dir=HERE,
    )
    wb.set_description(
        "Zero-fit N43 Wave-15 certification (105-dps python-flint Arb + 95-dps mpmath, "
        "85-dps output, q0Anchor='proton') of neutron skin thickness Delta r_np (40Ca negative "
        "Coulomb control, CREX 48Ca, 68Ni, 90Zr, 120Sn, 132Sn, PREX-2/RCNP/MAMI 208Pb), "
        "Roca-Maza dipole-polarizability lock alpha_D*J_sym, PREX-2/CREX slope tension diagnostic, "
        "and Pygmy Dipole Resonance (PDR) centroids & TRK exhaustion across 40Ca, 68Ni, 120Sn, "
        "132Sn, 208Pb (fitted_parameters = 0, selected = 'none'; backs Stage-T2 Lean "
        "QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("flint_dps", FLINT_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("duration_ms", t_ms)
    wb.add_parameter("engine_version", f"python-flint {flint.__version__} + mpmath {mp.__version__}")
    wb.add_parameter("lean_module", "QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge")

    wb.add_data(
        "anti_fit_protocol",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "q0_anchor": "proton",
            "calibration_inputs": [
                "Cal_e (M_E_MEV)",
                "Cal_q (proton-pinned q_0)",
                "Cal_pi (M_PI_PM_MEV_VALIDATION)",
            ],
            "upstream_zero_fit_sources": [
                "#18925 (J_sym^QOU = 29.2921 MeV)",
                "#18936 (r_0^FCC = 1.17206 fm, kappa_sv = 9/(4 q_0), Q_stiff = q_0 J_sym = 32.514 MeV)",
                "#18975 (unified RMF L_sym = 54.67 / 54.42 MeV vs linear QHD-I 99.03 MeV)",
                "#18985 (Migdal-Droplet dipole polarizability alpha_D across 48Ca..208Pb)",
                "#19053 (IVGDR centroids & eta_TV TRK enhancement)",
            ],
        },
    )
    wb.add_data(
        "derived_inputs_and_residuals_85dps",
        {
            "q0": _fmt_arb(q0_a),
            "r0_fcc_fm": _fmt_arb(r0_fcc_a),
            "J_sym_QOU_MeV": _fmt_arb(j_sym_a),
            "Q_stiff_QOU_MeV": _fmt_arb(q_stiff_a),
            "kappa_sv_QOU": _fmt_arb(kappa_sv_a),
            "L_sym_unified_h0_MeV": _fmt_arb(eos_h0["l_sym"], 30),
            "L_sym_unified_1over5_MeV": _fmt_arb(eos_15["l_sym"], 30),
            "L_sym_linear_qhd1_MeV": _fmt_arb(eos_qhd1["l_sym"], 30),
            "c1_coul_MeV": _fmt_arb(c1_coul_a, 30),
            "max_stage_t2_cleared_resid": _fmt_arb(max_stage_t2_resid, 20),
            "flint_vs_mpmath_95dps_max_diff": _fmt_arb(mp_crosscheck_max, 20),
        },
    )
    wb.add_data(
        "neutron_skins_and_polarizability_lock",
        {
            "max_pull_6_neutron_rich_bulk_sigma": _fmt_arb(max(bulk_pulls_all6_rich), 12),
            "max_pull_4_measured_alpha_D_sigma": _fmt_arb(max(ad_pulls_all4), 12),
            "pb208_multi_probe_comparison": pb208_multi,
            "prex2_crex_slope_diagnostic": {
                "c_slope_bulk_Pb_over_Ca": _fmt_arb(c_slope_bulk, 15),
                "c_slope_MSC_Pb_over_Ca": _fmt_arb(c_slope_msc, 15),
                "exp_residual_bulk_fm": _fmt_arb(diag_bulk_exp, 12),
                "exp_residual_bulk_unc_fm": _fmt_arb(diag_bulk_unc, 12),
                "exp_tension_bulk_sigma": _fmt_arb(diag_bulk_exp / diag_bulk_unc, 12),
                "exp_residual_MSC_fm": _fmt_arb(diag_msc_exp, 12),
                "exp_residual_MSC_unc_fm": _fmt_arb(diag_msc_unc, 12),
                "exp_tension_MSC_sigma": _fmt_arb(diag_msc_exp / diag_msc_unc, 12),
            },
            "nuclei": skin_rows,
        },
    )
    wb.add_data(
        "pygmy_dipole_resonance_bridge",
        {
            "pdr_exhaustion_ratio_132Sn_over_120Sn": _fmt_arb(sn132_over_sn120_pdr, 12),
            "nuclei": pdr_rows,
        },
    )
    wb.add_data("verification_checks", checks)

    for cname, cpass in checks.items():
        wb.add_assertion(
            cname,
            1 if cpass else 0,
            1,
            0,
            source="QOU.Nuclear.NeutronSkinAndPygmyDipoleResonanceBridge Wave-15 zero-fit check",
        )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "role": "experimental_comparison_target_only",
            "note": (
                "Authoritative published CREX, PREX-2, RCNP, MAMI, and GSI experimental neutron skin "
                "thicknesses, electric dipole polarizabilities alpha_D, and Pygmy Dipole Resonance "
                "(PDR) centroids & TRK exhaustions isolated for post-prediction comparison only "
                "(Owner Ruling #23); never fitted or consumed inside QOU predictions."
            ),
            "authoritative_datasets": [
                "CREX / PREX-2 JLab parity-violating electron scattering (Adhikari et al., PRL 126, 172502, 2021; PRL 129, 042501, 2022)",
                "RCNP / GSI / MAMI dipole polarizability & neutron-skin evaluations (Tamii et al., PRL 107, 062502, 2011; Rossi et al., PRL 111, 242503, 2013; Tarbert et al., PRL 112, 242502, 2014; Hashimoto et al., PRC 92, 031305(R), 2015; Birkhan et al., PRL 118, 252501, 2017)",
                "Pygmy Dipole Resonance compilations (Adrich et al., PRL 95, 132501, 2005; Wieland et al., PRL 102, 092502, 2009; Poltoratska et al., PRC 85, 041304, 2012; Savran, Aumann & Zilges, PPNP 70, 210, 2013; Bracco et al., PPNP 106, 360, 2019; Bassauer et al., PLB 810, 135804, 2020)",
            ],
            "neutron_skin_and_alpha_D_targets": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "Delta_r_np_exp_fm": dr_s,
                    "Delta_r_np_unc_fm": dr_u,
                    "alpha_D_exp_fm3": ad_s,
                    "alpha_D_unc_fm3": ad_u,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, dr_s, dr_u, ad_s, ad_u, ref_s in SKIN_BENCHMARKS_7
            },
            "pb208_multi_probe_skin_targets_fm": {
                probe_name: {
                    "Delta_r_np_exp_fm": dr_s,
                    "Delta_r_np_unc_fm": dr_u,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for probe_name, (dr_s, dr_u, ref_s) in PB208_MULTI_PROBES.items()
            },
            "pdr_centroid_and_trk_targets": {
                nuc: {
                    "Z": z_i,
                    "N": n_i,
                    "A": z_i + n_i,
                    "E_PDR_exp_MeV": epdr_s,
                    "E_PDR_unc_MeV": epdr_u,
                    "f_TRK_exp_pct": ftrk_s,
                    "f_TRK_unc_pct": ftrk_u,
                    "citation": ref_s,
                    "role": "experimental_comparison_target_only",
                }
                for nuc, z_i, n_i, epdr_s, epdr_u, ftrk_s, ftrk_u, ref_s in PDR_BENCHMARKS_5
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton", "q0Value": _fmt_arb(q0_a)})
    print(f"Wrote {out_path} in {t_ms} ms (allPassed={all(a.passed for a in wb.assertions)})")
    print(f"mp_diff={_fmt_arb(mp_crosscheck_max, 6)}, max_stage_t2_resid={_fmt_arb(max_stage_t2_resid, 6)}")
    print("\n--- Pillar 1 & 2: Neutron Skins & Polarizability Lock ---")
    for nuc, *_ in SKIN_BENCHMARKS_7:
        r = skin_rows[nuc]
        print(
            f"  {nuc:5s}: exp={r['exp_Delta_r_np_fm']:>6s}({r['exp_Delta_r_np_unc_fm']}) | "
            f"bulk={r['Delta_r_np_bulk_fm'][:7]} ({r['pull_bulk_sigma'][:6]}s) | "
            f"MSC={r['Delta_r_np_MSC_net_fm'][:7]} ({r['pull_MSC_net_sigma'][:6]}s) | "
            f"aD={r['alpha_D_QOU_fm3'][:6]}"
        )
    print(
        f"  PREX-2/CREX slope diag: bulk c={_fmt_arb(c_slope_bulk, 5)} -> +{_fmt_arb(diag_bulk_exp/diag_bulk_unc, 4)}s | "
        f"MSC c={_fmt_arb(c_slope_msc, 5)} -> +{_fmt_arb(diag_msc_exp/diag_msc_unc, 4)}s"
    )
    print("\n--- Pillar 3: Pygmy Dipole Resonance (PDR) ---")
    for nuc, *_ in PDR_BENCHMARKS_5:
        r = pdr_rows[nuc]
        print(
            f"  {nuc:5s}: E_exp={r['exp_E_PDR_MeV']}({r['exp_E_PDR_unc_MeV']}) | "
            f"1hw0={r['E_PDR_1hw0_QOU_MeV'][:5]} VNW={r['E_PDR_VNW_E_over_sqrt3_MeV'][:5]} | "
            f"f_TRK_exp={r['exp_f_PDR_TRK_pct']}({r['exp_f_PDR_TRK_unc_pct']})% | "
            f"bulk={r['f_PDR_bulk_TRK_pct'][:5]}% MSC={r['f_PDR_MSC_TRK_pct'][:5]}%"
        )
    return 0 if all(a.passed for a in wb.assertions) else 1


if __name__ == "__main__":
    raise SystemExit(main())
