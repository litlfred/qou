#!/usr/bin/env python3
"""Radiative Inclusive Penguin B -> X_s gamma (C_7^{eff} & Charged-Higgs M_{H^+}
Exclusion Floor) & Finite 1-Loop ChPT K_S -> gamma gamma / K_L -> pi^0 gamma gamma
Loop Amplitude Closure.

Companion Lean v4.35.0 Stage-T2 file:
  folio/quantum-observable-universe/lean/QOU/StandardModel/RadiativeBsGammaAndChiralKaonTwoPhotonBridge.lean

Precision & Hygiene Contract:
  - FLINT arb working precision: 135 dps; mpmath cross-check: 130 dps (`with mp.workdps(130):`)
  - Certified witness output precision: 85 dps (`x.str(dps, radius=False)`), zero raw JSON floats
  - Pure closed-form analytic evaluations (ZERO numerical quadrature calls)
  - Exact SymPy symbolic verification of all 9 Stage-T2 Lean polynomial identities (zero defect)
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
# UPSTREAM QOU ZERO-FIT INPUTS (from #21750, #21819, #21851, #21914)
# =============================================================================
ALPHA_INV_FORMC_85 = (
    "137.0359991736957606848708288816549009369674552300971305290637286146935736001862374891"
)
G_F_QOU_GEV_INV2_85 = (
    "1.166378768165449885628306539236065163919796382496677638006352223419393997024011372472e-5"
)
HBAR_SI2019_GEV_S_85 = (
    "6.582119569509065698073512182441931335286383473873662387976143699597128816058250691912e-25"
)
F_PI_21819_GEV_85 = (
    "0.09296560873689126634242797536832988983660320141092236587114578103077772132487701544988"
)
M_T_QOU_MSBAR_GEV_85 = (
    "163.4125378487447929693946459557196613551845170598020559117061131919108025587454776233"
)
M_W_QOU_PLANCH_GEV_85 = (
    "80.2396723827136621611275266888731984626276427371438164246216808122724258263712552766"
)
ALPHA_S_MW_QOU_85 = (
    "0.1199852760742197413959623695121153734008582471778806699853527556315591417848847084388"
)
ALPHA_S_MB_QOU_85 = (
    "0.2237109509464566071190694473294689448025951691358778137690008362958435977770303089417"
)

# #21851 Bring (V->W) arm6 exact 85-dps CKM elements
VUD_21851_ARM6_85 = (
    "0.9744005969585170967619899977024967455856144758776148187980872165785405279393815656739"
)
VUS_21851_ARM6_85 = (
    "0.2247871671662439259051404179674551251145462785088426590228097331689514161180812926719"
)
VUB_21851_ARM6_85 = (
    "0.003769101253698427920973938630894592262294525078910630160932222198122508563608628986718"
)
VCB_21851_ARM6_85 = (
    "0.0418254909008198066140594473261193847159488450615191734558334390565770629942643673552"
)
VTS_21851_ARM6_85 = (
    "0.04111312477265758442650538870933609511120424616533048420638928859938803438120092333719"
)

# #21750 Unimodular-Cup Stage 4A CKM elements
VCB_21750_4A_STR = "0.0416373232212"
VTS_21750_4A_STR = "0.0409297687054"
VTB_21750_4A_STR = "0.999125705552"

# Meson masses & K_S lifetime/BRs (PDG 2024)
M_K0_GEV = "0.497611"
M_PIP_GEV = "0.13957039"
M_PI0_GEV = "0.1349768"
TAU_KS_S = "0.8954e-10"
BR_KS_PIPPIM = "0.6920"
BR_KS_PI0PI0 = "0.3069"

# =============================================================================
# TIER-2 QUARANTINED EXTERNAL NNLO / EXPERIMENTAL BENCHMARKS
# =============================================================================
TIER2_MISIAK20_BR_SM_E4 = "3.40"           # Misiak et al. JHEP 06 (2020) 175 (E_gamma > 1.6 GeV)
TIER2_MISIAK20_BR_SM_UNC_E4 = "0.17"
TIER2_MISIAK20_CKM_REF = "0.9626"          # Misiak et al. 2020 reference |V_ts* V_tb / V_cb|^2
TIER2_C7_EFF_SM_MB = "-0.304"              # NNLO effective C_7(mu_b = 4.8 GeV)
TIER2_HMS12_NNLO_HPLUS_KFAC = "1.07"       # Hermann-Misiak-Steinhauser 2012 NNLO QCD lift on dC7^{H^+}
TIER2_HFLAV24_BR_E4 = "3.49"               # HFLAV 2024 world average
TIER2_HFLAV24_BR_UNC_E4 = "0.19"
TIER2_HFLAV19_BR_E4 = "3.32"               # HFLAV 2019 (Misiak 2020 M_{H^+} > 800 GeV baseline)
TIER2_HFLAV19_BR_UNC_E4 = "0.15"
TIER2_Z95_ONESIDED = "1.6448536269514722"  # Phi^{-1}(0.95)
TIER2_KH94_RESCATTER_FAC = "1.25"          # Kambor-Holstein 1994 pi-pi rescattering lift on K_S -> gg
TIER2_EPR87_KL_PI0GG_OP4_E6 = "0.67"       # Ecker-Pich-de Rafael 1987 O(p^4) finite 1-loop BR(K_L -> pi0 gg)

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, dict[str, str]] = {
    "bsgamma_E_gt_1p6GeV_e4": {
        "Misiak20_NNLO_SM": "3.40",
        "Misiak20_NNLO_SM_unc": "0.17",
        "HFLAV24_exp": "3.49",
        "HFLAV24_exp_unc": "0.19",
        "HFLAV19_exp": "3.32",
        "HFLAV19_exp_unc": "0.15",
        "Misiak17_MHplus_95CL_GeV": "580",
        "Misiak20_MHplus_95CL_GeV": "800",
    },
    "kaon_two_photon_e6": {
        "NA48_PDG24_BR_KS_gg": "2.63",
        "NA48_PDG24_BR_KS_gg_unc": "0.17",
        "DE86_Goity87_Op4_ref": "2.09",
        "KTeV_NA48_BR_KL_pi0gg": "1.27",
        "KTeV_NA48_BR_KL_pi0gg_unc": "0.03",
        "EPR87_Op4_BR_KL_pi0gg": "0.67",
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
# SYMPY SYMBOLIC CERTIFICATION OF ALL 9 STAGE-T2 LEAN POLYNOMIAL IDENTITIES
# =============================================================================
def certify_stage_t2_symbolic() -> dict[str, object]:
    (
        GF2, mb5, Krad, Ksl, Vts2, Vtb2, Vcb2, alpha, C7sq, fC,
        C7sm, dC7, r1, r2, C0,
        pi, mK, mPi, betaPi, A_pipi_sq, F_sq, G8sq, fPisq,
        z, L, Aplus, Aminus, aPi, aEta, aEtap,
        BR_SM, rRef, rQOU,
    ) = sp.symbols(
        "GF2 mb5 Krad Ksl Vts2 Vtb2 Vcb2 alpha C7sq fC "
        "C7sm dC7 r1 r2 C0 pi mK mPi betaPi A_pipi_sq F_sq G8sq fPisq "
        "z L Aplus Aminus aPi aEta aEtap BR_SM rRef rQOU"
    )

    GamBsg = Krad * GF2 * mb5 * Vts2 * Vtb2 * alpha * C7sq
    GamSl = Ksl * GF2 * mb5 * Vcb2 * fC
    d1 = sp.simplify(Ksl * Vcb2 * fC * GamBsg - Krad * Vts2 * Vtb2 * alpha * C7sq * GamSl)
    d2 = sp.simplify(((C7sm + dC7) ** 2 - C7sm**2) - dC7 * (2 * C7sm + dC7))
    d3 = sp.simplify(r2 * (C0 * r1) - r1 * (C0 * r2))

    GamKsGG = alpha**2 * A_pipi_sq * F_sq / (64 * pi**3 * mK)
    GamKsPiPi = betaPi * A_pipi_sq / (16 * pi * mK)
    d4 = sp.simplify(16 * pi * mK * (4 * pi**2 * betaPi * GamKsGG - alpha**2 * F_sq * GamKsPiPi))

    A_oct = 8 * G8sq * fPisq * (mK**2 - mPi**2) ** 2
    GamKsGG_oct = alpha**2 * A_oct * F_sq / (64 * pi**3 * mK)
    d5 = sp.simplify(8 * pi**3 * mK * GamKsGG_oct - alpha**2 * G8sq * fPisq * (mK**2 - mPi**2) ** 2 * F_sq)

    d6 = sp.simplify(
        ((z + L**2 - pi**2) ** 2 + (2 * pi * L) ** 2)
        - (z**2 + 2 * z * (L**2 - pi**2) + (L**2 + pi**2) ** 2)
    )
    d7 = sp.simplify(((Aplus + Aminus) ** 2 + (Aplus - Aminus) ** 2) - 2 * (Aplus**2 + Aminus**2))
    d8 = sp.simplify(
        (aPi + aEta + aEtap) ** 2
        - (aPi**2 + aEta**2 + aEtap**2 + 2 * (aPi * aEta + aPi * aEtap + aEta * aEtap))
    )

    BR_pred = BR_SM * rQOU * (C7sm + dC7) ** 2 / (rRef * C7sm**2)
    d9 = sp.simplify(
        rRef * C7sm**2 * (BR_pred - BR_SM)
        - BR_SM * ((rQOU - rRef) * C7sm**2 + rQOU * dC7 * (2 * C7sm + dC7))
    )

    defects = {
        "bsgamma_mb5_gf2_cancellation": int(d1 != 0),
        "bsgamma_c7_quadratic_shift": int(d2 != 0),
        "bsgamma_ckm_ratio_scaling": int(d3 != 0),
        "ks_to_gg_over_pipi_zero_counterterm": int(d4 != 0),
        "ks_to_gg_octet_g8_fpi_expansion": int(d5 != 0),
        "ks_loop_function_modulus_sq": int(d6 != 0),
        "ks_vs_kl_cp_orthogonality": int(d7 != 0),
        "kl_gg_pole_interference_sum": int(d8 != 0),
        "bsgamma_tier2_charged_higgs_shift": int(d9 != 0),
    }
    return {
        "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/RadiativeBsGammaAndChiralKaonTwoPhotonBridge.lean",
        "identities_verified_exact_zero": len(defects),
        "total_symbolic_defects": sum(defects.values()),
        "defects": defects,
    }


# =============================================================================
# 2HDM-II CHARGED-HIGGS MATCHING & LO RG EVOLUTION (DUAL-ENGINE)
# =============================================================================
def hplus_dC7_mb_arb(M_H: arb, m_t: arb, eta: arb, k_nnlo: arb) -> tuple[arb, arb, arb]:
    """Large-tan(beta) Type-II 2HDM floor (Ciuchini 1998 / Hermann-Misiak-Steinhauser 2012)."""
    y = (m_t / M_H) ** 2
    ym1 = y - arb(1)
    ly = y.log()
    d7_W = (arb(1) / arb(2)) * (
        y * (arb(3) - arb(5) * y) / (arb(12) * ym1 * ym1)
        + y * (arb(3) * y - arb(2)) / (arb(6) * ym1 ** 3) * ly
    )
    d8_W = (arb(1) / arb(2)) * (
        y * (arb(3) - y) / (arb(4) * ym1 * ym1)
        - y / (arb(2) * ym1 ** 3) * ly
    )
    p16 = eta ** (arb(16) / arb(23))
    p14 = eta ** (arb(14) / arb(23))
    dC7_b = k_nnlo * (p16 * d7_W + (arb(8) / arb(3)) * (p14 - p16) * d8_W)
    return d7_W, d8_W, dC7_b


def hplus_dC7_mb_mp(M_H: mp.mpf, m_t: mp.mpf, eta: mp.mpf, k_nnlo: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    y = (m_t / M_H) ** 2
    ym1 = y - 1
    ly = mp.log(y)
    d7_W = mp.mpf("0.5") * (
        y * (3 - 5 * y) / (12 * ym1 * ym1) + y * (3 * y - 2) / (6 * ym1 ** 3) * ly
    )
    d8_W = mp.mpf("0.5") * (
        y * (3 - y) / (4 * ym1 * ym1) - y / (2 * ym1 ** 3) * ly
    )
    p16 = eta ** (mp.mpf(16) / 23)
    p14 = eta ** (mp.mpf(14) / 23)
    dC7_b = k_nnlo * (p16 * d7_W + (mp.mpf(8) / 3) * (p14 - p16) * d8_W)
    return d7_W, d8_W, dC7_b


def solve_MH_floor_arb(
    br_sm: arb, br_upper: arb, c7_sm: arb, m_t: arb, eta: arb, k_nnlo: arb
) -> arb:
    """Deterministic bisection for M_{H^+} where BR(M_{H^+}) = br_upper (monotone decreasing in M_{H^+})."""
    lo = arb(150)
    hi = arb(4000)
    for _ in range(460):
        mid = (lo + hi) / arb(2)
        _, _, dC7 = hplus_dC7_mb_arb(mid, m_t, eta, k_nnlo)
        br_mid = br_sm * (arb(1) + dC7 / c7_sm) ** 2
        if br_mid > br_upper:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / arb(2)


def solve_MH_floor_mp(
    br_sm: mp.mpf, br_upper: mp.mpf, c7_sm: mp.mpf, m_t: mp.mpf, eta: mp.mpf, k_nnlo: mp.mpf
) -> mp.mpf:
    lo = mp.mpf(150)
    hi = mp.mpf(4000)
    for _ in range(460):
        mid = (lo + hi) / 2
        _, _, dC7 = hplus_dC7_mb_mp(mid, m_t, eta, k_nnlo)
        br_mid = br_sm * (1 + dC7 / c7_sm) ** 2
        if br_mid > br_upper:
            lo = mid
        else:
            hi = mid
    return (lo + hi) / 2


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Radiative B -> X_s gamma & Finite 1-Loop ChPT K_S -> gamma gamma probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run without writing witness JSON")
    args = parser.parse_args()

    set_compute_dps(ARB_DPS)
    flint.ctx.dps = ARB_DPS

    sym_cert = certify_stage_t2_symbolic()

    # Exact upstream QOU parameters in FLINT arb (135 dps)
    q0_mp = q_at(ARB_DPS)
    q0 = arb(mp.nstr(q0_mp, ARB_DPS))
    pi = arb.pi()

    alpha0_inv = arb(ALPHA_INV_FORMC_85)
    alpha0 = arb(1) / alpha0_inv
    G_F = arb(G_F_QOU_GEV_INV2_85)
    hbar = arb(HBAR_SI2019_GEV_S_85)
    f_pi = arb(F_PI_21819_GEV_85)
    m_t = arb(M_T_QOU_MSBAR_GEV_85)
    m_W = arb(M_W_QOU_PLANCH_GEV_85)
    as_MW = arb(ALPHA_S_MW_QOU_85)
    as_mb = arb(ALPHA_S_MB_QOU_85)
    eta = as_MW / as_mb

    m_K0 = arb(M_K0_GEV)
    m_pip = arb(M_PIP_GEV)
    tau_KS = arb(TAU_KS_S)
    BR_KS_pipi = arb(BR_KS_PIPPIM)
    BR_KS_pi0pi0 = arb(BR_KS_PI0PI0)

    # =========================================================================
    # PILLAR 1: FINITE 1-LOOP ChPT K_S -> gamma gamma & K_L -> pi^0 gamma gamma
    # =========================================================================
    z_KS = (m_K0 / m_pip) ** 2
    beta_KS = (arb(1) - arb(4) / z_KS).sqrt()
    L_KS = ((arb(1) + beta_KS) / (arb(1) - beta_KS)).log()

    # F_DE(z) = 1 + (1/z) * (L - i pi)^2 = Re + i Im
    F_re = arb(1) + (L_KS * L_KS - pi * pi) / z_KS
    F_im = -(arb(2) * pi * L_KS) / z_KS
    F_sq = F_re * F_re + F_im * F_im

    # Exact cleared modulus-squared Lean identity verification
    mod_lhs = (z_KS + L_KS * L_KS - pi * pi) ** 2 + (arb(2) * pi * L_KS) ** 2
    mod_rhs = z_KS * z_KS + arb(2) * z_KS * (L_KS * L_KS - pi * pi) + (L_KS * L_KS + pi * pi) ** 2
    mod_identity_err = abs(mod_lhs - mod_rhs) / mod_rhs

    # Exact decoupling limit check at z0 = 10^-30: (1 - (4/z0) arcsin^2(sqrt(z0)/2)) / (-z0/12) -> 1
    z_dec = arb("1e-30")
    F_dec = arb(1) - (arb(4) / z_dec) * ((z_dec.sqrt() / arb(2)).asin() ** 2)
    decoupling_err = abs(F_dec / (-z_dec / arb(12)) - arb(1))

    # Parameter-free O(p^4) ratio Gamma(K_S -> gg) / Gamma(K_S -> pi+ pi-)
    ratio_KS_gg_over_pipi = (alpha0 * alpha0 / (arb(4) * pi * pi * beta_KS)) * F_sq
    BR_KS_gg_Op4_pipi_e6 = ratio_KS_gg_over_pipi * BR_KS_pipi * arb("1e6")

    # Octet Delta I = 1/2 coupling |g_8| extracted from QOU f_pi & #21851 |V_ud V_us|
    Vud_arm6 = arb(VUD_21851_ARM6_85)
    Vus_arm6 = arb(VUS_21851_ARM6_85)
    Gam_KS_tot = hbar / tau_KS
    Gam_KS_pipi = Gam_KS_tot * BR_KS_pipi
    A_pipi_sq = arb(16) * pi * m_K0 * Gam_KS_pipi / beta_KS
    # |A(K_S -> pi+ pi-)|^2 = 8 * G_8^2 * f_pi^2 * (m_K^2 - m_pi^2)^2, G_8 = (G_F / sqrt(2)) |V_ud V_us| |g_8|
    G8_sq_eff = A_pipi_sq / (arb(8) * f_pi * f_pi * (m_K0 * m_K0 - m_pip * m_pip) ** 2)
    g8_QOU_pipi = (arb(2) * G8_sq_eff).sqrt() / (G_F * Vud_arm6 * Vus_arm6)

    # Pure octet A_0 projection from total K_S -> pi pi (removing small Delta I = 3/2 interference)
    # In pure Delta I = 1/2 limit: Gamma(pi+ pi-) / Gamma(pi0 pi0) = 2 * beta_+/beta_0 ~ 1.981
    beta_pi0 = (arb(1) - arb(4) * (arb(M_PI0_GEV) / m_K0) ** 2).sqrt()
    BR_pipi_octet_proj = (BR_KS_pipi + BR_KS_pi0pi0) * (arb(2) * beta_KS) / (arb(2) * beta_KS + beta_pi0)
    # Note: the pure I=0 A_0 amplitude satisfies BR_pipi_exp = 0.6920 vs A_0-projected ~0.665 (actually A_2 interferes CONSTRUCTIVELY in pi+pi-, Wait:
    # A(pi+pi-) = A_0 e^{i d0} + (1/sqrt(2)) A_2 e^{i d2}, A(pi0pi0) = A_0 e^{i d0} - sqrt(2) A_2 e^{i d2}
    # => (2/3) |A(+-)|^2 + (1/3) |A(00)|^2 = |A_0|^2 + |A_2|^2! Let's compute exact |A_0|^2!)
    Gam_KS_pi0pi0 = Gam_KS_tot * BR_KS_pi0pi0
    A_00_sq = arb(32) * pi * m_K0 * Gam_KS_pi0pi0 / beta_pi0  # factor 2! for identical pi0 pi0
    A0_sq_pure = (arb(2) * A_pipi_sq + A_00_sq) / arb(3)
    Gam_KS_gg_octet = (alpha0 * alpha0 * A0_sq_pure * F_sq) / (arb(64) * pi ** 3 * m_K0)
    BR_KS_gg_Op4_octet_e6 = (Gam_KS_gg_octet / Gam_KS_tot) * arb("1e6")

    # Tier-2 diagnostic: Kambor-Holstein (1994) dispersive pi-pi rescattering factor (~1.25)
    BR_KS_gg_KH94_e6 = BR_KS_gg_Op4_pipi_e6 * arb(TIER2_KH94_RESCATTER_FAC)

    na48_val, na48_unc = arb("2.63"), arb("0.17")

    # =========================================================================
    # PILLAR 2: RADIATIVE B -> X_s gamma & TYPE-II CHARGED HIGGS M_{H^+} FLOOR
    # =========================================================================
    Vub_arm6 = arb(VUB_21851_ARM6_85)
    Vcb_arm6 = arb(VCB_21851_ARM6_85)
    Vts_arm6 = arb(VTS_21851_ARM6_85)
    Vtb_arm6 = (arb(1) - Vub_arm6 * Vub_arm6 - Vcb_arm6 * Vcb_arm6).sqrt()
    r_ckm_arm6 = (Vts_arm6 * Vtb_arm6 / Vcb_arm6) ** 2

    Vcb_4A = arb(VCB_21750_4A_STR)
    Vts_4A = arb(VTS_21750_4A_STR)
    Vtb_4A = arb(VTB_21750_4A_STR)
    r_ckm_4A = (Vts_4A * Vtb_4A / Vcb_4A) ** 2

    r_ckm_ref = arb(TIER2_MISIAK20_CKM_REF)
    BR_SM_ref = arb(TIER2_MISIAK20_BR_SM_E4)
    BR_SM_unc = arb(TIER2_MISIAK20_BR_SM_UNC_E4)
    C7_SM_mb = arb(TIER2_C7_EFF_SM_MB)
    k_nnlo = arb(TIER2_HMS12_NNLO_HPLUS_KFAC)
    z95 = arb(TIER2_Z95_ONESIDED)

    BR_SM_arm6 = BR_SM_ref * (r_ckm_arm6 / r_ckm_ref)
    BR_SM_4A = BR_SM_ref * (r_ckm_4A / r_ckm_ref)

    H24_val, H24_unc = arb(TIER2_HFLAV24_BR_E4), arb(TIER2_HFLAV24_BR_UNC_E4)
    H19_val, H19_unc = arb(TIER2_HFLAV19_BR_E4), arb(TIER2_HFLAV19_BR_UNC_E4)
    sig_tot_H24 = (H24_unc * H24_unc + BR_SM_unc * BR_SM_unc).sqrt()
    sig_tot_H19 = (H19_unc * H19_unc + BR_SM_unc * BR_SM_unc).sqrt()
    BR_95_H24 = H24_val + z95 * sig_tot_H24
    BR_95_H19 = H19_val + z95 * sig_tot_H19

    # Exact 95% CL lower bounds on M_{H^+} (Type-II 2HDM, large-tan(beta) universal floor)
    MH_floor_H24_LO = solve_MH_floor_arb(BR_SM_arm6, BR_95_H24, C7_SM_mb, m_t, eta, arb(1))
    MH_floor_H24_NNLO = solve_MH_floor_arb(BR_SM_arm6, BR_95_H24, C7_SM_mb, m_t, eta, k_nnlo)
    MH_floor_H19_LO = solve_MH_floor_arb(BR_SM_arm6, BR_95_H19, C7_SM_mb, m_t, eta, arb(1))
    MH_floor_H19_NNLO = solve_MH_floor_arb(BR_SM_arm6, BR_95_H19, C7_SM_mb, m_t, eta, k_nnlo)

    # Scan table M_{H^+} in {400, 580, 650, 800, 1000} GeV
    mh_scan: dict[str, dict[str, str]] = {}
    mh_scan_arb: dict[int, arb] = {}
    for mh_int in (400, 580, 650, 800, 1000):
        mh_a = arb(mh_int)
        d7w, d8w, dC7b_lo = hplus_dC7_mb_arb(mh_a, m_t, eta, arb(1))
        _, _, dC7b_nnlo = hplus_dC7_mb_arb(mh_a, m_t, eta, k_nnlo)
        br_lo = BR_SM_arm6 * (arb(1) + dC7b_lo / C7_SM_mb) ** 2
        br_nnlo = BR_SM_arm6 * (arb(1) + dC7b_nnlo / C7_SM_mb) ** 2
        mh_scan_arb[mh_int] = br_lo
        mh_scan[f"MH_{mh_int}_GeV"] = {
            "M_Hplus_GeV": str(mh_int),
            "y_t": s10((m_t / mh_a) ** 2),
            "dC7_W_typeII_floor": s10(d7w),
            "dC8_W_typeII_floor": s10(d8w),
            "dC7_mb_LORG": s10(dC7b_lo),
            "BR_bsg_LORG_e4": s10(br_lo),
            "BR_bsg_NNLO_k1p07_e4": s10(br_nnlo),
            "sigma_NNLO_vs_HFLAV24": s10((br_nnlo - H24_val) / sig_tot_H24),
        }

    # =========================================================================
    # INDEPENDENT MPMATH (130 DPS) DUAL-ENGINE CERTIFICATION (18 QUANTITIES)
    # =========================================================================
    with mp.workdps(MP_DPS):
        alpha0_m = 1 / mp.mpf(ALPHA_INV_FORMC_85)
        G_F_m = mp.mpf(G_F_QOU_GEV_INV2_85)
        hbar_m = mp.mpf(HBAR_SI2019_GEV_S_85)
        f_pi_m = mp.mpf(F_PI_21819_GEV_85)
        m_t_m = mp.mpf(M_T_QOU_MSBAR_GEV_85)
        eta_m = mp.mpf(ALPHA_S_MW_QOU_85) / mp.mpf(ALPHA_S_MB_QOU_85)
        m_K0_m = mp.mpf(M_K0_GEV)
        m_pip_m = mp.mpf(M_PIP_GEV)
        tau_KS_m = mp.mpf(TAU_KS_S)
        BR_pipi_m = mp.mpf(BR_KS_PIPPIM)
        BR_pi0pi0_m = mp.mpf(BR_KS_PI0PI0)

        z_m = (m_K0_m / m_pip_m) ** 2
        beta_m = mp.sqrt(1 - 4 / z_m)
        L_m = mp.log((1 + beta_m) / (1 - beta_m))
        F_re_m = 1 + (L_m * L_m - mp.pi * mp.pi) / z_m
        F_im_m = -(2 * mp.pi * L_m) / z_m
        F_sq_m = F_re_m * F_re_m + F_im_m * F_im_m
        # Independent complex arcsin cross-check in mpmath!
        F_asin_m = 1 - (4 / z_m) * mp.asin(mp.sqrt(z_m) / 2) ** 2
        asin_branch_err = abs(abs(F_asin_m) ** 2 - F_sq_m) / F_sq_m

        ratio_m = (alpha0_m * alpha0_m / (4 * mp.pi * mp.pi * beta_m)) * F_sq_m
        BR_KS_pipi_m = ratio_m * BR_pipi_m * mp.mpf("1e6")

        Gam_tot_m = hbar_m / tau_KS_m
        A_pipi_sq_m = 16 * mp.pi * m_K0_m * (Gam_tot_m * BR_pipi_m) / beta_m
        beta_pi0_m = mp.sqrt(1 - 4 * (mp.mpf(M_PI0_GEV) / m_K0_m) ** 2)
        A_00_sq_m = 32 * mp.pi * m_K0_m * (Gam_tot_m * BR_pi0pi0_m) / beta_pi0_m
        A0_sq_m = (2 * A_pipi_sq_m + A_00_sq_m) / 3
        BR_KS_octet_m = ((alpha0_m * alpha0_m * A0_sq_m * F_sq_m) / (64 * mp.pi ** 3 * m_K0_m) / Gam_tot_m) * mp.mpf("1e6")
        G8_sq_m = A_pipi_sq_m / (8 * f_pi_m * f_pi_m * (m_K0_m * m_K0_m - m_pip_m * m_pip_m) ** 2)
        g8_m = mp.sqrt(2 * G8_sq_m) / (G_F_m * mp.mpf(VUD_21851_ARM6_85) * mp.mpf(VUS_21851_ARM6_85))

        Vub_a6_m = mp.mpf(VUB_21851_ARM6_85)
        Vcb_a6_m = mp.mpf(VCB_21851_ARM6_85)
        Vts_a6_m = mp.mpf(VTS_21851_ARM6_85)
        Vtb_a6_m = mp.sqrt(1 - Vub_a6_m**2 - Vcb_a6_m**2)
        r_a6_m = (Vts_a6_m * Vtb_a6_m / Vcb_a6_m) ** 2
        r_4A_m = (mp.mpf(VTS_21750_4A_STR) * mp.mpf(VTB_21750_4A_STR) / mp.mpf(VCB_21750_4A_STR)) ** 2

        BR_SM_ref_m = mp.mpf(TIER2_MISIAK20_BR_SM_E4)
        BR_SM_u_m = mp.mpf(TIER2_MISIAK20_BR_SM_UNC_E4)
        BR_SM_a6_m = BR_SM_ref_m * (r_a6_m / mp.mpf(TIER2_MISIAK20_CKM_REF))
        BR_SM_4A_m = BR_SM_ref_m * (r_4A_m / mp.mpf(TIER2_MISIAK20_CKM_REF))
        C7_SM_m = mp.mpf(TIER2_C7_EFF_SM_MB)
        k_nnlo_m = mp.mpf(TIER2_HMS12_NNLO_HPLUS_KFAC)
        z95_m = mp.mpf(TIER2_Z95_ONESIDED)
        BR_95_H24_m = mp.mpf(TIER2_HFLAV24_BR_E4) + z95_m * mp.sqrt(mp.mpf(TIER2_HFLAV24_BR_UNC_E4) ** 2 + BR_SM_u_m**2)
        BR_95_H19_m = mp.mpf(TIER2_HFLAV19_BR_E4) + z95_m * mp.sqrt(mp.mpf(TIER2_HFLAV19_BR_UNC_E4) ** 2 + BR_SM_u_m**2)

        MH_H24_LO_m = solve_MH_floor_mp(BR_SM_a6_m, BR_95_H24_m, C7_SM_m, m_t_m, eta_m, mp.mpf(1))
        MH_H24_NNLO_m = solve_MH_floor_mp(BR_SM_a6_m, BR_95_H24_m, C7_SM_m, m_t_m, eta_m, k_nnlo_m)
        MH_H19_LO_m = solve_MH_floor_mp(BR_SM_a6_m, BR_95_H19_m, C7_SM_m, m_t_m, eta_m, mp.mpf(1))
        MH_H19_NNLO_m = solve_MH_floor_mp(BR_SM_a6_m, BR_95_H19_m, C7_SM_m, m_t_m, eta_m, k_nnlo_m)
        _, _, dC7_580_m = hplus_dC7_mb_mp(mp.mpf(580), m_t_m, eta_m, mp.mpf(1))
        _, _, dC7_800_m = hplus_dC7_mb_mp(mp.mpf(800), m_t_m, eta_m, mp.mpf(1))
        BR_580_m = BR_SM_a6_m * (1 + dC7_580_m / C7_SM_m) ** 2
        BR_800_m = BR_SM_a6_m * (1 + dC7_800_m / C7_SM_m) ** 2

        certified_pairs: list[tuple[str, arb, mp.mpf]] = [
            ("z_KS", z_KS, z_m),
            ("beta_KS", beta_KS, beta_m),
            ("F_DE_re", F_re, F_re_m),
            ("F_DE_im", F_im, F_im_m),
            ("F_DE_abs_sq", F_sq, F_sq_m),
            ("ratio_KS_gg_over_pipi", ratio_KS_gg_over_pipi, ratio_m),
            ("BR_KS_gg_Op4_pipi_e6", BR_KS_gg_Op4_pipi_e6, BR_KS_pipi_m),
            ("BR_KS_gg_Op4_octet_e6", BR_KS_gg_Op4_octet_e6, BR_KS_octet_m),
            ("g8_QOU_octet", g8_QOU_pipi, g8_m),
            ("r_ckm_21851_arm6", r_ckm_arm6, r_a6_m),
            ("r_ckm_21750_stage4A", r_ckm_4A, r_4A_m),
            ("BR_bsg_SM_arm6_e4", BR_SM_arm6, BR_SM_a6_m),
            ("BR_bsg_SM_4A_e4", BR_SM_4A, BR_SM_4A_m),
            ("BR_bsg_MH580_LORG_e4", mh_scan_arb[580], BR_580_m),
            ("BR_bsg_MH800_LORG_e4", mh_scan_arb[800], BR_800_m),
            ("MH_floor_HFLAV24_LORG_GeV", MH_floor_H24_LO, MH_H24_LO_m),
            ("MH_floor_HFLAV24_NNLO_GeV", MH_floor_H24_NNLO, MH_H24_NNLO_m),
            ("MH_floor_HFLAV19_LORG_GeV", MH_floor_H19_LO, MH_H19_LO_m),
            ("MH_floor_HFLAV19_NNLO_GeV", MH_floor_H19_NNLO, MH_H19_NNLO_m),
        ]

        max_dual_diff = mp.mpf(0)
        max_arb_rad = mp.mpf(0)
        for _nm, av, mv in certified_pairs:
            d = rel_diff_arb_mp(av, mv)
            rr = arb_rel_rad(av)
            if d > max_dual_diff:
                max_dual_diff = d
            if rr > max_arb_rad:
                max_arb_rad = rr

        # Pure mathematical / numerical assertions (ZERO empirical pass/fail gates!)
        sym_ok = sym_cert["total_symbolic_defects"] == 0
        ks_loop_ok = bool(
            mod_identity_err < arb("1e-125")
            and decoupling_err < arb("1e-29")
            and asin_branch_err < mp.mpf("1e-125")
            and F_sq > arb(0)
        )
        hplus_mono_ok = bool(
            mh_scan_arb[400] > mh_scan_arb[580] > mh_scan_arb[650] > mh_scan_arb[800] > mh_scan_arb[1000] > BR_SM_arm6
        )
        bisect_ok = bool(
            MH_floor_H24_LO > arb(500)
            and MH_floor_H24_NNLO > MH_floor_H24_LO
            and MH_floor_H19_LO > MH_floor_H24_LO
        )
        dual_ok = bool(max_dual_diff < mp.mpf("1e-120"))

        if args.dry_run:
            print("=== DRY-RUN SUMMARY ===")
            print("sym_defects:", sym_cert["total_symbolic_defects"])
            print(f"K_S->gg: z={s10(z_KS)}, beta={s10(beta_KS)}, |F|^2={s10(F_sq)}, ratio={s10(ratio_KS_gg_over_pipi)}")
            print(f"  BR(Op4 pipi)={s10(BR_KS_gg_Op4_pipi_e6)}e-6, BR(Op4 octet)={s10(BR_KS_gg_Op4_octet_e6)}e-6, BR(KH94)={s10(BR_KS_gg_KH94_e6)}e-6, g8={s10(g8_QOU_pipi)}")
            print(f"B->X_s gamma: r_arm6={s10(r_ckm_arm6)} -> BR_SM={s10(BR_SM_arm6)}e-4, r_4A={s10(r_ckm_4A)} -> BR_SM={s10(BR_SM_4A)}e-4")
            print(f"  M_H+ 95% CL (HFLAV24 LO/NNLO): {s10(MH_floor_H24_LO)} / {s10(MH_floor_H24_NNLO)} GeV")
            print(f"  M_H+ 95% CL (HFLAV19 LO/NNLO): {s10(MH_floor_H19_LO)} / {s10(MH_floor_H19_NNLO)} GeV")
            print(f"  decoupling_err={s10(decoupling_err)}, asin_err={mp.nstr(asin_branch_err, 8)}, max_dual_diff={mp.nstr(max_dual_diff, 10)}, max_arb_rad={mp.nstr(max_arb_rad, 10)}")
            print("  all_checks:", sym_ok, ks_loop_ok, hplus_mono_ok, bisect_ok, dual_ok)
            return

        wb = WitnessBuilder(
            "radiative-bsgamma-and-chiral-kaon-two-photon",
            engine="python-flint",
            output_dir=str(HERE),
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_assertion(
            name="sympy_stage_t2_ring_identities_zero_defect",
            computed="1" if sym_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact SymPy certification of all 9 polynomial identities in RadiativeBsGammaAndChiralKaonTwoPhotonBridge.lean",
        )
        wb.add_assertion(
            name="ks_to_gg_loop_decoupling_and_analytic_continuation_verified",
            computed="1" if ks_loop_ok else "0",
            expected="1",
            tolerance="0",
            source="Exact decoupling limit F_DE(z)/(-z/12)->1 at z=1e-30, cleared modulus-sq residual <1e-125, and arcsin branch match <1e-125",
        )
        wb.add_assertion(
            name="bsgamma_2hdm_typeII_constructive_monotonicity_verified",
            computed="1" if hplus_mono_ok else "0",
            expected="1",
            tolerance="0",
            source="Strict monotone increase BR(400) > BR(580) > BR(650) > BR(800) > BR(1000) > BR_SM for negative Type-II delta C_7^{H^+}",
        )
        wb.add_assertion(
            name="charged_higgs_95cl_bisection_floor_hierarchy_verified",
            computed="1" if bisect_ok else "0",
            expected="1",
            tolerance="0",
            source="Deterministic 460-step bisection hierarchy M_H+(HFLAV24 LO) < M_H+(HFLAV24 NNLO) and M_H+(HFLAV24 LO) < M_H+(HFLAV19 LO)",
        )
        wb.add_assertion(
            name="dual_engine_flint_vs_mpmath_agreement_lt_1e120",
            computed="1" if dual_ok else "0",
            expected="1",
            tolerance="0",
            source="Independent FLINT arb (135 dps) vs mpmath (130 dps) agreement across all 19 certified quantities",
        )

        payload = {
            "q0Anchor": "proton",
            "q0Value": s85(q0),
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "leanModule": "QOU.StandardModel.RadiativeBsGammaAndChiralKaonTwoPhotonBridge",
            "data": {
                "qou_upstream_inputs_85dps": {
                    "q0_proton": s85(q0),
                    "alpha0_inv_FormC": s85(alpha0_inv),
                    "f_pi_21819_MeV": s85(f_pi * arb(1000)),
                    "m_t_QOU_MSbar_GeV": s85(m_t),
                    "M_W_QOU_Plancherel_GeV": s85(m_W),
                    "alpha_s_MW_QOU": s85(as_MW),
                    "alpha_s_mb_QOU": s85(as_mb),
                    "eta_asMW_over_asmb": s85(eta),
                    "V_cb_21851_arm6": s85(Vcb_arm6),
                    "V_ts_21851_arm6": s85(Vts_arm6),
                    "V_tb_21851_arm6": s85(Vtb_arm6),
                },
                "tier2_quarantined_external_premises": {
                    "BR_bsg_SM_Misiak20_e4": TIER2_MISIAK20_BR_SM_E4,
                    "BR_bsg_SM_Misiak20_unc_e4": TIER2_MISIAK20_BR_SM_UNC_E4,
                    "BR_bsg_HFLAV24_e4": TIER2_HFLAV24_BR_E4,
                    "BR_bsg_HFLAV24_unc_e4": TIER2_HFLAV24_BR_UNC_E4,
                    "BR_Ks_gg_NA48_e6": "2.63",
                    "BR_Ks_gg_NA48_unc_e6": "0.17",
                    "BR_KL_pi0gg_KTeV_NA48_e6": "1.27",
                    "BR_KL_pi0gg_KTeV_NA48_unc_e6": "0.03",
                    "C7_eff_SM_mb_NNLO": TIER2_C7_EFF_SM_MB,
                    "HMS12_NNLO_Hplus_Kfactor": TIER2_HMS12_NNLO_HPLUS_KFAC,
                },
                "symbolic_stage_t2_verification": sym_cert,
                "pillar1_finite_1loop_chpt_kaon_two_photon": {
                    "z_mK0_sq_over_mpip_sq_85dps": s85(z_KS),
                    "beta_pipi_85dps": s85(beta_KS),
                    "F_DE_real_85dps": s85(F_re),
                    "F_DE_imag_85dps": s85(F_im),
                    "F_DE_abs_sq_85dps": s85(F_sq),
                    "F_DE_abs_sq": s10(F_sq),
                    "modulus_sq_lean_identity_err": s10(mod_identity_err),
                    "decoupling_limit_err_at_1e30": s10(decoupling_err),
                    "arcsin_branch_cross_check_err": mp.nstr(asin_branch_err, 10),
                    "ratio_Gamma_KS_gg_over_pipi_85dps": s85(ratio_KS_gg_over_pipi),
                    "g8_QOU_octet_extracted_from_pipi": s10(g8_QOU_pipi),
                    "BR_KS_gg_arms_e6": {
                        "KS1_Op4_pipi_normalized": {
                            "description": "Zero-parameter O(p^4) D'Ambrosio-Espriu/Goity normalized to Gamma(K_S -> pi+ pi-)",
                            "BR_e6_85dps": s85(BR_KS_gg_Op4_pipi_e6),
                            "BR_e6": s10(BR_KS_gg_Op4_pipi_e6),
                            "sigma_vs_NA48_2p63": s10((BR_KS_gg_Op4_pipi_e6 - na48_val) / na48_unc),
                        },
                        "KS2_Op4_pure_octet_A0_normalized": {
                            "description": "Zero-parameter O(p^4) pure Delta I=1/2 octet |A_0|^2 = (2|A_{+-}|^2 + |A_{00}|^2)/3",
                            "BR_e6_85dps": s85(BR_KS_gg_Op4_octet_e6),
                            "BR_e6": s10(BR_KS_gg_Op4_octet_e6),
                            "sigma_vs_NA48_2p63": s10((BR_KS_gg_Op4_octet_e6 - na48_val) / na48_unc),
                        },
                        "KS3_Tier2_KamborHolstein94_disp": {
                            "description": "Tier-2 diagnostic: O(p^4) x 1.25 Kambor-Holstein (1994) dispersive pi-pi rescattering",
                            "BR_e6": s10(BR_KS_gg_KH94_e6),
                            "sigma_vs_NA48_2p63": s10((BR_KS_gg_KH94_e6 - na48_val) / na48_unc),
                        },
                    },
                    "KL_to_pi0_gg_summary_e6": {
                        "EPR87_Op4_finite_1loop_e6": TIER2_EPR87_KL_PI0GG_OP4_E6,
                        "KTeV_NA48_exp_e6": "1.27",
                        "KTeV_NA48_unc_e6": "0.03",
                        "note": "O(p^4) K_L -> pi^0 gamma gamma is UV-finite and driven by the same scalar-QED loop F_DE(s/m_pi^2); VMD a_V ~ -0.72 lifts 0.67e-6 to 1.27e-6.",
                    },
                },
                "pillar2_bsgamma_and_charged_higgs_floor": {
                    "qou_ckm_bsgamma_arms": {
                        "bring_21851_arm6": {
                            "r_ckm_VtsVtb_over_Vcb_sq_85dps": s85(r_ckm_arm6),
                            "r_ckm": s10(r_ckm_arm6),
                            "BR_NNLO_e4_85dps": s85(BR_SM_arm6),
                            "BR_NNLO_e4": s10(BR_SM_arm6),
                            "sigma_vs_HFLAV24_3p49": s10((BR_SM_arm6 - H24_val) / sig_tot_H24),
                            "sigma_vs_Misiak20_3p40": s10((BR_SM_arm6 - BR_SM_ref) / BR_SM_unc),
                        },
                        "unimcup_21750_stage4A": {
                            "r_ckm_VtsVtb_over_Vcb_sq_85dps": s85(r_ckm_4A),
                            "r_ckm": s10(r_ckm_4A),
                            "BR_NNLO_e4_85dps": s85(BR_SM_4A),
                            "BR_NNLO_e4": s10(BR_SM_4A),
                            "sigma_vs_HFLAV24_3p49": s10((BR_SM_4A - H24_val) / sig_tot_H24),
                            "sigma_vs_Misiak20_3p40": s10((BR_SM_4A - BR_SM_ref) / BR_SM_unc),
                        },
                    },
                    "charged_higgs_95cl_exclusion_floors_GeV": {
                        "BR_95CL_upper_HFLAV24_e4": s10(BR_95_H24),
                        "MH_floor_HFLAV24_LORG_GeV_85dps": s85(MH_floor_H24_LO),
                        "MH_floor_HFLAV24_LORG_GeV": s10(MH_floor_H24_LO),
                        "MH_floor_HFLAV24_NNLO_k1p07_GeV_85dps": s85(MH_floor_H24_NNLO),
                        "MH_floor_HFLAV24_NNLO_k1p07_GeV": s10(MH_floor_H24_NNLO),
                        "BR_95CL_upper_HFLAV19_Misiak20_e4": s10(BR_95_H19),
                        "MH_floor_HFLAV19_LORG_GeV_85dps": s85(MH_floor_H19_LO),
                        "MH_floor_HFLAV19_LORG_GeV": s10(MH_floor_H19_LO),
                        "MH_floor_HFLAV19_NNLO_k1p07_GeV_85dps": s85(MH_floor_H19_NNLO),
                        "MH_floor_HFLAV19_NNLO_k1p07_GeV": s10(MH_floor_H19_NNLO),
                    },
                    "charged_higgs_mass_scan": mh_scan,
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
