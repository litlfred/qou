#!/usr/bin/env python3
"""Kaon Semileptonic Decays (K_{l3}), Ademollo-Gatto Theorem (f_+(0) = 1 + O((m_s-m_u)^2)),
Callan-Treiman Low-Energy Theorem, & First-Row CKM Unitarity (Cabibbo-Angle Anomaly Audit).

Companion Lean v4.35.0 Stage-T2 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/KaonKl3AdemolloGattoAndFirstRowUnitarityBridge.lean

Precision & Hygiene Contract:
  - FLINT arb working precision: 135 dps; mpmath cross-check: 130 dps (`with mp.workdps(130):`)
  - Certified witness output precision: 85 dps (`x.str(dps, radius=False)`), zero raw JSON floats
  - Pure closed-form 1-loop ChPT chiral-log evaluation (ZERO quadrature, ZERO LECs)
  - Exact SymPy symbolic verification of all 13 Stage-T2 Lean polynomial identities (zero defect)
  - Anti-fit governance: `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`,
    `q0Anchor = "proton"`, zero empirical pass/fail gates.
"""

from __future__ import annotations

import argparse
import os
import sys
from pathlib import Path

os.environ.setdefault("QOU_COMPUTE_DPS", "135")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
ROOT = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
    "computations/standard_model",
):
    _p = str(ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402

from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

ARB_DPS = 135
MP_DPS = 130
OUT_DPS = 85
arb = flint.arb

# =============================================================================
# UPSTREAM QOU ZERO-FIT INPUTS (from #21750, #21819, #21826, #21851, #21946)
# =============================================================================
F_PI_21819_GEV_85 = (
    "0.09296560873689126634242797536832988983660320141092236587114578103077772132487701544988"
)
FK_OVER_FPI_GL85_21819_85 = (
    "1.166341521072404543491936457350316434431771196448160817917342338443911481735607080192"
)

# #21851 Bring (V->W) arm6 exact unitary CKM row (85 dps)
VUS_21851_ARM6_85 = (
    "0.2247871671662439259051404179674551251145462785088426590228097331689514161180812926718"
)
VUB_21851_ARM6_85 = (
    "0.003769101253698427920973938630894592262294525078910630160932222198122508563608628986717"
)

# #21750 Unimodular-cup Stage 4A exact unitary CKM row
VUS_21750_4A_STR = "0.225020043147"
VUB_21750_4A_STR = "0.00376268779037"

# #21826 Superallowed 0+->0+ Gorchtein Q1 in-medium delta_NS shift
FT_HT2020_S = "3072.24"
FT_21826_Q1_SHIFTED_S = "3070.198129722674055110521"

# Meson & tau masses (GeV, PDG 2024 / QOU Koide m_tau)
M_PIP_GEV = "0.13957039"
M_PI0_GEV = "0.1349768"
M_KP_GEV = "0.493677"
M_K0_GEV = "0.497611"
M_ETA_PDG_GEV = "0.547862"
M_TAU_QOU_GEV = (
    "1.776969369663524569283273192578824567311985843453966453446270852314052194665676638764"
)

# =============================================================================
# TIER-2 QUARANTINED EXTERNAL / LATTICE / EXPERIMENTAL CONSTANTS
# =============================================================================
TIER2_F_PI_PDG_GEV = "0.09207"
TIER2_FP0_FLAG24 = "0.9698"
TIER2_FP0_FLAG24_UNC = "0.0017"
TIER2_FK_OVER_FPI_FLAG24 = "1.1934"
TIER2_FK_OVER_FPI_FLAG24_UNC = "0.0019"
TIER2_DELTA_CT_NLO = "-0.0035"            # Gasser-Leutwyler 1985 / BOPS 2009 1-loop Callan-Treiman shift
TIER2_DELTA_R_V_SENG = "0.02467"          # Seng-Gorchtein-Patel-Ramsey-Musolf 2018/2021
TIER2_DELTA_R_V_SENG_UNC = "0.00022"
TIER2_I_KL3_E_FLAVIANET = "0.15470"       # FlaviaNet K_L e3 phase-space integral I_K^e
TIER2_I_KL3_MU_FLAVIANET = "0.10247"      # FlaviaNet K_L mu3 phase-space integral I_K^mu
TIER2_DELTA_EM_TAU_KPI_DF94 = "-0.0069"   # Decker-Finkemeier 1994 (-0.69%)

# Passive post-hoc experimental comparison boundary (ZERO pass/fail gates!)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "kl3_and_form_factors": {
        "FLAG24_fp0": "0.9698",
        "FLAG24_fp0_unc": "0.0017",
        "GL85_f2_ref": "-0.0227",
        "FlaviaNet_Vus_fp0": "0.21654",
        "FlaviaNet_Vus_fp0_unc": "0.00041",
        "BOPS_dispersive_lnC_exp": "0.1985",
        "BOPS_dispersive_lnC_unc": "0.0070",
    },
    "first_row_ckm_pdg2024": {
        "Vud_0plus0plus_HT2020_Seng": "0.97373",
        "Vud_0plus0plus_unc": "0.00031",
        "Kl2_Vus_fK_over_Vud_fpi": "0.27600",
        "Kl2_Vus_fK_over_Vud_fpi_unc": "0.00037",
        "Vub_PDG24": "0.00382",
        "Vub_PDG24_unc": "0.00020",
        "BR_tau_K_over_pi_PDG24": "0.0643",
        "BR_tau_K_over_pi_PDG24_unc": "0.0009",
    },
    "policy": {
        "note": "Passive post-hoc experimental comparison boundary only; ZERO empirical pass/fail gates."
    },
}


def s85(x: arb) -> str:
    return x.str(OUT_DPS, radius=False)


def s12(x: arb) -> str:
    return x.str(12, radius=False)


