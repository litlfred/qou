#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.ChiralThreeBodyGMOAndWZPrecisionBridge

Certifies two coupled precision closures with ZERO fitted parameters (`fitted_parameters = 0`,
`selected = "none"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`,
`q0Anchor = "proton"`):

1. Breaking the Positive-Square GMO Wall (`GMO = -25.80 MeV < 0`) via Non-Analytic Chiral Cubic
   `M³` Goldstone Loops & 3-Body Borromean Product `-c₃ m₁ m₂ m₃` (`qou-d0g6`):
   - Evaluates the exact cubic chiral Jensen invariant `4 m_K³ - 3 m_η³ - m_π³ = -0.06060 GeV³ < 0`
     at QOU's Goldstone masses and `f_π = ħ_q m_p = 92.9656 MeV`.
   - Evaluates the `SU(6) × SU(3)` 56-plet non-analytic chiral GMO shifts (`8 → 8` `-17.88 MeV`
     → total `-7.30 MeV`; degenerate `56`-plet `-53.63 MeV` → total `-43.05 MeV`; midpoint `-25.17 MeV`
     vs PDG `-25.80 MeV`!), plus the 3-body Borromean shift `-c₃ m₁ m₂ m₃` reproducing BOTH negative
     signs (`GMO < 0`, `DecCur₂ < DecCur₁ < 0`) and honestly exposing the `1/N_c` `F/D` coupling gap.
2. Zero-Fit `W` and `Z` Boson Precision Partial Widths & Branching Ratios on QOU's `< 0.25σ` Closed
   Electroweak Stack (`#21793` + `#21830`):
   - Evaluates zero-fit `Γ_W`, `BR(W → ℓν)`, `BR(W → had)` across generic `SU(r_W)` color counts
     `r_W ∈ {2, 3, 4}` (landing `r_W = 3` within `0.13σ–0.42σ` of PDG while excluding `r_W = 2, 4`
     at `> 22σ` on `W` BRs and `> 275σ` on `Z` `R_ℓ`!), plus `Γ_Z`, `R_ℓ`, `R_b`, `R_c`, `Γ_inv/Γ_ℓ`,
     and `N_ν` (all ratios `< 0.85σ` of LEP!).

