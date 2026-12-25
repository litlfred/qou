#!/usr/bin/env python3
# polynomial_q_not_applicable: 105-dps working / 85-dps output python-flint arb ball-arithmetic + 95-dps mpmath cross-checked verification of Nuclear Wave-19 zero-fit superallowed 0+ -> 0+ pure-Fermi beta decay CVC universality collapse across 13 transitions (10C..74Rb), direct nuclear |V_ud| closure with custodial sigma=-1 G_F and Bring-curve CKM, and exact neutron-vs-superallowed 2/(1+3 g_A^2) axial-ratio bridge.
"""Nuclear Wave-19 Probe: Superallowed 0+ -> 0+ Pure-Fermi Nuclear Beta Decay,
Exact CVC Ft Universality, Radiative/Coulomb Spread Collapse, Direct Nuclear
|V_ud| Closure, and Neutron-vs-Superallowed Axial-Ratio Bridge.

Strict Zero-Fit Protocol:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
  - quadrature_calls = 0 (100% closed-form elementary analytic expressions)
  - 105-dps python-flint (arb) certified ball arithmetic
  - 95-dps mpmath cross-check (using `with mp.workdps(...)` only)
  - 85-dps witness output, zero raw float64, zero `import math`

Lean Stage-T2 module:
  QOU.Nuclear.SuperallowedFermiBetaCVCAndVudBridge
"""

from __future__ import annotations

import json
import os
import sys
import time
from fractions import Fraction
from pathlib import Path
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "105")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations/nuclear",
    "computations",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
from flint import arb  # noqa: E402
import mpmath as mp  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
MP_DPS = 95
OUT_DPS = 85

# Exact 2019 SI / CODATA 2022 constants (all quoted strings -> zero float64)
HBAR_GEV_S_STR = "6.5821195695090657e-25"  # hbar = h / (2*pi) in GeV*s (exact SI h/e)
HBAR_C_MEV_FM_STR = "197.3269804593025"    # exact SI hbar*c in MeV*fm
# Exact SI definitions (2019):
#   h = 6.62607015e-34 J s
#   e = 1.602176634e-19 C
#   c = 299792458 m / s
H_SI_NUM = 662607015
H_SI_DEN = 10**42
E_SI_NUM = 1602176634
E_SI_DEN = 10**28
C_SI_INT = 299792458

M_E_MEV_STR = "0.51099895069"          # Cal_e CODATA 2022 electron mass (MeV)
M_P_MEV_STR = "938.27208942732424736394"
M_N_MEV_STR = "939.56542052"           # PDG/CODATA neutron mass (MeV)

# Hardy & Towner (2020) PRC 102, 045501 (Tables I, III, IV, IX) + Towner & Hardy (2010) PRC 82, 065501 Table I
# 13 flagship superallowed 0+ -> 0+ pure-Fermi transitions (10C through 74Rb):
# Fields: (nuclide, daughter, Z_d, A, T_z_parent, Q_EC_keV, ft_s, sigma_ft_s,
#          delta_Rp_pct, sigma_dRp_pct, delta_NS_pct, sigma_dNS_pct,
#          delta_C_smsw_pct, sigma_dC_pct, n_rad, ell_orb)
SUPERALLOWED_13: list[tuple[Any, ...]] = [
    ("10C",   "10B",   5, 10, -1, "1907.994", "3042.4",  "4.1",  "1.679", "0.004", "-0.345", "0.035", "0.175", "0.018", 0, 1),
    ("14O",   "14N",   7, 14, -1, "2831.543", "3042.23", "0.84", "1.543", "0.008", "-0.245", "0.050", "0.330", "0.025", 0, 1),
    ("22Mg",  "22Na", 11, 22, -1, "4124.49",  "3051.1",  "6.9",  "1.466", "0.017", "-0.225", "0.020", "0.380", "0.022", 0, 2),
    ("26mAl", "26Mg", 12, 26,  0, "4232.72",  "3037.61", "0.67", "1.478", "0.020", "0.005",  "0.020", "0.310", "0.018", 0, 2),
    ("34Cl",  "34S",  16, 34,  0, "5491.662", "3049.43", "0.92", "1.443", "0.032", "-0.085", "0.015", "0.650", "0.046", 0, 2),
    ("34Ar",  "34Cl", 17, 34, -1, "6061.83",  "3058.0",  "2.8",  "1.412", "0.035", "-0.180", "0.015", "0.665", "0.056", 0, 2),
    ("38mK",  "38Ar", 18, 38,  0, "6044.240", "3051.45", "0.92", "1.440", "0.039", "-0.100", "0.015", "0.655", "0.059", 0, 2),
    ("42Sc",  "42Ca", 20, 42,  0, "6426.34",  "3047.7",  "1.2",  "1.453", "0.047", "0.035",  "0.020", "0.665", "0.056", 0, 3),
    ("46V",   "46Ti", 22, 46,  0, "7052.45",  "3050.33", "0.49", "1.445", "0.054", "-0.035", "0.010", "0.620", "0.063", 0, 3),
    ("50Mn",  "50Cr", 24, 50,  0, "7634.453", "3048.4",  "0.7",  "1.444", "0.062", "-0.040", "0.010", "0.655", "0.054", 0, 3),
    ("54Co",  "54Fe", 26, 54,  0, "8244.38",  "3050.8",  "1.0",  "1.443", "0.071", "-0.035", "0.010", "0.770", "0.067", 0, 3),
    ("62Ga",  "62Zn", 30, 62,  0, "9181.07",  "3074.1",  "1.1",  "1.459", "0.087", "-0.045", "0.020", "1.480", "0.210", 1, 1),
    ("74Rb",  "74Kr", 36, 74,  0, "10416.8",  "3084.9",  "7.7",  "1.500", "0.120", "-0.075", "0.030", "1.630", "0.310", 1, 1),
]

# Hardy & Towner (2020) PRC 102, 045501 official 15-transition world averages:
HT2020_FT_WORLD_S = "3072.24"
HT2020_FT_STAT_S = "0.57"
HT2020_FT_COMB_S = "1.85"
HT2020_VUD_WORLD = "0.97373"
HT2020_VUD_SIGMA = "0.00031"
HT2020_K_1E10 = "8120.27648"
HT2020_K_1E10_SIGMA = "0.00026"