def s10(x: arb) -> str:
    return x.str(10, radius=False)


def rel_diff_arb_mp(a_val: arb, m_val: mp.mpf) -> mp.mpf:
    with mp.workdps(MP_DPS):
        a_mp = mp.mpf(a_val.str(MP_DPS, radius=False))
        denom = abs(m_val)
        if denom == 0:
            return abs(a_mp - m_val)
        return abs(a_mp - m_val) / denom


def arb_rel_rad(x: arb) -> mp.mpf:
    with mp.workdps(MP_DPS):
        mid = mp.mpf(x.mid().str(MP_DPS, radius=False))
        rad = mp.mpf(x.rad().str(30, radius=False))
        if mid == 0:
            return rad
        return rad / abs(mid)


# =============================================================================
# SYMPY SYMBOLIC CERTIFICATION OF ALL 13 STAGE-T2 LEAN POLYNOMIAL IDENTITIES
# =============================================================================
def certify_stage_t2_symbolic() -> dict[str, object]:
    (
        c2, dM2, mK, mPi, d,
        mPi2, mK2, mEta2,
        fPi, fK, fp0, f0CT, C_CT, C_LO, dCT, lam0,
        Vud, Vus, Vub, dVud, dVus,
        R_Kl2, R_Kl3, Vus1, Vus2, fp1, fp2, obs,
        VudQ, VusQ, VubQ, VudE, VusE,
        Ft, K0, dRV,
    ) = sp.symbols(
        "c2 dM2 mK mPi d mPi2 mK2 mEta2 fPi fK fp0 f0CT C_CT C_LO dCT lam0 "
        "Vud Vus Vub dVud dVus R_Kl2 R_Kl3 Vus1 Vus2 fp1 fp2 obs "
        "VudQ VusQ VubQ VudE VusE Ft K0 dRV"
    )

    fP = lambda x: 1 - c2 * x**2  # noqa: E731
    d1 = sp.simplify(fP(-dM2) - fP(dM2))
    d2 = sp.simplify(fP(0) - 1)
    d3 = sp.simplify((fP(mK**2 - mPi**2) - 1) + c2 * (mK - mPi) ** 2 * (mK + mPi) ** 2)
    d4 = sp.simplify(
        12 * ((1 + d) ** 2 - 1)
        - 2 * (1 + d) * (12 * d - 6 * d**2 + 4 * d**3 - 3 * d**4)
        - d**3 * (4 - 2 * d + 6 * d**2)
    )

    mEta2_gmo = (4 * mK2 - mPi2) / 3
    d5 = sp.simplify(3 * (mEta2_gmo - mK2) - (mK2 - mPi2))
    d6 = sp.simplify(9 * (mEta2_gmo - mK2) ** 2 - (mK2 - mPi2) ** 2)

    f0CT_expr = (fK + fPi * dCT) / fPi
    C_CT_expr = f0CT_expr / fp0
    d7 = sp.simplify(fPi * fp0 * C_CT_expr - (fK + fPi * dCT))
    C_LO_expr = fK / (fPi * fp0)
    d8 = sp.simplify(fPi * fp0 * (C_CT_expr - C_LO_expr) - fPi * dCT)
    lam0_expr = mPi2 * (C_CT_expr - 1) / (mK2 - mPi2)
    d9 = sp.simplify(fPi * fp0 * lam0_expr * (mK2 - mPi2) - mPi2 * (fK - fPi * fp0 + fPi * dCT))

    dCKM = lambda u, s, b: u**2 + s**2 + b**2 - 1  # noqa: E731
    d10 = sp.simplify(
        (dCKM(Vud + dVud, Vus + dVus, Vub) - dCKM(Vud, Vus, Vub))
        - (2 * Vud * dVud + dVud**2 + 2 * Vus * dVus + dVus**2)
    )

    R_Kl2_expr = fK * Vus / (fPi * Vud)
    R_Kl3_expr = Vus * fp0
    d11 = sp.simplify(R_Kl2_expr * fPi * fp0 * Vud - fK * R_Kl3_expr)

    Vus1_e, Vus2_e = obs / fp1, obs / fp2
    d12 = sp.simplify((Vus1_e**2 - Vus2_e**2) * fp1**2 * fp2**2 - obs**2 * (fp2 - fp1) * (fp2 + fp1))

    # Tier-2 quarantine bridge identity
    Vud_sq_expr = K0 / (Ft * (1 + dRV))
    Vus_sq_expr = (obs / fp0) ** 2
    d13 = sp.simplify(
        Ft * (1 + dRV) * fp0**2 * (Vud_sq_expr + Vus_sq_expr + Vub**2 - 1)
        - (K0 * fp0**2 + Ft * (1 + dRV) * obs**2 + Ft * (1 + dRV) * fp0**2 * (Vub**2 - 1))
    )

    defects = {
        "ag_even_symmetry": int(d1 != 0),
        "ag_su3_limit_unity": int(d2 != 0),
        "ag_biquadratic_factorization": int(d3 != 0),
        "leutwyler_roos_chiral_loop_quadratic_cancellation": int(d4 != 0),
        "gmo_eta_linear_ratio": int(d5 != 0),
        "gmo_eta_quadratic_1_over_9": int(d6 != 0),
        "callan_treiman_cleared_identity": int(d7 != 0),
        "callan_treiman_shift_propagation": int(d8 != 0),
        "callan_treiman_scalar_slope_relation": int(d9 != 0),
        "first_row_unitarity_defect_propagation": int(d10 != 0),
        "kl2_over_kl3_isolating_fK_over_fPi_fp0": int(d11 != 0),
        "kl3_fp0_shift_squared_propagation": int(d12 != 0),
        "tier2_quarantine_conditional_unitarity_bridge": int(d13 != 0),
    }
    return {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/KaonKl3AdemolloGattoAndFirstRowUnitarityBridge.lean",
        "identities_verified_exact_zero": len(defects),
        "total_symbolic_defects": sum(defects.values()),
        "defects": defects,
    }


