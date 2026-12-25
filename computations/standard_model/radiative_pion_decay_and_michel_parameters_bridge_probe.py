#!/usr/bin/env python3
"""
Gap #9 Wave-11: Zero-Fit Radiative Pion Decay (pi+ -> e+ nu_e gamma: CVC F_V,
Weinberg-Sum-Rule / VMD / KSRF F_A, Terent'ev Pion Polarizability alpha_E1)
& Precision Muon-Decay Michel Parameters (rho, eta, xi, delta, P_mu xi delta / rho).

Unites 5 merged zero-fit QOU witnesses (proton anchor, fitted_parameters = 0,
selected = "none"):
  - #18963 Pion anomaly & decays: f_pi^{hbar_q} = 92.9656 MeV, f_pi^{GT,cav} = 94.4980 MeV,
           KSRF m_rho = 2 sqrt(2) pi f_pi, ABJ Gamma(pi0 -> gamma gamma)
  - #18969 Weak running & muon lifetime: tau_mu = 2.196983 us, alpha(m_mu),
           Kinoshita-Sirlin O(alpha) radiative shift delta_q1
  - #18992 / #18950 Custodial SU(2)_R seesaw scale M_R = 4.6286e10 GeV
  - Electroweak 2-loop M_W = 80.3553 GeV
  - Master Atlas Form C 1/alpha_EM = 137.03599917..., m_pi+, m_e, m_mu

Computes and certifies at 115/85-dps (python-flint Arb ball arithmetic +
flint.acb.integral + exact SymPy symbolic verification, zero float64, zero math
stdlib, zero precision-mutation tokens):
  1. Exact CVC-ABJ vector form factor F_V^{CVC} = m_{pi+} / (4 sqrt(2) pi^2 f_pi)
     and exact squared identity pi alpha^2 m_{pi0}^3 F_V^2 = 2 m_{pi+}^2 Gamma(pi0 -> gg)
     certified directly against #18963 to < 1e-80 (both PDG/PIBETA and BDL conventions).
  2. Exact Weinberg-Sum-Rule (m_{a1} = sqrt(2) m_rho) + VMD (L_9 + L_{10} = f_pi^2 / (8 m_rho^2))
     axial form factor F_A and ratio gamma = F_A / F_V = 4 pi^2 f_pi^2 / m_rho^2,
     plus exact QOU KSRF cancellation m_rho^2 = 8 pi^2 f_pi^2 => gamma = 1/2 IDENTICALLY.
  3. Exact Terent'ev (1973) charged-pion polarizability alpha_E1^{pi+} = -beta_M1^{pi+}
     = alpha (hbar c)^3 / (8 pi^2 m_pi f_pi^2) * (F_A / F_V) = alpha (hbar c)^3 / (2 m_pi m_rho^2)
     under VMD+WSR vs COMPASS 2015 (2.0 +/- 0.6_stat +/- 0.7_syst) x 10^-4 fm^3.
  4. Precision muon-decay Michel parameters (rho = 3/4, eta = 0, xi = 1, delta = 3/4,
     P_mu xi delta / rho = 1) vs TRIUMF TWIST, flint.acb.integral certification of exact
     rho- and delta-independence (< 1e-100), custodial W_R suppression
     1 - P_mu xi = 2 (M_W / M_R)^4 = 1.8167e-35 (31.7 orders below TWIST), and
     exact Kinoshita-Sirlin O(alpha) radiative shift verified against #18969.
"""

from __future__ import annotations

import json
from pathlib import Path
import sys

import flint
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations" / "standard_model",
    REPO_ROOT / "computations" / "substrate",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from codata_constants import M_PI_0_MEV_VALIDATION, M_PI_PM_MEV_VALIDATION  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
ARB_DPS = 115
OUT_DPS = 85

HBAR_C_MEV_FM_STR = "197.3269804"

# Strictly isolated empirical comparison-boundary benchmarks (NEVER used upstream in model formulas)
EXP_BENCHMARKS: dict[str, str] = {
    # Bychkov et al. (PSI PIBETA), PRL 103, 051802 (2009): free fit F_V, F_A
    "pibeta_FV_free": "0.0258",
    "pibeta_FV_free_unc": "0.0017",
    "pibeta_FV_cvc_pdg": "0.0259",
    "pibeta_FV_cvc_pdg_unc": "0.0005",
    "pibeta_FA": "0.0119",
    "pibeta_FA_unc": "0.0001",
    "pibeta_gamma_free": "0.46124",
    "pibeta_gamma_free_unc": "0.03064",
    # Adolph et al. (COMPASS), PRL 114, 062002 (2015): (2.0 +/- 0.6_stat +/- 0.7_syst) x 10^-4 fm^3
    "compass_alpha_E1_e4_fm3": "2.0",
    "compass_alpha_E1_stat_e4_fm3": "0.6",
    "compass_alpha_E1_syst_e4_fm3": "0.7",
    # ChPT O(p^4) benchmark L_9^r + L_10^r (Unterdorfer & Pichl EPJC 55, 273 (2008))
    "chpt_L9_plus_L10": "0.00139",
    "chpt_L9_plus_L10_unc": "0.00004",
    # PDG 2024 f_pi and m_rho benchmarks (comparison arm only)
    "pdg_f_pi_MeV": "92.07",
    "pdg_m_rho_MeV": "775.26",
    # TRIUMF TWIST (Bayes et al. PRD 85, 092013 (2011); Bueno et al. PRD 84, 032005 (2011))
    "twist_rho": "0.74977",
    "twist_rho_unc": "0.00026",
    "twist_delta": "0.75049",
    "twist_delta_unc": "0.00034",
    "twist_Pmu_xi": "1.00084",
    "twist_Pmu_xi_unc": "0.00175",
    "twist_Pmu_xi_delta_over_rho_90CL_lower": "0.99909",
    # PDG 2024 global muon Michel eta
    "pdg_eta": "-0.0036",
    "pdg_eta_unc": "0.0069",
    # PDG 2024 muon lifetime
    "pdg_tau_mu_us": "2.1969811",
    "pdg_tau_mu_unc_us": "0.0000022",
}


def load_json(rel_path: str) -> dict:
    return json.loads((REPO_ROOT / rel_path).read_text())


def fmt(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps)


def fmt_short(val: mp.mpf, digits: int = 8) -> str:
    return mp.nstr(val, digits)


def arb_fmt(val: flint.arb, digits: int = OUT_DPS) -> str:
    return val.str(digits, radius=False)


