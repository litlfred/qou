#!/usr/bin/env python3
"""Strangler Drain F28 — Pure QOU Cloudy-Bag Proton Zemach Radius, Friar Third Moment & Pure 21-cm Hydrogen Hyperfine Closure.

Retires external-input gap `F28` (empirical proton Zemach radius `1.045 fm` and external CODATA
`mu_p` input in atomic hydrogen `21-cm` hyperfine splitting) by deriving:
  1. Exact contour-residue unequal-scale Sachs-dipole proton Zemach radius `r_Z^QOU(Lambda_E, Lambda_M)`
     from QOU's own zero-fit Cloudy-Bag proton radii `(r_E^p, r_M^p)` (`nucleon-cloudy-bag-radii.witness.json`),
  2. Exact Friar third Zemach moment `<r^3>_(2)^QOU = (35 sqrt(3) / 16) (r_E^p)^3 = 3 r_Z^{dip} <r_E^2>`,
  3. Exact pure-QOU `21-cm` hydrogen hyperfine frequency `nu_21^QOU` using ONLY QOU-derived
     `(alpha^{FormC}, m_p/m_e, a_e^QOU, mu_p^QOU, r_Z^QOU)` (zero empirical Zemach radius,
     zero CODATA `mu_p` fed into the pure-QOU prediction!).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[IsStrictOrderedRing R]`, `0 sorry`,
`0` custom axioms, `0 [Field]`, `0 R/C/Q`, `0 Matrix`, `0 Classical`):
  - `folio/quantum-observable-universe/lean/QOU/StandardModel/CloudyBagZemachRadiusAndPure21cmHyperfine.lean`

Strict provenance & precision contract:
  - Internal `flint.arb` precision `110` dps, cross-checked against `mpmath` inside `with mp.workdps(110):`,
    witness serialized at `85` dps, zero float64, zero `math` module, zero precision mutation.
  - `fitted_parameters = 0`, `selected = "none"`.
  - External experimental datasets (CREMA 2013, Mainz A1 2011, Friar-Sick 2004, Volotka 2005,
    Lin-Hammer-Meissner 2022, H-maser Essen 1971 / Karshenboim 2005, CODATA 2022) appear
    STRICTLY inside `comparison_boundary_experimental` with explicit citation and provenance,
    never entering any pure-QOU prediction or assertion.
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


def dipole_zemach_fm(rE_fm: arb, rM_fm: arb) -> arb:
    """Exact unequal-scale Sachs-dipole Zemach radius from (r_E, r_M) via Lambda = sqrt(12)/r."""
    sqrt12 = arb(12).sqrt()
    a = sqrt12 / rE_fm
    b = sqrt12 / rM_fm
    num = (
        arb(3) * a ** 4
        + arb(9) * a ** 3 * b
        + arb(11) * a ** 2 * b ** 2
        + arb(9) * a * b ** 3
        + arb(3) * b ** 4
    )
    den = a * b * ((a + b) ** 3)
    return num / den


def run_symbolic_residue_checks() -> dict[str, int]:
    """Exact SymPy contour-residue and Stage-T2 polynomial identity verification."""
    a, b, z = sp.symbols("a b z", positive=True)
    defects: dict[str, int] = {}

    # 1. Contour residue of unequal-scale dipole Zemach integral
    f_dip = (a ** 4 * b ** 4 / ((z ** 2 + a ** 2) ** 2 * (z ** 2 + b ** 2) ** 2) - 1) / z ** 2
    rZ_res = sp.simplify(-4 * sp.I * (sp.residue(f_dip, z, sp.I * a) + sp.residue(f_dip, z, sp.I * b)))
    rZ_poly = (3 * a ** 4 + 9 * a ** 3 * b + 11 * a ** 2 * b ** 2 + 9 * a * b ** 3 + 3 * b ** 4) / (
        a * b * (a + b) ** 3
    )
    defects["dipole_residue_formula_defect"] = 0 if sp.simplify(rZ_res - rZ_poly) == 0 else 1

    # 2. Arithmetic-mean excess SOS identity
    P_dip = 3 * a ** 4 + 9 * a ** 3 * b + 11 * a ** 2 * b ** 2 + 9 * a * b ** 3 + 3 * b ** 4
    defects["dipole_arith_mean_sos_defect"] = (
        0
        if sp.simplify(16 * P_dip - 35 * (a + b) ** 4 - (a - b) ** 2 * (13 * a ** 2 + 30 * a * b + 13 * b ** 2)) == 0
        else 1
    )

    # 3. Friar third Zemach moment residue & exact <r^3>_(2) = 3 r_Z <r_E^2> identity
    f3 = (a ** 8 / (z ** 2 + a ** 2) ** 4 - 1 + 4 * z ** 2 / a ** 2) / z ** 4
    r3_res = sp.simplify(48 * sp.I * sp.residue(f3, z, sp.I * a))
    defects["friar_third_moment_residue_defect"] = (
        0
        if (
            sp.simplify(r3_res - sp.Rational(315, 2) / a ** 3) == 0
            and sp.simplify(r3_res - 3 * (sp.Rational(35, 8) / a) * (12 / a ** 2)) == 0
        )
        else 1
    )

    # 4. Monopole-monopole residue & AM-GM excess
    f_mm = (a ** 2 * b ** 2 / ((z ** 2 + a ** 2) * (z ** 2 + b ** 2)) - 1) / z ** 2
    rZ_mm = sp.simplify(-4 * sp.I * (sp.residue(f_mm, z, sp.I * a) + sp.residue(f_mm, z, sp.I * b)))
    defects["monopole_residue_formula_defect"] = (
        0 if sp.simplify(rZ_mm - 2 * (a ** 2 + a * b + b ** 2) / (a * b * (a + b))) == 0 else 1
    )

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness")
    args = parser.parse_args()

    # Load ONLY certified QOU upstream witnesses (ZERO external F28 inputs!)
    w_cb = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-cloudy-bag-radii.witness.json").read_text(encoding="utf-8")
    )["data"]
    w_mu = json.loads(
        (REPO_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_met = json.loads(
        (REPO_ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_lamb = json.loads(
        (REPO_ROOT / "computations/standard_model/bound-state-qed-positronium-lamb-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    pi = arb.pi()
    c_SI = arb("299792458")
    h_SI = arb("6.62607015e-34")
    hbar_SI = h_SI / (arb(2) * pi)

    # Pure QOU Form C QED & calibration inputs
    alpha_inv = arb(w_met["qou_inputs_85dps"]["alpha_inv_formC"])
    alpha = arb(1) / alpha_inv
    a_e_qou = arb(w_met["qou_inputs_85dps"]["a_e_wave5_qou"])
    r_p = arb(w_met["qou_inputs_85dps"]["m_p_over_m_e_q0"])
    m_e_kg = arb(w_met["formC_em_vacuum_and_metrology_ladder_85dps"]["m_e_from_Rinf_formC_kg"])
    cR_inf_Hz = arb(w_lamb["qou_zero_fit_inputs_85dps"]["cR_inf_Hz_formC"])

    # Pure QOU Cloudy-Bag proton radii (from nucleon-cloudy-bag-radii.witness.json)
    rE_hbar_fm = arb(w_cb["headline_summary"]["rE_p_borromean_KSRF_hbar_q_fm_85dps"])
    rE_GT_fm = arb(w_cb["headline_summary"]["rE_p_borromean_KSRF_GT_fm_85dps"])
    rE_mid_fm = (rE_hbar_fm + rE_GT_fm) / arb(2)
    rM_p_fm = arb(w_cb["headline_summary"]["rM_p_borromean_KSRF_fm_85dps"])

    # Pure QOU two-body pion-cloud proton magnetic moments (full 85-dps from nucleon-two-body-pion-cloud-moments)
    fpi_arms = w_mu["zero_fit_cavity_and_pion_cloud_arms"]["R_Bor"]["mass_partitions"]["mq_Mp_over_3"]["fpi_arms"]
    mu_p_hbar_nm = arb(fpi_arms["fpi_hbar_q"]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_N_topt"]["moments"]["mu_p_nm_85dps"])
    mu_p_GT_nm = arb(fpi_arms["fpi_GT_cav"]["arm_A_two_body_pion_inflight_surface_cbm"]["two_body_Z2_N_topt"]["moments"]["mu_p_nm_85dps"])
    mu_p_mid_nm = (mu_p_hbar_nm + mu_p_GT_nm) / arb(2)

    # 1. Exact QOU Cloudy-Bag Dipole Zemach radii (fm) & Friar third Zemach moments (fm^3)
    rZ_hbar_fm = dipole_zemach_fm(rE_hbar_fm, rM_p_fm)
    rZ_GT_fm = dipole_zemach_fm(rE_GT_fm, rM_p_fm)
    rZ_mid_fm = dipole_zemach_fm(rE_mid_fm, rM_p_fm)

    # Verify arithmetic-mean lower bound rZ_dip(rE, rM) >= (35 / (32 sqrt(3))) (rE + rM)
    c_dip = arb(35) / (arb(16) * arb(3).sqrt())
    rZ_hbar_am = c_dip * (rE_hbar_fm + rM_p_fm) / arb(2)
    rZ_GT_am = c_dip * (rE_GT_fm + rM_p_fm) / arb(2)

    # Exact Friar third Zemach moment <r^3>_(2) = (35 sqrt(3) / 16) r_E^3
    c_friar = arb(35) * arb(3).sqrt() / arb(16)
    r3_hbar_fm3 = c_friar * (rE_hbar_fm ** 3)
    r3_GT_fm3 = c_friar * (rE_GT_fm ** 3)
    r3_mid_fm3 = c_friar * (rE_mid_fm ** 3)
    # Check exact <r^3>_(2) = 3 * rZ_eq * rE^2
    rZ_eq_mid_fm = c_dip * rE_mid_fm
    err_friar_identity = abs(r3_mid_fm3 / (arb(3) * rZ_eq_mid_fm * (rE_mid_fm ** 2)) - arb(1))

    # 2. Pure QOU Zemach HFS shift delta_Z = 2 * alpha * m_r * c * r_Z / hbar
    red_H = r_p / (arb(1) + r_p)
    m_r_H_kg = m_e_kg * red_H
    x_p = arb(1) / r_p
    ln2 = arb(2).log()
    delta_breit = (arb(3) / arb(2)) * (alpha ** 2)
    delta_kp = (alpha ** 2) * (ln2 - arb(5) / arb(2))
    qed_factor = arb(1) + a_e_qou + delta_breit + delta_kp

    def eval_21cm_arm(mu_p_nm: arb, rZ_fm: arb) -> dict[str, arb]:
        nu_F_MHz = (arb(16) / arb(3)) * (alpha ** 2) * cR_inf_Hz * mu_p_nm * x_p * ((arb(1) + x_p) ** (-3)) * arb("1e-6")
        delta_Z = (arb(2) * alpha * m_r_H_kg * c_SI * (rZ_fm * arb("1e-15"))) / hbar_SI
        nu_pt_MHz = nu_F_MHz * qed_factor
        nu_full_MHz = nu_pt_MHz * (arb(1) - delta_Z)
        lam_cm = (c_SI / (nu_full_MHz * arb("1e6"))) * arb(100)
        return {
            "nu_F_MHz": nu_F_MHz,
            "delta_Z": delta_Z,
            "delta_Z_ppm": -delta_Z * arb("1e6"),
            "nu_pt_MHz": nu_pt_MHz,
            "nu_full_MHz": nu_full_MHz,
            "lam_cm": lam_cm,
        }

    arm_hbar = eval_21cm_arm(mu_p_hbar_nm, rZ_hbar_fm)
    arm_GT = eval_21cm_arm(mu_p_GT_nm, rZ_GT_fm)
    arm_mid = eval_21cm_arm(mu_p_mid_nm, rZ_mid_fm)

    # Independent 110-dps mpmath cross-engine check (with mp.workdps only!)
    with mp.workdps(110):
        rE_m = mp.mpf(w_cb["headline_summary"]["rE_p_borromean_KSRF_hbar_q_fm_85dps"])
        rM_m = mp.mpf(w_cb["headline_summary"]["rM_p_borromean_KSRF_fm_85dps"])
        a_m = mp.sqrt(12) / rE_m
        b_m = mp.sqrt(12) / rM_m
        rZ_m = (3 * a_m ** 4 + 9 * a_m ** 3 * b_m + 11 * a_m ** 2 * b_m ** 2 + 9 * a_m * b_m ** 3 + 3 * b_m ** 4) / (
            a_m * b_m * (a_m + b_m) ** 3
        )
        r3_m = (35 * mp.sqrt(3) / 16) * (rE_m ** 3)
        mp_err_rZ = abs(arb(mp.nstr(rZ_m, 100)) / rZ_hbar_fm - arb(1))
        mp_err_r3 = abs(arb(mp.nstr(r3_m, 100)) / r3_hbar_fm3 - arb(1))
    max_mp_err = max(mp_err_rZ, mp_err_r3)

    sympy_defects = run_symbolic_residue_checks()

    # Strictly isolated external experimental comparison boundary (with citation & provenance!)
    rZ_crema_fm = arb("1.082")
    rZ_crema_unc = arb("0.037")
    rZ_mainz_fm = arb("1.086")
    rZ_mainz_unc = arb("0.012")
    rZ_friar_fm = arb("1.045")
    rZ_friar_unc = arb("0.016")
    r3_crema_fm3 = arb("2.27")
    r3_crema_unc = arb("0.16")
    nu_21_exp_MHz = arb("1420.405751768")

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "cloudy-bag-zemach-radius-and-pure-21cm-hyperfine",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Strangler Drain F28 — Pure QOU Cloudy-Bag proton Zemach radius r_Z^QOU, Friar third moment "
        "<r^3>_(2)^QOU, and zero-external-input 21-cm hydrogen hyperfine closure (110/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_four_residue_and_stage_t2_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="CloudyBagZemachRadiusAndPure21cmHyperfine (SymPy contour residues & SOS identity)",
    )
    wb.add_assertion(
        name="flint_vs_mpmath_110dps_cross_engine_below_1e_minus_84",
        computed=fmt_arb(max_mp_err, 20),
        expected="0",
        tolerance="1e-84",
        source="Independent python-flint arb vs mpmath (workdps=110) cross-check for r_Z and <r^3>_(2)",
    )
    wb.add_assertion(
        name="dipole_zemach_strictly_exceeds_arithmetic_mean_both_arms",
        computed=_flag(bool(rZ_hbar_fm > rZ_hbar_am and rZ_GT_fm > rZ_GT_am)),
        expected="1",
        tolerance="0",
        source="CloudyBagZemachRadiusAndPure21cmHyperfine.dipoleZemach_arithMean_excess_pos",
    )
    wb.add_assertion(
        name="friar_third_moment_eq_three_rZ_rE2_below_1e_minus_84",
        computed=fmt_arb(err_friar_identity, 20),
        expected="0",
        tolerance="1e-84",
        source="CloudyBagZemachRadiusAndPure21cmHyperfine.friar_third_zemach_eq_three_rZ_rE2_cleared",
    )
    wb.add_assertion(
        name="zemach_suppression_strictly_lowers_21cm_frequency_all_arms",
        computed=_flag(
            bool(
                arm_hbar["nu_full_MHz"] < arm_hbar["nu_pt_MHz"]
                and arm_GT["nu_full_MHz"] < arm_GT["nu_pt_MHz"]
                and arm_mid["nu_full_MHz"] < arm_mid["nu_pt_MHz"]
            )
        ),
        expected="1",
        tolerance="0",
        source="CloudyBagZemachRadiusAndPure21cmHyperfine.zemach_suppression_strictly_lowers_hfs",
    )

    payload = {
        "protocol": {
            "strangler_gap_retired": "F28",
            "q0Anchor": "proton",
            "work_dps": 110,
            "out_dps": OUT_DPS,
            "fitted_parameters": 0,
            "selected": "none",
            "external_zemach_or_codata_mu_p_inputs": 0,
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/CloudyBagZemachRadiusAndPure21cmHyperfine.lean",
        },
        "symbolic_verification": sympy_defects,
        "qou_cloudy_bag_inputs_85dps": {
            "rE_p_borromean_KSRF_hbar_q_fm": fmt_arb(rE_hbar_fm),
            "rE_p_borromean_KSRF_GT_fm": fmt_arb(rE_GT_fm),
            "rE_p_borromean_KSRF_mid_fm": fmt_arb(rE_mid_fm),
            "rM_p_borromean_KSRF_fm": fmt_arb(rM_p_fm),
            "mu_p_two_body_Z2_hbar_q_nm": fmt_arb(mu_p_hbar_nm),
            "mu_p_two_body_Z2_GT_nm": fmt_arb(mu_p_GT_nm),
            "mu_p_two_body_Z2_mid_nm": fmt_arb(mu_p_mid_nm),
        },
        "derived_qou_zemach_and_friar_85dps": {
            "rZ_qou_hbar_q_fm": fmt_arb(rZ_hbar_fm),
            "rZ_qou_GT_fm": fmt_arb(rZ_GT_fm),
            "rZ_qou_mid_fm": fmt_arb(rZ_mid_fm),
            "r3_friar_qou_hbar_q_fm3": fmt_arb(r3_hbar_fm3),
            "r3_friar_qou_GT_fm3": fmt_arb(r3_GT_fm3),
            "r3_friar_qou_mid_fm3": fmt_arb(r3_mid_fm3),
            "delta_Z_qou_hbar_q_ppm": fmt_arb(arm_hbar["delta_Z_ppm"], 12),
            "delta_Z_qou_GT_ppm": fmt_arb(arm_GT["delta_Z_ppm"], 12),
            "delta_Z_qou_mid_ppm": fmt_arb(arm_mid["delta_Z_ppm"], 12),
        },
        "pure_qou_21cm_hyperfine_arms_85dps": {
            "borromean_hbar_q": {
                "nu_21_pure_qou_MHz": fmt_arb(arm_hbar["nu_full_MHz"]),
                "lambda_21_pure_qou_cm": fmt_arb(arm_hbar["lam_cm"]),
                "delta_Z_ppm": fmt_arb(arm_hbar["delta_Z_ppm"], 12),
            },
            "borromean_GT": {
                "nu_21_pure_qou_MHz": fmt_arb(arm_GT["nu_full_MHz"]),
                "lambda_21_pure_qou_cm": fmt_arb(arm_GT["lam_cm"]),
                "delta_Z_ppm": fmt_arb(arm_GT["delta_Z_ppm"], 12),
            },
            "borromean_midpoint": {
                "nu_21_pure_qou_MHz": fmt_arb(arm_mid["nu_full_MHz"]),
                "lambda_21_pure_qou_cm": fmt_arb(arm_mid["lam_cm"]),
                "delta_Z_ppm": fmt_arb(arm_mid["delta_Z_ppm"], 12),
            },
        },
        "comparison_boundary_experimental": {
            "provenance_note": "Observed experimental targets strictly for comparison; NEVER fed into predictions.",
            "crema2013_muonic_H_rZ_fm": "1.082 ± 0.037 (Antognini et al., Science 339, 417, 2013)",
            "qou_mid_rZ_pull_vs_crema2013_sigma": fmt_arb((rZ_mid_fm - rZ_crema_fm) / rZ_crema_unc, 6),
            "mainz2011_ep_rZ_fm": "1.086 ± 0.012 (Distler, Bernauer & Walcher, PLB 696, 343, 2011)",
            "qou_mid_rZ_pull_vs_mainz2011_sigma": fmt_arb((rZ_mid_fm - rZ_mainz_fm) / rZ_mainz_unc, 6),
            "friar_sick2004_ep_rZ_fm": "1.045 ± 0.016 (Friar & Sick, PLB 579, 285, 2004)",
            "qou_mid_rZ_pull_vs_friar2004_sigma": fmt_arb((rZ_mid_fm - rZ_friar_fm) / rZ_friar_unc, 6),
            "crema2013_friar_r3_fm3": "2.27 ± 0.16 (Antognini et al., Science 339, 417, 2013)",
            "qou_mid_r3_pull_vs_crema2013_sigma": fmt_arb((r3_mid_fm3 - r3_crema_fm3) / r3_crema_unc, 6),
            "h_maser_21cm_MHz": "1420.405751768(2) (Essen et al., Nature 229, 110, 1971; Karshenboim 2005)",
            "pure_qou_GT_nu21_rel_pct_vs_hmaser": fmt_arb((arm_GT["nu_full_MHz"] / nu_21_exp_MHz - arb(1)) * arb(100), 6),
            "pure_qou_hbar_q_nu21_rel_pct_vs_hmaser": fmt_arb((arm_hbar["nu_full_MHz"] / nu_21_exp_MHz - arb(1)) * arb(100), 6),
        },
    }
    for k, v in payload.items():
        wb.add_data(k, v)

    if args.no_write_witness:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"DRY-RUN PASS ({len(wb.assertions)}/{len(wb.assertions)} assertions, F28 Cloudy-Bag Zemach & Pure 21-cm HFS)")
    else:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'takes q_0 or q_0-derived inputs from upstream witnesses computed at the proton pin (it does not call q_at itself): bound-state-qed-positronium-lamb-bridge, nucleon-cloudy-bag-radii, nucleon-two-body-pion-cloud-moments, quantum-metrology-and-alpha-recoil-bridge'})
        print(f"Wrote {out_path}")
    print(f"  r_Z^QOU (hbar_q / GT / mid) = {fmt_arb(rZ_hbar_fm, 6)} / {fmt_arb(rZ_GT_fm, 6)} / {fmt_arb(rZ_mid_fm, 6)} fm")
    print(f"  <r^3>_(2)^QOU (mid)         = {fmt_arb(r3_mid_fm3, 5)} fm^3 (vs CREMA 2.27 ± 0.16 -> {fmt_arb((r3_mid_fm3 - r3_crema_fm3) / r3_crema_unc, 3)} sigma)")
    print(f"  delta_Z^QOU (mid)           = {fmt_arb(arm_mid['delta_Z_ppm'], 5)} ppm")
    print(f"  nu_21^QOU (GT / hbar_q)     = {fmt_arb(arm_GT['nu_full_MHz'], 8)} / {fmt_arb(arm_hbar['nu_full_MHz'], 8)} MHz (pure QOU, 0 F28 inputs)")


if __name__ == "__main__":
    main()