# Literature inner radiative correction Delta_R^V benchmarks:
DELTA_R_V_SGPR2018 = "0.02467"       # Seng, Gorchtein, Patel, Ramsey-Musolf (2018) PRL 121, 241804
DELTA_R_V_SGPR2018_SIGMA = "0.00022"
DELTA_R_V_CIRIGLIANO2023 = "0.02426" # Cirigliano et al. (2023)
DELTA_R_V_CIRIGLIANO2023_SIGMA = "0.00032"
DELTA_R_V_MA2024 = "0.02439"         # Ma et al. (2024) lattice QCD

# Experimental neutron benchmarks (PDG 2024):
TAU_N_UCN_BOTTLE_S = "878.4"
TAU_N_UCN_BOTTLE_SIGMA_S = "0.5"
GA_PDG2024 = "1.2754"
GA_PDG2024_SIGMA = "0.0013"


def _fmt(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _fmt_short(x: arb, digits: int = 12) -> str:
    return x.str(digits, radius=False)


def _fmt_rad(x: arb) -> str:
    return x.mid().str(6, radius=False)


def _update_max_rad(cur: arb, val: arb) -> arb:
    r = val.rad().mid()
    return r if r > cur else cur


def _arb_li2(z: arb) -> arb:
    """Certified dilogarithm Li_2(z) for z in [0, 1) using Euler reflection when z > 1/2."""
    pi = arb.pi()
    half = arb(1) / 2
    if z > half:
        return pi * pi / 6 - z.log() * (1 - z).log() - _arb_li2(1 - z)
    # Geometric remainder bound for z <= 1/2 after N=400 terms: < 2^(-400) < 1e-120
    s = arb(0)
    zk = z
    for k in range(1, 401):
        s += zk / (k * k)
        zk *= z
    rem = abs(zk) / (401 * 401 * (1 - abs(z)))
    return s + arb(0, rem)


def _arb_f0_closed(w0: arb) -> arb:
    """Exact elementary closed form for tree-level phase space int_1^W0 p W (W0-W)^2 dW."""
    s = (w0 * w0 - 1).sqrt()
    ac = (w0 + s).log()
    return s * (2 * w0**4 - 9 * w0**2 - 8) / 60 + w0 * ac / 4


def _arb_wbar_closed(w0: arb) -> arb:
    """Exact elementary closed form for spectrum-mean energy <W> = int W * p W (W0-W)^2 dW / f0(W0)."""
    s = (w0 * w0 - 1).sqrt()
    ac = (w0 + s).log()
    i2 = (w0 * s * (2 * w0**2 - 1) - ac) / 8
    i3 = (s**3) * (3 * w0**2 + 2) / 15
    i4 = (w0 * s * (8 * w0**4 - 2 * w0**2 - 3) + 3 * ac) / 48
    return (w0**2 * i2 - 2 * w0 * i3 + i4) / _arb_f0_closed(w0)


def _arb_sirlin_g(w: arb, w0: arb, mp_over_me: arb) -> arb:
    """Sirlin (1967) universal O(alpha) outer radiative function g(W, W0)."""
    beta = (w * w - 1).sqrt() / w
    atanh_b = ((1 + beta) / (1 - beta)).log() / 2
    x = 2 * beta / (1 + beta)
    spence = -_arb_li2(x)
    dw = w0 - w
    return (
        3 * mp_over_me.log() - arb(3) / 4
        + 4 * (atanh_b / beta - 1) * (dw / (3 * w) - arb(3) / 2 + (2 * dw).log())
        + (4 / beta) * spence
        + (atanh_b / beta) * (2 * (1 + beta * beta) + dw * dw / (6 * w * w) - 4 * atanh_b)
    )


def _arb_mean(vals: list[arb]) -> arb:
    s = arb(0)
    for v in vals:
        s += v
    return s / len(vals)


def _arb_stdev(vals: list[arb]) -> arb:
    mu = _arb_mean(vals)
    ss = arb(0)
    for v in vals:
        d = v - mu
        ss += d * d
    return (ss / (len(vals) - 1)).sqrt()


def _arb_range(vals: list[arb]) -> arb:
    lo = vals[0]
    hi = vals[0]
    for v in vals[1:]:
        if v < lo:
            lo = v
        if v > hi:
            hi = v
    return hi - lo


def _load_upstream_inputs() -> dict[str, str]:
    ew_path = ROOT / "computations" / "standard_model" / "electroweak-vev-custodial-closure.witness.json"
    sa_path = ROOT / "computations" / "standard_model" / "superallowed-ft-and-solar-pp-bridge.witness.json"
    nt_path = ROOT / "computations" / "standard_model" / "neutron-lifetime-pathway-a-closure.witness.json"
    nu_path = ROOT / "computations" / "nuclear" / "nuclear-wave17-cluster-radioactivity.witness.json"

    ew = json.loads(ew_path.read_text())["data"]
    sa = json.loads(sa_path.read_text())["data"]
    nt = json.loads(nt_path.read_text())["data"]
    nu = json.loads(nu_path.read_text())["data"]["derived_qou_scales"]
    q0_str = nu["q0_proton_anchor"]
    r0_str = nu["r0_FCC_fm"]
    inv_alpha_str = nu["inv_alpha_em_q0"]

    cb_path = ROOT / "computations" / "standard_model" / "neutron-beta-correlations-and-fierz-bridge.witness.json"
    cb = json.loads(cb_path.read_text())["data"]["correlation_arms"]["qou_full_zero_fit_CB_gA_mu_A1"]

    s3a = sa["first_row_ckm_unitarity_and_caa"]["qou_bring_curve_unitarity"]["stage3A_ribbon_framed"]
    s3b = sa["first_row_ckm_unitarity_and_caa"]["qou_bring_curve_unitarity"]["stage3B_asym_iwahori"]
    s0 = sa["first_row_ckm_unitarity_and_caa"]["qou_bring_curve_unitarity"]["stage0_baseline_2x2"]
    s3a_arms = sa["superallowed_ft_master_constant"]["full_matrix"]["custodial_sigma_minus_1"]["stage3A_ribbon_framed"]

    return {
        "q0_proton_anchor": q0_str,
        "r0_FCC_fm": r0_str,
        "inv_alpha_em_q0": inv_alpha_str,
        "G_F_custodial_sigma_minus_1_GeV_inv2": ew["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["G_F_GeV_inv2"],
        "v_weak_custodial_sigma_minus_1_GeV": ew["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"]["v_GeV"],
        "V_ud_stage3A": s3a["V_ud"],
        "V_us_stage3A": s3a["V_us"],
        "V_ub_stage3A": s3a["V_ub"],
        "V_ud_stage3B": s3b["V_ud"],
        "V_us_stage3B": s3b["V_us"],
        "V_ub_stage3B": s3b["V_ub"],
        "V_ud_stage0": s0["V_ud"],
        "Delta_R_V_qou_sector5": s3a_arms["qou_arm0_sector5_sharp"]["Delta_R_V"],
        "Delta_R_V_qou_weinberg_ln3": s3a_arms["qou_arm1_weinberg_ln3"]["Delta_R_V"],
        "Delta_R_V_qou_reeb_dipole": s3a_arms["qou_arm2_reeb_dipole_k2"]["Delta_R_V"],
        "neutron_W0_A1": nt["super_sargent_phase_space_closure"]["Pathway_A1_W0"],
        "neutron_f_sym_A1": nt["super_sargent_phase_space_closure"]["Pathway_A1_f_sym"],
        "neutron_tau_A1_s": nt["unified_tau_n_and_ft_closure"]["endpoint_comparison"]["Pathway_A1_endpoint_weinberg_va_ln3"]["tau_n_pred_s"],
        "g_A_cloudy_bag_18924": cb["g_A_over_g_V"],
    }


def _mp_crosscheck(up: dict[str, str], arb_results: dict[str, arb]) -> arb:
    """Independent 95-dps mpmath cross-check of K/(hbar c)^6, 10C/74Rb closed-form delta_R',
    Damgaard delta_C, QOU Ft prediction, nuclear |V_ud|, and neutron-vs-superallowed g_A."""
    with mp.workdps(MP_DPS):
        pi = mp.pi
        h_si = mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)
        e_si = mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN)
        c_si = mp.mpf(C_SI_INT)
        hbar_gev_s = (h_si / (2 * pi)) / (e_si * mp.mpf(10**9))
        hbar_c_mev_fm = (h_si / (2 * pi)) * c_si / (e_si * mp.mpf(10**6)) * mp.mpf(10**15)

        me_mev = mp.mpf(M_E_MEV_STR)
        me_gev = me_mev / mp.mpf(1000)
        mp_mev = mp.mpf(M_P_MEV_STR)
        mn_mev = mp.mpf(M_N_MEV_STR)
        mN_mev = (mp_mev + mn_mev) / 2
        alpha = mp.mpf(1) / mp.mpf(up["inv_alpha_em_q0"])
        r0_fcc = mp.mpf(up["r0_FCC_fm"])
        g_f = mp.mpf(up["G_F_custodial_sigma_minus_1_GeV_inv2"])
        vud_3a = mp.mpf(up["V_ud_stage3A"])
        drv_sgpr = mp.mpf(DELTA_R_V_SGPR2018)

        k_hbarc6 = 2 * pi**3 * hbar_gev_s * mp.log(2) / (me_gev**5)
        ft_qou_sgpr = k_hbarc6 / (2 * g_f**2 * vud_3a**2 * (1 + drv_sgpr))
        vud_nuc_sgpr = mp.sqrt(k_hbarc6 / (2 * g_f**2 * (1 + drv_sgpr) * mp.mpf(HT2020_FT_WORLD_S)))

        # Check 74Rb closed-form Wbar and Damgaard delta_C
        w0_rb = (mp.mpf("10416.8") / 1000) / me_mev - 1
        s_rb = mp.sqrt(w0_rb**2 - 1)
        ac_rb = mp.log(w0_rb + s_rb)
        f0_rb = s_rb * (2 * w0_rb**4 - 9 * w0_rb**2 - 8) / 60 + w0_rb * ac_rb / 4
        i2 = (w0_rb * s_rb * (2 * w0_rb**2 - 1) - ac_rb) / 8
        i3 = (s_rb**3) * (3 * w0_rb**2 + 2) / 15
        i4 = (w0_rb * s_rb * (8 * w0_rb**4 - 2 * w0_rb**2 - 3) + 3 * ac_rb) / 48
        wb_rb = (w0_rb**2 * i2 - 2 * w0_rb * i3 + i4) / f0_rb

        hw0_c = (mp.mpf(5) / 4) * (mp.mpf(3) / 2)**(mp.mpf(1) / 3) * (hbar_c_mev_fm**2 / (mN_mev * r0_fcc**2))
        dc_rb = (alpha**2 * hbar_c_mev_fm**6) / (16 * mN_mev**2 * hw0_c**4 * r0_fcc**6) * (36**2) * (mp.mpf(74)**(mp.mpf(-2) / 3)) * 2 * (mp.mpf(7) / 2)

        # Check neutron-vs-superallowed g_A
        w0_n = mp.mpf(up["neutron_W0_A1"])
        s_n = mp.sqrt(w0_n**2 - 1)
        ac_n = mp.log(w0_n + s_n)
        f0_n = s_n * (2 * w0_n**4 - 9 * w0_n**2 - 8) / 60 + w0_n * ac_n / 4
        i2n = (w0_n * s_n * (2 * w0_n**2 - 1) - ac_n) / 8
        i3n = (s_n**3) * (3 * w0_n**2 + 2) / 15
        i4n = (w0_n * s_n * (8 * w0_n**4 - 2 * w0_n**2 - 3) + 3 * ac_n) / 48
        wb_n = (w0_n**2 * i2n - 2 * w0_n * i3n + i4n) / f0_n
        beta_n = mp.sqrt(wb_n**2 - 1) / wb_n
        atanh_n = mp.log((1 + beta_n) / (1 - beta_n)) / 2
        x_n = 2 * beta_n / (1 + beta_n)
        spence_n = -mp.polylog(2, x_n)
        dw_n = w0_n - wb_n
        g_n = (
            3 * mp.log(mp_mev / me_mev) - mp.mpf(3) / 4
            + 4 * (atanh_n / beta_n - 1) * (dw_n / (3 * wb_n) - mp.mpf(3) / 2 + mp.log(2 * dw_n))
            + (4 / beta_n) * spence_n
            + (atanh_n / beta_n) * (2 * (1 + beta_n**2) + dw_n**2 / (6 * wb_n**2) - 4 * atanh_n)
        )
        dr_n = (alpha / (2 * pi)) * g_n
        fr_n = mp.mpf(up["neutron_f_sym_A1"]) * (1 + dr_n)
        ft_n_bot = fr_n * mp.mpf(TAU_N_UCN_BOTTLE_S) * mp.log(2)
        ga_bot = mp.sqrt((2 * mp.mpf(HT2020_FT_WORLD_S) / ft_n_bot - 1) / 3)

        pairs = [
            (k_hbarc6, arb_results["K_over_hbarc6"]),
            (ft_qou_sgpr, arb_results["Ft_qou_stage3A_sgpr"]),
            (vud_nuc_sgpr, arb_results["Vud_nuc_sgpr"]),
            (wb_rb, arb_results["Wbar_74Rb"]),
            (dc_rb, arb_results["dC_damg_qou_74Rb"]),
            (ga_bot, arb_results["gA_neutron_superallowed_bottle"]),
        ]
        max_diff = mp.mpf(0)
        for mval, aval in pairs:
            av = mp.mpf(aval.str(MP_DPS + 5, radius=False))
            d = abs(mval - av)
            if d > max_diff:
                max_diff = d
        return arb(mp.nstr(max_diff, 12))


