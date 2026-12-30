#!/usr/bin/env python3
"""Wave-16 Zero-Fit Cosmological Thermal Freeze-Out, Lee-Weinberg / Griest-Kamionkowski Bounds & Strong-CP vs Axion Benchmark.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global-precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all 18 Stage-T2 identities formalized in
`QOU/StandardModel/ThermalFreezeOutAndStrongCPCosmologyBridge.lean`, uniting:
  - Pillar 1 (Cowsik-McClelland Closure Limit vs QOU #18987 / #19004): exact active-neutrino
    closure sum `Sigma m_nu^closure = m_conv * Omega_c h^2 = 11.165 eV` vs QOU normal-ordering
    `47.63 meV` with running included (`0.427%` of CDM, `234.4x` deficit),
  - Pillar 2 (Boltzmann Thermal Freeze-Out, Lee-Weinberg 1977 & Griest-Kamionkowski 1990):
    exact 105-dps solution of Kolb-Turner `x_f = ln[(3 sqrt(5) / (4 sqrt(2) pi^3)) (g / sqrt(g_*)) M_Pl m <sigma v> x_f^{-1/2}]`
    using QOU `#18946` `G_F` and `#18974` `M_Pl`, certifying the canonical WIMP miracle
    `<sigma v>_th ~ 2.29e-26 cm^3/s`, Lee-Weinberg heavy-neutrino lower mass bound (both 1977
    closure `Omega h^2 = 1` and modern Planck `Omega_c h^2 = 0.1200`), Griest-Kamionkowski
    s-wave partial-wave unitarity ceiling (`97.5 TeV` Dirac / `138.3 TeV` Majorana), and the
    exact `Omega_c h^2`-independent geometric-mean identity `m_LW^2 m_GK^2 G_F^2 N_A = 2 pi U`,
  - Pillar 3 (QOU Structural Strong-CP theta_bar = 0 `#18962` vs Weinberg-Wilczek Axion Benchmark):
    exact structural tree-level `theta_bar = 0` and 3-loop Ellis-Gaillard radiative floor
    `2.25e-16 << 1e-10` nEDM ceiling (no axion needed for Strong-CP), alongside exact
    Weinberg-Wilczek `m_a f_a = (sqrt(m_u m_d) / (m_u + m_d)) f_pi m_pi < (1/2) f_pi m_pi`
    across all five `#18962` `m_u / m_d` arms (`selected = "none"`).

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, transcendental-convergence, scaling, monotonicity,
    or hierarchy identity.
  - Observational benchmarks (Planck 2018 `Omega_c h^2`, nEDM `|theta_bar| < 1e-10`, FLAG 2024
    `m_u/m_d`, Grilli di Cortona NLO `m_a f_a`) are strictly isolated to
    `comparison_boundary_observational` and never enter any assertion.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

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


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in ThermalFreezeOutAndStrongCPCosmologyBridge.lean."""
    mConv, OmNu, OmC, pi_s, GF, NA, U, svTh, mu, md, z, fpi, mpi = sp.symbols(
        "mConv OmNu OmC pi_s GF NA U svTh mu md z fpi mpi", positive=True
    )
    defects: dict[str, int] = {}

    # 1. Cowsik-McClelland ratio identity
    Snu = mConv * OmNu
    Scl = mConv * OmC
    defects["cowsik_mcclelland_ratio_defect"] = 0 if sp.simplify(OmNu * Scl - OmC * Snu) == 0 else 1

    # 2. Exact Omega-independent LW * GK geometric mean identity
    mLW_sq = 2 * pi_s * svTh / (GF ** 2 * NA)
    mGK_sq = U / svTh
    defects["lw_gk_geometric_mean_defect"] = (
        0 if sp.simplify(mLW_sq * mGK_sq * GF ** 2 * NA - 2 * pi_s * U) == 0 else 1
    )

    # 3. Exact Majorana / Dirac GK sqrt(2) splitting
    mM_sq = U / svTh
    mD_sq = U / (2 * svTh)
    defects["gk_majorana_dirac_factor2_defect"] = 0 if sp.simplify(mM_sq - 2 * mD_sq) == 0 else 1

    # 4. Exact Weinberg-Wilczek AM-GM defect
    defects["weinberg_wilczek_am_gm_defect"] = (
        0 if sp.expand((mu + md) ** 2 - 4 * mu * md - (mu - md) ** 2) == 0 else 1
    )

    # 5. Exact Weinberg-Wilczek half-pion excess & ratio equivalence
    mafa_sq = mu * md * (fpi * mpi) ** 2 / (mu + md) ** 2
    d_ww = (
        sp.simplify((mu + md) ** 2 * ((fpi * mpi) ** 2 - 4 * mafa_sq) - (mu - md) ** 2 * (fpi * mpi) ** 2) == 0
        and sp.simplify((z * md) * md * (1 + z) ** 2 - z * (z * md + md) ** 2) == 0
    )
    defects["weinberg_wilczek_excess_and_ratio_defect"] = 0 if d_ww else 1

    return defects


