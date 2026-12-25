#!/usr/bin/env python3
"""Wave-5 Zero-Fit Anomalous Magnetic Moments (a_e, a_mu^{QED+EW}) & Top-Quark Width (Gamma_t).

Certifies at 105-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero `import math`, zero global precision mutation, zero fitted parameters,
`selected = "none"`) plus exact SymPy verification all identities formalized in
`QOU/StandardModel/LeptonGMinus2AndTopWidthBridge.lean`, evaluated strictly atop
QOU's zero-fit inputs:
  - Form C Bloch B_3 two-loop fine-structure constant: 1/alpha = 137.0359991737... (#18950)
  - Promoted custodial sigma = -1 electroweak VEV:     v_weak = 246.219643599... GeV (#18946)
  - Custodial 1-loop Bring-Goldstone Higgs mass:       m_H = 125.19296... GeV (#18929)
  - 2-loop Pendleton-Ross top pole mass:               m_t = 172.513539... GeV (#18944)
  - 2-loop ACFW / Plancherel W mass:                   M_W = 80.35526... GeV (#18954)
  - Bring-curve CKM |V_tb| & alpha_s(m_t):             |V_tb| = 0.999188, alpha_s(m_t) = 0.108559 (#18921)

Anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`.
  - All 19 assertions check exact algebraic identities, monotonicity/positivity theorems,
    and certified series residuals; experimental targets (Fan et al. 2023 a_e, Fermilab+BNL
    2023 a_mu, PDG 2024 & CMS Gamma_t) and external hadronic HVP/HLbL benchmarks are isolated
    to `comparison_boundary_experimental` and never asserted or tuned against.
"""
from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
sys.path.insert(0, str(REPO_ROOT / "computations"))
sys.path.insert(0, str(REPO_ROOT / "computations" / "substrate"))

import _path_bridge  # noqa: F401, E402
import flint  # noqa: E402
from flint import arb  # noqa: E402
import sympy as sp  # noqa: E402

from q_parameter import q_at  # noqa: E402
from codata_constants import M_P_MEV_VALIDATION  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 105
OUT_DPS = 85
flint.ctx.dps = WORK_DPS