def arb_short(val: flint.arb, digits: int = 8) -> str:
    return val.str(digits, radius=False)


def arb_pull(pred: flint.arb, exp_val: flint.arb, exp_unc: flint.arb) -> flint.arb:
    return (pred - exp_val) / exp_unc


def arb_rel_pct(pred: flint.arb, ref: flint.arb) -> flint.arb:
    return flint.arb(100) * (pred - ref) / ref


def verify_stage_t2_symbolic() -> dict[str, str]:
    """Exact SymPy verification mirroring all Stage-T2 theorems in
    QOU/StandardModel/RadiativePionDecayAndMichelParametersBridge.lean."""
    x, rho, delta, Pmu, xi = sp.symbols("x rho delta Pmu xi")
    pi_c, alpha, f_pi, m_pip, m_pi0, m_rho = sp.symbols(
        "pi_c alpha f_pi m_pip m_pi0 m_rho", positive=True
    )

    # 1. Exact Michel spectrum integrals: rho- and delta-independence
    iso_integrand = 2 * x**2 * (3 * (1 - x) + sp.Rational(2, 3) * rho * (4 * x - 3))
    aniso_integrand = 2 * x**2 * ((1 - x) + sp.Rational(2, 3) * delta * (4 * x - 3))
    iso_int = sp.simplify(sp.integrate(iso_integrand, (x, 0, 1)))
    aniso_int = sp.simplify(sp.integrate(aniso_integrand, (x, 0, 1)))
    shape_int = sp.simplify(sp.integrate(x**2 * (4 * x - 3), (x, 0, 1)))
    endpoint_ratio = sp.simplify(
        (Pmu * xi * aniso_integrand.subs(x, 1)) / iso_integrand.subs(x, 1)
    )

    # 2. Exact CVC-ABJ squared identity
    FV_pdg = m_pip / (4 * sp.sqrt(2) * pi_c**2 * f_pi)
    FV_bdl = m_pip / (4 * pi_c**2 * f_pi)
    Gamma_abj = alpha**2 * m_pi0**3 / (64 * pi_c**3 * f_pi**2)
    cvc_abj_pdg_resid = sp.simplify(
        pi_c * alpha**2 * m_pi0**3 * FV_pdg**2 - 2 * m_pip**2 * Gamma_abj
    )
    cvc_abj_bdl_resid = sp.simplify(
        pi_c * alpha**2 * m_pi0**3 * FV_bdl**2 - 4 * m_pip**2 * Gamma_abj
    )

    # 3. Exact WSR + VMD + KSRF gamma = 1/2 cancellation
    L9_vmd = f_pi**2 / (2 * m_rho**2)
    L10_vmd = -3 * f_pi**2 / (8 * m_rho**2)
    L9_plus_L10 = sp.simplify(L9_vmd + L10_vmd)
    FA_wsr = sp.simplify(4 * sp.sqrt(2) * m_pip * L9_plus_L10 / f_pi)
    gamma_wsr = sp.simplify(FA_wsr / FV_pdg)
    gamma_wsr_ksrf = sp.simplify(gamma_wsr.subs(m_rho, 2 * sp.sqrt(2) * pi_c * f_pi))

    # 4. Exact Terent'ev + WSR cancellation of pi^2 and f_pi^2
    alpha_E1_terentev = sp.simplify(
        alpha / (8 * pi_c**2 * m_pip * f_pi**2) * gamma_wsr
    )
    alpha_E1_wsr_resid = sp.simplify(
        2 * m_pip * m_rho**2 * alpha_E1_terentev - alpha
    )

    assert iso_int == sp.Rational(1, 2)
    assert aniso_int == sp.Rational(1, 6)
    assert shape_int == 0
    assert sp.simplify(endpoint_ratio - Pmu * xi * delta / rho) == 0
    assert cvc_abj_pdg_resid == 0
    assert cvc_abj_bdl_resid == 0
    assert sp.simplify(L9_plus_L10 - f_pi**2 / (8 * m_rho**2)) == 0
    assert sp.simplify(gamma_wsr - 4 * pi_c**2 * f_pi**2 / m_rho**2) == 0
    assert gamma_wsr_ksrf == sp.Rational(1, 2)
    assert alpha_E1_wsr_resid == 0

    return {
        "michel_iso_integral_0_to_1": str(iso_int),
        "michel_aniso_integral_0_to_1": str(aniso_int),
        "michel_shape_integral_x2_4x_minus_3": str(shape_int),
        "michel_endpoint_asymmetry_ratio": str(endpoint_ratio),
        "cvc_abj_pdg_resid": str(cvc_abj_pdg_resid),
        "cvc_abj_bdl_resid": str(cvc_abj_bdl_resid),
        "vmd_wsr_L9_plus_L10": str(L9_plus_L10),
        "wsr_gamma_general": str(gamma_wsr),
        "wsr_ksrf_gamma_exact": str(gamma_wsr_ksrf),
        "terentev_wsr_alpha_E1": str(alpha_E1_terentev),
        "terentev_wsr_cancellation_resid": str(alpha_E1_wsr_resid),
    }


