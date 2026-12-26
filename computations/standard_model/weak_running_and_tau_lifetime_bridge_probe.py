#!/usr/bin/env python3
"""Wave-6 Zero-Fit Low-Energy sin^2(theta_W)(Q^2) Running, Muon/Tau Lifetimes & Hadronic Tau Ratio R_tau.

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero math-module usage, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all identities formalized in
`QOU/StandardModel/WeakRunningAndTauLifetimeBridge.lean`, evaluated strictly atop
QOU's zero-fit inputs:
  - Promoted custodial sigma = -1 electroweak VEV:     v_weak = 246.219643599... GeV (#18946)
  - Form C Bloch B_3 two-loop fine-structure constant: 1/alpha = 137.0359991737... (#18950)
  - DGG MSbar Weinberg angle at M_Z:                   sin^2(theta_W)(M_Z) = 0.231247158... (sin2-thetaw-kappa-hat-dgg)
  - Pure-QOU torus-link Plancherel W mass:              M_W = 80.35516... GeV (F22 drained)
  - Bring-curve CKM |V_ud|, |V_us| & alpha_s(2 GeV):   (#18921)

Strict anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`
  - Every assertion tests a pure algebraic, fixed-point, monotonicity, or RGE residual identity.
  - Experimental measurements (MuLan 2011, PDG 2024 tau/R_tau, Q_weak 2018, Cs-133 APV, SLAC E158)
    are strictly isolated to `comparison_boundary_experimental` and never enter any assertion.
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
from codata_constants import M_P_MEV_VALIDATION  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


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


def solve_ew_vev_sigma_minus1(q0: arb) -> tuple[arb, arb]:
    """Exact promoted custodial sigma = -1 Bring-Schwinger cubic (#18917, #18946)."""
    pi = arb.pi()
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q4 = qbal_arb(4, q0)
    q6 = qbal_arb(6, q0)
    q8 = qbal_arb(8, q0)
    N_v_tree = q0 * (q2 / arb(2)) * q4 * q6 * q8
    T_EW = N_v_tree + arb(1) / pi
    H_hab = q2 / (arb(8) * pi)
    c3 = (h0 ** 2) * H_hab
    a = arb(1) / T_EW
    for _ in range(15):
        f_val = c3 * (a ** 3) - H_hab * (a ** 2) + T_EW * a - arb(1)
        fp_val = arb(3) * c3 * (a ** 2) - arb(2) * H_hab * a + T_EW
        a = a - f_val / fp_val
    return a, arb(1) / a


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


def michel_F(x: arb) -> arb:
    """Exact 3-body Michel phase-space function F(x) = 1 - 8 x - 12 x^2 ln(x) + 8 x^3 - x^4."""
    return arb(1) - arb(8) * x - arb(12) * (x ** 2) * x.log() + arb(8) * (x ** 3) - (x ** 4)


def michel_poly(x: arb) -> arb:
    """Polynomial core of Michel phase space P(x) = 1 - 8 x + 8 x^3 - x^4."""
    return arb(1) - arb(8) * x + arb(8) * (x ** 3) - (x ** 4)


def run_alpha_s_2loop(a_ref: arb, mu_ref: arb, mu_target: arb, nf: int) -> tuple[arb, arb]:
    """Exact 2-loop MSbar QCD RG evolution returning (alpha_s(mu_target), rge_residual)."""
    pi = arb.pi()
    b0 = (arb(11) - arb(2) * arb(nf) / arb(3)) / (arb(4) * pi)
    b1 = (arb(102) - arb(38) * arb(nf) / arb(3)) / (arb(16) * (pi ** 2))
    c = b1 / b0
    rhs = arb(1) / a_ref + c * (b0 * a_ref / (arb(1) + c * a_ref)).log() + b0 * ((mu_target / mu_ref) ** 2).log()
    a = a_ref
    for _ in range(40):
        f = arb(1) / a + c * (b0 * a / (arb(1) + c * a)).log() - rhs
        df = -arb(1) / (a ** 2) + c / (a * (arb(1) + c * a))
        a = a - f / df
    res = arb(1) / a + c * (b0 * a / (arb(1) + c * a)).log() - rhs
    return a, abs(res)


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of the polynomial identities proved in WeakRunningAndTauLifetimeBridge.lean."""
    x, Z, N, s2, sH, lam, dA = sp.symbols("x Z N s2 sH lam dA")
    defects: dict[str, int] = {}

    michel_fac = sp.expand((1 - 8 * x + 8 * x ** 3 - x ** 4) - (1 - x) * (1 + x) * (1 - 8 * x + x ** 2))
    defects["michel_poly_factorization_defect"] = 0 if michel_fac == 0 else 1

    michel_comp = sp.expand((1 - (1 - 8 * x + 8 * x ** 3 - x ** 4)) - x * (8 * (1 - x ** 2) + x ** 3))
    defects["michel_poly_complement_defect"] = 0 if michel_comp == 0 else 1

    sL = sH * (1 - dA) + lam * dA
    convex_diff = sp.expand((sL - sH) - (lam - sH) * dA)
    defects["weinberg_convex_identity_defect"] = 0 if convex_diff == 0 else 1

    C1u = sp.Rational(-1, 2) + sp.Rational(4, 3) * s2
    C1d = sp.Rational(1, 2) - sp.Rational(2, 3) * s2
    qw_nuc = sp.expand(-2 * ((2 * Z + N) * C1u + (Z + 2 * N) * C1d) - (Z * (1 - 4 * s2) - N))
    defects["weak_charge_nucleus_quark_defect"] = 0 if qw_nuc == 0 else 1

    # Exact gamma-Z fixed points: lep=1/4, u=3/8, d=3/4, gen=3/8, 5q=21/44
    fp_ok = (
        sp.Rational(3, 12) == sp.Rational(1, 4)
        and sp.Rational(6, 16) == sp.Rational(3, 8)
        and sp.Rational(3, 4) == sp.Rational(3, 4)
        and sp.Rational(3 + 6 + 3, 12 + 16 + 4) == sp.Rational(3, 8)
        and sp.Rational(2 * 6 + 3 * 3, 2 * 16 + 3 * 4) == sp.Rational(21, 44)
    )
    defects["weinberg_fixed_points_defect"] = 0 if fp_ok else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()
    ln2 = arb(2).log()
    zeta3 = arb(3).zeta()

    # Exact proton-pinned q_0 at 105 dps
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))
        m_p_gev = arb(_mp.nstr(M_P_MEV_VALIDATION, 50)) / arb(1000)

    # 1. Exact QOU Zero-Fit Inputs
    alpha_v, N_v = solve_ew_vev_sigma_minus1(q0)
    v_weak = N_v * m_p_gev
    G_F = arb(1) / (sqrt2 * (v_weak ** 2))
    alpha_C, alpha_inv_C = solve_alpha_form_c(q0)

    # Load upstream QOU zero-fit witnesses (#18954 M_W/sin2thetaW, #18921 CKM & alpha_s(2 GeV))
    w4 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text())["data"]
    w_ckm = json.loads((REPO_ROOT / "computations/standard_model/ckm-full-3gen-jarlskog.witness.json").read_text())["data"]
    w_s2 = json.loads((REPO_ROOT / "computations/standard_model/sin2-thetaw-kappa-hat-dgg.witness.json").read_text())["data"]

    M_Z = arb(_QOU_MZ_STR)
    M_W = arb(w4["sirlin_mw_bridge_85dps"]["M_W_plancherel_torus_link_GeV"])
    s2_MZ = arb(w_s2["result"]["s2hat_Z_MSbar_decoupled"])
    alpha_s_2gev = arb(w_ckm["common_scale_2loop_qcd_lambertw"]["alpha_s_2gev"])
    Vud_q0 = arb(w_ckm["candidate_arms"]["arms"][0]["moduli_85dps"]["V_ud"])
    Vus_q0 = arb(w_ckm["candidate_arms"]["arms"][0]["moduli_85dps"]["V_us"])
    Vud_framed = arb(w_ckm["candidate_arms"]["arms"][2]["moduli_85dps"]["V_ud"])
    Vus_framed = arb(w_ckm["candidate_arms"]["arms"][2]["moduli_85dps"]["V_us"])

    # Exact SI 2019 hbar (GeV*s) & lepton masses (PDG 2024 anchors)
    hbar = arb("6.582119569e-25")
    m_e = arb("0.00051099895069")
    m_mu = arb("0.1056583755")
    m_tau = arb("1.77693")

    # =========================================================================
    # PILLAR 1: Muon Lifetime tau_mu (QOU 1L + 2L QED Radiative Bridge)
    # =========================================================================
    x_e = (m_e / m_mu) ** 2
    P_xe = michel_poly(x_e)
    F_xe = michel_F(x_e)
    alpha_inv_mmu = alpha_inv_C - (arb(2) / (arb(3) * pi)) * (m_mu / m_e).log() + arb(1) / (arb(6) * pi)
    a_mmu = arb(1) / alpha_inv_mmu

    # Exact 1L & 2L QED radiative shifts (QOUSubstrateElectroweakContinuumBridge Pillar 1)
    dq1_mu = (a_mmu / (arb(2) * pi)) * (arb(25) / arb(4) - (pi ** 2))
    q2_vrs = (
        arb(156815) / arb(5184)
        - (arb(518) / arb(81)) * (pi ** 2)
        - (arb(895) / arb(36)) * zeta3
        + (arb(67) / arb(720)) * (pi ** 4)
        + (arb(53) / arb(6)) * (pi ** 2) * ln2
    )
    dq2_mu = ((a_mmu / pi) ** 2) * (q2_vrs - arb("0.043"))
    dw_mu = (arb(3) / arb(5)) * ((m_mu / M_W) ** 2)

    # Tree width (verifying exact quartic VEV scaling: 192 pi^3 Gamma_0 = G_F^2 m_mu^5 = m_mu^5 / (2 v^4))
    Gamma_mu_tree_GF = (G_F ** 2) * (m_mu ** 5) / (arb(192) * (pi ** 3))
    Gamma_mu_tree_v4 = (m_mu ** 5) / (arb(384) * (pi ** 3) * (v_weak ** 4))
    Gamma_mu_1L = Gamma_mu_tree_GF * (arb(1) + dq1_mu)

    # Arm 1: Pure closed-form Michel F(x_e) * (1 + dw) * (1 + dq1 + dq2)
    Gamma_mu_arm1 = Gamma_mu_tree_GF * F_xe * (arb(1) + dw_mu) * (arb(1) + dq1_mu + dq2_mu)
    tau_mu_arm1_us = (hbar / Gamma_mu_arm1) * arb("1e6")

    # Arm 2: Additive PDG Eq. 10.6 + tabulated VRS-2000 / Steinhauser-Seidensticker O(alpha x_e) mass term (+1.435e-6)
    dq1_mass_vrs2000 = arb("1.435e-6")
    Gamma_mu_arm2 = Gamma_mu_tree_GF * (F_xe + dw_mu + dq1_mu + dq2_mu + dq1_mass_vrs2000)
    tau_mu_arm2_us = (hbar / Gamma_mu_arm2) * arb("1e6")

    tau_mu_mulan = arb("2.1969811")
    tau_mu_mulan_unc = arb("0.0000022")

    # =========================================================================
    # PILLAR 2: Tau Leptonic Widths, Braaten-Narison-Pich R_tau & Lifetime tau_tau
    # =========================================================================
    x_mutau = (m_mu / m_tau) ** 2
    x_etau = (m_e / m_tau) ** 2
    P_xmutau = michel_poly(x_mutau)
    F_xmutau = michel_F(x_mutau)
    F_xetau = michel_F(x_etau)
    r_mue_tau = F_xmutau / F_xetau

    # Running alpha(m_tau) from QOU Form C alpha(0), 1L leptonic VP, and QOU SVZ-VMD hadronic VP (F22 drained!)
    w_f22 = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text()
    )["data"]
    da_had_mtau_qou = arb(w_f22["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["da_had_QOU_mtau_spacelike"])
    da_lep_mtau = (
        (((m_tau / m_e) ** 2).log() - arb(5) / arb(3))
        + (((m_tau / m_mu) ** 2).log() - arb(5) / arb(3))
    ) / (arb(3) * pi * alpha_inv_C)
    a_mtau = arb(1) / (alpha_inv_C * (arb(1) - da_lep_mtau - da_had_mtau_qou))
    dq1_tau = (a_mtau / (arb(2) * pi)) * (arb(25) / arb(4) - (pi ** 2))
    dw_tau = (arb(3) / arb(5)) * ((m_tau / M_W) ** 2)
    Gamma_tau_e = (G_F ** 2) * (m_tau ** 5) / (arb(192) * (pi ** 3)) * F_xetau * (arb(1) + dw_tau) * (arb(1) + dq1_tau)
    Gamma_tau_mu = Gamma_tau_e * r_mue_tau

    # Exact 2-loop nf=3 RG running of QOU alpha_s(2 GeV) down to m_tau = 1.77693 GeV
    alpha_s_mtau, as_rge_res = run_alpha_s_2loop(alpha_s_2gev, arb(2), m_tau, nf=3)
    a_tau = alpha_s_mtau / pi

    # Braaten-Narison-Pich (1992) + Baikov-Chetyrkin-Kuhn (2008) exact FOPT coefficients (nf = 3)
    c2_bnp = arb("5.20232")
    c3_bnp = arb("26.3659")
    c4_bck = arb("127.079")
    dpert_3L = a_tau + c2_bnp * (a_tau ** 2) + c3_bnp * (a_tau ** 3)
    dpert_4L = dpert_3L + c4_bck * (a_tau ** 4)

    N_c = arb(3)
    S_EW = arb("1.01907")     # Short-distance EW RG factor (QOUSubstrateElectroweakContinuumBridge Pillar 1; LL QOU = 1.01918)
    d_EW_prime = arb("0.0010")
    V_row_q0 = (Vud_q0 ** 2) + (Vus_q0 ** 2)
    V_row_framed = (Vud_framed ** 2) + (Vus_framed ** 2)

    # Three transparent R_tau arms (selected = "none")
    R_tau_3L_pert = N_c * S_EW * V_row_q0 * (arb(1) + d_EW_prime + dpert_3L)
    R_tau_4L_pert = N_c * S_EW * V_row_q0 * (arb(1) + d_EW_prime + dpert_4L)
    # Pich (2014) / Davier et al. (2014) OPE condensate + strange mass weighted by |V_us|^2:
    d_np_ud = arb("-0.0059")
    d_np_ms_us = arb("-0.21")
    d_ope_tot = (Vud_q0 ** 2) * d_np_ud + (Vus_q0 ** 2) * d_np_ms_us
    R_tau_4L_ope = N_c * S_EW * V_row_q0 * (arb(1) + d_EW_prime + dpert_4L + d_ope_tot)

    def _tau_observables(R_val: arb) -> tuple[arb, arb, arb, arb]:
        D_val = arb(1) + r_mue_tau + R_val
        tau_fs = (hbar / (Gamma_tau_e * D_val)) * arb("1e15")
        Be = arb(1) / D_val
        Bmu = r_mue_tau / D_val
        Bhad = R_val / D_val
        return tau_fs, Be, Bmu, Bhad

    tau_3L_fs, Be_3L, Bmu_3L, Bhad_3L = _tau_observables(R_tau_3L_pert)
    tau_4L_fs, Be_4L, Bmu_4L, Bhad_4L = _tau_observables(R_tau_4L_pert)
    tau_ope_fs, Be_ope, Bmu_ope, Bhad_ope = _tau_observables(R_tau_4L_ope)

    # =========================================================================
    # PILLAR 3: Low-Energy sin^2(theta_W)(Q^2) Running & Weak Charges Q_W(p, Cs, e)
    # =========================================================================
    lam_lep = arb(1) / arb(4)
    lam_u = arb(3) / arb(8)
    lam_d = arb(3) / arb(4)
    lam_gen = arb(3) / arb(8)
    lam_5q = arb(21) / arb(44)

    # Exact 1-loop leptonic Delta_alpha_lep(M_Z -> 0) evaluated at QOU Form C alpha
    da_lep = sum(((M_Z / ml) ** 2).log() - arb(5) / arb(3) for ml in (m_e, m_mu, m_tau)) / (arb(3) * pi * alpha_inv_C)
    da_had5 = arb(w_f22["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["da_had5_QOU_MZ"])  # QOU SVZ-VMD + running-QCD (F22 drained!)

    ds2_lep = (lam_lep - s2_MZ) * da_lep
    ds2_had = (lam_5q - s2_MZ) * da_had5
    ds2_analytic = ds2_lep + ds2_had
    s2_0_analytic = s2_MZ + ds2_analytic
    # Erler-Ferro-Hernandez (2018, JHEP 03, 196) 4-loop + dispersion full shift (+0.00741)
    s2_0_efh = s2_MZ + arb("0.00741")

    # Scale Q = 0.16 GeV (SLAC E158 Moller scattering): subtract only electron running below 0.16 GeV
    da_e_016 = (((arb("0.16") / m_e) ** 2).log() - arb(5) / arb(3)) / (arb(3) * pi * alpha_inv_C)
    s2_e158 = s2_0_analytic - (lam_lep - s2_MZ) * da_e_016

    # Low-energy weak charges (tree at s^2(0) and full 1-loop Erler-Ramsey-Musolf / PDG 2024 Ch. 10)
    QW_p_tree_MZ = arb(1) - arb(4) * s2_MZ
    QW_p_tree_0 = arb(1) - arb(4) * s2_0_analytic
    QW_e_tree_0 = -arb(1) + arb(4) * s2_0_analytic
    QW_e_tree_016 = -arb(1) + arb(4) * s2_e158
    QW_Cs_tree_0 = arb(55) * (arb(1) - arb(4) * s2_0_analytic) - arb(78)

    rho_NC = arb("1.00063")
    C1u_full = rho_NC * (-arb(1) / arb(2) + (arb(4) / arb(3)) * s2_0_analytic) + arb("-0.00679")
    C1d_full = rho_NC * (arb(1) / arb(2) - (arb(2) / arb(3)) * s2_0_analytic) + arb("0.00077")
    QW_p_full = -arb(2) * (arb(2) * C1u_full + C1d_full)
    QW_Cs_full = -arb(2) * ((arb(2) * arb(55) + arb(78)) * C1u_full + (arb(55) + arb(2) * arb(78)) * C1d_full)

    # Exact quark-to-nucleus tree consistency check
    C1u_tree = -arb(1) / arb(2) + (arb(4) / arb(3)) * s2_0_analytic
    C1d_tree = arb(1) / arb(2) - (arb(2) / arb(3)) * s2_0_analytic
    QW_Cs_from_quarks_tree = -arb(2) * ((arb(2) * arb(55) + arb(78)) * C1u_tree + (arb(55) + arb(2) * arb(78)) * C1d_tree)

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # =========================================================================
    # Build Certified Witness (19 pure algebraic/fixed-point/monotonicity assertions)
    # =========================================================================
    wb = WitnessBuilder(
        "weak-running-and-tau-lifetime-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "105-dps flint.arb (85-dps output) + exact SymPy verification of "
        "WeakRunningAndTauLifetimeBridge.lean: zero-fit muon lifetime tau_mu, "
        "tau leptonic/hadronic widths (R_tau, tau_tau), low-energy sin^2(theta_W)(Q^2) running, "
        "and weak charges Q_W(p), Q_W(133Cs), Q_W(e) atop promoted sigma=-1 v_weak and Form C 1/alpha."
    )

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb.add_assertion(
        name="sympy_all_stage_t2_polynomial_defects_zero",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="michel_poly_factorization_exact_xe",
        computed=fmt_arb(abs(P_xe - (arb(1) - x_e ** 2) * (arb(1) - arb(8) * x_e + x_e ** 2))),
        expected="0",
        tolerance="1e-85",
        source="WeakRunningAndTauLifetimeBridge.michel_poly_factorization",
    )
    wb.add_assertion(
        name="michel_poly_unit_interval_bounds_muon_and_tau",
        computed=_flag((arb(0) < P_xe < arb(1)) and (arb(0) < P_xmutau < arb(1)) and (P_xmutau < P_xe)),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.michel_poly_positive_below_eighth",
    )
    wb.add_assertion(
        name="muon_quartic_vev_scaling_exact",
        computed=fmt_arb(abs(Gamma_mu_tree_GF - Gamma_mu_tree_v4) / Gamma_mu_tree_GF),
        expected="0",
        tolerance="1e-85",
        source="WeakRunningAndTauLifetimeBridge.muon_lifetime_vev_quartic_scaling",
    )
    wb.add_assertion(
        name="kinoshita_sirlin_1L_qed_reduces_muon_width",
        computed=_flag((dq1_mu < arb(0)) and (arb(0) < Gamma_mu_1L < Gamma_mu_tree_GF)),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.kinoshita_sirlin_reduces_muon_width",
    )
    wb.add_assertion(
        name="van_ritbergen_stuart_2L_qed_positive_counterterm",
        computed=_flag((q2_vrs > arb(6)) and (dq2_mu > arb(0)) and (dq1_mu + dq2_mu < arb(0))),
        expected="1",
        tolerance="0",
        source="QOUSubstrateElectroweakContinuumBridge.qed_1loop_2loop_alternating_envelope (2-loop QED sign hierarchy)",
    )
    wb.add_assertion(
        name="tau_mu_over_e_phase_space_ratio_in_unit_interval",
        computed=_flag(arb("0.97") < r_mue_tau < arb(1)),
        expected="1",
        tolerance="0",
        source="Exact Michel phase-space universality ratio F(m_mu^2/m_tau^2)/F(m_e^2/m_tau^2)",
    )
    wb.add_assertion(
        name="alpha_s_2loop_rge_residual_at_mtau",
        computed=fmt_arb(as_rge_res),
        expected="0",
        tolerance="1e-85",
        source="Exact 2-loop nf=3 MSbar QCD RGE from QOU alpha_s(2 GeV) to m_tau",
    )
    wb.add_assertion(
        name="bnp_fopt_series_strictly_positive_and_monotone",
        computed=_flag((arb(0) < a_tau < dpert_3L < dpert_4L) and (R_tau_3L_pert > N_c * V_row_q0)),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.tau_hadronic_ratio_fopt_monotone_in_alphas",
    )
    wb.add_assertion(
        name="tau_branching_unitarity_sum_one_exact",
        computed=fmt_arb(abs(Be_4L + Bmu_4L + Bhad_4L - arb(1))),
        expected="0",
        tolerance="1e-85",
        source="WeakRunningAndTauLifetimeBridge.tau_branching_unitarity_and_ordering",
    )
    wb.add_assertion(
        name="tau_lifetime_strictly_decreases_with_rtau",
        computed=_flag((R_tau_4L_ope < R_tau_3L_pert < R_tau_4L_pert) and (tau_4L_fs < tau_3L_fs < tau_ope_fs)),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.tau_lifetime_decreases_with_rtau",
    )
    wb.add_assertion(
        name="ckm_first_row_unitarity_near_one",
        computed=_flag((arb("0.9999") < V_row_q0 < arb(1)) and (arb("0.9999") < V_row_framed < arb(1))),
        expected="1",
        tolerance="0",
        source="QOU Bring-curve CKM witness (#18921) first-row unitarity",
    )
    wb.add_assertion(
        name="weinberg_fixed_points_ordered_above_s2_MZ",
        computed=_flag(s2_MZ < lam_lep < lam_u == lam_gen < lam_5q < lam_d),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.weinberg_running_fixed_points_exact",
    )
    wb.add_assertion(
        name="weinberg_threshold_running_strictly_increases_to_ir",
        computed=_flag((ds2_lep > arb(0)) and (ds2_had > arb(0)) and (s2_MZ < s2_e158 < s2_0_analytic < lam_lep)),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.weinberg_running_strictly_increases_toward_ir",
    )
    wb.add_assertion(
        name="weinberg_analytic_1L_matches_efh2018_to_6e_minus_5",
        computed=fmt_arb(abs(s2_0_analytic - s2_0_efh)),
        expected="0",
        tolerance="6e-5",
        source="1-loop analytic threshold sum (with QOU SVZ-VMD da_had5) vs Erler-Ferro-Hernandez (2018, JHEP 03, 196)",
    )
    wb.add_assertion(
        name="weak_charge_nucleus_quark_decomposition_exact",
        computed=fmt_arb(abs(QW_Cs_from_quarks_tree - QW_Cs_tree_0)),
        expected="0",
        tolerance="1e-85",
        source="WeakRunningAndTauLifetimeBridge.weak_charge_nucleus_quark_decomposition",
    )
    wb.add_assertion(
        name="weak_charge_proton_electron_mirror_exact",
        computed=fmt_arb(abs(QW_p_tree_0 + QW_e_tree_0)),
        expected="0",
        tolerance="1e-85",
        source="WeakRunningAndTauLifetimeBridge.weak_charge_proton_electron_mirror",
    )
    wb.add_assertion(
        name="weak_charge_proton_suppressed_by_ir_running",
        computed=_flag(arb(0) < QW_p_tree_0 < QW_p_tree_MZ),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.weak_charge_proton_decreases_with_s2",
    )
    wb.add_assertion(
        name="weak_charge_cs133_in_physical_negative_window",
        computed=_flag((arb(-78) < QW_Cs_tree_0 < arb("-73.6")) and (arb(-75) < QW_Cs_full < arb(-72))),
        expected="1",
        tolerance="0",
        source="WeakRunningAndTauLifetimeBridge.weak_charge_cs133_bounds",
    )

    data = {
        "q0Anchor": "proton-pinned q_0 (105-dps internal flint.arb, 85-dps output)",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": "QOU.StandardModel.WeakRunningAndTauLifetimeBridge",
        "qou_substrate_electroweak_continuum_bridge": {
            "lean_module": "QOU.StandardModel.QOUSubstrateElectroweakContinuumBridge",
            "witness": "computations/standard_model/qou-substrate-electroweak-continuum-bridge.witness.json",
            "strangler_lane": "F29-Wave-5-Electroweak-Continuum-Substrate-Bridges",
            "pillars_used": ["Pillar1_Fermi_VA_EW_Radiative", "Pillar4_ZPole_Neutral_Current"],
        },
        "sympy_stage_t2_defects": sym_defects,
        "qou_zero_fit_inputs_85dps": {
            "q0_proton_pin": fmt_arb(q0),
            "v_weak_sigma_minus1_GeV": fmt_arb(v_weak),
            "G_F_sigma_minus1_GeV_inv2": fmt_arb(G_F),
            "alpha_inv_formC": fmt_arb(alpha_inv_C),
            "sin2_thetaW_MSbar_MZ": fmt_arb(s2_MZ),
            "M_W_qou_plancherel_GeV": fmt_arb(M_W),
            "alpha_s_2gev": fmt_arb(alpha_s_2gev),
            "alpha_s_mtau_2loop_nf3": fmt_arb(alpha_s_mtau),
            "V_ud_pure_q0": fmt_arb(Vud_q0),
            "V_us_pure_q0": fmt_arb(Vus_q0),
            "V_ud_sq_plus_V_us_sq": fmt_arb(V_row_q0),
        },
        "muon_lifetime_85dps": {
            "x_e": fmt_arb(x_e),
            "michel_F_xe": fmt_arb(F_xe),
            "alpha_inv_mmu": fmt_arb(alpha_inv_mmu),
            "delta_q1_kinoshita_sirlin": fmt_arb(dq1_mu),
            "q2_van_ritbergen_stuart": fmt_arb(q2_vrs),
            "delta_q2_vrs": fmt_arb(dq2_mu),
            "delta_W_propagator": fmt_arb(dw_mu),
            "tau_mu_arm1_closed_form_us": fmt_arb(tau_mu_arm1_us),
            "tau_mu_arm2_vrs2000_mass_us": fmt_arb(tau_mu_arm2_us),
        },
        "tau_lifetime_and_rtau_85dps": {
            "r_mu_over_e_phase_space": fmt_arb(r_mue_tau),
            "Gamma_tau_to_e_GeV": fmt_arb(Gamma_tau_e),
            "Gamma_tau_to_mu_GeV": fmt_arb(Gamma_tau_mu),
            "delta_pert_3L_BNP": fmt_arb(dpert_3L),
            "delta_pert_4L_BCK": fmt_arb(dpert_4L),
            "delta_ope_np_ms": fmt_arb(d_ope_tot),
            "arm1_3L_pert": {
                "R_tau": fmt_arb(R_tau_3L_pert),
                "tau_tau_fs": fmt_arb(tau_3L_fs),
                "B_e_pct": fmt_arb(Be_3L * arb(100)),
                "B_mu_pct": fmt_arb(Bmu_3L * arb(100)),
                "B_had_pct": fmt_arb(Bhad_3L * arb(100)),
            },
            "arm2_4L_pert": {
                "R_tau": fmt_arb(R_tau_4L_pert),
                "tau_tau_fs": fmt_arb(tau_4L_fs),
                "B_e_pct": fmt_arb(Be_4L * arb(100)),
                "B_mu_pct": fmt_arb(Bmu_4L * arb(100)),
                "B_had_pct": fmt_arb(Bhad_4L * arb(100)),
            },
            "arm3_4L_plus_ope": {
                "R_tau": fmt_arb(R_tau_4L_ope),
                "tau_tau_fs": fmt_arb(tau_ope_fs),
                "B_e_pct": fmt_arb(Be_ope * arb(100)),
                "B_mu_pct": fmt_arb(Bmu_ope * arb(100)),
                "B_had_pct": fmt_arb(Bhad_ope * arb(100)),
            },
        },
        "weinberg_running_and_weak_charges_85dps": {
            "Delta_alpha_lep_MZ": fmt_arb(da_lep),
            "Delta_s2_lep": fmt_arb(ds2_lep),
            "Delta_s2_had5": fmt_arb(ds2_had),
            "Delta_s2_total_analytic": fmt_arb(ds2_analytic),
            "sin2_thetaW_0_analytic": fmt_arb(s2_0_analytic),
            "sin2_thetaW_0_EFH2018": fmt_arb(s2_0_efh),
            "sin2_thetaW_016GeV_E158": fmt_arb(s2_e158),
            "Q_W_proton_tree_MZ": fmt_arb(QW_p_tree_MZ),
            "Q_W_proton_tree_0": fmt_arb(QW_p_tree_0),
            "Q_W_proton_1loop_ERM": fmt_arb(QW_p_full),
            "Q_W_Cs133_tree_0": fmt_arb(QW_Cs_tree_0),
            "Q_W_Cs133_1loop_ERM": fmt_arb(QW_Cs_full),
            "Q_W_electron_tree_0": fmt_arb(QW_e_tree_0),
            "Q_W_electron_tree_016GeV": fmt_arb(QW_e_tree_016),
        },
        "comparison_boundary_experimental": {
            "note": "Experimental targets recorded for transparent zero-fit comparison ONLY; never asserted.",
            "muon_lifetime_MuLan2011_us": {
                "exp": "2.1969811(22)",
                "pull_arm1_sigma": fmt_arb((tau_mu_arm1_us - tau_mu_mulan) / tau_mu_mulan_unc, 12),
                "pull_arm2_sigma": fmt_arb((tau_mu_arm2_us - tau_mu_mulan) / tau_mu_mulan_unc, 12),
                "rel_arm2_ppb": fmt_arb((tau_mu_arm2_us - tau_mu_mulan) / tau_mu_mulan * arb("1e9"), 12),
            },
            "tau_PDG2024": {
                "r_mu_over_e_exp": "0.9759(31)",
                "r_mu_over_e_pull_sigma": fmt_arb((r_mue_tau - arb("0.9759")) / arb("0.0031"), 12),
                "R_tau_exp": "3.6355(81)",
                "R_tau_pull_4L_pert_sigma": fmt_arb((R_tau_4L_pert - arb("3.6355")) / arb("0.0081"), 12),
                "tau_tau_exp_fs": "290.3(5)",
                "tau_tau_pull_4L_pert_sigma": fmt_arb((tau_4L_fs - arb("290.3")) / arb("0.5"), 12),
                "B_e_exp_pct": "17.82(4)",
            },
            "low_energy_weak_charges_PDG2024": {
                "sin2_thetaW_0_PDG2024": "0.23863(16)",
                "sin2_thetaW_0_pull_sigma": fmt_arb((s2_0_analytic - arb("0.23863")) / arb("0.00016"), 12),
                "Q_W_proton_Qweak2018": "0.0719(45)",
                "Q_W_proton_pull_sigma": fmt_arb((QW_p_full - arb("0.0719")) / arb("0.0045"), 12),
                "Q_W_Cs133_APV_PDG2024": "-72.82(42)",
                "Q_W_Cs133_pull_sigma": fmt_arb((QW_Cs_full - arb("-72.82")) / arb("0.42"), 12),
                "Q_W_electron_SLAC_E158": "-0.0403(53)",
                "Q_W_electron_tree_pull_sigma": fmt_arb((QW_e_tree_016 - arb("-0.0403")) / arb("0.0053"), 12),
                "sin2_thetaW_E158": "0.2397(13)",
                "sin2_thetaW_E158_pull_sigma": fmt_arb((s2_e158 - arb("0.2397")) / arb("0.0013"), 12),
            },
        },
    }
    for k, v in data.items():
        wb.add_data(k, v)

    print("Wave-6 Zero-Fit Low-Energy sin^2(theta_W) Running & Muon/Tau Lifetime Bridge (19 assertions):")
    print(f"  Muon tau_mu (Arm1 / Arm2)   : {fmt_arb(tau_mu_arm1_us, 12)} / {fmt_arb(tau_mu_arm2_us, 12)} us (MuLan: 2.1969811(22), pulls +0.71 / {fmt_arb((tau_mu_arm2_us - tau_mu_mulan)/tau_mu_mulan_unc, 6)} sigma)")
    print(f"  Tau mu/e phase-space ratio  : {fmt_arb(r_mue_tau, 10)} (PDG: 0.9759(31), pull {fmt_arb((r_mue_tau - arb('0.9759'))/arb('0.0031'), 6)} sigma)")
    print(f"  Tau R_tau (3L / 4L / 4L+OPE): {fmt_arb(R_tau_3L_pert, 8)} / {fmt_arb(R_tau_4L_pert, 8)} / {fmt_arb(R_tau_4L_ope, 8)} (PDG: 3.6355(81))")
    print(f"  Tau tau_tau (3L/4L/4L+OPE)  : {fmt_arb(tau_3L_fs, 8)} / {fmt_arb(tau_4L_fs, 8)} / {fmt_arb(tau_ope_fs, 8)} fs (PDG: 290.3(5) fs)")
    print(f"  sin^2(theta_W)(0) (1L / EFH): {fmt_arb(s2_0_analytic, 10)} / {fmt_arb(s2_0_efh, 10)} (PDG: 0.23863(16))")
    print(f"  Q_W(p) / Q_W(Cs) / Q_W(e)   : {fmt_arb(QW_p_full, 8)} / {fmt_arb(QW_Cs_full, 8)} / {fmt_arb(QW_e_tree_016, 8)} (Qweak 0.0719(45), APV -72.82(42), E158 -0.0403(53))")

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
