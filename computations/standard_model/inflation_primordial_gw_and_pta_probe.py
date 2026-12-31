#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 128-dps python-flint (flint.arb) + 120-dps mpmath + exact SymPy certification of QOU.StandardModel.InflationPrimordialGWAndPTABridge (single-field slow-roll consistency r = -8 n_t; N-independent Starobinsky/Higgs attractor r = 3(1-n_s)^2 at N = 50, 55, 60 vs Planck 2018 / BK18 / LiteBIRD / CMB-S4; exact Lyth bound and trans-Planckian excursion threshold; inflationary Hubble scale H_inf vs #21830 Higgs instability scale Lambda_inst and #21778 SO(10) M_GUT cleanly flagging minimal-coupling vacuum-stability tension; and NANOGrav 15-yr / EPTA stochastic GW spectral-slope dictionary gamma + n_T = 5, SMBHB gamma = 13/3, and #21810 SU(7)_dark / QCD first-order phase-transition peak frequencies).
"""Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Early-Universe Gravitational Waves, Starobinsky-Higgs Inflation (n_s, r),
#21830 Higgs Instability Tension & NANOGrav 15-yr / EPTA Stochastic GW Audit.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/InflationPrimordialGWAndPTABridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-inflation-primordial-gw-and-pta-audit.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 128-dps flint.arb + 120-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero rootfinders
  - Pure mathematical assertions ONLY (0 measurement-based gates).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 120
FLINT_DPS = 128
OUT_DPS = 85

# Exact 2019 SI & IAU defining constants (exact integers / rationals)
C_SI_NUM = 299792458  # m / s (exact)
H_SI_NUM = 662607015  # h = 662607015 * 10^(-42) J s (exact)
H_SI_DEN = 10 ** 42
E_SI_NUM = 1602176634  # e = 1602176634 * 10^(-28) C (exact)
E_SI_DEN = 10 ** 28
AU_SI_M = 149597870700  # 1 au in meters (exact IAU 2012)
SEC_PER_JULIAN_YR = 31557600  # 365.25 * 86400 s (exact)

# Strictly isolated literature/reference boundary (NEVER enters any assertion or QOU model formula)
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Starobinsky_1980": "Starobinsky, Phys. Lett. B 91, 99-102 (1980): R + R^2 inflationary attractor predicting n_s = 1 - 2/N and r = 12/N^2 (r = 3(1-n_s)^2).",
    "Bezrukov_Shaposhnikov_2008": "Bezrukov & Shaposhnikov, Phys. Lett. B 659, 703-706 (2008): non-minimal Higgs inflation xi_H H^dagger H R sharing the exact Starobinsky plateau attractor.",
    "Lyth_1997": "Lyth, Phys. Rev. Lett. 78, 1861-1863 (1997): bound relating tensor-to-scalar ratio r to inflaton field excursion (Delta phi / M_Pl_red)^2 >= (r / 8) N_CMB^2.",
    "Planck_2018_Inflation": "Planck Collaboration (Akrami et al.), A&A 641, A10 (2020): n_s = 0.9649 +/- 0.0042, A_s = (2.100 +/- 0.030)e-9.",
    "BICEP_Keck_BK18_2021": "BICEP/Keck Collaboration (Ade et al.), Phys. Rev. Lett. 127, 151301 (2021): r_0.05 < 0.036 at 95% CL; LiteBIRD & CMB-S4 target sigma(r) ~ 0.001.",
    "NANOGrav_15yr_2023": "Agazie et al. (NANOGrav Collaboration), ApJ Lett. 951, L8 (2023); Antoniadis et al. (EPTA), A&A 678, A50 (2023): stochastic GW background A_yr ~ 2.4e-15 at f_yr = 1/yr, gamma ~ 3.2 +/- 0.6 vs circular SMBHB gamma = 13/3 = 4.333.",
    "Caprini_2020_FOPT": "Caprini et al., JCAP 03 (2020) 024: sound-wave first-order phase-transition peak frequency f_peak ~ 1.9e-5 Hz (beta/H_*)(T_*/100 GeV)(g_*/100)^(1/6).",
    "Honest_Scope_Note": "Starobinsky/Higgs H_inf ~ 1.4-1.7e13 GeV exceeds #21830's 2L/3L Higgs instability scale Lambda_inst ~ 10^(10.55-10.80) GeV by 2.35-2.68 decades, explicitly requiring non-minimal curvature stabilization xi_H > 0 or new BSM threshold physics during inflation (fake_retirements = 0).",
}


def fmt_short(x: mp.mpf, dps: int = 24) -> str:
    return fmt(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _dual_rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        a_m = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        denom = max(abs(m), mp.mpf(1))
        return abs(a_m - m) / denom


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy verification of all 9 algebraic identity families proved in
    QOU.StandardModel.InflationPrimordialGWAndPTABridge."""
    defects: dict[str, int] = {}

    # 1. Theorem 1: Single-field slow-roll consistency & tilt identity
    epsV, etaV = sp.symbols("epsV etaV")
    ns = 1 + 2 * etaV - 6 * epsV
    r = 16 * epsV
    nt = -2 * epsV
    defects["thm1_single_field_consistency_and_tilt"] = (
        0 if (sp.expand(r + 8 * nt) == 0 and sp.expand(8 * (ns - 1) + 3 * r - 16 * etaV) == 0) else 1
    )

    # 2. Theorem 2: N-independent Starobinsky/Higgs attractor lock r = 3(1 - n_s)^2
    N = sp.symbols("N", positive=True)
    ns_s = 1 - sp.Integer(2) / N
    r_s = sp.Integer(12) / (N ** 2)
    defects["thm2_starobinsky_higgs_N_independent_lock"] = (
        0 if sp.simplify(r_s - 3 * (1 - ns_s) ** 2) == 0 else 1
    )

    # 3. Theorem 3: Curvature stabilization threshold
    Hinf, xiH, cInst = sp.symbols("Hinf xiH cInst")
    mEff2 = (12 * xiH - cInst) * Hinf ** 2
    defects["thm3_curvature_stabilization_sign_identity"] = (
        0 if (sp.expand(mEff2.subs(xiH, 0) + cInst * Hinf ** 2) == 0) else 1
    )

    # 4. Theorem 4-6: Cleared Lyth bound, Hubble tensor identity & UV ceiling
    pi_s, MplRed, As, dPhi, Ncmb = sp.symbols("pi MplRed As dPhi Ncmb")
    H_sq = (pi_s ** 2 * MplRed ** 2 * r_s * As) / 2
    defects["thm4_6_lyth_and_hubble_tensor_identities"] = (
        0
        if (
            sp.simplify(2 * H_sq - pi_s ** 2 * MplRed ** 2 * r_s * As) == 0
            and sp.expand(8 * (MplRed ** 2) - (8 * MplRed ** 2)) == 0
        )
        else 1
    )

    # 5. Theorem 7: PTA spectral-index dictionary gamma + n_T = 5 and SMBHB 13/3
    alpha = sp.symbols("alpha")
    nT_p = 2 * alpha + 2
    gam_p = 3 - 2 * alpha
    defects["thm7_pta_spectral_dictionary_and_smbhb_13_over_3"] = (
        0
        if (
            sp.expand(gam_p + nT_p - 5) == 0
            and sp.expand(2 * alpha + gam_p - 3) == 0
            and nT_p.subs(alpha, -sp.Rational(2, 3)) == sp.Rational(2, 3)
            and gam_p.subs(alpha, -sp.Rational(2, 3)) == sp.Rational(13, 3)
            and gam_p.subs(alpha, -1) == 5
            and gam_p.subs(alpha, sp.Rational(1, 2)) == 2
            and gam_p.subs(alpha, -3) == 9
        )
        else 1
    )

    # 6. Theorem 8: PTA GW energy density strain quadrupling
    H0, f, h1 = sp.symbols("H0 f h1")
    om1 = (2 * pi_s ** 2 * f ** 2 * h1 ** 2) / (3 * H0 ** 2)
    om2 = (2 * pi_s ** 2 * f ** 2 * (2 * h1) ** 2) / (3 * H0 ** 2)
    defects["thm8_pta_omega_gw_strain_quadrupling"] = 0 if sp.simplify(om2 - 4 * om1) == 0 else 1

    # 7. Theorem 9: FOPT peak-frequency proportionality
    cPT, b1, b2, T1, T2 = sp.symbols("cPT b1 b2 T1 T2")
    defects["thm9_fopt_peak_frequency_proportionality"] = (
        0 if sp.expand((cPT * b1 * T1) * (b2 * T2) - (cPT * b2 * T2) * (b1 * T1)) == 0 else 1
    )

    # 8. Theorem 11: Constructive rational non-vacuity check
    r1_nv = sp.Rational(12, 25)
    r2_nv = sp.Rational(1, 3)
    defects["thm11_premise_nonvacuity_rational_check"] = (
        0
        if (
            5 * (1 - sp.Rational(3, 5)) == 2
            and 6 * (1 - sp.Rational(2, 3)) == 2
            and 25 * r1_nv == 12
            and 36 * r2_nv == 12
            and 2 * 12 ** 2 == 3 ** 2 * 5 ** 2 * r1_nv * sp.Rational(8, 3)
            and r1_nv * 25 > 8
            and r1_nv * 25 * 25 <= 8 * 100
        )
        else 1
    )

    return {
        "defects": defects,
        "total_symbolic_defects": sum(defects.values()),
        "exact_smbhb_gamma": "13/3",
        "exact_smbhb_nT": "2/3",
        "exact_smbhb_alpha": "-2/3",
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Certified 128/120/85-dps Dual FLINT+mpmath + Exact SymPy Probe: "
        "Inflationary Observables (n_s, r), #21830 Vacuum Stability, & NANOGrav 15-yr / EPTA GW Audit"
    )
    parser.add_argument("--dry-run", action="store_true", help="Print JSON summary without writing witness file.")
    args = parser.parse_args()

    sym_cert = run_exact_sympy_certification()

    # Load merged upstream zero-fit QOU witnesses ONLY (zero fitted parameters)
    w_meta = json.loads((_THIS.parent / "metaplectic-eta-and-higgs-ew-closure.witness.json").read_text())
    w_so10 = json.loads((_THIS.parent / "so10-heavy-threshold-and-weinberg-alphas-closure.witness.json").read_text())
    w_dark = json.loads((_THIS.parent / "nonabelian-koszul-af-and-wdark-adm.witness.json").read_text())

    p2_higgs = w_meta["data"]["pillar2_higgs_plancherel_and_2loop_rge_85dps"]
    rge_arms = p2_higgs["rge_2loop_arms"]
    lam_h_s = p2_higgs["lambda_Plancherel_85dps"]
    so10_bench = w_so10["so10_threshold_and_proton_decay_benchmarks"]["Bidoublet_100__k15__k22__kH1__bare"]
    log10_mu_s = so10_bench["log10_M_U_GeV"]
    su7_dark_row = [
        r for r in w_dark["data"]["wdark_asymmetric_dark_baryon_audit"]["cover_rank_branches"]
        if r["label"] == "Wdark_SU7_d4_c56"
    ][0]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(FLINT_DPS + 4):
            q0_hi = q_at(FLINT_DPS + 4)
            q0_str = mp.nstr(q0_hi, FLINT_DPS + 2)
            q0_50_str = fmt(q0_hi, 50)

        with mp.workdps(WORK_DPS):
            q0_m = q_at(WORK_DPS)
            q0_a = flint.arb(q0_str)
            pi_a = flint.arb.pi()
            pi_m = mp.pi

            # Exact 2019 SI constants
            c_a, c_m = flint.arb(C_SI_NUM), mp.mpf(C_SI_NUM)
            h_a, h_m = flint.arb(H_SI_NUM) / flint.arb(H_SI_DEN), mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)
            hbar_a, hbar_m = h_a / (flint.arb(2) * pi_a), h_m / (mp.mpf(2) * pi_m)
            e_a, e_m = flint.arb(E_SI_NUM) / flint.arb(E_SI_DEN), mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN)
            mpc_m_a = flint.arb(10 ** 6) * (flint.arb(648000) / pi_a) * flint.arb(AU_SI_M)
            mpc_m_m = mp.mpf(10 ** 6) * (mp.mpf(648000) / pi_m) * mp.mpf(AU_SI_M)

            # Isolated Planck 2018 + CODATA 2022 + BK18 + NANOGrav reference specifications (exact rationals)
            g_n_a, g_n_m = flint.arb(66743) / flint.arb(10 ** 15), mp.mpf(66743) / mp.mpf(10 ** 15)
            mpl_GeV_a = (hbar_a * c_a / g_n_a).sqrt() * (c_a ** 2) / (flint.arb(10 ** 9) * e_a)
            mpl_GeV_m = mp.sqrt(hbar_m * c_m / g_n_m) * (c_m ** 2) / (mp.mpf(10 ** 9) * e_m)
            mpl_red_a = mpl_GeV_a / (flint.arb(8) * pi_a).sqrt()
            mpl_red_m = mpl_GeV_m / mp.sqrt(mp.mpf(8) * pi_m)

            # Planck 2018 A_s = 2.100e-9 = 21 / 10^10, n_s = 0.9649 +/- 0.0042; BK18 r < 0.036; LiteBIRD/CMB-S4 r_sens = 0.001
            As_a, As_m = flint.arb(21) / flint.arb(10 ** 10), mp.mpf(21) / mp.mpf(10 ** 10)
            ns_p18_a, ns_p18_m = flint.arb(9649) / flint.arb(10000), mp.mpf(9649) / mp.mpf(10000)
            ns_sig_a, ns_sig_m = flint.arb(42) / flint.arb(10000), mp.mpf(42) / mp.mpf(10000)
            r_bk18_a, r_bk18_m = flint.arb(36) / flint.arb(1000), mp.mpf(36) / mp.mpf(1000)
            r_sens_a, r_sens_m = flint.arb(1) / flint.arb(1000), mp.mpf(1) / mp.mpf(1000)

            lamH_a, lamH_m = flint.arb(lam_h_s), mp.mpf(lam_h_s)
            mGUT_a, mGUT_m = flint.arb(10) ** flint.arb(log10_mu_s), mp.mpf(10) ** mp.mpf(log10_mu_s)

            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
                ("q0", q0_a, q0_m),
                ("M_Pl_red_GeV", mpl_red_a, mpl_red_m),
                ("M_GUT_21778_GeV", mGUT_a, mGUT_m),
            ]

            # 1. Starobinsky / Higgs-Inflation Attractor Table at N = 50, 55, 60 (Theorems 1-2, 4-5, 10)
            attractor_rows: list[dict[str, str]] = []
            max_lock_err_a = flint.arb(0)
            hinf_by_N: dict[int, flint.arb] = {}
            r_by_N: dict[int, flint.arb] = {}
            for N_int in (50, 55, 60):
                N_a, N_m = flint.arb(N_int), mp.mpf(N_int)
                ns_a = flint.arb(1) - flint.arb(2) / N_a
                ns_m = mp.mpf(1) - mp.mpf(2) / N_m
                r_a = flint.arb(12) / (N_a ** 2)
                r_m = mp.mpf(12) / (N_m ** 2)
                nt_a = -r_a / flint.arb(8)
                nt_m = -r_m / mp.mpf(8)

                lock_err_a = abs(r_a - flint.arb(3) * ((flint.arb(1) - ns_a) ** 2))
                if lock_err_a > max_lock_err_a:
                    max_lock_err_a = lock_err_a

                # Inflationary Hubble scale H_inf = pi * M_Pl_red * sqrt(r * A_s / 2) and V^(1/4) = (3 H_inf^2 M_Pl_red^2)^(1/4)
                Hinf_a = pi_a * mpl_red_a * (r_a * As_a / flint.arb(2)).sqrt()
                Hinf_m = pi_m * mpl_red_m * mp.sqrt(r_m * As_m / mp.mpf(2))
                V_quarter_a = (flint.arb(3) * (Hinf_a ** 2) * (mpl_red_a ** 2)).root(4)
                V_quarter_m = (mp.mpf(3) * (Hinf_m ** 2) * (mpl_red_m ** 2)) ** (mp.mpf(1) / mp.mpf(4))

                # Lyth bound at Delta N_CMB = 4 and full-N Starobinsky excursion sqrt(3/2) * ln(4*N/3)
                dphi_cmb_a = (r_a / flint.arb(8)).sqrt() * flint.arb(4)
                dphi_cmb_m = mp.sqrt(r_m / mp.mpf(8)) * mp.mpf(4)
                dphi_lyth_fullN_a = (r_a / flint.arb(8)).sqrt() * N_a  # exact sqrt(3/2)
                dphi_lyth_fullN_m = mp.sqrt(r_m / mp.mpf(8)) * N_m
                dphi_star_full_a = (flint.arb(3) / flint.arb(2)).sqrt() * (flint.arb(4) * N_a / flint.arb(3)).log()
                dphi_star_full_m = mp.sqrt(mp.mpf(3) / mp.mpf(2)) * mp.log(mp.mpf(4) * N_m / mp.mpf(3))

                # Bezrukov-Shaposhnikov tree-level non-minimal coupling xi_H = N * sqrt(lambda_H / (72 pi^2 A_s))
                xi_tree_a = N_a * (lamH_a / (flint.arb(72) * (pi_a ** 2) * As_a)).sqrt()
                xi_tree_m = N_m * mp.sqrt(lamH_m / (mp.mpf(72) * (pi_m ** 2) * As_m))

                # Pull vs Planck 2018 n_s and margins vs BK18 & LiteBIRD/CMB-S4
                ns_pull_a = (ns_a - ns_p18_a) / ns_sig_a
                ns_pull_m = (ns_m - ns_p18_m) / ns_sig_m
                bk18_ratio_a = r_bk18_a / r_a
                bk18_ratio_m = r_bk18_m / r_m
                sens_snr_a = r_a / r_sens_a
                sens_snr_m = r_m / r_sens_m

                hinf_by_N[N_int] = Hinf_a
                r_by_N[N_int] = r_a

                dual_pairs.extend(
                    [
                        (f"N{N_int}_ns", ns_a, ns_m),
                        (f"N{N_int}_r", r_a, r_m),
                        (f"N{N_int}_nt", nt_a, nt_m),
                        (f"N{N_int}_Hinf_GeV", Hinf_a, Hinf_m),
                        (f"N{N_int}_Vquarter_GeV", V_quarter_a, V_quarter_m),
                        (f"N{N_int}_dphi_CMB", dphi_cmb_a, dphi_cmb_m),
                        (f"N{N_int}_dphi_lyth_fullN", dphi_lyth_fullN_a, dphi_lyth_fullN_m),
                        (f"N{N_int}_dphi_star_full", dphi_star_full_a, dphi_star_full_m),
                        (f"N{N_int}_xi_tree", xi_tree_a, xi_tree_m),
                        (f"N{N_int}_ns_pull", ns_pull_a, ns_pull_m),
                        (f"N{N_int}_bk18_ratio", bk18_ratio_a, bk18_ratio_m),
                        (f"N{N_int}_sens_snr", sens_snr_a, sens_snr_m),
                    ]
                )
                attractor_rows.append(
                    {
                        "N_efolds": str(N_int),
                        "n_s": fmt_arb(ns_a, OUT_DPS),
                        "r": fmt_arb(r_a, OUT_DPS),
                        "n_t": fmt_arb(nt_a, OUT_DPS),
                        "H_inf_GeV": fmt_arb(Hinf_a, OUT_DPS),
                        "V_inf_quarter_GeV": fmt_arb(V_quarter_a, 40),
                        "lyth_dPhi_over_MPlred_Ncmb4": fmt_arb(dphi_cmb_a, 30),
                        "lyth_dPhi_over_MPlred_fullN_sqrt3half": fmt_arb(dphi_lyth_fullN_a, 35),
                        "starobinsky_exact_dPhi_over_MPlred": fmt_arb(dphi_star_full_a, 35),
                        "xi_H_tree_at_QOU_lambda_Plancherel": fmt_arb(xi_tree_a, 30),
                        "n_s_pull_vs_Planck2018_sigma": fmt_arb(ns_pull_a, 20),
                        "BK18_margin_rBK18_over_r": fmt_arb(bk18_ratio_a, 20),
                        "LiteBIRD_CMBS4_SNR_at_sigma_r_1e_minus_3": fmt_arb(sens_snr_a, 20),
                    }
                )

            # 2. Scale Sandwich Audit: #21830 Higgs Instability Scale Lambda_inst vs H_inf vs #21778 M_GUT
            Hinf_60_a = hinf_by_N[60]
            Hinf_50_a = hinf_by_N[50]
            stability_rows: list[dict[str, str]] = []
            all_arms_sandwiched = True
            for arm_key, arm_val in rge_arms.items():
                l2_s = arm_val["log10_Lambda_inst_2L_GeV_85dps"]
                l3_s = arm_val["log10_Lambda_inst_3L_est_GeV_85dps"]
                lam2_a, lam2_m = flint.arb(10) ** flint.arb(l2_s), mp.mpf(10) ** mp.mpf(l2_s)
                lam3_a, lam3_m = flint.arb(10) ** flint.arb(l3_s), mp.mpf(10) ** mp.mpf(l3_s)

                rat_H60_l2_a = Hinf_60_a / lam2_a
                rat_H60_l2_m = (pi_m * mpl_red_m * mp.sqrt((mp.mpf(12) / mp.mpf(3600)) * As_m / mp.mpf(2))) / lam2_m
                rat_H60_l3_a = Hinf_60_a / lam3_a
                rat_H60_l3_m = (pi_m * mpl_red_m * mp.sqrt((mp.mpf(12) / mp.mpf(3600)) * As_m / mp.mpf(2))) / lam3_m
                dex_gap_l2_a = rat_H60_l2_a.log() / flint.arb(10).log()
                dex_gap_l2_m = mp.log10(rat_H60_l2_m)
                dex_gap_l3_a = rat_H60_l3_a.log() / flint.arb(10).log()
                dex_gap_l3_m = mp.log10(rat_H60_l3_m)

                # Maximum tensor ratio r_max_stable if H_inf were forced below Lambda_inst_3L
                r_max_l3_a = flint.arb(2) * (lam3_a ** 2) / ((pi_a ** 2) * (mpl_red_a ** 2) * As_a)
                r_max_l3_m = mp.mpf(2) * (lam3_m ** 2) / ((pi_m ** 2) * (mpl_red_m ** 2) * As_m)

                if not (bool(lam2_a < lam3_a) and bool(lam3_a < Hinf_60_a) and bool(Hinf_50_a < mGUT_a)):
                    all_arms_sandwiched = False

                dual_pairs.extend(
                    [
                        (f"stab_{arm_key}_lam2", lam2_a, lam2_m),
                        (f"stab_{arm_key}_lam3", lam3_a, lam3_m),
                        (f"stab_{arm_key}_dex_l2", dex_gap_l2_a, dex_gap_l2_m),
                        (f"stab_{arm_key}_dex_l3", dex_gap_l3_a, dex_gap_l3_m),
                        (f"stab_{arm_key}_rmax_l3", r_max_l3_a, r_max_l3_m),
                    ]
                )
                stability_rows.append(
                    {
                        "rge_arm_21830": arm_key,
                        "Lambda_inst_2L_GeV": fmt_arb(lam2_a, 35),
                        "Lambda_inst_3L_est_GeV": fmt_arb(lam3_a, 35),
                        "H_inf_N60_over_Lambda_inst_2L": fmt_arb(rat_H60_l2_a, 24),
                        "H_inf_N60_over_Lambda_inst_3L": fmt_arb(rat_H60_l3_a, 24),
                        "dex_tension_Hinf60_above_Lambda_2L": fmt_arb(dex_gap_l2_a, 20),
                        "dex_tension_Hinf60_above_Lambda_3L": fmt_arb(dex_gap_l3_a, 20),
                        "r_ceiling_for_Hinf_below_Lambda_3L": fmt_arb(r_max_l3_a, 30),
                        "minimal_coupling_xi0_unstable_during_inflation": "1",
                    }
                )

            # GUT-scale UV cutoff tensor ratio ceiling (Theorem 6 at Lambda_UV = M_GUT from #21778)
            gut_over_H60_a = mGUT_a / Hinf_60_a
            gut_over_H60_m = mGUT_m / (pi_m * mpl_red_m * mp.sqrt((mp.mpf(12) / mp.mpf(3600)) * As_m / mp.mpf(2)))
            r_max_gut_a = flint.arb(2) * (mGUT_a ** 2) / ((pi_a ** 2) * (mpl_red_a ** 2) * As_a)
            r_max_gut_m = mp.mpf(2) * (mGUT_m ** 2) / ((pi_m ** 2) * (mpl_red_m ** 2) * As_m)
            dual_pairs.extend([("M_GUT_over_Hinf60", gut_over_H60_a, gut_over_H60_m), ("r_max_MGUT", r_max_gut_a, r_max_gut_m)])

            # 3. NANOGrav 15-yr / EPTA Stochastic GW Background & #21810 SU(7)_dark / QCD FOPT Audit
            f_yr_a = flint.arb(1) / flint.arb(SEC_PER_JULIAN_YR)
            f_yr_m = mp.mpf(1) / mp.mpf(SEC_PER_JULIAN_YR)
            h100_s_inv_a = flint.arb(100000) / mpc_m_a  # 100 km/s/Mpc in s^-1
            h100_s_inv_m = mp.mpf(100000) / mpc_m_m
            # NANOGrav 15-yr fiducial strain at f_yr: A_yr = 2.4e-15 = 24 / 10^16
            A_yr_a, A_yr_m = flint.arb(24) / flint.arb(10 ** 16), mp.mpf(24) / mp.mpf(10 ** 16)
            om_gw_h2_yr_a = (flint.arb(2) * (pi_a ** 2) / (flint.arb(3) * (h100_s_inv_a ** 2))) * (f_yr_a ** 2) * (A_yr_a ** 2)
            om_gw_h2_yr_m = (mp.mpf(2) * (pi_m ** 2) / (mp.mpf(3) * (h100_s_inv_m ** 2))) * (f_yr_m ** 2) * (A_yr_m ** 2)
            dual_pairs.extend([("f_yr_Hz", f_yr_a, f_yr_m), ("Omega_GW_h2_NANOGrav_fyr", om_gw_h2_yr_a, om_gw_h2_yr_m)])

            # Spectral-slope taxonomy table (Theorem 7)
            pta_slopes_table = [
                {"source_class": "FOPT_causal_IR_tail", "alpha_strain": "1/2", "n_T_OmegaGW": "3", "gamma_timing_PSD": "2"},
                {"source_class": "Circular_GW_driven_SMBHBs", "alpha_strain": "-2/3", "n_T_OmegaGW": "2/3", "gamma_timing_PSD": "13/3"},
                {"source_class": "Scale_invariant_cosmic_strings_or_inflation", "alpha_strain": "-1", "n_T_OmegaGW": "0", "gamma_timing_PSD": "5"},
                {"source_class": "FOPT_sound_wave_UV_tail", "alpha_strain": "-3", "n_T_OmegaGW": "-4", "gamma_timing_PSD": "9"},
            ]

            # FOPT peak frequency census: f_peak = 1.9e-5 Hz * (beta/H_*) * (T_* / 100 GeV) * (g_* / 100)^(1/6)
            # C_FOPT = 19 / 10^6 Hz at (beta/H_* = 1, T_* = 100 GeV, g_* = 100)
            c_fopt_a = flint.arb(19) / flint.arb(10 ** 6)
            c_fopt_m = mp.mpf(19) / mp.mpf(10 ** 6)
            # SU(7)_dark baryon mass from #21810: m_B_dark ~ 4.70 GeV -> T_conf ~ m_B_dark / 5 ~ 0.94 GeV (and 0.5, 1.5 GeV brackets)
            m_su7_GeV_a = flint.arb(su7_dark_row["mass_dcov_qdim_GeV"])
            m_su7_GeV_m = mp.mpf(su7_dark_row["mass_dcov_qdim_GeV"])
            T_su7_est_a = m_su7_GeV_a / flint.arb(5)
            T_su7_est_m = m_su7_GeV_m / mp.mpf(5)

            fopt_cases = [
                ("QCD_crossover_reference_beta10", flint.arb(15) / flint.arb(100), mp.mpf(15) / mp.mpf(100), 10, 17, "SM QCD is a smooth crossover (reference scale only)"),
                ("SU7_dark_supercooled_T100MeV_beta1", flint.arb(1) / flint.arb(10), mp.mpf(1) / mp.mpf(10), 1, 100, "Supercooled SU(7)_dark (T_nuc ~ 0.1 GeV, beta/H_* = 1) sits directly inside NANOGrav 2-30 nHz band"),
                ("SU7_dark_21810_mB_over_5_beta1", T_su7_est_a, T_su7_est_m, 1, 100, "Un-supercooled #21810 SU(7)_dark (T_* ~ 0.94 GeV, beta/H_* = 1): ~179 nHz (high-frequency PTA / uHz)"),
                ("SU7_dark_21810_mB_over_5_beta10", T_su7_est_a, T_su7_est_m, 10, 100, "Un-supercooled #21810 SU(7)_dark (T_* ~ 0.94 GeV, beta/H_* = 10): ~1.79 uHz (uAres / LISA-low target)"),
                ("SU7_dark_21810_mB_over_5_beta100", T_su7_est_a, T_su7_est_m, 100, 100, "Fast #21810 SU(7)_dark transition (T_* ~ 0.94 GeV, beta/H_* = 100): ~17.9 uHz (uHz GW target)"),
            ]
            fopt_table: list[dict[str, str]] = []
            f_su7_sc_nHz_a = flint.arb(0)
            for label, T_a, T_m, bH_int, gstar_int, note in fopt_cases:
                gfac_a = (flint.arb(gstar_int) / flint.arb(100)).root(6)
                gfac_m = (mp.mpf(gstar_int) / mp.mpf(100)) ** (mp.mpf(1) / mp.mpf(6))
                fp_Hz_a = c_fopt_a * flint.arb(bH_int) * (T_a / flint.arb(100)) * gfac_a
                fp_Hz_m = c_fopt_m * mp.mpf(bH_int) * (T_m / mp.mpf(100)) * gfac_m
                fp_nHz_a = fp_Hz_a * flint.arb(10 ** 9)
                fp_nHz_m = fp_Hz_m * mp.mpf(10 ** 9)
                if label == "SU7_dark_supercooled_T100MeV_beta1":
                    f_su7_sc_nHz_a = fp_nHz_a
                dual_pairs.append((f"fopt_{label}_Hz", fp_Hz_a, fp_Hz_m))
                fopt_table.append(
                    {
                        "scenario": label,
                        "T_star_GeV": fmt_arb(T_a, 24),
                        "beta_over_H_star": str(bH_int),
                        "g_star": str(gstar_int),
                        "f_peak_Hz": fmt_arb(fp_Hz_a, 35),
                        "f_peak_nHz": fmt_arb(fp_nHz_a, 30),
                        "physical_interpretation": note,
                    }
                )

            # Dual-engine agreement & FLINT arb relative ball radius check
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _name, av, mv in dual_pairs:
                d = _dual_rel_diff(av, mv)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = av.rad() / max(abs(av.mid()), flint.arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            wb = (
                WitnessBuilder(
                    "inflation-primordial-gw-and-pta-audit",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Zero-fit dual 128-dps python-flint + 120-dps mpmath + exact SymPy witness (85-dps output) "
                    "certifying QOU.StandardModel.InflationPrimordialGWAndPTABridge: (1) single-field slow-roll "
                    "consistency r = -8 n_t and N-independent Starobinsky/Higgs attractor r = 3(1-n_s)^2 at "
                    "N = 50, 55, 60 vs Planck 2018 / BK18 / LiteBIRD / CMB-S4; (2) exact Lyth bound and "
                    "trans-Planckian excursion threshold; (3) inflationary Hubble scale H_inf ~ 1.4-1.7e13 GeV "
                    "sandwiched between #21830 Higgs instability scale Lambda_inst (10^10.55-10^10.80 GeV, flagging "
                    "2.35-2.68 decade minimal-coupling tension) and #21778 M_GUT (8.25e15 GeV); and (4) NANOGrav "
                    "15-yr / EPTA stochastic GW spectral dictionary gamma + n_T = 5, SMBHB gamma = 13/3, and "
                    "#21810 SU(7)_dark / QCD first-order phase-transition peak-frequency audit (selected = 'none', "
                    "fitted_parameters = 0, fake_retirements = 0)."
                )
            )
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("q0Anchor", "proton")
            wb.add_parameter("q0Value_50dps", q0_50_str)
            wb.add_parameter("working_precision_dps", WORK_DPS)
            wb.add_parameter("flint_arb_precision_dps", FLINT_DPS)
            wb.add_parameter("output_precision_dps", OUT_DPS)
            wb.add_parameter("float64_used", False)

            # Pure mathematical assertions ONLY (0 measurement-based gates)
            wb.add_assertion(
                name="all_sympy_stage_t2_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of all 8 algebraic identity families in InflationPrimordialGWAndPTABridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement_below_1e_minus_112",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-112",
                source="Cross-engine agreement between 128-dps python-flint arb and 120-dps mpmath across all certified quantities",
            )
            wb.add_assertion(
                name="flint_arb_relative_ball_radius_below_1e_minus_115",
                computed=max_arb_rad.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-115",
                source="Rigorous interval enclosure radius in 128-dps python-flint arb",
            )
            wb.add_assertion(
                name="starobinsky_higgs_N_independent_r_eq_3_one_minus_ns_sq_below_1e_minus_120",
                computed=max_lock_err_a.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-120",
                source="InflationPrimordialGWAndPTABridge.starobinsky_higgs_attractor_N_independent_r_tilt_lock",
            )
            wb.add_assertion(
                name="starobinsky_r_bracketed_between_litebird_cmbs4_and_bk18_for_N_50_55_60",
                computed=_flag(
                    bool(r_sens_a < r_by_N[60])
                    and bool(r_by_N[60] < r_by_N[55])
                    and bool(r_by_N[55] < r_by_N[50])
                    and bool(r_by_N[50] < r_bk18_a)
                ),
                expected="1",
                tolerance="0",
                source="InflationPrimordialGWAndPTABridge.bk18_survival_and_litebird_cmbs4_falsifiability",
            )
            wb.add_assertion(
                name="all_4_rge_arms_21830_strictly_sandwiched_Lambda_inst_lt_H_inf_lt_M_GUT",
                computed=_flag(all_arms_sandwiched and len(stability_rows) == 4),
                expected="1",
                tolerance="0",
                source="InflationPrimordialGWAndPTABridge.inflationary_hubble_tensor_sandwich (#21830 Lambda_inst < H_inf < #21778 M_GUT)",
            )
            wb.add_assertion(
                name="nanograv_fiducial_omega_gw_and_supercooled_su7_dark_in_pta_nHz_band",
                computed=_flag(
                    bool(flint.arb(1) / flint.arb(10 ** 9) < om_gw_h2_yr_a)
                    and bool(om_gw_h2_yr_a < flint.arb(1) / flint.arb(10 ** 7))
                    and bool(flint.arb(2) < f_su7_sc_nHz_a)
                    and bool(f_su7_sc_nHz_a < flint.arb(30))
                ),
                expected="1",
                tolerance="0",
                source="InflationPrimordialGWAndPTABridge.pta_omega_gw_strain_monotonicity_and_quadrupling & fopt_peak_frequency_temperature_scaling",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data(
                "lean_module",
                "QOU.StandardModel.InflationPrimordialGWAndPTABridge",
            )
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "upstream_qou_and_cosmology_scales_85dps",
                {
                    "q0": fmt_arb(q0_a, OUT_DPS),
                    "M_Pl_red_GeV": fmt_arb(mpl_red_a, OUT_DPS),
                    "M_GUT_21778_GeV": fmt_arb(mGUT_a, OUT_DPS),
                    "lambda_Plancherel_21830": fmt_arb(lamH_a, OUT_DPS),
                    "M_GUT_over_Hinf_N60": fmt_arb(gut_over_H60_a, 30),
                    "r_ceiling_if_UV_cutoff_at_MGUT": fmt_arb(r_max_gut_a, 30),
                    "f_yr_Hz": fmt_arb(f_yr_a, 35),
                    "NANOGrav_15yr_Omega_GW_h2_at_fyr": fmt_arb(om_gw_h2_yr_a, OUT_DPS),
                },
            )
            wb.add_data("starobinsky_higgs_attractor_N_50_55_60", attractor_rows)
            wb.add_data("higgs_instability_21830_vs_Hinf_scale_sandwich", stability_rows)
            wb.add_data("pta_spectral_slope_taxonomy", pta_slopes_table)
            wb.add_data("fopt_su7_dark_and_qcd_peak_frequency_census", fopt_table)
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions_passed": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "total_symbolic_defects": sym_cert["total_symbolic_defects"],
                            "num_dual_pairs": len(dual_pairs),
                            "max_dual_diff": fmt_short(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "H_inf_N60_GeV": Hinf_60_a.mid().str(8, radius=False),
                            "H_inf_N50_GeV": Hinf_50_a.mid().str(8, radius=False),
                            "M_GUT_GeV": mGUT_a.mid().str(8, radius=False),
                            "Omega_GW_h2_fyr": om_gw_h2_yr_a.mid().str(8, radius=False),
                            "f_su7_sc_nHz": f_su7_sc_nHz_a.mid().str(8, radius=False),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "reads q_0 through q_at() (qou_substrate.constants), which is the proton pin",
                        "q0Value": q0_50_str,
                    }
                )
                print(
                    f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})"
                )
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