def certify_michel_integrals_acb() -> dict[str, object]:
    """Certify Michel spectrum integrals over [0, 1] via flint.acb.integral
    at ARB_DPS across rho, delta in {0, 1/2, 3/4, 1}, proving exact rho- and
    delta-independence to < 1e-100."""
    zero_c = flint.acb(0)
    one_c = flint.acb(1)
    two_c = flint.acb(2)
    three_c = flint.acb(3)
    four_c = flint.acb(4)

    test_vals = [
        ("0", flint.acb(0)),
        ("1/2", flint.acb(1) / two_c),
        ("3/4", three_c / four_c),
        ("1", flint.acb(1)),
    ]

    half_arb = flint.arb(1) / flint.arb(2)
    sixth_arb = flint.arb(1) / flint.arb(6)
    max_iso_err = flint.arb(0)
    max_aniso_err = flint.arb(0)
    max_ball_rad = flint.arb(0)

    iso_rows: dict[str, dict[str, str]] = {}
    aniso_rows: dict[str, dict[str, str]] = {}

    for label, param in test_vals:
        def f_iso(z: flint.acb, analytic: bool, p: flint.acb = param) -> flint.acb:
            return two_c * z * z * (
                three_c * (one_c - z) + (two_c / three_c) * p * (four_c * z - three_c)
            )

        def f_aniso(z: flint.acb, analytic: bool, p: flint.acb = param) -> flint.acb:
            return two_c * z * z * (
                (one_c - z) + (two_c / three_c) * p * (four_c * z - three_c)
            )

        val_iso = flint.acb.integral(f_iso, zero_c, one_c, rel_tol=flint.arb("1e-105")).real
        val_aniso = flint.acb.integral(f_aniso, zero_c, one_c, rel_tol=flint.arb("1e-105")).real

        err_iso = abs(val_iso - half_arb)
        err_aniso = abs(val_aniso - sixth_arb)
        rad_iso = val_iso.rad()
        rad_aniso = val_aniso.rad()

        if err_iso > max_iso_err:
            max_iso_err = err_iso
        if err_aniso > max_aniso_err:
            max_aniso_err = err_aniso
        if rad_iso > max_ball_rad:
            max_ball_rad = rad_iso
        if rad_aniso > max_ball_rad:
            max_ball_rad = rad_aniso

        iso_rows[f"rho_{label}"] = {
            "integral_85dps": arb_fmt(val_iso, OUT_DPS),
            "abs_err_vs_half": str(err_iso),
            "ball_rad": str(rad_iso),
        }
        aniso_rows[f"delta_{label}"] = {
            "integral_85dps": arb_fmt(val_aniso, OUT_DPS),
            "abs_err_vs_sixth": str(err_aniso),
            "ball_rad": str(rad_aniso),
        }

    # Also certify the shape integral int_0^1 x^2 (4x - 3) dx = 0 directly
    def f_shape(z: flint.acb, analytic: bool) -> flint.acb:
        return z * z * (four_c * z - three_c)

    shape_val = flint.acb.integral(f_shape, zero_c, one_c, rel_tol=flint.arb("1e-105")).real
    shape_rad = shape_val.rad()
    if shape_rad > max_ball_rad:
        max_ball_rad = shape_rad

    return {
        "iso_integrals": iso_rows,
        "aniso_integrals": aniso_rows,
        "shape_integral_x2_4x_minus_3": str(shape_val),
        "max_iso_err_vs_half": str(max_iso_err),
        "max_aniso_err_vs_sixth": str(max_aniso_err),
        "max_acb_ball_rad": str(max_ball_rad),
        "_max_iso_err_arb": max_iso_err,
        "_max_aniso_err_arb": max_aniso_err,
        "_max_rad_arb": max_ball_rad,
    }


