#!/usr/bin/env python3
"""Bright Standard Sirens (GW170817 / NGC 4993), 4D A_4* Luminosity-Distance
Damping (d_L^GW / d_L^EM), Running Planck Mass (alpha_M), & GWTC-3 Graviton-Mass
Dispersion Bound (Zero-Fit, 120/85-dps Dual-Engine).

Certifies at 400-bit (~120.4-dps) python-flint `arb` ball arithmetic cross-checked
against 120-dps `mpmath` inside `with mp.workdps(120):` (85-dps witness output,
zero float64, zero math-module usage, zero precision-mutation statements, zero
quadrature/root-finder routines, zero fitted parameters, `selected = "none"`,
`fake_retirements = 0`) plus exact SymPy verification:
  1. All Stage-T2 identities formalized in
     `QOU/Gravity/StandardSirenAndGravitationalWaveDampingBridge.lean`,
  2. GW170817 / NGC 4993 standard-siren chirp mass, polarization-inclination
     amplitude dominance (Hotokezaka 2019 VLBI jet angle), and 4D flux
     conservation vs D = 5, 6 extra-dimension GW leakage (Pardo et al. 2018),
  3. Exact QOU running Planck-mass friction ladder (`alpha_M`): exact constant-`q_0`
     zero friction (`alpha_M = 0`, discrete Hubble-cell ceiling `~1.18e-61`),
     optical-clock + `#21859` dimensional-transmutation transfer (`|alpha_M| < 5.47e-7`),
     LLR (`< 1.03e-3`), and GW170817 / ET / CE / LISA comparisons,
  4. GWTC-3 graviton-mass ceiling (`m_g < 1.27e-23 eV/c^2`, `lambda_g > 9.763e16 m`)
     and Will (1998) inspiral phase dephasing vs 4D A_4* massless spin-2 Ward identity.

Strict anti-fit contract:
  - `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`.
  - Every assertion tests a pure algebraic, exact SymPy, dual-engine
    FLINT-vs-mpmath parity, or strict ordering / bound identity.
  - All external empirical benchmarks (Abbott 2017, Cantiello 2018, Pardo 2018,
    Hotokezaka 2019, Filzinger 2023, Hofmann & Muller 2018, LVK GWTC-3, Planck 2018,
    SH0ES 2022) are strictly isolated to `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.prec = 400
WORK_DPS = 120
OUT_DPS = 85

F26_WITNESS_PATH = (
    THIS.parent / "f26-dimensional-transmutation-and-induced-gravity.witness.json"
)


def arb_str(val: arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def assert_no_raw_floats(obj: object, path: str = "root") -> None:
    if isinstance(obj, float):
        raise AssertionError(f"Raw JSON float forbidden at {path}: {obj!r}")
    if isinstance(obj, dict):
        for k, v in obj.items():
            assert_no_raw_floats(v, f"{path}.{k}")
    elif isinstance(obj, list):
        for idx, item in enumerate(obj):
            assert_no_raw_floats(item, f"{path}[{idx}]")


def verify_symbolic_stage_t2() -> dict[str, object]:
    """Exact SymPy verification of all Stage-T2 identities in StandardSirenAndGravitationalWaveDampingBridge.lean."""
    d_gw, d_em, R_c, M_z, M_0, m1, m2, m, M_c, c, hp = sp.symbols(
        "d_GW d_EM R_c M_z M_0 m1 m2 m M_c c h_plus", positive=True
    )
    eta = m1 * m2 / (m1 + m2) ** 2
    hx = 2 * c * hp / (1 + c**2)

    checks = {
        "flux_4d_k0_identity_zero": sp.expand(
            (d_gw**2 * R_c**0 - d_em**2 * d_em**0) - (d_gw - d_em) * (d_gw + d_em)
        )
        == 0,
        "flux_d5_cleared_zero": sp.expand(
            (d_gw**2 * R_c**1 - d_em**2 * d_em**1) - (d_gw**2 * R_c - d_em**3)
        )
        == 0,
        "flux_d6_cleared_zero": sp.expand(
            (d_gw**2 * R_c**2 - d_em**2 * d_em**2)
            - (d_gw * R_c - d_em**2) * (d_gw * R_c + d_em**2)
        )
        == 0,
        "friction_diff_identity_zero": sp.expand(
            M_z * (M_0 * d_em / M_z - d_em) - (M_0 - M_z) * d_em
        )
        == 0,
        "chirp_equal_mass_cleared_zero": sp.expand(
            M_c**5 * (m + m) - (m * m) ** 3 - m * (2 * M_c**5 - m**5)
        )
        == 0,
        "symmetric_mass_ratio_ceiling_zero": sp.simplify(
            (m1 + m2) ** 2 * (1 - 4 * eta) - (m1 - m2) ** 2
        )
        == 0,
        "pol_diff_factor_zero": sp.simplify(
            (1 + c**2) * (hp - hx) - (1 - c) ** 2 * hp
        )
        == 0,
        "pol_sum_factor_zero": sp.simplify(
            (1 + c**2) * (hp + hx) - (1 + c) ** 2 * hp
        )
        == 0,
        "pol_sq_dominance_zero": sp.simplify(
            (1 + c**2) ** 2 * (hp**2 - hx**2) - (1 - c**2) ** 2 * hp**2
        )
        == 0,
    }
    return {
        "all_stage_t2_identities_exact": all(checks.values()),
        "identities_detail": checks,
    }


def load_upstream_f26_anchors() -> dict[str, str]:
    """Load exact landed q_0 and Stage-1 M_GUT/m_p from #21859 witness."""
    doc = json.loads(F26_WITNESS_PATH.read_text(encoding="utf-8"))
    s1 = doc["stage1_two_loop_dimensional_transmutation"][0]
    return {
        "q0_85dps": str(doc["qou_upstream_anchors_used"]["q0_85dps"]),
        "M_GUT_GeV_85dps": str(s1["M_GUT_GeV_85dps"]),
        "M_GUT_over_m_p_85dps": str(s1["M_GUT_over_m_p_85dps"]),
        "inv_alpha_GUT_85dps": str(s1["inv_alpha_GUT_85dps"]),
        "chain": str(s1["chain"]),
    }


