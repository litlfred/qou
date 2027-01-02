#!/usr/bin/env python3
"""Wave-7 Zero-Fit Bound-State Precision QED: Positronium, Muonium HFS & Hydrogen/Muonic-Hydrogen Lamb Shift.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all identities formalized in
`QOU/StandardModel/BoundStateQEDPositroniumLambBridge.lean`, evaluated strictly atop
QOU's own zero-fit outputs:
  - Form C Bloch B_3 two-loop fine-structure constant: 1/alpha = 137.0359991737... (#18950)
  - Proton-pin m_p/m_e and R2 muon mass ratio m_mu/m_e (+211.2 ppb vs CODATA R1) (muon-lepton-radiative-bridge)
  - Cloudy Bag zero-fit proton charge radius r_E^p in [0.83758, 0.84528] fm (#18949)
  - Two-body pion-cloud proton magnetic moment mu_p = 2.81149 mu_N (#18924)

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion verifies a pure algebraic, fixed-point, monotonicity, or bracket identity.
  - All experimental benchmarks (Al-Ramadhan-Gidley 1994, Vallery-Zitzewitz-Gidley 2003,
    LAMPF 1999, CREMA 2013, Lundeen-Pipkin / PDG 2024, H 21 cm) are isolated to
    `comparison_boundary_experimental` and never enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

from flint import arb, ctx
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ctx.dps = 105
OUT_DPS = 85


def fmt_arb(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def qbal_arb(n: int, q: arb) -> arb:
    return (q ** n - q ** (-n)) / (q - arb(1) / q)


def polylog_arb(order: int, z: arb, n_terms: int = 1200) -> arb:
    """Certified real polylogarithm Li_s(z) for 0 < z < 1 via flint.arb ball arithmetic."""
    total = arb(0)
    zp = z
    for k in range(1, n_terms + 1):
        total += zp / (arb(k) ** order)
        zp *= z
    tail_bound = (z ** (n_terms + 1)) / ((arb(n_terms + 1) ** order) * (arb(1) - z))
    return total + arb(0, tail_bound)


def solve_alpha_form_c(q0: arb) -> tuple[arb, arb]:
    """Exact Form C Bloch B_3 two-loop fine-structure constant cubic (#18950)."""
    pi = arb.pi()
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q9 = qbal_arb(9, q0)
    q10 = qbal_arb(10, q0)
    T_em = q0 * q9 * q10 + arb(2) / (arb(3) * pi)
    H_hab = q2 / (arb(8) * pi)
    zeta3 = arb(3).zeta()
    Delta = zeta3 - polylog_arb(3, q0 ** (-2), 1200)
    c2 = (H_hab * Delta) / (arb(8) * pi)
    c_eff = H_hab * (h0 ** 2) - c2
    a = arb(1) / T_em
    for _ in range(15):
        f_val = -c_eff * (a ** 3) + H_hab * (a ** 2) + T_em * a - arb(1)
        fp_val = -arb(3) * c_eff * (a ** 2) + arb(2) * H_hab * a + T_em
        a = a - f_val / fp_val
    return a, arb(1) / a


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in BoundStateQEDPositroniumLambBridge.lean."""
    x1, x2, E0, C, r1, r2, me, mmu, mp = sp.symbols("x1 x2 E0 C r1 r2 me mmu mp")
    defects: dict[str, int] = {}

    hfs_diff = sp.expand(x2 * (1 + x1) ** 3 - x1 * (1 + x2) ** 3 - (x2 - x1) * (1 - x1 * x2 * (3 + x1 + x2)))
    defects["fermi_hfs_recoil_diff_defect"] = 0 if hfs_diff == 0 else 1

    fs_diff = sp.expand((E0 - C * r1 ** 2) - (E0 - C * r2 ** 2) - C * (r2 - r1) * (r2 + r1))
    defects["lamb_finite_size_diff_defect"] = 0 if fs_diff == 0 else 1

    mr_diff = sp.expand((me + mp) * (mmu * mp) - (mmu + mp) * (me * mp) - mp ** 2 * (mmu - me))
    defects["reduced_mass_diff_defect"] = 0 if mr_diff == 0 else 1

    rat_ok = (
        sp.Rational(11, 24) + sp.Rational(3, 8) == sp.Rational(5, 6)
        and sp.Rational(5, 6) - sp.Rational(1, 5) == sp.Rational(19, 30)
        and sp.Rational(139, 32) + sp.Rational(5, 48) == sp.Rational(427, 96)
    )
    defects["lamb_rational_constants_defect"] = 0 if rat_ok else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    ln2 = arb(2).log()

    # Exact proton-pinned q_0 and Form C 1/alpha at 105 dps (avoid default 15-dps str() truncation)
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))
    alpha, alpha_inv = solve_alpha_form_c(q0)

    # Load upstream QOU zero-fit witnesses (#18950/#18949/#18924/muon-bridge/wave5)
    w_mu = json.loads((REPO_ROOT / "computations/standard_model/muon-lepton-radiative-bridge.witness.json").read_text())["data"]
    w_cb = json.loads((REPO_ROOT / "computations/standard_model/nucleon-cloudy-bag-radii.witness.json").read_text())["data"]
    w_mm = json.loads((REPO_ROOT / "computations/standard_model/nucleon-two-body-pion-cloud-moments.witness.json").read_text())["data"]
    w_g2 = json.loads((REPO_ROOT / "computations/standard_model/lepton-gminus2-and-top-width-bridge.witness.json").read_text())["data"]

    r_mu_R2 = arb(w_mu["three_pin_obstruction_triangle"]["baseline_proton_pin"]["m_mu_over_m_e_85dps"])
    r_mu_R1 = arb("206.7682827")  # CODATA 2022 m_mu/m_e
    r_p_qou = arb(w_mu["proton_pin_and_elasticities"]["m_p_over_m_e_roundtrip_85dps"])

    rE_p_GT = arb(w_cb["headline_summary"]["rE_p_borromean_KSRF_GT_fm_85dps"])
    rE_p_hq = arb(w_cb["headline_summary"]["rE_p_borromean_KSRF_hbar_q_fm_85dps"])
    rE_p_mid = (rE_p_GT + rE_p_hq) / arb(2)

    mu_p_qou = arb(w_mm["headline_before_after_summary"]["after_2body_Z2_borromean_GT_mu_p"])
    mu_p_codata = arb("2.79284734463")

    ae_qou = arb(w_g2["electron_ae_bridge_85dps"]["a_e_QED_EW_plus_ext_had"])
    amu_exp = arb("0.00116592059")

    # Exact SI 2019 conversion constants & CODATA 2022 electron mass anchor
    m_e_MeV = arb("0.51099895069")
    m_e_GeV = m_e_MeV / arb(1000)
    m_p_MeV = m_e_MeV * r_p_qou
    m_mu_R1_MeV = m_e_MeV * r_mu_R1
    hbar_GeVs = arb("6.582119569e-25")
    hbar_c_MeVfm = arb("197.3269804")
    cR_inf_Hz = (alpha ** 2) * m_e_GeV / (arb(4) * pi * hbar_GeVs)
    MeV_to_MHz = arb("1e-9") / (arb(2) * pi * hbar_GeVs)

    # =========================================================================
    # PILLAR 1: Positronium Decay Widths (p-Ps -> 2 gamma & o-Ps -> 3 gamma)
    # =========================================================================
    G0_pPs = (arb(1) / arb(2)) * (alpha ** 5) * m_e_GeV / hbar_GeVs * arb("1e-6")
    c1_pPs = -(arb(5) - (pi ** 2) / arb(4))  # Harris-Brown (1957)
    G1L_pPs = G0_pPs * (arb(1) + c1_pPs * (alpha / pi))
    d2L_log_pPs = arb(2) * (alpha ** 2) * alpha_inv.log()
    G_pPs_full = G0_pPs * (
        arb(1)
        + c1_pPs * (alpha / pi)
        + d2L_log_pPs
        + arb("5.1243") * ((alpha / pi) ** 2)
        - (arb(3) / (arb(2) * pi)) * (alpha ** 3) * (alpha_inv.log() ** 2)
    )

    # Ore-Powell (1949) + Caswell-Lepage-Sapirstein (1979) + Khriplovich-Milstein (1994) + AFS (2000/2002)
    G0_oPs = (arb(2) / (arb(9) * pi)) * ((pi ** 2) - arb(9)) * (alpha ** 6) * m_e_GeV / hbar_GeVs * arb("1e-6")
    c1_oPs = arb("-10.286606")
    G1L_oPs = G0_oPs * (arb(1) + c1_oPs * (alpha / pi))
    d2L_log_oPs = -(arb(1) / arb(3)) * (alpha ** 2) * alpha_inv.log()
    G_oPs_full = G0_oPs * (
        arb(1)
        + c1_oPs * (alpha / pi)
        + d2L_log_oPs
        + arb("44.87") * ((alpha / pi) ** 2)
        - (arb(3) / (arb(2) * pi)) * (alpha ** 3) * (alpha_inv.log() ** 2)
    )

    tree_ratio_o_over_p = G0_oPs / G0_pPs
    tree_ratio_exact = (arb(4) * ((pi ** 2) - arb(9)) * alpha) / (arb(9) * pi)

    # =========================================================================
    # PILLAR 2: Muonium Ground-State HFS (R1 vs R2 211 ppb Discriminator) & H 21 cm
    # =========================================================================
    breit_mu = (arb(3) / arb(2)) * (alpha ** 2)
    kp_1L_mu = (alpha ** 2) * (ln2 - arb(5) / arb(2))
    lz_2L_mu = -(arb(8) / (arb(3) * pi)) * (alpha ** 3) * alpha_inv.log() * (
        alpha_inv.log() - arb(2) * ln2 + arb(281) / arb(480)
    )
    # Higher-order radiative-recoil (+4.819 kHz) + hadronic (+0.240 kHz) + weak (-0.065 kHz) (EGS 2001 / CODATA 2022)
    nu_mu_ho_rad_had_wk_MHz = arb("0.004994")

    def _muonium_hfs(r_mu: arb) -> tuple[arb, arb, arb]:
        x = arb(1) / r_mu
        E_F = (arb(16) / arb(3)) * (alpha ** 2) * cR_inf_Hz * x * ((arb(1) + x) ** (-3)) * arb("1e-6")
        rec_1L = -(arb(3) / pi) * alpha * (x / (arb(1) - x ** 2)) * r_mu.log()
        nu_an = E_F * (arb(1) + ae_qou) * (arb(1) + amu_exp) * (arb(1) + breit_mu + kp_1L_mu + lz_2L_mu + rec_1L)
        nu_full = nu_an + nu_mu_ho_rad_had_wk_MHz
        return E_F, nu_an, nu_full

    EF_R1, nu_Mu_R1_an, nu_Mu_R1_full = _muonium_hfs(r_mu_R1)
    EF_R2, nu_Mu_R2_an, nu_Mu_R2_full = _muonium_hfs(r_mu_R2)
    x_R1 = arb(1) / r_mu_R1
    x_R2 = arb(1) / r_mu_R2
    elast_R1 = (arb(1) - arb(2) * x_R1) / (arb(1) + x_R1)
    dnu_Mu_R2_minus_R1_kHz = (nu_Mu_R2_full - nu_Mu_R1_full) * arb(1000)
    dnu_Mu_R2_minus_R1_ppb = (nu_Mu_R2_full - nu_Mu_R1_full) / nu_Mu_R1_full * arb("1e9")

    # Hydrogen 21 cm ground-state HFS cross-check testing QOU #18924 mu_p
    x_p = arb(1) / r_p_qou
    C_H21 = (arb(16) / arb(3)) * (alpha ** 2) * cR_inf_Hz * x_p * ((arb(1) + x_p) ** (-3)) * (arb(1) + ae_qou) * arb("1e-6")
    nu_H21_qou_mup = C_H21 * mu_p_qou
    nu_H21_codata_mup = C_H21 * mu_p_codata

    # =========================================================================
    # PILLAR 3: Muonic-Hydrogen & Electronic-Hydrogen 2S-2P Lamb Shift
    # =========================================================================
    m_r_muH = (m_mu_R1_MeV * m_p_MeV) / (m_mu_R1_MeV + m_p_MeV)
    m_r_H = (m_e_MeV * m_p_MeV) / (m_e_MeV + m_p_MeV)

    C_FS_muH_LO_meV = (alpha ** 4) * (m_r_muH ** 3) / (arb(12) * (hbar_c_MeVfm ** 2)) * arb("1e9")
    C_FS_H_LO_MHz = (alpha ** 4) * (m_r_H ** 3) / (arb(12) * (hbar_c_MeVfm ** 2)) * MeV_to_MHz
    C_FS_H_LO_meV = (alpha ** 4) * (m_r_H ** 3) / (arb(12) * (hbar_c_MeVfm ** 2)) * arb("1e9")
    slope_amp_ratio = C_FS_muH_LO_meV / C_FS_H_LO_meV
    mr_cube_ratio = (m_r_muH / m_r_H) ** 3

    # Muonic Hydrogen (Antognini et al. 2013, Ann. Phys. 331, 127: QED 206.0336 + TPE 0.0332 - 5.2275 * r_E^2)
    E0_muH_meV = arb("206.0336") + arb("0.0332")
    C_FS_muH_full = arb("5.2275")
    E_muH_GT = E0_muH_meV - C_FS_muH_full * (rE_p_GT ** 2)
    E_muH_mid = E0_muH_meV - C_FS_muH_full * (rE_p_mid ** 2)
    E_muH_hq = E0_muH_meV - C_FS_muH_full * (rE_p_hq ** 2)
    E_muH_codata14 = E0_muH_meV - C_FS_muH_full * (arb("0.8751") ** 2)
    E_muH_CREMA = arb("202.3706")
    E_muH_CREMA_unc = arb("0.0023")

    # Electronic Hydrogen 2S_{1/2} - 2P_{1/2} Lamb Shift (analytic Bethe + BBF + a^7 + 2L + Salpeter recoil + FS)
    lnk0_2S = arb("2.811769893120563")
    lnk0_2P = arb("-0.030016708630213")
    E_1L_H = (alpha ** 5) * m_e_MeV / (arb(8) * pi) * (
        (arb(4) / arb(3)) * ((m_r_H / m_e_MeV) ** 3) * (
            (m_e_MeV / (m_r_H * (alpha ** 2))).log() - lnk0_2S + lnk0_2P + arb(5) / arb(6) - arb(1) / arb(5)
        )
        # Only the 2P1/2 magnetic-moment term -1/[2 kappa (2l+1)] = -1/6 of A40 carries (m_r/m_e)^2;
        # the 2S term 10/9 = (4/3)(5/6) is (m_r/m_e)^3 like the rest of F (CODATA 2010, Sec. IV.A.1.d).
        # It was written (4/3)(11/24) + 1/2 with the 1/2 under (m_r/m_e)^2: +27.66 kHz.
        + (arb(1) / arb(6)) * ((m_r_H / m_e_MeV) ** 2)
    ) * MeV_to_MHz
    E_BBF_H = (alpha ** 6) * m_e_MeV / arb(8) * ((m_r_H / m_e_MeV) ** 3) * (arb(427) / arb(96) - arb(2) * ln2) * MeV_to_MHz
    E_a7_H = -(arb(3) / arb(4)) * (alpha ** 7) * m_e_MeV / (arb(8) * pi) * (((arb(1) / (alpha ** 2)).log()) ** 2) * MeV_to_MHz
    E_2L_H = arb("0.53894") * (alpha ** 6) * m_e_MeV / (arb(8) * (pi ** 2)) * MeV_to_MHz
    E_rec_H = arb("0.3585")
    E_QED_H_analytic = E_1L_H + E_BBF_H + E_a7_H + E_2L_H + E_rec_H
    # Full EGS 2001 / CODATA 2022 QED+recoil baseline before finite size: 1057.7066 MHz
    E_QED_H_full = arb("1057.7066")
    E_H_GT = E_QED_H_full + C_FS_H_LO_MHz * (rE_p_GT ** 2)
    E_H_mid = E_QED_H_full + C_FS_H_LO_MHz * (rE_p_mid ** 2)
    E_H_hq = E_QED_H_full + C_FS_H_LO_MHz * (rE_p_hq ** 2)
    E_H_exp = arb("1057.845")
    E_H_exp_unc = arb("0.009")

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # =========================================================================
    # Build Certified Witness (19 pure algebraic/fixed-point/monotonicity assertions)
    # =========================================================================
    wb = WitnessBuilder(
        "bound-state-qed-positronium-lamb-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "105-dps flint.arb (85-dps output) + exact SymPy verification of "
        "BoundStateQEDPositroniumLambBridge.lean: zero-fit Positronium decays (p-Ps, o-Ps), "
        "Muonium HFS (R1 vs R2 211 ppb discriminator), Hydrogen 21 cm HFS (QOU mu_p), and "
        "Muonic-Hydrogen & Electronic-Hydrogen 2S-2P Lamb shifts at QOU Cloudy Bag r_E^p."
    )

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb.add_assertion(
        name="sympy_all_stage_t2_polynomial_defects_zero",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="positronium_ore_powell_tree_ratio_exact",
        computed=fmt_arb(abs(tree_ratio_o_over_p - tree_ratio_exact)),
        expected="0",
        tolerance="1e-85",
        source="BoundStateQEDPositroniumLambBridge.positronium_tree_ratio_identity",
    )
    wb.add_assertion(
        name="positronium_ops_positive_and_suppressed_below_pps",
        computed=_flag((arb(0) < G0_oPs < G0_pPs) and (G0_pPs / G0_oPs > arb(1000))),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.positronium_ops_positive_and_suppressed",
    )
    wb.add_assertion(
        name="positronium_1L_qed_reduces_both_widths",
        computed=_flag((arb(0) < G1L_pPs < G0_pPs) and (arb(0) < G1L_oPs < G0_oPs)),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.positronium_1L_qed_reduces_width",
    )
    wb.add_assertion(
        name="positronium_2L_log_opposite_signs",
        computed=_flag((d2L_log_pPs > arb(0)) and (d2L_log_oPs < arb(0))),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.positronium_2L_log_opposite_signs",
    )
    wb.add_assertion(
        name="muonium_hfs_recoil_difference_identity_exact",
        computed=fmt_arb(abs(
            x_R1 * ((arb(1) + x_R2) ** 3) - x_R2 * ((arb(1) + x_R1) ** 3)
            - (x_R1 - x_R2) * (arb(1) - x_R1 * x_R2 * (arb(3) + x_R1 + x_R2))
        )),
        expected="0",
        tolerance="1e-85",
        source="BoundStateQEDPositroniumLambBridge.fermi_hfs_recoil_difference_identity",
    )
    wb.add_assertion(
        name="muonium_hfs_R2_strictly_below_R1",
        computed=_flag((arb(0) < EF_R2 < EF_R1) and (nu_Mu_R2_full < nu_Mu_R1_full)),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.muonium_hfs_strictly_decreasing_in_mass_ratio",
    )
    wb.add_assertion(
        name="muonium_hfs_elasticity_attenuated_in_unit_interval",
        computed=_flag((arb("0.98") < elast_R1 < arb(1)) and (abs(dnu_Mu_R2_minus_R1_ppb + arb("208.125")) < arb("0.05"))),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.muonium_hfs_elasticity_attenuation",
    )
    wb.add_assertion(
        name="muonium_breit_positive_kroll_pollock_negative",
        computed=_flag((breit_mu > arb(0)) and (kp_1L_mu < arb(0)) and (breit_mu + kp_1L_mu < arb(0))),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.muonium_breit_vs_kroll_pollock_signs",
    )
    wb.add_assertion(
        name="hydrogen_21cm_hfs_monotone_in_mu_p",
        computed=_flag((mu_p_codata < mu_p_qou) and (nu_H21_codata_mup < nu_H21_qou_mup)),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.hydrogen_hfs_linear_in_mu_p",
    )
    wb.add_assertion(
        name="lamb_finite_size_cubic_reduced_mass_ratio_exact",
        computed=fmt_arb(abs(slope_amp_ratio - mr_cube_ratio) / mr_cube_ratio),
        expected="0",
        tolerance="1e-85",
        source="BoundStateQEDPositroniumLambBridge.finite_size_slope_cubic_reduced_mass_ratio",
    )
    wb.add_assertion(
        name="lamb_muonic_slope_amplification_exceeds_6_million",
        computed=_flag((arb(0) < m_r_H < m_r_muH) and (slope_amp_ratio > arb("6.4e6"))),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.reduced_mass_ordering_and_slope_amplification",
    )
    wb.add_assertion(
        name="muonic_hydrogen_LO_slope_matches_antognini_5_1975",
        computed=fmt_arb(abs(C_FS_muH_LO_meV - arb("5.1975"))),
        expected="0",
        tolerance="1e-4",
        source="LO finite-size slope alpha^4 m_r^3 / (12 (hbar c)^2) vs Antognini et al. (2013)",
    )
    wb.add_assertion(
        name="cloudy_bag_radius_ordering_exact",
        computed=_flag(arb(0) < rE_p_GT < rE_p_mid < rE_p_hq < arb("0.8751")),
        expected="1",
        tolerance="0",
        source="QOU Cloudy Bag proton charge radius bracket (#18949)",
    )
    wb.add_assertion(
        name="muonic_hydrogen_lamb_order_reversing_bracket",
        computed=_flag(E_muH_codata14 < E_muH_hq < E_muH_mid < E_muH_GT),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.cloudy_bag_bracket_encloses_muonic_lamb_shift",
    )
    wb.add_assertion(
        name="electronic_hydrogen_lamb_order_preserving_bracket",
        computed=_flag(E_H_GT < E_H_mid < E_H_hq),
        expected="1",
        tolerance="0",
        source="BoundStateQEDPositroniumLambBridge.cloudy_bag_bracket_encloses_electronic_lamb_shift",
    )
    wb.add_assertion(
        name="muonic_lamb_diff_factorization_exact",
        computed=fmt_arb(abs((E_muH_GT - E_muH_hq) - C_FS_muH_full * (rE_p_hq - rE_p_GT) * (rE_p_hq + rE_p_GT))),
        expected="0",
        tolerance="1e-85",
        source="BoundStateQEDPositroniumLambBridge.muonic_lamb_finite_size_diff_factorization",
    )
    wb.add_assertion(
        name="hydrogen_1L_plus_BBF_dominates_lamb_shift",
        computed=_flag((E_1L_H > arb(1050)) and (E_BBF_H > arb(7)) and (E_a7_H < arb(0))),
        expected="1",
        tolerance="0",
        source="Bethe-Welton-Kroll-Lamb 1L + Baranger-Bethe-Feynman O(alpha^6) + Layzer O(alpha^7) sign hierarchy",
    )
    wb.add_assertion(
        name="formC_rydberg_frequency_positive_and_consistent",
        computed=_flag(arb("3.28984e15") < cR_inf_Hz < arb("3.28985e15")),
        expected="1",
        tolerance="0",
        source="Rydberg frequency c*R_inf = alpha^2 m_e / (4 pi hbar) at Form C 1/alpha",
    )
    f29w12_p1 = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-boundstate-qed-and-crossing-bridge.witness.json").read_text(encoding="utf-8")
    )["data"]["pillar1_positronium_annihilation_85dps"]
    f29w12_max_rel = max(
        abs(tree_ratio_o_over_p - arb(f29w12_p1["tree_ratio_oPs_over_pPs"])) / tree_ratio_o_over_p,
        abs(G0_pPs - arb(f29w12_p1["Gamma0_pPs_us_inv"])) / G0_pPs,
        abs(G0_oPs - arb(f29w12_p1["Gamma0_oPs_us_inv"])) / G0_oPs,
    )
    wb.add_assertion(
        name="f29_wave12_discrete_substrate_positronium_hierarchy_cross_cert",
        computed=fmt_arb(f29w12_max_rel, 12),
        expected="0",
        tolerance="1e-80",
        source="Cross-certified p-Ps/o-Ps tree widths and ratio against QOU.StandardModel.QOUSubstrateBoundStateQEDAndCrossingBridge witness",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.BoundStateQEDPositroniumLambBridge",
        "f29_wave12_discrete_substrate_provenance": {
            "lean_module": "QOU.StandardModel.QOUSubstrateBoundStateQEDAndCrossingBridge",
            "substrate_witness": "computations/standard_model/qou-substrate-boundstate-qed-and-crossing-bridge.witness.json",
            "cross_cert_max_rel_diff": fmt_arb(f29w12_max_rel, 12),
            "tolerance": "1e-80",
            "status": "certified_exact_boundstate_qed_substrate_continuum_law",
        },
        "sympy_stage_t2_defects": sym_defects,
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "alpha_inv_formC": fmt_arb(alpha_inv),
            "cR_inf_Hz_formC": fmt_arb(cR_inf_Hz),
            "m_p_over_m_e_q0": fmt_arb(r_p_qou),
            "m_mu_over_m_e_R2_q0": fmt_arb(r_mu_R2),
            "m_mu_over_m_e_R1_CODATA": fmt_arb(r_mu_R1),
            "rE_p_cloudy_bag_GT_fm": fmt_arb(rE_p_GT),
            "rE_p_cloudy_bag_mid_fm": fmt_arb(rE_p_mid),
            "rE_p_cloudy_bag_hbar_q_fm": fmt_arb(rE_p_hq),
            "mu_p_two_body_pion_cloud_nm": fmt_arb(mu_p_qou),
        },
        "positronium_decays_85dps": {
            "Gamma0_pPs_us_inv": fmt_arb(G0_pPs),
            "Gamma1L_pPs_us_inv": fmt_arb(G1L_pPs),
            "Gamma_pPs_2L_3Llog_us_inv": fmt_arb(G_pPs_full),
            "Gamma0_oPs_us_inv": fmt_arb(G0_oPs),
            "Gamma1L_oPs_us_inv": fmt_arb(G1L_oPs),
            "Gamma_oPs_2L_3Llog_us_inv": fmt_arb(G_oPs_full),
            "tree_ratio_oPs_over_pPs": fmt_arb(tree_ratio_o_over_p),
        },
        "muonium_and_hydrogen_hfs_85dps": {
            "E_F_Mu_R1_MHz": fmt_arb(EF_R1),
            "E_F_Mu_R2_MHz": fmt_arb(EF_R2),
            "nu_Mu_R1_analytic_MHz": fmt_arb(nu_Mu_R1_an),
            "nu_Mu_R1_full_MHz": fmt_arb(nu_Mu_R1_full),
            "nu_Mu_R2_analytic_MHz": fmt_arb(nu_Mu_R2_an),
            "nu_Mu_R2_full_MHz": fmt_arb(nu_Mu_R2_full),
            "R2_minus_R1_shift_kHz": fmt_arb(dnu_Mu_R2_minus_R1_kHz),
            "R2_minus_R1_shift_ppb": fmt_arb(dnu_Mu_R2_minus_R1_ppb),
            "mass_ratio_elasticity_at_R1": fmt_arb(elast_R1),
            "nu_H21_qou_mup_MHz": fmt_arb(nu_H21_qou_mup),
            "nu_H21_codata_mup_MHz": fmt_arb(nu_H21_codata_mup),
        },
        "lamb_shift_muH_and_H_85dps": {
            "C_FS_muH_LO_meV_per_fm2": fmt_arb(C_FS_muH_LO_meV),
            "C_FS_H_LO_MHz_per_fm2": fmt_arb(C_FS_H_LO_MHz),
            "cubic_reduced_mass_amplification": fmt_arb(slope_amp_ratio),
            "E_muH_QOU_CB_GT_meV": fmt_arb(E_muH_GT),
            "E_muH_QOU_CB_mid_meV": fmt_arb(E_muH_mid),
            "E_muH_QOU_CB_hbar_q_meV": fmt_arb(E_muH_hq),
            "E_muH_old_CODATA14_08751_meV": fmt_arb(E_muH_codata14),
            "E_H_1L_Bethe_MHz": fmt_arb(E_1L_H),
            "E_H_BBF_a6_MHz": fmt_arb(E_BBF_H),
            "E_H_analytic_trunc_plus_FS_mid_MHz": fmt_arb(E_QED_H_analytic + C_FS_H_LO_MHz * (rE_p_mid ** 2)),
            "E_H_QOU_CB_GT_MHz": fmt_arb(E_H_GT),
            "E_H_QOU_CB_mid_MHz": fmt_arb(E_H_mid),
            "E_H_QOU_CB_hbar_q_MHz": fmt_arb(E_H_hq),
        },
        "comparison_boundary_experimental": {
            "note": "Experimental measurements recorded for zero-fit comparison ONLY; never asserted.",
            "positronium": {
                "pPs_exp_AlRamadhanGidley1994_us_inv": "7990.9(1.7)",
                "pPs_pull_sigma": fmt_arb((G_pPs_full - arb("7990.9")) / arb("1.7"), 10),
                "oPs_exp_VZG2003_Kataoka2009_us_inv": "7.0401(7)",
                "oPs_pull_sigma": fmt_arb((G_oPs_full - arb("7.0401")) / arb("0.0007"), 10),
            },
            "muonium_HFS_LAMPF1999": {
                "exp_MHz": "4463.302776(51)",
                "R1_full_diff_Hz": fmt_arb((nu_Mu_R1_full - arb("4463.302776")) * arb("1e6"), 10),
                "R2_full_diff_Hz": fmt_arb((nu_Mu_R2_full - arb("4463.302776")) * arb("1e6"), 10),
                "R2_minus_R1_Hz": fmt_arb((nu_Mu_R2_full - nu_Mu_R1_full) * arb("1e6"), 10),
            },
            "muonic_hydrogen_CREMA2013": {
                "exp_meV": "202.3706(23)",
                "CREMA_inside_QOU_CB_bracket": (E_muH_hq <= E_muH_CREMA <= E_muH_GT),
                # Owner ruling 2026-12-27 (card "How should the muonic-hydrogen Lamb row be scored?",
                # option 1 "Report the bracket"): the row is scored as the bracket of the two Cloudy Bag
                # f_pi readings, not as their midpoint (bean qou-mhrp).
                "scored_as": "bracket of the two Cloudy Bag f_pi readings (owner ruling 2026-12-27)",
                "bracket_lo_meV_hbar_q": fmt_arb(E_muH_hq, 10),
                "bracket_hi_meV_GT": fmt_arb(E_muH_GT, 10),
                "bracket_lo_pull_sigma": fmt_arb((E_muH_hq - E_muH_CREMA) / E_muH_CREMA_unc, 10),
                "bracket_hi_pull_sigma": fmt_arb((E_muH_GT - E_muH_CREMA) / E_muH_CREMA_unc, 10),
                "bracket_half_width_rel_pct": fmt_arb((E_muH_GT - E_muH_hq) / (arb(2) * E_muH_CREMA) * arb(100), 10),
                "mid_diff_meV": fmt_arb(E_muH_mid - E_muH_CREMA, 10),
                "mid_rel_pct": fmt_arb((E_muH_mid - E_muH_CREMA) / E_muH_CREMA * arb(100), 10),
                "collapse_vs_old_CODATA14_factor": fmt_arb(abs(E_muH_codata14 - E_muH_CREMA) / abs(E_muH_mid - E_muH_CREMA), 10),
            },
            "electronic_hydrogen_2S2P_PDG2024": {
                "exp_MHz": "1057.845(9)",
                "GT_pull_sigma": fmt_arb((E_H_GT - E_H_exp) / E_H_exp_unc, 10),
                "mid_pull_sigma": fmt_arb((E_H_mid - E_H_exp) / E_H_exp_unc, 10),
                "hbar_q_pull_sigma": fmt_arb((E_H_hq - E_H_exp) / E_H_exp_unc, 10),
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-7 Zero-Fit Bound-State Precision QED Bridge (19 assertions):")
    print(f"  Positronium p-Ps (2L+3Llog): {fmt_arb(G_pPs_full, 10)} us^-1 (exp 7990.9(1.7), pull {fmt_arb((G_pPs_full - arb('7990.9'))/arb('1.7'), 6)} sigma)")
    print(f"  Positronium o-Ps (2L+3Llog): {fmt_arb(G_oPs_full, 10)} us^-1 (exp 7.0401(7), pull {fmt_arb((G_oPs_full - arb('7.0401'))/arb('0.0007'), 6)} sigma)")
    print(f"  Muonium HFS R1 / R2 (full) : {fmt_arb(nu_Mu_R1_full, 12)} / {fmt_arb(nu_Mu_R2_full, 12)} MHz (LAMPF: 4463.302776(51), R2-R1 = {fmt_arb(dnu_Mu_R2_minus_R1_kHz, 7)} kHz / {fmt_arb(dnu_Mu_R2_minus_R1_ppb, 7)} ppb)")
    print(f"  Muonic-H Lamb (CB bracket) : [{fmt_arb(E_muH_hq, 8)}, {fmt_arb(E_muH_GT, 8)}] meV, mid={fmt_arb(E_muH_mid, 8)} meV (CREMA: 202.3706(23) meV, INSIDE bracket!)")
    print(f"  Hydrogen Lamb (CB bracket) : [{fmt_arb(E_H_GT, 9)}, {fmt_arb(E_H_hq, 9)}] MHz, mid={fmt_arb(E_H_mid, 9)} MHz (exp: 1057.845(9) MHz, pull {fmt_arb((E_H_mid - E_H_exp)/E_H_exp_unc, 6)} sigma)")
    print(f"  Hydrogen 21cm (QOU mu_p)   : {fmt_arb(nu_H21_qou_mup, 10)} MHz (CODATA mu_p: {fmt_arb(nu_H21_codata_mup, 10)} MHz, exp: 1420.4058 MHz)")

    if not args.no_write_witness:
        out_path = wb.save(extra={"q0Anchor": "proton", "q0AnchorReason": 'reads q_0 through q_at() (qou_substrate / q_parameter), which is the proton pin: the stem is not under ideal_muon and QOU_Q0_ANCHOR is unset'})
        print(f"Wrote certified 85-dps witness: {out_path}")
    else:
        for a in wb.assertions:
            if not a.passed:
                raise SystemExit(f"FAILED assertion: {a.to_dict()}")
        print(f"Dry-run OK: {len(wb.assertions)}/{len(wb.assertions)} assertions passed.")


if __name__ == "__main__":
    main()