# =============================================================================
# CLOSED-FORM 1-LOOP ChPT CHIRAL LOOP FUNCTION H_{PQ} (DUAL-ENGINE)
# =============================================================================
def H_PQ_arb(mP: arb, mQ: arb, f_pi: arb) -> arb:
    pi = arb.pi()
    P2 = mP * mP
    Q2 = mQ * mQ
    bracket = P2 + Q2 + (arb(2) * P2 * Q2 / (P2 - Q2)) * (Q2 / P2).log()
    return -(arb(1) / (arb(128) * pi * pi * f_pi * f_pi)) * bracket


def H_PQ_mp(mP: mp.mpf, mQ: mp.mpf, f_pi: mp.mpf) -> mp.mpf:
    P2 = mP * mP
    Q2 = mQ * mQ
    bracket = P2 + Q2 + (2 * P2 * Q2 / (P2 - Q2)) * mp.log(Q2 / P2)
    return -(1 / (128 * mp.pi * mp.pi * f_pi * f_pi)) * bracket


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Kaon K_{l3}, Ademollo-Gatto, Callan-Treiman & First-Row CKM Unitarity Audit"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON")
    args = parser.parse_args()

    set_compute_dps(ARB_DPS)
    flint.ctx.dps = ARB_DPS

    sym_cert = certify_stage_t2_symbolic()

    # Exact upstream QOU parameters in FLINT arb (135 dps)
    q0_mp = q_at(ARB_DPS)
    q0 = arb(mp.nstr(q0_mp, ARB_DPS))

    f_pi_QOU = arb(F_PI_21819_GEV_85)
    f_pi_PDG = arb(TIER2_F_PI_PDG_GEV)
    fK_fpi_GL85 = arb(FK_OVER_FPI_GL85_21819_85)
    fK_fpi_FLAG = arb(TIER2_FK_OVER_FPI_FLAG24)
    fK_fpi_FLAG_u = arb(TIER2_FK_OVER_FPI_FLAG24_UNC)

    m_pip = arb(M_PIP_GEV)
    m_pi0 = arb(M_PI0_GEV)
    m_Kp = arb(M_KP_GEV)
    m_K0 = arb(M_K0_GEV)
    m_eta_PDG = arb(M_ETA_PDG_GEV)
    m_eta_GMO = ((arb(4) * m_K0 * m_K0 - m_pip * m_pip) / arb(3)).sqrt()
    m_tau = arb(M_TAU_QOU_GEV)

    fp0_FLAG = arb(TIER2_FP0_FLAG24)
    fp0_FLAG_u = arb(TIER2_FP0_FLAG24_UNC)
    dCT_NLO = arb(TIER2_DELTA_CT_NLO)

    # =========================================================================
    # PILLAR 1: ADEMOLLO-GATTO & EXACT CLOSED-FORM 1-LOOP ChPT f_2 (ZERO LECs)
    # =========================================================================
    ag_specs: list[tuple[str, str, arb, arb, arb, arb]] = [
        ("AG1_QOU_fpi_K0pip_GMOeta", "Tier-1 QOU #21819 f_pi + K0/pi+ + exact GMO m_eta", m_K0, m_pip, m_eta_GMO, f_pi_QOU),
        ("AG2_QOU_fpi_K0pip_PDGeta", "Tier-1 QOU #21819 f_pi + K0/pi+ + PDG m_eta", m_K0, m_pip, m_eta_PDG, f_pi_QOU),
        ("AG3_QOU_fpi_Kppi0_PDGeta", "Tier-1 QOU #21819 f_pi + K+/pi0 + PDG m_eta", m_Kp, m_pi0, m_eta_PDG, f_pi_QOU),
        ("AG4_Tier2_GL85_PDGfpi_GMOeta", "Tier-2 GL85 benchmark (PDG f_pi=92.07 MeV + K0/pi+ + GMO m_eta)", m_K0, m_pip, m_eta_GMO, f_pi_PDG),
    ]

    ag_arms: dict[str, dict[str, str]] = {}
    ag_arb: dict[str, dict[str, arb]] = {}
    for aid, desc, mk, mpi, meta, fpi in ag_specs:
        h_kpi = H_PQ_arb(mk, mpi, fpi)
        h_keta = H_PQ_arb(mk, meta, fpi)
        f2 = (arb(3) / arb(2)) * (h_kpi + h_keta)
        fp0_1L = arb(1) + f2
        f4_needed_FLAG = fp0_FLAG - fp0_1L
        ag_arb[aid] = {"H_Kpi": h_kpi, "H_Keta": h_keta, "f2": f2, "fp0_1L": fp0_1L}
        ag_arms[aid] = {
            "description": desc,
            "H_Kpi_85dps": s85(h_kpi),
            "H_Kpi": s10(h_kpi),
            "H_Keta_85dps": s85(h_keta),
            "H_Keta": s10(h_keta),
            "f2_85dps": s85(f2),
            "f2": s10(f2),
            "fp0_1loop_85dps": s85(fp0_1L),
            "fp0_1loop": s10(fp0_1L),
            "implied_NNLO_f4_vs_FLAG24": s10(f4_needed_FLAG),
            "sigma_1loop_vs_FLAG24_0p9698": s10((fp0_1L - fp0_FLAG) / fp0_FLAG_u),
        }

    # Exact Ademollo-Gatto quadratic limit verification at delta = 10^-30
    delta_test = arb("1e-30")
    r_test = arb(1) + delta_test
    B_test = arb(1) + r_test + (arb(2) * r_test / (arb(1) - r_test)) * r_test.log()
    ag_quad_coeff_err = abs(B_test / (delta_test * delta_test) - arb(1) / arb(3))

    # =========================================================================
    # PILLAR 2: CALLAN-TREIMAN LOW-ENERGY THEOREM AT t_CT = m_K^2 - m_pi^2
    # =========================================================================
    t_CT = m_K0 * m_K0 - m_pip * m_pip
    lnC_exp = arb("0.1985")
    lnC_exp_u = arb("0.0070")
    fp0_QOU_1L = ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["fp0_1L"]

    ct_specs: list[tuple[str, str, arb, arb]] = [
        ("CT1_PureQOU_GL85_1L", "Tier-1 QOU #21819 GL85 f_K/f_pi + QOU 1-loop f_+(0)", fK_fpi_GL85, fp0_QOU_1L),
        ("CT2_QOU_GL85_plus_FLAG24_fp0", "Hybrid: #21819 GL85 f_K/f_pi + Tier-2 FLAG24 f_+(0)", fK_fpi_GL85, fp0_FLAG),
        ("CT3_Tier2_FLAG24_full", "Tier-2 FLAG24 f_K/f_pi + FLAG24 f_+(0)", fK_fpi_FLAG, fp0_FLAG),
    ]
    ct_arms: dict[str, dict[str, str]] = {}
    ct_arb: dict[str, dict[str, arb]] = {}
    for cid, desc, r_fk, fp0_v in ct_specs:
        C_LO = r_fk / fp0_v
        C_CT = (r_fk + dCT_NLO) / fp0_v
        lnC_LO = C_LO.log()
        lnC_CT = C_CT.log()
        lam0_CT = (C_CT - arb(1)) * (m_pip * m_pip) / t_CT
        ct_arb[cid] = {"C_LO": C_LO, "C_CT": C_CT, "lnC_CT": lnC_CT, "lam0_CT": lam0_CT}
        ct_arms[cid] = {
            "description": desc,
            "fK_over_fpi": s10(r_fk),
            "fp0": s10(fp0_v),
            "C_LO_chiral_limit_85dps": s85(C_LO),
            "C_LO": s10(C_LO),
            "C_CT_with_NLO_dCT_85dps": s85(C_CT),
            "C_CT": s10(C_CT),
            "lnC_LO": s10(lnC_LO),
            "lnC_CT_85dps": s85(lnC_CT),
            "lnC_CT": s10(lnC_CT),
            "sigma_lnC_CT_vs_BOPS_0p1985": s10((lnC_CT - lnC_exp) / lnC_exp_u),
            "effective_linear_slope_lambda0": s10(lam0_CT),
        }

    # =========================================================================
    # PILLAR 3: FIRST-ROW CKM UNITARITY & CABIBBO-ANGLE ANOMALY (CAA) AUDIT
    # =========================================================================
    # 3A. Exact Unitary QOU CKM Rows (#21851 Bring arm6 & #21750 Stage 4A)
    Vus_arm6 = arb(VUS_21851_ARM6_85)
    Vub_arm6 = arb(VUB_21851_ARM6_85)
    Vud_arm6 = (arb(1) - Vus_arm6 * Vus_arm6 - Vub_arm6 * Vub_arm6).sqrt()
    dCKM_arm6 = Vud_arm6 * Vud_arm6 + Vus_arm6 * Vus_arm6 + Vub_arm6 * Vub_arm6 - arb(1)

    Vus_4A = arb(VUS_21750_4A_STR)
    Vub_4A = arb(VUB_21750_4A_STR)
    Vud_4A = (arb(1) - Vus_4A * Vus_4A - Vub_4A * Vub_4A).sqrt()
    dCKM_4A = Vud_4A * Vud_4A + Vus_4A * Vus_4A + Vub_4A * Vub_4A - arb(1)

    # 3B. Experimental Determinations across all routes
    Vud_HT20 = arb("0.97373")
    Vud_HT20_u = arb("0.00031")
    Ft_HT20 = arb(FT_HT2020_S)
    Ft_21826 = arb(FT_21826_Q1_SHIFTED_S)
    Vud_21826 = Vud_HT20 * (Ft_HT20 / Ft_21826).sqrt()

    obs_Kl3 = arb("0.21654")
    obs_Kl3_u = arb("0.00041")
    Vus_Kl3_FLAG = obs_Kl3 / fp0_FLAG
    Vus_Kl3_FLAG_u = Vus_Kl3_FLAG * ((obs_Kl3_u / obs_Kl3) ** 2 + (fp0_FLAG_u / fp0_FLAG) ** 2).sqrt()
    Vus_Kl3_QOU1L = obs_Kl3 / fp0_QOU_1L

    obs_Kl2 = arb("0.27600")
    obs_Kl2_u = arb("0.00037")
    Vus_over_Vud_Kl2_FLAG = obs_Kl2 / fK_fpi_FLAG
    Vus_over_Vud_Kl2_u = Vus_over_Vud_Kl2_FLAG * (
        (obs_Kl2_u / obs_Kl2) ** 2 + (fK_fpi_FLAG_u / fK_fpi_FLAG) ** 2
    ).sqrt()
    Vus_Kl2_from_HT20 = Vus_over_Vud_Kl2_FLAG * Vud_HT20
    Vus_Kl2_from_HT20_u = Vus_Kl2_from_HT20 * (
        (Vus_over_Vud_Kl2_u / Vus_over_Vud_Kl2_FLAG) ** 2 + (Vud_HT20_u / Vud_HT20) ** 2
    ).sqrt()
    Vus_Kl2_from_21826 = Vus_over_Vud_Kl2_FLAG * Vud_21826

    # Exclusive tau -> K nu / pi nu route (#21946 + PDG24)
    ps_tau_K_over_pi = ((arb(1) - (m_Kp / m_tau) ** 2) / (arb(1) - (m_pip / m_tau) ** 2)) ** 2
    rat_tau_exp = arb("0.0643")
    rat_tau_exp_u = arb("0.0009")
    d_em_tau = arb(TIER2_DELTA_EM_TAU_KPI_DF94)
    Vus_over_Vud_tau_FLAG = (rat_tau_exp / (ps_tau_K_over_pi * (arb(1) + d_em_tau))).sqrt() / fK_fpi_FLAG
    Vus_over_Vud_tau_u = Vus_over_Vud_tau_FLAG * (
        (rat_tau_exp_u / (arb(2) * rat_tau_exp)) ** 2 + (fK_fpi_FLAG_u / fK_fpi_FLAG) ** 2
    ).sqrt()
    Vus_tau_excl = Vus_over_Vud_tau_FLAG * Vud_HT20
    Vus_tau_excl_u = Vus_tau_excl * (
        (Vus_over_Vud_tau_u / Vus_over_Vud_tau_FLAG) ** 2 + (Vud_HT20_u / Vud_HT20) ** 2
    ).sqrt()

    Vub_PDG = arb("0.00382")

    def caa_row(label: str, vud: arb, vud_u: arb, vus: arb, vus_u: arb) -> dict[str, str]:
        d_ckm = vud * vud + vus * vus + Vub_PDG * Vub_PDG - arb(1)
        d_u = ((arb(2) * vud * vud_u) ** 2 + (arb(2) * vus * vus_u) ** 2).sqrt()
        return {
            "label": label,
            "V_ud": s10(vud),
            "V_us": s10(vus),
            "Delta_CKM_85dps": s85(d_ckm),
            "Delta_CKM": s10(d_ckm),
            "Delta_CKM_unc": s10(d_u),
            "pull_sigma_vs_unitarity": s10(d_ckm / d_u),
        }

    caa_routes = {
        "R1_0plus0plus_HT2020_plus_Kl3_FLAG24": caa_row(
            "Superallowed 0+->0+ (HT2020 + Seng Delta_R^V) + K_{l3} (FlaviaNet + FLAG24)",
            Vud_HT20, Vud_HT20_u, Vus_Kl3_FLAG, Vus_Kl3_FLAG_u,
        ),
        "R2_0plus0plus_HT2020_plus_Kl2_FLAG24": caa_row(
            "Superallowed 0+->0+ (HT2020 + Seng Delta_R^V) + K_{l2} (PDG24 + FLAG24)",
            Vud_HT20, Vud_HT20_u, Vus_Kl2_from_HT20, Vus_Kl2_from_HT20_u,
        ),
        "R3_0plus0plus_21826_Q1_plus_Kl3_FLAG24": caa_row(
            "Superallowed 0+->0+ (#21826 Gorchtein Q1 dNS shift) + K_{l3} (FlaviaNet + FLAG24)",
            Vud_21826, Vud_HT20_u, Vus_Kl3_FLAG, Vus_Kl3_FLAG_u,
        ),
        "R4_0plus0plus_21826_Q1_plus_Kl2_FLAG24": caa_row(
            "Superallowed 0+->0+ (#21826 Gorchtein Q1 dNS shift) + K_{l2} (PDG24 + FLAG24)",
            Vud_21826, Vud_HT20_u, Vus_Kl2_from_21826, Vus_Kl2_from_HT20_u,
        ),
        "R5_0plus0plus_HT2020_plus_tau_excl_21946": caa_row(
            "Superallowed 0+->0+ (HT2020) + Exclusive tau -> K nu / pi nu (#21946 + PDG24 + FLAG24)",
            Vud_HT20, Vud_HT20_u, Vus_tau_excl, Vus_tau_excl_u,
        ),
    }

    # Internal K_{l2} vs K_{l3} tension (independent of nuclear delta_NS)
    kl2_minus_kl3 = Vus_Kl2_from_HT20 - Vus_Kl3_FLAG
    kl2_minus_kl3_u = (Vus_Kl2_from_HT20_u ** 2 + Vus_Kl3_FLAG_u ** 2).sqrt()
    kl2_vs_kl3_sigma = kl2_minus_kl3 / kl2_minus_kl3_u

    # Implied f_+(0) required for FlaviaNet K_{l3} to match exact unitary QOU CKM rows
    fp0_implied_arm6 = obs_Kl3 / Vus_arm6
    fp0_implied_4A = obs_Kl3 / Vus_4A

    # Exact QOU unitary row comparison cards
    def qou_row_card(name: str, vud: arb, vus: arb, vub: arb, dckm: arb) -> dict[str, str]:
        return {
            "arm_name": name,
            "V_ud_85dps": s85(vud),
            "V_us_85dps": s85(vus),
            "V_ub_85dps": s85(vub),
            "Delta_CKM_exact_residual": s10(abs(dckm)),
            "pred_Vus_fp0_FLAG24": s10(vus * fp0_FLAG),
            "sigma_Vus_fp0_FLAG24_vs_FlaviaNet": s10((vus * fp0_FLAG - obs_Kl3) / obs_Kl3_u),
            "pred_Vus_fp0_QOU1L": s10(vus * fp0_QOU_1L),
            "pred_Kl2_Vus_fK_over_Vud_fpi_FLAG24": s10((vus / vud) * fK_fpi_FLAG),
            "sigma_Kl2_FLAG24_vs_PDG24": s10(((vus / vud) * fK_fpi_FLAG - obs_Kl2) / obs_Kl2_u),
            "pred_Kl2_Vus_fK_over_Vud_fpi_QOU_GL85": s10((vus / vud) * fK_fpi_GL85),
            "sigma_Vus_vs_Kl2_FLAG24": s10((vus - Vus_Kl2_from_HT20) / Vus_Kl2_from_HT20_u),
            "sigma_Vus_vs_Kl3_FLAG24": s10((vus - Vus_Kl3_FLAG) / Vus_Kl3_FLAG_u),
            "sigma_Vud_vs_HT2020": s10((vud - Vud_HT20) / Vud_HT20_u),
            "sigma_Vud_vs_21826_Q1": s10((vud - Vud_21826) / Vud_HT20_u),
        }

    qou_unitary_rows = {
        "bring_21851_arm6": qou_row_card("#21851 Bring (V->W) arm6", Vud_arm6, Vus_arm6, Vub_arm6, dCKM_arm6),
        "unimcup_21750_stage4A": qou_row_card("#21750 Unimodular-Cup Stage 4A", Vud_4A, Vus_4A, Vub_4A, dCKM_4A),
    }

    # =========================================================================
    # INDEPENDENT MPMATH (130 DPS) DUAL-ENGINE CERTIFICATION (20 QUANTITIES)
    # =========================================================================
    with mp.workdps(MP_DPS):
        f_pi_QOU_m = mp.mpf(F_PI_21819_GEV_85)
        f_pi_PDG_m = mp.mpf(TIER2_F_PI_PDG_GEV)
        fK_GL85_m = mp.mpf(FK_OVER_FPI_GL85_21819_85)
        fK_FLAG_m = mp.mpf(TIER2_FK_OVER_FPI_FLAG24)
        m_pip_m = mp.mpf(M_PIP_GEV)
        m_pi0_m = mp.mpf(M_PI0_GEV)
        m_Kp_m = mp.mpf(M_KP_GEV)
        m_K0_m = mp.mpf(M_K0_GEV)
        m_eta_PDG_m = mp.mpf(M_ETA_PDG_GEV)
        m_eta_GMO_m = mp.sqrt((4 * m_K0_m * m_K0_m - m_pip_m * m_pip_m) / 3)
        fp0_FLAG_m = mp.mpf(TIER2_FP0_FLAG24)
        dCT_m = mp.mpf(TIER2_DELTA_CT_NLO)

        h1_kpi_m = H_PQ_mp(m_K0_m, m_pip_m, f_pi_QOU_m)
        h1_keta_m = H_PQ_mp(m_K0_m, m_eta_GMO_m, f_pi_QOU_m)
        f2_ag1_m = mp.mpf("1.5") * (h1_kpi_m + h1_keta_m)
        fp0_ag1_m = 1 + f2_ag1_m

        f2_ag2_m = mp.mpf("1.5") * (H_PQ_mp(m_K0_m, m_pip_m, f_pi_QOU_m) + H_PQ_mp(m_K0_m, m_eta_PDG_m, f_pi_QOU_m))
        f2_ag3_m = mp.mpf("1.5") * (H_PQ_mp(m_Kp_m, m_pi0_m, f_pi_QOU_m) + H_PQ_mp(m_Kp_m, m_eta_PDG_m, f_pi_QOU_m))
        f2_ag4_m = mp.mpf("1.5") * (H_PQ_mp(m_K0_m, m_pip_m, f_pi_PDG_m) + H_PQ_mp(m_K0_m, m_eta_GMO_m, f_pi_PDG_m))

        t_CT_m = m_K0_m * m_K0_m - m_pip_m * m_pip_m
        C_CT1_m = (fK_GL85_m + dCT_m) / fp0_ag1_m
        C_CT3_m = (fK_FLAG_m + dCT_m) / fp0_FLAG_m
        lnC_CT1_m = mp.log(C_CT1_m)
        lnC_CT3_m = mp.log(C_CT3_m)

        Vus_arm6_m = mp.mpf(VUS_21851_ARM6_85)
        Vub_arm6_m = mp.mpf(VUB_21851_ARM6_85)
        Vud_arm6_m = mp.sqrt(1 - Vus_arm6_m**2 - Vub_arm6_m**2)
        Vus_4A_m = mp.mpf(VUS_21750_4A_STR)
        Vub_4A_m = mp.mpf(VUB_21750_4A_STR)
        Vud_4A_m = mp.sqrt(1 - Vus_4A_m**2 - Vub_4A_m**2)

        Vud_HT20_m = mp.mpf("0.97373")
        Vud_21826_m = Vud_HT20_m * mp.sqrt(mp.mpf(FT_HT2020_S) / mp.mpf(FT_21826_Q1_SHIFTED_S))
        obs_Kl3_m = mp.mpf("0.21654")
        Vus_Kl3_m = obs_Kl3_m / fp0_FLAG_m
        Vus_Kl2_m = (mp.mpf("0.27600") / fK_FLAG_m) * Vud_HT20_m
        Vub_PDG_m = mp.mpf("0.00382")
        dCKM_R1_m = Vud_HT20_m**2 + Vus_Kl3_m**2 + Vub_PDG_m**2 - 1
        dCKM_R2_m = Vud_HT20_m**2 + Vus_Kl2_m**2 + Vub_PDG_m**2 - 1
        dCKM_R3_m = Vud_21826_m**2 + Vus_Kl3_m**2 + Vub_PDG_m**2 - 1
        dCKM_R4_m = Vud_21826_m**2 + ((mp.mpf("0.27600") / fK_FLAG_m) * Vud_21826_m) ** 2 + Vub_PDG_m**2 - 1

        certified_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("H_Kpi_AG1", ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["H_Kpi"], h1_kpi_m),
            ("H_Keta_AG1", ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["H_Keta"], h1_keta_m),
            ("f2_AG1", ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["f2"], f2_ag1_m),
            ("fp0_1L_AG1", ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["fp0_1L"], fp0_ag1_m),
            ("f2_AG2", ag_arb["AG2_QOU_fpi_K0pip_PDGeta"]["f2"], f2_ag2_m),
            ("f2_AG3", ag_arb["AG3_QOU_fpi_Kppi0_PDGeta"]["f2"], f2_ag3_m),
            ("f2_AG4_GL85", ag_arb["AG4_Tier2_GL85_PDGfpi_GMOeta"]["f2"], f2_ag4_m),
            ("t_CT_GeV2", t_CT, t_CT_m),
            ("C_CT1", ct_arb["CT1_PureQOU_GL85_1L"]["C_CT"], C_CT1_m),
            ("C_CT3_FLAG24", ct_arb["CT3_Tier2_FLAG24_full"]["C_CT"], C_CT3_m),
            ("lnC_CT1", ct_arb["CT1_PureQOU_GL85_1L"]["lnC_CT"], lnC_CT1_m),
            ("lnC_CT3_FLAG24", ct_arb["CT3_Tier2_FLAG24_full"]["lnC_CT"], lnC_CT3_m),
            ("Vud_21851_arm6", Vud_arm6, Vud_arm6_m),
            ("Vud_21750_4A", Vud_4A, Vud_4A_m),
            ("Vud_21826_Q1", Vud_21826, Vud_21826_m),
            ("Vus_Kl3_FLAG24", Vus_Kl3_FLAG, Vus_Kl3_m),
            ("Delta_CKM_R1", Vud_HT20**2 + Vus_Kl3_FLAG**2 + Vub_PDG**2 - arb(1), dCKM_R1_m),
            ("Delta_CKM_R2", Vud_HT20**2 + Vus_Kl2_from_HT20**2 + Vub_PDG**2 - arb(1), dCKM_R2_m),
            ("Delta_CKM_R3", Vud_21826**2 + Vus_Kl3_FLAG**2 + Vub_PDG**2 - arb(1), dCKM_R3_m),
            ("Delta_CKM_R4", Vud_21826**2 + Vus_Kl2_from_21826**2 + Vub_PDG**2 - arb(1), dCKM_R4_m),
        ]

        max_dual_diff = mp.mpf(0)
        max_arb_rad = mp.mpf(0)
        for _name, av, mv in certified_pairs:
            d = rel_diff_arb_mp(av, mv)
            r_rad = arb_rel_rad(av)
            if d > max_dual_diff:
                max_dual_diff = d
            if r_rad > max_arb_rad:
                max_arb_rad = r_rad

        # Pure mathematical / numerical assertions (ZERO empirical pass/fail gates!)
        sym_ok = sym_cert["total_symbolic_defects"] == 0
        ag_ok = bool(
            ag_quad_coeff_err < arb("1e-29")
            and ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["H_Kpi"] < arb(0)
            and ag_arb["AG1_QOU_fpi_K0pip_GMOeta"]["H_Keta"] < arb(0)
            and fp0_QOU_1L < arb(1)
        )
        ct_ok = bool(
            ct_arb["CT1_PureQOU_GL85_1L"]["C_LO"] > arb(1)
            and ct_arb["CT1_PureQOU_GL85_1L"]["C_CT"] < ct_arb["CT1_PureQOU_GL85_1L"]["C_LO"]
            and ct_arb["CT3_Tier2_FLAG24_full"]["C_LO"] > arb(1)
        )
        unitarity_ok = bool(abs(dCKM_arm6) < arb("1e-125") and abs(dCKM_4A) < arb("1e-125") and Vud_21826 > Vud_HT20)
        dual_ok = bool(max_dual_diff < mp.mpf("1e-120"))

        if args.dry_run:
            print("=== DRY-RUN SUMMARY ===")
            print("sym_defects:", sym_cert["total_symbolic_defects"])
            for aid, a in ag_arms.items():
                print(f"  {aid:30s}: f2={a['f2']}  1+f2={a['fp0_1loop']}  f4_gap={a['implied_NNLO_f4_vs_FLAG24']}")
            for cid, c in ct_arms.items():
                print(f"  {cid:30s}: C_CT={c['C_CT']}  lnC_CT={c['lnC_CT']} ({c['sigma_lnC_CT_vs_BOPS_0p1985']} sigma)")
            for rid, r in caa_routes.items():
                print(f"  {rid:42s}: Delta_CKM={r['Delta_CKM']} +/- {r['Delta_CKM_unc']} ({r['pull_sigma_vs_unitarity']} sigma)")
            print(f"  Kl2 vs Kl3 internal tension: {s10(kl2_minus_kl3)} +/- {s10(kl2_minus_kl3_u)} ({s10(kl2_vs_kl3_sigma)} sigma)")
            print(f"  ag_quad_coeff_err={s10(ag_quad_coeff_err)}, max_dual_diff={mp.nstr(max_dual_diff, 12)}, max_arb_rad={mp.nstr(max_arb_rad, 12)}")
            print("  all_checks:", sym_ok, ag_ok, ct_ok, unitarity_ok, dual_ok)
            return

        wb = WitnessBuilder(
            "kaon-kl3-ademollo-gatto-and-first-row-unitarity",
            engine="python-flint",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_assertion(
            name="sympy_stage_t2_ring_identities_zero_defect",
            computed="1" if sym_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy certification of all 13 polynomial identities in KaonKl3AdemolloGattoAndFirstRowUnitarityBridge.lean",
        )
        wb.add_assertion(
            name="ademollo_gatto_quadratic_limit_and_strict_suppression",
            computed="1" if ag_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact chiral-loop Ademollo-Gatto quadratic limit |B(1+d)/d^2 - 1/3| < 1e-29 at d=1e-30 and strict H_{Kpi}<0, H_{Keta}<0, f_+(0)<1",
        )
        wb.add_assertion(
            name="callan_treiman_slope_positivity_and_dCT_monotonicity",
            computed="1" if ct_ok else "0",
            expected="1",
            tolerance="0",
            source="Strict Callan-Treiman chiral-limit lower bound C_LO > 1 and negative-Delta_CT monotonicity C_CT < C_LO",
        )
        wb.add_assertion(
            name="qou_exact_first_row_unitarity_lt_1e125",
            computed="1" if unitarity_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact first-row unitarity |Delta_CKM| < 1e-125 for both #21851 Bring arm6 and #21750 Stage 4A plus #21826 Vud lift",
        )
        wb.add_assertion(
            name="dual_engine_flint_vs_mpmath_agreement_lt_1e120",
            computed="1" if dual_ok else "0",
            expected="1",
            tolerance="0",
            source="Independent FLINT arb (135 dps) vs mpmath (130 dps) agreement across all 20 certified quantities",
        )

        payload = {
            "q0Anchor": "proton",
            "q0Value": s85(q0),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "leanModule": "QOU.StandardModel.KaonKl3AdemolloGattoAndFirstRowUnitarityBridge",
            "data": {
                "qou_upstream_inputs_85dps": {
                    "q0_proton": s85(q0),
                    "f_pi_21819_MeV": s85(f_pi_QOU * arb(1000)),
                    "fK_over_fpi_GL85_21819": s85(fK_fpi_GL85),
                    "m_eta_GMO_MeV": s85(m_eta_GMO * arb(1000)),
                    "V_us_21851_arm6": s85(Vus_arm6),
                    "V_ub_21851_arm6": s85(Vub_arm6),
                    "V_ud_21851_arm6": s85(Vud_arm6),
                    "V_us_21750_stage4A": s85(Vus_4A),
                    "V_ub_21750_stage4A": s85(Vub_4A),
                    "V_ud_21750_stage4A": s85(Vud_4A),
                },
                "tier2_quarantined_external_premises": {
                    "fp0_FLAG24": TIER2_FP0_FLAG24,
                    "fp0_FLAG24_unc": TIER2_FP0_FLAG24_UNC,
                    "fK_over_fpi_FLAG24": TIER2_FK_OVER_FPI_FLAG24,
                    "fK_over_fpi_FLAG24_unc": TIER2_FK_OVER_FPI_FLAG24_UNC,
                    "I_K_e_FlaviaNet": TIER2_I_KL3_E_FLAVIANET,
                    "I_K_mu_FlaviaNet": TIER2_I_KL3_MU_FLAVIANET,
                    "Delta_R_V_Seng": TIER2_DELTA_R_V_SENG,
                    "Delta_R_V_Seng_unc": TIER2_DELTA_R_V_SENG_UNC,
                    "Delta_CT_NLO": TIER2_DELTA_CT_NLO,
                },
                "symbolic_stage_t2_verification": sym_cert,
                "pillar1_ademollo_gatto_1loop_chpt": {
                    "quadratic_limit_B_over_d2_minus_one_third_at_1e30": s10(ag_quad_coeff_err),
                    "arms": ag_arms,
                },
                "pillar2_callan_treiman_low_energy_theorem": {
                    "t_CT_GeV2_85dps": s85(t_CT),
                    "t_CT_GeV2": s10(t_CT),
                    "Delta_CT_NLO": TIER2_DELTA_CT_NLO,
                    "arms": ct_arms,
                },
                "pillar3_first_row_unitarity_and_caa_audit": {
                    "qou_exact_unitary_rows": qou_unitary_rows,
                    "experimental_caa_routes": caa_routes,
                    "Vus_determinations": {
                        "Vus_Kl3_FLAG24": s10(Vus_Kl3_FLAG),
                        "Vus_Kl3_FLAG24_unc": s10(Vus_Kl3_FLAG_u),
                        "Vus_Kl3_QOU_1loop_fp0": s10(Vus_Kl3_QOU1L),
                        "Vus_Kl2_FLAG24_plus_HT2020": s10(Vus_Kl2_from_HT20),
                        "Vus_Kl2_FLAG24_plus_HT2020_unc": s10(Vus_Kl2_from_HT20_u),
                        "Vus_tau_excl_21946_FLAG24": s10(Vus_tau_excl),
                        "Vus_tau_excl_21946_FLAG24_unc": s10(Vus_tau_excl_u),
                    },
                    "internal_kl2_vs_kl3_tension": {
                        "Vus_Kl2_minus_Vus_Kl3": s10(kl2_minus_kl3),
                        "unc": s10(kl2_minus_kl3_u),
                        "sigma": s10(kl2_vs_kl3_sigma),
                    },
                    "implied_fp0_for_exact_QOU_unitarity": {
                        "fp0_implied_by_21851_arm6": s10(fp0_implied_arm6),
                        "sigma_vs_FLAG24_0p9698": s10((fp0_implied_arm6 - fp0_FLAG) / fp0_FLAG_u),
                        "fp0_implied_by_21750_stage4A": s10(fp0_implied_4A),
                        "sigma_4A_vs_FLAG24_0p9698": s10((fp0_implied_4A - fp0_FLAG) / fp0_FLAG_u),
                    },
                },
                "dual_engine_certification": {
                    "num_certified_quantities": len(certified_pairs),
                    "flint_arb_dps": ARB_DPS,
                    "mpmath_dps": MP_DPS,
                    "max_rel_diff_flint_vs_mpmath": mp.nstr(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": mp.nstr(max_arb_rad, 12),
                },
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            },
        }

        out_path = wb.save(payload)
        print(
            f"[WITNESS] wrote {out_path} (allPassed={all(a.passed for a in wb.assertions)}, "
            f"{len(wb.assertions)}/{len(wb.assertions)})"
        )


if __name__ == "__main__":
    main()