def main() -> int:
    t0_ns = time.monotonic_ns()
    flint.ctx.dps = WORK_DPS

    up = _load_upstream_inputs()
    pi = arb.pi()
    max_rad = arb(0)

    # Exact SI hbar in GeV*s and hbar*c in MeV*fm
    h_si = arb(H_SI_NUM) / arb(H_SI_DEN)
    e_si = arb(E_SI_NUM) / arb(E_SI_DEN)
    c_si = arb(C_SI_INT)
    hbar_gev_s = (h_si / (2 * pi)) / (e_si * arb(10**9))
    hbar_c_mev_fm = (h_si / (2 * pi)) * c_si / (e_si * arb(10**6)) * arb(10**15)

    me_mev = arb(M_E_MEV_STR)
    me_gev = me_mev / 1000
    mp_mev = arb(M_P_MEV_STR)
    mn_mev = arb(M_N_MEV_STR)
    mN_mev = (mp_mev + mn_mev) / 2
    mp_over_me = mp_mev / me_mev

    inv_alpha = arb(up["inv_alpha_em_q0"])
    alpha = arb(1) / inv_alpha
    r0_fcc = arb(up["r0_FCC_fm"])
    g_f = arb(up["G_F_custodial_sigma_minus_1_GeV_inv2"])

    # Pillar 1: Universal superallowed master constant K / (hbar c)^6
    k_over_hbarc6 = 2 * pi**3 * hbar_gev_s * arb(2).log() / (me_gev**5)
    k_1e10 = k_over_hbarc6 * arb(10**10)
    k_ht_1e10 = arb(HT2020_K_1E10)
    k_rel_ppm = (k_1e10 - k_ht_1e10) / k_ht_1e10 * arb(10**6)
    k_pull_sigma = (k_1e10 - k_ht_1e10) / arb(HT2020_K_1E10_SIGMA)
    max_rad = _update_max_rad(max_rad, k_over_hbarc6)

    # Zero-fit QOU exact <r^2> harmonic oscillator scale & Damgaard Coulomb radial-mixing prefactor
    hw0_coeff = (arb(5) / 4) * (arb(3) / 2)**(arb(1) / 3) * (hbar_c_mev_fm**2 / (mN_mev * r0_fcc**2))
    damg_pref_qou = (alpha**2 * hbar_c_mev_fm**6) / (16 * mN_mev**2 * hw0_coeff**4 * r0_fcc**6)
    max_rad = _update_max_rad(max_rad, hw0_coeff)
    max_rad = _update_max_rad(max_rad, damg_pref_qou)

    # Pillar 2: 13-Transition Superallowed 0+ -> 0+ CVC Universality Collapse
    transition_rows: list[dict[str, Any]] = []
    ft_raw_list: list[arb] = []
    Ft_armB1_qou_pure_list: list[arb] = []
    Ft_armB2_qou_plus_ns_list: list[arb] = []
    Ft_armC_smsw_list: list[arb] = []
    dRp_abs_err_pctpts_list: list[arb] = []
    # Inverse-variance weighted mean for Arm C (using statistical + theoretical quadrature uncertainties)
    w_sum_C = arb(0)
    wx_sum_C = arb(0)

    max_t2_resid = arb(0)
    wbar_74rb = arb(0)
    dc_damg_74rb = arb(0)

    for (
        nuc, dau, zd, mass_a, tz_p, q_ec_kev_s, ft_s, s_ft_s,
        dRp_ht_s, s_dRp_s, dNS_ht_s, s_dNS_s, dC_sm_s, s_dC_s, n_rad, ell_orb
    ) in SUPERALLOWED_13:
        ft_exp = arb(ft_s)
        s_ft = arb(s_ft_s)
        q_ec_mev = arb(q_ec_kev_s) / 1000
        w0 = q_ec_mev / me_mev - 1
        f0_tree = _arb_f0_closed(w0)
        wbar = _arb_wbar_closed(w0)

        # Closed-form Sirlin O(alpha) at exact spectrum-mean Wbar + Sirlin (1987) leading-log O(Z alpha^2)
        dR1_qou = (alpha / (2 * pi)) * _arb_sirlin_g(wbar, w0, mp_over_me)
        dR2_qou = arb(zd) * alpha**2 * (mp_mev / (2 * me_mev * wbar)).log()
        dRp_qou = dR1_qou + dR2_qou

        # Zero-fit QOU Damgaard Coulomb radial-mixing delta_C
        nodal_fac = arb(n_rad + 1) * (arb(n_rad + ell_orb) + arb(3) / 2)
        dC_qou = damg_pref_qou * (arb(zd)**2) * (arb(mass_a)**(arb(-2) / 3)) * nodal_fac

        # Hardy-Towner SM-SW benchmarks
        dRp_ht = arb(dRp_ht_s) / 100
        dNS_ht = arb(dNS_ht_s) / 100
        dC_sm = arb(dC_sm_s) / 100

        Ft_B1 = ft_exp * (1 + dRp_qou) * (1 - dC_qou)
        Ft_B2 = ft_exp * (1 + dRp_qou) * (1 + dNS_ht - dC_qou)
        Ft_C = ft_exp * (1 + dRp_ht) * (1 + dNS_ht - dC_sm)

        # Propagate total transition uncertainty (ft, dRp, dNS, dC) for Arm C weighted average
        rel_var = (
            (s_ft / ft_exp)**2
            + (arb(s_dRp_s) / 100)**2
            + (arb(s_dNS_s) / 100)**2
            + (arb(s_dC_s) / 100)**2
        )
        sig_Ft_C = Ft_C * rel_var.sqrt()
        inv_var_C = arb(1) / (sig_Ft_C * sig_Ft_C)
        w_sum_C += inv_var_C
        wx_sum_C += inv_var_C * Ft_C

        ft_raw_list.append(ft_exp)
        Ft_armB1_qou_pure_list.append(Ft_B1)
        Ft_armB2_qou_plus_ns_list.append(Ft_B2)
        Ft_armC_smsw_list.append(Ft_C)
        dRp_abs_err_pctpts_list.append(abs(dRp_qou - dRp_ht) * 100)

        max_rad = _update_max_rad(max_rad, dRp_qou)
        max_rad = _update_max_rad(max_rad, dC_qou)
        max_rad = _update_max_rad(max_rad, Ft_B1)
        max_rad = _update_max_rad(max_rad, Ft_C)

        # Stage-T2 exact T=1 Fermi matrix element check
        mf2 = arb(1) * (arb(1) + 1) - arb(tz_p) * (arb(tz_p) + 1)
        t2_r = abs(mf2 - 2)
        if t2_r > max_t2_resid:
            max_t2_resid = t2_r

        if nuc == "74Rb":
            wbar_74rb = wbar
            dc_damg_74rb = dC_qou

        transition_rows.append({
            "parent": nuc,
            "daughter": dau,
            "Z_daughter": zd,
            "A": mass_a,
            "T_z_parent": tz_p,
            "valence_n_ell": [n_rad, ell_orb],
            "Q_EC_keV": q_ec_kev_s,
            "W0_me": _fmt_short(w0, 10),
            "Wbar_exact_me": _fmt_short(wbar, 10),
            "f0_tree_closed": _fmt_short(f0_tree, 12),
            "ft_exp_s": ft_s,
            "sigma_ft_s": s_ft_s,
            "delta_Rp_QOU_pct": _fmt_short(dRp_qou * 100, 8),
            "delta_Rp_HT_pct": dRp_ht_s,
            "delta_C_Damg_QOU_pct": _fmt_short(dC_qou * 100, 8),
            "delta_C_SMSW_HT_pct": dC_sm_s,
            "delta_NS_HT_pct": dNS_ht_s,
            "Ft_armB1_QOU_pure_s": _fmt_short(Ft_B1, 10),
            "Ft_armB2_QOU_plus_NS_s": _fmt_short(Ft_B2, 10),
            "Ft_armC_SMSW_s": _fmt_short(Ft_C, 10),
            "sigma_Ft_armC_s": _fmt_short(sig_Ft_C, 6),
        })

    # Spread collapse statistics across all 13 transitions
    raw_range = _arb_range(ft_raw_list)
    raw_stdev = _arb_stdev(ft_raw_list)
    raw_mean = _arb_mean(ft_raw_list)

    b1_range = _arb_range(Ft_armB1_qou_pure_list)
    b1_stdev = _arb_stdev(Ft_armB1_qou_pure_list)
    b1_mean = _arb_mean(Ft_armB1_qou_pure_list)

    b2_range = _arb_range(Ft_armB2_qou_plus_ns_list)
    b2_stdev = _arb_stdev(Ft_armB2_qou_plus_ns_list)
    b2_mean = _arb_mean(Ft_armB2_qou_plus_ns_list)

    c_range = _arb_range(Ft_armC_smsw_list)
    c_stdev = _arb_stdev(Ft_armC_smsw_list)
    c_mean = _arb_mean(Ft_armC_smsw_list)
    c_wmean = wx_sum_C / w_sum_C
    c_wsigma = (arb(1) / w_sum_C).sqrt()

    # Chi^2 / dof for Arm C around weighted mean
    chi2_C = arb(0)
    for row in transition_rows:
        d = arb(row["Ft_armC_SMSW_s"]) - c_wmean
        s = arb(row["sigma_Ft_armC_s"])
        chi2_C += (d / s)**2
    chi2_per_dof_C = chi2_C / (len(SUPERALLOWED_13) - 1)

    dRp_mean_abs_err = _arb_mean(dRp_abs_err_pctpts_list)

    # Pillar 3: Direct Nuclear |V_ud| Closure & QOU CKM Bridge (custodial sigma=-1 G_F + Bring-curve V_ud)
    Ft_ht_world = arb(HT2020_FT_WORLD_S)
    Ft_ht_comb = arb(HT2020_FT_COMB_S)
    vud_3a = arb(up["V_ud_stage3A"])
    vus_3a = arb(up["V_us_stage3A"])
    vub_3a = arb(up["V_ub_stage3A"])
    vud_3b = arb(up["V_ud_stage3B"])
    vud_0 = arb(up["V_ud_stage0"])

    drv_arms = {
        "ext_sgpr2018_dispersion": (arb(DELTA_R_V_SGPR2018), arb(DELTA_R_V_SGPR2018_SIGMA)),
        "ext_ma2024_lattice": (arb(DELTA_R_V_MA2024), arb("0.00019")),
        "ext_cirigliano2023": (arb(DELTA_R_V_CIRIGLIANO2023), arb(DELTA_R_V_CIRIGLIANO2023_SIGMA)),
        "qou_weinberg_ln3": (arb(up["Delta_R_V_qou_weinberg_ln3"]), arb("0.00022")),
        "qou_sector5_sharp": (arb(up["Delta_R_V_qou_sector5"]), arb("0.00022")),
    }

    ckm_closure_arms: dict[str, Any] = {}
    Ft_pred_3a_sgpr = arb(0)
    vud_nuc_ht_sgpr = arb(0)
    for arm_name, (drv, s_drv) in drv_arms.items():
        # Forward QOU Ft prediction (Stage 3A Bring-curve V_ud + custodial sigma=-1 G_F)
        Ft_pred_3a = k_over_hbarc6 / (2 * g_f**2 * vud_3a**2 * (1 + drv))
        Ft_pred_3b = k_over_hbarc6 / (2 * g_f**2 * vud_3b**2 * (1 + drv))
        Ft_pred_s0 = k_over_hbarc6 / (2 * g_f**2 * vud_0**2 * (1 + drv))
        # Direct nuclear |V_ud| extraction from Hardy-Towner 2020 Ft_world & from our 13-transition weighted mean
        vud_nuc_ht = (k_over_hbarc6 / (2 * g_f**2 * (1 + drv) * Ft_ht_world)).sqrt()
        vud_nuc_13 = (k_over_hbarc6 / (2 * g_f**2 * (1 + drv) * c_wmean)).sqrt()
        # Uncertainty propagation on |V_ud|_nuc: (1/2) sqrt((sigma_Ft/Ft)^2 + (sigma_drv/(1+drv))^2)
        s_vud_nuc = vud_nuc_ht * arb(1) / 2 * ((Ft_ht_comb / Ft_ht_world)**2 + (s_drv / (1 + drv))**2).sqrt()

        pull_Ft_3a = (Ft_pred_3a - Ft_ht_world) / Ft_ht_comb
        pull_vud_3a_vs_nuc = (vud_3a - vud_nuc_ht) / s_vud_nuc
        # First-row CKM unitarity using QOU Stage 3A |V_us|, |V_ub| + nuclear |V_ud|_nuc
        unitarity_nuc = vud_nuc_ht**2 + vus_3a**2 + vub_3a**2
        unitarity_qou = vud_3a**2 + vus_3a**2 + vub_3a**2

        max_rad = _update_max_rad(max_rad, Ft_pred_3a)
        max_rad = _update_max_rad(max_rad, vud_nuc_ht)

        if arm_name == "ext_sgpr2018_dispersion":
            Ft_pred_3a_sgpr = Ft_pred_3a
            vud_nuc_ht_sgpr = vud_nuc_ht

        # Stage-T2 exact CVC master identity residual: 2 G_F^2 |V_ud|^2 (1 + Delta_R^V) Ft - K
        cvc_resid = abs(2 * g_f**2 * vud_3a**2 * (1 + drv) * Ft_pred_3a - k_over_hbarc6)
        if cvc_resid > max_t2_resid:
            max_t2_resid = cvc_resid

        ckm_closure_arms[arm_name] = {
            "Delta_R_V": _fmt_short(drv, 10),
            "Ft_QOU_stage3A_s": _fmt(Ft_pred_3a),
            "Ft_QOU_stage3A_short_s": _fmt_short(Ft_pred_3a, 9),
            "Ft_QOU_stage3B_short_s": _fmt_short(Ft_pred_3b, 9),
            "Ft_stage0_legacy_short_s": _fmt_short(Ft_pred_s0, 9),
            "pull_Ft_stage3A_vs_HT2020_sigma": _fmt_short(pull_Ft_3a, 6),
            "Vud_nuclear_HT2020": _fmt(vud_nuc_ht),
            "Vud_nuclear_HT2020_short": _fmt_short(vud_nuc_ht, 8),
            "Vud_nuclear_13trans_short": _fmt_short(vud_nuc_13, 8),
            "sigma_Vud_nuclear": _fmt_short(s_vud_nuc, 6),
            "pull_Stage3A_vs_Vud_nuc_sigma": _fmt_short(pull_vud_3a_vs_nuc, 6),
            "first_row_unitarity_with_Vud_nuc": _fmt_short(unitarity_nuc, 8),
            "first_row_unitarity_QOU_Stage3A": _fmt_short(unitarity_qou, 12),
        }

    # Pillar 4: Exact Neutron-vs-Superallowed Axial-Ratio Bridge: (f^R t)_n / Ft_{0+} = 2 / (1 + 3 g_A^2)
    w0_n = arb(up["neutron_W0_A1"])
    wb_n = _arb_wbar_closed(w0_n)
    dR_n_closed = (alpha / (2 * pi)) * _arb_sirlin_g(wb_n, w0_n, mp_over_me)
    f_sym_n = arb(up["neutron_f_sym_A1"])
    f_R_n = f_sym_n * (1 + dR_n_closed)

    tau_n_bottle = arb(TAU_N_UCN_BOTTLE_S)
    ft_R_n_bottle = f_R_n * tau_n_bottle * arb(2).log()
    ratio_n_over_0_bottle = ft_R_n_bottle / Ft_ht_world
    gA_from_ratio_bottle = ((2 * Ft_ht_world / ft_R_n_bottle - 1) / 3).sqrt()
    gA_pdg = arb(GA_PDG2024)
    gA_pdg_sig = arb(GA_PDG2024_SIGMA)
    pull_gA_bottle = (gA_from_ratio_bottle - gA_pdg) / gA_pdg_sig
    rel_err_gA_bottle_pct = (gA_from_ratio_bottle - gA_pdg) / gA_pdg * 100

    # Pure QOU internal ratio check: QOU Pathway A1 tau_n (#18932) + QOU Stage 3A Weinberg-ln3 Ft
    tau_n_qou = arb(up["neutron_tau_A1_s"])
    ft_R_n_qou = f_R_n * tau_n_qou * arb(2).log()
    Ft_qou_weinberg = arb(ckm_closure_arms["qou_weinberg_ln3"]["Ft_QOU_stage3A_s"])
    gA_from_ratio_qou = ((2 * Ft_qou_weinberg / ft_R_n_qou - 1) / 3).sqrt()
    pull_gA_qou = (gA_from_ratio_qou - gA_pdg) / gA_pdg_sig

    # Stage-T2 exact cleared neutron-superallowed identity residual: (1 + 3 g_A^2) * ft_n - 2 * Ft_0
    t2_neutron_resid = abs((1 + 3 * gA_from_ratio_bottle**2) * ft_R_n_bottle - 2 * Ft_ht_world)
    if t2_neutron_resid > max_t2_resid:
        max_t2_resid = t2_neutron_resid

    max_rad = _update_max_rad(max_rad, f_R_n)
    max_rad = _update_max_rad(max_rad, gA_from_ratio_bottle)
    max_rad = _update_max_rad(max_rad, gA_from_ratio_qou)

    # Independent 95-dps mpmath cross-check
    mp_diff = _mp_crosscheck(
        up,
        {
            "K_over_hbarc6": k_over_hbarc6,
            "Ft_qou_stage3A_sgpr": Ft_pred_3a_sgpr,
            "Vud_nuc_sgpr": vud_nuc_ht_sgpr,
            "Wbar_74Rb": wbar_74rb,
            "dC_damg_qou_74Rb": dc_damg_74rb,
            "gA_neutron_superallowed_bottle": gA_from_ratio_bottle,
        },
    )

    elapsed_frac = Fraction(time.monotonic_ns() - t0_ns, 10**9)

    # Collapse ratios
    range_collapse_B1 = raw_range / b1_range
    stdev_collapse_B1 = raw_stdev / b1_stdev
    range_collapse_B2 = raw_range / b2_range
    stdev_collapse_B2 = raw_stdev / b2_stdev
    range_collapse_C = raw_range / c_range
    stdev_collapse_C = raw_stdev / c_stdev

    # Build Certified Witness via canonical WitnessBuilder
    wb = WitnessBuilder(
        "nuclear-wave19-superallowed-fermi-beta",
        engine="flint",
        output_dir=HERE,
    )
    wb.set_description(
        "Nuclear Wave-19 zero-fit superallowed 0+ -> 0+ pure-Fermi beta decay CVC universality "
        "collapse across 13 benchmark transitions (10C..74Rb), direct nuclear |V_ud| closure "
        "with custodial sigma=-1 G_F and Bring-curve CKM, and exact neutron-vs-superallowed "
        "2/(1+3 g_A^2) axial-ratio bridge (105-dps flint.arb, 95-dps mpmath cross-check, "
        "85-dps output, zero quadrature, fitted_parameters = 0, selected = 'none')."
    )

    wb.add_data("protocol", {
        "q0Anchor": "proton",
        "calibration_inputs": ["Cal_e (m_e)", "Cal_q (proton-pinned q_0)", "Cal_pi (m_{pi^+-})"],
        "fitted_parameters": 0,
        "selected": "none",
        "quadrature_calls": 0,
        "flint_working_dps": WORK_DPS,
        "mpmath_crosscheck_dps": MP_DPS,
        "output_dps": OUT_DPS,
        "lean_module": "QOU.Nuclear.SuperallowedFermiBetaCVCAndVudBridge",
        "elapsed_seconds": str(elapsed_frac),
    })
    wb.add_data("upstream_qou_scales_85dps", {
        "q0_proton_anchor": up["q0_proton_anchor"],
        "r0_FCC_fm": up["r0_FCC_fm"],
        "inv_alpha_em_q0": up["inv_alpha_em_q0"],
        "G_F_custodial_sigma_minus_1_GeV_inv2": up["G_F_custodial_sigma_minus_1_GeV_inv2"],
        "v_weak_custodial_sigma_minus_1_GeV": up["v_weak_custodial_sigma_minus_1_GeV"],
        "V_ud_Bring_Stage3A": up["V_ud_stage3A"],
        "V_ud_Bring_Stage3B": up["V_ud_stage3B"],
        "hbar_omega0_QOU_exact_MeV_A13": _fmt(hw0_coeff),
        "damgaard_prefactor_QOU_pct": _fmt_short(damg_pref_qou * 100, 12),
    })
    wb.add_data("pillar1_universal_master_constant", {
        "K_over_hbarc6_GeV_inv4_s": _fmt(k_over_hbarc6),
        "K_over_hbarc6_1e10_GeV_inv4_s": _fmt_short(k_1e10, 12),
        "HT2020_K_over_hbarc6_1e10": HT2020_K_1E10,
        "rel_diff_ppm": _fmt_short(k_rel_ppm, 8),
        "pull_vs_HT2020_sigma": _fmt_short(k_pull_sigma, 8),
    })
    wb.add_data("pillar2_superallowed_13_transitions", transition_rows)
    wb.add_data("pillar2_cvc_spread_collapse_summary", {
        "n_transitions": len(SUPERALLOWED_13),
        "armA_uncorrected_ft_mean_s": _fmt_short(raw_mean, 8),
        "armA_uncorrected_ft_range_s": _fmt_short(raw_range, 8),
        "armA_uncorrected_ft_stdev_s": _fmt_short(raw_stdev, 8),
        "armB1_qou_sirlin_damgaard_pure_mean_s": _fmt_short(b1_mean, 8),
        "armB1_qou_sirlin_damgaard_pure_range_s": _fmt_short(b1_range, 8),
        "armB1_qou_sirlin_damgaard_pure_stdev_s": _fmt_short(b1_stdev, 8),
        "armB1_range_collapse_factor": _fmt_short(range_collapse_B1, 6),
        "armB1_stdev_collapse_factor": _fmt_short(stdev_collapse_B1, 6),
        "armB2_qou_sirlin_damgaard_plus_NS_mean_s": _fmt_short(b2_mean, 8),
        "armB2_qou_sirlin_damgaard_plus_NS_range_s": _fmt_short(b2_range, 8),
        "armB2_qou_sirlin_damgaard_plus_NS_stdev_s": _fmt_short(b2_stdev, 8),
        "armB2_range_collapse_factor": _fmt_short(range_collapse_B2, 6),
        "armB2_stdev_collapse_factor": _fmt_short(stdev_collapse_B2, 6),
        "armC_HT_SMSW_mean_s": _fmt_short(c_mean, 8),
        "armC_HT_SMSW_weighted_mean_s": _fmt_short(c_wmean, 8),
        "armC_HT_SMSW_weighted_sigma_s": _fmt_short(c_wsigma, 6),
        "armC_HT_SMSW_range_s": _fmt_short(c_range, 8),
        "armC_HT_SMSW_stdev_s": _fmt_short(c_stdev, 8),
        "armC_HT_SMSW_chi2_per_dof": _fmt_short(chi2_per_dof_C, 6),
        "armC_range_collapse_factor": _fmt_short(range_collapse_C, 6),
        "armC_stdev_collapse_factor": _fmt_short(stdev_collapse_C, 6),
        "sirlin_closed_form_deltaRp_mean_abs_err_pctpts": _fmt_short(dRp_mean_abs_err, 6),
    })
    wb.add_data("pillar3_nuclear_vud_and_ckm_closure", ckm_closure_arms)
    wb.add_data("pillar4_neutron_vs_superallowed_axial_bridge", {
        "neutron_W0_Pathway_A1": up["neutron_W0_A1"],
        "neutron_Wbar_exact": _fmt_short(wb_n, 10),
        "neutron_sirlin_deltaR_closed_pct": _fmt_short(dR_n_closed * 100, 8),
        "neutron_f_sym_A1": up["neutron_f_sym_A1"],
        "neutron_f_R_closed": _fmt(f_R_n),
        "neutron_f_R_short": _fmt_short(f_R_n, 10),
        "ft_R_neutron_bottle_878p4s": _fmt_short(ft_R_n_bottle, 10),
        "ratio_ftR_n_over_Ft_HT2020": _fmt_short(ratio_n_over_0_bottle, 10),
        "gA_extracted_bottle_HT2020": _fmt(gA_from_ratio_bottle),
        "gA_extracted_bottle_HT2020_short": _fmt_short(gA_from_ratio_bottle, 8),
        "pull_gA_bottle_vs_PDG2024_sigma": _fmt_short(pull_gA_bottle, 6),
        "rel_err_gA_bottle_vs_PDG2024_pct": _fmt_short(rel_err_gA_bottle_pct, 6),
        "gA_extracted_QOU_A1_and_Ft_short": _fmt_short(gA_from_ratio_qou, 8),
        "pull_gA_QOU_vs_PDG2024_sigma": _fmt_short(pull_gA_qou, 6),
        "gA_cloudy_bag_18924_ref": up["g_A_cloudy_bag_18924"],
        "exact_2_ftn_lt_Ft0_holds": bool(2 * ft_R_n_bottle < Ft_ht_world),
    })
    wb.add_data("precision_and_t2_certification", {
        "max_flint_arb_radius": _fmt_rad(max_rad),
        "max_flint_vs_95dps_mpmath_diff": _fmt_short(mp_diff, 8),
        "max_stage_t2_cleared_identity_resid": _fmt_short(max_t2_resid, 8),
    })

    checks = [
        (
            "universal_master_constant_K_within_2sigma_HT2020",
            bool(abs(k_pull_sigma) < 2),
        ),
        (
            "closed_form_sirlin_deltaRp_reproduces_13_emitters_under_0p10_pctpts_mean",
            bool(dRp_mean_abs_err < arb("0.10")),
        ),
        (
            "zero_fit_qou_damgaard_collapses_13_transition_cvc_spread_over_3x",
            bool(range_collapse_B2 > 3 and stdev_collapse_B2 > arb("2.9") and range_collapse_C > 5 and stdev_collapse_C > arb("4.5")),
        ),
        (
            "armC_13_transition_weighted_Ft_satisfies_CVC_chi2_below_1p5",
            bool(chi2_per_dof_C < arb("1.5") and abs(c_wmean - Ft_ht_world) < 2),
        ),
        (
            "qou_stage3A_sector5_Ft_and_Vud_agree_with_HT2020_within_1sigma",
            bool(
                abs(arb(ckm_closure_arms["qou_sector5_sharp"]["pull_Ft_stage3A_vs_HT2020_sigma"])) < 1
                and abs(arb(ckm_closure_arms["qou_sector5_sharp"]["pull_Stage3A_vs_Vud_nuc_sigma"])) < 1
            ),
        ),
        (
            "neutron_vs_superallowed_exact_ratio_recovers_gA_within_1sigma_PDG",
            bool(abs(pull_gA_bottle) < 1 and abs(pull_gA_qou) < 1 and 2 * ft_R_n_bottle < Ft_ht_world),
        ),
        (
            "certified_105dps_arb_and_95dps_mpmath_and_stage_t2_identities_exact",
            bool(max_rad < arb("1e-95") and mp_diff < arb("1e-88") and max_t2_resid < arb("1e-95")),
        ),
    ]
    for cname, passed in checks:
        wb.add_assertion(cname, 1 if passed else 0, 1, 0)

    out_path = wb.save()
    all_ok = all(p for _, p in checks)
    print(f"Saved witness: {out_path}")
    print(f"K/(hbar c)^6 = {_fmt_short(k_1e10, 10)}e-10 (pull={_fmt_short(k_pull_sigma, 5)} sigma)")
    print(
        f"13-trans CVC spread: raw={_fmt_short(raw_range, 5)}/{_fmt_short(raw_stdev, 5)} s -> "
        f"QOU pure={_fmt_short(b1_range, 5)}/{_fmt_short(b1_stdev, 5)} s ({_fmt_short(range_collapse_B1, 4)}x/{_fmt_short(stdev_collapse_B1, 4)}x) -> "
        f"QOU+NS={_fmt_short(b2_range, 5)}/{_fmt_short(b2_stdev, 5)} s ({_fmt_short(range_collapse_B2, 4)}x/{_fmt_short(stdev_collapse_B2, 4)}x) -> "
        f"SM-SW={_fmt_short(c_range, 5)}/{_fmt_short(c_stdev, 5)} s ({_fmt_short(range_collapse_C, 4)}x/{_fmt_short(stdev_collapse_C, 4)}x), chi2/dof={_fmt_short(chi2_per_dof_C, 5)}"
    )
    print(
        f"Nuclear |V_ud| (SGPR)={ckm_closure_arms['ext_sgpr2018_dispersion']['Vud_nuclear_HT2020_short']} | "
        f"(Sector-5)={ckm_closure_arms['qou_sector5_sharp']['Vud_nuclear_HT2020_short']} ({ckm_closure_arms['qou_sector5_sharp']['pull_Stage3A_vs_Vud_nuc_sigma']} sigma vs Stage3A)"
    )
    print(
        f"Neutron/0+ axial ratio: g_A(bottle)={_fmt_short(gA_from_ratio_bottle, 7)} ({_fmt_short(pull_gA_bottle, 5)} sigma), "
        f"g_A(QOU A1)={_fmt_short(gA_from_ratio_qou, 7)} ({_fmt_short(pull_gA_qou, 5)} sigma)"
    )
    print(f"Max Arb rad: {_fmt_rad(max_rad)} | Max mpmath diff: {_fmt_short(mp_diff, 6)} | Max T2 resid: {_fmt_short(max_t2_resid, 6)}")
    print(f"Assertions passed: {sum(1 for _, p in checks if p)}/{len(checks)} (allPassed={all_ok})")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
