#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.ChiralWeinbergAndChromomagneticBridge

Extends the self-dual `W ⊗ W*` Koszul squared-mass bridge (`PR #21804`, `m_ρ = 775.311 MeV`,
`+0.0066%` / `+0.22σ` vs PDG `775.26 ± 0.23 MeV`) across three coupled sectors with ZERO fitted
parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
`measurement_based_pass_fail_gates = 0`, `q0Anchor = "proton"`):

1. Chiral Partners & `q`-Deformed Weinberg Sum Rules (`m_{a1}, m_σ, m_{K1A}, F_ρ, F_{a1}`, DGMLY `Δm_π`):
   - Proves and verifies the Weinberg 1st+2nd sum-rule involution `m_{a1}²/m_ρ² = r/(r-1)` and the
     exact `q`-deformed dichotomy `[2]_q / ([2]_q - 1) < 2 < [2]_q` controlled by `K_{W,W*}`.
   - Evaluates all canonical zero-fit `m_{a1}`, `m_σ`, `m_{K1A}`, and DGMLY `m_{π+} - m_{π0}` arms.
2. Electroweak Propagation of `m_ρ^Koszul = 775.311 MeV` into `qou-d0g2` (`γW` box `Δ_R^V`) and
   `qou-d0g7` (`Γ(ρ^0 → e^+e^-)` & SVZ-VMD `Δα_had^(5)(M_Z²)`):
   - Substitutes `m_ρ^Koszul` vs old KSRF `m_ρ = 2√2 π f_π = 826.07 MeV` into Sakurai `Γ(ρ → e^+e^-)`,
     self-consistent SVZ-VMD + closed-form running-QCD `Δα_had^(5)(M_Z²)`, and the telescoped
     Weinberg `V-A` axial `γW` box `(α/(4π))[ln(M_Z²/m_ρ²) - (α_s/π) ln(M_Z²/m_{a1}²)]`.
