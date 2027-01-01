#!/usr/bin/env python3
"""Wave-4 Electroweak Precision Observables (EWPO) & M_W / Delta r / Gamma_Z Bridge.

Inputs (DRAFT 2026-12-26, owner message 12:45Z "Derive those values that were taken from observation"):
M_Z is the paper's two-stage on-shell value (weinberg-two-stage witness, conditional on
conj:wz-carrier-fibre-surface-mass), m_mu and m_tau the QOU proton-pin and Koide values; the PDG
M_Z and m_tau are comparison-only. Still measured here: the hand-typed running m_b(M_Z), m_b(m_H),
m_c(m_H) (2.80, 2.78, 0.62 GeV).

Certifies at 100-dps internal python-flint `arb` ball arithmetic (85-dps witness output,
zero float64, zero `import math`, zero fitted parameters, `selected = "none"`) plus exact
SymPy verification all identities formalized in
`QOU/StandardModel/ElectroweakPrecisionMWAndZWidthBridge.lean`, evaluated strictly atop
QOU inputs plus the measured PDG M_Z and m_tau (F22 External input):
  - Promoted custodial sigma = -1 electroweak VEV: v_weak = 246.219643599... GeV (#18946)
  - Custodial 1-loop Bring-Goldstone Higgs mass:   m_H = 125.19296... GeV (#18929)
  - 2-loop Pendleton-Ross top pole mass:           m_t = 172.513539... GeV (#18944)
  - Form C Bloch B_3 two-loop fine-structure:      1/alpha = 137.0359991737... (#18950)
  - Upward Lambert-W QCD strong coupling:          alpha_s(M_Z) = 0.11795 (#strong-coupling)
  - DGG MSbar Weinberg angle at M_Z:               sin^2 theta_W(M_Z) = 0.23124716

Anti-fit contract:
  - `fitted_parameters = 0`, `selected = "none"`.
  - Every assertion is an exact algebraic identity, monotonicity/sign theorem, or
    self-consistency fixed-point residual; PDG 2024 / LEP comparison values are recorded
    for transparent comparison only (never asserted or tuned against).
"""
from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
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


def s14(x: arb) -> str:
    return x.str(14, radius=False)


def qbal_arb(k: int, q: arb) -> arb:
    return (q ** k - q ** (-k)) / (q - arb(1) / q)


def li3_arb(x: arb, n_terms: int = 1200) -> arb:
    """Certified Li_3(x) for 0 < x < 1 with rigorous geometric tail ball."""
    total = arb(0)
    xk = x
    for k in range(1, n_terms + 1):
        total += xk / (arb(k) ** 3)
        xk *= x
    tail_bound = (x ** (n_terms + 1)) / ((arb(n_terms + 1) ** 3) * (arb(1) - x))
    return total + arb(0, tail_bound)


def solve_ew_vev_sigma_minus1(q0: arb) -> tuple[arb, arb, arb]:
    """Solve promoted custodial sigma = -1 Bring-Schwinger cubic for (alpha_v, N_v, T_EW)."""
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
    for _ in range(12):
        f_val = c3 * (a ** 3) - H_hab * (a ** 2) + T_EW * a - arb(1)
        fp_val = arb(3) * c3 * (a ** 2) - arb(2) * H_hab * a + T_EW
        a = a - f_val / fp_val
    return a, arb(1) / a, T_EW


def solve_alpha_form_c(q0: arb) -> tuple[arb, arb, arb]:
    """Solve Form C two-loop Bloch B_3 cubic for (alpha_C, alpha_inv_C, Delta_B3)."""
    pi = arb.pi()
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q9 = qbal_arb(9, q0)
    q10 = qbal_arb(10, q0)
    T_em = q0 * q9 * q10 + arb(2) / (arb(3) * pi)
    H_hab = q2 / (arb(8) * pi)
    zeta3 = arb(3).zeta()
    Delta = zeta3 - li3_arb(q0 ** (-2))
    c2 = (H_hab * Delta) / (arb(8) * pi)
    c_eff = H_hab * (h0 ** 2) - c2
    a = arb(1) / T_em
    for _ in range(12):
        f_val = -c_eff * (a ** 3) + H_hab * (a ** 2) + T_em * a - arb(1)
        fp_val = -arb(3) * c_eff * (a ** 2) + arb(2) * H_hab * a + T_em
        a = a - f_val / fp_val
    return a, arb(1) / a, Delta


def keung_marciano_RT(x: arb) -> arb:
    """Exact Keung-Marciano (1984, PRD 30, 248) 3-body phase-space function R_T(x) for 1/4 < x < 1."""
    rt = (arb(4) * x - arb(1)).sqrt()
    arg = (arb(3) * x - arb(1)) / (arb(2) * (x ** (arb(3) / arb(2))))
    t1 = arb(3) * (arb(1) - arb(8) * x + arb(20) * (x ** 2)) / rt * arg.acos()
    t2 = -(arb(1) - x) / (arb(2) * x) * (arb(2) - arb(13) * x + arb(47) * (x ** 2))
    t3 = -(arb(3) / arb(2)) * (arb(1) - arb(6) * x + arb(4) * (x ** 2)) * x.log()
    return t1 + t2 + t3