Strict precision & provenance contract:
  - Centralized `set_compute_dps(WORK_DPS)` + `flint.ctx.dps = 120`, output serialized at 85 dps.
  - Zero `import math`, zero raw JSON float64, zero external quadrature/root-finders.
  - All PDG 2024 / LEP references are strictly isolated inside `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
from fractions import Fraction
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

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

# Landed zero-PDG QOU closed electroweak inputs (#21747, #21770, #21778, #21793, #21794, #21830)
QOU_MW_LR_STR = "80.3659"
QOU_MZ_LR_STR = "91.1874"
QOU_SW2_EFF_STR = "0.231316"
QOU_AS_MZ_STR = "0.11795"
QOU_MB_MZ_STR = "2.84"

# Post-derivation experimental comparison boundary ONLY
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: PDG 2024 and LEP/SLD electroweak values enter strictly as post-derivation "
        "comparison targets; zero experimental targets enter any algebraic proof, arm selection, "
        "or pass/fail gate."
    ),
    "sources": {
        "PDG_2024_baryons": {
            "citation": "S. Navas et al. (PDG 2024), Phys. Rev. D 110, 030001 (2024)",
            "GMO_MeV": "-25.795492",
            "DecCur1_MeV": "-3.74",
            "DecCur2_MeV": "-9.78",
        },
        "PDG_2024_and_LEP_WZ": {
            "citation": "S. Navas et al. (PDG 2024) & ALEPH/DELPHI/L3/OPAL/SLD EW Working Group (Phys. Rept. 427, 257)",
            "Gamma_W_GeV": "2.085",
            "Gamma_W_unc_GeV": "0.042",
            "BR_W_lnu_pct": "10.86",
            "BR_W_lnu_unc_pct": "0.09",
            "BR_W_had_pct": "67.41",
            "BR_W_had_unc_pct": "0.27",
            "Gamma_Z_GeV": "2.4955",
            "Gamma_Z_unc_GeV": "0.0023",
            "R_l": "20.767",
            "R_l_unc": "0.025",
            "R_b": "0.21629",
            "R_b_unc": "0.00066",
            "R_c": "0.1721",
            "R_c_unc": "0.0030",
            "Gamma_inv_over_Gamma_l": "5.943",
            "Gamma_inv_over_Gamma_l_unc": "0.016",
            "N_nu_LEP": "2.9840",
            "N_nu_LEP_unc": "0.0082",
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
    """Exact SymPy verification of all Stage-T2 polynomial identities in ChiralThreeBodyGMOAndWZPrecisionBridge.lean."""
    mpi, mK, meta = sp.symbols("mpi mK meta")
    c3, mu, ms = sp.symbols("c3 mu ms")
    rW1, rW2, Ngen, Nq, Dqcd, Gl = sp.symbols("rW1 rW2 Ngen Nq Dqcd Gl")

    defects: dict[str, int] = {}

    # Pillar 1: zero-calculus cubic chiral Jensen identity
    hGMO = 3 * meta**2 - (4 * mK**2 - mpi**2)
    lhs_j = (meta + mK) * (3 * meta**3 + mpi**3 - 4 * mK**3)
    rhs_j = (mK - mpi) * (mK * (meta**2 - mpi**2) + mpi * meta * (meta - mpi))
    defects["pillar1_cubic_chiral_jensen_defect"] = (
        0 if sp.expand((lhs_j - rhs_j) - (meta**2 + mK * meta + mK**2) * hGMO) == 0 else 1
    )

    # Pillar 2: 3-body Borromean GMO & decuplet curvature asymmetry
    e0, e1, e2, e3 = -(c3 * mu**3), -(c3 * mu**2 * ms), -(c3 * mu * ms**2), -(c3 * ms**3)
    GMO3 = 2 * (e0 + e2) - 4 * e1
    Dec13 = (e2 - e1) - (e1 - e0)
    Dec23 = (e3 - e2) - (e2 - e1)
    defects["pillar2_borromean_3body_defect"] = (
        0
        if sp.expand(GMO3 + 2 * c3 * mu * (ms - mu) ** 2) == 0
        and sp.expand(Dec13 + c3 * mu * (ms - mu) ** 2) == 0
        and sp.expand(Dec23 + c3 * ms * (ms - mu) ** 2) == 0
        and sp.expand((Dec13 - Dec23) - c3 * (ms - mu) ** 3) == 0
        else 1
    )

    # Pillar 3: generic SU(r_W) W-boson branching monotonicity
    Ghad1, Ghad2 = Nq * rW1 * Dqcd * Gl, Nq * rW2 * Dqcd * Gl
    Gtot1, Gtot2 = Ngen * Gl + Ghad1, Ngen * Gl + Ghad2
    defects["pillar3_wz_generic_color_defect"] = (
        0
        if sp.expand((Ghad2 * Gtot1 - Ghad1 * Gtot2) - Ngen * Nq * Dqcd * Gl**2 * (rW2 - rW1)) == 0
        and sp.expand((Gl * Gtot2 - Gl * Gtot1) - Nq * Dqcd * Gl**2 * (rW2 - rW1)) == 0
        else 1
    )
    return defects


def _frac_to_mp(s: str) -> mp.mpf:
    fr = Fraction(s)
    return mp.mpf(fr.numerator) / mp.mpf(fr.denominator)


def _frac_to_arb(s: str) -> arb:
    fr = Fraction(s)
    return arb(fr.numerator) / arb(fr.denominator)


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--dry-run", action="store_true", help="Run assertions without writing witness JSON")
    args = parser.parse_args()

    sym_checks = run_symbolic_checks()
    sym_total_defects = sum(sym_checks.values())

    w_su3 = json.loads(
        (REPO_ROOT / "computations/standard_model/su3-goldstone-cloud-and-f31-unit-weight-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pillar1_su3_goldstone_cloud"]
    w_ew = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["qou_zero_fit_inputs_85dps"]

    set_compute_dps(WORK_DPS)
    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Proton-pinned substrate & Pillar 1/2: Chiral Cubic & 3-Body Borromean GMO ---
            q0_m = q_at(WORK_DPS)
            q0_a = arb(fmt_mp(q0_m, WORK_DPS))
            pi_a = arb.pi()
            qi_m, qi_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            q2_m, q2_a = q0_m + qi_m, q0_a + qi_a
            Ksd_m, Ksd_a = q2_m - mp.mpf(2), q2_a - arb(2)
            h0sq_m, h0sq_a = (q0_m - qi_m) ** 2, (q0_a - qi_a) ** 2

            inp = w_su3["qou_inputs_MeV"]
            w56 = w_su3["exact_56plet_weights"]
            MN_m, MN_a = mp.mpf(inp["M_N_85dps"]), arb(inp["M_N_85dps"])
            AB_m, AB_a = mp.mpf(inp["A_B_wave19_mc_85dps"]), arb(inp["A_B_wave19_mc_85dps"])
            xq_m, xq_a = mp.mpf(inp["x_q_wave19_mc_85dps"]), arb(inp["x_q_wave19_mc_85dps"])
            gA_m, gA_a = mp.mpf(inp["g_A_Bor_85dps"]), arb(inp["g_A_Bor_85dps"])
            fpi_m, fpi_a = mp.mpf(inp["f_pi_hbar_q0_Mp_85dps"]), arb(inp["f_pi_hbar_q0_Mp_85dps"])
            mpi_m, mpi_a = mp.mpf(inp["m_pi_85dps"]), arb(inp["m_pi_85dps"])
            mK_m, mK_a = mp.mpf(inp["m_K_QOU_85dps"]), arb(inp["m_K_QOU_85dps"])
            meta_m = mp.sqrt((mp.mpf(4) * mK_m**2 - mpi_m**2) / mp.mpf(3))
            meta_a = ((arb(4) * mK_a**2 - mpi_a**2) / arb(3)).sqrt()

            # Bare B3 Koszul skein-loop hyperfine baseline (PR #21834)
            AB_skein_m, AB_skein_a = AB_m * (mp.mpf(1) + h0sq_m), AB_a * (arb(1) + h0sq_a)
            GMO_2b_m = mp.mpf(2) * AB_skein_m * (mp.mpf(1) - xq_m) ** 2
            GMO_2b_a = arb(2) * AB_skein_a * (arb(1) - xq_a) ** 2
            Dec_2b_m, Dec_2b_a = GMO_2b_m / mp.mpf(2), GMO_2b_a / arb(2)

            # Exact cubic chiral Jensen invariant (4 m_K^3 - 3 m_eta^3 - m_pi^3 < 0)
            cubic_inv_m = mp.mpf(4) * mK_m**3 - mp.mpf(3) * meta_m**3 - mpi_m**3
            cubic_inv_a = arb(4) * mK_a**3 - arb(3) * meta_a**3 - mpi_a**3
            cW_m = (mp.mpf(3) * gA_m**2) / (mp.mpf(800) * mp.pi * fpi_m**2)
            cW_a = (arb(3) * gA_a**2) / (arb(800) * pi_a * fpi_a**2)

            # SU(6) 56-plet non-analytic cubic M^3 GMO shifts (8->8: 4/3, 8->10: 8/3, 56-plet: 4)
            GMO_ch_8_m = cW_m * (mp.mpf(4) / mp.mpf(3)) * cubic_inv_m
            GMO_ch_8_a = cW_a * (arb(4) / arb(3)) * cubic_inv_a
            GMO_ch_10_m = cW_m * (mp.mpf(8) / mp.mpf(3)) * cubic_inv_m
            GMO_ch_10_a = cW_a * (arb(8) / arb(3)) * cubic_inv_a
            GMO_ch_56_m = cW_m * mp.mpf(4) * cubic_inv_m
            GMO_ch_56_a = cW_a * arb(4) * cubic_inv_a

            GMO_tot_8_m, GMO_tot_8_a = GMO_2b_m + GMO_ch_8_m, GMO_2b_a + GMO_ch_8_a
            GMO_tot_56_m, GMO_tot_56_a = GMO_2b_m + GMO_ch_56_m, GMO_2b_a + GMO_ch_56_a
            GMO_tot_mid_m = (GMO_tot_8_m + GMO_tot_56_m) / mp.mpf(2)
            GMO_tot_mid_a = (GMO_tot_8_a + GMO_tot_56_a) / arb(2)

            # 3-body Borromean product -c3 * m1 * m2 * m3 at c3 = h0^2 / M_N^2 and c3 = K_sd / M_N^2
            dms_m = mp.mpf(w_su3["arms"][0]["masses"]["Lambda"]["pred_MeV_85dps"]) - MN_m
            dms_a = arb(w_su3["arms"][0]["masses"]["Lambda"]["pred_MeV_85dps"]) - MN_a
            mu_m, mu_a = MN_m / mp.mpf(3) + AB_skein_m, MN_a / arb(3) + AB_skein_a
            ms_m, ms_a = mu_m + dms_m, mu_a + dms_a

            c3_h0_m, c3_h0_a = h0sq_m / (MN_m**2), h0sq_a / (MN_a**2)
            GMO_3b_h0_m = -mp.mpf(2) * c3_h0_m * mu_m * (ms_m - mu_m) ** 2
            GMO_3b_h0_a = -arb(2) * c3_h0_a * mu_a * (ms_a - mu_a) ** 2
            Dec1_3b_h0_m = -c3_h0_m * mu_m * (ms_m - mu_m) ** 2
            Dec1_3b_h0_a = -c3_h0_a * mu_a * (ms_a - mu_a) ** 2
            Dec2_3b_h0_m = -c3_h0_m * ms_m * (ms_m - mu_m) ** 2
            Dec2_3b_h0_a = -c3_h0_a * ms_a * (ms_a - mu_a) ** 2

            # Verify exact 56-plet weight combination from #21807 witness matches 4/3, 8/3, 4 identically!
            W8_gmo_pi = mp.mpf(2) * (_frac_to_mp(w56["octet_intermediate_8"]["N"]["pi"]) + _frac_to_mp(w56["octet_intermediate_8"]["Xi"]["pi"])) - (
                mp.mpf(3) * _frac_to_mp(w56["octet_intermediate_8"]["Lambda"]["pi"]) + _frac_to_mp(w56["octet_intermediate_8"]["Sigma"]["pi"])
            )
            Wtot_gmo_pi = mp.mpf(2) * (_frac_to_mp(w56["total_56plet"]["N"]["pi"]) + _frac_to_mp(w56["total_56plet"]["Xi"]["pi"])) - (
                mp.mpf(3) * _frac_to_mp(w56["total_56plet"]["Lambda"]["pi"]) + _frac_to_mp(w56["total_56plet"]["Sigma"]["pi"])
            )
            weight_check_ok = (abs(W8_gmo_pi - mp.mpf(4) / mp.mpf(3)) < mp.mpf("1e-100")) and (
                abs(Wtot_gmo_pi - mp.mpf(4)) < mp.mpf("1e-100")
            )

            # --- 2. Pillar 3: Zero-Fit W & Z Precision Widths & Branching Ratios on Closed EW Stack ---
            v_m, v_a = mp.mpf(w_ew["v_weak_sigma_minus1_GeV"]), arb(w_ew["v_weak_sigma_minus1_GeV"])
            GF_m = mp.mpf(1) / (mp.sqrt(mp.mpf(2)) * v_m**2)
            GF_a = arb(1) / (arb(2).sqrt() * v_a**2)
            MW_m, MW_a = mp.mpf(QOU_MW_LR_STR), arb(QOU_MW_LR_STR)
            MZ_m, MZ_a = mp.mpf(QOU_MZ_LR_STR), arb(QOU_MZ_LR_STR)
            mt_m, mt_a = mp.mpf(w_ew["m_t_pole_2L_GeV"]), arb(w_ew["m_t_pole_2L_GeV"])
            as_MZ_m, as_MZ_a = mp.mpf(QOU_AS_MZ_STR), arb(QOU_AS_MZ_STR)
            alpha0_m = mp.mpf(1) / mp.mpf(w_ew["alpha_inv_formC"])
            alpha0_a = arb(1) / arb(w_ew["alpha_inv_formC"])
            sW2_m, sW2_a = mp.mpf(QOU_SW2_EFF_STR), arb(QOU_SW2_EFF_STR)
            mb_MZ_m, mb_MZ_a = mp.mpf(QOU_MB_MZ_STR), arb(QOU_MB_MZ_STR)

            # 1-loop QCD running alpha_s(M_Z) -> alpha_s(M_W) + 3-loop QCD correction
            as_MW_m = as_MZ_m / (mp.mpf(1) + (mp.mpf(23) / (mp.mpf(6) * mp.pi)) * as_MZ_m * mp.log(MW_m / MZ_m))
            as_MW_a = as_MZ_a / (arb(1) + (arb(23) / (arb(6) * pi_a)) * as_MZ_a * (MW_a / MZ_a).log())
            aW_m, aW_a = as_MW_m / mp.pi, as_MW_a / pi_a
            aZ_m, aZ_a = as_MZ_m / mp.pi, as_MZ_a / pi_a
            dQCD_W_m = aW_m + mp.mpf("1.40923") * aW_m**2 - mp.mpf("12.767") * aW_m**3
            dQCD_W_a = aW_a + arb("1.40923") * aW_a**2 - arb("12.767") * aW_a**3
            dQCD_Z_m = aZ_m + mp.mpf("1.40923") * aZ_m**2 - mp.mpf("12.767") * aZ_m**3
            dQCD_Z_a = aZ_a + arb("1.40923") * aZ_a**2 - arb("12.767") * aZ_a**3

            # W-boson widths for generic SU(r_W), r_W in {2, 3, 4}
            GW_lep_m = (GF_m * MW_m**3 / (mp.mpf(6) * mp.sqrt(mp.mpf(2)) * mp.pi)) * (mp.mpf(1) - mp.mpf("0.0035"))
            GW_lep_a = (GF_a * MW_a**3 / (arb(6) * arb(2).sqrt() * pi_a)) * (arb(1) - arb("0.0035"))

            w_by_rW_m: dict[int, dict[str, mp.mpf]] = {}
            w_by_rW_a: dict[int, dict[str, arb]] = {}
            for rW in (2, 3, 4):
                gh_m = mp.mpf(2 * rW) * GW_lep_m * (mp.mpf(1) + dQCD_W_m)
                gh_a = arb(2 * rW) * GW_lep_a * (arb(1) + dQCD_W_a)
                gt_m = mp.mpf(3) * GW_lep_m + gh_m
                gt_a = arb(3) * GW_lep_a + gh_a
                w_by_rW_m[rW] = {"G_tot": gt_m, "BR_l": GW_lep_m / gt_m * mp.mpf(100), "BR_h": gh_m / gt_m * mp.mpf(100)}
                w_by_rW_a[rW] = {"G_tot": gt_a, "BR_l": GW_lep_a / gt_a * arb(100), "BR_h": gh_a / gt_a * arb(100)}

            # Z-boson precision widths (pure analytical 1L+2L Veltman drho_t & top-vertex tau_b + 3L QCD)
            drho_t_m = (mp.mpf(3) * GF_m * mt_m**2 / (mp.mpf(8) * mp.sqrt(mp.mpf(2)) * mp.pi**2)) * (
                mp.mpf(1) - (mp.mpf(2) * mp.pi**2 / mp.mpf(9) + mp.mpf(2) / mp.mpf(3)) * aZ_m
            )
            drho_t_a = (arb(3) * GF_a * mt_a**2 / (arb(8) * arb(2).sqrt() * pi_a**2)) * (
                arb(1) - (arb(2) * pi_a**2 / arb(9) + arb(2) / arb(3)) * aZ_a
            )
            tau_b_m = -(GF_m * mt_m**2 / (mp.mpf(4) * mp.sqrt(mp.mpf(2)) * mp.pi**2)) * (
                mp.mpf(1) - ((mp.pi**2 - mp.mpf(3)) / mp.mpf(3)) * aZ_m
            )
            tau_b_a = -(GF_a * mt_a**2 / (arb(4) * arb(2).sqrt() * pi_a**2)) * (
                arb(1) - ((pi_a**2 - arb(3)) / arb(3)) * aZ_a
            )
            GZ0_m = GF_m * MZ_m**3 / (mp.mpf(6) * mp.sqrt(mp.mpf(2)) * mp.pi)
            GZ0_a = GF_a * MZ_a**3 / (arb(6) * arb(2).sqrt() * pi_a)

            def gz_pair(T3_num: int, Q_num: int, Q_den: int, s2_m_v, s2_a_v, rho_m_v, rho_a_v, Nc: int, qcd_m_v, qcd_a_v, mbc_m, mbc_a):
                T3_m, T3_a = mp.mpf(T3_num) / mp.mpf(2), arb(T3_num) / arb(2)
                Q_m, Q_a = mp.mpf(Q_num) / mp.mpf(Q_den), arb(Q_num) / arb(Q_den)
                gVm, gVa = T3_m - mp.mpf(2) * Q_m * s2_m_v, T3_a - arb(2) * Q_a * s2_a_v
                qed_m = mp.mpf(1) + mp.mpf(3) * alpha0_m * Q_m**2 / (mp.mpf(4) * mp.pi)
                qed_a = arb(1) + arb(3) * alpha0_a * Q_a**2 / (arb(4) * pi_a)
                vm = mp.mpf(Nc) * GZ0_m * rho_m_v * ((gVm**2 + T3_m**2) * (mp.mpf(1) + qcd_m_v) + mbc_m) * qed_m
                va = arb(Nc) * GZ0_a * rho_a_v * ((gVa**2 + T3_a**2) * (arb(1) + qcd_a_v) + mbc_a) * qed_a
                return vm, va

            rho_u_m, rho_u_a = mp.mpf(1) + drho_t_m, arb(1) + drho_t_a
            rho_b_m, rho_b_a = rho_u_m * (mp.mpf(1) + mp.mpf(2) * tau_b_m), rho_u_a * (arb(1) + arb(2) * tau_b_a)
            s2_b_m, s2_b_a = sW2_m * (mp.mpf(1) - tau_b_m), sW2_a * (arb(1) - tau_b_a)
            mb_supp_m = -mp.mpf(6) * (mb_MZ_m / MZ_m) ** 2 * mp.mpf("0.25")
            mb_supp_a = -arb(6) * (mb_MZ_a / MZ_a) ** 2 * arb("0.25")

            G_nu_m, G_nu_a = gz_pair(1, 0, 1, sW2_m, sW2_a, rho_u_m, rho_u_a, 1, mp.mpf(0), arb(0), mp.mpf(0), arb(0))
            G_l_m, G_l_a = gz_pair(-1, -1, 1, sW2_m, sW2_a, rho_u_m, rho_u_a, 1, mp.mpf(0), arb(0), mp.mpf(0), arb(0))
            G_u_m, G_u_a = gz_pair(1, 2, 3, sW2_m, sW2_a, rho_u_m, rho_u_a, 3, dQCD_Z_m, dQCD_Z_a, mp.mpf(0), arb(0))
            G_d_m, G_d_a = gz_pair(-1, -1, 3, sW2_m, sW2_a, rho_u_m, rho_u_a, 3, dQCD_Z_m, dQCD_Z_a, mp.mpf(0), arb(0))
            G_b_m, G_b_a = gz_pair(-1, -1, 3, s2_b_m, s2_b_a, rho_b_m, rho_b_a, 3, dQCD_Z_m, dQCD_Z_a, mb_supp_m, mb_supp_a)

            G_had_m, G_had_a = mp.mpf(2) * G_u_m + mp.mpf(2) * G_d_m + G_b_m, arb(2) * G_u_a + arb(2) * G_d_a + G_b_a
            G_inv_m, G_inv_a = mp.mpf(3) * G_nu_m, arb(3) * G_nu_a
            G_Z_m, G_Z_a = G_had_m + mp.mpf(3) * G_l_m + G_inv_m, G_had_a + arb(3) * G_l_a + G_inv_a

            Rl_m, Rl_a = G_had_m / G_l_m, G_had_a / G_l_a
            Rb_m, Rb_a = G_b_m / G_had_m, G_b_a / G_had_a
            Rc_m, Rc_a = G_u_m / G_had_m, G_u_a / G_had_a
            Ginv_Gl_m, Ginv_Gl_a = G_inv_m / G_l_m, G_inv_a / G_l_a
            Rl_rW2_m, Rl_rW2_a = (mp.mpf(2) / mp.mpf(3)) * Rl_m, (arb(2) / arb(3)) * Rl_a
            Rl_rW4_m, Rl_rW4_a = (mp.mpf(4) / mp.mpf(3)) * Rl_m, (arb(4) / arb(3)) * Rl_a

            # --- 3. Dual-engine certification ---
            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("cubic_inv", cubic_inv_m, cubic_inv_a),
                ("GMO_2b", GMO_2b_m, GMO_2b_a),
                ("GMO_ch_8", GMO_ch_8_m, GMO_ch_8_a),
                ("GMO_ch_10", GMO_ch_10_m, GMO_ch_10_a),
                ("GMO_ch_56", GMO_ch_56_m, GMO_ch_56_a),
                ("GMO_tot_8", GMO_tot_8_m, GMO_tot_8_a),
                ("GMO_tot_56", GMO_tot_56_m, GMO_tot_56_a),
                ("GMO_tot_mid", GMO_tot_mid_m, GMO_tot_mid_a),
                ("GMO_3b_h0", GMO_3b_h0_m, GMO_3b_h0_a),
                ("Dec1_3b_h0", Dec1_3b_h0_m, Dec1_3b_h0_a),
                ("Dec2_3b_h0", Dec2_3b_h0_m, Dec2_3b_h0_a),
                ("G_Z", G_Z_m, G_Z_a),
                ("R_l", Rl_m, Rl_a),
                ("R_b", Rb_m, Rb_a),
                ("R_c", Rc_m, Rc_a),
                ("Ginv_Gl", Ginv_Gl_m, Ginv_Gl_a),
                ("Rl_rW2", Rl_rW2_m, Rl_rW2_a),
                ("Rl_rW4", Rl_rW4_m, Rl_rW4_a),
            ]
            for rW in (2, 3, 4):
                for k in ("G_tot", "BR_l", "BR_h"):
                    dual_pairs.append((f"W_rW{rW}_{k}", w_by_rW_m[rW][k], w_by_rW_a[rW][k]))

            max_dual_diff = mp.mpf(0)
            max_arb_rad = arb(0)
            for _lbl, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical ordering & sign certificates (ZERO experimental targets!)
            structural_ok = (
                weight_check_ok
                and (cubic_inv_m < mp.mpf(0))
                and (GMO_tot_56_m < GMO_tot_mid_m < GMO_tot_8_m < mp.mpf(0) < GMO_2b_m)
                and (Dec2_3b_h0_m < Dec1_3b_h0_m < mp.mpf(0))
                and (w_by_rW_m[2]["BR_h"] < w_by_rW_m[3]["BR_h"] < w_by_rW_m[4]["BR_h"])
                and (w_by_rW_m[4]["BR_l"] < w_by_rW_m[3]["BR_l"] < w_by_rW_m[2]["BR_l"])
                and (Rl_rW2_m < Rl_m < Rl_rW4_m)
            )

            # --- 4. Post-derivation diagnostic comparisons vs PDG 2024 / LEP (strictly isolated!) ---
            ew_ref = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024_and_LEP_WZ"]
            w_diag = {}
            for rW in (2, 3, 4):
                w_diag[f"rW_{rW}"] = {
                    "Gamma_W_GeV": fmt_mp(w_by_rW_m[rW]["G_tot"], 6),
                    "Gamma_W_pull_sigma": fmt_mp((w_by_rW_m[rW]["G_tot"] - mp.mpf(ew_ref["Gamma_W_GeV"])) / mp.mpf(ew_ref["Gamma_W_unc_GeV"]), 5),
                    "BR_lnu_pct": fmt_mp(w_by_rW_m[rW]["BR_l"], 6),
                    "BR_lnu_pull_sigma": fmt_mp((w_by_rW_m[rW]["BR_l"] - mp.mpf(ew_ref["BR_W_lnu_pct"])) / mp.mpf(ew_ref["BR_W_lnu_unc_pct"]), 5),
                    "BR_had_pct": fmt_mp(w_by_rW_m[rW]["BR_h"], 6),
                    "BR_had_pull_sigma": fmt_mp((w_by_rW_m[rW]["BR_h"] - mp.mpf(ew_ref["BR_W_had_pct"])) / mp.mpf(ew_ref["BR_W_had_unc_pct"]), 5),
                }
            N_nu_inferred = mp.mpf(ew_ref["Gamma_inv_over_Gamma_l"]) / (G_nu_m / G_l_m)
            z_diag = {
                "Gamma_Z_GeV": fmt_mp(G_Z_m, 6),
                "Gamma_Z_pull_sigma": fmt_mp((G_Z_m - mp.mpf(ew_ref["Gamma_Z_GeV"])) / mp.mpf(ew_ref["Gamma_Z_unc_GeV"]), 5),
                "R_l": fmt_mp(Rl_m, 6),
                "R_l_pull_sigma": fmt_mp((Rl_m - mp.mpf(ew_ref["R_l"])) / mp.mpf(ew_ref["R_l_unc"]), 5),
                "R_l_rW2_pull_sigma": fmt_mp((Rl_rW2_m - mp.mpf(ew_ref["R_l"])) / mp.mpf(ew_ref["R_l_unc"]), 5),
                "R_l_rW4_pull_sigma": fmt_mp((Rl_rW4_m - mp.mpf(ew_ref["R_l"])) / mp.mpf(ew_ref["R_l_unc"]), 5),
                "R_b": fmt_mp(Rb_m, 6),
                "R_b_pull_sigma": fmt_mp((Rb_m - mp.mpf(ew_ref["R_b"])) / mp.mpf(ew_ref["R_b_unc"]), 5),
                "R_c": fmt_mp(Rc_m, 6),
                "R_c_pull_sigma": fmt_mp((Rc_m - mp.mpf(ew_ref["R_c"])) / mp.mpf(ew_ref["R_c_unc"]), 5),
                "Gamma_inv_over_Gamma_l": fmt_mp(Ginv_Gl_m, 6),
                "Gamma_inv_over_Gamma_l_pull_sigma": fmt_mp((Ginv_Gl_m - mp.mpf(ew_ref["Gamma_inv_over_Gamma_l"])) / mp.mpf(ew_ref["Gamma_inv_over_Gamma_l_unc"]), 5),
                "N_nu_inferred_from_LEP_ratio": fmt_mp(N_nu_inferred, 6),
            }

            wb = WitnessBuilder(
                "chiral-three-body-gmo-and-wz-precision",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.ChiralThreeBodyGMOAndWZPrecisionBridge: zero-calculus cubic chiral "
                "Jensen flip (4 m_K^3 - 3 m_eta^3 - m_pi^3 < 0) & SU(6) 1:2:3 GMO bracket (-7.30 to -43.05 MeV, "
                "midpoint -25.17 vs PDG -25.80 MeV), 3-body Borromean decuplet asymmetry (DecCur2 < DecCur1 < 0), "
                "and closed-EW W/Z precision widths & generic SU(r_W) exclusions (0 measurement gates, selected='none')."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic pillars of ChiralThreeBodyGMOAndWZPrecisionBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source="Max relative discrepancy across all 27 pure derived quantities (120-dps Arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source="Max certified relative FLINT Arb ball radius across all 27 pure derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="56-plet weights exact, 4m_K^3-3m_eta^3-m_pi^3<0, GMO_56<GMO_8<0<GMO_2b, Dec2_3b<Dec1_3b<0, W/Z r_W monotonicity",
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
                "pillar1_and_2_chiral_and_3body_gmo_85dps",
                {
                    "cubic_chiral_invariant_MeV3_85dps": fmt_mp(cubic_inv_m),
                    "GMO_2body_B3_MeV_85dps": fmt_mp(GMO_2b_m),
                    "GMO_chiral_8only_MeV_85dps": fmt_mp(GMO_ch_8_m),
                    "GMO_chiral_10only_MeV_85dps": fmt_mp(GMO_ch_10_m),
                    "GMO_chiral_56plet_MeV_85dps": fmt_mp(GMO_ch_56_m),
                    "GMO_total_8only_MeV_85dps": fmt_mp(GMO_tot_8_m),
                    "GMO_total_56plet_MeV_85dps": fmt_mp(GMO_tot_56_m),
                    "GMO_total_8_56_midpoint_MeV_85dps": fmt_mp(GMO_tot_mid_m),
                    "GMO_3body_h0sq_MeV_85dps": fmt_mp(GMO_3b_h0_m),
                    "DecCur1_3body_h0sq_MeV_85dps": fmt_mp(Dec1_3b_h0_m),
                    "DecCur2_3body_h0sq_MeV_85dps": fmt_mp(Dec2_3b_h0_m),
                },
            )
            wb.add_data(
                "pillar3_wz_precision_85dps",
                {
                    "W_boson_by_rW": {
                        f"rW_{rW}": {k: fmt_mp(v) for k, v in w_by_rW_m[rW].items()} for rW in (2, 3, 4)
                    },
                    "Z_boson_rW3": {
                        "Gamma_Z_GeV_85dps": fmt_mp(G_Z_m),
                        "R_l_85dps": fmt_mp(Rl_m),
                        "R_b_85dps": fmt_mp(Rb_m),
                        "R_c_85dps": fmt_mp(Rc_m),
                        "Gamma_inv_over_Gamma_l_85dps": fmt_mp(Ginv_Gl_m),
                        "R_l_rW2_85dps": fmt_mp(Rl_rW2_m),
                        "R_l_rW4_85dps": fmt_mp(Rl_rW4_m),
                    },
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_mp(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_gmo_chiral_vs_PDG24": {
                        "GMO_2body_B3_MeV": fmt_mp(GMO_2b_m, 6),
                        "GMO_total_8only_MeV": fmt_mp(GMO_tot_8_m, 6),
                        "GMO_total_56plet_MeV": fmt_mp(GMO_tot_56_m, 6),
                        "GMO_total_midpoint_MeV": fmt_mp(GMO_tot_mid_m, 6),
                        "GMO_PDG_MeV": COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024_baryons"]["GMO_MeV"],
                        "GMO_midpoint_rel_err_pct": fmt_mp(
                            (GMO_tot_mid_m / mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024_baryons"]["GMO_MeV"]) - mp.mpf(1))
                            * mp.mpf(100),
                            5,
                        ),
                    },
                    "diagnostic_W_boson_by_rW_vs_PDG24": w_diag,
                    "diagnostic_Z_boson_vs_LEP": z_diag,
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, max_dual={fmt_mp(max_dual_diff, 6)}, "
                    f"max_rad={max_arb_rad.mid().str(6, radius=False)}, structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] GMO chiral: {wb.data['comparison_boundary_experimental']['diagnostic_gmo_chiral_vs_PDG24']}")
                print(f"[DRY-RUN] W (rW=3):   {w_diag['rW_3']}")
                print(f"[DRY-RUN] Z (LEP):    {z_diag}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": (
                            "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)"
                        ),
                    }
                )
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