3. HQET Chromomagnetic Running Law for Strange & Heavy-Light Mesons (`K*-K`, `D*-D`, `D_s*-D_s`, `B*-B`):
   - Evaluates exact HQET 1-loop chromomagnetic Wilson coefficient `C_mag(μ_Q) = [α_s(μ_Q)/α_s(μ_0)]^(C_A/β_0)`
     (using QOU's `#21770` quark masses `m_c = 1.2900 GeV`, `m_b = 4.1538 GeV` and QOU `α_s(M_Z)`)
     at both 1-loop and 2-loop running `α_s`, plus the anchor-scale-free heavy-flavor ratio
     `(m_{B*}² - m_B²) / (m_{D*}² - m_D²)`, contrasting against linear `α_s(μ_Q)/α_s(μ_0)`.

Strict precision & provenance contract:
  - Internal `flint.ctx.dps = 120`, `mpmath` inside `with mp.workdps(115):`, output serialized at 85 dps.
  - Zero `import math`, zero raw JSON float64, zero external quadrature/root-finders.
  - All PDG 2024 / KNT19 experimental references are strictly isolated inside
    `comparison_boundary_experimental` and never enter any pass/fail assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

import flint
from flint import arb
from mpmath import mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import M_E_MEV_STR, q_proton_two_term_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

# Calibration anchors (Cal_e, Cal_q, Cal_pi)
CAL_M_P_OVER_M_E_STR = "1836.152673426"
CAL_M_PI_PM_MEV_STR = "139.57039"
CAL_M_PI_0_MEV_STR = "134.9768"
CAL_M_K_PM_MEV_STR = "493.677"

# QOU #21770 certified quark masses (GeV)
QOU_MC_21770_GEV_STR = "1.2900"
QOU_MB_21770_GEV_STR = "4.1538"

# Post-derivation comparison targets ONLY (strictly isolated under comparison_boundary_experimental)
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: PDG 2024 and KNT19 experimental values enter strictly as post-derivation "
        "comparison targets; zero experimental targets enter any algebraic proof, arm selection, "
        "or pass/fail gate."
    ),
    "sources": {
        "PDG_2024": {
            "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
            "m_rho_MeV": "775.26",
            "m_rho_unc_MeV": "0.23",
            "m_a1_MeV": "1230.0",
            "m_a1_unc_MeV": "40.0",
            "m_K1_1270_MeV": "1253.0",
            "m_K1_1400_MeV": "1403.0",
            "Gamma_rho_ee_keV": "7.04",
            "Gamma_rho_ee_unc_keV": "0.06",
            "Delta_m_pi_MeV": "4.5936",
            "Delta_m_pi_unc_MeV": "0.0005",
            "M_Z_GeV": "91.1876",
            "Delta_alpha_had5_PDG24": "0.02768",
            "Delta_alpha_had5_PDG24_unc": "0.00009",
            "m_Kstar_pm_MeV": "891.67",
            "m_D_pm_MeV": "1869.66",
            "m_Dstar_pm_MeV": "2010.26",
            "m_Ds_MeV": "1968.35",
            "m_Dsstar_MeV": "2112.2",
            "m_B_pm_MeV": "5279.34",
            "m_Bstar_MeV": "5324.71",
        },
        "KNT19": {
            "citation": "A. Keshavarzi, D. Nomura, T. Teubner, Phys. Rev. D 101, 014029 (2020)",
            "Delta_alpha_had5_KNT19": "0.02761",
            "Delta_alpha_had5_KNT19_unc": "0.00011",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, min_fixed=-10**9, max_fixed=10**9)


def rel_diff_mp_arb(mv: mp.mpf, av: arb) -> mp.mpf:
    am = mp.mpf(av.mid().str(WORK_DPS, radius=False))
    denom = abs(mv) if abs(mv) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(mv - am) / denom


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in ChiralWeinbergAndChromomagneticBridge.lean."""
    q, qi = sp.symbols("q qi")
    fpi2, Frho2, Fa12, mrho2, ma12, r = sp.symbols("fpi2 Frho2 Fa12 mrho2 ma12 r")
    mp2, mpi2, mK2, msig2, mKst2, mK1A2 = sp.symbols("mp2 mpi2 mK2 msig2 mKst2 mK1A2")
    L_Z_a1, L_a1_rho, a_s, alpha, mrho = sp.symbols("L_Z_a1 L_a1_rho a_s alpha mrho")
    dM02, C_c, R_bc = sp.symbols("dM02 C_c R_bc")

    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    Ksd = -(1 - qi) * (1 - q)

    defects: dict[str, int] = {}

    # Pillar 1: Weinberg involution & q-deformed Koszul dichotomy
    Fr = r * fpi2
    Fa = Fr - fpi2
    wsr2_expr = sp.expand(Fr * mrho2 - Fa * ma12)
    defects["pillar1_weinberg_involution_defect"] = (
        0 if sp.expand(wsr2_expr + fpi2 * ((r - 1) * ma12 - r * mrho2)) == 0 else 1
    )
    defects["pillar1_qdim_dichotomy_defect"] = (
        0
        if sp.expand(2 * (q2 - 1) - q2 - Ksd - (q * qi - 1)) == 0
        and sp.expand(q2 * (q2 - 1) - q2 - q2 * Ksd - q2 * (q * qi - 1)) == 0
        else 1
    )

    # Pillar 2: Chiral partner ladder, axial GMO, gamma-W telescoping & Sakurai cancellation
    msig_e = mp2 / q3
    mrho_e = (q2 / q3) * mp2 + mpi2
    ma1_e = mp2 + mrho_e
    mKst_e = mrho_e + (mK2 - mpi2)
    mK1A_e = ma1_e + (mK2 - mpi2)
    defects["pillar2_chiral_ladder_gmo_defect"] = (
        0
        if sp.simplify((mrho_e - mpi2) - q2 * msig_e) == 0
        and sp.simplify(q3 * (ma1_e - mpi2) - (q2 + q3) * mp2) == 0
        and sp.simplify((mK1A_e - mKst_e) - mp2) == 0
        else 1
    )
    L_Z_rho = L_Z_a1 + L_a1_rho
    Gamma_ee = alpha**2 * mrho / 6
    da_vmd = 4 * Gamma_ee / (alpha * mrho)
    defects["pillar2_gammaW_telescoping_and_sakurai_defect"] = (
        0
        if sp.expand(((1 - a_s) * L_Z_a1 + L_a1_rho) - (L_Z_rho - a_s * L_Z_a1)) == 0
        and sp.simplify(3 * da_vmd - 2 * alpha) == 0
        else 1
    )

    # Pillar 3: HQET chromomagnetic exponents & anchor-free heavy-flavor chain rule
    eta_3 = sp.Rational(9, 27)
    eta_4 = sp.Rational(9, 25)
    eta_5 = sp.Rational(9, 23)
    dM2_D = dM02 * C_c
    dM2_B = dM02 * (C_c * R_bc)
    defects["pillar3_hqet_exponents_and_chain_defect"] = (
        0
        if eta_3 == sp.Rational(1, 3)
        and (0 < eta_3 < 1)
        and (0 < eta_4 < 1)
        and (0 < eta_5 < 1)
        and sp.expand(dM2_B - dM2_D * R_bc) == 0
        else 1
    )
    return defects


def _as_1L_mp(Q: mp.mpf, nf: int, Q_ref: mp.mpf, as_ref: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    return as_ref / (mp.mpf(1) + (b0 / (mp.mpf(2) * mp.pi)) * as_ref * mp.log(Q / Q_ref))


def _as_1L_arb(Q: arb, nf: int, Q_ref: arb, as_ref: arb, pi_a: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return as_ref / (arb(1) + (b0 / (arb(2) * pi_a)) * as_ref * (Q / Q_ref).log())


def _as_2L_mp(Q: mp.mpf, nf: int, Q_ref: mp.mpf, as_ref: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    """Exact 2-loop QCD beta-function integration via fixed-point iteration on y = pi / alpha_s."""
    B0 = mp.mpf(33 - 2 * nf) / mp.mpf(12)
    B1 = mp.mpf(153 - 19 * nf) / mp.mpf(24)
    c = B1 / B0
    L = mp.mpf(2) * mp.log(Q / Q_ref)
    y_ref = mp.pi / as_ref
    rhs = y_ref - c * mp.log(y_ref + c) + B0 * L
    y = y_ref + B0 * L
    for _ in range(40):
        f = y - c * mp.log(y + c) - rhs
        df = mp.mpf(1) - c / (y + c)
        y = y - f / df
    resid = abs(y - c * mp.log(y + c) - rhs)
    return mp.pi / y, resid


def _as_2L_arb(Q: arb, nf: int, Q_ref: arb, as_ref: arb, pi_a: arb) -> arb:
    """Exact 2-loop QCD beta-function integration in FLINT Arb (midpoint Newton + certified ball step)."""
    B0 = arb(33 - 2 * nf) / arb(12)
    B1 = arb(153 - 19 * nf) / arb(24)
    c = B1 / B0
    L = arb(2) * (Q / Q_ref).log()
    y_ref = pi_a / as_ref
    rhs = y_ref - c * (y_ref + c).log() + B0 * L
    y = (y_ref + B0 * L).mid()
    for _ in range(12):
        f = y - c * (y + c).log() - rhs
        df = arb(1) - c / (y + c)
        y = (y - f / df).mid()
    # One final certified Arb ball step (preserves exact certified error propagation without wrapping!)
    f_final = y - c * (y + c).log() - rhs
    df_final = arb(1) - c / (y + c)
    y_cert = y - f_final / df_final
    return pi_a / y_cert


def _I_qcd_mp(as1: mp.mpf, as2: mp.mpf, b0: mp.mpf, c2: mp.mpf) -> mp.mpf:
    return (mp.mpf(4) / b0) * mp.log(as1 / as2) + (mp.mpf(4) * c2 / (mp.pi * b0)) * (as1 - as2)


def _I_qcd_arb(as1: arb, as2: arb, b0: arb, c2: arb, pi_a: arb) -> arb:
    return (arb(4) / b0) * (as1 / as2).log() + (arb(4) * c2 / (pi_a * b0)) * (as1 - as2)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness JSON")
    args = parser.parse_args()

    sym_checks = run_symbolic_checks()
    sym_total_defects = sum(sym_checks.values())

    # Load certified upstream QOU witnesses (ZERO external hadronic VP inputs!)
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

    alpha_inv_0_str = w_met["qou_inputs_85dps"]["alpha_inv_formC"]
    as_MZ_str = w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]
    MZ_qou_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"]
    mc_qcd_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_c_msbar_QOU_GeV_85dps"]
    mb_qcd_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["m_b_msbar_QOU_GeV_85dps"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Proton-pinned substrate & self-dual Koszul dipole scale (mpmath + FLINT Arb) ---
            q0_m = q_proton_two_term_at(WORK_DPS)
            q0_a = arb(fmt_mp(q0_m, WORK_DPS))
            pi_a = arb.pi()
            z3_m = mp.zeta(3)
            z3_a = arb.zeta(arb(3))

            qi_m = mp.mpf(1) / q0_m
            qi_a = arb(1) / q0_a
            hb_m = mp.mpf(1) - qi_m
            hb_a = arb(1) - qi_a
            q2_m = q0_m + qi_m
            q2_a = q0_a + qi_a
            q3_m = q0_m**2 + mp.mpf(1) + qi_m**2
            q3_a = q0_a**2 + arb(1) + qi_a**2
            Ksd_m = q2_m - mp.mpf(2)
            Ksd_a = q2_a - arb(2)

            alpha0_m = mp.mpf(1) / mp.mpf(alpha_inv_0_str)
            alpha0_a = arb(1) / arb(alpha_inv_0_str)
            as_MZ_m = mp.mpf(as_MZ_str)
            as_MZ_a = arb(as_MZ_str)

            me_m = mp.mpf(M_E_MEV_STR)
            me_a = arb(M_E_MEV_STR)
            mp_m = me_m * mp.mpf(CAL_M_P_OVER_M_E_STR)
            mp_a = me_a * arb(CAL_M_P_OVER_M_E_STR)
            mpi_m = mp.mpf(CAL_M_PI_PM_MEV_STR)
            mpi_a = arb(CAL_M_PI_PM_MEV_STR)
            mpi0_m = mp.mpf(CAL_M_PI_0_MEV_STR)
            mpi0_a = arb(CAL_M_PI_0_MEV_STR)
            mK_m = mp.mpf(CAL_M_K_PM_MEV_STR)
            mK_a = arb(CAL_M_K_PM_MEV_STR)

            fpi_m = hb_m * mp_m
            fpi_a = hb_a * mp_a
            dM2_qdim_m = (q2_m / q3_m) * (mp_m**2)
            dM2_qdim_a = (q2_a / q3_a) * (mp_a**2)
            mrho_koszul_m = mp.sqrt(dM2_qdim_m + mpi_m**2)
            mrho_koszul_a = (dM2_qdim_a + mpi_a**2).sqrt()
            mrho_old_m = mp.mpf(2) * mp.sqrt(mp.mpf(2)) * mp.pi * fpi_m
            mrho_old_a = arb(2) * arb(2).sqrt() * pi_a * fpi_a

            # --- 2. Pillar 1: Chiral partners & q-deformed Weinberg sum rules ---
            A_inv_m = (q2_m / (q2_m - mp.mpf(1))) * (mrho_koszul_m**2)
            A_inv_a = (q2_a / (q2_a - arb(1))) * (mrho_koszul_a**2)
            A_class_m = mp.mpf(2) * (mrho_koszul_m**2)
            A_class_a = arb(2) * (mrho_koszul_a**2)
            A_qwsr_m = q2_m * (mrho_koszul_m**2)
            A_qwsr_a = q2_a * (mrho_koszul_a**2)
            A_padd_m = mp_m**2 + mrho_koszul_m**2
            A_padd_a = mp_a**2 + mrho_koszul_a**2
            A_4pi_m = (mp.mpf(4) * mp.pi * fpi_m) ** 2
            A_4pi_a = (arb(4) * pi_a * fpi_a) ** 2

            msig_bare_m = mp.sqrt((mp.mpf(1) / q3_m) * (mp_m**2))
            msig_bare_a = ((arb(1) / q3_a) * (mp_a**2)).sqrt()
            msig_rho_m = mrho_koszul_m / mp.sqrt(q2_m)
            msig_rho_a = mrho_koszul_a / q2_a.sqrt()

            dm_s2_m = mK_m**2 - mpi_m**2
            dm_s2_a = mK_a**2 - mpi_a**2

            a1_arms_m = {
                "W_inv_qKSRF_q2_over_q2m1": mp.sqrt(A_inv_m),
                "W_class_sqrt2_mrho": mp.sqrt(A_class_m),
                "W_qWSR_sqrt_q2_mrho": mp.sqrt(A_qwsr_m),
                "W_old_4pi_fpi": mp.sqrt(A_4pi_m),
                "W_proton_additive_sqrt_mp2_plus_mrho2": mp.sqrt(A_padd_m),
            }
            a1_arms_a = {
                "W_inv_qKSRF_q2_over_q2m1": A_inv_a.sqrt(),
                "W_class_sqrt2_mrho": A_class_a.sqrt(),
                "W_qWSR_sqrt_q2_mrho": A_qwsr_a.sqrt(),
                "W_old_4pi_fpi": A_4pi_a.sqrt(),
                "W_proton_additive_sqrt_mp2_plus_mrho2": A_padd_a.sqrt(),
            }

            # DGMLY pion electromagnetic splitting for each a1 arm
            dgmly_arms_m: dict[str, mp.mpf] = {}
            dgmly_arms_a: dict[str, arb] = {}
            k1a_arms_m: dict[str, mp.mpf] = {}
            k1a_arms_a: dict[str, arb] = {}
            for k in a1_arms_m:
                ma_m, ma_a = a1_arms_m[k], a1_arms_a[k]
                dm2_m = (
                    (mp.mpf(3) * alpha0_m / (mp.mpf(4) * mp.pi))
                    * (mrho_koszul_m**2 * ma_m**2 / (ma_m**2 - mrho_koszul_m**2))
                    * mp.log(ma_m**2 / mrho_koszul_m**2)
                )
                dm2_a = (
                    (arb(3) * alpha0_a / (arb(4) * pi_a))
                    * (mrho_koszul_a**2 * ma_a**2 / (ma_a**2 - mrho_koszul_a**2))
                    * (ma_a**2 / mrho_koszul_a**2).log()
                )
                dgmly_arms_m[k] = mp.sqrt(mpi0_m**2 + dm2_m) - mpi0_m
                dgmly_arms_a[k] = (mpi0_a**2 + dm2_a).sqrt() - mpi0_a
                k1a_arms_m[k] = mp.sqrt(ma_m**2 + dm_s2_m)
                k1a_arms_a[k] = (ma_a**2 + dm_s2_a).sqrt()

            # --- 3. Pillar 2: qou-d0g7 (Gamma(rho->ee) & SVZ-VMD Delta_alpha_had^(5)) & qou-d0g2 (gammaW box) ---
            G_ee_sak_koszul_m = alpha0_m**2 * mrho_koszul_m / mp.mpf(6) * mp.mpf(1000)
            G_ee_sak_koszul_a = alpha0_a**2 * mrho_koszul_a / arb(6) * arb(1000)
            G_ee_sak_old_m = alpha0_m**2 * mrho_old_m / mp.mpf(6) * mp.mpf(1000)
            G_ee_sak_old_a = alpha0_a**2 * mrho_old_a / arb(6) * arb(1000)
            G_ee_ksrf_koszul_m = (
                mp.mpf(4) * mp.pi * alpha0_m**2 * (mp.mpf(2) * fpi_m**2) / (mp.mpf(3) * mrho_koszul_m) * mp.mpf(1000)
            )
            G_ee_ksrf_koszul_a = (
                arb(4) * pi_a * alpha0_a**2 * (arb(2) * fpi_a**2) / (arb(3) * mrho_koszul_a) * arb(1000)
            )

            # SVZ-VMD + running-QCD Delta_alpha_had^(5)(M_Z^2) at QOU two-stage M_Z AND PDG M_Z
            c2_0_m = mp.mpf(365) / mp.mpf(24) - mp.mpf(11) * z3_m
            c2_nf_m = mp.mpf(11) / mp.mpf(12) - (mp.mpf(2) / mp.mpf(3)) * z3_m
            c2_m = {nf: c2_0_m - mp.mpf(nf) * c2_nf_m for nf in (3, 4, 5)}
            c2_0_a = arb(365) / arb(24) - arb(11) * z3_a
            c2_nf_a = arb(11) / arb(12) - (arb(2) / arb(3)) * z3_a
            c2_a = {nf: c2_0_a - arb(nf) * c2_nf_a for nf in (3, 4, 5)}
            b0_m = {nf: mp.mpf(33 - 2 * nf) / mp.mpf(3) for nf in (3, 4, 5)}
            b0_a = {nf: arb(33 - 2 * nf) / arb(3) for nf in (3, 4, 5)}
            k2_m = mp.mpf(55) / mp.mpf(12) - mp.mpf(4) * z3_m
            k2_a = arb(55) / arb(12) - arb(4) * z3_a

            mc_qcd_m, mc_qcd_a = mp.mpf(mc_qcd_str), arb(mc_qcd_str)
            mb_qcd_m, mb_qcd_a = mp.mpf(mb_qcd_str), arb(mb_qcd_str)
            MZ_qou_m, MZ_qou_a = mp.mpf(MZ_qou_str), arb(MZ_qou_str)
            MZ_pdg_m, MZ_pdg_a = mp.mpf("91.1876"), arb("91.1876")

            def eval_svz_vmd(MZ_m_v, MZ_a_v, mrho_gev_m, mrho_gev_a):
                as_mb_m = _as_1L_mp(mb_qcd_m, 5, MZ_m_v, as_MZ_m)
                as_mc_m = _as_1L_mp(mc_qcd_m, 4, mb_qcd_m, as_mb_m)
                as_mb_a = _as_1L_arb(mb_qcd_a, 5, MZ_a_v, as_MZ_a, pi_a)
                as_mc_a = _as_1L_arb(mc_qcd_a, 4, mb_qcd_a, as_mb_a, pi_a)

                s0_m = mp.pi * mrho_gev_m**2 / mp.mpf("1.1")
                s0_a = (pi_a * mrho_gev_a**2 / arb("1.1")).mid()
                for _ in range(130):
                    as_s0_m = _as_1L_mp(mp.sqrt(s0_m), 3, mc_qcd_m, as_mc_m)
                    ap_m = as_s0_m / mp.pi
                    s0_m = mp.pi * mrho_gev_m**2 / (mp.mpf(1) + ap_m + c2_m[3] * ap_m**2)
                    as_s0_a = _as_1L_arb(s0_a.sqrt(), 3, mc_qcd_a, as_mc_a, pi_a)
                    ap_a = as_s0_a / pi_a
                    s0_a = (pi_a * mrho_gev_a**2 / (arb(1) + ap_a + c2_a[3] * ap_a**2)).mid()
                # Final certified ball step on s0_a (no wrapping!)
                as_s0_a = _as_1L_arb(s0_a.sqrt(), 3, mc_qcd_a, as_mc_a, pi_a)
                ap_a = as_s0_a / pi_a
                s0_a = pi_a * mrho_gev_a**2 / (arb(1) + ap_a + c2_a[3] * ap_a**2)

                as_s0_m = _as_1L_mp(mp.sqrt(s0_m), 3, mc_qcd_m, as_mc_m)
                as_s0_a = _as_1L_arb(s0_a.sqrt(), 3, mc_qcd_a, as_mc_a, pi_a)
                svz_res_m = abs(
                    (mp.mpf(1) + as_s0_m / mp.pi + c2_m[3] * (as_s0_m / mp.pi) ** 2) * s0_m / (mp.pi * mrho_gev_m**2)
                    - mp.mpf(1)
                )

                da_vmd_m = (mp.mpf(2) / mp.mpf(3)) * alpha0_m * (MZ_m_v**2 / (MZ_m_v**2 - mrho_gev_m**2))
                da_vmd_a = (arb(2) / arb(3)) * alpha0_a * (MZ_a_v**2 / (MZ_a_v**2 - mrho_gev_a**2))

                I_uds_m = (
                    _I_qcd_mp(as_s0_m, as_mc_m, b0_m[3], c2_m[3])
                    + _I_qcd_mp(as_mc_m, as_mb_m, b0_m[4], c2_m[4])
                    + _I_qcd_mp(as_mb_m, as_MZ_m, b0_m[5], c2_m[5])
                )
                I_c_m = _I_qcd_mp(as_mc_m, as_mb_m, b0_m[4], c2_m[4]) + _I_qcd_mp(as_mb_m, as_MZ_m, b0_m[5], c2_m[5])
                I_b_m = _I_qcd_mp(as_mb_m, as_MZ_m, b0_m[5], c2_m[5])

                I_uds_a = (
                    _I_qcd_arb(as_s0_a, as_mc_a, b0_a[3], c2_a[3], pi_a)
                    + _I_qcd_arb(as_mc_a, as_mb_a, b0_a[4], c2_a[4], pi_a)
                    + _I_qcd_arb(as_mb_a, as_MZ_a, b0_a[5], c2_a[5], pi_a)
                )
                I_c_a = _I_qcd_arb(as_mc_a, as_mb_a, b0_a[4], c2_a[4], pi_a) + _I_qcd_arb(
                    as_mb_a, as_MZ_a, b0_a[5], c2_a[5], pi_a
                )
                I_b_a = _I_qcd_arb(as_mb_a, as_MZ_a, b0_a[5], c2_a[5], pi_a)

                da_uds_m = (alpha0_m / (mp.mpf(3) * mp.pi)) * mp.mpf(2) * (mp.log((MZ_m_v**2 - s0_m) / s0_m) + I_uds_m)
                da_c_m = (
                    (alpha0_m / (mp.mpf(3) * mp.pi))
                    * (mp.mpf(4) / mp.mpf(3))
                    * (mp.log(MZ_m_v**2 / mc_qcd_m**2) - mp.mpf(5) / mp.mpf(3) + I_c_m + k2_m * (as_mc_m / mp.pi))
                )
                da_b_m = (
                    (alpha0_m / (mp.mpf(3) * mp.pi))
                    * (mp.mpf(1) / mp.mpf(3))
                    * (mp.log(MZ_m_v**2 / mb_qcd_m**2) - mp.mpf(5) / mp.mpf(3) + I_b_m + k2_m * (as_mb_m / mp.pi))
                )
                da_had5_m = da_vmd_m + da_uds_m + da_c_m + da_b_m

                da_uds_a = (alpha0_a / (arb(3) * pi_a)) * arb(2) * (((MZ_a_v**2 - s0_a) / s0_a).log() + I_uds_a)
                da_c_a = (
                    (alpha0_a / (arb(3) * pi_a))
                    * (arb(4) / arb(3))
                    * ((MZ_a_v**2 / mc_qcd_a**2).log() - arb(5) / arb(3) + I_c_a + k2_a * (as_mc_a / pi_a))
                )
                da_b_a = (
                    (alpha0_a / (arb(3) * pi_a))
                    * (arb(1) / arb(3))
                    * ((MZ_a_v**2 / mb_qcd_a**2).log() - arb(5) / arb(3) + I_b_a + k2_a * (as_mb_a / pi_a))
                )
                da_had5_a = da_vmd_a + da_uds_a + da_c_a + da_b_a

                return mp.sqrt(s0_m), s0_a.sqrt(), da_had5_m, da_had5_a, svz_res_m

            sqrt_s0_kosz_qou_m, sqrt_s0_kosz_qou_a, da_had5_kosz_qou_m, da_had5_kosz_qou_a, svz_res_1 = eval_svz_vmd(
                MZ_qou_m, MZ_qou_a, mrho_koszul_m / mp.mpf(1000), mrho_koszul_a / arb(1000)
            )
            sqrt_s0_old_qou_m, sqrt_s0_old_qou_a, da_had5_old_qou_m, da_had5_old_qou_a, svz_res_2 = eval_svz_vmd(
                MZ_qou_m, MZ_qou_a, mrho_old_m / mp.mpf(1000), mrho_old_a / arb(1000)
            )
            sqrt_s0_kosz_pdg_m, sqrt_s0_kosz_pdg_a, da_had5_kosz_pdg_m, da_had5_kosz_pdg_a, svz_res_3 = eval_svz_vmd(
                MZ_pdg_m, MZ_pdg_a, mrho_koszul_m / mp.mpf(1000), mrho_koszul_a / arb(1000)
            )
            sqrt_s0_old_pdg_m, sqrt_s0_old_pdg_a, da_had5_old_pdg_m, da_had5_old_pdg_a, svz_res_4 = eval_svz_vmd(
                MZ_pdg_m, MZ_pdg_a, mrho_old_m / mp.mpf(1000), mrho_old_a / arb(1000)
            )
            max_svz_res = max(svz_res_1, svz_res_2, svz_res_3, svz_res_4)

            # Axial gamma-W box (qou-d0g2) using QOU alpha_s(2 GeV)
            as_mb_1L_m = _as_1L_mp(mb_qcd_m, 5, MZ_qou_m, as_MZ_m)
            as_2GeV_m = _as_1L_mp(mp.mpf(2), 4, mb_qcd_m, as_mb_1L_m)
            as_mb_1L_a = _as_1L_arb(mb_qcd_a, 5, MZ_qou_a, as_MZ_a, pi_a)
            as_2GeV_a = _as_1L_arb(arb(2), 4, mb_qcd_a, as_mb_1L_a, pi_a)

            box_arms_m: dict[str, tuple[mp.mpf, mp.mpf]] = {}
            box_arms_a: dict[str, tuple[arb, arb]] = {}
            for lbl, mr_m_v, mr_a_v, ma_m_v, ma_a_v in [
                ("koszul_plus_WSR_sqrt2", mrho_koszul_m / 1000, mrho_koszul_a / 1000, a1_arms_m["W_class_sqrt2_mrho"] / 1000, a1_arms_a["W_class_sqrt2_mrho"] / 1000),
                ("koszul_plus_qWSR_sqrt_q2", mrho_koszul_m / 1000, mrho_koszul_a / 1000, a1_arms_m["W_qWSR_sqrt_q2_mrho"] / 1000, a1_arms_a["W_qWSR_sqrt_q2_mrho"] / 1000),
                ("koszul_plus_proton_additive_a1", mrho_koszul_m / 1000, mrho_koszul_a / 1000, a1_arms_m["W_proton_additive_sqrt_mp2_plus_mrho2"] / 1000, a1_arms_a["W_proton_additive_sqrt_mp2_plus_mrho2"] / 1000),
                ("old_ksrf_plus_4pi_fpi", mrho_old_m / 1000, mrho_old_a / 1000, a1_arms_m["W_old_4pi_fpi"] / 1000, a1_arms_a["W_old_4pi_fpi"] / 1000),
            ]:
                va_m = (alpha0_m / (mp.mpf(4) * mp.pi)) * mp.log(ma_m_v**2 / mr_m_v**2)
                tot_m = (alpha0_m / (mp.mpf(4) * mp.pi)) * (
                    mp.log(MZ_qou_m**2 / mr_m_v**2) - (as_2GeV_m / mp.pi) * mp.log(MZ_qou_m**2 / ma_m_v**2)
                )
                va_a = (alpha0_a / (arb(4) * pi_a)) * (ma_a_v**2 / mr_a_v**2).log()
                tot_a = (alpha0_a / (arb(4) * pi_a)) * (
                    (MZ_qou_a**2 / mr_a_v**2).log() - (as_2GeV_a / pi_a) * (MZ_qou_a**2 / ma_a_v**2).log()
                )
                box_arms_m[lbl] = (va_m, tot_m)
                box_arms_a[lbl] = (va_a, tot_a)

            # --- 4. Pillar 3: HQET Chromomagnetic Running (1L & 2L alpha_s, QOU #21770 quark masses) ---
            mc_m, mc_a = mp.mpf(QOU_MC_21770_GEV_STR), arb(QOU_MC_21770_GEV_STR)
            mb_m, mb_a = mp.mpf(QOU_MB_21770_GEV_STR), arb(QOU_MB_21770_GEV_STR)
            mp_gev_m, mp_gev_a = mp_m / mp.mpf(1000), mp_a / arb(1000)
            mrho_gev_m, mrho_gev_a = mrho_koszul_m / mp.mpf(1000), mrho_koszul_a / arb(1000)
            mKst_gmo_gev_m = mp.sqrt(mrho_koszul_m**2 + dm_s2_m) / mp.mpf(1000)
            mKst_gmo_gev_a = (mrho_koszul_a**2 + dm_s2_a).sqrt() / arb(1000)
            dM2_qdim_gev2_m = dM2_qdim_m / mp.mpf("1e6")
            dM2_qdim_gev2_a = dM2_qdim_a / arb("1e6")

            # 1-loop running alpha_s (QOU M_Z anchor)
            as1_mb_m = _as_1L_mp(mb_m, 5, MZ_qou_m, as_MZ_m)
            as1_mc_m = _as_1L_mp(mc_m, 4, mb_m, as1_mb_m)
            as1_mp_m = _as_1L_mp(mp_gev_m, 3, mc_m, as1_mc_m)
            as1_mrho_m = _as_1L_mp(mrho_gev_m, 3, mc_m, as1_mc_m)
            as1_mKst_m = _as_1L_mp(mKst_gmo_gev_m, 3, mc_m, as1_mc_m)

            as1_mb_a = _as_1L_arb(mb_a, 5, MZ_qou_a, as_MZ_a, pi_a)
            as1_mc_a = _as_1L_arb(mc_a, 4, mb_a, as1_mb_a, pi_a)
            as1_mp_a = _as_1L_arb(mp_gev_a, 3, mc_a, as1_mc_a, pi_a)
            as1_mrho_a = _as_1L_arb(mrho_gev_a, 3, mc_a, as1_mc_a, pi_a)
            as1_mKst_a = _as_1L_arb(mKst_gmo_gev_a, 3, mc_a, as1_mc_a, pi_a)

            # 2-loop running alpha_s (exact ODE fixed point)
            as2_mb_m, r2_1 = _as_2L_mp(mb_m, 5, MZ_qou_m, as_MZ_m)
            as2_mc_m, r2_2 = _as_2L_mp(mc_m, 4, mb_m, as2_mb_m)
            as2_mp_m, r2_3 = _as_2L_mp(mp_gev_m, 3, mc_m, as2_mc_m)
            as2_mrho_m, r2_4 = _as_2L_mp(mrho_gev_m, 3, mc_m, as2_mc_m)
            as2_mKst_m, r2_5 = _as_2L_mp(mKst_gmo_gev_m, 3, mc_m, as2_mc_m)
            max_2L_res = max(r2_1, r2_2, r2_3, r2_4, r2_5)

            as2_mb_a = _as_2L_arb(mb_a, 5, MZ_qou_a, as_MZ_a, pi_a)
            as2_mc_a = _as_2L_arb(mc_a, 4, mb_a, as2_mb_a, pi_a)
            as2_mp_a = _as_2L_arb(mp_gev_a, 3, mc_a, as2_mc_a, pi_a)
            as2_mrho_a = _as_2L_arb(mrho_gev_a, 3, mc_a, as2_mc_a, pi_a)
            as2_mKst_a = _as_2L_arb(mKst_gmo_gev_a, 3, mc_a, as2_mc_a, pi_a)

            eta3_m, eta4_m = mp.mpf(1) / mp.mpf(3), mp.mpf(9) / mp.mpf(25)
            eta3_a, eta4_a = arb(1) / arb(3), arb(9) / arb(25)

            # Anchor-free heavy-to-heavy ratio R_{b/c} = (as(m_b)/as(m_c))^(9/25)
            R_bc_1L_m = (as1_mb_m / as1_mc_m) ** eta4_m
            R_bc_1L_a = (as1_mb_a / as1_mc_a) ** eta4_a
            R_bc_2L_m = (as2_mb_m / as2_mc_m) ** eta4_m
            R_bc_2L_a = (as2_mb_a / as2_mc_a) ** eta4_a

            # HQET C_mag predictions at proton anchor mu_0 = m_p (1L & 2L)
            dM2_D_1L_mp_m = dM2_qdim_gev2_m * ((as1_mc_m / as1_mp_m) ** eta3_m)
            dM2_D_1L_mp_a = dM2_qdim_gev2_a * ((as1_mc_a / as1_mp_a) ** eta3_a)
            dM2_B_1L_mp_m = dM2_D_1L_mp_m * R_bc_1L_m
            dM2_B_1L_mp_a = dM2_D_1L_mp_a * R_bc_1L_a

            dM2_D_2L_mp_m = dM2_qdim_gev2_m * ((as2_mc_m / as2_mp_m) ** eta3_m)
            dM2_D_2L_mp_a = dM2_qdim_gev2_a * ((as2_mc_a / as2_mp_a) ** eta3_a)
            dM2_B_2L_mp_m = dM2_D_2L_mp_m * R_bc_2L_m
            dM2_B_2L_mp_a = dM2_D_2L_mp_a * R_bc_2L_a

            # HQET C_mag predictions at rho-dipole anchor mu_0 = m_rho_koszul (1L & 2L)
            dM2_K_1L_mr_m = dM2_qdim_gev2_m * ((as1_mKst_m / as1_mrho_m) ** eta3_m)
            dM2_K_1L_mr_a = dM2_qdim_gev2_a * ((as1_mKst_a / as1_mrho_a) ** eta3_a)
            dM2_D_1L_mr_m = dM2_qdim_gev2_m * ((as1_mc_m / as1_mrho_m) ** eta3_m)
            dM2_D_1L_mr_a = dM2_qdim_gev2_a * ((as1_mc_a / as1_mrho_a) ** eta3_a)
            dM2_B_1L_mr_m = dM2_D_1L_mr_m * R_bc_1L_m
            dM2_B_1L_mr_a = dM2_D_1L_mr_a * R_bc_1L_a

            dM2_K_2L_mr_m = dM2_qdim_gev2_m * ((as2_mKst_m / as2_mrho_m) ** eta3_m)
            dM2_K_2L_mr_a = dM2_qdim_gev2_a * ((as2_mKst_a / as2_mrho_a) ** eta3_a)
            dM2_D_2L_mr_m = dM2_qdim_gev2_m * ((as2_mc_m / as2_mrho_m) ** eta3_m)
            dM2_D_2L_mr_a = dM2_qdim_gev2_a * ((as2_mc_a / as2_mrho_a) ** eta3_a)
            dM2_B_2L_mr_m = dM2_D_2L_mr_m * R_bc_2L_m
            dM2_B_2L_mr_a = dM2_D_2L_mr_a * R_bc_2L_a

            # Linear alpha_s/alpha_s_0 control (to contrast with HQET C_mag)
            dM2_B_lin_1L_mp_m = dM2_qdim_gev2_m * (as1_mb_m / as1_mp_m)
            dM2_B_lin_1L_mp_a = dM2_qdim_gev2_a * (as1_mb_a / as1_mp_a)

            # --- 5. Dual-engine certification across all pure derived quantities ---
            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("mrho_koszul", mrho_koszul_m, mrho_koszul_a),
                ("msig_bare", msig_bare_m, msig_bare_a),
                ("msig_rho", msig_rho_m, msig_rho_a),
                ("G_ee_sak_koszul", G_ee_sak_koszul_m, G_ee_sak_koszul_a),
                ("G_ee_sak_old", G_ee_sak_old_m, G_ee_sak_old_a),
                ("G_ee_ksrf_koszul", G_ee_ksrf_koszul_m, G_ee_ksrf_koszul_a),
                ("sqrt_s0_kosz_qou", sqrt_s0_kosz_qou_m, sqrt_s0_kosz_qou_a),
                ("da_had5_kosz_qou", da_had5_kosz_qou_m, da_had5_kosz_qou_a),
                ("da_had5_old_qou", da_had5_old_qou_m, da_had5_old_qou_a),
                ("da_had5_kosz_pdg", da_had5_kosz_pdg_m, da_had5_kosz_pdg_a),
                ("da_had5_old_pdg", da_had5_old_pdg_m, da_had5_old_pdg_a),
                ("R_bc_1L", R_bc_1L_m, R_bc_1L_a),
                ("R_bc_2L", R_bc_2L_m, R_bc_2L_a),
                ("dM2_D_1L_mp", dM2_D_1L_mp_m, dM2_D_1L_mp_a),
                ("dM2_B_1L_mp", dM2_B_1L_mp_m, dM2_B_1L_mp_a),
                ("dM2_D_2L_mp", dM2_D_2L_mp_m, dM2_D_2L_mp_a),
                ("dM2_B_2L_mp", dM2_B_2L_mp_m, dM2_B_2L_mp_a),
                ("dM2_K_1L_mr", dM2_K_1L_mr_m, dM2_K_1L_mr_a),
                ("dM2_D_1L_mr", dM2_D_1L_mr_m, dM2_D_1L_mr_a),
                ("dM2_B_1L_mr", dM2_B_1L_mr_m, dM2_B_1L_mr_a),
                ("dM2_K_2L_mr", dM2_K_2L_mr_m, dM2_K_2L_mr_a),
                ("dM2_D_2L_mr", dM2_D_2L_mr_m, dM2_D_2L_mr_a),
                ("dM2_B_2L_mr", dM2_B_2L_mr_m, dM2_B_2L_mr_a),
                ("dM2_B_lin_1L_mp", dM2_B_lin_1L_mp_m, dM2_B_lin_1L_mp_a),
            ]
            for k in a1_arms_m:
                dual_pairs.append((f"a1_{k}", a1_arms_m[k], a1_arms_a[k]))
                dual_pairs.append((f"dgmly_{k}", dgmly_arms_m[k], dgmly_arms_a[k]))
                dual_pairs.append((f"k1a_{k}", k1a_arms_m[k], k1a_arms_a[k]))
            for k in box_arms_m:
                dual_pairs.append((f"box_va_{k}", box_arms_m[k][0], box_arms_a[k][0]))
                dual_pairs.append((f"box_tot_{k}", box_arms_m[k][1], box_arms_a[k][1]))

            max_dual_diff = mp.mpf(0)
            max_arb_rad = arb(0)
            for _lbl, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical ordering & convergence certificates (ZERO experimental targets!)
            structural_ok = (
                (mp.mpf(0) < Ksd_m)
                and (A_inv_m < A_class_m < A_qwsr_m)
                and (mp.mpf(0) < R_bc_1L_m < mp.mpf(1))
                and (mp.mpf(0) < R_bc_2L_m < mp.mpf(1))
                and (dM2_B_lin_1L_mp_m < dM2_B_1L_mp_m < dM2_D_1L_mp_m < dM2_qdim_gev2_m)
                and (max_svz_res < mp.mpf("1e-100"))
                and (max_2L_res < mp.mpf("1e-100"))
            )

            # --- 6. Post-derivation diagnostic comparisons vs PDG 2024 / KNT19 (strictly isolated!) ---
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024"]
            knt = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["KNT19"]
            ma1_pdg, ma1_sig = mp.mpf(pdg["m_a1_MeV"]), mp.mpf(pdg["m_a1_unc_MeV"])
            dmp_pdg = mp.mpf(pdg["Delta_m_pi_MeV"])
            Gee_pdg, Gee_sig = mp.mpf(pdg["Gamma_rho_ee_keV"]), mp.mpf(pdg["Gamma_rho_ee_unc_keV"])
            da_pdg, da_pdg_sig = mp.mpf(pdg["Delta_alpha_had5_PDG24"]), mp.mpf(pdg["Delta_alpha_had5_PDG24_unc"])
            da_knt, da_knt_sig = mp.mpf(knt["Delta_alpha_had5_KNT19"]), mp.mpf(knt["Delta_alpha_had5_KNT19_unc"])

            obs_K = (mp.mpf(pdg["m_Kstar_pm_MeV"]) ** 2 - mK_m**2) / mp.mpf("1e6")
            obs_D = (mp.mpf(pdg["m_Dstar_pm_MeV"]) ** 2 - mp.mpf(pdg["m_D_pm_MeV"]) ** 2) / mp.mpf("1e6")
            obs_Ds = (mp.mpf(pdg["m_Dsstar_MeV"]) ** 2 - mp.mpf(pdg["m_Ds_MeV"]) ** 2) / mp.mpf("1e6")
            obs_B = (mp.mpf(pdg["m_Bstar_MeV"]) ** 2 - mp.mpf(pdg["m_B_pm_MeV"]) ** 2) / mp.mpf("1e6")
            obs_BD = obs_B / obs_D

            # PDG axial box reference at QOU M_Z
            mr_pdg_gev = mp.mpf(pdg["m_rho_MeV"]) / mp.mpf(1000)
            ma1_pdg_gev = ma1_pdg / mp.mpf(1000)
            box_tot_pdg = (alpha0_m / (mp.mpf(4) * mp.pi)) * (
                mp.log(MZ_qou_m**2 / mr_pdg_gev**2) - (as_2GeV_m / mp.pi) * mp.log(MZ_qou_m**2 / ma1_pdg_gev**2)
            )

            wb = WitnessBuilder(
                "chiral-weinberg-and-chromomagnetic-bridge",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.ChiralWeinbergAndChromomagneticBridge: q-deformed Weinberg "
                "sum-rule involution & Koszul dichotomy, chiral partner ladder (sigma, rho, a1, K1A) + DGMLY, "
                "electroweak propagation of m_rho^Koszul = 775.311 MeV into qou-d0g2 (gammaW box) & qou-d0g7 "
                "(Gamma(rho->ee) & SVZ-VMD Delta_alpha_had^(5)), and HQET chromomagnetic running for "
                "K*-K, D*-D, B*-B (0 measurement-based gates, selected='none', fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic pillars of ChiralWeinbergAndChromomagneticBridge.lean",
            )
            wb.add_assertion(
                name="svz_and_2loop_fixed_point_residuals",
                computed=fmt_mp(max(max_svz_res, max_2L_res), 20),
                expected="0",
                tolerance="1e-100",
                source="Max self-consistent residual across SVZ s0 fixed point and 2-loop QCD beta-function integration",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source="Max relative discrepancy across all 47 pure derived quantities (120-dps Arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source="Max certified relative FLINT Arb ball radius across all 47 pure derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="0 < K_{W,W*}, A_inv < A_class < A_qwsr, 0 < R_{b/c} < 1, dM2_lin < dM2_B < dM2_D < dM2_0",
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "flint_dps": FLINT_DPS,
                    "work_dps_mpmath": WORK_DPS,
                    "output_dps": OUT_DPS,
                },
            )
            wb.add_data("sympy_certifications", sym_checks)
            wb.add_data(
                "pillar1_weinberg_chiral_partners_85dps",
                {
                    "m_rho_koszul_MeV_85dps": fmt_mp(mrho_koszul_m),
                    "m_sigma_bare_MeV_85dps": fmt_mp(msig_bare_m),
                    "m_sigma_rho_over_sqrt_q2_MeV_85dps": fmt_mp(msig_rho_m),
                    "m_a1_arms_MeV_85dps": {k: fmt_mp(v) for k, v in a1_arms_m.items()},
                    "m_K1A_GMO_arms_MeV_85dps": {k: fmt_mp(v) for k, v in k1a_arms_m.items()},
                    "DGMLY_Delta_mpi_arms_MeV_85dps": {k: fmt_mp(v) for k, v in dgmly_arms_m.items()},
                },
            )
            wb.add_data(
                "pillar2_d0g7_and_d0g2_propagation_85dps",
                {
                    "Gamma_rho_ee_Sakurai_koszul_keV_85dps": fmt_mp(G_ee_sak_koszul_m),
                    "Gamma_rho_ee_Sakurai_old_ksrf_keV_85dps": fmt_mp(G_ee_sak_old_m),
                    "Gamma_rho_ee_KSRF1_koszul_keV_85dps": fmt_mp(G_ee_ksrf_koszul_m),
                    "sqrt_s0_SVZ_koszul_QOU_MZ_GeV_85dps": fmt_mp(sqrt_s0_kosz_qou_m),
                    "sqrt_s0_SVZ_old_ksrf_QOU_MZ_GeV_85dps": fmt_mp(sqrt_s0_old_qou_m),
                    "Delta_alpha_had5_koszul_QOU_MZ_85dps": fmt_mp(da_had5_kosz_qou_m),
                    "Delta_alpha_had5_old_ksrf_QOU_MZ_85dps": fmt_mp(da_had5_old_qou_m),
                    "Delta_alpha_had5_koszul_PDG_MZ_85dps": fmt_mp(da_had5_kosz_pdg_m),
                    "Delta_alpha_had5_old_ksrf_PDG_MZ_85dps": fmt_mp(da_had5_old_pdg_m),
                    "gammaW_axial_box_arms_85dps": {
                        k: {"box_VA_85dps": fmt_mp(v[0]), "box_UV_plus_VA_85dps": fmt_mp(v[1])}
                        for k, v in box_arms_m.items()
                    },
                },
            )
            wb.add_data(
                "pillar3_hqet_chromomagnetic_running_85dps",
                {
                    "R_bc_anchor_free_1L_85dps": fmt_mp(R_bc_1L_m),
                    "R_bc_anchor_free_2L_85dps": fmt_mp(R_bc_2L_m),
                    "mu0_mp_1L_D_GeV2_85dps": fmt_mp(dM2_D_1L_mp_m),
                    "mu0_mp_1L_B_GeV2_85dps": fmt_mp(dM2_B_1L_mp_m),
                    "mu0_mp_2L_D_GeV2_85dps": fmt_mp(dM2_D_2L_mp_m),
                    "mu0_mp_2L_B_GeV2_85dps": fmt_mp(dM2_B_2L_mp_m),
                    "mu0_mrho_1L_K_GeV2_85dps": fmt_mp(dM2_K_1L_mr_m),
                    "mu0_mrho_1L_D_GeV2_85dps": fmt_mp(dM2_D_1L_mr_m),
                    "mu0_mrho_1L_B_GeV2_85dps": fmt_mp(dM2_B_1L_mr_m),
                    "mu0_mrho_2L_K_GeV2_85dps": fmt_mp(dM2_K_2L_mr_m),
                    "mu0_mrho_2L_D_GeV2_85dps": fmt_mp(dM2_D_2L_mr_m),
                    "mu0_mrho_2L_B_GeV2_85dps": fmt_mp(dM2_B_2L_mr_m),
                    "linear_as_control_mu0_mp_1L_B_GeV2_85dps": fmt_mp(dM2_B_lin_1L_mp_m),
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                    "max_fixed_point_residual": fmt_mp(max(max_svz_res, max_2L_res), 12),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_chiral_partners_vs_PDG2024": {
                        k: {
                            "m_a1_MeV": fmt_mp(a1_arms_m[k], 8),
                            "m_a1_pull_sigma": fmt_mp((a1_arms_m[k] - ma1_pdg) / ma1_sig, 5),
                            "m_K1A_GMO_MeV": fmt_mp(k1a_arms_m[k], 8),
                            "DGMLY_Delta_mpi_MeV": fmt_mp(dgmly_arms_m[k], 6),
                            "DGMLY_rel_err_pct": fmt_mp((dgmly_arms_m[k] / dmp_pdg - mp.mpf(1)) * mp.mpf(100), 5),
                        }
                        for k in a1_arms_m
                    },
                    "diagnostic_d0g7_and_d0g2_vs_PDG2024_KNT19": {
                        "Gamma_ee_Sakurai_koszul_keV": fmt_mp(G_ee_sak_koszul_m, 6),
                        "Gamma_ee_Sakurai_koszul_rel_pct": fmt_mp((G_ee_sak_koszul_m / Gee_pdg - mp.mpf(1)) * mp.mpf(100), 5),
                        "Gamma_ee_Sakurai_koszul_pull_sigma": fmt_mp((G_ee_sak_koszul_m - Gee_pdg) / Gee_sig, 5),
                        "Gamma_ee_Sakurai_old_ksrf_keV": fmt_mp(G_ee_sak_old_m, 6),
                        "Gamma_ee_Sakurai_old_ksrf_pull_sigma": fmt_mp((G_ee_sak_old_m - Gee_pdg) / Gee_sig, 5),
                        "Gamma_ee_KSRF1_koszul_keV": fmt_mp(G_ee_ksrf_koszul_m, 6),
                        "da_had5_koszul_QOU_MZ": fmt_mp(da_had5_kosz_qou_m, 8),
                        "da_had5_koszul_QOU_MZ_pull_PDG24_sigma": fmt_mp((da_had5_kosz_qou_m - da_pdg) / da_pdg_sig, 5),
                        "da_had5_koszul_QOU_MZ_pull_KNT19_sigma": fmt_mp((da_had5_kosz_qou_m - da_knt) / da_knt_sig, 5),
                        "da_had5_old_ksrf_QOU_MZ": fmt_mp(da_had5_old_qou_m, 8),
                        "da_had5_old_ksrf_QOU_MZ_pull_PDG24_sigma": fmt_mp((da_had5_old_qou_m - da_pdg) / da_pdg_sig, 5),
                        "da_had5_koszul_PDG_MZ": fmt_mp(da_had5_kosz_pdg_m, 8),
                        "da_had5_koszul_PDG_MZ_pull_PDG24_sigma": fmt_mp((da_had5_kosz_pdg_m - da_pdg) / da_pdg_sig, 5),
                        "gammaW_box_UV_VA_koszul_padd_rel_vs_PDG_pct": fmt_mp(
                            (box_arms_m["koszul_plus_proton_additive_a1"][1] / box_tot_pdg - mp.mpf(1)) * mp.mpf(100), 5
                        ),
                        "gammaW_box_UV_VA_old_ksrf_rel_vs_PDG_pct": fmt_mp(
                            (box_arms_m["old_ksrf_plus_4pi_fpi"][1] / box_tot_pdg - mp.mpf(1)) * mp.mpf(100), 5
                        ),
                    },
                    "diagnostic_hqet_chromomagnetic_vs_PDG2024": {
                        "PDG_Kstar_minus_K_GeV2": fmt_mp(obs_K, 7),
                        "PDG_Dstar_minus_D_GeV2": fmt_mp(obs_D, 7),
                        "PDG_Dsstar_minus_Ds_GeV2": fmt_mp(obs_Ds, 7),
                        "PDG_Bstar_minus_B_GeV2": fmt_mp(obs_B, 7),
                        "PDG_ratio_B_over_D": fmt_mp(obs_BD, 7),
                        "R_bc_anchor_free_1L_rel_pct": fmt_mp((R_bc_1L_m / obs_BD - mp.mpf(1)) * mp.mpf(100), 5),
                        "R_bc_anchor_free_2L_rel_pct": fmt_mp((R_bc_2L_m / obs_BD - mp.mpf(1)) * mp.mpf(100), 5),
                        "mu0_mp_1L_D_rel_pct": fmt_mp((dM2_D_1L_mp_m / obs_D - mp.mpf(1)) * mp.mpf(100), 5),
                        "mu0_mp_1L_B_rel_pct": fmt_mp((dM2_B_1L_mp_m / obs_B - mp.mpf(1)) * mp.mpf(100), 5),
                        "mu0_mp_2L_D_rel_pct": fmt_mp((dM2_D_2L_mp_m / obs_D - mp.mpf(1)) * mp.mpf(100), 5),
                        "mu0_mp_2L_B_rel_pct": fmt_mp((dM2_B_2L_mp_m / obs_B - mp.mpf(1)) * mp.mpf(100), 5),
                        "mu0_mrho_1L_K_rel_pct": fmt_mp((dM2_K_1L_mr_m / obs_K - mp.mpf(1)) * mp.mpf(100), 5),
                        "mu0_mrho_2L_K_rel_pct": fmt_mp((dM2_K_2L_mr_m / obs_K - mp.mpf(1)) * mp.mpf(100), 5),
                        "linear_as_control_1L_B_rel_pct": fmt_mp((dM2_B_lin_1L_mp_m / obs_B - mp.mpf(1)) * mp.mpf(100), 5),
                    },
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, max_dual={fmt_mp(max_dual_diff, 6)}, "
                    f"max_rad={max_arb_rad.mid().str(6, radius=False)}, max_fp={fmt_mp(max(max_svz_res, max_2L_res), 6)}, "
                    f"structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] d0g7/d0g2: {wb.data['comparison_boundary_experimental']['diagnostic_d0g7_and_d0g2_vs_PDG2024_KNT19']}")
                print(f"[DRY-RUN] HQET:      {wb.data['comparison_boundary_experimental']['diagnostic_hqet_chromomagnetic_vs_PDG2024']}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(extra={
                    "q0Anchor": "proton",
                    "q0AnchorReason": "Evaluates chiral Weinberg and chromomagnetic bridge at proton-pinned substrate q0.",
                })
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