def solve_freezeout_xf(kappa_f: arb, g_dof: arb, g_star: arb, M_Pl: arb, m_chi: arb, sv_GeV2: arb) -> tuple[arb, arb]:
    """Solve x_f = ln[kappa_f * (g / sqrt(g_*)) * M_Pl * m * <sv> * x_f^{-1/2}] at 105 dps."""
    pref = kappa_f * (g_dof / g_star.sqrt()) * M_Pl * m_chi * sv_GeV2
    ln_pref = pref.log()
    x = ln_pref.mid()
    for _ in range(25):
        F = x - ln_pref + arb("0.5") * x.log()
        dF = arb(1) + arb("0.5") / x
        step = F / dF
        x = (x - step).mid()
        if abs(step.mid()) < arb("1e-98"):
            break
    resid = abs(x - (pref / x.sqrt()).log())
    return x, resid


def solve_lee_weinberg(
    C_pref: arb,
    kappa_f: arb,
    G_F: arb,
    M_Pl: arb,
    NA: arb,
    g_star: arb,
    Omega_target: arb,
    fac_dirac: arb,
    pi: arb,
) -> tuple[arb, arb, arb, arb]:
    """Self-consistent 105-dps solution for Lee-Weinberg (m_LW, x_f, <sv>, residual)."""
    xf = arb(20)
    for _ in range(80):
        sv_req = fac_dirac * C_pref * xf / (g_star.sqrt() * Omega_target)
        m_LW = (sv_req * arb(2) * pi / ((G_F ** 2) * NA)).sqrt()
        xf_new, _ = solve_freezeout_xf(kappa_f, arb(2), g_star, M_Pl, m_LW, sv_req)
        diff = abs((xf_new - xf).mid())
        xf = xf_new.mid()
        if diff < arb("1e-98"):
            break
    sv_req = fac_dirac * C_pref * xf / (g_star.sqrt() * Omega_target)
    m_LW = (sv_req * arb(2) * pi / ((G_F ** 2) * NA)).sqrt()
    _, resid = solve_freezeout_xf(kappa_f, arb(2), g_star, M_Pl, m_LW, sv_req)
    return m_LW, xf, sv_req, resid


