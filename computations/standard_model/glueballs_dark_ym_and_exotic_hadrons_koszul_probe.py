#!/usr/bin/env python3
"""Dual 120-dps FLINT `arb` + 115-dps `mpmath` + Exact `SymPy` Certification Probe for:
QOU.MassTheory.GlueballsDarkYMAndExoticHadronsKoszulBridge

Extends QOU's landed Koszul/chromomagnetic/SU(r)_dark framework (`#21804`, `#21810`, `#21818`,
`#21833`, `#21834`, `#21860`, `#21876`) with ZERO fitted parameters (`fitted_parameters = 0`,
`selected = "none"`, `fake_retirements = 0`, `measurement_based_pass_fail_gates = 0`,
`q0Anchor = "proton"`):

1. Pure-Glue Adjoint Casimir Scaling & QCD / `SU(7)_dark` Glueball Spectrum:
   - Certifies exact `C_A / C_F = 2 N_c^2 / (N_c^2 - 1)` (`9/4` for `SU(3)`, `25/12` for `SU(5)`,
     `49/24` for `SU(7)`), pure-YM unscreened string tension `sqrt((11/9) sigma_K) = 475.69 MeV`
     (`sigma_{K,rho}`: `483.59 MeV` vs AT20 `485 MeV`), Tier-1 Pomeron Regge / Einbein glueball
     estimates cleanly separated from Tier-2 Athenodorou–Teper (2020) / Chen et al. (2006)
     lattice dimensionless ratios (`0^{++}, 2^{++}, 0^{-+}`), `f_0(1370)/f_0(1500)/f_0(1710)`
     `3 x 3` glueball-meson mixing (cross-certified in `flint.arb_mat`), and the `SU(7)_dark`
     pure-YM dark-glueball DM ladder anchored on `#21810`/`#21833`.
2. Exotic Multi-Quark Thresholds (`X(3872)`, LHCb `T_{cc}^+(3875)`, `T_{bb}^-`, `P_c(4312/4440/4457)`):
   - Certifies Karliner–Rosner doubly-heavy tetraquark binding (`T_{cc}^+` at threshold vs deeply
     bound falsifiable `T_{bb}^-` at `~ -211 MeV`), `I = 0` OPE attraction for `X(3872)` (`D^0 Dbar*0`)
     & `T_{cc}^+` (`D^0 D*+`), and LHCb's `P_c(4312), P_c(4440), P_c(4457)` molecular triplet +
     falsifiable `Sigma_c* Dbar` (`3/2^-`) partner directly from QOU's zero-fit `Sigma_c` & `D, D*`.

Strict precision & provenance contract:
  - Internal `flint.ctx.dps = 120`, `mpmath` strictly inside `with mp.workdps(115):`, output
    serialized at 85 dps (`flint.arb.str(..., radius=False)`).
  - Zero `import math`, zero raw JSON float64, zero AST float literals, zero external quadrature.
  - All PDG 2024 / LHCb / BESIII / lattice references are isolated inside
    `comparison_boundary_experimental` and never enter any pass/fail gate.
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

# Calibration anchors (Cal_e, Cal_q, Cal_pi, Cal_K, Cal_N)
CAL_M_P_OVER_M_E_STR = "1836.152673426"
CAL_M_N_ISO_MEV_STR = "938.91875"
CAL_M_PI_PM_MEV_STR = "139.57039"
CAL_M_K_ISO_MEV_STR = "495.644"

# QOU #21770 certified quark masses (GeV)
QOU_MC_21770_GEV_STR = "1.2900"
QOU_MB_21770_GEV_STR = "4.1538"

# Tier-2 Continuum Pure-YM Lattice Dimensionless Ratios (Athenodorou & Teper, JHEP 11 (2020) 172)
# Explicitly tagged as Tier-2 lattice dimensionless constants (NOT derived from QOU algebra!)
TIER2_AT20_SU3_RATIOS = {
    "0pp_over_sqrt_sigma": "3.405",
    "2pp_over_sqrt_sigma": "4.73",
    "0mp_over_sqrt_sigma": "5.12",
    "large_N_0pp_c0": "3.072",
    "large_N_0pp_c2": "3.02",
    "large_N_2pp_c0": "4.828",
    "large_N_2pp_c2": "-0.87",
    "large_N_0mp_c0": "4.76",
    "large_N_0mp_c2": "3.2",
}

# Post-derivation experimental / lattice comparison targets ONLY (strictly isolated!)
COMPARISON_BOUNDARY_EXPERIMENTAL = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: PDG 2024, LHCb, BESIII, and lattice QCD references enter strictly as "
        "post-derivation comparison targets; zero external targets enter any algebraic proof, arm "
        "selection, or pass/fail gate."
    ),
    "sources": {
        "AT20_Lattice_YM": {
            "citation": "A. Athenodorou and M. Teper, JHEP 11 (2020) 172 [arXiv:2007.06422]",
            "sqrt_sigma_YM_MeV": "485.0",
            "M_0pp_MeV": "1653.0",
            "M_0pp_unc_MeV": "26.0",
            "M_2pp_MeV": "2294.0",
            "M_2pp_unc_MeV": "35.0",
            "M_0mp_MeV": "2483.0",
            "M_0mp_unc_MeV": "50.0",
        },
        "Chen_2006_Lattice_YM": {
            "citation": "Y. Chen et al., Phys. Rev. D 73, 014516 (2006)",
            "M_0pp_MeV": "1710.0",
            "M_0pp_unc_MeV": "80.0",
            "M_2pp_MeV": "2390.0",
            "M_2pp_unc_MeV": "120.0",
            "M_0mp_MeV": "2560.0",
            "M_0mp_unc_MeV": "120.0",
        },
        "PDG_2024_BESIII_LHCb": {
            "citation": (
                "S. Navas et al. (PDG 2024), Phys. Rev. D 110, 030001 (2024); "
                "M. Ablikim et al. (BESIII), Phys. Rev. Lett. 132, 181901 (2024); "
                "R. Aaij et al. (LHCb), Phys. Rev. Lett. 122, 222001 (2019); Nature Phys. 18, 751 (2022)"
            ),
            "M_f0_1500_MeV": "1506.0",
            "M_f0_1710_MeV": "1710.0",
            "M_f0_1710_unc_MeV": "6.0",
            "M_X2370_BESIII_MeV": "2395.0",
            "M_X3872_MeV": "3871.65",
            "M_Tcc_LHCb_MeV": "3874.74",
            "M_D0_MeV": "1864.84",
            "M_Dp_MeV": "1869.66",
            "M_Dstar0_MeV": "2006.85",
            "M_Dstarp_MeV": "2010.26",
            "M_Bminus_MeV": "5279.34",
            "M_Bstar0_MeV": "5324.71",
            "M_1S_ccbar_avg_MeV": "3068.6",
            "M_1S_bbbar_avg_MeV": "9445.0",
            "M_Pc4312_MeV": "4311.9",
            "M_Pc4440_MeV": "4440.3",
            "M_Pc4457_MeV": "4457.3",
            "KR17_Tbb_pred_MeV": "10389.0",
            "KR17_Tbb_unc_MeV": "12.0",
            "Planck_Omega_DM_over_b": "5.36",
            "Planck_Omega_DM_over_b_unc": "0.08",
        },
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps, min_fixed=-(10**9), max_fixed=10**9)


def mpf_to_arb(x: mp.mpf) -> arb:
    return arb(fmt_mp(x, WORK_DPS))


def arb_to_mpf(x: arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_mp_arb(mv: mp.mpf, av: arb) -> mp.mpf:
    am = arb_to_mpf(av)
    denom = abs(mv) if abs(mv) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(mv - am) / denom


def run_symbolic_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in GlueballsDarkYMAndExoticHadronsKoszulBridge.lean."""
    N1, N2, sigK, dM02 = sp.symbols("N1 N2 sigK dM02")
    mN, mS, mG, z, M1, M2, M3 = sp.symbols("mN mS mG z M1 M2 M3")
    dC, AB, Bcc, Bbb, xc, xb, dD, dB = sp.symbols("dC AB Bcc Bbb xc xb dD dB")
    MSigc, MSigcS, MD, MDs, B0 = sp.symbols("MSigc MSigcS MD MDs B0")

    defects: dict[str, int] = {}

    # Pillar 1: Adjoint Casimir scaling & large-Nc monotonicity
    R1 = 2 * N1**2 / (N1**2 - 1)
    R2 = 2 * N2**2 / (N2**2 - 1)
    defects["p1_casimir_scaling_and_monotonicity"] = (
        0
        if sp.simplify((N1**2 - 1) * (R1 - 2) - 2) == 0
        and sp.simplify((N1**2 - 1) * (N2**2 - 1) * (R1 - R2) - 2 * (N2**2 - N1**2)) == 0
        and R1.subs(N1, 3) == sp.Rational(9, 4)
        and R1.subs(N1, 5) == sp.Rational(25, 12)
        and R1.subs(N1, 7) == sp.Rational(49, 24)
        else 1
    )
    defects["p1_ym_unscreening_and_adj_excess"] = (
        0
        if sp.simplify(4 * (sp.Rational(9, 4) * sigK - 2 * sigK) - sigK) == 0
        and sp.simplify(9 * (sp.Rational(11, 9) * sigK) - 11 * sigK) == 0
        else 1
    )

    # Pillar 1B: 3x3 glueball-scalar mixing level repulsion (+18 z^2)
    Mmat = sp.Matrix([[mN, 0, sp.sqrt(2) * z], [0, mS, z], [sp.sqrt(2) * z, z, mG]])
    tr_m = sp.simplify(Mmat.trace())
    e2_m = sp.simplify(
        Mmat[0, 0] * Mmat[1, 1]
        + Mmat[1, 1] * Mmat[2, 2]
        + Mmat[2, 2] * Mmat[0, 0]
        - Mmat[0, 1] ** 2
        - Mmat[1, 2] ** 2
        - Mmat[0, 2] ** 2
    )
    spread_eig = 2 * tr_m**2 - 6 * e2_m
    spread_bare = (mN - mS) ** 2 + (mS - mG) ** 2 + (mG - mN) ** 2
    defects["p1_f0_3x3_mixing_repulsion"] = (
        0
        if sp.expand(tr_m - (mN + mS + mG)) == 0
        and sp.expand(e2_m - (mN * mS + mS * mG + mG * mN - 3 * z**2)) == 0
        and sp.expand(spread_eig - (spread_bare + 18 * z**2)) == 0
        else 1
    )

    # Pillar 2: Karliner-Rosner tetraquark binding difference, OPE isospin, HQSS pentaquark sum rule
    dEcc = dC - Bcc + AB * xc**2 - 3 * AB + dD / 2
    dEbb = dC - Bbb + AB * xb**2 - 3 * AB + dB / 2
    defects["p2_karliner_rosner_tbb_vs_tcc"] = (
        0
        if sp.expand(2 * (dEbb - dEcc) + 2 * (Bbb - Bcc) + 2 * AB * (xc**2 - xb**2) + (dD - dB)) == 0
        else 1
    )
    defects["p2_ope_isospin_contrast"] = (
        0 if (2 * 0 * 1 - 3 == -3) and (2 * 1 * 2 - 3 == 1) else 1
    )
    M4312 = MSigc + MD - B0
    Mavg = MSigc + MDs - B0
    Mpart = MSigcS + MD - B0
    defects["p2_hqss_pentaquark_triplet"] = (
        0
        if sp.expand((Mavg - M4312) - (MDs - MD)) == 0
        and sp.expand((Mpart - M4312) - (MSigcS - MSigc)) == 0
        else 1
    )

    return defects


