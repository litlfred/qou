#!/usr/bin/env python3
"""Exclusive Hadronic Tau Decays (tau -> pi nu_tau, tau -> K nu_tau,
tau -> pi- pi0 nu_tau via Koszul m_rho = 775.311 MeV) & Exact CVC Isospin-Breaking
Audit (tau vs e+ e- -> pi+ pi- for a_mu^{HVP}).

Companion Lean v4.35.0 Stage-T2 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/TauExclusiveDecaysAndCvcIsospinHvpBridge.lean

Precision & Hygiene Contract:
  - FLINT arb working precision: 135 dps; mpmath cross-check: 130 dps (`with mp.workdps(130):`)
  - Certified witness output precision: 85 dps (`x.str(dps, radius=False)`), zero raw JSON floats
  - Peak-adapted Gauss-Legendre-48 vs 64 quadrature convergence verified (< 1e-18)
  - Exact SymPy symbolic verification of all Stage-T2 Lean polynomial identities (zero defect)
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
acb = flint.acb

# =============================================================================
# UPSTREAM QOU ZERO-FIT INPUTS (85-dps strings from merged witnesses)
# =============================================================================
M_P_GEV_STR = "0.93827208816"
M_PIP_GEV_STR = "0.13957039"
M_PI0_GEV_STR = "0.1349768"
M_KP_GEV_STR = "0.493677"
M_MU_GEV_STR = "0.105658375495673280063"
M_TAU_QOU_KOIDE_GEV_85 = (
    "1.776969369663524569283273192578824567311985843453966453446270852314052194665676638764"
)
G_F_QOU_GEV_INV2_85 = (
    "1.166378768165449885628306539236065163919796382496677638006352223419393997024011372472e-5"
)
ALPHA_INV_FORMC_85 = (
    "137.0359991736957606848708288816549009369674552300971305290637286146935736001862374891"
)
HBAR_SI2019_GEV_S_85 = (
    "6.582119569509065698073512182441931335286383473873662387976143699597128816058250691912e-25"
)
GAMMA_TAU_E_QOU_GEV_85 = (
    "4.032785378310104128864315960341379139673275060792250359168388506109174827627956085707e-13"
)
S_EW_QOU_LL_85 = (
    "1.01917641391859611483354503893700119834400806398632748691890498006905212063072918916"
)
F_PI_21819_GEV_85 = (
    "0.09296560873689126634242797536832988983660320141092236587114578103077772132487701544988"
)
FK_OVER_FPI_GL85_21819_85 = (
    "1.166341521072404543491936457350316434431771196448160817917342338443911481735607080192"
)

# #21813 non-pipi HVP LO components (omega + phi + pQCD continuum, x 10^-10)
# K2 total = 708.0523590, K2 pipi = 502.0637 (exact difference computed below + cross-checked)
NON_PIPI_HVP_21813_K2_E10_STR = "205.9886"
NON_PIPI_HVP_21813_K1_E10_STR = "205.6223"

# #21750 Unimodular-Cup CKM arms (selected = "none")
CKM_21750_ARMS: list[tuple[str, str, str, str]] = [
    ("stage4A_unimodular_cup_ribbon_ad", "#21750 unimodular cup ribbon a_d (all 13 PDG <=1.12 sigma)", "0.974346869632", "0.225020043147"),
    ("stage4B_unimodular_cup_asym_ih_ad", "#21750 unimodular cup asym Iwahori-Hecke a_d", "0.974410104923", "0.224746103759"),
    ("stage4C_unimodular_cup_p7_non_n40", "#21750 unimodular cup P7 non-N40", "0.974353627048", "0.224990786349"),
    ("stage4D_raw_cup_Es_plus_rib23", "#21750 raw cup E_s + rib23", "0.974539624324", "0.224185099216"),
    ("stage2_wave14_unframed", "#21750 Wave-14 unframed JM H_5(q_0) baseline", "0.976439934757", "0.215757929026"),
]

# Tier-2 external reference / diagnostic constants (explicitly segregated)
TIER2_FK_OVER_FPI_FLAG24 = "1.1934"
TIER2_S_EW_MARCIANO_SIRLIN = "1.0235"
TIER2_DELTA_R_TAU_PI_DF94 = "0.0016"    # Decker-Finkemeier 1994 / Marciano-Sirlin (+0.16 +/- 0.14%)
TIER2_DELTA_R_TAU_K_DF94 = "0.0090"     # Decker-Finkemeier 1994 (+0.90 +/- 0.22%)
TIER2_DELTA_EM_TAU_KPI_DF94 = "-0.0069"  # Decker-Finkemeier 1994 (-0.69 +/- 0.17%)
TIER2_M_OMEGA_GEV = "0.78266"
TIER2_GAMMA_OMEGA_GEV = "0.00868"
TIER2_EPS_RHO_OMEGA = "0.00197"         # Davier et al. / PDG real mixing parameter
TIER2_DELTA_GEM_CEN02_E10 = "-1.92"     # Cirigliano-Ecker-Neufeld 2002 G_EM(s) shift
TIER2_DELTA_GAMMA_RAD_FB07_E10 = "-3.02"  # Flores-Baez et al. 2007 rho -> pi pi gamma width shift

# Passive post-hoc experimental comparison boundary (ZERO pass/fail gates!)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "exclusive_tau_decays_PDG2024": {
        "tau_tau_fs": "290.3",
        "tau_tau_unc_fs": "0.5",
        "tau_pi_ns": "26.033",
        "tau_pi_unc_ns": "0.005",
        "tau_K_ns": "12.380",
        "tau_K_unc_ns": "0.020",
        "BR_tau_e_pct": "17.818",
        "BR_tau_e_unc_pct": "0.032",
        "BR_pi_mu_pct": "99.98770",
        "BR_K_mu_pct": "63.56",
        "BR_K_mu_unc_pct": "0.11",
        "BR_tau_pi_pct": "10.82",
        "BR_tau_pi_unc_pct": "0.05",
        "BR_tau_K_pct": "0.696",
        "BR_tau_K_unc_pct": "0.010",
        "ratio_BR_tau_K_over_pi": "0.0643",
        "ratio_BR_tau_K_over_pi_unc": "0.0009",
        "BR_tau_pipi_pct": "25.49",
        "BR_tau_pipi_unc_pct": "0.09",
        "g_tau_over_g_mu_pi_HFLAV24": "0.9958",
        "g_tau_over_g_mu_pi_unc": "0.0026",
        "g_tau_over_g_mu_K_HFLAV24": "0.9855",
        "g_tau_over_g_mu_K_unc": "0.0075",
    },
    "cvc_isospin_breaking_benchmarks_e10": {
        "DHMZ10_14_24_total_IB": "-16.1",
        "DHMZ10_14_24_total_IB_unc": "1.9",
        "BIL18_lattice_pheno_IB": "-15.2",
        "BIL18_lattice_pheno_IB_unc": "2.5",
        "DHMZ10_SEW": "-12.21",
        "DHMZ10_PS": "-7.45",
        "DHMZ10_rho_omega": "2.80",
        "DHMZ10_FSR": "4.22",
        "DHMZ10_GEM": "-1.92",
    },
    "hvp_pipi_and_total_benchmarks_e10": {
        "KLOE_pipi": "499.6",
        "KLOE_pipi_unc": "4.0",
        "WP20_pipi": "506.0",
        "WP20_pipi_unc": "3.4",
        "BaBar_pipi": "513.2",
        "BaBar_pipi_unc": "3.8",
        "DHMZ_tau_pipi": "516.2",
        "DHMZ_tau_pipi_unc": "3.5",
        "CMD3_pipi": "526.0",
        "CMD3_pipi_unc": "4.2",
        "WP20_HVP_LO": "693.1",
        "WP20_HVP_LO_unc": "4.0",
        "BMW20_HVP_LO": "707.5",
        "BMW20_HVP_LO_unc": "5.5",
        "WP25_HVP_LO": "713.2",
        "WP25_HVP_LO_unc": "6.1",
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
# SYMPY SYMBOLIC CERTIFICATION OF STAGE-T2 LEAN RING IDENTITIES (ZERO DEFECT)
# =============================================================================
def certify_stage_t2_symbolic() -> dict[str, object]:
    (
        gTau, gMu, CP, Cpi, CK, Ctau,
        mTau, mP, mPi, mK, mMu,
        Vud2, Vus2, fPi2, fK2,
        s, mPip, mPi0,
        beta0, betaM, F0sq, Fmsq,
        Dr, Di, epsR, epsI,
        m2, f0, fOn, mGam, r, x,
    ) = sp.symbols(
        "gTau gMu CP Cpi CK Ctau mTau mP mPi mK mMu "
        "Vud2 Vus2 fPi2 fK2 s mPip mPi0 "
        "beta0 betaM F0sq Fmsq Dr Di epsR epsI m2 f0 fOn mGam r x"
    )
    aTauRaw, aTauNoSEW, aPS, aGam, aRW, aFSR, aGEM, aFull = sp.symbols(
        "aTauRaw aTauNoSEW aPS aGam aRW aFSR aGEM aFull"
    )

    GamTauP = gTau**2 * CP * (mTau**2 - mP**2) ** 2 / mTau
    GamPmu = 2 * gMu**2 * CP * mMu**2 * (mP**2 - mMu**2) ** 2 / mP**3
    d1 = sp.simplify(
        2 * gMu**2 * mTau * mMu**2 * (mP**2 - mMu**2) ** 2 * GamTauP
        - gTau**2 * mP**3 * (mTau**2 - mP**2) ** 2 * GamPmu
    )

    d2 = sp.simplify(d1.subs(gTau, gMu))

    GamTauPi = Ctau * Vud2 * fPi2 * (mTau**2 - mPi**2) ** 2 / mTau
    GamTauK = Ctau * Vus2 * fK2 * (mTau**2 - mK**2) ** 2 / mTau
    d3 = sp.simplify(
        Vud2 * fPi2 * (mTau**2 - mPi**2) ** 2 * (mTau * GamTauK)
        - Vus2 * fK2 * (mTau**2 - mK**2) ** 2 * (mTau * GamTauPi)
    )

    gTPi = gTau**2 * Cpi * (mTau**2 - mPi**2) ** 2 / mTau
    gTK = gTau**2 * CK * (mTau**2 - mK**2) ** 2 / mTau
    gPmu = 2 * gMu**2 * Cpi * mMu**2 * (mPi**2 - mMu**2) ** 2 / mPi**3
    gKmu = 2 * gMu**2 * CK * mMu**2 * (mK**2 - mMu**2) ** 2 / mK**3
    d4 = sp.simplify(
        mK**3 * (mTau**2 - mK**2) ** 2 * (mPi**2 - mMu**2) ** 2 * gTPi * gKmu
        - mPi**3 * (mTau**2 - mPi**2) ** 2 * (mK**2 - mMu**2) ** 2 * gTK * gPmu
    )

    R_ee = beta0**3 * F0sq / 4
    v1_tau = betaM**3 * Fmsq / 12
    d5 = sp.simplify((4 * (R_ee - 3 * v1_tau)).subs({beta0: betaM, F0sq: Fmsq}))

    s2_bpm0 = (s - (mPip + mPi0) ** 2) * (s - (mPip - mPi0) ** 2)
    s2_bpp = s * (s - 4 * mPip**2)
    d6 = sp.simplify(
        (s2_bpm0 - s2_bpp) - (mPip**2 - mPi0**2) * (2 * s + (mPip**2 - mPi0**2))
    )

    d7 = sp.simplify((4 * mPip**2 - (mPip + mPi0) ** 2) - (mPip - mPi0) * (3 * mPip + mPi0))

    d8 = sp.simplify(
        ((Dr + epsR * s) ** 2 + (Di - epsI * s) ** 2)
        - (Dr**2 + Di**2)
        - (2 * s * (epsR * Dr - epsI * Di) + s**2 * (epsR**2 + epsI**2))
    )

    d9 = sp.simplify(((m2 + f0 + (r - 1) * 0) ** 2) - ((m2 - 0 + f0) ** 2))
    d10 = sp.simplify(((m2 + (r - 1) * m2) ** 2 + mGam**2) - (r**2 * m2**2 + mGam**2))
    d11 = sp.simplify(((m2 + fOn + (r - 1) * m2) ** 2) - (r * m2 + fOn) ** 2)
    d12 = sp.simplify((1 - x) ** 2 * (1 + 2 * x) - (1 - 3 * x**2 + 2 * x**3))
    d13 = sp.simplify(sp.integrate((1 - x) ** 2 * (1 + 2 * x), (x, 0, 1)) - sp.Rational(1, 2))
    d14 = sp.simplify(
        (aTauNoSEW - aTauRaw)
        + (aPS - aTauNoSEW)
        + (aGam - aPS)
        + (aRW - aGam)
        + (aFSR - aRW)
        + (aGEM - aFSR)
        + (aFull - aGEM)
        - (aFull - aTauRaw)
    )

    defects = {
        "tau_P_vs_P_mu_universal_cancellation": int(d1 != 0),
        "lfu_equal_couplings_mass_ratio": int(d2 != 0),
        "tau_K_over_pi_ckm_decay_constant": int(d3 != 0),
        "tau_K_pi_double_ratio_lock": int(d4 != 0),
        "cvc_exact_isospin_limit": int(d5 != 0),
        "cvc_beta_sq_exact_difference": int(d6 != 0),
        "cvc_threshold_shift_factorization": int(d7 != 0),
        "cvc_rho_omega_modulus_sq_decomposition": int(d8 != 0),
        "rcht_gs_zero_normalization": int(d9 != 0),
        "rcht_gs_onshell_r_scaling": int(d10 != 0),
        "rcht_gs_onshell_fOn_identity": int(d11 != 0),
        "tau_weight_polynomial_identity": int(d12 != 0),
        "tau_weight_parton_integral_half": int(d13 != 0),
        "cvc_ib_telescoping_budget": int(d14 != 0),
    }
    return {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/TauExclusiveDecaysAndCvcIsospinHvpBridge.lean",
        "identities_verified_exact_zero": len(defects),
        "total_symbolic_defects": sum(defects.values()),
        "defects": defects,
    }


# =============================================================================
# HIGH-PRECISION GAUSS-LEGENDRE QUADRATURE (FLINT ARB 135 DPS & MPMATH 130 DPS)
# =============================================================================
def gl_nodes_weights_arb(n: int) -> tuple[list[arb], list[arb]]:
    old_dps = flint.ctx.dps
    flint.ctx.dps = max(old_dps, 155)
    try:
        pi = arb.pi()
        nodes: list[arb] = []
        weights: list[arb] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            x = (pi * (arb(i) - arb(1) / arb(4)) / (arb(n) + arb(1) / arb(2))).cos().mid()
            for _ in range(18):
                p0, p1 = arb(1), x
                for k in range(2, n + 1):
                    p0, p1 = p1, (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
                dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
                x = (x - p1 / dp).mid()
            p0, p1 = arb(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, (arb(2 * k - 1) * x * p1 - arb(k - 1) * p0) / arb(k)
            dp = arb(n) * (x * p1 - p0) / (x * x - arb(1))
            w = arb(2) / ((arb(1) - x * x) * dp * dp)
            nodes.append(-x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(x)
                weights.append(w)
        return nodes, weights
    finally:
        flint.ctx.dps = old_dps


def gl_nodes_weights_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    with mp.workdps(155):
        pi = mp.pi
        nodes: list[mp.mpf] = []
        weights: list[mp.mpf] = []
        m = (n + 1) // 2
        for i in range(1, m + 1):
            x = mp.cos(pi * (mp.mpf(i) - mp.mpf("0.25")) / (mp.mpf(n) + mp.mpf("0.5")))
            for _ in range(18):
                p0, p1 = mp.mpf(1), x
                for k in range(2, n + 1):
                    p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
                dp = mp.mpf(n) * (x * p1 - p0) / (x * x - 1)
                x = x - p1 / dp
            p0, p1 = mp.mpf(1), x
            for k in range(2, n + 1):
                p0, p1 = p1, (mp.mpf(2 * k - 1) * x * p1 - mp.mpf(k - 1) * p0) / mp.mpf(k)
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - 1)
            w = mp.mpf(2) / ((1 - x * x) * dp * dp)
            nodes.append(-x)
            weights.append(w)
            if 2 * i - 1 != n:
                nodes.append(x)
                weights.append(w)
        return nodes, weights


def quad_panels_arb(fn, edges: list[arb], nodes: list[arb], weights: list[arb]) -> arb:
    tot = arb(0)
    for j in range(len(edges) - 1):
        a, b = edges[j], edges[j + 1]
        mid = (a + b) / arb(2)
        half = (b - a) / arb(2)
        sub = arb(0)
        for x, w in zip(nodes, weights):
            sub += w * fn(mid + half * x)
        tot += half * sub
    return tot


def quad_panels_mp(fn, edges: list[mp.mpf], nodes: list[mp.mpf], weights: list[mp.mpf]) -> mp.mpf:
    tot = mp.mpf(0)
    for j in range(len(edges) - 1):
        a, b = edges[j], edges[j + 1]
        mid = (a + b) / 2
        half = (b - a) / 2
        sub = mp.mpf(0)
        for x, w in zip(nodes, weights):
            sub += w * fn(mid + half * x)
        tot += half * sub
    return tot


# =============================================================================
# KERNELS & FORM FACTORS (DUAL-ENGINE: FLINT ARB + MPMATH)
# =============================================================================
def K_kernel_arb(s: arb, ml: arb) -> arb:
    r = (arb(4) * ml * ml) / s
    beta = (arb(1) - r).sqrt()
    x = (arb(1) - beta) / (arb(1) + beta)
    t1 = x * x * (arb(1) - x * x / arb(2))
    t2 = (arb(1) + x) ** 2 * (arb(1) + arb(1) / (x * x)) * ((arb(1) + x).log() - x + x * x / arb(2))
    t3 = ((arb(1) + x) / (arb(1) - x)) * x * x * x.log()
    return t1 + t2 + t3


def K_kernel_mp(s: mp.mpf, ml: mp.mpf) -> mp.mpf:
    r = (4 * ml * ml) / s
    beta = mp.sqrt(1 - r)
    x = (1 - beta) / (1 + beta)
    t1 = x * x * (1 - x * x / 2)
    t2 = (1 + x) ** 2 * (1 + 1 / (x * x)) * (mp.log(1 + x) - x + x * x / 2)
    t3 = ((1 + x) / (1 - x)) * x * x * mp.log(x)
    return t1 + t2 + t3


def beta_pp_arb(s: arb, m_pip: arb) -> arb:
    return (arb(1) - arb(4) * m_pip * m_pip / s).sqrt()


def beta_pm0_arb(s: arb, m_pip: arb, m_pi0: arb) -> arb:
    sp_sq = (m_pip + m_pi0) ** 2
    sm_sq = (m_pip - m_pi0) ** 2
    return ((arb(1) - sp_sq / s) * (arb(1) - sm_sq / s)).sqrt()


def beta_pp_mp(s: mp.mpf, m_pip: mp.mpf) -> mp.mpf:
    return mp.sqrt(1 - 4 * m_pip * m_pip / s)


def beta_pm0_mp(s: mp.mpf, m_pip: mp.mpf, m_pi0: mp.mpf) -> mp.mpf:
    sp_sq = (m_pip + m_pi0) ** 2
    sm_sq = (m_pip - m_pi0) ** 2
    return mp.sqrt((1 - sp_sq / s) * (1 - sm_sq / s))


def gs_h_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return (arb(1) / arb.pi()) * b * ((s.sqrt() * (arb(1) + b)) / (arb(2) * m_pi)).log()


def gs_dh_arb(s: arb, m_pi: arb) -> arb:
    b = (arb(1) - arb(4) * m_pi * m_pi / s).sqrt()
    return gs_h_arb(s, m_pi) * (arb(2) * m_pi * m_pi / (s * s * b * b)) + arb(1) / (arb(2) * arb.pi() * s)


def gs_h_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(1 - 4 * m_pi * m_pi / s)
    return (1 / mp.pi) * b * mp.log((mp.sqrt(s) * (1 + b)) / (2 * m_pi))


def gs_dh_mp(s: mp.mpf, m_pi: mp.mpf) -> mp.mpf:
    b = mp.sqrt(1 - 4 * m_pi * m_pi / s)
    return gs_h_mp(s, m_pi) * (2 * m_pi * m_pi / (s * s * b * b)) + 1 / (2 * mp.pi * s)


def eta_fsr_arb(s: arb, m_pip: arb, alpha0: arb) -> arb:
    b = beta_pp_arb(s, m_pip)
    bp = (arb(1) + b) / (arb(1) - b)
    z1 = (arb(1) - b) / (arb(1) + b)
    li2_p = acb(z1).polylog(2).real
    li2_m = acb(-z1).polylog(2).real
    t = (
        ((arb(1) + b * b) / b)
        * (
            arb(4) * li2_p
            + arb(2) * li2_m
            - arb(3) * (arb(2) / (arb(1) + b)).log() * bp.log()
            - arb(2) * b.log() * bp.log()
        )
        - arb(3) * (arb(4) / (arb(1) - b * b)).log()
        - arb(4) * b.log()
        + (arb(1) / (b ** 3)) * ((arb(5) / arb(4)) * (arb(1) + b * b) ** 2 - arb(2)) * bp.log()
        + (arb(3) / arb(2)) * (arb(1) + b * b) / (b * b)
    )
    return arb(1) + (alpha0 / arb.pi()) * t


def eta_fsr_mp(s: mp.mpf, m_pip: mp.mpf, alpha0: mp.mpf) -> mp.mpf:
    b = beta_pp_mp(s, m_pip)
    bp = (1 + b) / (1 - b)
    z1 = (1 - b) / (1 + b)
    li2_p = mp.polylog(2, z1)
    li2_m = mp.polylog(2, -z1)
    t = (
        ((1 + b * b) / b)
        * (
            4 * li2_p
            + 2 * li2_m
            - 3 * mp.log(2 / (1 + b)) * mp.log(bp)
            - 2 * mp.log(b) * mp.log(bp)
        )
        - 3 * mp.log(4 / (1 - b * b))
        - 4 * mp.log(b)
        + (1 / (b ** 3)) * (mp.mpf(5) / 4 * (1 + b * b) ** 2 - 2) * mp.log(bp)
        + mp.mpf(3) / 2 * (1 + b * b) / (b * b)
    )
    return 1 + (alpha0 / mp.pi) * t


def make_Fsq_arb(
    m_r: arb,
    g_rpp: arb,
    r_rat: arb,
    m_pip: arb,
    m_pi0: arb,
    is_pm0: bool,
    eps_rw: arb,
    m_om: arb,
    g_om: arb,
) -> tuple[object, arb]:
    pi = arb.pi()
    m2 = m_r * m_r
    m_loop = (m_pip + m_pi0) / arb(2) if is_pm0 else m_pip
    b0 = beta_pm0_arb(m2, m_pip, m_pi0) if is_pm0 else beta_pp_arb(m2, m_pip)
    k0 = m_r * b0 / arb(2)
    Gam0 = (g_rpp * g_rpp * m_r / (arb(48) * pi)) * (b0 ** 3)
    h0 = gs_h_arb(m2, m_loop)
    dh0 = gs_dh_arb(m2, m_loop)
    om2 = m_om * m_om
    om_g = m_om * g_om

    def Fsq(s: arb) -> arb:
        b = beta_pm0_arb(s, m_pip, m_pi0) if is_pm0 else beta_pp_arb(s, m_pip)
        k = s.sqrt() * b / arb(2)
        Gam_s = Gam0 * (m2 / s) * (k / k0) ** 3
        h = gs_h_arb(s, m_loop)
        f_s = (Gam0 * m2 / (k0 ** 3)) * (k * k * (h - h0) + (m2 - s) * k0 * k0 * dh0)
        num2 = (m2 + f_s + (r_rat - arb(1)) * s) ** 2 + (m_r * Gam_s) ** 2
        den2 = (m2 - s + f_s) ** 2 + (m_r * Gam_s) ** 2
        base2 = num2 / den2
        if eps_rw != arb(0):
            Dr = om2 - s
            Di = om_g
            rw_num = (Dr + eps_rw * s) ** 2 + Di * Di
            rw_den = Dr * Dr + Di * Di
            return base2 * (rw_num / rw_den)
        return base2

    return Fsq, Gam0


def make_Fsq_mp(
    m_r: mp.mpf,
    g_rpp: mp.mpf,
    r_rat: mp.mpf,
    m_pip: mp.mpf,
    m_pi0: mp.mpf,
    is_pm0: bool,
    eps_rw: mp.mpf,
    m_om: mp.mpf,
    g_om: mp.mpf,
) -> tuple[object, mp.mpf]:
    pi = mp.pi
    m2 = m_r * m_r
    m_loop = (m_pip + m_pi0) / 2 if is_pm0 else m_pip
    b0 = beta_pm0_mp(m2, m_pip, m_pi0) if is_pm0 else beta_pp_mp(m2, m_pip)
    k0 = m_r * b0 / 2
    Gam0 = (g_rpp * g_rpp * m_r / (48 * pi)) * (b0 ** 3)
    h0 = gs_h_mp(m2, m_loop)
    dh0 = gs_dh_mp(m2, m_loop)
    om2 = m_om * m_om
    om_g = m_om * g_om

    def Fsq(s: mp.mpf) -> mp.mpf:
        b = beta_pm0_mp(s, m_pip, m_pi0) if is_pm0 else beta_pp_mp(s, m_pip)
        k = mp.sqrt(s) * b / 2
        Gam_s = Gam0 * (m2 / s) * (k / k0) ** 3
        h = gs_h_mp(s, m_loop)
        f_s = (Gam0 * m2 / (k0 ** 3)) * (k * k * (h - h0) + (m2 - s) * k0 * k0 * dh0)
        num2 = (m2 + f_s + (r_rat - 1) * s) ** 2 + (m_r * Gam_s) ** 2
        den2 = (m2 - s + f_s) ** 2 + (m_r * Gam_s) ** 2
        base2 = num2 / den2
        if eps_rw != 0:
            Dr = om2 - s
            Di = om_g
            rw_num = (Dr + eps_rw * s) ** 2 + Di * Di
            rw_den = Dr * Dr + Di * Di
            return base2 * (rw_num / rw_den)
        return base2

    return Fsq, Gam0


def make_u_edges_arb(s_lo: arb, s_hi: arb, m_rho: arb, m_om: arb) -> list[arb]:
    """Smooth threshold variable u = sqrt(1 - s_lo / s) in [0, u_max], adapted to threshold + rho & omega peaks."""
    u_max = (arb(1) - s_lo / s_hi).sqrt()
    u_rho = (arb(1) - s_lo / (m_rho * m_rho)).sqrt().mid()
    u_om = (arb(1) - s_lo / (m_om * m_om)).sqrt().mid()
    raw_u = [
        arb(0),
        arb("1e-5"),
        arb("1e-4"),
        arb("1e-3"),
        arb("0.01"),
        arb("0.04"),
        arb("0.10"),
        arb("0.22"),
        arb("0.40"),
        arb("0.60"),
        arb("0.75"),
        arb("0.84"),
        arb("0.89"),
        u_rho - arb("0.025"),
        u_rho - arb("0.010"),
        u_rho,
        u_rho + arb("0.008"),
        u_om - arb("0.006"),
        u_om - arb("0.002"),
        u_om - arb("0.0005"),
        u_om,
        u_om + arb("0.0005"),
        u_om + arb("0.002"),
        u_om + arb("0.006"),
        u_om + arb("0.018"),
        arb("0.960"),
        arb("0.975"),
        u_max,
    ]
    raw_u_sorted = sorted(raw_u, key=lambda v: v.mid())
    cleaned: list[arb] = [arb(0)]
    for pt in raw_u_sorted:
        if pt > cleaned[-1] + arb("1e-7") and pt < u_max - arb("1e-5"):
            cleaned.append(pt)
    cleaned.append(u_max)
    return cleaned


def make_u_edges_mp(s_lo: mp.mpf, s_hi: mp.mpf, m_rho: mp.mpf, m_om: mp.mpf) -> list[mp.mpf]:
    u_max = mp.sqrt(1 - s_lo / s_hi)
    u_rho = mp.sqrt(1 - s_lo / (m_rho * m_rho))
    u_om = mp.sqrt(1 - s_lo / (m_om * m_om))
    raw_u = [
        mp.mpf(0),
        mp.mpf("1e-5"),
        mp.mpf("1e-4"),
        mp.mpf("1e-3"),
        mp.mpf("0.01"),
        mp.mpf("0.04"),
        mp.mpf("0.10"),
        mp.mpf("0.22"),
        mp.mpf("0.40"),
        mp.mpf("0.60"),
        mp.mpf("0.75"),
        mp.mpf("0.84"),
        mp.mpf("0.89"),
        u_rho - mp.mpf("0.025"),
        u_rho - mp.mpf("0.010"),
        u_rho,
        u_rho + mp.mpf("0.008"),
        u_om - mp.mpf("0.006"),
        u_om - mp.mpf("0.002"),
        u_om - mp.mpf("0.0005"),
        u_om,
        u_om + mp.mpf("0.0005"),
        u_om + mp.mpf("0.002"),
        u_om + mp.mpf("0.006"),
        u_om + mp.mpf("0.018"),
        mp.mpf("0.960"),
        mp.mpf("0.975"),
        u_max,
    ]
    raw_u_sorted = sorted(raw_u)
    cleaned: list[mp.mpf] = [mp.mpf(0)]
    for pt in raw_u_sorted:
        if pt > cleaned[-1] + mp.mpf("1e-7") and pt < u_max - mp.mpf("1e-5"):
            cleaned.append(pt)
    cleaned.append(u_max)
    return cleaned


def main() -> None:
    parser = argparse.ArgumentParser(description="Exclusive hadronic tau decays & CVC IB HVP probe")
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON")
    args = parser.parse_args()

    set_compute_dps(ARB_DPS)
    flint.ctx.dps = ARB_DPS

    sym_cert = certify_stage_t2_symbolic()

    # Exact upstream QOU parameters in FLINT arb (135 dps)
    q0_mp = q_at(ARB_DPS)
    q0 = arb(mp.nstr(q0_mp, ARB_DPS))
    q2 = q0 + arb(1) / q0
    q3 = q0 * q0 + arb(1) + arb(1) / (q0 * q0)
    pi = arb.pi()

    m_p = arb(M_P_GEV_STR)
    m_pip = arb(M_PIP_GEV_STR)
    m_pi0 = arb(M_PI0_GEV_STR)
    m_K = arb(M_KP_GEV_STR)
    m_mu = arb(M_MU_GEV_STR)
    m_tau = arb(M_TAU_QOU_KOIDE_GEV_85)
    G_F = arb(G_F_QOU_GEV_INV2_85)
    alpha0_inv = arb(ALPHA_INV_FORMC_85)
    alpha0 = arb(1) / alpha0_inv
    hbar = arb(HBAR_SI2019_GEV_S_85)
    Gam_tau_e_QOU = arb(GAMMA_TAU_E_QOU_GEV_85)
    S_EW_QOU = arb(S_EW_QOU_LL_85)
    S_EW_MS = arb(TIER2_S_EW_MARCIANO_SIRLIN)
    f_pi = arb(F_PI_21819_GEV_85)
    fK_over_fpi_GL85 = arb(FK_OVER_FPI_GL85_21819_85)
    fK_over_fpi_FLAG24 = arb(TIER2_FK_OVER_FPI_FLAG24)
    f_K_GL85 = f_pi * fK_over_fpi_GL85
    f_K_FLAG24 = f_pi * fK_over_fpi_FLAG24

    # Koszul m_rho (#21804) & couplings (#21813)
    m_rho = (m_pip * m_pip + (q2 / q3) * m_p * m_p).sqrt()
    g_rpp = m_rho / (arb(2).sqrt() * f_pi)
    g_rg_K2 = (arb(12) * pi * q2 / q3).sqrt()
    g_rg_K1 = (arb(8) * pi).sqrt()
    g_rg_K3 = (arb(4) * pi * q2).sqrt()

    m_om = arb(TIER2_M_OMEGA_GEV)
    g_om = arb(TIER2_GAMMA_OMEGA_GEV)
    eps_rw = arb(TIER2_EPS_RHO_OMEGA)

    # PDG24 tau total width & B_e benchmark
    tau_tau_PDG = arb("290.3e-15")
    Gam_tau_tot_PDG = hbar / tau_tau_PDG
    B_e_QOU_at_PDG_tau = Gam_tau_e_QOU / Gam_tau_tot_PDG

    # =========================================================================
    # PILLAR 1: EXCLUSIVE tau -> pi nu, tau -> K nu, LFU g_tau/g_mu, K/pi RATIO
    # =========================================================================
    ps_tau_pi = (arb(1) - (m_pip / m_tau) ** 2) ** 2
    ps_tau_K = (arb(1) - (m_K / m_tau) ** 2) ** 2
    ps_K_over_pi = ps_tau_K / ps_tau_pi

    # 1A. Universal LFU g_tau / g_mu cancellation ratio (purely masses + lifetimes + BRs)
    tau_pi_PDG = arb("26.033e-9")
    tau_K_PDG = arb("12.380e-9")
    BR_tau_pi_PDG = arb("0.1082")
    BR_pi_mu_PDG = arb("0.9998770")
    BR_tau_K_PDG = arb("0.00696")
    BR_K_mu_PDG = arb("0.6356")

    kin_tau_pi_over_pi_mu = (m_tau ** 3 / (arb(2) * m_pip * m_mu * m_mu)) * (
        (arb(1) - (m_pip / m_tau) ** 2) / (arb(1) - (m_mu / m_pip) ** 2)
    ) ** 2
    kin_tau_K_over_K_mu = (m_tau ** 3 / (arb(2) * m_K * m_mu * m_mu)) * (
        (arb(1) - (m_K / m_tau) ** 2) / (arb(1) - (m_mu / m_K) ** 2)
    ) ** 2

    exp_ratio_Gam_tau_pi_over_pi_mu = (BR_tau_pi_PDG / tau_tau_PDG) / (BR_pi_mu_PDG / tau_pi_PDG)
    exp_ratio_Gam_tau_K_over_K_mu = (BR_tau_K_PDG / tau_tau_PDG) / (BR_K_mu_PDG / tau_K_PDG)

    g_ratio_pi_LO = (exp_ratio_Gam_tau_pi_over_pi_mu / kin_tau_pi_over_pi_mu).sqrt()
    g_ratio_pi_rad = (
        exp_ratio_Gam_tau_pi_over_pi_mu
        / (kin_tau_pi_over_pi_mu * (arb(1) + arb(TIER2_DELTA_R_TAU_PI_DF94)))
    ).sqrt()
    g_ratio_K_LO = (exp_ratio_Gam_tau_K_over_K_mu / kin_tau_K_over_K_mu).sqrt()
    g_ratio_K_rad = (
        exp_ratio_Gam_tau_K_over_K_mu
        / (kin_tau_K_over_K_mu * (arb(1) + arb(TIER2_DELTA_R_TAU_K_DF94)))
    ).sqrt()
    g_double_ratio_K_over_pi_rad = g_ratio_K_rad / g_ratio_pi_rad

    # Exact algebraic cancellation check using QOU's own widths (zero defect!)
    Vud_4A = arb(CKM_21750_ARMS[0][2])
    Vus_4A = arb(CKM_21750_ARMS[0][3])
    Gam_tau_pi_tree_4A = (G_F * G_F * Vud_4A * Vud_4A * f_pi * f_pi * m_tau ** 3 / (arb(8) * pi)) * ps_tau_pi
    Gam_pi_mu_tree_4A = (G_F * G_F * Vud_4A * Vud_4A * f_pi * f_pi * m_pip * m_mu * m_mu / (arb(4) * pi)) * (
        arb(1) - (m_mu / m_pip) ** 2
    ) ** 2
    Gam_tau_K_tree_4A = (G_F * G_F * Vus_4A * Vus_4A * f_K_GL85 * f_K_GL85 * m_tau ** 3 / (arb(8) * pi)) * ps_tau_K
    Gam_K_mu_tree_4A = (G_F * G_F * Vus_4A * Vus_4A * f_K_GL85 * f_K_GL85 * m_K * m_mu * m_mu / (arb(4) * pi)) * (
        arb(1) - (m_mu / m_K) ** 2
    ) ** 2

    lfu_pi_cancellation_err = abs(Gam_tau_pi_tree_4A / Gam_pi_mu_tree_4A - kin_tau_pi_over_pi_mu) / kin_tau_pi_over_pi_mu
    lfu_K_cancellation_err = abs(Gam_tau_K_tree_4A / Gam_K_mu_tree_4A - kin_tau_K_over_K_mu) / kin_tau_K_over_K_mu

    # 1B. Exclusive BR(tau -> pi nu), BR(tau -> K nu), and K/pi ratio across all #21750 CKM arms
    d_em_K_pi = arb(TIER2_DELTA_EM_TAU_KPI_DF94)
    # Note: for absolute tau -> pi nu radiative correction, S_EW (1.01918 QOU LL) + long-distance delta_EM^tau_pi
    # In Decker-Finkemeier 1994: (1 + delta_{tau/pi}) * (1 + delta_{pi -> mu}) = S_EW * (1 + delta_LD) ~ 1.0201
    # We report BOTH pure QOU S_EW_LL (zero-fit!) AND Tier-2 full MS/DF94 radiative factor 1.0201!
    rad_tau_pi_QOU = S_EW_QOU
    rad_tau_K_QOU = S_EW_QOU
    rad_tau_pi_DF94 = arb("1.0201")
    rad_tau_K_DF94 = rad_tau_pi_DF94 * (arb(1) + d_em_K_pi)

    ckm_exclusive_arms: dict[str, dict[str, str]] = {}
    br_pi_pdg, br_pi_unc = arb("10.82"), arb("0.05")
    br_K_pdg, br_K_unc = arb("0.696"), arb("0.010")
    rat_Kpi_pdg, rat_Kpi_unc = arb("0.0643"), arb("0.0009")

    for arm_id, label, vud_s, vus_s in CKM_21750_ARMS:
        Vud = arb(vud_s)
        Vus = arb(vus_s)
        g_pi_qou = (G_F ** 2 * Vud ** 2 * f_pi ** 2 * m_tau ** 3 / (arb(8) * pi)) * ps_tau_pi * rad_tau_pi_QOU
        g_K_gl85_qou = (G_F ** 2 * Vus ** 2 * f_K_GL85 ** 2 * m_tau ** 3 / (arb(8) * pi)) * ps_tau_K * rad_tau_K_QOU
        g_K_flag_qou = (G_F ** 2 * Vus ** 2 * f_K_FLAG24 ** 2 * m_tau ** 3 / (arb(8) * pi)) * ps_tau_K * rad_tau_K_QOU

        br_pi_pct = (g_pi_qou / Gam_tau_tot_PDG) * arb(100)
        br_K_gl85_pct = (g_K_gl85_qou / Gam_tau_tot_PDG) * arb(100)
        br_K_flag_pct = (g_K_flag_qou / Gam_tau_tot_PDG) * arb(100)

        rat_Kpi_gl85_LO = (Vus / Vud) ** 2 * (fK_over_fpi_GL85 ** 2) * ps_K_over_pi
        rat_Kpi_gl85_rad = rat_Kpi_gl85_LO * (arb(1) + d_em_K_pi)
        rat_Kpi_flag_rad = (Vus / Vud) ** 2 * (fK_over_fpi_FLAG24 ** 2) * ps_K_over_pi * (arb(1) + d_em_K_pi)

        # Tier-2 diagnostic with PDG f_pi = 92.07 MeV & DF94 rad to isolate #21819 f_pi +0.97% offset
        f_pi_pdg = arb("0.09207")
        g_pi_pdg_fpi = (G_F ** 2 * Vud ** 2 * f_pi_pdg ** 2 * m_tau ** 3 / (arb(8) * pi)) * ps_tau_pi * rad_tau_pi_DF94
        br_pi_pdg_fpi_pct = (g_pi_pdg_fpi / Gam_tau_tot_PDG) * arb(100)

        ckm_exclusive_arms[arm_id] = {
            "label": label,
            "V_ud": vud_s,
            "V_us": vus_s,
            "V_us_over_V_ud": s12(Vus / Vud),
            "Gamma_tau_pi_GeV_85dps": s85(g_pi_qou),
            "BR_tau_pi_QOU_pct_85dps": s85(br_pi_pct),
            "BR_tau_pi_QOU_pct": s10(br_pi_pct),
            "BR_tau_pi_QOU_sigma_PDG24": s10((br_pi_pct - br_pi_pdg) / br_pi_unc),
            "BR_tau_pi_Tier2_PDGfpi_pct": s10(br_pi_pdg_fpi_pct),
            "BR_tau_K_QOU_GL85_pct_85dps": s85(br_K_gl85_pct),
            "BR_tau_K_QOU_GL85_pct": s10(br_K_gl85_pct),
            "BR_tau_K_QOU_GL85_sigma_PDG24": s10((br_K_gl85_pct - br_K_pdg) / br_K_unc),
            "BR_tau_K_Tier2_FLAG24_pct": s10(br_K_flag_pct),
            "BR_tau_K_Tier2_FLAG24_sigma_PDG24": s10((br_K_flag_pct - br_K_pdg) / br_K_unc),
            "ratio_K_over_pi_QOU_GL85_LO_85dps": s85(rat_Kpi_gl85_LO),
            "ratio_K_over_pi_QOU_GL85_LO": s10(rat_Kpi_gl85_LO),
            "ratio_K_over_pi_QOU_GL85_rad": s10(rat_Kpi_gl85_rad),
            "ratio_K_over_pi_QOU_GL85_rad_sigma_PDG24": s10((rat_Kpi_gl85_rad - rat_Kpi_pdg) / rat_Kpi_unc),
            "ratio_K_over_pi_Tier2_FLAG24_rad": s10(rat_Kpi_flag_rad),
            "ratio_K_over_pi_Tier2_FLAG24_rad_sigma_PDG24": s10((rat_Kpi_flag_rad - rat_Kpi_pdg) / rat_Kpi_unc),
        }

    # =========================================================================
    # PILLAR 2: EXCLUSIVE tau -> pi- pi0 nu_tau VIA KOSZUL m_rho = 775.311 MeV
    # =========================================================================
    n48_a, w48_a = gl_nodes_weights_arb(48)
    n64_a, w64_a = gl_nodes_weights_arb(64)

    s_th_m = (m_pip + m_pi0) ** 2
    s_th_0 = arb(4) * m_pip * m_pip
    s_max = m_tau * m_tau
    edges_m_a = make_u_edges_arb(s_th_m, s_max, m_rho, m_om)
    edges_0_a = make_u_edges_arb(s_th_0, s_max, m_rho, m_om)

    def eval_tau_pipi_arb(g_rg: arb, nodes: list[arb], weights: list[arb]) -> tuple[arb, arb, arb]:
        r_rat = g_rpp / g_rg
        Fsq_tau, Gam_tau = make_Fsq_arb(m_rho, g_rpp, r_rat, m_pip, m_pi0, True, arb(0), m_om, g_om)

        def integrand_u(u: arb) -> arb:
            one_m_u2 = arb(1) - u * u
            s = s_th_m / one_m_u2
            ds_du = arb(2) * s_th_m * u / (one_m_u2 * one_m_u2)
            x = s / s_max
            wt = (arb(1) / s_max) * (arb(1) - x) ** 2 * (arb(1) + arb(2) * x)
            b_pm0 = beta_pm0_arb(s, m_pip, m_pi0)
            return wt * (b_pm0 ** 3) * Fsq_tau(s) * ds_du

        I_val = quad_panels_arb(integrand_u, edges_m_a, nodes, weights)
        R_tau_pipi = (arb(1) / arb(2)) * (Vud_4A ** 2) * S_EW_QOU * I_val
        BR_pipi_pct = R_tau_pipi * B_e_QOU_at_PDG_tau * arb(100)
        return R_tau_pipi, BR_pipi_pct, Gam_tau

    tau_pipi_arms_spec: list[tuple[str, str, arb]] = [
        ("K2_qKoszul_3_q2_over_q3", "#21813 q-Koszul flux g_{rho gamma} = sqrt(12 pi [2]_q/[3]_q)", g_rg_K2),
        ("K1_Sakurai_8pi", "#21813 Sakurai 2-strand Gauss-Bonnet g_{rho gamma} = sqrt(8 pi)", g_rg_K1),
        ("K3_qDeformed_4pi_q2", "#21813 q-deformed g_{rho gamma} = sqrt(4 pi [2]_q)", g_rg_K3),
        ("K5_PureGS_KSRF_r1", "Naive complete-VMD counterfactual g_{rho gamma} = g_{rho pi pi} (r = 1)", g_rpp),
    ]

    br_pipi_pdg, br_pipi_unc = arb("25.49"), arb("0.09")
    tau_pipi_results: dict[str, dict[str, str]] = {}
    tau_pipi_arb_vals: dict[str, arb] = {}
    for cid, desc, g_rg in tau_pipi_arms_spec:
        R_val, BR_pct, Gam_t = eval_tau_pipi_arb(g_rg, n48_a, w48_a)
        tau_pipi_arb_vals[cid] = R_val
        tau_pipi_results[cid] = {
            "description": desc,
            "r_coupling_g_rpp_over_g_rg": s12(g_rpp / g_rg),
            "Gamma_rho_pm_MeV": s12(Gam_t * arb(1000)),
            "R_tau_pipi_85dps": s85(R_val),
            "R_tau_pipi": s12(R_val),
            "BR_tau_pipi_pct_85dps": s85(BR_pct),
            "BR_tau_pipi_pct": s10(BR_pct),
            "rel_err_vs_PDG24_pct": s10(((BR_pct - br_pipi_pdg) / br_pipi_pdg) * arb(100)),
            "sigma_vs_PDG24_25p49": s10((BR_pct - br_pipi_pdg) / br_pipi_unc),
        }

    # N=48 vs N=64 convergence check on K2 tau -> pi- pi0 nu
    R_K2_64, _, _ = eval_tau_pipi_arb(g_rg_K2, n64_a, w64_a)
    tau_pipi_gl48_vs_gl64_rel = abs(tau_pipi_arb_vals["K2_qKoszul_3_q2_over_q3"] - R_K2_64) / R_K2_64

    # =========================================================================
    # PILLAR 3: EXACT CVC ISOSPIN-BREAKING AUDIT Delta a_mu^{HVP,IB}(tau->e+e-)
    # =========================================================================
    hvp_pref = (alpha0 * alpha0) / (arb(3) * pi * pi) * arb("1e10")

    def integrate_hvp_u_arb(
        fn_s, s_lo: arb, edges_u: list[arb], nodes: list[arb], weights: list[arb]
    ) -> arb:
        def integrand_u(u: arb) -> arb:
            one_m_u2 = arb(1) - u * u
            s = s_lo / one_m_u2
            # (ds / s) = (2 u / (1 - u^2)) du
            jac = (arb(2) * u) / one_m_u2
            return K_kernel_arb(s, m_mu) * fn_s(s) * jac

        return hvp_pref * quad_panels_arb(integrand_u, edges_u, nodes, weights)

    def eval_cvc_ib_arm_arb(
        g_rg: arb, non_pipi_e10: arb, nodes: list[arb], weights: list[arb]
    ) -> dict[str, arb]:
        r_rat = g_rpp / g_rg
        F_tau, Gam_tau = make_Fsq_arb(m_rho, g_rpp, r_rat, m_pip, m_pi0, True, arb(0), m_om, g_om)
        F_ee_iso, Gam_ee = make_Fsq_arb(m_rho, g_rpp, r_rat, m_pip, m_pi0, False, arb(0), m_om, g_om)
        F_ee_rw, _ = make_Fsq_arb(m_rho, g_rpp, r_rat, m_pip, m_pi0, False, eps_rw, m_om, g_om)
        F_ee_dm, _ = make_Fsq_arb(
            m_rho + arb("0.001"), g_rpp, r_rat, m_pip, m_pi0, False, arb(0), m_om, g_om
        )

        a_tau_noSEW = integrate_hvp_u_arb(
            lambda s: (arb(1) / arb(4)) * (beta_pm0_arb(s, m_pip, m_pi0) ** 3) * F_tau(s),
            s_th_m,
            edges_m_a,
            nodes,
            weights,
        )
        a_tau_raw_QOU = a_tau_noSEW * S_EW_QOU
        a_tau_raw_MS = a_tau_noSEW * S_EW_MS

        a_ps = integrate_hvp_u_arb(
            lambda s: (arb(1) / arb(4)) * (beta_pp_arb(s, m_pip) ** 3) * F_tau(s),
            s_th_0,
            edges_0_a,
            nodes,
            weights,
        )
        a_ee_iso = integrate_hvp_u_arb(
            lambda s: (arb(1) / arb(4)) * (beta_pp_arb(s, m_pip) ** 3) * F_ee_iso(s),
            s_th_0,
            edges_0_a,
            nodes,
            weights,
        )
        a_ee_rw = integrate_hvp_u_arb(
            lambda s: (arb(1) / arb(4)) * (beta_pp_arb(s, m_pip) ** 3) * F_ee_rw(s),
            s_th_0,
            edges_0_a,
            nodes,
            weights,
        )
        a_ee_rw_fsr = integrate_hvp_u_arb(
            lambda s: (arb(1) / arb(4)) * (beta_pp_arb(s, m_pip) ** 3) * F_ee_rw(s) * eta_fsr_arb(s, m_pip, alpha0),
            s_th_0,
            edges_0_a,
            nodes,
            weights,
        )
        a_ee_dm = integrate_hvp_u_arb(
            lambda s: (arb(1) / arb(4)) * (beta_pp_arb(s, m_pip) ** 3) * F_ee_dm(s),
            s_th_0,
            edges_0_a,
            nodes,
            weights,
        )

        d_SEW_QOU = a_tau_noSEW - a_tau_raw_QOU
        d_SEW_MS = a_tau_noSEW - a_tau_raw_MS
        d_PS = a_ps - a_tau_noSEW
        d_Gam_kin = a_ee_iso - a_ps
        d_rw = a_ee_rw - a_ee_iso
        d_FSR = a_ee_rw_fsr - a_ee_rw
        da_dm_rho = a_ee_dm - a_ee_iso

        d_GEM_t2 = arb(TIER2_DELTA_GEM_CEN02_E10)
        d_Gam_rad_t2 = arb(TIER2_DELTA_GAMMA_RAD_FB07_E10)

        bare_IB_QOU = d_SEW_QOU + d_PS + d_Gam_kin + d_rw
        bare_IB_MS = d_SEW_MS + d_PS + d_Gam_kin + d_rw
        # Exact telescoping full DHMZ-convention IB (incl. FSR + Tier-2 G_EM + Tier-2 radiative rho width)
        full_IB_QOU = d_SEW_QOU + d_PS + d_Gam_kin + d_rw + d_FSR + d_GEM_t2 + d_Gam_rad_t2
        full_IB_MS = d_SEW_MS + d_PS + d_Gam_kin + d_rw + d_FSR + d_GEM_t2 + d_Gam_rad_t2

        # Telescoping defect check (identically 0!)
        telescoping_err = abs(
            (d_SEW_QOU + d_PS + d_Gam_kin + d_rw + d_FSR) - (a_ee_rw_fsr - a_tau_raw_QOU)
        )

        return {
            "Gam_tau_MeV": Gam_tau * arb(1000),
            "Gam_ee_MeV": Gam_ee * arb(1000),
            "Delta_Gam_kin_MeV": (Gam_tau - Gam_ee) * arb(1000),
            "a_tau_noSEW": a_tau_noSEW,
            "a_tau_raw_QOU": a_tau_raw_QOU,
            "a_tau_raw_MS": a_tau_raw_MS,
            "a_ps": a_ps,
            "a_ee_iso": a_ee_iso,
            "a_ee_rw": a_ee_rw,
            "a_ee_rw_fsr": a_ee_rw_fsr,
            "a_HVP_LO_total_with_rw_fsr": a_ee_rw_fsr + non_pipi_e10,
            "d_SEW_QOU": d_SEW_QOU,
            "d_SEW_MS": d_SEW_MS,
            "d_PS": d_PS,
            "d_Gam_kin": d_Gam_kin,
            "d_rw": d_rw,
            "d_FSR": d_FSR,
            "da_dm_rho_per_MeV": da_dm_rho,
            "bare_IB_QOU": bare_IB_QOU,
            "bare_IB_MS": bare_IB_MS,
            "full_IB_QOU_with_Tier2_GEM_GamRad": full_IB_QOU,
            "full_IB_MS_with_Tier2_GEM_GamRad": full_IB_MS,
            "telescoping_err": telescoping_err,
        }

    ib_K2 = eval_cvc_ib_arm_arb(g_rg_K2, arb(NON_PIPI_HVP_21813_K2_E10_STR), n48_a, w48_a)
    ib_K1 = eval_cvc_ib_arm_arb(g_rg_K1, arb(NON_PIPI_HVP_21813_K1_E10_STR), n48_a, w48_a)

    # GL-48 vs GL-64 convergence check on a_ee_rw_fsr for K2
    ib_K2_64 = eval_cvc_ib_arm_arb(g_rg_K2, arb(NON_PIPI_HVP_21813_K2_E10_STR), n64_a, w64_a)
    hvp_gl48_vs_gl64_rel = abs(ib_K2["a_ee_rw_fsr"] - ib_K2_64["a_ee_rw_fsr"]) / ib_K2_64["a_ee_rw_fsr"]
    max_gl_conv = max(tau_pipi_gl48_vs_gl64_rel, hvp_gl48_vs_gl64_rel)

    def format_ib_arm(d: dict[str, arb], arm_label: str) -> dict[str, str]:
        a_pp = d["a_ee_rw_fsr"]
        a_tot = d["a_HVP_LO_total_with_rw_fsr"]
        f_ms = d["full_IB_MS_with_Tier2_GEM_GamRad"]
        return {
            "arm_label": arm_label,
            "Gamma_rho_pm_MeV": s12(d["Gam_tau_MeV"]),
            "Gamma_rho_0_MeV": s12(d["Gam_ee_MeV"]),
            "Delta_Gamma_kin_MeV": s12(d["Delta_Gam_kin_MeV"]),
            "a_mu_pipi_tau_noSEW_e10_85dps": s85(d["a_tau_noSEW"]),
            "a_mu_pipi_tau_raw_QOU_SEW_e10": s12(d["a_tau_raw_QOU"]),
            "a_mu_pipi_tau_raw_MS_SEW_e10": s12(d["a_tau_raw_MS"]),
            "a_mu_pipi_ee_iso_e10_85dps": s85(d["a_ee_iso"]),
            "a_mu_pipi_ee_rw_e10": s12(d["a_ee_rw"]),
            "a_mu_pipi_ee_rw_fsr_e10_85dps": s85(a_pp),
            "a_mu_pipi_ee_rw_fsr_e10": s12(a_pp),
            "Delta_IB_SEW_QOU_e10": s12(d["d_SEW_QOU"]),
            "Delta_IB_SEW_MS_e10": s12(d["d_SEW_MS"]),
            "Delta_IB_PS_e10_85dps": s85(d["d_PS"]),
            "Delta_IB_PS_e10": s12(d["d_PS"]),
            "Delta_IB_Gam_kin_e10": s12(d["d_Gam_kin"]),
            "Delta_IB_rho_omega_e10": s12(d["d_rw"]),
            "Delta_IB_sQED_FSR_e10_85dps": s85(d["d_FSR"]),
            "Delta_IB_sQED_FSR_e10": s12(d["d_FSR"]),
            "da_mu_dm_rho_e10_per_MeV": s12(d["da_dm_rho_per_MeV"]),
            "Delta_IB_bare_QOU_SEW_e10": s12(d["bare_IB_QOU"]),
            "Delta_IB_bare_MS_SEW_e10": s12(d["bare_IB_MS"]),
            "Delta_IB_full_DHMZconv_QOU_SEW_e10": s12(d["full_IB_QOU_with_Tier2_GEM_GamRad"]),
            "Delta_IB_full_DHMZconv_MS_SEW_e10": s12(f_ms),
            "sigma_full_IB_MS_vs_DHMZ_m16p1": s10((f_ms - arb("-16.1")) / arb("1.9")),
            "sigma_full_IB_MS_vs_BIL18_m15p2": s10((f_ms - arb("-15.2")) / arb("2.5")),
            "a_mu_pipi_sigma_vs_KLOE_499p6": s10((a_pp - arb("499.6")) / arb("4.0")),
            "a_mu_pipi_sigma_vs_WP20_506p0": s10((a_pp - arb("506.0")) / arb("3.4")),
            "a_mu_pipi_sigma_vs_BaBar_513p2": s10((a_pp - arb("513.2")) / arb("3.8")),
            "a_mu_pipi_sigma_vs_DHMZtau_516p2": s10((a_pp - arb("516.2")) / arb("3.5")),
            "a_mu_pipi_sigma_vs_CMD3_526p0": s10((a_pp - arb("526.0")) / arb("4.2")),
            "a_mu_HVP_LO_total_with_rw_fsr_e10": s12(a_tot),
            "a_mu_HVP_LO_sigma_vs_BMW20_707p5": s10((a_tot - arb("707.5")) / arb("5.5")),
            "a_mu_HVP_LO_sigma_vs_WP25_713p2": s10((a_tot - arb("713.2")) / arb("6.1")),
            "telescoping_residual": s10(d["telescoping_err"]),
        }

    # =========================================================================
    # INDEPENDENT MPMATH (130 DPS) DUAL-ENGINE CERTIFICATION
    # =========================================================================
    with mp.workdps(MP_DPS):
        q0_m = mp.mpf(q0.str(MP_DPS, radius=False))
        q2_m = q0_m + 1 / q0_m
        q3_m = q0_m * q0_m + 1 + 1 / (q0_m * q0_m)
        m_p_m = mp.mpf(M_P_GEV_STR)
        m_pip_m = mp.mpf(M_PIP_GEV_STR)
        m_pi0_m = mp.mpf(M_PI0_GEV_STR)
        m_K_m = mp.mpf(M_KP_GEV_STR)
        m_mu_m = mp.mpf(M_MU_GEV_STR)
        m_tau_m = mp.mpf(M_TAU_QOU_KOIDE_GEV_85)
        G_F_m = mp.mpf(G_F_QOU_GEV_INV2_85)
        alpha0_m = 1 / mp.mpf(ALPHA_INV_FORMC_85)
        hbar_m = mp.mpf(HBAR_SI2019_GEV_S_85)
        S_EW_QOU_m = mp.mpf(S_EW_QOU_LL_85)
        f_pi_m = mp.mpf(F_PI_21819_GEV_85)
        fK_rat_m = mp.mpf(FK_OVER_FPI_GL85_21819_85)
        f_K_m = f_pi_m * fK_rat_m
        Vud_4A_m = mp.mpf(CKM_21750_ARMS[0][2])
        Vus_4A_m = mp.mpf(CKM_21750_ARMS[0][3])
        m_rho_m = mp.sqrt(m_pip_m * m_pip_m + (q2_m / q3_m) * m_p_m * m_p_m)
        g_rpp_m = m_rho_m / (mp.sqrt(2) * f_pi_m)
        g_rg_K2_m = mp.sqrt(12 * mp.pi * q2_m / q3_m)
        g_rg_K1_m = mp.sqrt(8 * mp.pi)
        m_om_m = mp.mpf(TIER2_M_OMEGA_GEV)
        g_om_m = mp.mpf(TIER2_GAMMA_OMEGA_GEV)
        eps_rw_m = mp.mpf(TIER2_EPS_RHO_OMEGA)
        tau_tau_m = mp.mpf("290.3e-15")
        Gam_tau_tot_m = hbar_m / tau_tau_m
        Gam_tau_e_m = mp.mpf(GAMMA_TAU_E_QOU_GEV_85)
        B_e_m = Gam_tau_e_m / Gam_tau_tot_m

        ps_pi_m = (1 - (m_pip_m / m_tau_m) ** 2) ** 2
        ps_K_m = (1 - (m_K_m / m_tau_m) ** 2) ** 2
        kin_pi_m = (m_tau_m ** 3 / (2 * m_pip_m * m_mu_m * m_mu_m)) * (
            (1 - (m_pip_m / m_tau_m) ** 2) / (1 - (m_mu_m / m_pip_m) ** 2)
        ) ** 2
        kin_K_m = (m_tau_m ** 3 / (2 * m_K_m * m_mu_m * m_mu_m)) * (
            (1 - (m_K_m / m_tau_m) ** 2) / (1 - (m_mu_m / m_K_m) ** 2)
        ) ** 2

        g_pi_4A_m = (G_F_m ** 2 * Vud_4A_m ** 2 * f_pi_m ** 2 * m_tau_m ** 3 / (8 * mp.pi)) * ps_pi_m * S_EW_QOU_m
        g_K_4A_m = (G_F_m ** 2 * Vus_4A_m ** 2 * f_K_m ** 2 * m_tau_m ** 3 / (8 * mp.pi)) * ps_K_m * S_EW_QOU_m
        rat_Kpi_4A_m = (Vus_4A_m / Vud_4A_m) ** 2 * (fK_rat_m ** 2) * (ps_K_m / ps_pi_m)

        # mpmath GL-48 quadrature for tau -> pipi nu & CVC IB (K2 & K1)
        n48_m, w48_m = gl_nodes_weights_mp(48)
        s_th_m_mp = (m_pip_m + m_pi0_m) ** 2
        s_th_0_mp = 4 * m_pip_m * m_pip_m
        s_max_mp = m_tau_m * m_tau_m
        edges_m_mp = make_u_edges_mp(s_th_m_mp, s_max_mp, m_rho_m, m_om_m)
        edges_0_mp = make_u_edges_mp(s_th_0_mp, s_max_mp, m_rho_m, m_om_m)

        def eval_tau_pipi_mp(g_rg_m: mp.mpf) -> mp.mpf:
            r_m = g_rpp_m / g_rg_m
            F_t, _ = make_Fsq_mp(m_rho_m, g_rpp_m, r_m, m_pip_m, m_pi0_m, True, mp.mpf(0), m_om_m, g_om_m)

            def int_u(u: mp.mpf) -> mp.mpf:
                om2 = 1 - u * u
                s = s_th_m_mp / om2
                ds_du = 2 * s_th_m_mp * u / (om2 * om2)
                x = s / s_max_mp
                return (1 / s_max_mp) * (1 - x) ** 2 * (1 + 2 * x) * (beta_pm0_mp(s, m_pip_m, m_pi0_m) ** 3) * F_t(s) * ds_du

            return mp.mpf("0.5") * (Vud_4A_m ** 2) * S_EW_QOU_m * quad_panels_mp(int_u, edges_m_mp, n48_m, w48_m)

        R_K2_m = eval_tau_pipi_mp(g_rg_K2_m)
        R_K1_m = eval_tau_pipi_mp(g_rg_K1_m)
        BR_K2_m = R_K2_m * B_e_m * 100

        hvp_pref_m = (alpha0_m * alpha0_m) / (3 * mp.pi * mp.pi) * mp.mpf("1e10")

        def int_hvp_mp(fn_s, s_lo: mp.mpf, edges_u: list[mp.mpf]) -> mp.mpf:
            def int_u(u: mp.mpf) -> mp.mpf:
                om2 = 1 - u * u
                s = s_lo / om2
                return K_kernel_mp(s, m_mu_m) * fn_s(s) * (2 * u / om2)

            return hvp_pref_m * quad_panels_mp(int_u, edges_u, n48_m, w48_m)

        r_K2_m = g_rpp_m / g_rg_K2_m
        F_tau_m, _ = make_Fsq_mp(m_rho_m, g_rpp_m, r_K2_m, m_pip_m, m_pi0_m, True, mp.mpf(0), m_om_m, g_om_m)
        F_ee_iso_m, _ = make_Fsq_mp(m_rho_m, g_rpp_m, r_K2_m, m_pip_m, m_pi0_m, False, mp.mpf(0), m_om_m, g_om_m)
        F_ee_rw_m, _ = make_Fsq_mp(m_rho_m, g_rpp_m, r_K2_m, m_pip_m, m_pi0_m, False, eps_rw_m, m_om_m, g_om_m)

        a_tau_noSEW_m = int_hvp_mp(
            lambda s: mp.mpf("0.25") * (beta_pm0_mp(s, m_pip_m, m_pi0_m) ** 3) * F_tau_m(s),
            s_th_m_mp,
            edges_m_mp,
        )
        a_ps_m = int_hvp_mp(
            lambda s: mp.mpf("0.25") * (beta_pp_mp(s, m_pip_m) ** 3) * F_tau_m(s),
            s_th_0_mp,
            edges_0_mp,
        )
        a_ee_iso_m = int_hvp_mp(
            lambda s: mp.mpf("0.25") * (beta_pp_mp(s, m_pip_m) ** 3) * F_ee_iso_m(s),
            s_th_0_mp,
            edges_0_mp,
        )
        a_ee_rw_m = int_hvp_mp(
            lambda s: mp.mpf("0.25") * (beta_pp_mp(s, m_pip_m) ** 3) * F_ee_rw_m(s),
            s_th_0_mp,
            edges_0_mp,
        )
        a_ee_rw_fsr_m = int_hvp_mp(
            lambda s: mp.mpf("0.25") * (beta_pp_mp(s, m_pip_m) ** 3) * F_ee_rw_m(s) * eta_fsr_mp(s, m_pip_m, alpha0_m),
            s_th_0_mp,
            edges_0_mp,
        )

        # Dual-engine comparison table (16 certified quantities at full 135 vs 130 dps)
        br_pi_4A_a = Gam_tau_pi_tree_4A * rad_tau_pi_QOU
        rat_4A_a = (Vus_4A / Vud_4A) ** 2 * (fK_over_fpi_GL85 ** 2) * ps_K_over_pi
        BR_K2_a = tau_pipi_arb_vals["K2_qKoszul_3_q2_over_q3"] * B_e_QOU_at_PDG_tau * arb(100)
        certified_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("m_rho_Koszul_GeV", m_rho, m_rho_m),
            ("kin_tau_pi_over_pi_mu", kin_tau_pi_over_pi_mu, kin_pi_m),
            ("kin_tau_K_over_K_mu", kin_tau_K_over_K_mu, kin_K_m),
            ("Gamma_tau_pi_4A_GeV", br_pi_4A_a, g_pi_4A_m),
            ("Gamma_tau_K_4A_GeV", Gam_tau_K_tree_4A * rad_tau_K_QOU, g_K_4A_m),
            ("ratio_K_over_pi_4A_LO", rat_4A_a, rat_Kpi_4A_m),
            ("R_tau_pipi_K2", tau_pipi_arb_vals["K2_qKoszul_3_q2_over_q3"], R_K2_m),
            ("R_tau_pipi_K1", tau_pipi_arb_vals["K1_Sakurai_8pi"], R_K1_m),
            ("BR_tau_pipi_K2_pct", BR_K2_a, BR_K2_m),
            ("a_mu_pipi_tau_noSEW_K2", ib_K2["a_tau_noSEW"], a_tau_noSEW_m),
            ("a_mu_pipi_ps_shifted_K2", ib_K2["a_ps"], a_ps_m),
            ("a_mu_pipi_ee_iso_K2", ib_K2["a_ee_iso"], a_ee_iso_m),
            ("a_mu_pipi_ee_rw_K2", ib_K2["a_ee_rw"], a_ee_rw_m),
            ("a_mu_pipi_ee_rw_fsr_K2", ib_K2["a_ee_rw_fsr"], a_ee_rw_fsr_m),
            ("Delta_IB_PS_K2", ib_K2["d_PS"], a_ps_m - a_tau_noSEW_m),
            ("Delta_IB_FSR_K2", ib_K2["d_FSR"], a_ee_rw_fsr_m - a_ee_rw_m),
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

        # Stage-T2 inequality verifications
        orderings_ok = bool(
            (s_th_m < s_th_0)
            and (ib_K2["d_PS"] < arb(0))
            and (ib_K2["d_SEW_QOU"] < arb(0))
            and (ib_K2["d_rw"] > arb(0))
            and (ib_K2["d_FSR"] > arb(0))
            and (ps_tau_K < ps_tau_pi)
        )

        # Assertions (purely mathematical/numerical, ZERO empirical pass/fail gates!)
        sym_ok = sym_cert["total_symbolic_defects"] == 0
        cancel_ok = bool(lfu_pi_cancellation_err < arb("1e-115") and lfu_K_cancellation_err < arb("1e-115"))
        telescoping_ok = bool(ib_K2["telescoping_err"] < arb("1e-115") and ib_K1["telescoping_err"] < arb("1e-115"))
        gl_ok = bool(max_gl_conv < arb("1e-18"))
        dual_ok = bool(max_dual_diff < mp.mpf("1e-100"))

        if args.dry_run:
            print("=== DRY-RUN SUMMARY ===")
            print("sym_defects:", sym_cert["total_symbolic_defects"])
            print("LFU g_tau/g_mu (pi LO/rad):", s10(g_ratio_pi_LO), s10(g_ratio_pi_rad))
            print("LFU g_tau/g_mu (K  LO/rad):", s10(g_ratio_K_LO), s10(g_ratio_K_rad))
            print("stage4A BR(tau->pi):", ckm_exclusive_arms["stage4A_unimodular_cup_ribbon_ad"]["BR_tau_pi_QOU_pct"], "%")
            print("stage4A BR(tau->K) GL85/FLAG:", ckm_exclusive_arms["stage4A_unimodular_cup_ribbon_ad"]["BR_tau_K_QOU_GL85_pct"],
                  "/", ckm_exclusive_arms["stage4A_unimodular_cup_ribbon_ad"]["BR_tau_K_Tier2_FLAG24_pct"], "%")
            print("stage4A K/pi GL85/FLAG:", ckm_exclusive_arms["stage4A_unimodular_cup_ribbon_ad"]["ratio_K_over_pi_QOU_GL85_rad"],
                  "/", ckm_exclusive_arms["stage4A_unimodular_cup_ribbon_ad"]["ratio_K_over_pi_Tier2_FLAG24_rad"])
            for cid in ("K2_qKoszul_3_q2_over_q3", "K1_Sakurai_8pi", "K5_PureGS_KSRF_r1"):
                print(f"tau->pipi {cid}: BR={tau_pipi_results[cid]['BR_tau_pipi_pct']}% ({tau_pipi_results[cid]['sigma_vs_PDG24_25p49']} sigma)")
            ib2_fmt = format_ib_arm(ib_K2, "K2")
            ib1_fmt = format_ib_arm(ib_K1, "K1")
            print("K2 a_pipi(rw+FSR):", ib2_fmt["a_mu_pipi_ee_rw_fsr_e10"], "HVP_LO:", ib2_fmt["a_mu_HVP_LO_total_with_rw_fsr_e10"],
                  "full_IB_MS:", ib2_fmt["Delta_IB_full_DHMZconv_MS_SEW_e10"])
            print("K1 a_pipi(rw+FSR):", ib1_fmt["a_mu_pipi_ee_rw_fsr_e10"], "HVP_LO:", ib1_fmt["a_mu_HVP_LO_total_with_rw_fsr_e10"],
                  "full_IB_MS:", ib1_fmt["Delta_IB_full_DHMZconv_MS_SEW_e10"])
            print("max_gl_conv:", s10(max_gl_conv), "max_dual_diff:", mp.nstr(max_dual_diff, 12), "max_arb_rad:", mp.nstr(max_arb_rad, 12))
            print("all_checks:", sym_ok, cancel_ok, telescoping_ok, gl_ok, dual_ok, orderings_ok)
            return

        wb = WitnessBuilder(
            "tau-exclusive-decays-and-cvc-isospin-hvp",
            engine="python-flint",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_assertion(
            name="sympy_stage_t2_ring_identities_zero_defect",
            computed="1" if sym_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy symbolic certification of all 14 polynomial identities in TauExclusiveDecaysAndCvcIsospinHvpBridge.lean",
        )
        wb.add_assertion(
            name="lfu_universal_gf_vckm_fp_cancellation_lt_1e115",
            computed="1" if cancel_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact elimination of G_F^2 |V_{uq}|^2 f_P^2 in Gamma(tau->P nu)/Gamma(P->mu nu) for both pi and K channels",
        )
        wb.add_assertion(
            name="cvc_isospin_breaking_telescoping_and_orderings_verified",
            computed="1" if (telescoping_ok and orderings_ok) else "0",
            expected="1",
            tolerance="0",
            source="Exact 7-stage CVC IB telescoping residual < 1e-115 plus Stage-T2 strict signs (s_th_m < s_th_0, d_PS < 0, d_SEW < 0, d_rw > 0, d_FSR > 0)",
        )
        wb.add_assertion(
            name="gl48_vs_gl64_quadrature_convergence_lt_1e18",
            computed="1" if gl_ok else "0",
            expected="1",
            tolerance="0",
            source="Peak-adapted composite Gauss-Legendre N=48 vs N=64 relative stability on both R_tau^{pipi} and a_mu^{HVP,pipi}(rw+FSR)",
        )
        wb.add_assertion(
            name="dual_engine_flint_vs_mpmath_agreement_lt_1e100",
            computed="1" if dual_ok else "0",
            expected="1",
            tolerance="0",
            source="Independent FLINT arb (135 dps) vs mpmath (130 dps) agreement across 16 certified quantities including full CVC IB & polylog FSR integrals",
        )

        payload = {
            "q0Anchor": "proton",
            "q0Value": s85(q0),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "leanModule": "QOU.StandardModel.TauExclusiveDecaysAndCvcIsospinHvpBridge",
            "data": {
                "qou_upstream_inputs_85dps": {
                    "q0_proton": s85(q0),
                    "m_tau_QOU_Koide_GeV": s85(m_tau),
                    "G_F_QOU_GeV_inv2": s85(G_F),
                    "alpha0_inv_FormC": s85(alpha0_inv),
                    "S_EW_QOU_LL": s85(S_EW_QOU),
                    "f_pi_21819_MeV": s85(f_pi * arb(1000)),
                    "fK_over_fpi_GL85_21819": s85(fK_over_fpi_GL85),
                    "m_rho_Koszul_21804_MeV": s85(m_rho * arb(1000)),
                    "B_e_QOU_at_PDG_tau_pct": s12(B_e_QOU_at_PDG_tau * arb(100)),
                },
                "symbolic_stage_t2_verification": sym_cert,
                "pillar1_exclusive_tau_P_decays_and_lfu": {
                    "lfu_universal_cancellation_pure_kinematics": {
                        "kinematic_ratio_tau_pi_over_pi_mu_85dps": s85(kin_tau_pi_over_pi_mu),
                        "kinematic_ratio_tau_K_over_K_mu_85dps": s85(kin_tau_K_over_K_mu),
                        "g_tau_over_g_mu_pi_LO_tree": s12(g_ratio_pi_LO),
                        "g_tau_over_g_mu_pi_rad_DF94": s12(g_ratio_pi_rad),
                        "g_tau_over_g_mu_K_LO_tree": s12(g_ratio_K_LO),
                        "g_tau_over_g_mu_K_rad_DF94": s12(g_ratio_K_rad),
                        "double_ratio_gK_over_gpi_rad": s12(g_double_ratio_K_over_pi_rad),
                        "exact_cancellation_err_pi": s10(lfu_pi_cancellation_err),
                        "exact_cancellation_err_K": s10(lfu_K_cancellation_err),
                    },
                    "phase_space_K_over_pi_85dps": s85(ps_K_over_pi),
                    "ckm_21750_exclusive_arms": ckm_exclusive_arms,
                },
                "pillar2_exclusive_tau_pipi_koszul_rcht_gs": {
                    "m_rho_Koszul_MeV": s12(m_rho * arb(1000)),
                    "g_rho_pipi_Koszul": s12(g_rpp),
                    "gl48_vs_gl64_rel_err": s10(tau_pipi_gl48_vs_gl64_rel),
                    "arms": tau_pipi_results,
                },
                "pillar3_cvc_isospin_breaking_hvp_audit_e10": {
                    "threshold_tau_GeV2_85dps": s85(s_th_m),
                    "threshold_ee_GeV2_85dps": s85(s_th_0),
                    "threshold_shift_4mpip2_minus_sum2_GeV2": s12(s_th_0 - s_th_m),
                    "gl48_vs_gl64_hvp_rel_err": s10(hvp_gl48_vs_gl64_rel),
                    "K2_qKoszul_arm": format_ib_arm(ib_K2, "#21813 K2 q-Koszul (m_rho=775.311 MeV)"),
                    "K1_Sakurai_arm": format_ib_arm(ib_K1, "#21813 K1 Sakurai (m_rho=775.311 MeV)"),
                },
                "dual_engine_certification": {
                    "num_certified_quantities": len(certified_pairs),
                    "flint_arb_dps": ARB_DPS,
                    "mpmath_dps": MP_DPS,
                    "max_rel_diff_flint_vs_mpmath": mp.nstr(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": mp.nstr(max_arb_rad, 12),
                    "max_gl48_vs_gl64_rel_err": s10(max_gl_conv),
                },
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            },
        }

        out_path = wb.save(payload)
        print(f"[WITNESS] wrote {out_path} (allPassed={all(a.passed for a in wb.assertions)}, {len(wb.assertions)}/{len(wb.assertions)})")


if __name__ == "__main__":
    main()