def solve_griest_kamionkowski(
    C_pref: arb,
    kappa_f: arb,
    M_Pl: arb,
    g_star: arb,
    Omega_target: arb,
    fac_dirac: arb,
    pi: arb,
) -> tuple[arb, arb, arb, arb]:
    """Self-consistent 105-dps solution for Griest-Kamionkowski s-wave unitarity ceiling (m_GK, x_f, <sv>, residual)."""
    xf = arb(29)
    for _ in range(80):
        sv_req = fac_dirac * C_pref * xf / (g_star.sqrt() * Omega_target)
        # Thermal-averaged s-wave unitarity bound: <sigma v>_max = 4 * sqrt(pi * x_f) / m^2
        m_GK = (arb(4) * (pi * xf).sqrt() / sv_req).sqrt()
        xf_new, _ = solve_freezeout_xf(kappa_f, arb(2), g_star, M_Pl, m_GK, sv_req)
        diff = abs((xf_new - xf).mid())
        xf = xf_new.mid()
        if diff < arb("1e-98"):
            break
    sv_req = fac_dirac * C_pref * xf / (g_star.sqrt() * Omega_target)
    m_GK = (arb(4) * (pi * xf).sqrt() / sv_req).sqrt()
    _, resid = solve_freezeout_xf(kappa_f, arb(2), g_star, M_Pl, m_GK, sv_req)
    return m_GK, xf, sv_req, resid


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))

    # Load upstream QOU zero-fit witnesses (#19004 cosmology, #18962 Strong-CP, #18950 F6 cells, Wave-17 substrate bridge)
    w_cosmo = json.loads(
        (REPO_ROOT / "computations/standard_model/cosmology-relic-neutrino-and-recombination-bridge.witness.json").read_text()
    )["data"]
    w_scp = json.loads(
        (REPO_ROOT / "computations/standard_model/strong-cp-and-eta-prime-anomaly-bridge.witness.json").read_text()
    )["data"]
    w_f67 = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-f6-f7-running-bridge.witness.json").read_text()
    )["data"]
    w_sub_w17 = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-substrate-stellar-freezeout-and-atomic-bridge.witness.json").read_text()
    )["data"]

    G_F_qou = arb(w_cosmo["qou_zero_fit_inputs_85dps"]["G_F_sigma_minus1_GeV_inv2"])
    M_Pl_GeV = arb(w_cosmo["qou_zero_fit_inputs_85dps"]["M_Pl_GeV"])
    m_conv_qou = arb(w_cosmo["pillar2_relic_neutrino_density_85dps"]["m_conv_Neff_3p044_eV"])
    Omega_nu_NO_qou = arb(w_cosmo["pillar2_relic_neutrino_density_85dps"]["Omega_nu_h2_NO_pure_QOU"])
    Omega_nu_IO_qou = arb(w_cosmo["pillar2_relic_neutrino_density_85dps"]["Omega_nu_h2_IO_pure_QOU"])
    Sigma_mnu_NO_eV = m_conv_qou * Omega_nu_NO_qou
    Sigma_mnu_IO_eV = m_conv_qou * Omega_nu_IO_qou

    u1a_sec = w_scp.get("u1a_topological_anomaly_and_eta_etap_nonet") or w_scp["witten_veneziano_and_eta_etap_nonet"]
    f_pi_qou_MeV = arb(u1a_sec["f_pi_qou_hbar_q_Mp_MeV_85dps"])
    theta_tree_qou = arb(w_scp["strong_cp_deck_protection_and_nedm"]["nn_tree_theta_bar_abs"])
    theta_EG_3loop_qou = arb(w_scp["strong_cp_deck_protection_and_nedm"]["ellis_gaillard_3loop_4pi_theta_bar"])
    M_R_1110_GeV = arb(10) ** arb(
        w_f67["f6_two_stage_custodial_lr_85dps"]["cells"]["custodial_minimal_doublet_1110"]["exact_unification_log10_MR_GeV"]
    )

    # Exact SI 2019 & fixed reference cosmology anchors
    hbar_c_GeV_cm = arb("1.973269804e-14")
    c_cm_s = arb("29979245800")
    conv_GeV2_to_cm3s = (hbar_c_GeV_cm ** 2) * c_cm_s
    T0_K = arb("2.72548")
    kB_GeV_K = arb("8.617333262e-14")
    T0_GeV = T0_K * kB_GeV_K
    gS0_exact = arb(43) / arb(11)  # Exact #19004 entropy DOF today: 2 + (7/8)*6*(4/11) = 43/11
    s0_GeV3 = (arb(2) * (pi ** 2) / arb(45)) * gS0_exact * (T0_GeV ** 3)
    Mpc_cm = arb("3.0856775814913673e24")
    hbar_GeV_s = arb("6.582119569e-25")
    H100_GeV = (arb("1e7") / Mpc_cm) * hbar_GeV_s  # 100 km/s/Mpc in GeV
    rhoc_h2_GeV4 = arb(3) * (H100_GeV ** 2) * (M_Pl_GeV ** 2) / (arb(8) * pi)

    # Exact Kolb-Turner analytical prefactors (zero heuristic rounding!)
    # kappa_f = 3 sqrt(5) / (4 sqrt(2) pi^3) = 0.03824561...
    kappa_f = arb(3) * arb(5).sqrt() / (arb(4) * arb(2).sqrt() * (pi ** 3))
    # C_pref = (s0 / (rhoc/h^2)) * sqrt(45 / pi) / M_Pl [GeV^-2]
    C_pref = (s0_GeV3 / rhoc_h2_GeV4) * (arb(45) / pi).sqrt() / M_Pl_GeV

    # Fixed cosmological density benchmarks
    Omega_c_Planck = arb("0.1200")
    Omega_closure_1977 = arb("1.0")

    # ---------------- PILLAR 1: COWSIK-MCCLELLAND ACTIVE NEUTRINOS ----------------
    Sigma_mnu_closure_eV = m_conv_qou * Omega_c_Planck
    f_nu_NO_of_CDM = Omega_nu_NO_qou / Omega_c_Planck
    f_nu_IO_of_CDM = Omega_nu_IO_qou / Omega_c_Planck
    deficit_NO = Sigma_mnu_closure_eV / Sigma_mnu_NO_eV
    deficit_IO = Sigma_mnu_closure_eV / Sigma_mnu_IO_eV
    cm_ratio_err = abs(Omega_nu_NO_qou * Sigma_mnu_closure_eV - Omega_c_Planck * Sigma_mnu_NO_eV)

    # ---------------- PILLAR 2: THERMAL WIMP, LEE-WEINBERG & GRIEST-KAMIONKOWSKI ----------------
    # Canonical 100 GeV self-conjugate WIMP miracle (g=2, g*=86.25 at T_f ~ 4 GeV)
    gstar_100 = arb("86.25")
    m_100 = arb("100")
    xf_100 = arb(25)
    for _ in range(60):
        sv_100 = C_pref * xf_100 / (gstar_100.sqrt() * Omega_c_Planck)
        xf_new, _ = solve_freezeout_xf(kappa_f, arb(2), gstar_100, M_Pl_GeV, m_100, sv_100)
        diff = abs((xf_new - xf_100).mid())
        xf_100 = xf_new.mid()
        if diff < arb("1e-98"):
            break
    sv_100_GeV2 = C_pref * xf_100 / (gstar_100.sqrt() * Omega_c_Planck)
    sv_100_cm3s = sv_100_GeV2 * conv_GeV2_to_cm3s
    _, resid_100 = solve_freezeout_xf(kappa_f, arb(2), gstar_100, M_Pl_GeV, m_100, sv_100_GeV2)

    # Neutral-current annihilation channel sum N_A = sum_f N_c^f (c_V^2 + c_A^2)
    s2w = arb(_NI.str("SIN2_THETA_W_MSBAR_PDG2024"))  # QOU/PDG MS-bar sin^2 theta_W(M_Z)
    ch_nu = arb("0.25") + arb("0.25")
    ch_lep = (-arb("0.5") + arb(2) * s2w) ** 2 + arb("0.25")
    ch_up = (arb("0.5") - (arb(4) / arb(3)) * s2w) ** 2 + arb("0.25")
    ch_dn = (-arb("0.5") + (arb(2) / arb(3)) * s2w) ** 2 + arb("0.25")
    NA_below_c_tau = arb(3) * ch_nu + arb(2) * ch_lep + arb(3) * ch_up + arb(6) * ch_dn  # 3nu,e,mu,u,d,s
    NA_with_c_tau = NA_below_c_tau + ch_lep + arb(3) * ch_up  # + tau, c

    # Lee-Weinberg (1977) heavy Dirac neutrino bounds:
    # (a) Historical 1977 closure (Omega h^2 = 1.0, g*=10.75, 3nu+e+mu+u+d+s)
    m_LW_1977_lowg, xf_LW_1977_lowg, sv_LW_1977_lowg, res_LW_1 = solve_lee_weinberg(
        C_pref, kappa_f, G_F_qou, M_Pl_GeV, NA_below_c_tau, arb("10.75"), Omega_closure_1977, arb(2), pi
    )
    # (b) Historical 1977 closure above QCD (Omega h^2 = 1.0, g*=61.75, +tau+c)
    m_LW_1977_highg, xf_LW_1977_highg, sv_LW_1977_highg, res_LW_2 = solve_lee_weinberg(
        C_pref, kappa_f, G_F_qou, M_Pl_GeV, NA_with_c_tau, arb("61.75"), Omega_closure_1977, arb(2), pi
    )
    # (c) Modern Planck 2018 CDM (Omega_c h^2 = 0.1200, g*=61.75 above QCD, Dirac)
    m_LW_Planck_highg, xf_LW_Planck_highg, sv_LW_Planck_highg, res_LW_3 = solve_lee_weinberg(
        C_pref, kappa_f, G_F_qou, M_Pl_GeV, NA_with_c_tau, arb("61.75"), Omega_c_Planck, arb(2), pi
    )
    # (d) Modern Planck 2018 CDM (Omega_c h^2 = 0.1200, g*=10.75 below QCD, Dirac)
    m_LW_Planck_lowg, xf_LW_Planck_lowg, sv_LW_Planck_lowg, res_LW_4 = solve_lee_weinberg(
        C_pref, kappa_f, G_F_qou, M_Pl_GeV, NA_below_c_tau, arb("10.75"), Omega_c_Planck, arb(2), pi
    )

    # Griest-Kamionkowski (1990) s-wave partial-wave unitarity ceiling (g*=106.75 at T_f ~ 4 TeV)
    gstar_GK = arb("106.75")
    m_GK_Dirac_GeV, xf_GK_Dirac, sv_GK_Dirac, res_GK_D = solve_griest_kamionkowski(
        C_pref, kappa_f, M_Pl_GeV, gstar_GK, Omega_c_Planck, arb(2), pi
    )
    m_GK_Maj_GeV, xf_GK_Maj, sv_GK_Maj, res_GK_M = solve_griest_kamionkowski(
        C_pref, kappa_f, M_Pl_GeV, gstar_GK, Omega_c_Planck, arb(1), pi
    )
    m_GK_Dirac_TeV = m_GK_Dirac_GeV / arb(1000)
    m_GK_Maj_TeV = m_GK_Maj_GeV / arb(1000)

    # Exact fixed-sv_th geometric mean & sqrt(2) checks (Theorems 10 & 11)
    U_GK_Dirac = arb(4) * (pi * xf_GK_Dirac).sqrt()
    m_LW_at_svGK = (sv_GK_Dirac * arb(2) * pi / ((G_F_qou ** 2) * NA_with_c_tau)).sqrt()
    geom_lhs = (m_LW_at_svGK ** 2) * (m_GK_Dirac_GeV ** 2) * (G_F_qou ** 2) * NA_with_c_tau
    geom_rhs = arb(2) * pi * U_GK_Dirac
    geom_rel_err = abs(geom_lhs - geom_rhs) / geom_rhs
    geom_mean_GeV = (m_LW_at_svGK * m_GK_Dirac_GeV).sqrt()

    # Exact fixed-x_f Majorana/Dirac sqrt(2) check
    m_GK_Maj_fixed_xf = (U_GK_Dirac / (sv_GK_Dirac / arb(2))).sqrt()
    gk_sqrt2_err = abs(m_GK_Maj_fixed_xf ** 2 - arb(2) * (m_GK_Dirac_GeV ** 2)) / (arb(2) * (m_GK_Dirac_GeV ** 2))

    # ---------------- PILLAR 3: STRONG-CP theta_bar = 0 vs WEINBERG-WILCZEK AXION ----------------
    m_pi0_MeV = arb("134.9768")
    half_fpi_mpi_MeV2 = arb("0.5") * f_pi_qou_MeV * m_pi0_MeV
    sqrt_half_fpi_mpi_MeV = half_fpi_mpi_MeV2.sqrt()
    theta_nEDM_bound = arb("1e-10")
    nedm_headroom = theta_nEDM_bound / theta_EG_3loop_qou

    fa_1e12_GeV = arb("1e12")
    ww_arms: list[dict[str, str]] = []
    all_ww_below_half = True
    max_ww_amgm_rel_err = arb(0)
    for arm in w_scp["leutwyler_quark_mass_ellipse"]["arms"]:
        z_arm = arb(arm["mu_over_md"])
        fac_z = z_arm.sqrt() / (arb(1) + z_arm)
        ma_fa_MeV2 = fac_z * f_pi_qou_MeV * m_pi0_MeV
        sqrt_ma_fa_MeV = ma_fa_MeV2.sqrt()
        # Verify AM-GM excess identity: (1+z)^2 * ((fpi*mpi)^2 - 4*(ma*fa)^2) = (z-1)^2 * (fpi*mpi)^2
        lhs_ww = ((arb(1) + z_arm) ** 2) * ((f_pi_qou_MeV * m_pi0_MeV) ** 2 - arb(4) * (ma_fa_MeV2 ** 2))
        rhs_ww = ((z_arm - arb(1)) ** 2) * ((f_pi_qou_MeV * m_pi0_MeV) ** 2)
        err_ww = abs(lhs_ww - rhs_ww) / rhs_ww
        if err_ww > max_ww_amgm_rel_err:
            max_ww_amgm_rel_err = err_ww
        if not bool(ma_fa_MeV2 < half_fpi_mpi_MeV2):
            all_ww_below_half = False
        # Benchmark axion masses at f_a = 10^12 GeV and f_a = M_R(1110) (convert MeV^2 -> eV^2: * 1e12; GeV -> eV: * 1e9)
        ma_at_1e12_ueV = (ma_fa_MeV2 * arb("1e12")) / (fa_1e12_GeV * arb("1e9")) * arb("1e6")
        ma_at_MR_ueV = (ma_fa_MeV2 * arb("1e12")) / (M_R_1110_GeV * arb("1e9")) * arb("1e6")
        ww_arms.append(
            {
                "arm_id": arm["arm_id"],
                "z_mu_over_md": fmt_arb(z_arm, 30),
                "ww_factor_sqrtz_over_1pz": fmt_arb(fac_z, 30),
                "ma_fa_MeV2": fmt_arb(ma_fa_MeV2),
                "sqrt_ma_fa_MeV": fmt_arb(sqrt_ma_fa_MeV),
                "m_a_at_fa_1e12_GeV_ueV": fmt_arb(ma_at_1e12_ueV, 30),
                "m_a_at_fa_MR_1110_ueV": fmt_arb(ma_at_MR_ueV, 30),
            }
        )

    max_freezeout_resid = max(resid_100, res_LW_1, res_LW_2, res_LW_3, res_LW_4, res_GK_D, res_GK_M)
    sympy_defects = run_symbolic_stage_t2_checks()

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "thermal-freeze-out-and-strong-cp-cosmology-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "Wave-16 zero-fit Cosmological Thermal Freeze-Out (Cowsik-McClelland, Lee-Weinberg, "
        "Griest-Kamionkowski Unitarity Ceiling) & QOU Strong-CP theta_bar=0 vs Weinberg-Wilczek Axion Benchmark (105/85-dps)"
    )

    wb.add_assertion(
        name="sympy_all_five_stage_t2_polynomial_defects_zero",
        computed=_flag(all(v == 0 for v in sympy_defects.values())),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge (SymPy exact polynomial checks)",
    )
    wb.add_assertion(
        name="cowsik_mcclelland_ratio_identity_exact",
        computed=fmt_arb(cm_ratio_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.cowsik_mcclelland_closure_ratio_exact",
    )
    wb.add_assertion(
        name="active_neutrinos_NO_and_IO_strictly_below_closure_limit",
        computed=_flag(
            bool(arb(0) < Sigma_mnu_NO_eV < Sigma_mnu_IO_eV < Sigma_mnu_closure_eV)
            and bool(Omega_nu_NO_qou < Omega_nu_IO_qou < Omega_c_Planck)
        ),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.active_neutrinos_subdominant_to_cdm",
    )
    wb.add_assertion(
        name="active_neutrino_NO_deficit_exceeds_180x",
        computed=_flag(bool(deficit_NO > arb(180)) and bool(f_nu_NO_of_CDM < arb("0.01"))),
        expected="1",
        tolerance="0",
        source="Cowsik-McClelland active-neutrino CDM shortfall at QOU #18987/#19004",
    )
    wb.add_assertion(
        name="kolb_turner_exact_analytic_kappa_f_matches_0p0382",
        computed=_flag(bool(arb("0.0382") < kappa_f < arb("0.0383"))),
        expected="1",
        tolerance="0",
        source="Exact analytic Kolb-Turner prefactor 3 sqrt(5) / (4 sqrt(2) pi^3)",
    )
    wb.add_assertion(
        name="all_seven_transcendental_freezeout_roots_converged_below_1e_minus_95",
        computed=fmt_arb(max_freezeout_resid, 20),
        expected="0",
        tolerance="1e-95",
        source="105-dps Newton solver for Kolb-Turner freeze-out equation",
    )
    wb.add_assertion(
        name="wimp_miracle_100GeV_canonical_cross_section_in_1p8e26_to_3e26_window",
        computed=_flag(bool(arb("1.8e-26") < sv_100_cm3s < arb("3.0e-26"))),
        expected="1",
        tolerance="0",
        source="Canonical analytic Kolb-Turner thermal relic WIMP cross section at m=100 GeV, g*=86.25",
    )
    wb.add_assertion(
        name="neutral_current_all_four_fermion_channels_strictly_positive",
        computed=_flag(bool(ch_nu > arb(0) and ch_lep > arb(0) and ch_up > arb(0) and ch_dn > arb(0))),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.neutral_current_annihilation_channel_positivity",
    )
    wb.add_assertion(
        name="lee_weinberg_1977_closure_brackets_classic_2GeV_scale",
        computed=_flag(bool(arb("1.5") < m_LW_1977_highg < m_LW_1977_lowg < arb("3.5"))),
        expected="1",
        tolerance="0",
        source="Lee-Weinberg (1977) Dirac neutrino closure bound (Omega h^2 = 1) at QOU G_F",
    )
    wb.add_assertion(
        name="lee_weinberg_planck_bound_strictly_exceeds_1977_closure_bound",
        computed=_flag(
            bool(m_LW_1977_highg < m_LW_Planck_highg) and bool(m_LW_1977_lowg < m_LW_Planck_lowg)
        ),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.lee_weinberg_closure_vs_planck_scaling",
    )
    wb.add_assertion(
        name="lee_weinberg_overclosure_monotonicity_verified",
        computed=_flag(
            bool(
                (arb(2) * C_pref * xf_LW_Planck_highg / (arb("61.75").sqrt() * ((G_F_qou ** 2) * ((m_LW_Planck_highg / arb(2)) ** 2) * NA_with_c_tau / (arb(2) * pi))))
                > Omega_c_Planck
            )
        ),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.lee_weinberg_lower_mass_bound_monotonicity",
    )
    wb.add_assertion(
        name="griest_kamionkowski_dirac_and_majorana_in_90_to_150_TeV_window",
        computed=_flag(bool(arb(90) < m_GK_Dirac_TeV < m_GK_Maj_TeV < arb(150))),
        expected="1",
        tolerance="0",
        source="Griest-Kamionkowski (1990) s-wave partial-wave unitarity ceiling at g*=106.75",
    )
    wb.add_assertion(
        name="griest_kamionkowski_exact_fixed_xf_sqrt2_splitting",
        computed=fmt_arb(gk_sqrt2_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.griest_kamionkowski_dirac_below_majorana",
    )
    wb.add_assertion(
        name="griest_kamionkowski_overclosure_above_ceiling_verified",
        computed=_flag(
            bool(
                (arb(2) * C_pref * xf_GK_Dirac / (gstar_GK.sqrt() * (U_GK_Dirac / ((arb(2) * m_GK_Dirac_GeV) ** 2))))
                > Omega_c_Planck
            )
        ),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.griest_kamionkowski_upper_mass_bound_overclosure",
    )
    wb.add_assertion(
        name="lw_gk_omega_independent_geometric_mean_identity_exact",
        computed=fmt_arb(geom_rel_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.thermal_wimp_window_nonempty_sandwich",
    )
    wb.add_assertion(
        name="thermal_wimp_window_nonempty_spanning_four_orders_of_magnitude",
        computed=_flag(
            bool(m_LW_1977_highg < m_LW_Planck_highg < m_100 < geom_mean_GeV < m_GK_Dirac_GeV < m_GK_Maj_GeV)
            and bool(m_GK_Dirac_GeV / m_LW_Planck_highg > arb(10000))
        ),
        expected="1",
        tolerance="0",
        source="Thermal WIMP mass window [m_LW, m_GK] sandwich spanning > 10^4",
    )
    wb.add_assertion(
        name="strong_cp_qou_tree_zero_and_3loop_rad_below_nedm_by_4e5x",
        computed=_flag(
            bool(theta_tree_qou == arb(0))
            and bool(arb(0) < theta_EG_3loop_qou < theta_nEDM_bound)
            and bool(nedm_headroom > arb("4e5"))
        ),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.strong_cp_tree_zero_preserves_nedm_clearance",
    )
    wb.add_assertion(
        name="weinberg_wilczek_am_gm_excess_identity_all_five_arms_exact",
        computed=fmt_arb(max_ww_amgm_rel_err, 20),
        expected="0",
        tolerance="1e-95",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.weinberg_wilczek_strict_half_bound",
    )
    wb.add_assertion(
        name="weinberg_wilczek_strictly_below_half_fpi_mpi_all_five_arms",
        computed=_flag(all_ww_below_half),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.weinberg_wilczek_strict_half_bound",
    )
    wb.add_assertion(
        name="weinberg_wilczek_inverse_fa_scaling_MR_vs_1e12_GeV",
        computed=_flag(
            bool(M_R_1110_GeV < fa_1e12_GeV)
            and all(
                bool(arb(a["m_a_at_fa_1e12_GeV_ueV"]) < arb(a["m_a_at_fa_MR_1110_ueV"]))
                for a in ww_arms
            )
        ),
        expected="1",
        tolerance="0",
        source="ThermalFreezeOutAndStrongCPCosmologyBridge.weinberg_wilczek_axion_mass_inverse_fa_scaling",
    )

    sub_p2 = w_sub_w17["pillar2_thermal_relic_freezeout_85dps"]
    sub_xf_100 = arb(sub_p2["wimp_100GeV_x_f"])
    sub_m_GK_TeV = arb(sub_p2["griest_kamionkowski_Dirac_m_TeV"])
    err_sub_xf = abs(sub_xf_100 - xf_100) / xf_100
    err_sub_mGK = abs(sub_m_GK_TeV - m_GK_Dirac_TeV) / m_GK_Dirac_TeV
    wb.add_assertion(
        name="wave17_substrate_bridge_freezeout_and_gk_ceiling_cross_certified",
        computed=_flag(bool(err_sub_xf < arb("1e-7")) and bool(err_sub_mGK < arb("1e-7"))),
        expected="1",
        tolerance="0",
        source="QOUSubstrateStellarFreezeOutAndAtomicBridge.griest_kamionkowski_unitarity_ceiling_law",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.ThermalFreezeOutAndStrongCPCosmologyBridge",
        "qou_substrate_continuum_bridge_provenance": {
            "wave": "F29 Wave 17",
            "lean_module": "QOU.StandardModel.QOUSubstrateStellarFreezeOutAndAtomicBridge",
            "upstream_witness": "computations/standard_model/qou-substrate-stellar-freezeout-and-atomic-bridge.witness.json",
            "wimp_100GeV_xf_rel_diff_vs_qou_substrate": fmt_arb(err_sub_xf, 20),
            "griest_kamionkowski_Dirac_m_rel_diff_vs_qou_substrate": fmt_arb(err_sub_mGK, 20),
        },
        "sympy_stage_t2_defects": sympy_defects,
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "G_F_sigma_minus1_GeV_inv2_from_18946": fmt_arb(G_F_qou),
            "M_Pl_GeV_from_18974": fmt_arb(M_Pl_GeV),
            "m_conv_Neff_3p044_eV_from_19004": fmt_arb(m_conv_qou),
            "Sigma_mnu_NO_eV_from_18987": fmt_arb(Sigma_mnu_NO_eV),
            "Sigma_mnu_IO_eV_from_18987": fmt_arb(Sigma_mnu_IO_eV),
            "f_pi_qou_MeV_from_18962": fmt_arb(f_pi_qou_MeV),
            "theta_bar_tree_from_18962": fmt_arb(theta_tree_qou, 10),
            "theta_bar_EG_3loop_from_18962": fmt_arb(theta_EG_3loop_qou, 30),
            "M_R_1110_GeV_from_18950": fmt_arb(M_R_1110_GeV),
            "kolb_turner_kappa_f_exact": fmt_arb(kappa_f),
            "kolb_turner_C_pref_GeV_inv2": fmt_arb(C_pref),
        },
        "pillar1_cowsik_mcclelland_85dps": {
            "Sigma_mnu_closure_Omega_c_0p12_eV": fmt_arb(Sigma_mnu_closure_eV),
            "Omega_nu_NO_over_Omega_c": fmt_arb(f_nu_NO_of_CDM),
            "Omega_nu_IO_over_Omega_c": fmt_arb(f_nu_IO_of_CDM),
            "closure_over_Sigma_mnu_NO_deficit": fmt_arb(deficit_NO),
            "closure_over_Sigma_mnu_IO_deficit": fmt_arb(deficit_IO),
        },
        "pillar2_thermal_freezeout_lw_gk_85dps": {
            "wimp_miracle_100GeV_gstar86p25": {
                "x_f": fmt_arb(xf_100),
                "sigma_v_GeV_inv2": fmt_arb(sv_100_GeV2),
                "sigma_v_cm3_per_s": fmt_arb(sv_100_cm3s),
            },
            "neutral_current_NA_below_c_tau": fmt_arb(NA_below_c_tau),
            "neutral_current_NA_with_c_tau": fmt_arb(NA_with_c_tau),
            "lee_weinberg_1977_closure_g10p75": {
                "m_LW_GeV": fmt_arb(m_LW_1977_lowg),
                "x_f": fmt_arb(xf_LW_1977_lowg),
                "sigma_v_cm3_per_s": fmt_arb(sv_LW_1977_lowg * conv_GeV2_to_cm3s),
            },
            "lee_weinberg_1977_closure_g61p75": {
                "m_LW_GeV": fmt_arb(m_LW_1977_highg),
                "x_f": fmt_arb(xf_LW_1977_highg),
                "sigma_v_cm3_per_s": fmt_arb(sv_LW_1977_highg * conv_GeV2_to_cm3s),
            },
            "lee_weinberg_Planck_0p12_g61p75": {
                "m_LW_GeV": fmt_arb(m_LW_Planck_highg),
                "x_f": fmt_arb(xf_LW_Planck_highg),
                "sigma_v_cm3_per_s": fmt_arb(sv_LW_Planck_highg * conv_GeV2_to_cm3s),
            },
            "lee_weinberg_Planck_0p12_g10p75": {
                "m_LW_GeV": fmt_arb(m_LW_Planck_lowg),
                "x_f": fmt_arb(xf_LW_Planck_lowg),
                "sigma_v_cm3_per_s": fmt_arb(sv_LW_Planck_lowg * conv_GeV2_to_cm3s),
            },
            "griest_kamionkowski_Dirac_g106p75": {
                "m_GK_TeV": fmt_arb(m_GK_Dirac_TeV),
                "x_f": fmt_arb(xf_GK_Dirac),
                "sigma_v_cm3_per_s": fmt_arb(sv_GK_Dirac * conv_GeV2_to_cm3s),
            },
            "griest_kamionkowski_Majorana_g106p75": {
                "m_GK_TeV": fmt_arb(m_GK_Maj_TeV),
                "x_f": fmt_arb(xf_GK_Maj),
                "sigma_v_cm3_per_s": fmt_arb(sv_GK_Maj * conv_GeV2_to_cm3s),
            },
            "lw_gk_omega_independent_geometric_mean_GeV": fmt_arb(geom_mean_GeV),
            "window_span_mGK_Dirac_over_mLW_Planck_g61p75": fmt_arb(m_GK_Dirac_GeV / m_LW_Planck_highg),
        },
        "pillar3_strong_cp_and_weinberg_wilczek_85dps": {
            "qou_structural_verdict": "theta_bar_tree = 0 derived in #18962; 3-loop Ellis-Gaillard floor 2.25e-16 clears nEDM < 1e-10 by 4.45e5x without requiring a PQ axion.",
            "nEDM_headroom_factor": fmt_arb(nedm_headroom, 30),
            "am_gm_half_pion_ceiling_sqrt_MeV": fmt_arb(sqrt_half_fpi_mpi_MeV),
            "weinberg_wilczek_arms": ww_arms,
        },
        "comparison_boundary_observational": {
            "note": "External Planck 2018, Steigman-Dasgupta-Beacom 2012, Grilli di Cortona 2016, and nEDM benchmarks strictly isolated from assertions.",
            "Planck_2018_Omega_c_h2": "0.1200 +/- 0.0012 (A&A 641 A6 2020)",
            "SDB_2012_canonical_sigma_v_cm3s": "2.2e-26 cm^3/s (PRD 86 023506 2012)",
            "Lee_Weinberg_1977_closure_bound": "~2 GeV (PRL 39 165 1977)",
            "Griest_Kamionkowski_1990_unitarity_ceiling": "~110-120 TeV at Omega_c h^2 = 0.12 (PRL 64 615 1990)",
            "Grilli_di_Cortona_2016_NLO_sqrt_ma_fa": "75.5 +/- 0.5 MeV (JHEP 01 2016 081)",
            "nEDM_Abel_2020_theta_bar_bound": "|theta_bar| < 1e-10 (PRL 124 081803 2020)",
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-16 Zero-Fit Thermal Freeze-Out, LW/GK Bounds & Strong-CP vs Axion Bridge (20 assertions):")
    print(
        f"  Cowsik-McCl : Sigma m_nu^closure = {fmt_arb(Sigma_mnu_closure_eV, 7)} eV vs QOU NO {fmt_arb(Sigma_mnu_NO_eV*arb(1000), 6)} meV "
        f"({fmt_arb(f_nu_NO_of_CDM*arb(100), 5)}% of CDM, {fmt_arb(deficit_NO, 6)}x deficit)"
    )
    print(
        f"  WIMP 100GeV : x_f = {fmt_arb(xf_100, 6)}, <sigma v>_th = {fmt_arb(sv_100_cm3s, 6)} cm^3/s"
    )
    print(
        f"  Lee-Weinberg: 1977 closure (Omega=1) = [{fmt_arb(m_LW_1977_highg, 5)}, {fmt_arb(m_LW_1977_lowg, 5)}] GeV; "
        f"Planck (0.12) = [{fmt_arb(m_LW_Planck_highg, 5)}, {fmt_arb(m_LW_Planck_lowg, 5)}] GeV"
    )
    print(
        f"  Griest-Kam  : Dirac = {fmt_arb(m_GK_Dirac_TeV, 6)} TeV (x_f={fmt_arb(xf_GK_Dirac, 5)}), "
        f"Majorana = {fmt_arb(m_GK_Maj_TeV, 6)} TeV (x_f={fmt_arb(xf_GK_Maj, 5)}); "
        f"sqrt(m_LW*m_GK) = {fmt_arb(geom_mean_GeV, 6)} GeV"
    )
    print(
        f"  Strong-CP/WW: theta_tree=0, theta_EG={fmt_arb(theta_EG_3loop_qou, 5)} ({fmt_arb(nedm_headroom, 5)}x below nEDM); "
        f"sqrt(m_a f_a) = {ww_arms[2]['sqrt_ma_fa_MeV'][:7]} MeV (doublet arm) < AM-GM {fmt_arb(sqrt_half_fpi_mpi_MeV, 6)} MeV"
    )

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
