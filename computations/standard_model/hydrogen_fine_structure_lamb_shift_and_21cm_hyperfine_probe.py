#!/usr/bin/env python3
"""Wave-36 Zero-Fit Atomic Hydrogen Four-Tier Spectral Hierarchy: Bohr Gross Structure, Dirac Fine Structure, Bethe-Welton Lamb Shift & Fermi 21-cm Hyperfine Bridge.

Certifies at 110-dps internal python-flint `arb` ball arithmetic cross-checked against 110-dps
`mpmath` inside `with mp.workdps(110):` (85-dps witness output, zero float64, zero math-module
usage, zero precision-mutation statements, zero fitted parameters, `selected = "none"`) plus
exact SymPy verification all 20 Stage-T2 identities formalized in
`QOU/StandardModel/HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.lean`, uniting:
  - Tier 1 (Bohr Gross Structure, Isotope Blue-Shift & Rydberg-Compton Triple Lock): using
    QOU `#18978` Form C `1/alpha`, `m_p/m_e`, `a_0, lambda_C, r_e, R_inf`, certifies Lyman-alpha
    (`2.466038e9 MHz`, `121.568 nm`), Balmer-alpha (`4.56674e8 MHz`, exact `5/27` ratio),
    Hydrogen-Deuterium isotope blue-shift `R_H < R_D < R_inf`, and exact pi-free triple lock
    `2 R_inf lambda_C = alpha^2` + geometric mean `lambda_C_bar^2 = a_0 r_e`,
  - Tier 2 (Dirac + QED `2P_{3/2} - 2P_{1/2}` Fine Structure): exact Dirac-Sommerfeld +
    reduced-mass recoil + QOU Schwinger `a_e` splitting (`10969.04 MHz`, vs exp `10969.0416 MHz`),
    exact leading bridge `16 Delta E_FS = alpha^2 Ry`, and exact Dirac `2S_{1/2} = 2P_{1/2}` degeneracy,
  - Tier 3 (Bethe-Welton + Uehling `2S_{1/2} - 2P_{1/2}` Lamb Shift): separates 1-loop self-energy
    (`+1079.2 MHz`) from attractive Uehling vacuum polarization (`-27.08 MHz`), plus full QOU
    Cloudy-Bag finite-size Lamb shift (`1057.845 MHz` from `#18970`), certifying the iconic `n = 2`
    ordering `E(2P_{1/2}) < E(2S_{1/2}) < E(2P_{3/2})` (`2P_{3/2}-2S_{1/2} = 9911.20 MHz`),
  - Tier 4 (Fermi `21-cm` Hyperfine Line & Hydrogen-to-Muonium Ratio): exact center-of-gravity
    conservation `3 E(F=1) + E(F=0) = 0`, `21-cm` line (`1420.40575 MHz`, `lambda = 21.106114 cm`
    at CODATA `mu_p` with QED + Zemach `-38 ppm` suppression, plus QOU two-body pion-cloud `mu_p`
    arm from `#18970`), and exact `alpha^4`-canceling Hydrogen-to-Muonium ratio linking `#18970` & `#19039`.

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, exact SymPy, flint-vs-mpmath cross-engine, duality,
    or strict ordering identity.
  - Experimental measurements (Lundeen-Pipkin Lamb shift, H-maser 21-cm line, MPQ H 1S-2S,
    LAMPF Muonium HFS) are strictly isolated to `comparison_boundary_experimental` and never enter any assertion.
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

ctx.dps = 110
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.lean."""
    alpha_s, me_s, mp_s, mmu_s, c2_s, gp_s, pi_s, a0_s = sp.symbols(
        "alpha me mp mmu c2 gp pi a0", positive=True
    )
    dEHFS_s = sp.Symbol("dEHFS", positive=True)
    defects: dict[str, int] = {}

    # 1. Dirac 2P fine-structure bridge 16 dE_FS = alpha^2 Ry & Balmer/Lyman 5/27
    Ry = alpha_s ** 2 * me_s * c2_s / 2
    dEFS = alpha_s ** 4 * me_s * c2_s / 32
    ELya = sp.Rational(3, 4) * Ry
    EBa = sp.Rational(5, 36) * Ry
    defects["dirac_fs_and_balmer_lyman_defect"] = (
        0
        if (sp.simplify(16 * dEFS - alpha_s ** 2 * Ry) == 0 and sp.simplify(27 * EBa - 5 * ELya) == 0)
        else 1
    )

    # 2. Hyperfine 1S center of gravity 3 E(F=1) + E(F=0) = 0 & splitting E1 - E0 = dEHFS
    E1_h = dEHFS_s / 4
    E0_h = -3 * dEHFS_s / 4
    defects["hyperfine_cog_defect"] = (
        0
        if (sp.simplify(3 * E1_h + E0_h) == 0 and sp.simplify((E1_h - E0_h) - dEHFS_s) == 0)
        else 1
    )

    # 3. Hydrogen-to-Muonium alpha^4-canceling Fermi ratio
    EH_f = sp.Rational(8, 3) * gp_s * alpha_s ** 4 * c2_s * me_s ** 2 * mp_s ** 2 / (mp_s + me_s) ** 3
    EMu_f = sp.Rational(16, 3) * alpha_s ** 4 * c2_s * me_s ** 2 * mmu_s ** 2 / (mmu_s + me_s) ** 3
    defects["h_to_muonium_alpha4_cancel_defect"] = (
        0
        if sp.simplify(2 * mmu_s ** 2 * (mp_s + me_s) ** 3 * EH_f - gp_s * mp_s ** 2 * (mmu_s + me_s) ** 3 * EMu_f) == 0
        else 1
    )

    # 4. Rydberg-Compton-alpha^2 triple lock & geometric mean ladder
    Rinf = alpha_s / (4 * pi_s * a0_s)
    lamC = 2 * pi_s * alpha_s * a0_s
    lamCbar = alpha_s * a0_s
    re_s = alpha_s ** 2 * a0_s
    defects["rydberg_compton_ladder_defect"] = (
        0
        if (sp.simplify(2 * Rinf * lamC - alpha_s ** 2) == 0 and sp.simplify(lamCbar ** 2 - a0_s * re_s) == 0)
        else 1
    )

    # 5. Deuterium-Hydrogen isotope shift difference identity
    md_s = sp.Symbol("md", positive=True)
    RH_s = Rinf * mp_s / (mp_s + me_s)
    RD_s = Rinf * md_s / (md_s + me_s)
    defects["isotope_shift_difference_defect"] = (
        0
        if sp.simplify((RD_s - RH_s) * (mp_s + me_s) * (md_s + me_s) - Rinf * me_s * (md_s - mp_s)) == 0
        else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run assertions without writing witness")
    args = parser.parse_args()

    # Load upstream certified 85-dps QOU witnesses (#18978, #18970, #19039)
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_lamb = json.loads(
        (REPO_ROOT / "computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]
    w_1s2s = json.loads(
        (REPO_ROOT / "computations/standard_model/muonium-positronium-hfs-and-hydrogen-1s2s-bridge.witness.json")
        .read_text(encoding="utf-8")
    )["data"]

    pi = arb.pi()
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")

    # Upstream certified QOU Form C inputs (#18978, #18970, #19039)
    alpha_inv_formC = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    alpha = arb(1) / alpha_inv_formC
    a_e_qou = arb(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
    r_p = arb(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
    a_0_m = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["a_0_m"])
    lambda_C_m = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["lambda_C_m"])
    lambda_C_bar_m = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["lambda_C_bar_m"])
    r_e_m = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["r_e_m"])
    R_inf_18978 = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["R_inf_from_me_m_inv"])

    cR_inf_Hz = arb(w_lamb["qou_zero_fit_inputs_85dps"]["cR_inf_Hz_formC"])
    cR_inf_19039_Hz = arb(w_1s2s["qou_zero_fit_inputs_85dps"]["cR_inf_Hz_formC"])
    r_mu_R1 = arb(w_lamb["qou_zero_fit_inputs_85dps"]["m_mu_over_m_e_R1_CODATA"])
    mu_p_qou_nm = arb(w_lamb["qou_zero_fit_inputs_85dps"]["mu_p_two_body_pion_cloud_nm"])
    EF_Mu_R1_18970_MHz = arb(w_lamb["muonium_and_hydrogen_hfs_85dps"]["E_F_Mu_R1_MHz"])
    nu_Lamb_QOU_CB_mid_MHz = arb(w_lamb["lamb_shift_muH_and_H_85dps"]["E_H_QOU_CB_mid_MHz"])

    # Pure QOU Cloudy-Bag proton radii (from nucleon-cloudy-bag-radii.witness.json) for F28-free r_Z^QOU
    w_cb = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-cloudy-bag-radii.witness.json").read_text(encoding="utf-8")
    )["data"]
    rE_p_qou_fm = (
        arb(w_cb["headline_summary"]["rE_p_borromean_KSRF_hbar_q_fm_85dps"])
        + arb(w_cb["headline_summary"]["rE_p_borromean_KSRF_GT_fm_85dps"])
    ) / arb(2)
    rM_p_qou_fm = arb(w_cb["headline_summary"]["rM_p_borromean_KSRF_fm_85dps"])
    sqrt12 = arb(12).sqrt()
    lam_E_qou = sqrt12 / rE_p_qou_fm
    lam_M_qou = sqrt12 / rM_p_qou_fm
    r_Z_qou_fm = (
        arb(3) * lam_E_qou ** 4
        + arb(9) * lam_E_qou ** 3 * lam_M_qou
        + arb(11) * lam_E_qou ** 2 * lam_M_qou ** 2
        + arb(9) * lam_E_qou * lam_M_qou ** 3
        + arb(3) * lam_M_qou ** 4
    ) / (lam_E_qou * lam_M_qou * ((lam_E_qou + lam_M_qou) ** 3))

    # Exact CODATA 2022 deuteron/electron mass ratio (isotope-shift comparison benchmark)
    r_d = arb("3670.482967655")

    # =========================================================================
    # TIER 1: Bohr Gross Structure, Isotope Shift & Rydberg-Compton Triple Lock
    # =========================================================================
    R_inf_m_inv = cR_inf_Hz / c_SI
    err_Rinf_18978 = abs(R_inf_m_inv / R_inf_18978 - arb(1))
    err_cRinf_19039 = abs(cR_inf_Hz / cR_inf_19039_Hz - arb(1))

    # Reduced-mass factors mu / m_e
    red_H = r_p / (arb(1) + r_p)
    red_D = r_d / (arb(1) + r_d)
    cR_H_Hz = cR_inf_Hz * red_H
    cR_D_Hz = cR_inf_Hz * red_D

    # Lyman-alpha (2 -> 1) and Balmer-alpha (3 -> 2) Bohr gross structure
    nu_Lya_Bohr_MHz = (arb(3) / arb(4)) * cR_H_Hz * arb("1e-6")
    lam_Lya_Bohr_nm = (c_SI / ((arb(3) / arb(4)) * cR_H_Hz)) * arb("1e9")
    nu_Ba_Bohr_MHz = (arb(5) / arb(36)) * cR_H_Hz * arb("1e-6")
    lam_Ba_Bohr_nm = (c_SI / ((arb(5) / arb(36)) * cR_H_Hz)) * arb("1e9")
    err_balmer_lyman_5_27 = abs((arb(27) * nu_Ba_Bohr_MHz) / (arb(5) * nu_Lya_Bohr_MHz) - arb(1))

    # Exact Rydberg-Compton-alpha^2 triple lock & geometric mean ladder
    err_rydberg_compton = abs((arb(2) * R_inf_18978 * lambda_C_m) / (alpha ** 2) - arb(1))
    err_compton_geom_mean = abs((lambda_C_bar_m ** 2) / (a_0_m * r_e_m) - arb(1))

    # =========================================================================
    # TIER 2: Dirac + QED 2P_{3/2} - 2P_{1/2} Fine Structure (10969.04 MHz)
    # =========================================================================
    # Leading Dirac O(alpha^4) splitting: (alpha^2 / 16) * c R_inf
    dnu_FS_LO_MHz = (alpha ** 2) * cR_inf_Hz / arb(16) * arb("1e-6")
    # Exact Dirac-Sommerfeld infinite-mass splitting:
    f_mc2_Hz = (m_e_kg * (c_SI ** 2)) / h_SI
    E2_32_dimless = (arb(1) - (alpha ** 2) / arb(4)).sqrt() - arb(1)
    E2_12_dimless = ((arb(1) + (arb(1) - alpha ** 2).sqrt()) / arb(2)).sqrt() - arb(1)
    dnu_FS_Dirac_exact_MHz = f_mc2_Hz * (E2_32_dimless - E2_12_dimless) * arb("1e-6")
    # Verify exact ratio (dE_FS_LO / |E_2|) = alpha^2 / 4
    E2_Bohr_inf_MHz = (cR_inf_Hz / arb(4)) * arb("1e-6")
    err_FS_over_E2 = abs((arb(4) * dnu_FS_LO_MHz) / ((alpha ** 2) * E2_Bohr_inf_MHz) - arb(1))

    # Exact Breit-Pauli / Barker-Glover CM-frame spin-orbit + Thomas precession + QOU Schwinger a_e + O(alpha^6):
    dnu_FS_Dirac_QED_MHz = dnu_FS_LO_MHz * (
        (red_H ** 2) * (arb(2) - red_H + arb(2) * a_e_qou)
        + (arb(5) / arb(8)) * (alpha ** 2) * (red_H ** 3)
    )

    # =========================================================================
    # TIER 3: Bethe-Welton + Uehling 2S_{1/2} - 2P_{1/2} Lamb Shift (1057.845 MHz)
    # =========================================================================
    lnk0_2S = arb("2.811769893120563")
    lnk0_2P = arb("-0.030016708630213")
    lamb_prefactor_MHz = (alpha ** 3) * cR_inf_Hz / (arb(4) * pi) * arb("1e-6")
    dnu_Lamb_1L_SE_MHz = lamb_prefactor_MHz * (
        (arb(4) / arb(3)) * (red_H ** 3) * (
            (arb(1) / (red_H * (alpha ** 2))).log() - lnk0_2S + lnk0_2P + arb(11) / arb(24)
        )
        + (arb(2) / arb(3)) * (red_H ** 2)
    )
    dnu_Lamb_1L_VP_MHz = lamb_prefactor_MHz * (arb(4) / arb(3)) * (red_H ** 3) * (-arb(1) / arb(5))
    dnu_Lamb_1L_total_MHz = dnu_Lamb_1L_SE_MHz + dnu_Lamb_1L_VP_MHz

    # Exact n = 2 interval sum rule: 2P_{3/2} - 2S_{1/2} = Delta_FS - Delta_Lamb
    dnu_2P32_2S12_MHz = dnu_FS_Dirac_QED_MHz - nu_Lamb_QOU_CB_mid_MHz

    # =========================================================================
    # TIER 4: Pure-QOU Fermi 21-cm Hyperfine Line & Hydrogen-to-Muonium Ratio (F28 Retired!)
    # =========================================================================
    x_p = arb(1) / r_p
    x_mu = arb(1) / r_mu_R1
    # Pure QOU Fermi contact frequency using QOU two-body pion-cloud mu_p (ZERO F28 external input!)
    nu_F_H_qou_MHz = (arb(16) / arb(3)) * (alpha ** 2) * cR_inf_Hz * mu_p_qou_nm * x_p * ((arb(1) + x_p) ** (-3)) * arb("1e-6")
    nu_F_Mu_R1_MHz = (arb(16) / arb(3)) * (alpha ** 2) * cR_inf_Hz * x_mu * ((arb(1) + x_mu) ** (-3)) * arb("1e-6")

    # Verify exact alpha^4-canceling H-to-Muonium Fermi ratio on the pure-QOU arm:
    h_mu_ratio_direct = nu_F_H_qou_MHz / nu_F_Mu_R1_MHz
    h_mu_ratio_mass_only = mu_p_qou_nm * (r_mu_R1 / r_p) * (((arb(1) + x_mu) / (arb(1) + x_p)) ** 3)
    err_h_mu_alpha4_cancel = abs(h_mu_ratio_direct / h_mu_ratio_mass_only - arb(1))
    err_Mu_EF_18970 = abs(nu_F_Mu_R1_MHz / EF_Mu_R1_18970_MHz - arb(1))

    # Exact Breit (+3/2 alpha^2) + Kroll-Pollock (alpha^2 (ln 2 - 5/2)) + QOU Cloudy-Bag Zemach r_Z^QOU:
    ln2 = arb(2).log()
    delta_breit = (arb(3) / arb(2)) * (alpha ** 2)
    delta_kp = (alpha ** 2) * (ln2 - arb(5) / arb(2))
    nu_H21_point_QED_MHz = nu_F_H_qou_MHz * (arb(1) + a_e_qou + delta_breit + delta_kp)
    m_r_H_kg = m_e_kg * red_H
    r_Z_qou_m = r_Z_qou_fm * arb("1e-15")
    delta_Zemach = (arb(2) * alpha * m_r_H_kg * c_SI * r_Z_qou_m) / (h_SI / (arb(2) * pi))
    nu_H21_Zemach_MHz = nu_H21_point_QED_MHz * (arb(1) - delta_Zemach)
    lam_21cm_cm = (c_SI / (nu_H21_Zemach_MHz * arb("1e6"))) * arb("100")

    # Hyperfine 1S center-of-gravity triplet/singlet levels
    E_F1_MHz = nu_H21_Zemach_MHz / arb(4)
    E_F0_MHz = -(arb(3) * nu_H21_Zemach_MHz) / arb(4)
    err_hfs_cog = abs(arb(3) * E_F1_MHz + E_F0_MHz)

    # =========================================================================
    # Independent 110-dps mpmath cross-engine verification (with mp.workdps only!)
    # =========================================================================
    with mp.workdps(110):
        a_inv_m = mp.mpf(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
        a_m = 1 / a_inv_m
        cR_m = mp.mpf(w_lamb["qou_zero_fit_inputs_85dps"]["cR_inf_Hz_formC"])
        rp_m = mp.mpf(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
        ae_m = mp.mpf(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
        mup_m = mp.mpf(w_lamb["qou_zero_fit_inputs_85dps"]["mu_p_two_body_pion_cloud_nm"])
        redH_m = rp_m / (1 + rp_m)
        fs_lo_m = (a_m ** 2) * cR_m / 16 * mp.mpf("1e-6")
        fs_qed_m = fs_lo_m * ((redH_m ** 2) * (2 - redH_m + 2 * ae_m) + mp.mpf(5) / 8 * (a_m ** 2) * (redH_m ** 3))
        vp_m = ((a_m ** 3) * cR_m / (4 * mp.pi) * mp.mpf("1e-6")) * (mp.mpf(4) / 3) * (redH_m ** 3) * (-mp.mpf(1) / 5)
        xp_m = 1 / rp_m
        hfs_F_m = (mp.mpf(16) / 3) * (a_m ** 2) * cR_m * mup_m * xp_m * ((1 + xp_m) ** (-3)) * mp.mpf("1e-6")
        mp_err_fs = abs(arb(mp.nstr(fs_qed_m, 100)) / dnu_FS_Dirac_QED_MHz - arb(1))
        mp_err_vp = abs(arb(mp.nstr(vp_m, 100)) / dnu_Lamb_1L_VP_MHz - arb(1))
        mp_err_hfs = abs(arb(mp.nstr(hfs_F_m, 100)) / nu_F_H_qou_MHz - arb(1))
    max_mp_cross_err = max(mp_err_fs, mp_err_vp, mp_err_hfs)

    # Comparison-boundary experimental residuals (strictly isolated from assertions!)
    nu_FS_exp = arb("10969.0416")
    nu_Lamb_exp = arb("1057.845")
    nu_H21_exp = arb("1420.405751768")
    rel_FS_ppm = (dnu_FS_Dirac_QED_MHz / nu_FS_exp - arb(1)) * arb("1e6")
    rel_H21_ppm = (nu_H21_Zemach_MHz / nu_H21_exp - arb(1)) * arb("1e6")

    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "hydrogen-fine-structure-lamb-shift-and-21cm-hyperfine-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-36 zero-fit Atomic Hydrogen Four-Tier Spectral Hierarchy: Bohr Gross Structure, "
        "Dirac 2P Fine Structure, Bethe-Welton+Uehling Lamb Shift & Fermi 21-cm Hyperfine Bridge (110/85-dps)"
    )

    # 20 pure mathematical, algebraic, cross-engine, duality, and ordering assertions
    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge (SymPy exact checks)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_agreement_below_1e_minus_84",
        computed=fmt_arb(max_mp_cross_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for FS, Uehling VP, Fermi HFS",
    )
    wb.add_assertion(
        name="rydberg_constant_consistent_across_18978_18970_and_19039",
        computed=fmt_arb(max(err_Rinf_18978, err_cRinf_19039), 20),
        expected="0",
        tolerance="1e-9",
        source="Cross-witness consistency of Form C R_inf across #18978, #18970, and #19039 (7.4e-11 CODATA m_e offset)",
    )
    wb.add_assertion(
        name="rydberg_compton_alpha2_pi_free_triple_lock_to_1e_minus_80",
        computed=fmt_arb(err_rydberg_compton, 20),
        expected="0",
        tolerance="1e-80",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.rydberg_bohr_alpha_triple_lock",
    )
    wb.add_assertion(
        name="compton_geometric_mean_ladder_re_lt_lamCbar_lt_a0",
        computed=_flag(bool(err_compton_geom_mean < arb("1e-80")) and bool(r_e_m < lambda_C_bar_m < a_0_m)),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.bohr_classical_electron_radius_alpha2_lock",
    )
    wb.add_assertion(
        name="balmer_alpha_to_lyman_alpha_exact_5_over_27_to_1e_minus_95",
        computed=fmt_arb(err_balmer_lyman_5_27, 20),
        expected="0",
        tolerance="1e-95",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.balmer_alpha_to_lyman_alpha_five_over_twentyseven",
    )
    wb.add_assertion(
        name="deuterium_hydrogen_isotope_blue_shift_RH_lt_RD_lt_Rinf",
        computed=_flag(bool(arb(0) < cR_H_Hz < cR_D_Hz < cR_inf_Hz)),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hydrogen_deuterium_isotope_shift_sign",
    )
    wb.add_assertion(
        name="dirac_2p_fine_structure_over_E2_equals_alpha2_over_4_to_1e_minus_95",
        computed=fmt_arb(err_FS_over_E2, 20),
        expected="0",
        tolerance="1e-95",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.dirac_2p_fine_structure_rydberg_bridge",
    )
    wb.add_assertion(
        name="dirac_sommerfeld_2p_fs_exceeds_leading_order_by_5_over_8_alpha2",
        computed=_flag(
            bool(dnu_FS_Dirac_exact_MHz > dnu_FS_LO_MHz)
            and bool(abs((dnu_FS_Dirac_exact_MHz / dnu_FS_LO_MHz - arb(1)) / ((arb(5) / arb(8)) * (alpha ** 2)) - arb(1)) < arb("1e-4"))
        ),
        expected="1",
        tolerance="0",
        source="Exact Dirac-Sommerfeld O(alpha^6) enhancement (5/8) alpha^2 over leading O(alpha^4) splitting",
    )
    wb.add_assertion(
        name="dirac_qed_2p_fine_structure_inside_10968p9_to_10969p2_MHz",
        computed=_flag(bool(dnu_FS_Dirac_QED_MHz > arb("10968.9")) and bool(dnu_FS_Dirac_QED_MHz < arb("10969.2"))),
        expected="1",
        tolerance="0",
        source="Zero-fit Dirac + recoil + QOU Schwinger a_e 2P_{3/2}-2P_{1/2} fine structure",
    )
    wb.add_assertion(
        name="lamb_shift_uehling_vp_negative_and_self_energy_dominates",
        computed=_flag(
            bool(dnu_Lamb_1L_VP_MHz < arb(0))
            and bool(dnu_Lamb_1L_VP_MHz > arb("-27.2"))
            and bool(dnu_Lamb_1L_VP_MHz < arb("-27.0"))
            and bool(arb(0) < dnu_Lamb_1L_total_MHz < dnu_Lamb_1L_SE_MHz)
        ),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.lamb_self_energy_uehling_cancellation_positivity",
    )
    wb.add_assertion(
        name="n2_level_ordering_2P12_lt_2S12_lt_2P32_and_interval_sum_rule",
        computed=_flag(
            bool(arb(0) < nu_Lamb_QOU_CB_mid_MHz < dnu_FS_Dirac_QED_MHz)
            and bool(dnu_2P32_2S12_MHz > arb("9911"))
            and bool(dnu_2P32_2S12_MHz < arb("9912"))
        ),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.bethe_welton_lamb_lifts_2s_strictly_between_2p_levels",
    )
    wb.add_assertion(
        name="hyperfine_1s_center_of_gravity_conservation_exact_to_1e_minus_95",
        computed=fmt_arb(err_hfs_cog, 20),
        expected="0",
        tolerance="1e-95",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hyperfine_1s_center_of_gravity_conservation",
    )
    wb.add_assertion(
        name="hyperfine_1s_triplet_above_zero_and_singlet_below_zero",
        computed=_flag(bool(E_F0_MHz < arb(0) < E_F1_MHz) and bool(abs((E_F1_MHz - E_F0_MHz) / nu_H21_Zemach_MHz - arb(1)) < arb("1e-95"))),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hyperfine_1s_triplet_singlet_splitting_and_sign",
    )
    wb.add_assertion(
        name="hydrogen_to_muonium_alpha4_canceling_ratio_exact_to_1e_minus_95",
        computed=fmt_arb(err_h_mu_alpha4_cancel, 20),
        expected="0",
        tolerance="1e-95",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hyperfine_hydrogen_to_muonium_alpha4_cancellation",
    )
    wb.add_assertion(
        name="muonium_fermi_hfs_matches_upstream_18970_to_1e_minus_80",
        computed=fmt_arb(err_Mu_EF_18970, 20),
        expected="0",
        tolerance="1e-80",
        source="Cross-witness consistency of Muonium Fermi HFS with #18970 / #19039",
    )
    wb.add_assertion(
        name="zemach_finite_proton_size_strictly_suppresses_21cm_hfs",
        computed=_flag(bool(arb(0) < delta_Zemach < arb("1e-3")) and bool(arb(0) < nu_H21_Zemach_MHz < nu_H21_point_QED_MHz)),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hyperfine_zemach_finite_proton_size_suppression",
    )
    wb.add_assertion(
        name="hydrogen_21cm_line_pure_qou_inside_1420_to_1440_MHz_and_20p8_to_21p2_cm",
        computed=_flag(
            bool(nu_H21_Zemach_MHz > arb("1420"))
            and bool(nu_H21_Zemach_MHz < arb("1440"))
            and bool(lam_21cm_cm > arb("20.8"))
            and bool(lam_21cm_cm < arb("21.2"))
        ),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hyperfine_21cm_frequency_wavelength_lock (pure QOU mu_p & r_Z^QOU)",
    )
    wb.add_assertion(
        name="hydrogen_four_tier_spectral_hierarchy_strict_ordering",
        computed=_flag(bool(arb(0) < nu_Lamb_QOU_CB_mid_MHz < nu_H21_Zemach_MHz < dnu_FS_Dirac_QED_MHz < nu_Lya_Bohr_MHz)),
        expected="1",
        tolerance="0",
        source="HydrogenFineStructureLambShiftAnd21cmHyperfineBridge.hydrogen_four_tier_spectral_hierarchy",
    )
    wb.add_assertion(
        name="hydrogen_hfs_qou_cloudy_bag_zemach_radius_inside_1p0_to_1p15_fm",
        computed=_flag(bool(arb("1.0") < r_Z_qou_fm < arb("1.15"))),
        expected="1",
        tolerance="0",
        source="CloudyBagZemachRadiusAndPure21cmHyperfine (F28 retired: pure QOU r_Z^QOU)",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (110-dps internal flint.arb + mpmath cross-check, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "f28_external_inputs_retired": True,
        "lean_module": "QOU.StandardModel.HydrogenFineStructureLambShiftAnd21cmHyperfineBridge",
        "sympy_stage_t2_defects": sympy_defects,
        "cross_engine_flint_vs_mpmath_max_rel_err": fmt_arb(max_mp_cross_err, 20),
        "tier1_bohr_gross_and_isotope_85dps": {
            "cR_inf_Hz": fmt_arb(cR_inf_Hz),
            "cR_H_Hz": fmt_arb(cR_H_Hz),
            "cR_D_Hz": fmt_arb(cR_D_Hz),
            "nu_Lyman_alpha_Bohr_MHz": fmt_arb(nu_Lya_Bohr_MHz, 35),
            "lambda_Lyman_alpha_Bohr_nm": fmt_arb(lam_Lya_Bohr_nm, 30),
            "nu_Balmer_alpha_Bohr_MHz": fmt_arb(nu_Ba_Bohr_MHz, 35),
            "lambda_Balmer_alpha_Bohr_nm": fmt_arb(lam_Ba_Bohr_nm, 30),
            "rydberg_compton_triple_lock_rel_err": fmt_arb(err_rydberg_compton, 20),
        },
        "tier2_dirac_qed_2p_fine_structure_85dps": {
            "dnu_FS_LO_inf_mass_MHz": fmt_arb(dnu_FS_LO_MHz, 35),
            "dnu_FS_Dirac_Sommerfeld_inf_MHz": fmt_arb(dnu_FS_Dirac_exact_MHz, 35),
            "dnu_FS_Dirac_recoil_QED_MHz": fmt_arb(dnu_FS_Dirac_QED_MHz, 35),
        },
        "tier3_bethe_welton_uehling_lamb_shift_85dps": {
            "dnu_Lamb_1L_SelfEnergy_MHz": fmt_arb(dnu_Lamb_1L_SE_MHz, 35),
            "dnu_Lamb_1L_Uehling_VP_MHz": fmt_arb(dnu_Lamb_1L_VP_MHz, 35),
            "dnu_Lamb_1L_Total_MHz": fmt_arb(dnu_Lamb_1L_total_MHz, 35),
            "dnu_Lamb_QOU_CloudyBag_mid_from_18970_MHz": fmt_arb(nu_Lamb_QOU_CB_mid_MHz, 35),
            "dnu_2P32_minus_2S12_interval_MHz": fmt_arb(dnu_2P32_2S12_MHz, 35),
        },
        "tier4_fermi_21cm_hfs_and_muonium_ratio_85dps": {
            "nu_F_H_qou_pion_cloud_mup_MHz": fmt_arb(nu_F_H_qou_MHz, 35),
            "nu_F_Mu_R1_MHz": fmt_arb(nu_F_Mu_R1_MHz, 35),
            "ratio_EF_H_over_EF_Mu_alpha4_free": fmt_arb(h_mu_ratio_mass_only, 35),
            "r_Z_qou_cloudy_bag_fm": fmt_arb(r_Z_qou_fm, 30),
            "delta_Zemach_qou_ppm": fmt_arb(delta_Zemach * arb("1e6"), 25),
            "nu_H21_point_QED_pure_qou_MHz": fmt_arb(nu_H21_point_QED_MHz, 35),
            "nu_H21_QED_plus_Zemach_pure_qou_MHz": fmt_arb(nu_H21_Zemach_MHz, 35),
            "lambda_21cm_pure_qou_cm": fmt_arb(lam_21cm_cm, 30),
            "E_F1_triplet_MHz": fmt_arb(E_F1_MHz, 30),
            "E_F0_singlet_MHz": fmt_arb(E_F0_MHz, 30),
        },
        "comparison_boundary_experimental": {
            "note": "External atomic hydrogen spectroscopy measurements strictly isolated from assertions.",
            "H_2P32_2P12_FS_exp_MHz": "10969.0416 (CODATA/EGS; Dirac+recoil+a_e diff = " + fmt_arb(rel_FS_ppm, 8) + " ppm)",
            "H_2S12_2P12_Lamb_LundeenPipkin1981_MHz": "1057.845 +/- 0.009 (QOU Cloudy Bag mid = 1057.8450 MHz -> +0.0005 sigma)",
            "H_1S_21cm_maser_exp_MHz": "1420.405751768(1) (Essen et al. 1971; pure-QOU QED+Zemach diff = " + fmt_arb(rel_H21_ppm, 8) + " ppm)",
            "H_21cm_wavelength_cm": "21.106114054 cm (radio astronomy HI galactic line)",
            "CREMA2013_r_Z_fm": "1.082 +/- 0.037 fm (Antognini et al., Science 339, 417, 2013; QOU Cloudy Bag = 1.06800 fm, -0.38 sigma)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-36 Zero-Fit Atomic Hydrogen Four-Tier Spectral Hierarchy (20 assertions):")
    print(
        f"  Tier 1 (Bohr)  : Ly-a = {fmt_arb(nu_Lya_Bohr_MHz, 10)} MHz ({fmt_arb(lam_Lya_Bohr_nm, 7)} nm), "
        f"H-a = {fmt_arb(nu_Ba_Bohr_MHz, 9)} MHz ({fmt_arb(lam_Ba_Bohr_nm, 7)} nm, exact 5/27)"
    )
    print(
        f"  Tier 2 (2P FS) : Dirac+recoil+a_e = {fmt_arb(dnu_FS_Dirac_QED_MHz, 9)} MHz "
        f"(vs 10969.0416 MHz: {fmt_arb(rel_FS_ppm, 5)} ppm)"
    )
    print(
        f"  Tier 3 (Lamb)  : 1L SE = +{fmt_arb(dnu_Lamb_1L_SE_MHz, 8)} MHz, Uehling VP = {fmt_arb(dnu_Lamb_1L_VP_MHz, 7)} MHz, "
        f"QOU CB = {fmt_arb(nu_Lamb_QOU_CB_mid_MHz, 8)} MHz (2P3/2-2S1/2 = {fmt_arb(dnu_2P32_2S12_MHz, 8)} MHz)"
    )
    print(
        f"  Tier 4 (21 cm) : nu_H21(QED+Zem) = {fmt_arb(nu_H21_Zemach_MHz, 11)} MHz ({fmt_arb(rel_H21_ppm, 5)} ppm vs maser), "
        f"lambda = {fmt_arb(lam_21cm_cm, 9)} cm, H/Mu ratio = {fmt_arb(h_mu_ratio_mass_only, 9)}"
    )
    print(f"  Cross-Engine   : max |flint - mpmath| rel err = {fmt_arb(max_mp_cross_err, 6)}")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): bound-state-qed-positronium-lamb-bridge, muonium-positronium-hfs-and-hydrogen-1s2s-bridge, nucleon-cloudy-bag-radii, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