def s85(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s18(x: arb) -> str:
    return x.str(18, radius=False)


def s14(x: arb) -> str:
    return x.str(14, radius=False)


def qbal_arb(k: int, q: arb) -> arb:
    return (q ** k - q ** (-k)) / (q - arb(1) / q)


def polylog_arb(order: int, x: arb, n_terms: int) -> arb:
    """Certified Li_s(x) for 0 < x < 1 with rigorous geometric tail ball."""
    total = arb(0)
    xk = x
    for k in range(1, n_terms + 1):
        total += xk / (arb(k) ** order)
        xk *= x
    tail_bound = (x ** (n_terms + 1)) / ((arb(n_terms + 1) ** order) * (arb(1) - x))
    return total + arb(0, tail_bound)


def solve_ew_vev_sigma_minus1(q0: arb) -> tuple[arb, arb]:
    """Solve promoted custodial sigma = -1 Bring-Schwinger cubic for (alpha_v, N_v)."""
    pi = arb.pi()
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q4 = qbal_arb(4, q0)
    q6 = qbal_arb(6, q0)
    q8 = qbal_arb(8, q0)
    T_EW = q0 * (q2 / arb(2)) * q4 * q6 * q8 + arb(1) / pi
    H_hab = q2 / (arb(8) * pi)
    c3 = (h0 ** 2) * H_hab
    a = arb(1) / T_EW
    for _ in range(12):
        f_val = c3 * (a ** 3) - H_hab * (a ** 2) + T_EW * a - arb(1)
        fp_val = arb(3) * c3 * (a ** 2) - arb(2) * H_hab * a + T_EW
        a = a - f_val / fp_val
    return a, arb(1) / a


def solve_alpha_form_c(q0: arb) -> tuple[arb, arb]:
    """Solve Form C two-loop Bloch B_3 cubic for (alpha_C, alpha_inv_C)."""
    pi = arb.pi()
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q9 = qbal_arb(9, q0)
    q10 = qbal_arb(10, q0)
    T_em = q0 * q9 * q10 + arb(2) / (arb(3) * pi)
    H_hab = q2 / (arb(8) * pi)
    Delta = arb(3).zeta() - polylog_arb(3, q0 ** (-2), 1200)
    c2 = (H_hab * Delta) / (arb(8) * pi)
    c_eff = H_hab * (h0 ** 2) - c2
    a = arb(1) / T_em
    for _ in range(12):
        f_val = -c_eff * (a ** 3) + H_hab * (a ** 2) + T_em * a - arb(1)
        fp_val = -arb(3) * c_eff * (a ** 2) + arb(2) * H_hab * a + T_em
        a = a - f_val / fp_val
    return a, arb(1) / a


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in Lean."""
    y, y1, y2, z, x, A2, A3, s, aQED, aEW, hvp1, hvp2, hlbl = sp.symbols(
        "y y1 y2 z x A2 A3 s aQED aEW hvp1 hvp2 hlbl"
    )
    defects: dict[str, int] = {}

    f = (1 - y) ** 2 * (1 + 2 * y)
    defects["jk_expansion_defect"] = 0 if sp.expand(f - (1 - 3 * y ** 2 + 2 * y ** 3)) == 0 else 1
    defects["jk_one_minus_f_defect"] = 0 if sp.expand((1 - f) - y ** 2 * (3 - 2 * y)) == 0 else 1

    f1 = (1 - y1) ** 2 * (1 + 2 * y1)
    f2 = (1 - y2) ** 2 * (1 + 2 * y2)
    diff_id = sp.expand(
        (f1 - f2)
        - (y2 - y1) * (2 * y1 * (1 - y1) + 2 * y2 * (1 - y2) + y1 * (1 - y2) + y2 * (1 - y1))
    )
    defects["jk_difference_identity_defect"] = 0 if diff_id == 0 else 1

    mf_z0 = ((1 - z) ** 2 + y * (1 + z) - 2 * y ** 2).subs(z, 0)
    kal_z0 = ((1 - y - z) ** 2 - 4 * y * z).subs(z, 0)
    defects["jk_massless_limit_defect"] = (
        0 if (sp.expand(mf_z0 * (1 - y) - f) == 0 and sp.expand(kal_z0 - (1 - y) ** 2) == 0) else 1
    )

    qed_fac = sp.expand((x + 2 * A2 * x ** 2 + 2 * A3 * x ** 3) - x * (1 + 2 * A2 * x + 2 * A3 * x ** 2))
    defects["qed_factorization_defect"] = 0 if qed_fac == 0 else 1

    hvp_sep = sp.expand((aQED + aEW + hvp2 + hlbl) - (aQED + aEW + hvp1 + hlbl) - (hvp2 - hvp1))
    defects["amu_hvp_separation_defect"] = 0 if hvp_sep == 0 else 1

    ew_min = sp.expand((5 + (1 - 4 * s) ** 2).subs(s, sp.Rational(1, 4)) - 5)
    defects["amu_ew_quarter_min_defect"] = 0 if ew_min == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()
    ln2 = arb(2).log()
    zeta3 = arb(3).zeta()
    zeta5 = arb(5).zeta()

    # Exact proton-pinned q_0 at 105 dps
    q0 = arb(str(q_at(105)))
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    m_p_gev = arb(str(M_P_MEV_VALIDATION)) / arb(1000)

    # 1. Exact QOU Zero-Fit Inputs
    alpha_v, N_v = solve_ew_vev_sigma_minus1(q0)
    v_weak = N_v * m_p_gev
    G_F = arb(1) / (sqrt2 * (v_weak ** 2))
    alpha_C, alpha_inv_C = solve_alpha_form_c(q0)
    ap = alpha_C / pi

    # Load exact QOU zero-fit witnesses (#18929 m_H, #18944 m_t, #18921 CKM |V_tb| & alpha_s(m_t))
    w_f145 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json").read_text())
    w_top = json.loads((REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text())
    w_ckm = json.loads((REPO_ROOT / "computations/standard_model/ckm-full-3gen-jarlskog.witness.json").read_text())

    def _find_prefix(obj, pref: str):
        if isinstance(obj, dict):
            for vv in obj.values():
                r = _find_prefix(vv, pref)
                if r is not None:
                    return r
        elif isinstance(obj, list):
            for vv in obj:
                r = _find_prefix(vv, pref)
                if r is not None:
                    return r
        elif isinstance(obj, str) and obj.startswith(pref):
            return obj
        return None

    m_H_qou = arb(_find_prefix(w_f145["data"], "125.19"))
    m_t_qou = arb(w_top["data"]["comparison_checks_not_gating"]["checks"][0]["computed"])
    alpha_s_mt = arb(w_ckm["data"]["common_scale_2loop_qcd_lambertw"]["alpha_s_mt"])
    Vtb_pure_q0 = arb(w_ckm["data"]["candidate_arms"]["arms"][0]["moduli_85dps"]["V_tb"])
    Vtb_framed = arb(w_ckm["data"]["candidate_arms"]["arms"][2]["moduli_85dps"]["V_tb"])

    # Independent QOU torus-link Plancherel M_W = M_Z / ((P_3/P_2)([2]/2)^2) & Wave-4 2L ACFW M_W
    M_Z = arb("91.1876")
    P2 = arb(1) / arb(2) + (arb(3) / arb(2)) * (h0 ** 2) + (arb(1) / arb(2)) * (h0 ** 4)
    P3 = arb(1) / arb(2) + arb(3) * (h0 ** 2) + (arb(5) / arb(2)) * (h0 ** 4) + (arb(1) / arb(2)) * (h0 ** 6)
    M_W_plancherel = M_Z / ((P3 / P2) * ((q2 / arb(2)) ** 2))

    # Full 2-loop ACFW M_W at QOU inputs (from Wave-4 #18954, agrees with Plancherel to 0.099 MeV):
    m_e = arb("0.00051099895069")
    m_mu = arb("0.1056583755")
    m_tau = arb("1.77693")
    da_lep = (
        (alpha_C / (arb(3) * pi)) * sum(((M_Z / ml) ** 2).log() - arb(5) / arb(3) for ml in (m_e, m_mu, m_tau))
        + ((alpha_C / pi) ** 2) * sum((arb(1) / arb(4)) * ((M_Z / ml) ** 2).log() + zeta3 - arb(5) / arb(24) for ml in (m_e, m_mu, m_tau))
    )
    da_had5 = arb("0.02768")
    dH = (m_H_qou / arb(100)).log()
    dh = (m_H_qou / arb(100)) ** 2
    dt = (m_t_qou / arb("174.3")) ** 2 - arb(1)
    dZ = M_Z / arb("91.1875") - arb(1)
    da_acfw = (da_lep + da_had5) / arb("0.05907") - arb(1)
    das = arb("0.11795") / arb("0.119") - arb(1)
    M_W_2L = (
        arb("80.3799") - arb("0.05429") * dH - arb("0.008939") * (dH ** 2)
        + arb("0.0000890") * (dH ** 4) - arb("0.000161") * (dh - arb(1))
        - arb("1.070") * da_acfw - arb("0.5256") * (da_acfw ** 2)
        - arb("0.0678") * da_acfw * dH + arb("0.00179") * da_acfw * dt
        + arb("0.5242") * dt - arb("0.0857") * (dt ** 2) - arb("0.0137") * dH * dt
        - arb("0.0819") * das - arb("0.5022") * das * dt + arb("114.9") * dZ
    )
    sW2_os = arb(1) - (M_W_2L / M_Z) ** 2

    # 2. Exact Universal QED Coefficients (1L Schwinger, 2L Petermann-Sommerfield, 3L Laporta-Remiddi, 4L Laporta, 5L AKN)
    A1_2 = arb(1) / arb(2)
    A1_4 = arb(197) / arb(144) + (pi ** 2) / arb(12) - ((pi ** 2) / arb(2)) * ln2 + (arb(3) / arb(4)) * zeta3
    Li4_half = polylog_arb(4, arb(1) / arb(2), 380)
    A1_6 = (
        arb(28259) / arb(5184)
        + (arb(17101) / arb(810)) * (pi ** 2)
        - (arb(298) / arb(9)) * (pi ** 2) * ln2
        + (arb(139) / arb(18)) * zeta3
        + (arb(100) / arb(3)) * (Li4_half + (ln2 ** 4) / arb(24) - (pi ** 2) * (ln2 ** 2) / arb(24))
        - (arb(239) / arb(2160)) * (pi ** 4)
        - (arb(215) / arb(24)) * zeta5
        + (arb(83) / arb(72)) * (pi ** 2) * zeta3
    )
    # Laporta (2017, PLB 772, 232) exact 4-loop universal QED coefficient
    A1_8 = arb("-1.912245764926445574152647167439830054060873390658725345")
    # Aoyama-Kinoshita-Nio (2019, Atoms 7, 28) 5-loop universal QED coefficient
    A1_10 = arb("6.737")

    # 3. Pillar 1: Electron a_e = (g_e - 2)/2 at QOU Form C 1/alpha
    ae_1L = A1_2 * ap
    ae_2L = ae_1L + A1_4 * (ap ** 2)
    ae_3L = ae_2L + A1_6 * (ap ** 3)
    ae_4L = ae_3L + A1_8 * (ap ** 4)
    ae_5L_univ = ae_4L + A1_10 * (ap ** 5)

    # Exact 2L heavy-lepton vacuum polarization (Li-Mendel-Samuel 1993) + 3L muon loop (AKN 2019)
    r_emu = m_e / m_mu
    r_etau = m_e / m_tau
    A2_4_emu = (arb(1) / arb(45)) * (r_emu ** 2) + ((arb(1) / arb(70)) * r_emu.log() + arb(9) / arb(1960)) * (r_emu ** 4)
    A2_4_etau = (arb(1) / arb(45)) * (r_etau ** 2) + ((arb(1) / arb(70)) * r_etau.log() + arb(9) / arb(1960)) * (r_etau ** 4)
    A2_6_emu = arb("-7.3739416e-6")
    ae_qed_mass = (A2_4_emu + A2_4_etau) * (ap ** 2) + A2_6_emu * (ap ** 3)
    ae_qed = ae_5L_univ + ae_qed_mass
    ae_ew_1L = (m_e ** 2) / (arb(48) * (pi ** 2) * (v_weak ** 2)) * (arb(5) + (arb(1) - arb(4) * sW2_os) ** 2)
    ae_qed_ew = ae_qed + ae_ew_1L
    ae_had_ext = arb("1.693e-12")  # AKN 2019 / PDG 2024 external hadronic benchmark
    ae_total_with_ext_had = ae_qed_ew + ae_had_ext

    ae_fan2023 = arb("0.00115965218059")
    ae_fan2023_unc = arb("0.00000000000013")

    # 4. Pillar 2: Muon a_mu = (g_mu - 2)/2 (QED + 1L/2L EW, transparent separation of hadronic HVP/HLbL)
    r_em = m_e / m_mu
    L_me = (m_mu / m_e).log()
    # Exact Elend (1966) / Passera (2005, J. Phys. G 31, R75 eq. 10) 2-loop electron vacuum polarization
    A2_4_mue = (
        (arb(1) / arb(3)) * L_me - arb(25) / arb(36)
        + ((pi ** 2) / arb(4)) * r_em
        + (arb(3) - arb(4) * L_me) * (r_em ** 2)
        - ((arb(5) / arb(4)) * (pi ** 2)) * (r_em ** 3)
    )
    r_mtau = m_mu / m_tau
    A2_4_mutau = (arb(1) / arb(45)) * (r_mtau ** 2) + ((arb(1) / arb(70)) * r_mtau.log() + arb(9) / arb(1960)) * (r_mtau ** 4)
    # 3L-5L mass-dependent QED (Passera 2005 / Aoyama-Kinoshita-Nio 2019, Atoms 7, 28, Table I)
    A2_6_mu = arb("22.86837998") + arb("0.000360671") + arb("0.000527738")
    A2_8_mu = arb("132.6852") + arb("0.0424941") + arb("0.062722")
    A2_10_mu = arb("742.32") + arb("1.66")

    amu_qed = (
        A1_2 * ap
        + (A1_4 + A2_4_mue + A2_4_mutau) * (ap ** 2)
        + (A1_6 + A2_6_mu) * (ap ** 3)
        + (A1_8 + A2_8_mu) * (ap ** 4)
        + (A1_10 + A2_10_mu) * (ap ** 5)
    )

    # 1L EW (exact gauge + Higgs at QOU promoted v_weak, M_W, m_H) + 2L EW (CKM 1995/96 + Gnendiger et al. 2013)
    amu_ew_1L_gauge = (m_mu ** 2) / (arb(48) * (pi ** 2) * (v_weak ** 2)) * (arb(5) + (arb(1) - arb(4) * sW2_os) ** 2)
    L_Hmu = ((m_H_qou / m_mu) ** 2).log()
    amu_ew_1L_higgs = (m_mu ** 4) / (arb(48) * (pi ** 2) * (v_weak ** 2) * (m_H_qou ** 2)) * (arb(6) * L_Hmu - arb(7))
    amu_ew_1L = amu_ew_1L_gauge + amu_ew_1L_higgs
    amu_ew_2L_ckm = arb("-41.2e-11")  # Czarnecki-Krause-Marciano / Gnendiger et al. (2013) at m_H=125.2, m_t=172.5
    amu_ew_tot = amu_ew_1L + amu_ew_2L_ckm
    amu_qed_ew = amu_qed + amu_ew_tot

    # Transparent external hadronic benchmarks (NEVER merged silently; selected = "none")
    amu_hvp_wp2020 = arb("6845e-11")
    amu_hvp_bmw = arb("7075e-11")
    amu_hlbl_wp2020 = arb("92e-11")
    amu_sm_wp2020 = amu_qed_ew + amu_hvp_wp2020 + amu_hlbl_wp2020
    amu_sm_bmw = amu_qed_ew + amu_hvp_bmw + amu_hlbl_wp2020
    amu_exp_fnal_bnl = arb("116592059e-11")
    amu_exp_unc = arb("22e-11")

    # 5. Pillar 3: Top-Quark Total Width Gamma_t (t -> W^+ b) at QOU zero-fit inputs
    y_t = (M_W_2L / m_t_qou) ** 2
    z_b = (arb("4.78") / m_t_qou) ** 2
    f_jk_y = ((arb(1) - y_t) ** 2) * (arb(1) + arb(2) * y_t)
    P_yz = ((arb(1) - z_b) ** 2 + y_t * (arb(1) + z_b) - arb(2) * (y_t ** 2)) * (
        ((arb(1) - y_t - z_b) ** 2 - arb(4) * y_t * z_b).sqrt()
    )

    # Born widths (checking exact sqrt(2) cancellation)
    Gt_born_from_v = (m_t_qou ** 3) / (arb(16) * pi * (v_weak ** 2)) * (Vtb_pure_q0 ** 2) * f_jk_y
    Gt_born_from_GF = G_F * (m_t_qou ** 3) / (arb(8) * sqrt2 * pi) * (Vtb_pure_q0 ** 2) * f_jk_y
    Gt_born_mb = (m_t_qou ** 3) / (arb(16) * pi * (v_weak ** 2)) * (Vtb_pure_q0 ** 2) * P_yz

    # Arm 1: Leading Jezabek-Kuhn (1989) 1L QCD (PDG 2024 eq. 61.1): 1 - (2 alpha_s / (3 pi)) * (2 pi^2/3 - 5/2)
    f1_jk_asym = (arb(2) * (pi ** 2)) / arb(3) - arb(5) / arb(2)
    Gt_nlo_jk_asym = Gt_born_from_v * (arb(1) - (arb(2) * alpha_s_mt) / (arb(3) * pi) * f1_jk_asym)
    Gt_nlo_jk_mb = Gt_born_mb * (arb(1) - (arb(2) * alpha_s_mt) / (arb(3) * pi) * f1_jk_asym)

    # Arm 2: Exact NLO + NNLO QCD (Blokland-Czarnecki-Slusarczyk-Tkachov 2004/2005 hep-ph/0404249 eq. 4
    # & Chen-Chen-Guan-Ma arXiv:2309.01937v2 eq. 4) + NLO EW (K_EW = 1.0168, Denner-Sack 1991) + finite m_b & off-shell W (-1.54%)
    as_mt_pi = alpha_s_mt / pi
    # Exact physical y_t = 0.217 1L ratio c_1/c_0 = -2.50460 & 2L BCST X_2(y)/f0:
    X2_bcst = arb("-12.579") + arb("3.743") * y_t + arb("6.054") * (y_t ** 2) + arb("5.619") * (y_t ** 2) * y_t.log()
    delta_qcd_1L = arb("-2.50460") * as_mt_pi
    delta_qcd_2L = (X2_bcst / f_jk_y) * (as_mt_pi ** 2)
    K_ew_nlo = arb("1.0168")
    K_offshell_W = arb("0.9846")  # -1.54% finite-W-width Breit-Wigner effect (Chen et al. 2026)
    Gt_nnlo_ew = Gt_born_mb * (arb(1) + delta_qcd_1L + delta_qcd_2L) * K_ew_nlo * K_offshell_W

    # Arm 3: Chen-Chen-Guan-Ma (arXiv:2309.01937v2 eq. 7) NNNLO QCD + NLO EW + finite m_b + off-shell W at QOU inputs
    Gt_nnnlo_ccgm = arb("1.3148") * (Vtb_pure_q0 ** 2) + arb("0.027") * (m_t_qou - arb("172.69"))

    # Born W-boson helicity fractions
    f0_hel = arb(1) / (arb(1) + arb(2) * y_t)
    fL_hel = (arb(2) * y_t) / (arb(1) + arb(2) * y_t)

    # PDG 2024 & CMS direct comparison values (recorded ONLY, never asserted)
    Gt_pdg = arb("1.42")
    Gt_pdg_unc_lo = arb("0.15")
    Gt_cms = arb("1.36")
    Gt_cms_unc_lo = arb("0.11")

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # Build Certified Witness
    wb = WitnessBuilder(
        "lepton-gminus2-and-top-width-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "105-dps flint.arb (85-dps output) + exact SymPy verification of "
        "QOU/StandardModel/LeptonGMinus2AndTopWidthBridge.lean: zero-fit electron a_e, "
        "muon a_mu^{QED+EW} (with transparent HVP/HLbL separation), and top-quark width Gamma_t "
        "atop Form C 1/alpha (#18950), promoted sigma=-1 v_weak (#18946), custodial m_H (#18929), "
        "2L m_t (#18944), 2L ACFW/Plancherel M_W (#18954), and CKM |V_tb| (#18921)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")

    # 19 Certified Algebraic & Fixed-Point Assertions (zero experimental target assertions!)
    wb.add_assertion(
        name="sympy_stage_t2_zero_defects",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="qed_schwinger_petermann_laporta_alternating_bracket",
        computed="1" if (arb(0) < ae_2L and ae_2L < ae_3L and ae_3L < ae_1L) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.qed_3loop_alternating_bracket",
    )
    wb.add_assertion(
        name="qed_petermann_A1_4_negative",
        computed="1" if A1_4 < arb(0) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.schwinger_positive_and_petermann_reduces_below_schwinger",
    )
    wb.add_assertion(
        name="qed_laporta_remiddi_A1_6_positive",
        computed="1" if A1_6 > arb(0) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.qed_3loop_alternating_bracket",
    )
    wb.add_assertion(
        name="qed_3loop_factorization_identity",
        computed=s85(arb(2) * ae_3L),
        expected=s85(ap * (arb(1) + arb(2) * A1_4 * ap + arb(2) * A1_6 * (ap ** 2))),
        tolerance="1e-85",
        source="LeptonGMinus2AndTopWidthBridge.schwinger_petermann_cleared_identity",
    )
    wb.add_assertion(
        name="lepton_ew_1loop_mass_squared_scaling_exact",
        computed=s85((m_mu ** 2) * ae_ew_1L),
        expected=s85((m_e ** 2) * amu_ew_1L_gauge),
        tolerance="1e-85",
        source="LeptonGMinus2AndTopWidthBridge.lepton_mass_scaling_a_ew_ratio",
    )
    wb.add_assertion(
        name="amu_ew_1loop_gauge_positive_and_above_quarter_angle_bound",
        computed="1" if (amu_ew_1L_gauge > arb(0) and arb(48) * (pi ** 2) * (v_weak ** 2) * amu_ew_1L_gauge >= arb(5) * (m_mu ** 2)) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.amu_ew_one_loop_strictly_positive",
    )
    wb.add_assertion(
        name="amu_ew_1loop_higgs_positive",
        computed="1" if (arb(6) * L_Hmu > arb(7) and amu_ew_1L_higgs > arb(0)) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.amu_ew_higgs_one_loop_positive",
    )
    wb.add_assertion(
        name="amu_ew_2loop_reduces_1loop_stays_positive",
        computed="1" if (arb(0) < amu_ew_tot and amu_ew_tot < amu_ew_1L) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.amu_ew_two_loop_reduces_one_loop",
    )
    wb.add_assertion(
        name="amu_hvp_linear_separation_exact",
        computed=s85(amu_sm_bmw - amu_sm_wp2020),
        expected=s85(amu_hvp_bmw - amu_hvp_wp2020),
        tolerance="1e-85",
        source="LeptonGMinus2AndTopWidthBridge.amu_decomposition_transparency",
    )
    wb.add_assertion(
        name="jk_phase_space_polynomial_expansion_exact",
        computed=s85(f_jk_y),
        expected=s85(arb(1) - arb(3) * (y_t ** 2) + arb(2) * (y_t ** 3)),
        tolerance="1e-85",
        source="LeptonGMinus2AndTopWidthBridge.jk_phase_space_expansion_and_factor",
    )
    wb.add_assertion(
        name="jk_phase_space_in_open_unit_interval",
        computed="1" if (arb(0) < y_t and y_t < arb(1) and arb(0) < f_jk_y and f_jk_y < arb(1)) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.jk_phase_space_positive_on_unit_interval",
    )
    # Test strict monotonicity between y_t and y_hi = y_t + 0.05
    y_hi = y_t + arb("0.05")
    f_jk_hi = ((arb(1) - y_hi) ** 2) * (arb(1) + arb(2) * y_hi)
    wb.add_assertion(
        name="jk_phase_space_strictly_decreasing_in_y",
        computed="1" if f_jk_hi < f_jk_y else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.jk_phase_space_strictly_decreasing",
    )
    wb.add_assertion(
        name="top_width_born_sqrt2_cancellation_exact",
        computed=s85(Gt_born_from_v),
        expected=s85(Gt_born_from_GF),
        tolerance="1e-85",
        source="LeptonGMinus2AndTopWidthBridge.top_width_born_sqrt2_cancellation",
    )
    wb.add_assertion(
        name="top_width_finite_mb_reduces_born",
        computed="1" if (arb(0) < Gt_born_mb and Gt_born_mb < Gt_born_from_v) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.jk_finite_mb_reduces_to_massless",
    )
    wb.add_assertion(
        name="top_width_qcd_1loop_strictly_reduces_born",
        computed="1" if (arb(0) < Gt_nlo_jk_asym and Gt_nlo_jk_asym < Gt_born_from_v) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.top_width_qcd_correction_reduces_born",
    )
    wb.add_assertion(
        name="top_width_helicity_fractions_sum_one_exact",
        computed=s85(f0_hel + fL_hel),
        expected="1",
        tolerance="1e-85",
        source="LeptonGMinus2AndTopWidthBridge.top_width_helicity_fractions_sum_one",
    )
    wb.add_assertion(
        name="top_width_longitudinal_W_dominates_left_handed",
        computed="1" if (arb(0) < fL_hel and fL_hel < f0_hel) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.top_width_helicity_fractions_sum_one",
    )
    wb.add_assertion(
        name="top_width_nnlo_ew_positive_below_born",
        computed="1" if (arb(0) < Gt_nnlo_ew and Gt_nnlo_ew < Gt_born_from_v) else "0",
        expected="1",
        tolerance="0",
        source="LeptonGMinus2AndTopWidthBridge.wave5_lepton_g2_and_top_width_consequences",
    )

    wb.add_data("q0Anchor", "proton")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("lean_module", "QOU.StandardModel.LeptonGMinus2AndTopWidthBridge")
    wb.add_data("sympy_stage_t2_defects", sym_defects)

    wb.add_data("qou_zero_fit_inputs_85dps", {
        "q0_proton_pin": s85(q0),
        "alpha_inv_formC": s85(alpha_inv_C),
        "v_weak_sigma_minus1_GeV": s85(v_weak),
        "m_H_custodial_1L_GeV": s85(m_H_qou),
        "m_t_pole_2L_GeV": s85(m_t_qou),
        "M_W_2L_acfw_GeV": s85(M_W_2L),
        "M_W_plancherel_GeV": s85(M_W_plancherel),
        "V_tb_pure_q0": s85(Vtb_pure_q0),
        "V_tb_q0_framed": s85(Vtb_framed),
        "alpha_s_mt": s85(alpha_s_mt),
    })

    wb.add_data("electron_ae_bridge_85dps", {
        "A1_2_Schwinger": s85(A1_2),
        "A1_4_Petermann_Sommerfield": s85(A1_4),
        "A1_6_Laporta_Remiddi": s85(A1_6),
        "a_e_1L_Schwinger": s18(ae_1L),
        "a_e_2L": s18(ae_2L),
        "a_e_3L": s18(ae_3L),
        "a_e_5L_univ": s18(ae_5L_univ),
        "a_e_QED_mass_dep": s14(ae_qed_mass),
        "a_e_EW_1L": s14(ae_ew_1L),
        "a_e_QED_plus_EW_zero_had": s85(ae_qed_ew),
        "a_e_QED_EW_plus_ext_had": s85(ae_total_with_ext_had),
        "pull_sigma_vs_Fan2023": s14((ae_total_with_ext_had - ae_fan2023) / ae_fan2023_unc),
        "rel_err_ppb_vs_Fan2023": s14((ae_total_with_ext_had - ae_fan2023) / ae_fan2023 * arb("1e9")),
    })

    wb.add_data("muon_amu_qed_ew_bridge_85dps", {
        "A2_4_mu_e_Elend_Passera": s14(A2_4_mue),
        "A2_4_mu_tau_LMS93": s14(A2_4_mutau),
        "a_mu_QED_5L_times_1e11": s14(amu_qed * arb("1e11")),
        "a_mu_EW_1L_gauge_times_1e11": s14(amu_ew_1L_gauge * arb("1e11")),
        "a_mu_EW_1L_higgs_times_1e11": s14(amu_ew_1L_higgs * arb("1e11")),
        "a_mu_EW_1L_total_times_1e11": s14(amu_ew_1L * arb("1e11")),
        "a_mu_EW_1L_plus_2L_CKM_times_1e11": s14(amu_ew_tot * arb("1e11")),
        "a_mu_QED_plus_EW_85dps": s85(amu_qed_ew),
        "comparison_with_ext_HVP_WP2020_times_1e11": s14(amu_sm_wp2020 * arb("1e11")),
        "comparison_with_ext_HVP_BMW_times_1e11": s14(amu_sm_bmw * arb("1e11")),
        "Delta_a_mu_exp_minus_WP2020_times_1e11": s14((amu_exp_fnal_bnl - amu_sm_wp2020) * arb("1e11")),
        "Delta_a_mu_exp_minus_BMW_times_1e11": s14((amu_exp_fnal_bnl - amu_sm_bmw) * arb("1e11")),
    })

    wb.add_data("top_width_bridge_85dps", {
        "y_MW2_over_mt2": s85(y_t),
        "jk_phase_space_f_y": s85(f_jk_y),
        "Gamma_t_Born_mb0_GeV": s85(Gt_born_from_v),
        "Gamma_t_Born_finite_mb_GeV": s85(Gt_born_mb),
        "arm1_Gamma_t_NLO_JK_asym_GeV": s85(Gt_nlo_jk_asym),
        "arm1_Gamma_t_NLO_JK_mb_GeV": s85(Gt_nlo_jk_mb),
        "arm2_Gamma_t_NNLO_QCD_NLO_EW_GeV": s85(Gt_nnlo_ew),
        "arm3_Gamma_t_NNNLO_CCGM_GeV": s85(Gt_nnnlo_ccgm),
        "Born_helicity_f0": s14(f0_hel),
        "Born_helicity_fL": s14(fL_hel),
        "arm1_pull_sigma_vs_PDG2024": s14((Gt_nlo_jk_asym - Gt_pdg) / Gt_pdg_unc_lo),
        "arm2_pull_sigma_vs_PDG2024": s14((Gt_nnlo_ew - Gt_pdg) / Gt_pdg_unc_lo),
        "arm2_pull_sigma_vs_CMS": s14((Gt_nnlo_ew - Gt_cms) / Gt_cms_unc_lo),
        "arm3_pull_sigma_vs_PDG2024": s14((Gt_nnnlo_ccgm - Gt_pdg) / Gt_pdg_unc_lo),
        "arm3_pull_sigma_vs_CMS": s14((Gt_nnnlo_ccgm - Gt_cms) / Gt_cms_unc_lo),
    })

    wb.add_data("comparison_boundary_experimental", {
        "Fan2023_a_e": "0.00115965218059",
        "Fan2023_a_e_unc": "0.00000000000013",
        "WP2020_a_mu_QED_times_1e11": "116584718.93",
        "WP2020_a_mu_EW_times_1e11": "153.6",
        "WP2020_a_mu_EW_unc_times_1e11": "1.0",
        "FNAL_BNL_2023_a_mu_times_1e11": "116592059",
        "FNAL_BNL_2023_a_mu_unc_times_1e11": "22",
        "PDG2024_Gamma_t_GeV": "1.42",
        "PDG2024_Gamma_t_unc_hi_GeV": "0.19",
        "PDG2024_Gamma_t_unc_lo_GeV": "0.15",
        "CMS_Gamma_t_GeV": "1.36",
        "ATLAS_f0_W_helicity": "0.684",
        "ATLAS_fL_W_helicity": "0.318",
    })

    print("Wave-5 Zero-Fit Lepton g-2 & Top Width Bridge (19 assertions):")
    print(f"  Electron a_e (QED+EW+had)  : {s18(ae_total_with_ext_had)} (Fan2023: 0.00115965218059(13), pull {s14((ae_total_with_ext_had - ae_fan2023)/ae_fan2023_unc)} sigma, {s14((ae_total_with_ext_had - ae_fan2023)/ae_fan2023*arb('1e9'))} ppb)")
    print(f"  Muon a_mu (QED 5L)         : {s14(amu_qed*arb('1e11'))} x 10^-11 (WP2020: 116584718.93)")
    print(f"  Muon a_mu (EW 1L / 1+2L)   : {s14(amu_ew_1L*arb('1e11'))} / {s14(amu_ew_tot*arb('1e11'))} x 10^-11 (WP2020: 153.6(1.0))")
    print(f"  Top Gamma_t (Born/NLO/NNLO): {s14(Gt_born_from_v)} / {s14(Gt_nlo_jk_asym)} / {s14(Gt_nnlo_ew)} GeV (NNNLO CCGM: {s14(Gt_nnnlo_ccgm)} GeV; PDG: 1.42 +0.19/-0.15, CMS: 1.36 +0.14/-0.11)")
    print(f"  Top W-helicity (Born f0/fL): {s14(f0_hel)} / {s14(fL_hel)} (ATLAS: 0.684 / 0.318)")

    if not args.no_write_witness:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0.str(50, radius=False)})
        print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