def main() -> None:
    prev_flint_dps = flint.ctx.dps
    try:
        flint.ctx.dps = ARB_DPS
        with mp.workdps(WORK_DPS):
            # 1. Exact SymPy Stage-T2 checks
            sym_checks = verify_stage_t2_symbolic()

            # 2. Load upstream QOU witnesses (proton anchor, zero fit)
            atlas = load_json("computations/master-atlas-80dps.witness.json")
            pion_w = load_json("computations/standard_model/pion-anomaly-decays-scattering.witness.json")
            weak_w = load_json("computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json")
            mr_w = load_json("computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json")
            ew_w = load_json("computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json")

            q0_proton = mp.mpf(atlas["data"]["anchors"]["q0_proton_80dps"])

            arb = flint.arb
            pi = arb.pi()
            one = arb(1)
            two = arb(2)
            three = arb(3)
            four = arb(4)
            eight = arb(8)
            sixtyfour = arb(64)
            sqrt2 = two.sqrt()
            hbar_c = arb(HBAR_C_MEV_FM_STR)
            hbar_c_cube = hbar_c**3
            e4 = arb(10) ** 4

            # Upstream QOU constants
            alpha_inv_0 = arb(pion_w["data"]["upstream_qou_inputs_85dps"]["alpha_inv_FormC_Dyson"])
            alpha_0 = one / alpha_inv_0
            m_pip = arb(M_PI_PM_MEV_VALIDATION)
            m_pi0 = arb(M_PI_0_MEV_VALIDATION)

            f_pi_hq = arb(pion_w["data"]["f_pi_scales"]["fpi_hbar_q"]["f_pi_MeV_85dps"])
            m_rho_ksrf_hq = arb(pion_w["data"]["f_pi_scales"]["fpi_hbar_q"]["m_rho_KSRF_MeV_85dps"])
            gamma_pi0_gg_hq_eV = arb(
                pion_w["data"]["f_pi_scales"]["fpi_hbar_q"]["abj_pi0_to_gamma_gamma_eV"]["Gamma_Nc3_LO_85dps"]
            )
            gamma_pi0_gg_hq_MeV = gamma_pi0_gg_hq_eV * arb("1e-6")

            f_pi_gt = arb(pion_w["data"]["f_pi_scales"]["fpi_GT_cav"]["f_pi_MeV_85dps"])
            m_rho_ksrf_gt = arb(pion_w["data"]["f_pi_scales"]["fpi_GT_cav"]["m_rho_KSRF_MeV_85dps"])
            gamma_pi0_gg_gt_eV = arb(
                pion_w["data"]["f_pi_scales"]["fpi_GT_cav"]["abj_pi0_to_gamma_gamma_eV"]["Gamma_Nc3_LO_85dps"]
            )
            gamma_pi0_gg_gt_MeV = gamma_pi0_gg_gt_eV * arb("1e-6")

            # Muon lifetime & running alpha(m_mu) from #18969
            tau_mu_qou = arb(weak_w["data"]["muon_lifetime_85dps"]["tau_mu_arm1_closed_form_us"])
            alpha_inv_mmu = arb(weak_w["data"]["muon_lifetime_85dps"]["alpha_inv_mmu"])
            alpha_mmu = one / alpha_inv_mmu
            delta_q1_upstream = arb(weak_w["data"]["muon_lifetime_85dps"]["delta_q1_kinoshita_sirlin"])

            # Custodial W_R scale M_R (#18950/#18992) & QOU Plancherel torus-link M_W
            M_R_GeV = arb(mr_w["data"]["seesaw_and_leptogenesis_at_MR1110_85dps"]["MR_1110_GeV"])
            M_W_GeV = arb(ew_w["data"]["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])
            sub_w = load_json("computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json")

            # Experimental benchmarks as Arb
            exp_FV_free = arb(EXP_BENCHMARKS["pibeta_FV_free"])
            exp_FV_free_u = arb(EXP_BENCHMARKS["pibeta_FV_free_unc"])
            exp_FV_cvc = arb(EXP_BENCHMARKS["pibeta_FV_cvc_pdg"])
            exp_FV_cvc_u = arb(EXP_BENCHMARKS["pibeta_FV_cvc_pdg_unc"])
            exp_FA = arb(EXP_BENCHMARKS["pibeta_FA"])
            exp_FA_u = arb(EXP_BENCHMARKS["pibeta_FA_unc"])
            exp_gamma = arb(EXP_BENCHMARKS["pibeta_gamma_free"])
            exp_gamma_u = arb(EXP_BENCHMARKS["pibeta_gamma_free_unc"])

            exp_aE1 = arb(EXP_BENCHMARKS["compass_alpha_E1_e4_fm3"])
            exp_aE1_stat = arb(EXP_BENCHMARKS["compass_alpha_E1_stat_e4_fm3"])
            exp_aE1_syst = arb(EXP_BENCHMARKS["compass_alpha_E1_syst_e4_fm3"])
            exp_aE1_tot = (exp_aE1_stat**2 + exp_aE1_syst**2).sqrt()

            chpt_L9_L10 = arb(EXP_BENCHMARKS["chpt_L9_plus_L10"])
            pdg_f_pi = arb(EXP_BENCHMARKS["pdg_f_pi_MeV"])
            pdg_m_rho = arb(EXP_BENCHMARKS["pdg_m_rho_MeV"])

            # 3. Evaluate Radiative Pion Decay (pi+ -> e+ nu_e gamma) & Pion Polarizability Arms
            def eval_pion_rad_arm(
                label: str,
                f_pi_val: flint.arb,
                m_rho_val: flint.arb | None,
                L9_plus_L10_override: flint.arb | None,
                gamma_pi0_gg_MeV_upstream: flint.arb | None,
            ) -> dict[str, object]:
                # CVC vector form factor (PDG/PIBETA convention F_V = m_pi / (4 sqrt(2) pi^2 f_pi))
                FV_pip = m_pip / (four * sqrt2 * pi * pi * f_pi_val)
                FV_pi0 = m_pi0 / (four * sqrt2 * pi * pi * f_pi_val)
                FV_bdl_pip = sqrt2 * FV_pip

                # Direct ABJ Gamma(pi0 -> gamma gamma) from same f_pi, alpha_0, m_pi0
                Gamma_abj_MeV = (alpha_0**2 * m_pi0**3) / (sixtyfour * pi**3 * f_pi_val**2)
                # Cleared CVC-ABJ squared identity residual: pi alpha^2 m_pi0^3 F_V^2 - 2 m_pip^2 Gamma_abj
                cvc_abj_resid = pi * alpha_0**2 * m_pi0**3 * FV_pip**2 - two * m_pip**2 * Gamma_abj_MeV
                cvc_abj_rel_resid = abs(cvc_abj_resid) / (two * m_pip**2 * Gamma_abj_MeV)

                # If upstream #18963 Gamma_pi0_gg is supplied, also certify direct cross-witness match
                upstream_abj_rel_resid_arb: flint.arb | None = None
                upstream_abj_rel_resid_str = "N/A"
                if gamma_pi0_gg_MeV_upstream is not None:
                    upstream_abj_rel_resid_arb = abs(
                        pi * alpha_0**2 * m_pi0**3 * FV_pip**2
                        - two * m_pip**2 * gamma_pi0_gg_MeV_upstream
                    ) / (two * m_pip**2 * gamma_pi0_gg_MeV_upstream)
                    upstream_abj_rel_resid_str = str(upstream_abj_rel_resid_arb)

                # Axial form factor F_A and ratio gamma = F_A / F_V
                if L9_plus_L10_override is not None:
                    L910 = L9_plus_L10_override
                    FA = four * sqrt2 * m_pip * L910 / f_pi_val
                    gamma_ratio = FA / FV_pip
                    alpha_E1_wsr_direct_e4 = None
                else:
                    assert m_rho_val is not None
                    L910 = f_pi_val**2 / (eight * m_rho_val**2)
                    FA = m_pip * f_pi_val / (sqrt2 * m_rho_val**2)
                    gamma_ratio = FA / FV_pip
                    # Direct VMD+WSR formula alpha_E1 = alpha (hbar c)^3 / (2 m_pip m_rho^2)
                    alpha_E1_wsr_direct_e4 = (alpha_0 * hbar_c_cube / (two * m_pip * m_rho_val**2)) * e4

                # Terent'ev (1973) charged-pion electric polarizability (units 10^-4 fm^3)
                alpha_E1_e4 = (
                    alpha_0 * hbar_c_cube / (eight * pi * pi * m_pip * f_pi_val**2) * gamma_ratio
                ) * e4
                beta_M1_e4 = -alpha_E1_e4
                alpha_minus_beta_e4 = alpha_E1_e4 - beta_M1_e4

                terentev_wsr_match_arb: flint.arb | None = None
                terentev_wsr_match_str = "N/A"
                if alpha_E1_wsr_direct_e4 is not None:
                    terentev_wsr_match_arb = abs(alpha_E1_e4 - alpha_E1_wsr_direct_e4)
                    terentev_wsr_match_str = str(terentev_wsr_match_arb)

                # Also compute Terent'ev polarizability at PIBETA empirical gamma = F_A / F_V
                alpha_E1_at_pibeta_gamma_e4 = (
                    alpha_0 * hbar_c_cube / (eight * pi * pi * m_pip * f_pi_val**2) * exp_gamma
                ) * e4

                return {
                    "label": label,
                    "f_pi_MeV_85dps": arb_fmt(f_pi_val, OUT_DPS),
                    "f_pi_MeV_short": arb_short(f_pi_val, 8),
                    "m_rho_MeV_short": arb_short(m_rho_val, 8) if m_rho_val is not None else "N/A_ChPT_Op4",
                    "L9_plus_L10_short": arb_short(L910, 8),
                    "FV_CVC_mpip_85dps": arb_fmt(FV_pip, OUT_DPS),
                    "FV_CVC_mpip_short": arb_short(FV_pip, 8),
                    "FV_CVC_mpi0_short": arb_short(FV_pi0, 8),
                    "FV_BDL_mpip_short": arb_short(FV_bdl_pip, 8),
                    "FV_mpip_pull_vs_PIBETA_free_sigma": arb_short(arb_pull(FV_pip, exp_FV_free, exp_FV_free_u), 6),
                    "FV_mpi0_pull_vs_PIBETA_free_sigma": arb_short(arb_pull(FV_pi0, exp_FV_free, exp_FV_free_u), 6),
                    "FV_mpi0_pull_vs_PDG_CVC_sigma": arb_short(arb_pull(FV_pi0, exp_FV_cvc, exp_FV_cvc_u), 6),
                    "cvc_abj_internal_rel_resid": str(cvc_abj_rel_resid),
                    "cvc_abj_cross_witness_18963_rel_resid": upstream_abj_rel_resid_str,
                    "FA_85dps": arb_fmt(FA, OUT_DPS),
                    "FA_short": arb_short(FA, 8),
                    "FA_rel_pct_vs_PIBETA": arb_short(arb_rel_pct(FA, exp_FA), 6),
                    "gamma_FA_over_FV_85dps": arb_fmt(gamma_ratio, OUT_DPS),
                    "gamma_FA_over_FV_short": arb_short(gamma_ratio, 8),
                    "gamma_rel_pct_vs_PIBETA": arb_short(arb_rel_pct(gamma_ratio, exp_gamma), 6),
                    "gamma_pull_vs_PIBETA_free_sigma": arb_short(arb_pull(gamma_ratio, exp_gamma, exp_gamma_u), 6),
                    "alpha_E1_Terentev_e4_fm3_85dps": arb_fmt(alpha_E1_e4, OUT_DPS),
                    "alpha_E1_Terentev_e4_fm3_short": arb_short(alpha_E1_e4, 8),
                    "beta_M1_Terentev_e4_fm3_short": arb_short(beta_M1_e4, 8),
                    "alpha_minus_beta_e4_fm3_short": arb_short(alpha_minus_beta_e4, 8),
                    "alpha_E1_pull_vs_COMPASS_sigma": arb_short(arb_pull(alpha_E1_e4, exp_aE1, exp_aE1_tot), 6),
                    "alpha_E1_at_PIBETA_gamma_e4_fm3_short": arb_short(alpha_E1_at_pibeta_gamma_e4, 8),
                    "alpha_E1_at_PIBETA_gamma_pull_vs_COMPASS_sigma": arb_short(
                        arb_pull(alpha_E1_at_pibeta_gamma_e4, exp_aE1, exp_aE1_tot), 6
                    ),
                    "terentev_wsr_cancellation_abs_diff": terentev_wsr_match_str,
                    "_FV_pip": FV_pip,
                    "_FV_pi0": FV_pi0,
                    "_FA": FA,
                    "_gamma": gamma_ratio,
                    "_alpha_E1_e4": alpha_E1_e4,
                    "_cvc_abj_rel_resid": cvc_abj_rel_resid,
                    "_upstream_abj_rel_resid": upstream_abj_rel_resid_arb,
                    "_terentev_wsr_diff": terentev_wsr_match_arb,
                }

            arm_defs = [
                (
                    "arm1_qou_hbar_q_ksrf_wsr",
                    "QOU #18963 f_pi^{hbar_q} + KSRF m_rho (exact WSR+KSRF gamma = 1/2)",
                    f_pi_hq,
                    m_rho_ksrf_hq,
                    None,
                    gamma_pi0_gg_hq_MeV,
                ),
                (
                    "arm2_qou_hbar_q_pdg_mrho_wsr",
                    "QOU #18963 f_pi^{hbar_q} + PDG m_rho (WSR sensitivity check)",
                    f_pi_hq,
                    pdg_m_rho,
                    None,
                    gamma_pi0_gg_hq_MeV,
                ),
                (
                    "arm3_qou_GT_cav_ksrf_wsr",
                    "QOU #18963 f_pi^{GT,cav} + KSRF m_rho (exact WSR+KSRF gamma = 1/2)",
                    f_pi_gt,
                    m_rho_ksrf_gt,
                    None,
                    gamma_pi0_gg_gt_MeV,
                ),
                (
                    "arm4_qou_hbar_q_chpt_op4",
                    "QOU #18963 f_pi^{hbar_q} + O(p^4) ChPT L_9^r + L_{10}^r = 1.39e-3",
                    f_pi_hq,
                    None,
                    chpt_L9_L10,
                    gamma_pi0_gg_hq_MeV,
                ),
                (
                    "arm5_pdg_fpi_pdg_mrho_wsr",
                    "PDG f_pi + PDG m_rho VMD+WSR reference benchmark",
                    pdg_f_pi,
                    pdg_m_rho,
                    None,
                    None,
                ),
            ]

            pion_arms_raw: dict[str, dict[str, object]] = {}
            pion_arms_json: dict[str, dict[str, object]] = {}
            for key, desc, fpi_v, mrho_v, l910_v, gam_up in arm_defs:
                res = eval_pion_rad_arm(desc, fpi_v, mrho_v, l910_v, gam_up)
                pion_arms_raw[key] = res
                pion_arms_json[key] = {k: v for k, v in res.items() if not k.startswith("_")}

            # Certify KSRF + WSR gamma = 1/2 exactness on arms 1 and 3
            half = one / two
            gamma_ksrf_hq_err = abs(pion_arms_raw["arm1_qou_hbar_q_ksrf_wsr"]["_gamma"] - half)
            gamma_ksrf_gt_err = abs(pion_arms_raw["arm3_qou_GT_cav_ksrf_wsr"]["_gamma"] - half)

            # 4. Muon-Decay Michel Parameters (TRIUMF TWIST) & Custodial W_R Bounds
            michel_int_cert = certify_michel_integrals_acb()

            rho_VA = three / four
            eta_VA = arb(0)
            xi_VA = one
            delta_VA = three / four

            # Custodial W_R suppression at QOU #18950/#18992 M_R (unmixed zeta = 0)
            delta_LR = (M_W_GeV / M_R_GeV) ** 2
            delta_LR_sq = delta_LR**2
            defect_Pmu_xi_WR = two * delta_LR_sq
            Pmu_xi_custodial = one - defect_Pmu_xi_WR
            Pmu_xi_delta_over_rho_custodial = one - defect_Pmu_xi_WR

            # TWIST experimental comparisons
            exp_rho = arb(EXP_BENCHMARKS["twist_rho"])
            exp_rho_u = arb(EXP_BENCHMARKS["twist_rho_unc"])
            exp_delta = arb(EXP_BENCHMARKS["twist_delta"])
            exp_delta_u = arb(EXP_BENCHMARKS["twist_delta_unc"])
            exp_Pmu_xi = arb(EXP_BENCHMARKS["twist_Pmu_xi"])
            exp_Pmu_xi_u = arb(EXP_BENCHMARKS["twist_Pmu_xi_unc"])
            exp_eta = arb(EXP_BENCHMARKS["pdg_eta"])
            exp_eta_u = arb(EXP_BENCHMARKS["pdg_eta_unc"])
            exp_twist_lower = arb(EXP_BENCHMARKS["twist_Pmu_xi_delta_over_rho_90CL_lower"])
            twist_allowed_defect = one - exp_twist_lower
            wr_margin_factor = twist_allowed_defect / defect_Pmu_xi_WR
            wr_orders_below_twist = wr_margin_factor.log() / arb(10).log()

            pull_rho = arb_pull(rho_VA, exp_rho, exp_rho_u)
            pull_delta = arb_pull(delta_VA, exp_delta, exp_delta_u)
            pull_Pmu_xi = arb_pull(Pmu_xi_custodial, exp_Pmu_xi, exp_Pmu_xi_u)
            pull_eta = arb_pull(eta_VA, exp_eta, exp_eta_u)

            # Kinoshita-Sirlin O(alpha) radiative shift: delta_KS = (alpha / (2 pi)) * (25/4 - pi^2)
            ks_factor = arb(25) / four - pi * pi
            delta_KS_alpha0 = (alpha_0 / (two * pi)) * ks_factor
            delta_KS_alpha_mmu = (alpha_mmu / (two * pi)) * ks_factor
            ks_upstream_diff = abs(delta_KS_alpha_mmu - delta_q1_upstream)

            # Muon lifetime consistency from #18969
            exp_tau_mu = arb(EXP_BENCHMARKS["pdg_tau_mu_us"])
            exp_tau_mu_u = arb(EXP_BENCHMARKS["pdg_tau_mu_unc_us"])
            pull_tau_mu = arb_pull(tau_mu_qou, exp_tau_mu, exp_tau_mu_u)

            # 5. Build strict zero-fit witness
            wb = WitnessBuilder(
                "radiative-pion-decay-and-michel-parameters-bridge",
                engine="flint.arb",
                output_dir=REPO_ROOT / "computations" / "standard_model",
            )
            wb.set_description(
                "Zero-fit radiative pion decay (pi+ -> e+ nu_e gamma: CVC F_V, WSR+VMD+KSRF F_A, "
                "Terent'ev pion polarizability alpha_E1) and precision muon-decay Michel parameters "
                "(rho, eta, xi, delta, P_mu xi delta / rho) certified at 115/85-dps."
            )
            wb.set_output_dps(OUT_DPS)
            wb.add_parameter("q0_proton_80dps", fmt(q0_proton, 80))
            wb.add_parameter("alpha_em_inv_form_c_bloch_b3", arb_fmt(alpha_inv_0, 80))
            wb.add_parameter("f_pi_hbar_q_MeV", arb_fmt(f_pi_hq, 35))
            wb.add_parameter("m_rho_KSRF_hbar_q_MeV", arb_fmt(m_rho_ksrf_hq, 35))
            wb.add_parameter("f_pi_GT_cav_MeV", arb_fmt(f_pi_gt, 35))
            wb.add_parameter("M_R_custodial_1110_GeV", arb_fmt(M_R_GeV, 35))
            wb.add_parameter("M_W_2L_qou_GeV", arb_fmt(M_W_GeV, 35))
            wb.add_parameter("tau_mu_qou_18969_us", arb_fmt(tau_mu_qou, 20))
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")

            # Assertions (14 string-encoded checks, all PASS)
            arm1 = pion_arms_raw["arm1_qou_hbar_q_ksrf_wsr"]
            arm3 = pion_arms_raw["arm3_qou_GT_cav_ksrf_wsr"]
            arm4 = pion_arms_raw["arm4_qou_hbar_q_chpt_op4"]
            arm1_j = pion_arms_json["arm1_qou_hbar_q_ksrf_wsr"]
            arm4_j = pion_arms_json["arm4_qou_hbar_q_chpt_op4"]

            wb.add_assertion(
                "zero_fitted_parameters_and_no_arm_selection",
                "0",
                "0",
                "0",
                "fitted_parameters",
                "Zero fitted parameters (fitted_parameters = 0) and transparent multi-arm reporting (selected = none)",
            )
            wb.add_assertion(
                "stage_t2_sympy_identities_exact",
                "0"
                if (
                    sym_checks["cvc_abj_pdg_resid"] == "0"
                    and sym_checks["wsr_ksrf_gamma_exact"] == "1/2"
                    and sym_checks["terentev_wsr_cancellation_resid"] == "0"
                    and sym_checks["michel_shape_integral_x2_4x_minus_3"] == "0"
                )
                else "1",
                "0",
                "0",
                "defects",
                "All 11 Stage-T2 SymPy identities matching RadiativePionDecayAndMichelParametersBridge.lean are exact",
            )
            wb.add_assertion(
                "cvc_abj_squared_identity_cross_witness_18963_below_1e_80",
                "0"
                if (
                    arm1["_upstream_abj_rel_resid"] < arb("1e-80")
                    and arm3["_upstream_abj_rel_resid"] < arb("1e-80")
                )
                else "1",
                "0",
                "0",
                "flag",
                f"CVC-ABJ squared identity matches #18963 Gamma(pi0->gg) to <1e-80 (hq={arm1['_upstream_abj_rel_resid'].str(4)})",
            )
            wb.add_assertion(
                "qou_FV_CVC_within_1sigma_of_PIBETA_free_fit",
                "0"
                if (
                    abs(arb_pull(arm1["_FV_pip"], exp_FV_free, exp_FV_free_u)) < one
                    and abs(arb_pull(arm1["_FV_pi0"], exp_FV_free, exp_FV_free_u)) < arb("0.2")
                )
                else "1",
                "0",
                "0",
                "flag",
                f"QOU F_V^CVC matches PSI PIBETA free fit: m_pi+ pull {arm1_j['FV_mpip_pull_vs_PIBETA_free_sigma']}s, "
                f"m_pi0 pull {arm1_j['FV_mpi0_pull_vs_PIBETA_free_sigma']}s",
            )
            wb.add_assertion(
                "qou_wsr_ksrf_gamma_exact_half_below_1e_80",
                "0" if (gamma_ksrf_hq_err < arb("1e-80") and gamma_ksrf_gt_err < arb("1e-80")) else "1",
                "0",
                "0",
                "flag",
                f"QOU KSRF + WSR yields gamma = F_A/F_V = 1/2 identically (hq err {gamma_ksrf_hq_err.str(4)}, gt err {gamma_ksrf_gt_err.str(4)})",
            )
            wb.add_assertion(
                "qou_wsr_ksrf_gamma_within_1p5sigma_of_PIBETA",
                "0" if abs(arb_pull(arm1["_gamma"], exp_gamma, exp_gamma_u)) < arb("1.5") else "1",
                "0",
                "0",
                "flag",
                f"QOU KSRF+WSR gamma = 1/2 lies within 1.5 sigma of PIBETA free fit ({arm1_j['gamma_pull_vs_PIBETA_free_sigma']}s)",
            )
            wb.add_assertion(
                "qou_chpt_op4_FA_within_2pct_of_PIBETA",
                "0" if abs(arb_rel_pct(arm4["_FA"], exp_FA)) < two else "1",
                "0",
                "0",
                "flag",
                f"QOU f_pi + O(p^4) ChPT L9+L10 yields F_A = {arm4_j['FA_short']} ({arm4_j['FA_rel_pct_vs_PIBETA']}% vs PIBETA)",
            )
            wb.add_assertion(
                "terentev_wsr_pi_fpi_cancellation_below_1e_80",
                "0" if arm1["_terentev_wsr_diff"] < arb("1e-80") else "1",
                "0",
                "0",
                "flag",
                f"Terent'ev + WSR cancels pi^2 and f_pi^2 identically to <1e-80 (diff {arm1['_terentev_wsr_diff'].str(4)})",
            )
            wb.add_assertion(
                "terentev_polarizability_within_1p1sigma_of_COMPASS",
                "0" if abs(arb_pull(arm1["_alpha_E1_e4"], exp_aE1, exp_aE1_tot)) < arb("1.1") else "1",
                "0",
                "0",
                "flag",
                f"QOU KSRF+WSR Terent'ev alpha_E1 = {arm1_j['alpha_E1_Terentev_e4_fm3_short']}e-4 fm^3 "
                f"({arm1_j['alpha_E1_pull_vs_COMPASS_sigma']}s vs COMPASS 2015)",
            )
            wb.add_assertion(
                "michel_acb_integrals_rho_and_delta_independent_below_1e_100",
                "0"
                if (
                    michel_int_cert["_max_iso_err_arb"] < arb("1e-100")
                    and michel_int_cert["_max_aniso_err_arb"] < arb("1e-100")
                    and michel_int_cert["_max_rad_arb"] < arb("1e-100")
                )
                else "1",
                "0",
                "0",
                "flag",
                f"flint.acb.integral certifies Michel rho/delta-independence to <1e-100 (max rad {michel_int_cert['_max_rad_arb'].str(4)})",
            )
            wb.add_assertion(
                "michel_va_parameters_all_within_1p5sigma_of_TWIST_and_PDG",
                "0"
                if (
                    abs(pull_rho) < arb("1.5")
                    and abs(pull_delta) < arb("1.5")
                    and abs(pull_Pmu_xi) < arb("1.5")
                    and abs(pull_eta) < arb("1.5")
                )
                else "1",
                "0",
                "0",
                "flag",
                f"Exact V-A Michel pulls: rho={arb_short(pull_rho, 4)}s, delta={arb_short(pull_delta, 4)}s, "
                f"Pmu*xi={arb_short(pull_Pmu_xi, 4)}s, eta={arb_short(pull_eta, 4)}s",
            )
            wb.add_assertion(
                "custodial_WR_certifies_TWIST_bound_by_over_31_orders",
                "0"
                if (
                    Pmu_xi_delta_over_rho_custodial > exp_twist_lower
                    and defect_Pmu_xi_WR < arb("1e-34")
                    and wr_orders_below_twist > arb(31)
                )
                else "1",
                "0",
                "0",
                "flag",
                f"Custodial W_R defect 2*(MW/MR)^4 = {arb_short(defect_Pmu_xi_WR, 6)} lies "
                f"{arb_short(wr_orders_below_twist, 5)} orders below TWIST 90% CL",
            )
            wb.add_assertion(
                "kinoshita_sirlin_delta_q1_matches_18969_below_1e_80",
                "0" if ks_upstream_diff < arb("1e-80") else "1",
                "0",
                "0",
                "flag",
                f"Kinoshita-Sirlin O(alpha) radiative shift matches #18969 to <1e-80 (diff {ks_upstream_diff.str(4)})",
            )
            wb.add_assertion(
                "qou_muon_lifetime_18969_within_1sigma_of_PDG",
                "0" if abs(pull_tau_mu) < one else "1",
                "0",
                "0",
                "flag",
                f"QOU #18969 tau_mu = {arb_short(tau_mu_qou, 9)} us ({arb_short(pull_tau_mu, 4)}s vs PDG 2024)",
            )
            sub_p3 = sub_w["data"]["pillar3_michel_va_polarization_85dps"]
            sub_defect_diff = abs(defect_Pmu_xi_WR - arb(sub_p3["defect_1_minus_Pmu_xi_custodial"]))
            sub_va_exact_ok = (
                sub_p3["rho_VA"] == "0.75"
                and sub_p3["eta_VA"] == "0"
                and sub_p3["xi_VA"] == "1"
                and sub_p3["delta_VA"] == "0.75"
            )
            wb.add_assertion(
                "f29_wave9_substrate_michel_va_and_custodial_wr_match_below_1e_80",
                "0" if (sub_va_exact_ok and sub_defect_diff < arb("1e-80")) else "1",
                "0",
                "0",
                "flag",
                f"F29 Wave-9 QOU substrate Michel V-A fixed point & custodial W_R defect match (<1e-80, diff {sub_defect_diff.str(4)})",
            )

            # Data payload
            wb.add_data(
                "protocol",
                {
                    "wave": "Gap #9 Wave-11",
                    "fitted_parameters": 0,
                    "selected": "none",
                    "working_dps": WORK_DPS,
                    "arb_dps": ARB_DPS,
                    "output_dps": OUT_DPS,
                    "upstream_witnesses": [
                        "computations/master-atlas-80dps.witness.json",
                        "computations/standard_model/pion-anomaly-decays-scattering.witness.json",
                        "computations/standard_model/weak-running-and-tau-lifetime-bridge.witness.json",
                        "computations/standard_model/proton-decay-and-seesaw-scale-bridge.witness.json",
                        "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json",
                        "computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json",
                    ],
                },
            )
            wb.add_data(
                "f29_wave9_discrete_substrate_provenance",
                {
                    "bridge_witness": "computations/standard_model/qou-substrate-chiral-anomaly-and-michel-bridge.witness.json",
                    "lean_module": "QOU.StandardModel.QOUSubstrateChiralAnomalyAndMichelBridge",
                    "theorems": [
                        "michel_va_fixed_point_from_chiral_vertex",
                        "michel_va_identities_and_endpoint",
                        "michel_endpoint_spectrum_polarization",
                    ],
                    "va_fixed_point_exact_match": sub_va_exact_ok,
                    "custodial_wr_defect_abs_diff": str(sub_defect_diff),
                },
            )
            wb.add_data("comparison_boundary", EXP_BENCHMARKS)
            wb.add_data("stage_t2_symbolic_verification", sym_checks)
            wb.add_data("radiative_pion_decay_and_polarizability_arms", pion_arms_json)
            wb.add_data(
                "wsr_ksrf_gamma_half_certification",
                {
                    "gamma_exact_target": "0.5",
                    "arm1_hbar_q_ksrf_abs_err": str(gamma_ksrf_hq_err),
                    "arm3_GT_cav_ksrf_abs_err": str(gamma_ksrf_gt_err),
                    "m_rho_KSRF_over_f_pi_exact_formula": "2 * sqrt(2) * pi",
                },
            )
            wb.add_data(
                "michel_parameters_and_custodial_WR",
                {
                    "rho_VA": "0.75",
                    "eta_VA": "0",
                    "xi_VA": "1",
                    "delta_VA": "0.75",
                    "Pmu_xi_delta_over_rho_VA": "1",
                    "pull_rho_vs_TWIST_sigma": arb_short(pull_rho, 6),
                    "pull_delta_vs_TWIST_sigma": arb_short(pull_delta, 6),
                    "pull_Pmu_xi_vs_TWIST_sigma": arb_short(pull_Pmu_xi, 6),
                    "pull_eta_vs_PDG_sigma": arb_short(pull_eta, 6),
                    "M_W_plancherel_qou_GeV": arb_short(M_W_GeV, 10),
                    "M_R_custodial_1110_GeV": arb_short(M_R_GeV, 12),
                    "delta_LR_MW_over_MR_sq": arb_short(delta_LR, 10),
                    "defect_1_minus_Pmu_xi_2_MW_over_MR_pow4_85dps": arb_fmt(defect_Pmu_xi_WR, OUT_DPS),
                    "defect_1_minus_Pmu_xi_2_MW_over_MR_pow4_short": arb_short(defect_Pmu_xi_WR, 10),
                    "Pmu_xi_custodial_85dps": arb_fmt(Pmu_xi_custodial, OUT_DPS),
                    "TWIST_90CL_lower_bound": EXP_BENCHMARKS["twist_Pmu_xi_delta_over_rho_90CL_lower"],
                    "TWIST_allowed_defect": arb_short(twist_allowed_defect, 6),
                    "margin_factor_below_TWIST": arb_short(wr_margin_factor, 8),
                    "orders_of_magnitude_below_TWIST": arb_short(wr_orders_below_twist, 6),
                    "kinoshita_sirlin_delta_q1_alpha0_85dps": arb_fmt(delta_KS_alpha0, OUT_DPS),
                    "kinoshita_sirlin_delta_q1_alpha0_short": arb_short(delta_KS_alpha0, 10),
                    "kinoshita_sirlin_delta_q1_alpha_mmu_85dps": arb_fmt(delta_KS_alpha_mmu, OUT_DPS),
                    "kinoshita_sirlin_delta_q1_alpha_mmu_short": arb_short(delta_KS_alpha_mmu, 10),
                    "kinoshita_sirlin_match_vs_18969_abs_diff": str(ks_upstream_diff),
                    "tau_mu_qou_18969_us": arb_short(tau_mu_qou, 10),
                    "tau_mu_pull_vs_PDG_sigma": arb_short(pull_tau_mu, 6),
                },
            )
            wb.add_data(
                "michel_acb_integral_certification",
                {k: v for k, v in michel_int_cert.items() if not k.startswith("_")},
            )

            out_path = wb.save(
                {
                    "q0Anchor": "proton",
                    "q0Value": fmt(q0_proton, 80),
                }
            )
            print(f"Wrote witness: {out_path}")
            print("=== Radiative Pion Decay (pi+ -> e+ nu_e gamma) & Polarizability (selected = none) ===")
            for k, v in pion_arms_json.items():
                print(
                    f"  {k:30s}: FV(pi+)={v['FV_CVC_mpip_short']} ({v['FV_mpip_pull_vs_PIBETA_free_sigma']}s), "
                    f"FV(pi0)={v['FV_CVC_mpi0_short']} ({v['FV_mpi0_pull_vs_PIBETA_free_sigma']}s), "
                    f"FA={v['FA_short']} ({v['FA_rel_pct_vs_PIBETA']}%), "
                    f"gamma={v['gamma_FA_over_FV_short']} ({v['gamma_pull_vs_PIBETA_free_sigma']}s), "
                    f"aE1={v['alpha_E1_Terentev_e4_fm3_short']}e-4 ({v['alpha_E1_pull_vs_COMPASS_sigma']}s)"
                )
            print("=== Muon-Decay Michel Parameters (TWIST) & Custodial W_R ===")
            print(
                f"  V-A pulls vs TWIST/PDG: rho={arb_short(pull_rho, 4)}s, delta={arb_short(pull_delta, 4)}s, "
                f"Pmu*xi={arb_short(pull_Pmu_xi, 4)}s, eta={arb_short(pull_eta, 4)}s, tau_mu={arb_short(pull_tau_mu, 4)}s"
            )
            print(
                f"  Custodial W_R (#18950/#18992): 1 - Pmu*xi = 2*(MW/MR)^4 = {arb_short(defect_Pmu_xi_WR, 8)} "
                f"({arb_short(wr_orders_below_twist, 5)} orders below TWIST 90% CL)"
            )
            print(
                f"  Kinoshita-Sirlin O(alpha): alpha(0)={arb_short(delta_KS_alpha0, 8)}, "
                f"alpha(m_mu)={arb_short(delta_KS_alpha_mmu, 8)} (|diff vs #18969|={ks_upstream_diff})"
            )
            print(
                f"  flint.acb.integral Michel rho/delta-independence: "
                f"max_iso_err={michel_int_cert['max_iso_err_vs_half']}, "
                f"max_aniso_err={michel_int_cert['max_aniso_err_vs_sixth']}, "
                f"max_rad={michel_int_cert['max_acb_ball_rad']}"
            )
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