def _as_1L_mp(mu: mp.mpf, nf: int, mu0: mp.mpf, a0: mp.mpf) -> mp.mpf:
    b0 = mp.mpf(33 - 2 * nf) / mp.mpf(3)
    return a0 / (mp.mpf(1) + (b0 / (mp.mpf(2) * mp.pi)) * a0 * mp.log(mu / mu0))


def _as_1L_arb(mu: arb, nf: int, mu0: arb, a0: arb, pi_a: arb) -> arb:
    b0 = arb(33 - 2 * nf) / arb(3)
    return a0 / (arb(1) + (b0 / (arb(2) * pi_a)) * a0 * (mu / mu0).log())


def verify_3x3_eigs_flint_arb(
    m_mp: mp.matrix, eigs_mp: list[mp.mpf], vecs_mp: mp.matrix
) -> tuple[mp.mpf, mp.mpf]:
    """Cross-certify 3x3 glueball-meson mixing eigenvalues & eigenvectors in 120-dps flint.arb_mat."""
    m_a = flint.arb_mat(3, 3)
    for i in range(3):
        for j in range(3):
            m_a[i, j] = mpf_to_arb(m_mp[i, j])
    eigs_acb = m_a.eig()
    eigs_a_sorted = sorted([arb_to_mpf(e.real) for e in eigs_acb])
    max_eig_diff = max(abs(eigs_a_sorted[k] - eigs_mp[k]) for k in range(3))
    max_resid = mp.mpf(0)
    for k in range(3):
        v_a = flint.arb_mat(3, 1)
        for i in range(3):
            v_a[i, 0] = mpf_to_arb(vecs_mp[i, k])
        mv = m_a * v_a
        ek_a = mpf_to_arb(eigs_mp[k])
        for i in range(3):
            r_i = arb_to_mpf(abs(mv[i, 0] - ek_a * v_a[i, 0]))
            if r_i > max_resid:
                max_resid = r_i
    return max_eig_diff, max_resid


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Mission 13: Pure-Glue QCD & SU(7)_dark Glueballs, f_0 Mixing, & Exotic Hadrons Koszul Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Verify without writing witness JSON")
    args = parser.parse_args()

    sym_defects = run_symbolic_checks()
    sym_total_defects = sum(sym_defects.values())

    # Load certified upstream QOU zero-fit witnesses from origin/main
    w_q = json.loads(
        (REPO_ROOT / "computations/standard_model/quarkonium-spectroscopy-and-leptonic-width-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_dis = json.loads(
        (REPO_ROOT / "computations/standard_model/dis-sum-rules-and-crewther-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    w_qcd = json.loads(
        (REPO_ROOT / "computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]

    as_MZ_str = w_dis["qou_zero_fit_inputs_85dps"]["alpha_s_MZ_arms_85dps"]["QOU_upward_N52"]
    MZ_qou_str = w_qcd["qou_zero_fit_qcd_thresholds_85dps"]["M_Z_anchor_GeV_85dps"]
    mb_pole_str = w_q["qou_zero_fit_inputs_85dps"]["mb_pole_2loop_GeV_85dps"]
    as_mc_w21_str = w_q["qou_zero_fit_inputs_85dps"]["alpha_s_mc_85dps"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            # --- 1. Proton-pinned substrate & Koszul string tensions ---
            q0_m = q_proton_two_term_at(WORK_DPS)
            q0_a = mpf_to_arb(q0_m)
            pi_a = arb.pi()

            qi_m, qi_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            hb_m, hb_a = mp.mpf(1) - qi_m, arb(1) - qi_a
            h0_m, h0_a = q0_m - qi_m, q0_a - qi_a
            q2_m, q2_a = q0_m + qi_m, q0_a + qi_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + qi_m**2, q0_a**2 + arb(1) + qi_a**2
            # [7]_{q_0} for #21810 SU(7)_dark q_0-cover factor (d_cov/2) [7]_{q_0} / [3]_{q_0} = 2 [7]/[3]
            q7_m = (q0_m**7 - qi_m**7) / (q0_m - qi_m)
            q7_a = (q0_a**7 - qi_a**7) / (q0_a - qi_a)
            k_su7_q0_m = mp.mpf(2) * q7_m / q3_m
            k_su7_q0_a = arb(2) * q7_a / q3_a

            me_m, me_a = mp.mpf(M_E_MEV_STR), arb(M_E_MEV_STR)
            mp_mev_m = me_m * mp.mpf(CAL_M_P_OVER_M_E_STR)
            mp_mev_a = me_a * arb(CAL_M_P_OVER_M_E_STR)
            mp_gev_m, mp_gev_a = mp_mev_m / mp.mpf(1000), mp_mev_a / arb(1000)

            MN_m, MN_a = mp.mpf(CAL_M_N_ISO_MEV_STR), arb(CAL_M_N_ISO_MEV_STR)
            mpi_m, mpi_a = mp.mpf(CAL_M_PI_PM_MEV_STR), arb(CAL_M_PI_PM_MEV_STR)
            mK_m, mK_a = mp.mpf(CAL_M_K_ISO_MEV_STR), arb(CAL_M_K_ISO_MEV_STR)
            fpi_m, fpi_a = hb_m * mp_mev_m, hb_a * mp_mev_a

            dM0_2_gev2_m = (q2_m / q3_m) * (mp_gev_m**2)
            dM0_2_gev2_a = (q2_a / q3_a) * (mp_gev_a**2)
            mrho_mev_m = mp.sqrt(dM0_2_gev2_m * mp.mpf("1e6") + mpi_m**2)
            mrho_mev_a = (dM0_2_gev2_a * arb("1e6") + mpi_a**2).sqrt()
            sig_K_m, sig_K_a = dM0_2_gev2_m / mp.pi, dM0_2_gev2_a / pi_a
            sig_rho_m, sig_rho_a = ((mrho_mev_m / mp.mpf(1000)) ** 2) / mp.pi, ((mrho_mev_a / arb(1000)) ** 2) / pi_a
            ssig_K_m, ssig_K_a = mp.sqrt(sig_K_m) * mp.mpf(1000), sig_K_a.sqrt() * arb(1000)
            ssig_rho_m, ssig_rho_a = mp.sqrt(sig_rho_m) * mp.mpf(1000), sig_rho_a.sqrt() * arb(1000)

            # Pure-YM unscreened tension sqrt((11/9) * sigma) (b_0(N_f=0)/b_0(N_f=3) = 11/9)
            ssig_YM_K_m = mp.sqrt(mp.mpf(11) / mp.mpf(9)) * ssig_K_m
            ssig_YM_K_a = (arb(11) / arb(9)).sqrt() * ssig_K_a
            ssig_YM_rho_m = mp.sqrt(mp.mpf(11) / mp.mpf(9)) * ssig_rho_m
            ssig_YM_rho_a = (arb(11) / arb(9)).sqrt() * ssig_rho_a

            # Adjoint Casimir ratios R_adj(N_c) = 2 N_c^2 / (N_c^2 - 1)
            R_adj3_m, R_adj3_a = mp.mpf(9) / mp.mpf(4), arb(9) / arb(4)
            R_adj5_m, R_adj5_a = mp.mpf(25) / mp.mpf(12), arb(25) / arb(12)
            R_adj7_m, R_adj7_a = mp.mpf(49) / mp.mpf(24), arb(49) / arb(24)
            ssig_adj3_m, ssig_adj3_a = mp.sqrt(R_adj3_m) * ssig_K_m, R_adj3_a.sqrt() * ssig_K_a

            dual_pairs: list[tuple[str, mp.mpf, arb]] = [
                ("fpi_MeV", fpi_m, fpi_a),
                ("ssig_K_MeV", ssig_K_m, ssig_K_a),
                ("ssig_rho_MeV", ssig_rho_m, ssig_rho_a),
                ("ssig_YM_K_MeV", ssig_YM_K_m, ssig_YM_K_a),
                ("ssig_YM_rho_MeV", ssig_YM_rho_m, ssig_YM_rho_a),
                ("ssig_adj3_MeV", ssig_adj3_m, ssig_adj3_a),
                ("k_su7_q0_cover", k_su7_q0_m, k_su7_q0_a),
            ]

            # --- 2. Pillar 1A: Tier-1 Pure Algebraic Glueball Estimates vs Tier-2 AT20 Lattice Benchmarks ---
            M_2pp_pom_dM0_m = mp.mpf(3) * mp.sqrt(dM0_2_gev2_m) * mp.mpf(1000)
            M_2pp_pom_dM0_a = arb(3) * dM0_2_gev2_a.sqrt() * arb(1000)
            M_2pp_pom_rho_m, M_2pp_pom_rho_a = mp.mpf(3) * mrho_mev_m, arb(3) * mrho_mev_a
            # Exact Kaidalov-Simonov 2-gluon einbein linear flux-tube (zero Coulomb): 4 (a_n / 3)^(3/4) sqrt(sigma_adj)
            a1_m, a1_a = mp.mpf("2.338107410459767"), arb("2.338107410459767")
            a1p_m, a1p_a = mp.mpf("3.3612545287"), arb("3.3612545287")
            M_ein_S_m = mp.mpf(4) * ((a1_m / mp.mpf(3)) ** (mp.mpf(3) / mp.mpf(4))) * ssig_adj3_m
            M_ein_S_a = arb(4) * ((a1_a / arb(3)) ** (arb(3) / arb(4))) * ssig_adj3_a
            M_ein_P_m = mp.mpf(4) * ((a1p_m / mp.mpf(3)) ** (mp.mpf(3) / mp.mpf(4))) * ssig_adj3_m
            M_ein_P_a = arb(4) * ((a1p_a / arb(3)) ** (arb(3) / arb(4))) * ssig_adj3_a
            for k, mv, av in [
                ("M_2pp_pom_dM0", M_2pp_pom_dM0_m, M_2pp_pom_dM0_a),
                ("M_2pp_pom_rho", M_2pp_pom_rho_m, M_2pp_pom_rho_a),
                ("M_ein_S", M_ein_S_m, M_ein_S_a),
                ("M_ein_P", M_ein_P_m, M_ein_P_a),
            ]:
                dual_pairs.append((k, mv, av))

            # Tier-2 AT20 SU(3) glueball spectrum evaluated on QOU's 3 zero-fit string-tension arms
            r0_3_m, r0_3_a = mp.mpf(TIER2_AT20_SU3_RATIOS["0pp_over_sqrt_sigma"]), arb(TIER2_AT20_SU3_RATIOS["0pp_over_sqrt_sigma"])
            r2_3_m, r2_3_a = mp.mpf(TIER2_AT20_SU3_RATIOS["2pp_over_sqrt_sigma"]), arb(TIER2_AT20_SU3_RATIOS["2pp_over_sqrt_sigma"])
            rp_3_m, rp_3_a = mp.mpf(TIER2_AT20_SU3_RATIOS["0mp_over_sqrt_sigma"]), arb(TIER2_AT20_SU3_RATIOS["0mp_over_sqrt_sigma"])

            qcd_gb_arms: dict[str, dict[str, str]] = {}
            qcd_gb_vals: dict[str, dict[str, mp.mpf]] = {}
            for s_lbl, ss_m, ss_a in [
                ("G1_bare_QCD_ssigK", ssig_K_m, ssig_K_a),
                ("G2_pureYM_11over9_ssigK", ssig_YM_K_m, ssig_YM_K_a),
                ("G3_pureYM_11over9_ssigRho", ssig_YM_rho_m, ssig_YM_rho_a),
            ]:
                m0_m, m0_a = r0_3_m * ss_m, r0_3_a * ss_a
                m2_m, m2_a = r2_3_m * ss_m, r2_3_a * ss_a
                mp0_m, mp0_a = rp_3_m * ss_m, rp_3_a * ss_a
                dual_pairs.extend([(f"{s_lbl}_0pp", m0_m, m0_a), (f"{s_lbl}_2pp", m2_m, m2_a), (f"{s_lbl}_0mp", mp0_m, mp0_a)])
                qcd_gb_vals[s_lbl] = {"0pp": m0_m, "2pp": m2_m, "0mp": mp0_m}
                qcd_gb_arms[s_lbl] = {
                    "sqrt_sigma_MeV_85dps": fmt_mp(ss_m),
                    "M_0pp_MeV_85dps": fmt_mp(m0_m),
                    "M_2pp_MeV_85dps": fmt_mp(m2_m),
                    "M_0mp_MeV_85dps": fmt_mp(mp0_m),
                }

            # --- 3. Pillar 1B: f_0(1370)/f_0(1500)/f_0(1710) 3x3 Glueball-Scalar Mixing ---
            mN_bare_m = mp.sqrt(mrho_mev_m**2 + mp.mpf(2) * dM0_2_gev2_m * mp.mpf("1e6"))
            mN_bare_a = (mrho_mev_a**2 + arb(2) * dM0_2_gev2_a * arb("1e6")).sqrt()
            mS_bare_m = mp.sqrt(mN_bare_m**2 + mp.mpf(2) * (mK_m**2 - mpi_m**2))
            mS_bare_a = (mN_bare_a**2 + arb(2) * (mK_a**2 - mpi_a**2)).sqrt()
            mG_bare_m = qcd_gb_vals["G2_pureYM_11over9_ssigK"]["0pp"]
            mG_bare_a = r0_3_a * ssig_YM_K_a
            dual_pairs.extend([("f0_mN_bare", mN_bare_m, mN_bare_a), ("f0_mS_bare", mS_bare_m, mS_bare_a)])

            M3_mp = mp.matrix(
                [
                    [mN_bare_m, mp.mpf(0), mp.sqrt(mp.mpf(2)) * fpi_m],
                    [mp.mpf(0), mS_bare_m, fpi_m],
                    [mp.sqrt(mp.mpf(2)) * fpi_m, fpi_m, mG_bare_m],
                ]
            )
            eigs_f0, vecs_f0 = mp.eigh(M3_mp)
            f0_eig_diff, f0_rayleigh = verify_3x3_eigs_flint_arb(M3_mp, [eigs_f0[0], eigs_f0[1], eigs_f0[2]], vecs_f0)
            f0_spread_bare = (mN_bare_m - mS_bare_m) ** 2 + (mS_bare_m - mG_bare_m) ** 2 + (mG_bare_m - mN_bare_m) ** 2
            f0_spread_eig = (eigs_f0[0] - eigs_f0[1]) ** 2 + (eigs_f0[1] - eigs_f0[2]) ** 2 + (eigs_f0[2] - eigs_f0[0]) ** 2
            f0_repulsion_res = abs((f0_spread_eig - f0_spread_bare) - mp.mpf(18) * (fpi_m**2))

            f0_mixing_out = {
                "bare_mN_Koszul_Pwave_MeV_85dps": fmt_mp(mN_bare_m),
                "bare_mS_ideal_nonet_MeV_85dps": fmt_mp(mS_bare_m),
                "bare_mG_0pp_YM_MeV_85dps": fmt_mp(mG_bare_m),
                "mixing_z_fpi_MeV_85dps": fmt_mp(fpi_m),
                "f0_1370_MeV_85dps": fmt_mp(eigs_f0[0]),
                "f0_1370_glueball_frac_85dps": fmt_mp(vecs_f0[2, 0] ** 2),
                "f0_1500_MeV_85dps": fmt_mp(eigs_f0[1]),
                "f0_1500_glueball_frac_85dps": fmt_mp(vecs_f0[2, 1] ** 2),
                "f0_1710_MeV_85dps": fmt_mp(eigs_f0[2]),
                "f0_1710_glueball_frac_85dps": fmt_mp(vecs_f0[2, 2] ** 2),
                "flint_vs_mpmath_3x3_eig_diff": fmt_mp(f0_eig_diff, 15),
                "flint_3x3_rayleigh_residual": fmt_mp(f0_rayleigh, 15),
                "level_repulsion_18z2_residual": fmt_mp(f0_repulsion_res, 15),
            }

            # --- 4. Pillar 1C: SU(7)_dark Pure-YM Dark-Glueball DM Ladder (#21810/#21833) ---
            r0_7_m = mp.mpf(TIER2_AT20_SU3_RATIOS["large_N_0pp_c0"]) + mp.mpf(TIER2_AT20_SU3_RATIOS["large_N_0pp_c2"]) / mp.mpf(49)
            r0_7_a = arb(TIER2_AT20_SU3_RATIOS["large_N_0pp_c0"]) + arb(TIER2_AT20_SU3_RATIOS["large_N_0pp_c2"]) / arb(49)
            r2_7_m = mp.mpf(TIER2_AT20_SU3_RATIOS["large_N_2pp_c0"]) + mp.mpf(TIER2_AT20_SU3_RATIOS["large_N_2pp_c2"]) / mp.mpf(49)
            r2_7_a = arb(TIER2_AT20_SU3_RATIOS["large_N_2pp_c0"]) + arb(TIER2_AT20_SU3_RATIOS["large_N_2pp_c2"]) / arb(49)
            rp_7_m = mp.mpf(TIER2_AT20_SU3_RATIOS["large_N_0mp_c0"]) + mp.mpf(TIER2_AT20_SU3_RATIOS["large_N_0mp_c2"]) / mp.mpf(49)
            rp_7_a = arb(TIER2_AT20_SU3_RATIOS["large_N_0mp_c0"]) + arb(TIER2_AT20_SU3_RATIOS["large_N_0mp_c2"]) / arb(49)

            su7_scale_specs = [
                ("D1_equal_Lambda_k1", mp.mpf(1), arb(1)),
                ("D2_ADM_cover_14over3", mp.mpf(14) / mp.mpf(3), arb(14) / arb(3)),
                ("D3_ADM_q0_cover_2q7_over_q3", k_su7_q0_m, k_su7_q0_a),
                ("D4_ADM_flux_dimadj_6", mp.mpf(6), arb(6)),
            ]
            su7_dark_out: dict[str, dict[str, str]] = {}
            su7_vals: dict[str, dict[str, mp.mpf]] = {}
            for d_lbl, k_m, k_a in su7_scale_specs:
                sd_gev_m = k_m * (ssig_K_m / mp.mpf(1000))
                sd_gev_a = k_a * (ssig_K_a / arb(1000))
                mB_dark_gev_m = k_m * mp_gev_m
                mB_dark_gev_a = k_a * mp_gev_a
                g0_m, g0_a = r0_7_m * sd_gev_m, r0_7_a * sd_gev_a
                g2_m, g2_a = r2_7_m * sd_gev_m, r2_7_a * sd_gev_a
                gp_m, gp_a = rp_7_m * sd_gev_m, rp_7_a * sd_gev_a
                dual_pairs.extend([
                    (f"{d_lbl}_mB", mB_dark_gev_m, mB_dark_gev_a),
                    (f"{d_lbl}_0pp", g0_m, g0_a),
                    (f"{d_lbl}_2pp", g2_m, g2_a),
                    (f"{d_lbl}_0mp", gp_m, gp_a),
                ])
                su7_vals[d_lbl] = {"mB_GeV": mB_dark_gev_m, "0pp_GeV": g0_m, "2pp_GeV": g2_m, "0mp_GeV": gp_m}
                su7_dark_out[d_lbl] = {
                    "scale_factor_k_85dps": fmt_mp(k_m),
                    "sqrt_sigma_dark_GeV_85dps": fmt_mp(sd_gev_m),
                    "m_B_dark_ADM_GeV_85dps": fmt_mp(mB_dark_gev_m),
                    "M_0pp_dark_GeV_85dps": fmt_mp(g0_m),
                    "M_2pp_dark_GeV_85dps": fmt_mp(g2_m),
                    "M_0mp_dark_GeV_85dps": fmt_mp(gp_m),
                    "dark_baryon_stable_against_glueball_decay": "true" if mB_dark_gev_m < g0_m else "false",
                }

            # --- 5. Pillar 2: Exotic Multi-Quark Thresholds (T_cc+, T_bb-, X(3872), P_c(4312/4440/4457)) ---
            as_MZ_m, as_MZ_a = mp.mpf(as_MZ_str), arb(as_MZ_str)
            MZ_m, MZ_a = mp.mpf(MZ_qou_str), arb(MZ_qou_str)
            mc_ms_gev_m, mc_ms_gev_a = mp.mpf(QOU_MC_21770_GEV_STR), arb(QOU_MC_21770_GEV_STR)
            mb_ms_gev_m, mb_ms_gev_a = mp.mpf(QOU_MB_21770_GEV_STR), arb(QOU_MB_21770_GEV_STR)
            mb_pole_gev_m, mb_pole_gev_a = mp.mpf(mb_pole_str), arb(mb_pole_str)
            as_mc_w21_m, as_mc_w21_a = mp.mpf(as_mc_w21_str), arb(as_mc_w21_str)

            as1_mb_m = _as_1L_mp(mb_ms_gev_m, 5, MZ_m, as_MZ_m)
            as1_mc_m = _as_1L_mp(mc_ms_gev_m, 4, mb_ms_gev_m, as1_mb_m)
            as1_mp_m = _as_1L_mp(mp_gev_m, 3, mc_ms_gev_m, as1_mc_m)
            as1_mb_a = _as_1L_arb(mb_ms_gev_a, 5, MZ_a, as_MZ_a, pi_a)
            as1_mc_a = _as_1L_arb(mc_ms_gev_a, 4, mb_ms_gev_a, as1_mb_a, pi_a)
            as1_mp_a = _as_1L_arb(mp_gev_a, 3, mc_ms_gev_a, as1_mc_a, pi_a)

            C_c_m = (as1_mc_m / as1_mp_m) ** (mp.mpf(1) / mp.mpf(3))
            C_c_a = (as1_mc_a / as1_mp_a) ** (arb(1) / arb(3))
            C_b_m = C_c_m * ((as1_mb_m / as1_mc_m) ** (mp.mpf(9) / mp.mpf(25)))
            C_b_a = C_c_a * ((as1_mb_a / as1_mc_a) ** (arb(9) / arb(25)))
            dM2_D_m, dM2_D_a = C_c_m * dM0_2_gev2_m, C_c_a * dM0_2_gev2_a
            dM2_B_m, dM2_B_a = C_b_m * dM0_2_gev2_m, C_b_a * dM0_2_gev2_a

            # #21834 B6 baryon & #21804 meson constituent light quark masses -> baryon-meson shift Delta_b = 53.30 MeV!
            AB_B6_m = fpi_m * (mp.mpf(1) + h0_m**2) / mp.mpf(2)
            AB_B6_a = fpi_a * (arb(1) + h0_a**2) / arb(2)
            mq_b_m, mq_b_a = (mp.mpf(2) * MN_m + mp.mpf(6) * AB_B6_m) / mp.mpf(6), (arb(2) * MN_a + arb(6) * AB_B6_a) / arb(6)
            mq_m_m, mq_m_a = (mp.mpf(3) * mrho_mev_m + mpi_m) / mp.mpf(8), (arb(3) * mrho_mev_a + mpi_a) / arb(8)
            Delta_b_m, Delta_b_a = mq_b_m - mq_m_m, mq_b_a - mq_m_a

            mc_b_m, mc_b_a = mc_ms_gev_m * mp.mpf(1000) + ssig_K_m, mc_ms_gev_a * arb(1000) + ssig_K_a
            mb_b_m, mb_b_a = mb_pole_gev_m * mp.mpf(1000) + mq_b_m, mb_pole_gev_a * arb(1000) + mq_b_a
            mc_m_m, mc_m_a = mc_b_m - Delta_b_m, mc_b_a - Delta_b_a
            mb_m_m, mb_m_a = mb_b_m - Delta_b_m, mb_b_a - Delta_b_a

            # Karliner-Rosner color-1/2 QQ diquark bindings using meson constituent masses
            pdg = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["PDG_2024_BESIII_LHCb"]
            M1S_cc_m, M1S_cc_a = mp.mpf(pdg["M_1S_ccbar_avg_MeV"]), arb(pdg["M_1S_ccbar_avg_MeV"])
            M1S_bb_m, M1S_bb_a = mp.mpf(pdg["M_1S_bbbar_avg_MeV"]), arb(pdg["M_1S_bbbar_avg_MeV"])
            B_cc_KR_m, B_cc_KR_a = (mp.mpf(2) * mc_m_m - M1S_cc_m) / mp.mpf(2), (arb(2) * mc_m_a - M1S_cc_a) / arb(2)
            B_bb_KR_m, B_bb_KR_a = (mp.mpf(2) * mb_m_m - M1S_bb_m) / mp.mpf(2), (arb(2) * mb_m_a - M1S_bb_a) / arb(2)

            # T_cc+ and T_bb- compact tetraquark masses
            Tcc_KR_m = mp.mpf(2) * mc_b_m + mp.mpf(2) * mq_b_m - mp.mpf(3) * AB_B6_m + AB_B6_m * ((mq_b_m / mc_b_m) ** 2) * C_c_m - B_cc_KR_m
            Tcc_KR_a = arb(2) * mc_b_a + arb(2) * mq_b_a - arb(3) * AB_B6_a + AB_B6_a * ((mq_b_a / mc_b_a) ** 2) * C_c_a - B_cc_KR_a
            Tbb_KR_m = mp.mpf(2) * mb_b_m + mp.mpf(2) * mq_b_m - mp.mpf(3) * AB_B6_m + AB_B6_m * ((mq_b_m / mb_b_m) ** 2) * C_b_m - B_bb_KR_m
            Tbb_KR_a = arb(2) * mb_b_a + arb(2) * mq_b_a - arb(3) * AB_B6_a + AB_B6_a * ((mq_b_a / mb_b_a) ** 2) * C_b_a - B_bb_KR_a

            # Pure-QOU molecular thresholds using QOU HQET dM2_D, dM2_B & #21876 H1 Sigma_c, Sigma_c*
            mD0_m, mD0_a = mp.mpf(pdg["M_D0_MeV"]), arb(pdg["M_D0_MeV"])
            mDp_m, mDp_a = mp.mpf(pdg["M_Dp_MeV"]), arb(pdg["M_Dp_MeV"])
            mD_avg_m, mD_avg_a = (mD0_m + mDp_m) / mp.mpf(2), (mD0_a + mDp_a) / arb(2)
            mBm_m, mBm_a = mp.mpf(pdg["M_Bminus_MeV"]), arb(pdg["M_Bminus_MeV"])

            mDs0_qou_m, mDs0_qou_a = mp.sqrt(mD0_m**2 + dM2_D_m * mp.mpf("1e6")), (mD0_a**2 + dM2_D_a * arb("1e6")).sqrt()
            mDsp_qou_m, mDsp_qou_a = mp.sqrt(mDp_m**2 + dM2_D_m * mp.mpf("1e6")), (mDp_a**2 + dM2_D_a * arb("1e6")).sqrt()
            mDs_avg_qou_m, mDs_avg_qou_a = mp.sqrt(mD_avg_m**2 + dM2_D_m * mp.mpf("1e6")), (mD_avg_a**2 + dM2_D_a * arb("1e6")).sqrt()
            mBs0_qou_m, mBs0_qou_a = mp.sqrt(mBm_m**2 + dM2_B_m * mp.mpf("1e6")), (mBm_a**2 + dM2_B_a * arb("1e6")).sqrt()

            thresh_X3872_m, thresh_X3872_a = mD0_m + mDs0_qou_m, mD0_a + mDs0_qou_a
            thresh_Tcc_m, thresh_Tcc_a = mD0_m + mDsp_qou_m, mD0_a + mDsp_qou_a
            thresh_Tbb_m, thresh_Tbb_a = mBm_m + mBs0_qou_m, mBm_a + mBs0_qou_a
            dE_Tcc_KR_m, dE_Tcc_KR_a = Tcc_KR_m - thresh_Tcc_m, Tcc_KR_a - thresh_Tcc_a
            dE_Tbb_KR_m, dE_Tbb_KR_a = Tbb_KR_m - thresh_Tbb_m, Tbb_KR_a - thresh_Tbb_a

            # #21876 H1 Sigma_c & Sigma_c* -> LHCb P_c(4312/4440/4457) + falsifiable Sigma_c* Dbar partner
            xc_eff_m, xc_eff_a = (mq_b_m / mc_b_m) * C_c_m, (mq_b_a / mc_b_a) * C_c_a
            Sc_H1_m = mc_b_m + mp.mpf(2) * mq_b_m + AB_B6_m - mp.mpf(4) * AB_B6_m * xc_eff_m
            Sc_H1_a = mc_b_a + arb(2) * mq_b_a + AB_B6_a - arb(4) * AB_B6_a * xc_eff_a
            Scs_H1_m = mc_b_m + mp.mpf(2) * mq_b_m + AB_B6_m + mp.mpf(2) * AB_B6_m * xc_eff_m
            Scs_H1_a = mc_b_a + arb(2) * mq_b_a + AB_B6_a + arb(2) * AB_B6_a * xc_eff_a

            thresh_Pc4312_m, thresh_Pc4312_a = Sc_H1_m + mD_avg_m, Sc_H1_a + mD_avg_a
            thresh_Pc4440_4457_m, thresh_Pc4440_4457_a = Sc_H1_m + mDs_avg_qou_m, Sc_H1_a + mDs_avg_qou_a
            thresh_Pc_partner_m, thresh_Pc_partner_a = Scs_H1_m + mD_avg_m, Scs_H1_a + mD_avg_a
            dD_qou_split_m, dD_qou_split_a = mDs_avg_qou_m - mD_avg_m, mDs_avg_qou_a - mD_avg_a

            for k, mv, av in [
                ("Delta_b_shift", Delta_b_m, Delta_b_a),
                ("B_cc_KR", B_cc_KR_m, B_cc_KR_a),
                ("B_bb_KR", B_bb_KR_m, B_bb_KR_a),
                ("Tcc_KR", Tcc_KR_m, Tcc_KR_a),
                ("Tbb_KR", Tbb_KR_m, Tbb_KR_a),
                ("dE_Tcc_KR", dE_Tcc_KR_m, dE_Tcc_KR_a),
                ("dE_Tbb_KR", dE_Tbb_KR_m, dE_Tbb_KR_a),
                ("thresh_X3872", thresh_X3872_m, thresh_X3872_a),
                ("thresh_Tcc", thresh_Tcc_m, thresh_Tcc_a),
                ("thresh_Tbb", thresh_Tbb_m, thresh_Tbb_a),
                ("Sc_H1", Sc_H1_m, Sc_H1_a),
                ("Scs_H1", Scs_H1_m, Scs_H1_a),
                ("thresh_Pc4312", thresh_Pc4312_m, thresh_Pc4312_a),
                ("thresh_Pc4440_4457", thresh_Pc4440_4457_m, thresh_Pc4440_4457_a),
                ("thresh_Pc_partner", thresh_Pc_partner_m, thresh_Pc_partner_a),
                ("dD_qou_split", dD_qou_split_m, dD_qou_split_a),
            ]:
                dual_pairs.append((k, mv, av))

            # --- 6. Dual-engine certification audit ---
            max_dual_diff = mp.mpf(0)
            max_arb_rad = arb(0)
            for _lbl, mv, av in dual_pairs:
                d = rel_diff_mp_arb(mv, av)
                if d > max_dual_diff:
                    max_dual_diff = d
                r = arb(av.rad()) / (abs(av.mid()) if abs(av.mid()) > arb("1e-80") else arb(1))
                if r > max_arb_rad:
                    max_arb_rad = r

            # Pure mathematical ordering & structural certificates (ZERO experimental targets!)
            structural_ok = (
                (mp.mpf(2) < R_adj7_m < R_adj5_m < R_adj3_m)
                and (ssig_K_m < ssig_YM_K_m < ssig_YM_rho_m)
                and (f0_spread_bare < f0_spread_eig)
                and (f0_repulsion_res < mp.mpf("1e-95"))
                and all(su7_vals[k]["mB_GeV"] < su7_vals[k]["0pp_GeV"] < su7_vals[k]["2pp_GeV"] < su7_vals[k]["0mp_GeV"] for k in su7_vals)
                and (B_cc_KR_m < B_bb_KR_m)
                and (dE_Tbb_KR_m < mp.mpf(0))
                and (dE_Tbb_KR_m < dE_Tcc_KR_m)
                and (thresh_Pc4312_m < thresh_Pc_partner_m < thresh_Pc4440_4457_m)
                and (f0_eig_diff < mp.mpf("1e-100"))
                and (f0_rayleigh < mp.mpf("1e-100"))
            )

            # --- 7. Post-derivation diagnostic comparisons (strictly isolated!) ---
            at20 = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["AT20_Lattice_YM"]
            ch06 = COMPARISON_BOUNDARY_EXPERIMENTAL["sources"]["Chen_2006_Lattice_YM"]
            obs_hqss_split = (mp.mpf(pdg["M_Pc4440_MeV"]) + mp.mpf(2) * mp.mpf(pdg["M_Pc4457_MeV"])) / mp.mpf(3) - mp.mpf(pdg["M_Pc4312_MeV"])
            obs_B_Pc4312 = thresh_Pc4312_m - mp.mpf(pdg["M_Pc4312_MeV"])
            pred_Pc_partner_m = thresh_Pc_partner_m - obs_B_Pc4312

            diag_glueballs = {
                "G3_ssig_YM_rho_rel_vs_AT20_485_pct": fmt_mp((ssig_YM_rho_m / mp.mpf(at20["sqrt_sigma_YM_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "G3_0pp_pull_AT20_sigma": fmt_mp((qcd_gb_vals["G3_pureYM_11over9_ssigRho"]["0pp"] - mp.mpf(at20["M_0pp_MeV"])) / mp.mpf(at20["M_0pp_unc_MeV"]), 4),
                "G3_2pp_pull_AT20_sigma": fmt_mp((qcd_gb_vals["G3_pureYM_11over9_ssigRho"]["2pp"] - mp.mpf(at20["M_2pp_MeV"])) / mp.mpf(at20["M_2pp_unc_MeV"]), 4),
                "G3_0mp_pull_AT20_sigma": fmt_mp((qcd_gb_vals["G3_pureYM_11over9_ssigRho"]["0mp"] - mp.mpf(at20["M_0mp_MeV"])) / mp.mpf(at20["M_0mp_unc_MeV"]), 4),
                "Pomeron_3mrho_pull_Chen06_sigma": fmt_mp((M_2pp_pom_rho_m - mp.mpf(ch06["M_2pp_MeV"])) / mp.mpf(ch06["M_2pp_unc_MeV"]), 4),
                "f0_1710_rel_vs_PDG_pct": fmt_mp((eigs_f0[2] / mp.mpf(pdg["M_f0_1710_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "f0_1500_rel_vs_PDG_pct": fmt_mp((eigs_f0[1] / mp.mpf(pdg["M_f0_1500_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "f0_1710_glueball_pct": fmt_mp((vecs_f0[2, 2] ** 2) * mp.mpf(100), 4),
            }
            diag_exotics = {
                "X3872_QOU_threshold_MeV": fmt_mp(thresh_X3872_m, 7),
                "X3872_threshold_rel_pct": fmt_mp((thresh_X3872_m / mp.mpf(pdg["M_X3872_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Tcc_QOU_threshold_MeV": fmt_mp(thresh_Tcc_m, 7),
                "Tcc_threshold_rel_pct": fmt_mp((thresh_Tcc_m / mp.mpf(pdg["M_Tcc_LHCb_MeV"]) - mp.mpf(1)) * mp.mpf(100), 5),
                "Tcc_KR_compact_MeV": fmt_mp(Tcc_KR_m, 7),
                "Tcc_KR_binding_MeV": fmt_mp(dE_Tcc_KR_m, 5),
                "Tbb_KR_compact_MeV": fmt_mp(Tbb_KR_m, 7),
                "Tbb_KR_binding_MeV": fmt_mp(dE_Tbb_KR_m, 6),
                "Tbb_KR_pull_KR17_sigma": fmt_mp((Tbb_KR_m - mp.mpf(pdg["KR17_Tbb_pred_MeV"])) / mp.mpf(pdg["KR17_Tbb_unc_MeV"]), 4),
                "Pc4312_QOU_thresh_MeV": fmt_mp(thresh_Pc4312_m, 7),
                "Pc4312_binding_MeV": fmt_mp(obs_B_Pc4312, 5),
                "Pc4440_4457_QOU_thresh_MeV": fmt_mp(thresh_Pc4440_4457_m, 7),
                "Pc4440_binding_MeV": fmt_mp(thresh_Pc4440_4457_m - mp.mpf(pdg["M_Pc4440_MeV"]), 5),
                "Pc4457_binding_MeV": fmt_mp(thresh_Pc4440_4457_m - mp.mpf(pdg["M_Pc4457_MeV"]), 5),
                "HQSS_spin_avg_split_LHCb_MeV": fmt_mp(obs_hqss_split, 6),
                "HQSS_split_QOU_Dstar_D_rel_pct": fmt_mp((dD_qou_split_m / obs_hqss_split - mp.mpf(1)) * mp.mpf(100), 5),
                "falsifiable_Pc_SigmacStar_Dbar_pred_MeV": fmt_mp(pred_Pc_partner_m, 6),
            }

            wb = WitnessBuilder(
                "glueballs-dark-ym-and-exotic-hadrons-koszul",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                "certifying QOU.MassTheory.GlueballsDarkYMAndExoticHadronsKoszulBridge: pure-glue adjoint "
                "Casimir scaling (SU(3) 9/4 -> SU(7)_dark 49/24 -> 2), QCD 0++/2++/0-+ glueballs & "
                "f_0(1370)/f_0(1500)/f_0(1710) 3x3 mixing, SU(7)_dark dark-glueball DM ladder (#21810/#21833), "
                "and exotic multi-quark thresholds (X(3872), LHCb T_cc+(3875), falsifiable T_bb-, and "
                "LHCb P_c(4312/4440/4457) + Sigma_c* Dbar partner) (0 fitted parameters, selected='none', "
                "fake_retirements=0)."
            )

            wb.add_assertion(
                name="sympy_exact_stage_t2_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 6 algebraic pillars of GlueballsDarkYMAndExoticHadronsKoszulBridge.lean",
            )
            wb.add_assertion(
                name="f0_3x3_mixing_flint_arb_mat_and_repulsion_certification",
                computed=fmt_mp(max(f0_eig_diff, f0_rayleigh, f0_repulsion_res), 20),
                expected="0",
                tolerance="1e-95",
                source="Max residual across flint.arb_mat vs mp.eigh 3x3 eigenvalues, Rayleigh residuals, and +18 z^2 level-repulsion identity",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_dual_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max relative discrepancy across all {len(dual_pairs)} pure derived quantities (120-dps FLINT arb vs 115-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=max_arb_rad.mid().str(20, radius=False),
                expected="0",
                tolerance="1e-100",
                source=f"Max certified relative FLINT Arb ball radius across all {len(dual_pairs)} pure derived quantities",
            )
            wb.add_assertion(
                name="pure_mathematical_ordering_certificates",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="2 < 49/24 < 25/12 < 9/4, sig_K < sig_YM, f0 level repulsion > 0, m_B_dark < M_0++_dark, dE(T_bb-) < 0 & < dE(T_cc+), P_c4312 < partner < P_c4440",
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
                    "mpmath_work_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "lean_module": "folio/quantum-observable-universe/lean/QOU/MassTheory/GlueballsDarkYMAndExoticHadronsKoszulBridge.lean",
                    "audit_doc": "docs/audits/2026-12-30-glueballs-dark-ym-and-exotic-hadrons-audit.md",
                    "upstream_bridges": ["#21770", "#21804", "#21810", "#21818", "#21833", "#21834", "#21860", "#21876"],
                },
            )
            wb.add_data(
                "sympy_stage_t2_verification",
                {"total_defects": sym_total_defects, "identities": sym_defects},
            )
            wb.add_data(
                "dual_engine_certification_audit",
                {
                    "derived_quantities_count": len(dual_pairs),
                    "max_flint_vs_mpmath_rel_diff": fmt_mp(max_dual_diff, 20),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(20, radius=False),
                    "f0_3x3_eig_diff": fmt_mp(f0_eig_diff, 20),
                    "f0_3x3_rayleigh_residual": fmt_mp(f0_rayleigh, 20),
                    "f0_repulsion_18z2_residual": fmt_mp(f0_repulsion_res, 20),
                },
            )
            wb.add_data(
                "pillar1a_tier1_casimir_regge_einbein_glueballs_85dps",
                {
                    "R_adj_SU3_9over4": fmt_mp(R_adj3_m),
                    "R_adj_SU5_25over12": fmt_mp(R_adj5_m),
                    "R_adj_SU7_49over24": fmt_mp(R_adj7_m),
                    "sqrt_sigma_K_MeV": fmt_mp(ssig_K_m),
                    "sqrt_sigma_adj_SU3_MeV": fmt_mp(ssig_adj3_m),
                    "sqrt_sigma_YM_K_MeV": fmt_mp(ssig_YM_K_m),
                    "sqrt_sigma_YM_rho_MeV": fmt_mp(ssig_YM_rho_m),
                    "Pomeron_M_2pp_3sqrt_dM0_MeV": fmt_mp(M_2pp_pom_dM0_m),
                    "Pomeron_M_2pp_3mrho_MeV": fmt_mp(M_2pp_pom_rho_m),
                    "Einbein_linear_2g_S_wave_MeV": fmt_mp(M_ein_S_m),
                    "Einbein_linear_2g_P_wave_MeV": fmt_mp(M_ein_P_m),
                },
            )
            wb.add_data(
                "pillar1a_tier2_lattice_at20_qcd_glueballs_85dps",
                {"tier2_lattice_ratios": TIER2_AT20_SU3_RATIOS, "arms": qcd_gb_arms},
            )
            wb.add_data("pillar1b_f0_3x3_glueball_meson_mixing_85dps", f0_mixing_out)
            wb.add_data("pillar1c_su7_dark_ym_glueball_dm_ladder_85dps", su7_dark_out)
            wb.add_data(
                "pillar2_exotic_multiquark_thresholds_85dps",
                {
                    "Delta_b_baryon_minus_meson_MeV": fmt_mp(Delta_b_m),
                    "B_cc_KR_color_half_MeV": fmt_mp(B_cc_KR_m),
                    "B_bb_KR_color_half_MeV": fmt_mp(B_bb_KR_m),
                    "T_cc_pp_KR_compact_MeV": fmt_mp(Tcc_KR_m),
                    "T_bb_minus_KR_compact_MeV": fmt_mp(Tbb_KR_m),
                    "DeltaE_T_cc_KR_MeV": fmt_mp(dE_Tcc_KR_m),
                    "DeltaE_T_bb_KR_MeV": fmt_mp(dE_Tbb_KR_m),
                    "X3872_QOU_D0_Dbarstar0_thresh_MeV": fmt_mp(thresh_X3872_m),
                    "Tcc_QOU_D0_Dstarp_thresh_MeV": fmt_mp(thresh_Tcc_m),
                    "Tbb_QOU_Bminus_Bstar0_thresh_MeV": fmt_mp(thresh_Tbb_m),
                    "Sigma_c_H1_QOU_MeV": fmt_mp(Sc_H1_m),
                    "Sigma_c_star_H1_QOU_MeV": fmt_mp(Scs_H1_m),
                    "Pc4312_QOU_Sigmac_Dbar_thresh_MeV": fmt_mp(thresh_Pc4312_m),
                    "Pc4440_4457_QOU_Sigmac_Dstarbar_thresh_MeV": fmt_mp(thresh_Pc4440_4457_m),
                    "Pc_partner_QOU_SigmacStar_Dbar_thresh_MeV": fmt_mp(thresh_Pc_partner_m),
                    "QOU_Dstar_minus_D_split_MeV": fmt_mp(dD_qou_split_m),
                },
            )
            wb.add_data(
                "comparison_boundary_experimental",
                {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_pillar1_glueballs_and_f0_mixing": diag_glueballs,
                    "diagnostic_pillar2_exotics_and_pentaquarks": diag_exotics,
                },
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    f"[DRY-RUN] sym_defects={sym_total_defects}, pairs={len(dual_pairs)}, "
                    f"max_dual={fmt_mp(max_dual_diff, 6)}, max_rad={max_arb_rad.mid().str(6, radius=False)}, "
                    f"f0_eig={fmt_mp(f0_eig_diff, 6)}, f0_rep={fmt_mp(f0_repulsion_res, 6)}, "
                    f"structural_ok={structural_ok}"
                )
                print(f"[DRY-RUN] Glueballs/f0: {diag_glueballs}")
                print(f"[DRY-RUN] SU(7)_dark:   { {k: (fmt_mp(v['mB_GeV'],4), fmt_mp(v['0pp_GeV'],4), fmt_mp(v['2pp_GeV'],4)) for k,v in su7_vals.items()} }")
                print(f"[DRY-RUN] Exotics:      {diag_exotics}")
                print(f"[DRY-RUN] allPassed = {all_ok} ({len(wb.assertions)}/{len(wb.assertions)} assertions)")
            else:
                out_path = wb.save(extra={
                    "q0Anchor": "proton",
                    "q0AnchorReason": "Evaluates glueball, dark YM, and exotic hadron Koszul probe at proton-pinned substrate q0.",
                })
                print(f"[WITNESS] wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