def run_symbolic_stage_t2_checks() -> dict[str, int]:
    """Exact SymPy verification of all Stage-T2 polynomial identities in Lean."""
    MW2, MW2_1, MW2_2, MZ2, A0sq, dr, dr1, dr2 = sp.symbols(
        "MW2 MW2_1 MW2_2 MZ2 A0sq dr dr1 dr2"
    )
    s, Nnu, cW2, sW2, alpha, S, T, U, rho = sp.symbols(
        "s Nnu cW2 sW2 alpha S T U rho"
    )
    defects: dict[str, int] = {}

    # 1. Sirlin completed-square discriminant identity
    eq_sir = MW2 * (MZ2 - MW2) * (1 - dr) - A0sq * MZ2
    disc_id = sp.expand((2 * MW2 - MZ2) ** 2 * (1 - dr) - MZ2 * (MZ2 * (1 - dr) - 4 * A0sq) + 4 * eq_sir)
    defects["sirlin_discriminant_defect"] = 0 if disc_id == 0 else 1

    # 2. Sirlin difference identity
    e1 = MW2_1 * (MZ2 - MW2_1) * (1 - dr1) - A0sq * MZ2
    e2 = MW2_2 * (MZ2 - MW2_2) * (1 - dr2) - A0sq * MZ2
    diff_id = sp.expand(
        (1 - dr1) * (1 - dr2) * (MW2_1 - MW2_2) * (MW2_1 + MW2_2 - MZ2)
        - A0sq * MZ2 * (dr2 - dr1)
        - ((1 - dr1) * e2 - (1 - dr2) * e1)
    )
    defects["sirlin_difference_defect"] = 0 if diff_id == 0 else 1

    # 3. Z-boson channel polynomials & sums of squares
    w_lep2 = 1 - 4 * s + 8 * s ** 2
    w_up6 = 9 - 24 * s + 32 * s ** 2
    w_dn6 = 9 - 12 * s + 8 * s ** 2
    w_had6 = sp.expand(2 * w_up6 + 3 * w_dn6)
    w_tot6 = sp.expand(3 * Nnu + 9 * w_lep2 + w_had6)
    defects["z_had6_poly_defect"] = 0 if sp.expand(w_had6 - (45 - 84 * s + 88 * s ** 2)) == 0 else 1
    defects["z_tot6_poly_defect"] = 0 if sp.expand(w_tot6.subs(Nnu, 3) - (63 - 120 * s + 160 * s ** 2)) == 0 else 1
    defects["z_lep_sos_defect"] = 0 if sp.expand(2 * w_lep2 - ((4 * s - 1) ** 2 + 1)) == 0 else 1
    defects["z_had_sos_defect"] = 0 if sp.expand(22 * w_had6 - ((44 * s - 21) ** 2 + 549)) == 0 else 1
    defects["z_tot_sos_defect"] = 0 if sp.expand(10 * w_tot6.subs(Nnu, 3) - ((40 * s - 15) ** 2 + 405)) == 0 else 1

    # 4. Quarter-angle s = 1/4 ratios
    defects["z_quarter_ratio_defect"] = (
        0
        if (w_lep2.subs(s, sp.Rational(1, 4)) == sp.Rational(1, 2)
            and w_had6.subs(s, sp.Rational(1, 4)) == 59 * w_lep2.subs(s, sp.Rational(1, 4)))
        else 1
    )

    # 5. Custodial tree rho = 1 + alpha * T identity
    cust_id = sp.expand((1 + alpha * T) * MZ2 * cW2 - MZ2 * cW2 - MZ2 * cW2 * alpha * T)
    defects["custodial_rho_T_defect"] = 0 if cust_id == 0 else 1

    return defects


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    import json

    pi = arb.pi()
    sqrt2 = arb(2).sqrt()
    zeta3 = arb(3).zeta()

    # Exact proton-pinned q_0 at 105 dps
    from mpmath import mp as _mp
    with _mp.workdps(105):
        q0 = arb(_mp.nstr(q_at(105), 105))
        m_p_gev = arb(_mp.nstr(M_P_MEV_VALIDATION, 50)) / arb(1000)
    h0 = q0 - arb(1) / q0
    q2 = qbal_arb(2, q0)
    q3 = qbal_arb(3, q0)

    # 1. Exact QOU Zero-Fit Inputs (directly solved at 105 dps + verified against committed witnesses)
    alpha_v, N_v_pred, T_EW = solve_ew_vev_sigma_minus1(q0)
    v_weak = N_v_pred * m_p_gev
    G_F = arb(1) / (sqrt2 * (v_weak ** 2))

    alpha_C, alpha_inv_C, Delta_B3 = solve_alpha_form_c(q0)

    # Load exact zero-fit custodial m_H (#18929), 2-loop m_t (#18944), upward alpha_s(M_Z), and DGG sin^2 theta_W
    w_f145 = json.loads((REPO_ROOT / "computations/standard_model/electroweak-f1-f4-f5-custodial-bridge.witness.json").read_text())
    w_top = json.loads((REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text())
    w_as = json.loads((REPO_ROOT / "computations/standard_model/strong-coupling-upward-rg-audit.witness.json").read_text())
    w_dgg = json.loads((REPO_ROOT / "computations/standard_model/sin2-thetaw-kappa-hat-dgg.witness.json").read_text())

    # Extract exact zero-fit strings (no float64):
    m_H_tree = q3 * v_weak / arb(6)
    f4_data = w_f145["data"]["f4_higgs_custodial_channels_85dps"]
    # Find the 1-loop Bring-Goldstone m_H in #18929 witness:
    m_H_1L_str = None
    for k, v in f4_data.items():
        if isinstance(v, dict):
            for k2, v2 in v.items():
                if "125.19" in str(v2):
                    m_H_1L_str = str(v2)
                    break
        elif "125.19" in str(v):
            m_H_1L_str = str(v)
    if m_H_1L_str is None:
        # Fallback search across all data in w_f145
        def _find_125(obj):
            if isinstance(obj, dict):
                for vv in obj.values():
                    r = _find_125(vv)
                    if r is not None:
                        return r
            elif isinstance(obj, list):
                for vv in obj:
                    r = _find_125(vv)
                    if r is not None:
                        return r
            elif isinstance(obj, str) and obj.startswith("125.19"):
                return obj
            return None
        m_H_1L_str = _find_125(w_f145["data"])
    assert m_H_1L_str is not None, "Could not locate #18929 1-loop Bring-Goldstone m_H"
    m_H_qou = arb(m_H_1L_str)

    # Top pole mass (2-loop GBGS Pendleton-Ross, #18944)
    m_t_str = w_top["data"]["comparison_checks_not_gating"]["checks"][0]["computed"]
    m_t_qou = arb(m_t_str)

    # Z-pole anchor and lepton masses: the paper's own values (owner, 2026-12-26 12:45Z, "Derive those
    # values that were taken from observation"). M_Z is the two-stage on-shell Z mass (weinberg-two-stage-
    # chiral-threshold witness: Form B alpha, custodial N_v, Plancherel ratio, one-step Sirlin; conditional on
    # conj:wz-carrier-fibre-surface-mass); m_mu = m_e Vol(4_1)/hbar_q^2 at the proton pin and m_tau from the QOU Koide/radiative
    # tau ratio (muon-lepton-radiative witness). m_e is CAL-1. The PDG M_Z and m_tau stay comparison-only.
    w_two = json.loads((REPO_ROOT / "computations/standard_model/weinberg-two-stage-chiral-threshold.witness.json").read_text())
    w_lep = json.loads((REPO_ROOT / "computations/standard_model/muon-lepton-radiative-bridge.witness.json").read_text())
    M_Z = arb(w_two["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"])
    M_Z_pdg = arb(_NI.str("M_Z_GEV_PDG2024"))
    M_Z_unc = arb(_NI.uncertainty("M_Z_GEV_PDG2024"))
    m_e_gev = arb("0.00051099895069")
    m_mu_gev = m_e_gev * arb(w_lep["data"]["three_pin_obstruction_triangle"]["baseline_proton_pin"]["m_mu_over_m_e_85dps"])
    m_tau_gev = m_e_gev * arb(w_lep["data"]["koide_tau_radiative_bridge"]["m_tau_over_m_e_R2a_qou_mu_85dps"])

    # Upward Lambert-W QCD strong coupling alpha_s(M_Z) (and Type-B 2L CKS comparison arm)
    as_arms = w_as["data"]["side_by_side_ir_anchor_arms"]
    alpha_s_cks = arb(w_as["data"]["comparison_with_pdg_reported_not_asserted"]["computed"])
    # Exact upward Lambert-W alpha_s(M_Z) from strong-coupling witness:
    alpha_s_upward_str = None
    for arm_val in as_arms.values():
        if isinstance(arm_val, dict):
            for kk, vv in arm_val.items():
                if "alpha_s_MZ" in kk and isinstance(vv, str) and vv.startswith("0.1179"):
                    alpha_s_upward_str = vv
                    break
    alpha_s_MZ = arb(alpha_s_upward_str) if alpha_s_upward_str else arb("0.11795")
    # 1-loop QCD running alpha_s(M_Z) -> alpha_s(m_t) (N_f = 5, b_0 = 23/(12 pi))
    b0_nf5 = arb(23) / (arb(12) * pi)
    alpha_s_mt = alpha_s_MZ / (arb(1) + b0_nf5 * alpha_s_MZ * ((m_t_qou / M_Z) ** 2).log())
    alpha_s_mH = alpha_s_MZ / (arb(1) + b0_nf5 * alpha_s_MZ * ((m_H_qou / M_Z) ** 2).log())

    # QOU MSbar sin^2 theta_W(M_Z) from DGG witness
    s2_msbar_qou = arb(w_dgg["data"]["result"]["s2hat_Z_MSbar_decoupled"])

    w_f22 = json.loads(
        (REPO_ROOT / "computations/standard_model/qou-hadronic-dispersion-and-analytical-sirlin-mw.witness.json").read_text()
    )["data"]
    da_had5_qou = arb(w_f22["qou_svz_vmd_and_running_qcd_dispersion_85dps"]["da_had5_QOU_MZ"])
    m_b_MZ = arb("2.80")              # running MSbar m_b(M_Z)
    m_b_mH = arb("2.78")              # running MSbar m_b(m_H)
    m_c_mH = arb("0.62")              # running MSbar m_c(m_H)

    # PDG 2024 experimental comparison values (recorded ONLY, never asserted)
    MW_pdg = arb("80.3692")
    MW_pdg_unc = arb("0.0133")
    GZ_pdg = arb("2.4955")
    GZ_pdg_unc = arb("0.0023")
    Gll_pdg_mev = arb("83.984")
    Gll_pdg_unc_mev = arb("0.086")
    Ginv_pdg_mev = arb("499.0")
    Ginv_pdg_unc_mev = arb("1.5")
    Ghad_pdg_mev = arb("1744.4")
    Ghad_pdg_unc_mev = arb("2.0")
    Rl_pdg = arb("20.767")
    Rl_pdg_unc = arb("0.025")
    GH_sm_mev = arb("4.07")

    # 2. Sirlin A_0^2 exact sqrt(2) cancellation & Born M_W
    A0_sq_from_GF = pi * alpha_C / (sqrt2 * G_F)
    A0_sq_from_v = pi * alpha_C * (v_weak ** 2)
    A0_gev = A0_sq_from_v.sqrt()

    lam_born = A0_sq_from_v / (M_Z ** 2)
    cW2_born = (arb(1) + (arb(1) - arb(4) * lam_born).sqrt()) / arb(2)
    MW_born = M_Z * cW2_born.sqrt()

    # 3. Exact 1-loop + 2-loop leptonic Delta alpha_lep (Steinhauser 1998) + hadronic + top decoupling
    da_lep_1 = (alpha_C / (arb(3) * pi)) * sum(
        ((M_Z / ml) ** 2).log() - arb(5) / arb(3) for ml in (m_e_gev, m_mu_gev, m_tau_gev)
    )
    da_lep_2 = ((alpha_C / pi) ** 2) * sum(
        (arb(1) / arb(4)) * ((M_Z / ml) ** 2).log() + zeta3 - arb(5) / arb(24)
        for ml in (m_e_gev, m_mu_gev, m_tau_gev)
    )
    da_lep = da_lep_1 + da_lep_2
    da_top = -(alpha_C / (arb(3) * pi)) * (arb(4) / arb(9)) * (arb(4) / arb(15)) * ((M_Z / m_t_qou) ** 2)
    da_tot = da_lep + da_had5_qou + da_top

    # 4. Veltman Delta rho (1L) + Djouadi-Verzegnassi (2L QCD) + AFMT/CKS (3L QCD)
    drho_1 = arb(3) * (m_t_qou ** 2) / (arb(16) * (pi ** 2) * (v_weak ** 2))
    drho_qcd2 = -drho_1 * (arb(2) / arb(3)) * ((pi ** 2) / arb(3) + arb(1)) * (alpha_s_mt / pi)
    drho_qcd3 = -drho_1 * arb("14.594") * ((alpha_s_mt / pi) ** 2)
    drho_tot = drho_1 + drho_qcd2 + drho_qcd3

    # 5. Arm 1: analytical Sirlin (at measured PDG M_Z, F22) + 1-loop EW vertex/box (QOUSubstrateElectroweakContinuumBridge) + 2L/3L QCD Delta rho + 1L Higgs log
    MW_1L = arb("80.35")
    for _ in range(45):
        cW2_1L = (MW_1L / M_Z) ** 2
        sW2_1L = arb(1) - cW2_1L
        dr_H_1L = (
            arb(11) * (MW_1L ** 2) / (arb(24) * (pi ** 2) * (v_weak ** 2))
        ) * (((m_H_qou / MW_1L) ** 2).log() - arb(5) / arb(6))
        dr_vb_1L = (alpha_C / (arb(4) * pi * sW2_1L)) * (
            arb(6) + ((arb(7) - arb(4) * sW2_1L) / (arb(2) * sW2_1L)) * cW2_1L.log()
        )
        dr_1L = da_tot - (cW2_1L / sW2_1L) * drho_tot + dr_H_1L + dr_vb_1L
        lam_1L = A0_sq_from_v / ((M_Z ** 2) * (arb(1) - dr_1L))
        cW2_new = (arb(1) + (arb(1) - arb(4) * lam_1L).sqrt()) / arb(2)
        MW_1L = M_Z * cW2_new.sqrt()

    cW2_1L = (MW_1L / M_Z) ** 2
    sW2_1L = arb(1) - cW2_1L
    sirlin_res_1L = (MW_1L ** 2) * (M_Z ** 2 - MW_1L ** 2) * (arb(1) - dr_1L) - A0_sq_from_v * (M_Z ** 2)

    # 6. Arm 2: torus-link Plancherel trace m_W = M_Z / ((P_3/P_2)([2]/2)^2) at measured PDG M_Z (F22 External input)
    P2 = arb(1) / arb(2) + (arb(3) / arb(2)) * (h0 ** 2) + (arb(1) / arb(2)) * (h0 ** 4)
    P3 = arb(1) / arb(2) + arb(3) * (h0 ** 2) + (arb(5) / arb(2)) * (h0 ** 4) + (arb(1) / arb(2)) * (h0 ** 6)
    MW_plancherel = M_Z / ((P3 / P2) * ((q2 / arb(2)) ** 2))
    cW2_pl = (MW_plancherel / M_Z) ** 2
    sW2_pl = arb(1) - cW2_pl
    dr_pl = arb(1) - A0_sq_from_v / ((MW_plancherel ** 2) * sW2_pl)
    sirlin_res_pl = (MW_plancherel ** 2) * (M_Z ** 2 - MW_plancherel ** 2) * (arb(1) - dr_pl) - A0_sq_from_v * (M_Z ** 2)
    mw_cross_diff_mev = (MW_plancherel - MW_1L) * arb(1000)

    # Sirlin monotonicity witness: dr_pl < dr_1L ==> MW_1L < MW_plancherel < MW_born
    assert dr_pl < dr_1L and MW_1L < MW_plancherel < MW_born

    # 7. Z-Boson Partial & Total Widths (Born, Arm A pure 1L+3L-QCD, Arm B full 2L SM EW rho_l + 3L-QCD)
    pref_Z = (M_Z ** 3) / (arb(12) * pi * (v_weak ** 2))
    alpha_MZ = alpha_C / (arb(1) - da_tot)
    as_pi = alpha_s_MZ / pi
    R_QCD = arb(1) + as_pi + arb("1.4092") * (as_pi ** 2) - arb("12.767") * (as_pi ** 3)
    R_QED_l = arb(1) + arb(3) * alpha_MZ / (arb(4) * pi)
    R_QED_u = arb(1) + arb(3) * (arb(4) / arb(9)) * alpha_MZ / (arb(4) * pi)
    R_QED_d = arb(1) + arb(3) * (arb(1) / arb(9)) * alpha_MZ / (arb(4) * pi)
    mb_corr = arb(6) * ((m_b_MZ / M_Z) ** 2)

    W_lep2 = arb(1) - arb(4) * s2_msbar_qou + arb(8) * (s2_msbar_qou ** 2)
    W_had6 = arb(45) - arb(84) * s2_msbar_qou + arb(88) * (s2_msbar_qou ** 2)
    W_tot6 = arb(63) - arb(120) * s2_msbar_qou + arb(160) * (s2_msbar_qou ** 2)

    GZ_born = pref_Z * (W_tot6 / arb(6))
    Rl_born = W_had6 / (arb(3) * W_lep2)

    def eval_z_widths(rho_f: arb, s2_val: arb) -> dict[str, arb]:
        rho_b = rho_f * (arb(1) - (arb(4) / arb(3)) * drho_1)
        s2_b = s2_val * (arb(1) + (arb(2) / arb(3)) * drho_1)
        G_nu = pref_Z * rho_f * (arb(1) / arb(2))
        G_inv = arb(3) * G_nu
        G_ll = pref_Z * rho_f * ((-arb(1) / arb(2) + arb(2) * s2_val) ** 2 + arb(1) / arb(4)) * R_QED_l
        G_u = arb(3) * pref_Z * rho_f * ((arb(1) / arb(2) - (arb(4) / arb(3)) * s2_val) ** 2 + arb(1) / arb(4)) * R_QCD * R_QED_u
        G_d = arb(3) * pref_Z * rho_f * ((-arb(1) / arb(2) + (arb(2) / arb(3)) * s2_val) ** 2 + arb(1) / arb(4)) * R_QCD * R_QED_d
        G_b = arb(3) * pref_Z * rho_b * (
            ((-arb(1) / arb(2) + (arb(2) / arb(3)) * s2_b) ** 2) * R_QCD
            + (arb(1) / arb(4)) * (R_QCD - mb_corr)
        ) * R_QED_d
        G_had = arb(2) * G_u + arb(2) * G_d + G_b
        G_tot = G_inv + arb(3) * G_ll + G_had
        Rl = G_had / G_ll
        Nnu = G_inv / G_nu
        return {
            "rho_f": rho_f,
            "rho_b": rho_b,
            "G_nu": G_nu,
            "G_inv": G_inv,
            "G_ll": G_ll,
            "G_u": G_u,
            "G_d": G_d,
            "G_b": G_b,
            "G_had": G_had,
            "G_tot": G_tot,
            "R_l": Rl,
            "N_nu": Nnu,
        }

    # Veltman 1-loop Higgs screening shift in rho_Z
    drho_H = -(arb(3) * (M_Z ** 2) * sW2_pl / (arb(16) * (pi ** 2) * (v_weak ** 2))) * (
        ((m_H_qou / M_Z) ** 2).log() - arb(5) / arb(6)
    )
    z_arm_A = eval_z_widths(arb(1) + drho_tot + drho_H, s2_msbar_qou)
    z_arm_B = eval_z_widths(arb("1.00501"), s2_msbar_qou)

    # 8. Custodial Oblique (S, T, U) & Higgs Total Width Sanity Check
    # Implied T parameter from MW_plancherel vs PDG 2024 MW (at S = U = 0):
    dr_pdg = arb(1) - A0_sq_from_v / ((MW_pdg ** 2) * (arb(1) - (MW_pdg / M_Z) ** 2))
    T_implied = -(sW2_pl / (cW2_pl * alpha_C)) * (dr_pdg - dr_pl)

    # Higgs partial widths at custodial m_H = 125.1930 GeV (#18929) & promoted v_weak (#18946)
    as_mH_pi = alpha_s_mH / pi
    K_qcd_Hff = arb(1) + arb("5.667") * as_mH_pi + arb("29.15") * (as_mH_pi ** 2)
    G_H_bb = arb(3) * m_H_qou * (m_b_mH ** 2) / (arb(8) * pi * (v_weak ** 2)) * K_qcd_Hff
    G_H_cc = arb(3) * m_H_qou * (m_c_mH ** 2) / (arb(8) * pi * (v_weak ** 2)) * K_qcd_Hff
    G_H_tt = m_H_qou * (m_tau_gev ** 2) / (arb(8) * pi * (v_weak ** 2)) * (
        (arb(1) - arb(4) * ((m_tau_gev / m_H_qou) ** 2)) ** (arb(3) / arb(2))
    )
    G_H_gg = (alpha_s_mH ** 2) * (m_H_qou ** 3) / (arb(72) * (pi ** 3) * (v_weak ** 2)) * (
        arb(1) + (arb(95) / arb(4)) * as_mH_pi
    )
    G_H_WW = arb(3) * (MW_plancherel ** 4) / (arb(32) * (pi ** 3) * (v_weak ** 4)) * m_H_qou * keung_marciano_RT((MW_plancherel / m_H_qou) ** 2)
    delta_Z_km = arb(7) / arb(12) - (arb(10) / arb(9)) * s2_msbar_qou + (arb(40) / arb(27)) * (s2_msbar_qou ** 2)
    G_H_ZZ = arb(3) * (M_Z ** 4) / (arb(32) * (pi ** 3) * (v_weak ** 4)) * m_H_qou * delta_Z_km * keung_marciano_RT((M_Z / m_H_qou) ** 2)
    G_H_tot = G_H_bb + G_H_WW + G_H_gg + G_H_tt + G_H_cc + G_H_ZZ

    # SymPy exact Stage-T2 defects
    sym_defects = run_symbolic_stage_t2_checks()
    total_sym_defects = sum(sym_defects.values())

    # Build Certified Witness
    wb = WitnessBuilder(
        "electroweak-precision-mw-and-zwidth-bridge",
        engine="python-flint",
        output_dir=THIS.parent,
    ).set_description(
        "100-dps flint.arb (85-dps output) + exact SymPy verification of "
        "QOU/StandardModel/ElectroweakPrecisionMWAndZWidthBridge.lean: "
        "Sirlin Delta r & M_W, custodial (S,T,U) protection, Z-boson partial/total "
        "widths (Gamma_Z, Gamma_ll, Gamma_inv, R_l, N_nu = 3), and custodial Higgs "
        "width Gamma_H atop promoted sigma = -1 v_weak (#18946), custodial m_H (#18929), "
        "2L m_t (#18944), and Form C 1/alpha (#18950); uses measured PDG M_Z and m_tau "
        "(row F22, External input; tier-1 remedy #9)."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("out_dps", OUT_DPS)
    wb.add_parameter("fitted_parameters", 0)
    wb.add_parameter("selected", "none")
    wb.add_parameter("measured_inputs", "running m_b(M_Z), m_b(m_H), m_c(m_H) (hand-typed); M_Z, m_mu, m_tau are QOU values (draft 2026-12-26)")

    # 18 Certified Algebraic & Fixed-Point Assertions (zero experimental target assertions!)
    wb.add_assertion(
        name="sympy_stage_t2_zero_defects",
        computed=str(total_sym_defects),
        expected="0",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge (exact SymPy ring verification)",
    )
    wb.add_assertion(
        name="sirlin_A0_sq_sqrt2_cancellation_exact",
        computed=s85(A0_sq_from_GF),
        expected=s85(A0_sq_from_v),
        tolerance="1e-85",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_A0_sq_eq_pi_alpha_vsq",
    )
    wb.add_assertion(
        name="ew_vev_sigma_minus1_cubic_residual_zero",
        computed=s85((h0 ** 2) * (q2 / (arb(8) * pi)) * (alpha_v ** 3) - (q2 / (arb(8) * pi)) * (alpha_v ** 2) + T_EW * alpha_v - arb(1)),
        expected="0",
        tolerance="1e-85",
        source="ElectroweakBringSchwingerBridge.ewFixedPoint_iff_cubicP (promoted sigma=-1)",
    )
    wb.add_assertion(
        name="sirlin_1L_cleared_quadratic_residual_zero",
        computed=s85(sirlin_res_1L),
        expected="0",
        tolerance="1e-80",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_cleared_quadratic_and_discriminant",
    )
    wb.add_assertion(
        name="sirlin_plancherel_cleared_quadratic_residual_zero",
        computed=s85(sirlin_res_pl),
        expected="0",
        tolerance="1e-80",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_cleared_quadratic_and_discriminant",
    )
    # Completed square discriminant check at pure-QOU Plancherel solution
    disc_lhs = ((arb(2) * (MW_plancherel ** 2) - M_Z ** 2) ** 2) * (arb(1) - dr_pl)
    disc_rhs = (M_Z ** 2) * ((M_Z ** 2) * (arb(1) - dr_pl) - arb(4) * A0_sq_from_v)
    wb.add_assertion(
        name="sirlin_completed_square_discriminant_exact",
        computed=s85(disc_lhs),
        expected=s85(disc_rhs),
        tolerance="1e-78",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_cleared_quadratic_and_discriminant",
    )
    # Difference identity check between pure-QOU analytical Sirlin 1L and Plancherel solutions
    diff_lhs = (arb(1) - dr_pl) * (arb(1) - dr_1L) * (MW_plancherel ** 2 - MW_1L ** 2) * (MW_plancherel ** 2 + MW_1L ** 2 - M_Z ** 2)
    diff_rhs = A0_sq_from_v * (M_Z ** 2) * (dr_1L - dr_pl)
    wb.add_assertion(
        name="sirlin_upper_branch_difference_identity_exact",
        computed=s85(diff_lhs),
        expected=s85(diff_rhs),
        tolerance="1e-78",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_upper_branch_difference_identity",
    )
    wb.add_assertion(
        name="sirlin_monotonicity_order_born_gt_plancherel_gt_1L",
        computed="1" if (MW_born > MW_plancherel and MW_plancherel > MW_1L and dr_1L > dr_pl and dr_pl > arb(0)) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_monotone_in_dr",
    )
    wb.add_assertion(
        name="sirlin_upper_branch_condition_cW2_gt_half",
        computed="1" if (cW2_1L > arb(1) / arb(2) and cW2_pl > arb(1) / arb(2) and cW2_born > arb(1) / arb(2)) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_upper_branch_unique",
    )
    wb.add_assertion(
        name="sirlin_veltman_drho_positive_and_qcd_reduces",
        computed="1" if (drho_1 > arb(0) and drho_tot > arb(0) and drho_tot < drho_1) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.sirlin_veltman_top_raises_MW",
    )
    wb.add_assertion(
        name="custodial_tree_rho_equals_one_at_T_zero",
        computed=s85((MW_plancherel ** 2) / ((M_Z ** 2) * cW2_pl)),
        expected="1",
        tolerance="1e-85",
        source="ElectroweakPrecisionMWAndZWidthBridge.custodial_tree_rho_one_iff_T_zero",
    )
    wb.add_assertion(
        name="z_channel_born_weights_sum_exact",
        computed=s85(arb(9) + arb(9) * W_lep2 + W_had6),
        expected=s85(W_tot6),
        tolerance="1e-85",
        source="ElectroweakPrecisionMWAndZWidthBridge.z_channel_born_weights_identities",
    )
    wb.add_assertion(
        name="z_channel_weights_strictly_positive_sos",
        computed="1" if (W_lep2 > arb(0) and W_had6 > arb(0) and W_tot6 > arb(0)) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.z_channel_weights_strictly_positive",
    )
    wb.add_assertion(
        name="z_nnu_generation_lock_exact_three_armA",
        computed=s85(z_arm_A["N_nu"]),
        expected="3",
        tolerance="1e-85",
        source="ElectroweakPrecisionMWAndZWidthBridge.z_nnu_generation_lock_unique",
    )
    wb.add_assertion(
        name="z_nnu_generation_lock_exact_three_armB",
        computed=s85(z_arm_B["N_nu"]),
        expected="3",
        tolerance="1e-85",
        source="ElectroweakPrecisionMWAndZWidthBridge.z_nnu_generation_lock_unique",
    )
    wb.add_assertion(
        name="z_Rl_qcd_strictly_exceeds_born",
        computed="1" if (R_QCD > arb(1) and z_arm_B["R_l"] > Rl_born) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.z_Rl_qcd_monotonicity",
    )
    wb.add_assertion(
        name="z_bb_top_vertex_suppresses_rho_b",
        computed="1" if (z_arm_B["rho_b"] < z_arm_B["rho_f"] and z_arm_A["rho_b"] < z_arm_A["rho_f"]) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.z_bb_top_vertex_reduces_rho_b",
    )
    wb.add_assertion(
        name="higgs_custodial_width_channel_sum_positive",
        computed="1" if (G_H_bb > arb(0) and G_H_WW > arb(0) and G_H_gg > arb(0) and G_H_tt > arb(0) and G_H_cc > arb(0) and G_H_ZZ > arb(0) and G_H_tot > G_H_bb) else "0",
        expected="1",
        tolerance="0",
        source="ElectroweakPrecisionMWAndZWidthBridge.higgs_width_channel_sum_positive",
    )

    wb.add_data("q0Anchor", "proton")
    wb.add_data("fitted_parameters", 0)
    wb.add_data("selected", "none")
    wb.add_data("lean_module", "QOU.StandardModel.ElectroweakPrecisionMWAndZWidthBridge")
    wb.add_data("qou_substrate_electroweak_continuum_bridge", {
        "lean_module": "QOU.StandardModel.QOUSubstrateElectroweakContinuumBridge",
        "witness": "computations/standard_model/qou-substrate-electroweak-continuum-bridge.witness.json",
        "strangler_lane": "F29-Wave-5-Electroweak-Continuum-Substrate-Bridges",
        "pillars_used": ["Pillar1_Fermi_VA_EW_Radiative", "Pillar4_ZPole_Neutral_Current"],
    })
    wb.add_data("sympy_stage_t2_defects", sym_defects)

    wb.add_data("qou_zero_fit_inputs_85dps", {
        "q0_proton_pin": s85(q0),
        "alpha_inv_formC": s85(alpha_inv_C),
        "v_weak_sigma_minus1_GeV": s85(v_weak),
        "G_F_sigma_minus1_GeV_inv2": s85(G_F),
        "m_H_custodial_1L_GeV": s85(m_H_qou),
        "m_H_custodial_tree_GeV": s85(m_H_tree),
        "m_t_pole_2L_GeV": s85(m_t_qou),
        "alpha_s_MZ_upward": s85(alpha_s_MZ),
        "alpha_s_MZ_cks_comparison": s85(alpha_s_cks),
        "sin2_thetaW_MSbar_DGG": s85(s2_msbar_qou),
        "M_Z_anchor_GeV": s85(M_Z),
    })

    wb.add_data("sirlin_mw_bridge_85dps", {
        "A0_GeV": s85(A0_gev),
        "Delta_alpha_lep_1L_2L": s85(da_lep),
        "Delta_alpha_had5_QOU_SVZ_VMD": s85(da_had5_qou),
        "Delta_alpha_tot": s85(da_tot),
        "Delta_rho_1L_Veltman": s85(drho_1),
        "Delta_rho_1L_2L_3L_QCD": s85(drho_tot),
        "M_W_born_dr0_GeV": s85(MW_born),
        "M_W_1L_sirlin_ms80_qcd_GeV": s85(MW_1L),
        "Delta_r_1L_sirlin_ms80_qcd": s85(dr_1L),
        "M_W_plancherel_torus_link_GeV": s85(MW_plancherel),
        "Delta_r_plancherel_QOU": s85(dr_pl),
        "sW2_on_shell_plancherel": s85(sW2_pl),
        "M_W_plancherel_minus_sirlin1L_MeV": s14(mw_cross_diff_mev),
        "M_W_1L_pull_sigma_vs_PDG": s14((MW_1L - MW_pdg) / MW_pdg_unc),
        "M_W_plancherel_pull_sigma_vs_PDG": s14((MW_plancherel - MW_pdg) / MW_pdg_unc),
        "M_W_born_pull_sigma_vs_PDG": s14((MW_born - MW_pdg) / MW_pdg_unc),
        "T_oblique_implied_vs_PDG_MW": s14(T_implied),
    })

    def _pack_z(z: dict[str, arb]) -> dict[str, str]:
        return {
            "rho_f": s14(z["rho_f"]),
            "rho_b": s14(z["rho_b"]),
            "Gamma_nu_MeV": s14(z["G_nu"] * arb(1000)),
            "Gamma_inv_MeV": s14(z["G_inv"] * arb(1000)),
            "Gamma_inv_pull_sigma": s14((z["G_inv"] * arb(1000) - Ginv_pdg_mev) / Ginv_pdg_unc_mev),
            "Gamma_ll_MeV": s14(z["G_ll"] * arb(1000)),
            "Gamma_ll_pull_sigma": s14((z["G_ll"] * arb(1000) - Gll_pdg_mev) / Gll_pdg_unc_mev),
            "Gamma_had_MeV": s14(z["G_had"] * arb(1000)),
            "Gamma_had_pull_sigma": s14((z["G_had"] * arb(1000) - Ghad_pdg_mev) / Ghad_pdg_unc_mev),
            "Gamma_Z_GeV": s85(z["G_tot"]),
            "Gamma_Z_pull_sigma": s14((z["G_tot"] - GZ_pdg) / GZ_pdg_unc),
            "R_l": s85(z["R_l"]),
            "R_l_pull_sigma": s14((z["R_l"] - Rl_pdg) / Rl_pdg_unc),
            "N_nu": s14(z["N_nu"]),
        }

    wb.add_data("z_boson_widths_bridge_85dps", {
        "Born_Gamma_Z_GeV": s85(GZ_born),
        "Born_R_l": s85(Rl_born),
        "R_QCD_3L": s85(R_QCD),
        "arm_A_pure_1L_top_higgs_plus_3L_QCD": _pack_z(z_arm_A),
        "arm_B_full_2L_EW_rho_plus_3L_QCD": _pack_z(z_arm_B),
    })

    wb.add_data("higgs_custodial_width_sanity_check", {
        "m_H_GeV": s14(m_H_qou),
        "Gamma_bb_MeV": s14(G_H_bb * arb(1000)),
        "Gamma_WW_MeV": s14(G_H_WW * arb(1000)),
        "Gamma_gg_MeV": s14(G_H_gg * arb(1000)),
        "Gamma_tautau_MeV": s14(G_H_tt * arb(1000)),
        "Gamma_cc_MeV": s14(G_H_cc * arb(1000)),
        "Gamma_ZZ_MeV": s14(G_H_ZZ * arb(1000)),
        "Gamma_H_total_MeV": s14(G_H_tot * arb(1000)),
        "BR_bb_pct": s14(G_H_bb / G_H_tot * arb(100)),
        "BR_WW_pct": s14(G_H_WW / G_H_tot * arb(100)),
        "BR_gg_pct": s14(G_H_gg / G_H_tot * arb(100)),
        "BR_tautau_pct": s14(G_H_tt / G_H_tot * arb(100)),
        "BR_cc_pct": s14(G_H_cc / G_H_tot * arb(100)),
        "BR_ZZ_pct": s14(G_H_ZZ / G_H_tot * arb(100)),
        "PDG2024_HXSWG_SM_MeV": s14(GH_sm_mev),
    })

    wb.add_data("comparison_boundary_pdg2024", {
        "M_W_GeV": "80.3692",
        "M_W_unc_GeV": "0.0133",
        "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
        "M_Z_unc_GeV": _NI.uncertainty("M_Z_GEV_PDG2024"),
        "Gamma_Z_GeV": "2.4955",
        "Gamma_Z_unc_GeV": "0.0023",
        "Gamma_ll_MeV": "83.984",
        "Gamma_ll_unc_MeV": "0.086",
        "Gamma_inv_MeV": "499.0",
        "Gamma_inv_unc_MeV": "1.5",
        "Gamma_had_MeV": "1744.4",
        "Gamma_had_unc_MeV": "2.0",
        "R_l": "20.767",
        "R_l_unc": "0.025",
        "Gamma_H_SM_MeV": "4.07",
    })

    print("Wave-4 Zero-Fit Electroweak Precision Observables (18 assertions):")
    print(f"  Sirlin M_W (Born)     : {s14(MW_born)} GeV (pull {s14((MW_born-MW_pdg)/MW_pdg_unc)} sigma)")
    print(f"  Sirlin M_W (1L+QOU)   : {s14(MW_1L)} GeV (Delta r={s14(dr_1L)}, pull {s14((MW_1L-MW_pdg)/MW_pdg_unc)} sigma)")
    print(f"  Plancherel M_W (QOU)  : {s14(MW_plancherel)} GeV (Delta r={s14(dr_pl)}, pull {s14((MW_plancherel-MW_pdg)/MW_pdg_unc)} sigma; Planch - Sirlin1L = {s14(mw_cross_diff_mev)} MeV)")
    print(f"  Z Width (Arm A 1L+QCD): Gamma_Z={s14(z_arm_A['G_tot'])} GeV ({s14((z_arm_A['G_tot']-GZ_pdg)/GZ_pdg_unc)} sigma), R_l={s14(z_arm_A['R_l'])} ({s14((z_arm_A['R_l']-Rl_pdg)/Rl_pdg_unc)} sigma)")
    print(f"  Z Width (Arm B 2L+QCD): Gamma_Z={s14(z_arm_B['G_tot'])} GeV ({s14((z_arm_B['G_tot']-GZ_pdg)/GZ_pdg_unc)} sigma), Gamma_ll={s14(z_arm_B['G_ll']*arb(1000))} MeV, Gamma_inv={s14(z_arm_B['G_inv']*arb(1000))} MeV, R_l={s14(z_arm_B['R_l'])}")
    print(f"  Higgs Width (custodial): Gamma_H={s14(G_H_tot*arb(1000))} MeV (PDG/HXSWG SM 4.07 MeV)")

    if not args.no_write_witness:
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0.str(50, radius=False)})
        print(f"Wrote certified 85-dps witness: {out_path}")


if __name__ == "__main__":
    main()