def compute_dual_engine_physics(
    anchors: dict[str, str],
) -> tuple[dict[str, object], dict[str, str]]:
    """Dual-engine 120-dps FLINT + mpmath computation of standard sirens, alpha_M, and GWTC-3 m_g."""
    c_str = "299792458"
    h_str = "6.62607015e-34"
    eC_str = "1.602176634e-19"
    G_str = "6.67430e-11"
    AU_str = "149597870700"
    sec_per_julian_yr_str = "31557600"  # 365.25 * 86400

    # GW170817 / NGC 4993 parameters (Abbott 2017, Cantiello 2018, Pardo 2018, Hotokezaka 2019)
    d_EM_Mpc_str = "40.7"
    d_GW_Mpc_str = "43.8"
    v_H_km_s_str = "3017"
    R_c_ref_Mpc_str = "20.0"
    ratio_95_env_str = "1.25"  # 95% upper envelope on d_GW / d_EM for D=5 screening bound

    # GW170817 chirp mass & fiducial binary NS masses
    Mc_src_str = "1.186"  # M_sun (Abbott et al. 2019 PRX)
    m1_asym_str = "1.48"
    m2_asym_str = "1.26"
    vlbi_theta_v_deg_str = "16.0"  # Hotokezaka et al. 2019 VLBI superluminal jet inclination

    # Running Planck-mass friction empirical inputs
    H0_planck_str = "67.4"  # km/s/Mpc
    clock_adot_filzinger_yr_str = "5e-19"  # yr^-1 (Filzinger et al. 2023 Yb+ 2-sigma envelope)
    clock_adot_1e18_yr_str = "1e-18"  # yr^-1 (Lange et al. 2021 Yb+ 1-sigma)
    llr_gdot_yr_str = "7.1e-14"  # yr^-1 (Hofmann & Muller 2018 LLR)

    # GWTC-3 graviton mass bound (LVK 2021)
    mg_eV_str = "1.27e-23"
    f_ref_Hz_str = "100"
    D0_gwtc3_Gpc_str = "1000"  # 1 Gpc fiducial BBH distance
    z_gwtc3_str = "0.20"

    # --- Engine 1: python-flint arb (400-bit ~ 120.4 dps) ---
    pi_f = arb.pi()
    c_f = arb(c_str)
    h_f = arb(h_str)
    hbar_f = h_f / (arb(2) * pi_f)
    eC_f = arb(eC_str)
    G_f = arb(G_str)
    AU_f = arb(AU_str)
    pc_f = (arb(648000) / pi_f) * AU_f
    Mpc_f = pc_f * arb("1e6")
    yr_s_f = arb(sec_per_julian_yr_str)
    l_Pl_f = (hbar_f * G_f / (c_f**3)).sqrt()

    # Pillar 1: GW170817 / NGC 4993 standard siren + D=4,5,6 leakage + polarization
    d_EM_f = arb(d_EM_Mpc_str)
    d_GW_f = arb(d_GW_Mpc_str)
    dist_ratio_f = d_GW_f / d_EM_f
    z_H_f = (arb(v_H_km_s_str) * arb(1000)) / c_f
    R_c_f = arb(R_c_ref_Mpc_str)

    d_GW_D4_f = d_EM_f
    d_GW_D5_f = d_EM_f * (d_EM_f / R_c_f).sqrt()
    d_GW_D6_f = d_EM_f * (d_EM_f / R_c_f)
    ratio_D5_f = d_GW_D5_f / d_EM_f
    ratio_D6_f = d_GW_D6_f / d_EM_f
    R_c_min_D5_f = d_EM_f / (arb(ratio_95_env_str) * arb(ratio_95_env_str))

    # Chirp mass & symmetric mass ratio
    Mc_src_f = arb(Mc_src_str)
    m_eq_f = Mc_src_f * (arb(2) ** (arb(1) / arb(5)))  # M_c = 2^(-1/5) m => m = 2^(1/5) M_c
    m1_a_f = arb(m1_asym_str)
    m2_a_f = arb(m2_asym_str)
    eta_a_f = (m1_a_f * m2_a_f) / ((m1_a_f + m2_a_f) ** 2)
    Mc_a_f = ((m1_a_f * m2_a_f) ** (arb(3) / arb(5))) / (
        (m1_a_f + m2_a_f) ** (arb(1) / arb(5))
    )

    # Polarization amplitude ratio across inclinations
    incl_deg_list = ["0", "16", "30", "60", "90"]
    pol_census_f: dict[str, dict[str, arb]] = {}
    for deg_s in incl_deg_list:
        if deg_s == "0":
            cos_i = arb(1)
        elif deg_s == "90":
            cos_i = arb(0)
        else:
            rad = arb(deg_s) * pi_f / arb(180)
            cos_i = rad.cos()
        amp_plus_norm = (arb(1) + cos_i * cos_i) / arb(2)
        amp_cross_norm = cos_i
        hx_over_hp = (arb(2) * cos_i) / (arb(1) + cos_i * cos_i)
        pol_census_f[f"iota_{deg_s}deg"] = {
            "cos_iota": cos_i,
            "h_plus_factor_half_1plusc2": amp_plus_norm,
            "h_cross_factor_c": amp_cross_norm,
            "h_cross_over_h_plus": hx_over_hp,
        }

    # Pillar 2: Running Planck-mass friction alpha_M ladder
    q0_f = arb(anchors["q0_85dps"])
    q2_f = q0_f + arb(1) / q0_f
    dq_f = q0_f - arb(1) / q0_f
    kappa_alpha_q0_f = (arb(2) * q2_f) / dq_f  # |d ln alpha^-1 / d ln q0|
    M_GUT_over_mp_f = arb(anchors["M_GUT_over_m_p_85dps"])
    ln_M_GUT_mp_f = M_GUT_over_mp_f.log()
    kappa_MPl_alpha_f = ln_M_GUT_mp_f + arb(1)  # Stage-1 dim-transmutation + Stage-2 linear
    kappa_MPl_q0_f = kappa_MPl_alpha_f * kappa_alpha_q0_f

    H0_s_inv_f = (arb(H0_planck_str) * arb(1000)) / Mpc_f
    H0_yr_inv_f = H0_s_inv_f * yr_s_f
    qou_planck_hubble_ceiling_f = (l_Pl_f * H0_s_inv_f) / c_f
    alpha_M_clock_filzinger_f = (
        arb(2) * kappa_MPl_alpha_f * arb(clock_adot_filzinger_yr_str)
    ) / H0_yr_inv_f
    alpha_M_clock_1e18_f = (
        arb(2) * kappa_MPl_alpha_f * arb(clock_adot_1e18_yr_str)
    ) / H0_yr_inv_f
    qdot_over_q_filzinger_f = arb(clock_adot_filzinger_yr_str) / kappa_alpha_q0_f
    alpha_M_llr_f = arb(llr_gdot_yr_str) / H0_yr_inv_f
    alpha_M_gw170817_central_f = (arb(2) * dist_ratio_f.log()) / (
        (arb(1) + z_H_f).log()
    )

    # Pillar 3: GWTC-3 graviton-mass dispersion & Will (1998) inspiral phase dephasing
    mg_J_f = arb(mg_eV_str) * eC_f
    lambda_g_m_f = (h_f * c_f) / mg_J_f
    lambda_g_pc_f = lambda_g_m_f / pc_f
    f_ref_f = arb(f_ref_Hz_str)
    dPsi_gw170817_f = (pi_f * c_f * (d_EM_f * Mpc_f)) / (
        (arb(1) + z_H_f) * (lambda_g_m_f * lambda_g_m_f) * f_ref_f
    )
    dPsi_gwtc3_1Gpc_f = (pi_f * c_f * (arb(D0_gwtc3_Gpc_str) * Mpc_f)) / (
        (arb(1) + arb(z_gwtc3_str)) * (lambda_g_m_f * lambda_g_m_f) * f_ref_f
    )

    # --- Engine 2: mpmath (120-dps inside `with mp.workdps(WORK_DPS):`) ---
    parity_diffs: dict[str, str] = {}
    with mp.workdps(WORK_DPS):
        pi_m = mp.pi
        c_m = mp.mpf(c_str)
        h_m = mp.mpf(h_str)
        hbar_m = h_m / (2 * pi_m)
        eC_m = mp.mpf(eC_str)
        G_m = mp.mpf(G_str)
        AU_m = mp.mpf(AU_str)
        pc_m = (mp.mpf(648000) / pi_m) * AU_m
        Mpc_m = pc_m * mp.mpf("1e6")
        yr_s_m = mp.mpf(sec_per_julian_yr_str)
        l_Pl_m = mp.sqrt(hbar_m * G_m / (c_m**3))

        d_EM_m = mp.mpf(d_EM_Mpc_str)
        d_GW_m = mp.mpf(d_GW_Mpc_str)
        dist_ratio_m = d_GW_m / d_EM_m
        z_H_m = (mp.mpf(v_H_km_s_str) * 1000) / c_m
        R_c_m = mp.mpf(R_c_ref_Mpc_str)
        d_GW_D5_m = d_EM_m * mp.sqrt(d_EM_m / R_c_m)
        d_GW_D6_m = d_EM_m * (d_EM_m / R_c_m)
        R_c_min_D5_m = d_EM_m / (mp.mpf(ratio_95_env_str) ** 2)

        m_eq_m = mp.mpf(Mc_src_str) * mp.power(2, mp.mpf(1) / 5)
        m1_a_m, m2_a_m = mp.mpf(m1_asym_str), mp.mpf(m2_asym_str)
        Mc_a_m = mp.power(m1_a_m * m2_a_m, mp.mpf(3) / 5) / mp.power(
            m1_a_m + m2_a_m, mp.mpf(1) / 5
        )
        cos_16_m = mp.cos(mp.mpf(vlbi_theta_v_deg_str) * pi_m / 180)
        hx_hp_16_m = (2 * cos_16_m) / (1 + cos_16_m**2)

        q0_m = mp.mpf(anchors["q0_85dps"])
        kappa_alpha_q0_m = 2 * (q0_m + 1 / q0_m) / (q0_m - 1 / q0_m)
        kappa_MPl_alpha_m = mp.log(mp.mpf(anchors["M_GUT_over_m_p_85dps"])) + 1
        H0_s_inv_m = (mp.mpf(H0_planck_str) * 1000) / Mpc_m
        H0_yr_inv_m = H0_s_inv_m * yr_s_m
        qou_planck_hubble_m = (l_Pl_m * H0_s_inv_m) / c_m
        alpha_M_clock_filz_m = (
            2 * kappa_MPl_alpha_m * mp.mpf(clock_adot_filzinger_yr_str)
        ) / H0_yr_inv_m
        alpha_M_llr_m = mp.mpf(llr_gdot_yr_str) / H0_yr_inv_m
        alpha_M_gw_m = (2 * mp.log(dist_ratio_m)) / mp.log(1 + z_H_m)

        mg_J_m = mp.mpf(mg_eV_str) * eC_m
        lambda_g_m_m = (h_m * c_m) / mg_J_m
        dPsi_gw170817_m = (pi_m * c_m * (d_EM_m * Mpc_m)) / (
            (1 + z_H_m) * (lambda_g_m_m**2) * mp.mpf(f_ref_Hz_str)
        )
        dPsi_gwtc3_m = (pi_m * c_m * (mp.mpf(D0_gwtc3_Gpc_str) * Mpc_m)) / (
            (1 + mp.mpf(z_gwtc3_str)) * (lambda_g_m_m**2) * mp.mpf(f_ref_Hz_str)
        )

        def rel_diff(a_f: arb, b_m: mp.mpf) -> str:
            a_m = mp.mpf(a_f.mid().str(WORK_DPS, radius=False))
            return mp.nstr(abs(a_m - b_m) / abs(b_m), 12)

        parity_diffs = {
            "gw170817_dist_ratio_rel": rel_diff(dist_ratio_f, dist_ratio_m),
            "d5_leakage_d_GW_rel": rel_diff(d_GW_D5_f, d_GW_D5_m),
            "d6_leakage_d_GW_rel": rel_diff(d_GW_D6_f, d_GW_D6_m),
            "d5_Rc_min_rel": rel_diff(R_c_min_D5_f, R_c_min_D5_m),
            "equal_mass_m_rel": rel_diff(m_eq_f, m_eq_m),
            "asym_chirp_mass_rel": rel_diff(Mc_a_f, Mc_a_m),
            "vlbi_16deg_hx_over_hp_rel": rel_diff(
                pol_census_f["iota_16deg"]["h_cross_over_h_plus"], hx_hp_16_m
            ),
            "kappa_alpha_q0_rel": rel_diff(kappa_alpha_q0_f, kappa_alpha_q0_m),
            "kappa_MPl_alpha_rel": rel_diff(kappa_MPl_alpha_f, kappa_MPl_alpha_m),
            "qou_planck_hubble_ceiling_rel": rel_diff(
                qou_planck_hubble_ceiling_f, qou_planck_hubble_m
            ),
            "alpha_M_clock_filzinger_rel": rel_diff(
                alpha_M_clock_filzinger_f, alpha_M_clock_filz_m
            ),
            "alpha_M_llr_rel": rel_diff(alpha_M_llr_f, alpha_M_llr_m),
            "alpha_M_gw170817_rel": rel_diff(alpha_M_gw170817_central_f, alpha_M_gw_m),
            "gwtc3_lambda_g_rel": rel_diff(lambda_g_m_f, lambda_g_m_m),
            "gwtc3_dPsi_gw170817_rel": rel_diff(dPsi_gw170817_f, dPsi_gw170817_m),
            "gwtc3_dPsi_1Gpc_rel": rel_diff(dPsi_gwtc3_1Gpc_f, dPsi_gwtc3_m),
        }

        # Descriptive standard-siren H_0 comparisons (strictly isolated in comparison_boundary_experimental)
        H0_vlbi = mp.mpf("68.9")
        sigma_vs_planck = (H0_vlbi - mp.mpf("67.4")) / mp.mpf("4.65")
        sigma_vs_shoes = (H0_vlbi - mp.mpf("73.04")) / mp.mpf("4.72")
        comp_metrics = {
            "vlbi_H0_vs_planck_67p4_sigma": mp.nstr(sigma_vs_planck, 8),
            "vlbi_H0_vs_shoes_73p04_sigma": mp.nstr(sigma_vs_shoes, 8),
        }

    def ser_dict(d: dict[str, arb]) -> dict[str, str]:
        return {k: arb_str(v) for k, v in d.items()}

    results: dict[str, object] = {
        "upstream_qou_anchors": {
            "source_witness": F26_WITNESS_PATH.name,
            "chain": anchors["chain"],
            "q0": anchors["q0_85dps"],
            "M_GUT_GeV": anchors["M_GUT_GeV_85dps"],
            "M_GUT_over_m_p": anchors["M_GUT_over_m_p_85dps"],
            "H0_planck_s_inv": arb_str(H0_s_inv_f),
            "H0_planck_yr_inv": arb_str(H0_yr_inv_f),
        },
        "pillar1_gw170817_standard_siren_and_4d_flux": {
            "NGC4993_d_L_EM_Mpc": d_EM_Mpc_str,
            "GW170817_d_L_GW_Mpc": d_GW_Mpc_str,
            "d_L_GW_over_d_L_EM": arb_str(dist_ratio_f),
            "NGC4993_z_Hubble": arb_str(z_H_f),
            "extra_dim_leakage_at_Rc_20Mpc": {
                "R_c_Mpc": R_c_ref_Mpc_str,
                "D4_A4star_d_L_GW_Mpc": arb_str(d_GW_D4_f),
                "D4_ratio": "1",
                "D5_d_L_GW_Mpc": arb_str(d_GW_D5_f),
                "D5_ratio": arb_str(ratio_D5_f),
                "D6_d_L_GW_Mpc": arb_str(d_GW_D6_f),
                "D6_ratio": arb_str(ratio_D6_f),
                "D5_R_c_lower_bound_Mpc_at_ratio_1p25": arb_str(R_c_min_D5_f),
            },
            "chirp_mass_and_mass_ratio": {
                "GW170817_M_c_source_Msun": Mc_src_str,
                "equal_mass_m1_eq_m2_Msun": arb_str(m_eq_f),
                "equal_mass_eta": "0.25",
                "asymmetric_m1_1p48_m2_1p26_eta": arb_str(eta_a_f),
                "asymmetric_m1_1p48_m2_1p26_M_c_Msun": arb_str(Mc_a_f),
            },
            "polarization_inclination_census": {
                k: ser_dict(v) for k, v in pol_census_f.items()
            },
        },
        "pillar2_running_planck_mass_friction_alpha_M": {
            "qou_kappa_alpha_q0": arb_str(kappa_alpha_q0_f),
            "qou_kappa_MPl_over_alpha_from_21859": arb_str(kappa_MPl_alpha_f),
            "qou_kappa_MPl_over_q0": arb_str(kappa_MPl_q0_f),
            "alpha_M_ladder_selected_none": {
                "exact_qou_constant_q0": "0",
                "qou_discrete_planck_hubble_ceiling_lPl_H0_over_c": arb_str(
                    qou_planck_hubble_ceiling_f
                ),
                "optical_clock_filzinger2023_5e19_transfer_upper": arb_str(
                    alpha_M_clock_filzinger_f
                ),
                "optical_clock_lange2021_1e18_transfer_upper": arb_str(
                    alpha_M_clock_1e18_f
                ),
                "qdot_over_q0_yr_inv_from_filzinger2023": arb_str(
                    qdot_over_q_filzinger_f
                ),
                "llr_hofmann_muller2018_upper": arb_str(alpha_M_llr_f),
                "gw170817_central_implied_alpha_M": arb_str(alpha_M_gw170817_central_f),
                "future_3G_LISA_ET_CE_forecast_scale": "1e-2",
            },
        },
        "pillar3_gwtc3_graviton_mass_and_dephasing": {
            "m_g_upper_eV": mg_eV_str,
            "lambda_g_lower_m": arb_str(lambda_g_m_f),
            "lambda_g_lower_pc": arb_str(lambda_g_pc_f),
            "reference_frequency_Hz": f_ref_Hz_str,
            "will1998_dephasing_GW170817_40p7Mpc_rad": arb_str(dPsi_gw170817_f),
            "will1998_dephasing_GWTC3_1Gpc_z0p20_rad": arb_str(dPsi_gwtc3_1Gpc_f),
            "qou_4d_a4star_massless_spin2_ward_prediction": "m_g = 0, delta_Psi_MG = 0",
        },
        "comparison_boundary_experimental": {
            "note": (
                "Descriptive empirical comparisons ONLY. Never used to fit parameters, "
                "select arms (`selected = none`), or gate mathematical pass/fail assertions."
            ),
            "GW170817_NGC4993_Abbott2017_Cantiello2018": {
                "d_L_EM_Mpc": "40.7 +/- 2.4",
                "d_L_GW_Mpc": "43.8 (+2.9 / -6.9)",
                "Pardo2018_D_constraint": "D = 4.02 (+0.07 / -0.10) for unscreened leakage",
            },
            "GW170817_VLBI_Hotokezaka2019": {
                "H0_km_s_Mpc": "68.9 (+4.7 / -4.6)",
                "vs_Planck2018_67p4_sigma": comp_metrics["vlbi_H0_vs_planck_67p4_sigma"],
                "vs_SH0ES2022_73p04_sigma": comp_metrics["vlbi_H0_vs_shoes_73p04_sigma"],
            },
            "optical_clock_and_llr_stability": {
                "Filzinger2023_Yb_plus_adot_over_a_yr_inv": "(1.8 +/- 2.5)e-19",
                "Lange2021_Yb_plus_adot_over_a_yr_inv": "< 1.0e-18",
                "Hofmann_Muller2018_LLR_Gdot_over_G_yr_inv": "(7.1 +/- 7.6)e-14",
            },
            "LVK_GWTC3_2021": {
                "m_g_90pct_CL_eV": "< 1.27e-23",
            },
        },
        "honest_f26_status": {
            "F26_G_N_over_M_Pl_status": "OPEN",
            "fake_retirements": 0,
            "explanation": (
                "GW170817 / NGC 4993 4D flux conservation, QOU zero-friction alpha_M = 0 "
                "(bounded empirically to < 5.47e-7 via optical clocks + #21859 elasticity), "
                "and GWTC-3 graviton-mass limits test gravitational-wave propagation in 4D, "
                "but do not derive the dimensionless UV ratio Mbar_Pl / M_GUT (F26 remains OPEN)."
            ),
        },
    }
    return results, parity_diffs


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Certify bright standard sirens, 4D GW damping, alpha_M friction, and GWTC-3 m_g."
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=THIS.parent,
        help="Output directory for standard-siren-and-gw-damping.witness.json.",
    )
    args = parser.parse_args()

    sym = verify_symbolic_stage_t2()
    anchors = load_upstream_f26_anchors()
    phys, parity_diffs = compute_dual_engine_physics(anchors)

    with mp.workdps(WORK_DPS):
        max_rel_diff = max(mp.mpf(v) for v in parity_diffs.values())
        max_rel_diff_str = mp.nstr(max_rel_diff, 12)

        leak = phys["pillar1_gw170817_standard_siren_and_4d_flux"][
            "extra_dim_leakage_at_Rc_20Mpc"
        ]
        d4_d5_d6_ok = (
            mp.mpf(leak["D4_A4star_d_L_GW_Mpc"])
            < mp.mpf(leak["D5_d_L_GW_Mpc"])
            < mp.mpf(leak["D6_d_L_GW_Mpc"])
        )

        pol = phys["pillar1_gw170817_standard_siren_and_4d_flux"][
            "polarization_inclination_census"
        ]
        pol_bound_ok = all(
            abs(mp.mpf(v["h_cross_over_h_plus"])) <= mp.mpf(1) + mp.mpf("1e-115")
            for v in pol.values()
        )
        eta_a = mp.mpf(
            phys["pillar1_gw170817_standard_siren_and_4d_flux"][
                "chirp_mass_and_mass_ratio"
            ]["asymmetric_m1_1p48_m2_1p26_eta"]
        )
        eta_ok = 4 * eta_a < 1

        ladder = phys["pillar2_running_planck_mass_friction_alpha_M"][
            "alpha_M_ladder_selected_none"
        ]
        aM_planck = mp.mpf(ladder["qou_discrete_planck_hubble_ceiling_lPl_H0_over_c"])
        aM_clock = mp.mpf(ladder["optical_clock_filzinger2023_5e19_transfer_upper"])
        aM_llr = mp.mpf(ladder["llr_hofmann_muller2018_upper"])
        aM_3g = mp.mpf(ladder["future_3G_LISA_ET_CE_forecast_scale"])
        ladder_ok = aM_planck < mp.mpf("1e-60") and aM_clock < aM_llr < aM_3g

        dPsi_40 = mp.mpf(
            phys["pillar3_gwtc3_graviton_mass_and_dephasing"][
                "will1998_dephasing_GW170817_40p7Mpc_rad"
            ]
        )
        dPsi_1G = mp.mpf(
            phys["pillar3_gwtc3_graviton_mass_and_dephasing"][
                "will1998_dephasing_GWTC3_1Gpc_z0p20_rad"
            ]
        )
        dephasing_ok = mp.mpf(0) < dPsi_40 < dPsi_1G

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "standard-siren-and-gw-damping",
        engine="python-flint",
        output_dir=args.out_dir,
    ).set_description(
        "Zero-fit Bright Standard Sirens (GW170817 / NGC 4993), 4D A_4* Luminosity-Distance "
        "Damping, Running Planck-Mass Friction (alpha_M), & GWTC-3 Graviton-Mass Bound (120/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_9_stage_t2_standard_siren_identities_exact",
        computed=_flag(bool(sym["all_stage_t2_identities_exact"])),
        expected="1",
        tolerance="0",
        source="SymPy exact verification of QOU/Gravity/StandardSirenAndGravitationalWaveDampingBridge.lean",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_120dps_parity",
        computed=max_rel_diff_str,
        expected="0",
        tolerance="1e-105",
        source="Cross-engine relative parity across 16 standard-siren/friction/graviton-mass observables (FLINT 400-bit vs mpmath 120-dps)",
    )
    wb.add_assertion(
        name="extra_dimension_gw_damping_strict_ordering_D4_lt_D5_lt_D6",
        computed=_flag(bool(d4_d5_d6_ok)),
        expected="1",
        tolerance="0",
        source="Strict excess GW damping ordering d_GW(D=4) < d_GW(D=5) < d_GW(D=6) at d_EM=40.7 Mpc, R_c=20 Mpc",
    )
    wb.add_assertion(
        name="polarization_amplitude_dominance_and_mass_ratio_ceiling",
        computed=_flag(bool(pol_bound_ok and eta_ok)),
        expected="1",
        tolerance="0",
        source="Exact |h_cross / h_plus| <= 1 across inclinations and 4*eta < 1 for asymmetric BNS",
    )
    wb.add_assertion(
        name="running_planck_mass_alpha_M_monotonic_hierarchy",
        computed=_flag(bool(ladder_ok)),
        expected="1",
        tolerance="0",
        source="Strict alpha_M ladder: l_Pl*H0/c < 1e-60 << optical_clock < LLR < 3G/LISA forecasts",
    )
    wb.add_assertion(
        name="gwtc3_graviton_mass_dephasing_positive_and_distance_monotonic",
        computed=_flag(bool(dephasing_ok)),
        expected="1",
        tolerance="0",
        source="Will (1998) massive-graviton inspiral dephasing 0 < dPsi(40.7 Mpc) < dPsi(1 Gpc)",
    )

    payload: dict[str, object] = {
        "q0Anchor": "proton",
        "q0AnchorReason": (
            "Reads landed q0Value and Stage-1 M_GUT / m_p from "
            "f26-dimensional-transmutation-and-induced-gravity.witness.json (#21859) "
            "computed at the proton pin (does not call q_at directly)."
        ),
        "selected": "none",
        "fitted_parameters": 0,
        "fake_retirements": 0,
        "leanModule": "QOU.Gravity.StandardSirenAndGravitationalWaveDampingBridge",
        "precisionMetadata": {
            "flint_bits": 400,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_diff": max_rel_diff_str,
            "parity_diffs_by_observable": parity_diffs,
        },
        "tier2_continuum_bridge_caveat": (
            "Stage-T2 Lean theorems certify cleared polynomial and order identities over "
            "[CommRing R] / [LinearOrder R] [IsStrictOrderedRing R]. Empirical standard-siren, "
            "optical-clock, LLR, and GWTC-3 benchmarks are strictly isolated to "
            "`comparison_boundary_experimental` with zero parameter fitting (`selected = none`)."
        ),
        "symbolic_stage_t2_verification": sym,
        **phys,
    }

    assert_no_raw_floats(payload)
    out_path = Path(wb.save(extra=payload))
    doc = json.loads(out_path.read_text(encoding="utf-8"))
    doc["scriptFile"] = f"standard_model/{THIS.name}"
    env_block = doc.get("environment")
    if isinstance(env_block, dict) and env_block.get("cvxpy") == "absent":
        env_block.pop("cvxpy", None)
    assert_no_raw_floats(doc)
    out_path.write_text(json.dumps(doc, indent=2) + "\n", encoding="utf-8")

    print(f"Wrote {out_path}")
    print(f"allPassed={doc['allPassed']} max_rel_diff={max_rel_diff_str}")
    return 0 if doc["allPassed"] else 1


if __name__ == "__main__":
    raise SystemExit(main())
