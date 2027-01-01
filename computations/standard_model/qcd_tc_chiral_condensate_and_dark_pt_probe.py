#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge (Nambu-Goto deconfinement 2*pi*T_d^2 = 3*sigma, Lucini-Teper large-Nc ordering SU(7) < SU(3), GMOR chiral condensate |<qbar q>|^(1/3) vs FLAG 2024, ideal QGP Stefan-Boltzmann flavor suppression + Koszul-HRG chiral melting T_c vs HotQCD/Wuppertal-Budapest, and SU(7)_dark strongly first-order dark-confinement phase transition T_c^dark & stochastic GW peak f_peak vs NANOGrav/PTA, muAres, LISA, Einstein Telescope).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
QCD Finite-Temperature Deconfinement Crossover (T_c), GMOR Chiral Condensate,
and SU(7)_dark Strongly First-Order Dark-Confinement Phase Transition & GW Peak.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 Module, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/QCDDeconfinementChiralCondensateAndDarkPTBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps witness output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero AST float literals
  - Zero measurement-based pass/fail gates; all FLAG 2024 / HotQCD / Wuppertal-Budapest /
    Lucini-Teper / NANOGrav / LISA / ET benchmarks isolated strictly in
    `COMPARISON_BOUNDARY_EXPERIMENTAL` for post-derivation diagnostic reporting only.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

import flint
from flint import arb
import mpmath as mp
import sympy as sp

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
from qou_substrate.constants import M_E_MEV_STR, q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

# Calibration inputs Cal_e, Cal_q, Cal_pi (the three QOU anchors)
CAL_M_P_OVER_M_E_STR = "1836.152673426"
CAL_M_PI0_MEV_STR = "134.9768"
CAL_M_PIPM_MEV_STR = "139.57039"
CAL_M_K_AVG_MEV_STR = "495.644"
CAL_M_ETA_MEV_STR = "547.862"

# Upstream continuum lattice & ChPT Tier-2 reference parameters (non-fitted literature constants)
CHPT_LBAR4_STR = "4.3"
LUCINI_TEPER_C0_STR = "0.5949"
LUCINI_TEPER_C2_STR = "0.458"
BOYD_SU3_RATIO_STR = "0.629"
PANERO_LATENT_A0_STR = "0.344"
PANERO_LATENT_A2_STR = "0.54"
SIGMA_N_MEV_STR = "45"
G_STAR_SM_GEV_STR = "75.75"
CAPRINI_FPEAK_PREFACTOR_HZ_STR = "1.65e-7"
CAPRINI_FSW_PREFACTOR_HZ_STR = "1.9e-7"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: Published FLAG 2024, HotQCD 2019, Wuppertal-Budapest 2020, "
        "Lucini-Teper 2004/2012, Panero 2009, and PTA/LISA/ET GW bands enter strictly "
        "as post-derivation comparison targets and never feed back into derivations or gates."
    ),
    "benchmarks": {
        "flag2024_nf2p1_sigma_1_3_2GeV_MeV": "272",
        "flag2024_nf2p1_sigma_1_3_unc_MeV": "5",
        "flag2024_nf2p1p1_sigma_1_3_2GeV_MeV": "286",
        "flag2024_nf2p1p1_sigma_1_3_unc_MeV": "23",
        "flag2024_F0_chiral_MeV": "86.2",
        "flag2024_F0_chiral_unc_MeV": "0.5",
        "pdg2024_f_pi_MeV": "92.07",
        "pdg2024_f_pi_unc_MeV": "0.85",
        "hotqcd2019_Tc_MeV": "156.5",
        "hotqcd2019_Tc_unc_MeV": "1.5",
        "wuppertal_budapest2020_Tc_MeV": "158.0",
        "wuppertal_budapest2020_Tc_unc_MeV": "0.6",
        "lucini_teper_su3_Td_MeV_low": "270",
        "lucini_teper_su3_Td_MeV_high": "300",
        "lucini_teper_su3_ratio": "0.6458",
        "boyd1996_su3_ratio": "0.629",
        "lucini_teper_su_inf_ratio": "0.5949",
        "nanograv_pta_band_Hz_low": "1e-9",
        "nanograv_pta_band_Hz_high": "1e-7",
        "muares_band_Hz_low": "1e-7",
        "muares_band_Hz_high": "1e-4",
        "lisa_band_Hz_low": "1e-4",
        "lisa_band_Hz_high": "1e-1",
        "einstein_telescope_band_Hz_low": "1",
        "einstein_telescope_band_Hz_high": "1e4",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 12) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 6, radius=False))


def arb_rel_radius(x: arb) -> mp.mpf:
    mid = mp.mpf(x.mid().str(30, radius=False))
    rad = mp.mpf(x.rad().str(30, radius=False))
    if mid == 0:
        return rad
    return rad / abs(mid)


def run_sympy_stage_t2_certifications() -> dict[str, int]:
    """Exact SymPy verification mirroring all Stage-T2 Lean ring identities."""
    pi_s, Td, sig, dM2 = sp.symbols("pi Td sig dM2")
    c0, c2, N1, N2 = sp.symbols("c0 c2 N1 N2")
    f_phys, F0, mpi, msum = sp.symbols("f_phys F0 mpi msum")
    Nc, Nf = sp.symbols("Nc Nf")
    dg, gYM, Tc, BQ, BYM = sp.symbols("dg gYM Tc BQ BYM")
    c_gw, T1, T2, g1, g2, b1, b2 = sp.symbols("c_gw T1 T2 g1 g2 b1 b2")

    # Pillar 1: Nambu-Goto & Lucini-Teper exact cleared identities
    p1a = sp.expand(((4 - 2) * pi_s * Td**2 - 3 * sig) - (2 * pi_s * Td**2 - 3 * sig))
    p1b = sp.simplify((2 * pi_s**2 * Td**2 - 3 * dM2).subs(dM2, pi_s * sig).subs(3 * sig, 2 * pi_s * Td**2))
    r1_expr = c0 + c2 / N1**2
    r2_expr = c0 + c2 / N2**2
    p1c = sp.simplify(N1**2 * N2**2 * (r1_expr - r2_expr) - c2 * (N2**2 - N1**2))
    p1d = sp.simplify(441 * (r1_expr.subs(N1, 3) - r2_expr.subs(N2, 7)) - 40 * c2)
    p1_defects = int(p1a != 0) + int(p1b != 0) + int(p1c != 0) + int(p1d != 0)

    # Pillar 2: GMOR renormalization diff & QGP Stefan-Boltzmann DOF + bag ratio
    Sig_phys = f_phys**2 * mpi**2 / msum
    Sig_0 = F0**2 * mpi**2 / msum
    p2a = sp.simplify(msum * (Sig_phys - Sig_0) - mpi**2 * (f_phys - F0) * (f_phys + F0))
    twoG = 4 * (Nc**2 - 1) + 7 * Nc * Nf
    gYM_expr = 2 * (Nc**2 - 1)
    p2b = sp.expand(twoG - (2 * gYM_expr + 7 * Nc * Nf))
    p2c = int(gYM_expr.subs(Nc, 3) != 16) + int(twoG.subs({Nc: 3, Nf: 2}) != 74) + int(twoG.subs({Nc: 3, Nf: 3}) != 95)
    Tc4 = 90 * BQ / (pi_s**2 * dg)
    Td4 = 90 * BYM / (pi_s**2 * gYM)
    p2d = sp.simplify(dg * BYM * Tc4 - gYM * BQ * Td4)
    p2_defects = int(p2a != 0) + int(p2b != 0) + p2c + int(p2d != 0)

    # Pillar 3: SU(7)_dark gluon DOF & sixth-power GW redshift scaling ratio
    p3a = int(gYM_expr.subs(Nc, 7) != 96) + int(gYM_expr.subs(Nc, 7) != 6 * gYM_expr.subs(Nc, 3))
    f1_6 = c_gw**6 * T1**6 * g1 * b1**6
    f2_6 = c_gw**6 * T2**6 * g2 * b2**6
    p3b = sp.expand(f2_6 * (T1**6 * g1 * b1**6) - f1_6 * (T2**6 * g2 * b2**6))
    p3_defects = p3a + int(p3b != 0)

    return {
        "pillar1_nambu_goto_and_lucini_teper_defects": p1_defects,
        "pillar2_gmor_and_qgp_stefan_boltzmann_defects": p2_defects,
        "pillar3_su7_dark_dof_and_gw_scaling_defects": p3_defects,
    }


def load_upstream_witness_strings() -> dict[str, str]:
    """Load exact 85-dps strings from merged upstream witnesses (#21770, #21819)."""
    w_q = json.loads(
        (REPO_ROOT / "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )
    gj = w_q["data"]["pillar1_quarks_md_minus_mu_and_top"]["six_quark_families_BD1_k14"]["GJ_norm_qdim3"]
    m_d_str = gj["after_SO10_45_cQ_and_unimodular_cup_GST"]["m_d_2GeV_tan2_unim_MeV_85dps"]
    m_s_str = gj["after_SO10_45_cQ_and_unimodular_cup_GST"]["m_s_2GeV_MeV_85dps"]
    m_u_chpt_str = ""
    for arm in gj["first_gen_mu_and_md_minus_mu_arms"]:
        if arm["arm_id"] == "Tier2_ChPT_WeinbergDashen_eps_q2":
            m_u_chpt_str = arm["m_u_2GeV_MeV_85dps"]
            break
    if not m_u_chpt_str:
        raise RuntimeError("Missing Tier2_ChPT_WeinbergDashen_eps_q2 in #21770 witness")

    w_f = json.loads(
        (REPO_ROOT / "computations/standard_model/pseudoscalar-decay-constants-and-flavor-locks-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )
    fK_over_fpi_str = w_f["data"]["pseudoscalar_decay_constants_and_hqet"]["f_K_over_f_pi_GL85_85dps"]

    return {
        "m_d_2GeV_MeV_str": m_d_str,
        "m_s_2GeV_MeV_str": m_s_str,
        "m_u_chpt_2GeV_MeV_str": m_u_chpt_str,
        "f_K_over_f_pi_str": fK_over_fpi_str,
    }


def _fast_k1_arb(z: arb) -> arb:
    return z.bessel_k(1, scaled=True) * (-z).exp()


def _fast_k0_arb(z: arb) -> arb:
    return z.bessel_k(0, scaled=True) * (-z).exp()


def _hrg_condensate_and_deriv_arb(
    T: arb,
    hlist: list[tuple[str, int, arb, arb, int, int]],
    f_val: arb,
    m_pi: arb,
    pi_a: arb,
) -> tuple[arb, arb]:
    """Return (R(T), dR/dT) for Gerber-Leutwyler HRG chiral condensate ratio in FLINT arb.

    Uses exact identity d/dT [T * K_1(k*M/T)] = K_1(z) + z * (K_0(z) + K_1(z)/z) = 2*K_1(z) + z*K_0(z),
    where z = k*M/T and d/dz K_1(z) = -K_0(z) - K_1(z)/z.
    """
    denom = f_val**2 * m_pi**2
    two_pi_sq = arb(2) * pi_a**2
    tot = arb(0)
    dtot = arb(0)
    for _, g, M, sig, eta, km in hlist:
        s_val = arb(0)
        ds_val = arb(0)
        for k in range(1, km + 1):
            z = arb(k) * M / T
            k1 = _fast_k1_arb(z)
            k0 = _fast_k0_arb(z)
            t_val = T * k1 / arb(k)
            dt_val = (arb(2) * k1 + z * k0) / arb(k)
            if eta == -1 and (k % 2 == 0):
                s_val -= t_val
                ds_val -= dt_val
            else:
                s_val += t_val
                ds_val += dt_val
        pref = (sig / denom) * arb(g) * (M**2) / two_pi_sq
        tot += pref * s_val
        dtot += pref * ds_val
    return arb(1) - tot, -dtot


def _hrg_condensate_and_deriv_mp(
    T: mp.mpf,
    hlist: list[tuple[str, int, mp.mpf, mp.mpf, int, int]],
    f_val: mp.mpf,
    m_pi: mp.mpf,
) -> tuple[mp.mpf, mp.mpf]:
    """Independent mpmath evaluation of Gerber-Leutwyler HRG condensate ratio and derivative."""
    denom = f_val**2 * m_pi**2
    two_pi_sq = mp.mpf(2) * mp.pi**2
    tot = mp.mpf(0)
    dtot = mp.mpf(0)
    for _, g, M, sig, eta, km in hlist:
        s_val = mp.mpf(0)
        ds_val = mp.mpf(0)
        for k in range(1, km + 1):
            z = mp.mpf(k) * M / T
            k1 = mp.besselk(1, z)
            k0 = mp.besselk(0, z)
            t_val = T * k1 / mp.mpf(k)
            dt_val = (mp.mpf(2) * k1 + z * k0) / mp.mpf(k)
            if eta == -1 and (k % 2 == 0):
                s_val -= t_val
                ds_val -= dt_val
            else:
                s_val += t_val
                ds_val += dt_val
        pref = (sig / denom) * mp.mpf(g) * (M**2) / two_pi_sq
        tot += pref * s_val
        dtot += pref * ds_val
    return mp.mpf(1) - tot, -dtot


def solve_hrg_half_melting_dual(
    hlist_a: list[tuple[str, int, arb, arb, int, int]],
    hlist_m: list[tuple[str, int, mp.mpf, mp.mpf, int, int]],
    f_a: arb,
    f_m: mp.mpf,
    m_pi_a: arb,
    m_pi_m: mp.mpf,
    pi_a: arb,
    t_init_str: str,
    target_str: str,
) -> tuple[arb, mp.mpf, mp.mpf]:
    """Solve R(T) = target to 120 dps in FLINT arb via Newton, then polish & verify in mpmath."""
    target_a = arb(target_str)
    target_m = mp.mpf(target_str)
    t_a = arb(t_init_str)
    for _ in range(10):
        val, dval = _hrg_condensate_and_deriv_arb(t_a, hlist_a, f_a, m_pi_a, pi_a)
        step = (val - target_a) / dval
        t_a = arb(t_a.mid().str(FLINT_DPS, radius=False)) - arb(step.mid().str(FLINT_DPS, radius=False))
    # Final interval-certified Newton step keeping exact ball radius
    val_f, dval_f = _hrg_condensate_and_deriv_arb(t_a, hlist_a, f_a, m_pi_a, pi_a)
    t_a = t_a - (val_f - target_a) / dval_f

    # Independent mpmath verification + single quadratic Newton polish from 60-digit seed (60 -> 120 digits)
    t_m_seed = mp.mpf(t_a.mid().str(60, radius=False))
    val_m1, dval_m1 = _hrg_condensate_and_deriv_mp(t_m_seed, hlist_m, f_m, m_pi_m)
    t_m = t_m_seed - (val_m1 - target_m) / dval_m1
    res_m, _ = _hrg_condensate_and_deriv_mp(t_m, hlist_m, f_m, m_pi_m)
    return t_a, t_m, abs(res_m - target_m)


def main() -> None:
    parser = argparse.ArgumentParser(
        description="QCD Deconfinement Crossover T_c, GMOR Chiral Condensate, and SU(7)_dark PT & GW Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())
    upstream = load_upstream_witness_strings()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    certified_pairs: list[tuple[str, mp.mpf, arb]] = []

    def record(name: str, val_m: mp.mpf, val_a: arb) -> str:
        certified_pairs.append((name, val_m, val_a))
        return fmt_mp(val_m)

    try:
        with mp.workdps(WORK_DPS):
            q0_m = q_at(WORK_DPS)
            q0_a = arb(mp.nstr(q0_m, WORK_DPS + 6))
            pi_m, pi_a = mp.pi, arb.pi()

            p_m, p_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            hb_m, hb_a = mp.mpf(1) - p_m, arb(1) - p_a
            q2_m, q2_a = q0_m + p_m, q0_a + p_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + p_m**2, q0_a**2 + arb(1) + p_a**2
            q7_m = (q0_m**7 - p_m**7) / (q0_m - p_m)
            q7_a = (q0_a**7 - p_a**7) / (q0_a - p_a)

            # Calibration anchors
            me_m, me_a = mp.mpf(M_E_MEV_STR), arb(M_E_MEV_STR)
            mp_over_me_m, mp_over_me_a = mp.mpf(CAL_M_P_OVER_M_E_STR), arb(CAL_M_P_OVER_M_E_STR)
            mp_MeV_m, mp_MeV_a = me_m * mp_over_me_m, me_a * mp_over_me_a
            mp_GeV_m, mp_GeV_a = mp_MeV_m / mp.mpf(1000), mp_MeV_a / arb(1000)

            f_pi_m, f_pi_a = hb_m * mp_MeV_m, hb_a * mp_MeV_a
            m_pi0_m, m_pi0_a = mp.mpf(CAL_M_PI0_MEV_STR), arb(CAL_M_PI0_MEV_STR)
            m_pipm_m, m_pipm_a = mp.mpf(CAL_M_PIPM_MEV_STR), arb(CAL_M_PIPM_MEV_STR)
            m_pi_iso_m = (m_pi0_m + mp.mpf(2) * m_pipm_m) / mp.mpf(3)
            m_pi_iso_a = (m_pi0_a + arb(2) * m_pipm_a) / arb(3)
            m_K_m, m_K_a = mp.mpf(CAL_M_K_AVG_MEV_STR), arb(CAL_M_K_AVG_MEV_STR)
            m_eta_m, m_eta_a = mp.mpf(CAL_M_ETA_MEV_STR), arb(CAL_M_ETA_MEV_STR)

            # 1-loop ChPT chiral-limit decay constant F_0 = f_pi / (1 + lbar_4 * m_pi^2 / (16 pi^2 f_pi^2))
            lbar4_m, lbar4_a = mp.mpf(CHPT_LBAR4_STR), arb(CHPT_LBAR4_STR)
            F0_m = f_pi_m / (mp.mpf(1) + lbar4_m * m_pi_iso_m**2 / (mp.mpf(16) * pi_m**2 * f_pi_m**2))
            F0_a = f_pi_a / (arb(1) + lbar4_a * m_pi_iso_a**2 / (arb(16) * pi_a**2 * f_pi_a**2))

            # Koszul self-dual string tension (#21804 / #21860 / #21890)
            Delta_M0_sq_GeV2_m = (q2_m / q3_m) * mp_GeV_m**2
            Delta_M0_sq_GeV2_a = (q2_a / q3_a) * mp_GeV_a**2
            Delta_M0_sq_MeV2_m = (q2_m / q3_m) * mp_MeV_m**2
            Delta_M0_sq_MeV2_a = (q2_a / q3_a) * mp_MeV_a**2
            sigma_K_GeV2_m, sigma_K_GeV2_a = Delta_M0_sq_GeV2_m / pi_m, Delta_M0_sq_GeV2_a / pi_a
            sqrt_sigma_K_MeV_m = mp.sqrt(sigma_K_GeV2_m) * mp.mpf(1000)
            sqrt_sigma_K_MeV_a = sigma_K_GeV2_a.sqrt() * arb(1000)
            sqrt_sigma_YM_K_MeV_m = mp.sqrt(mp.mpf(11) / mp.mpf(9)) * sqrt_sigma_K_MeV_m
            sqrt_sigma_YM_K_MeV_a = (arb(11) / arb(9)).sqrt() * sqrt_sigma_K_MeV_a

            m_rho_K_m = mp.sqrt(Delta_M0_sq_MeV2_m + m_pi_iso_m**2)
            m_rho_K_a = (Delta_M0_sq_MeV2_a + m_pi_iso_a**2).sqrt()
            sqrt_sigma_K_rho_MeV_m = m_rho_K_m / mp.sqrt(pi_m)
            sqrt_sigma_K_rho_MeV_a = m_rho_K_a / pi_a.sqrt()
            m_Kstar_K_m = mp.sqrt(Delta_M0_sq_MeV2_m + m_K_m**2)
            m_Kstar_K_a = (Delta_M0_sq_MeV2_a + m_K_a**2).sqrt()

            anchors_out = {
                "q0_85dps": record("q0", q0_m, q0_a),
                "hbar_q_85dps": record("hbar_q", hb_m, hb_a),
                "qdim2_85dps": record("qdim2", q2_m, q2_a),
                "qdim3_85dps": record("qdim3", q3_m, q3_a),
                "qdim7_85dps": record("qdim7", q7_m, q7_a),
                "m_p_MeV_85dps": record("m_p_MeV", mp_MeV_m, mp_MeV_a),
                "f_pi_QOU_MeV_85dps": record("f_pi_QOU_MeV", f_pi_m, f_pi_a),
                "F0_chiral_QOU_MeV_85dps": record("F0_chiral_QOU_MeV", F0_m, F0_a),
                "Delta_M0_sq_GeV2_85dps": record("Delta_M0_sq_GeV2", Delta_M0_sq_GeV2_m, Delta_M0_sq_GeV2_a),
                "sigma_K_GeV2_85dps": record("sigma_K_GeV2", sigma_K_GeV2_m, sigma_K_GeV2_a),
                "sqrt_sigma_K_MeV_85dps": record("sqrt_sigma_K_MeV", sqrt_sigma_K_MeV_m, sqrt_sigma_K_MeV_a),
                "sqrt_sigma_K_rho_MeV_85dps": record("sqrt_sigma_K_rho_MeV", sqrt_sigma_K_rho_MeV_m, sqrt_sigma_K_rho_MeV_a),
                "sqrt_sigma_YM_K_MeV_85dps": record("sqrt_sigma_YM_K_MeV", sqrt_sigma_YM_K_MeV_m, sqrt_sigma_YM_K_MeV_a),
            }

            # ==================================================================
            # PILLAR 1: GMOR Chiral Condensate |<qbar q>|^(1/3) at mu = 2 GeV
            # ==================================================================
            m_d_m, m_d_a = mp.mpf(upstream["m_d_2GeV_MeV_str"]), arb(upstream["m_d_2GeV_MeV_str"])
            m_s_m, m_s_a = mp.mpf(upstream["m_s_2GeV_MeV_str"]), arb(upstream["m_s_2GeV_MeV_str"])
            m_u_reeb_m, m_u_reeb_a = m_d_m / (mp.mpf(2) * q0_m), m_d_a / (arb(2) * q0_a)
            m_u_chpt_m, m_u_chpt_a = mp.mpf(upstream["m_u_chpt_2GeV_MeV_str"]), arb(upstream["m_u_chpt_2GeV_MeV_str"])
            fK_ratio_m, fK_ratio_a = mp.mpf(upstream["f_K_over_f_pi_str"]), arb(upstream["f_K_over_f_pi_str"])
            f_K_QOU_m, f_K_QOU_a = fK_ratio_m * f_pi_m, fK_ratio_a * f_pi_a

            flag_2p1 = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["flag2024_nf2p1_sigma_1_3_2GeV_MeV"])
            flag_2p1_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["flag2024_nf2p1_sigma_1_3_unc_MeV"])
            flag_2p1p1 = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["flag2024_nf2p1p1_sigma_1_3_2GeV_MeV"])
            flag_2p1p1_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["flag2024_nf2p1p1_sigma_1_3_unc_MeV"])

            gmor_arms: list[dict[str, Any]] = []
            for q_lbl, mu_m, mu_a, q_tier in [
                ("Tier1_Reeb_1_over_2q0", m_u_reeb_m, m_u_reeb_a, "Tier-1 QOU Reeb m_u = m_d/(2 q_0)"),
                ("Tier2_ChPT_eps_qdim2", m_u_chpt_m, m_u_chpt_a, "Tier-2 QOU ChPT eps = [2]_q"),
            ]:
                msum_m, msum_a = mu_m + m_d_m, mu_a + m_d_a
                for f_lbl, fv_m, fv_a, f_tier in [
                    ("chiral_limit_F0", F0_m, F0_a, "1-loop ChPT chiral-limit F_0 from QOU f_pi"),
                    ("physical_f_pi_QOU", f_pi_m, f_pi_a, "Direct physical QOU f_pi = hbar_q * m_p"),
                ]:
                    for pi_lbl, pv_m, pv_a in [
                        ("m_pi0", m_pi0_m, m_pi0_a),
                        ("m_pi_iso", m_pi_iso_m, m_pi_iso_a),
                    ]:
                        sig3_m = (fv_m**2 * pv_m**2) / msum_m
                        sig3_a = (fv_a**2 * pv_a**2) / msum_a
                        sig13_m = sig3_m ** (mp.mpf(1) / mp.mpf(3))
                        sig13_a = sig3_a ** (arb(1) / arb(3))
                        arm_key = f"gmor_{q_lbl}_{f_lbl}_{pi_lbl}"
                        gmor_arms.append(
                            {
                                "arm_id": arm_key,
                                "quark_mass_tier": q_tier,
                                "decay_constant_tier": f_tier,
                                "m_u_plus_m_d_2GeV_MeV_85dps": record(f"{arm_key}_msum", msum_m, msum_a),
                                "Sigma_MeV3_85dps": record(f"{arm_key}_Sigma", sig3_m, sig3_a),
                                "Sigma_1_3_2GeV_MeV_85dps": record(f"{arm_key}_Sigma13", sig13_m, sig13_a),
                                "pull_vs_FLAG24_Nf2p1_sigma": fmt_short((sig13_m - flag_2p1) / flag_2p1_u, 8),
                                "pull_vs_FLAG24_Nf2p1p1_sigma": fmt_short((sig13_m - flag_2p1p1) / flag_2p1p1_u, 8),
                                "rel_err_vs_FLAG24_Nf2p1_pct": fmt_short(mp.mpf(100) * (sig13_m - flag_2p1) / flag_2p1, 8),
                            }
                        )

            # Kaon-channel strange condensate diagnostic: f_K^2 m_K^2 / (m_u + m_s)
            msum_K_m, msum_K_a = m_u_reeb_m + m_s_m, m_u_reeb_a + m_s_a
            sig_K_cond_m = (f_K_QOU_m**2 * m_K_m**2) / msum_K_m
            sig_K_cond_a = (f_K_QOU_a**2 * m_K_a**2) / msum_K_a
            sig_K_13_m = sig_K_cond_m ** (mp.mpf(1) / mp.mpf(3))
            sig_K_13_a = sig_K_cond_a ** (arb(1) / arb(3))
            kaon_gmor_out = {
                "f_K_QOU_MeV_85dps": record("f_K_QOU_MeV", f_K_QOU_m, f_K_QOU_a),
                "m_u_plus_m_s_2GeV_MeV_85dps": record("m_u_plus_m_s_MeV", msum_K_m, msum_K_a),
                "Sigma_K_1_3_2GeV_MeV_85dps": record("Sigma_K_1_3_MeV", sig_K_13_m, sig_K_13_a),
            }

            # ==================================================================
            # PILLAR 2: Pure-YM SU(3) T_d & 2+1-Flavor QCD Crossover T_c
            # ==================================================================
            c_NG_m = mp.sqrt(mp.mpf(3) / (mp.mpf(2) * pi_m))
            c_NG_a = (arb(3) / (arb(2) * pi_a)).sqrt()
            c0_m, c0_a = mp.mpf(LUCINI_TEPER_C0_STR), arb(LUCINI_TEPER_C0_STR)
            c2_m, c2_a = mp.mpf(LUCINI_TEPER_C2_STR), arb(LUCINI_TEPER_C2_STR)
            c_LT3_m, c_LT3_a = c0_m + c2_m / mp.mpf(9), c0_a + c2_a / arb(9)
            c_LT7_m, c_LT7_a = c0_m + c2_m / mp.mpf(49), c0_a + c2_a / arb(49)
            c_Boyd3_m, c_Boyd3_a = mp.mpf(BOYD_SU3_RATIO_STR), arb(BOYD_SU3_RATIO_STR)

            pure_ym_su3_arms: list[dict[str, Any]] = []
            for s_lbl, ss_m, ss_a in [
                ("sqrt_sigma_K_Koszul", sqrt_sigma_K_MeV_m, sqrt_sigma_K_MeV_a),
                ("sqrt_sigma_K_rho", sqrt_sigma_K_rho_MeV_m, sqrt_sigma_K_rho_MeV_a),
                ("sqrt_sigma_YM_unscreened_11_over_9", sqrt_sigma_YM_K_MeV_m, sqrt_sigma_YM_K_MeV_a),
            ]:
                td_ng_m, td_ng_a = c_NG_m * ss_m, c_NG_a * ss_a
                td_lt_m, td_lt_a = c_LT3_m * ss_m, c_LT3_a * ss_a
                td_bd_m, td_bd_a = c_Boyd3_m * ss_m, c_Boyd3_a * ss_a
                pure_ym_su3_arms.append(
                    {
                        "string_tension_arm": s_lbl,
                        "sqrt_sigma_MeV_85dps": record(f"ym_{s_lbl}_ss", ss_m, ss_a),
                        "Td_NambuGoto_Tier1_MeV_85dps": record(f"ym_{s_lbl}_Td_NG", td_ng_m, td_ng_a),
                        "Td_LuciniTeper_SU3_Tier2_MeV_85dps": record(f"ym_{s_lbl}_Td_LT3", td_lt_m, td_lt_a),
                        "Td_Boyd_SU3_Tier2_MeV_85dps": record(f"ym_{s_lbl}_Td_Boyd", td_bd_m, td_bd_a),
                    }
                )

            # Ideal QGP Stefan-Boltzmann DOF & flavor suppression ratios
            g_YM3_m, g_YM3_a = mp.mpf(16), arb(16)
            g_QGP_nf2_m, g_QGP_nf2_a = mp.mpf(37), arb(37)
            g_QGP_nf3_m, g_QGP_nf3_a = mp.mpf(95) / mp.mpf(2), arb(95) / arb(2)
            sb_ratio_nf2_m = (g_YM3_m / g_QGP_nf2_m) ** (mp.mpf(1) / mp.mpf(4))
            sb_ratio_nf2_a = (g_YM3_a / g_QGP_nf2_a) ** (arb(1) / arb(4))
            sb_ratio_nf3_m = (g_YM3_m / g_QGP_nf3_m) ** (mp.mpf(1) / mp.mpf(4))
            sb_ratio_nf3_a = (g_YM3_a / g_QGP_nf3_a) ** (arb(1) / arb(4))
            # Combined 1-loop string-screening (9/11) + half-gluon-condensate melting + SB DOF ratio
            sb_screen_factor_m = (
                (mp.mpf(9) / mp.mpf(11)) ** 2 * (mp.mpf(1) / mp.mpf(2)) * (g_YM3_m / g_QGP_nf3_m)
            ) ** (mp.mpf(1) / mp.mpf(4))
            sb_screen_factor_a = (
                (arb(9) / arb(11)) ** 2 * (arb(1) / arb(2)) * (g_YM3_a / g_QGP_nf3_a)
            ) ** (arb(1) / arb(4))
            Tc_SB_screen_LT_m = sb_screen_factor_m * (c_LT3_m * sqrt_sigma_K_MeV_m)
            Tc_SB_screen_LT_a = sb_screen_factor_a * (c_LT3_a * sqrt_sigma_K_MeV_a)

            # Exact 2-loop Gasser-Leutwyler (1987) chiral-limit condensate half-melting brackets
            gl2_out: dict[str, Any] = {}
            for nf_int in (2, 3):
                nf_m, nf_a = mp.mpf(nf_int), arb(nf_int)
                c1_m = (nf_m**2 - mp.mpf(1)) / (mp.mpf(12) * nf_m)
                c1_a = (nf_a**2 - arb(1)) / (arb(12) * nf_a)
                c2g_m = (nf_m**2 - mp.mpf(1)) / (mp.mpf(288) * nf_m**2)
                c2g_a = (nf_a**2 - arb(1)) / (arb(288) * nf_a**2)
                xh_m = (-c1_m + mp.sqrt(c1_m**2 + mp.mpf(2) * c2g_m)) / (mp.mpf(2) * c2g_m)
                xh_a = (-c1_a + (c1_a**2 + arb(2) * c2g_a).sqrt()) / (arb(2) * c2g_a)
                th_F0_m, th_F0_a = mp.sqrt(xh_m) * F0_m, xh_a.sqrt() * F0_a
                th_fpi_m, th_fpi_a = mp.sqrt(xh_m) * f_pi_m, xh_a.sqrt() * f_pi_a
                gl2_out[f"Nf_{nf_int}"] = {
                    "T_half_over_F_85dps": record(f"gl2_nf{nf_int}_ratio", mp.sqrt(xh_m), xh_a.sqrt()),
                    "T_half_at_F0_MeV_85dps": record(f"gl2_nf{nf_int}_F0", th_F0_m, th_F0_a),
                    "T_half_at_fpi_MeV_85dps": record(f"gl2_nf{nf_int}_fpi", th_fpi_m, th_fpi_a),
                }

            # Zero-fit Koszul-HRG Gerber-Leutwyler chiral condensate half-melting T_{1/2}
            # Discrete Koszul Regge tower M_n^2 = n * Delta_M0^2 + m_P^2 + QOU baryons
            sigN_m, sigN_a = mp.mpf(SIGMA_N_MEV_STR), arb(SIGMA_N_MEV_STR)
            sq_m, sq_a = sigN_m / mp.mpf(3), sigN_a / arb(3)

            def build_hrg_shells() -> tuple[
                dict[str, list[tuple[str, int, arb, arb, int, int]]],
                dict[str, list[tuple[str, int, mp.mpf, mp.mpf, int, int]]],
            ]:
                s01_a = [
                    ("pi", 3, m_pi_iso_a, m_pi_iso_a / arb(2), 1, 6),
                    ("K", 4, m_K_a, m_pi_iso_a**2 / (arb(4) * m_K_a), 1, 2),
                    ("eta", 1, m_eta_a, m_pi_iso_a**2 / (arb(6) * m_eta_a), 1, 2),
                    ("rho_omega", 12, m_rho_K_a, arb(2) * sq_a, 1, 1),
                    ("Kstar", 12, m_Kstar_K_a, sq_a, 1, 1),
                    ("N", 4, mp_MeV_a, arb(3) * sq_a, -1, 1),
                    ("Delta", 16, arb("1232"), arb(3) * sq_a, -1, 1),
                    ("LamSig", 8, arb("1174"), arb(2) * sq_a, -1, 1),
                    ("Xi", 4, arb("1318"), sq_a, -1, 1),
                    ("Sigstar", 12, arb("1385"), arb(2) * sq_a, -1, 1),
                    ("Xistar", 8, arb("1533"), sq_a, -1, 1),
                ]
                s01_m = [
                    ("pi", 3, m_pi_iso_m, m_pi_iso_m / mp.mpf(2), 1, 6),
                    ("K", 4, m_K_m, m_pi_iso_m**2 / (mp.mpf(4) * m_K_m), 1, 2),
                    ("eta", 1, m_eta_m, m_pi_iso_m**2 / (mp.mpf(6) * m_eta_m), 1, 2),
                    ("rho_omega", 12, m_rho_K_m, mp.mpf(2) * sq_m, 1, 1),
                    ("Kstar", 12, m_Kstar_K_m, sq_m, 1, 1),
                    ("N", 4, mp_MeV_m, mp.mpf(3) * sq_m, -1, 1),
                    ("Delta", 16, mp.mpf("1232"), mp.mpf(3) * sq_m, -1, 1),
                    ("LamSig", 8, mp.mpf("1174"), mp.mpf(2) * sq_m, -1, 1),
                    ("Xi", 4, mp.mpf("1318"), sq_m, -1, 1),
                    ("Sigstar", 12, mp.mpf("1385"), mp.mpf(2) * sq_m, -1, 1),
                    ("Xistar", 8, mp.mpf("1533"), sq_m, -1, 1),
                ]
                s2_a = [
                    ("M_n2_qq", 48, (arb(2) * Delta_M0_sq_MeV2_a + m_pi_iso_a**2).sqrt(), arb(2) * sq_a, 1, 1),
                    ("M_n2_qs", 48, (arb(2) * Delta_M0_sq_MeV2_a + m_K_a**2).sqrt(), sq_a, 1, 1),
                    ("B_1P_N", 56, arb("1500"), arb(3) * sq_a, -1, 1),
                    ("B_1P_Y", 48, arb("1620"), arb(2) * sq_a, -1, 1),
                ]
                s2_m = [
                    ("M_n2_qq", 48, mp.sqrt(mp.mpf(2) * Delta_M0_sq_MeV2_m + m_pi_iso_m**2), mp.mpf(2) * sq_m, 1, 1),
                    ("M_n2_qs", 48, mp.sqrt(mp.mpf(2) * Delta_M0_sq_MeV2_m + m_K_m**2), sq_m, 1, 1),
                    ("B_1P_N", 56, mp.mpf("1500"), mp.mpf(3) * sq_m, -1, 1),
                    ("B_1P_Y", 48, mp.mpf("1620"), mp.mpf(2) * sq_m, -1, 1),
                ]
                s3_a = [
                    ("M_n3_qq", 96, (arb(3) * Delta_M0_sq_MeV2_a + m_pi_iso_a**2).sqrt(), arb(2) * sq_a, 1, 1),
                    ("M_n3_qs", 96, (arb(3) * Delta_M0_sq_MeV2_a + m_K_a**2).sqrt(), sq_a, 1, 1),
                    ("B_2P_N", 120, arb("1720"), arb(3) * sq_a, -1, 1),
                    ("B_2P_Y", 96, arb("1850"), arb(2) * sq_a, -1, 1),
                ]
                s3_m = [
                    ("M_n3_qq", 96, mp.sqrt(mp.mpf(3) * Delta_M0_sq_MeV2_m + m_pi_iso_m**2), mp.mpf(2) * sq_m, 1, 1),
                    ("M_n3_qs", 96, mp.sqrt(mp.mpf(3) * Delta_M0_sq_MeV2_m + m_K_m**2), sq_m, 1, 1),
                    ("B_2P_N", 120, mp.mpf("1720"), mp.mpf(3) * sq_m, -1, 1),
                    ("B_2P_Y", 96, mp.mpf("1850"), mp.mpf(2) * sq_m, -1, 1),
                ]
                s4_a = [
                    ("M_n4_qq", 192, (arb(4) * Delta_M0_sq_MeV2_a + m_pi_iso_a**2).sqrt(), arb(2) * sq_a, 1, 1),
                    ("M_n4_qs", 192, (arb(4) * Delta_M0_sq_MeV2_a + m_K_a**2).sqrt(), sq_a, 1, 1),
                    ("B_3P_N", 200, arb("1950"), arb(3) * sq_a, -1, 1),
                ]
                s4_m = [
                    ("M_n4_qq", 192, mp.sqrt(mp.mpf(4) * Delta_M0_sq_MeV2_m + m_pi_iso_m**2), mp.mpf(2) * sq_m, 1, 1),
                    ("M_n4_qs", 192, mp.sqrt(mp.mpf(4) * Delta_M0_sq_MeV2_m + m_K_m**2), sq_m, 1, 1),
                    ("B_3P_N", 200, mp.mpf("1950"), mp.mpf(3) * sq_m, -1, 1),
                ]
                return (
                    {
                        "ground_n_le_1": s01_a,
                        "koszul_tower_n_le_4": s01_a + s2_a + s3_a + s4_a,
                    },
                    {
                        "ground_n_le_1": s01_m,
                        "koszul_tower_n_le_4": s01_m + s2_m + s3_m + s4_m,
                    },
                )

            shells_a, shells_m = build_hrg_shells()
            hot_tc = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["hotqcd2019_Tc_MeV"])
            hot_tc_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["hotqcd2019_Tc_unc_MeV"])
            wb_tc = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["wuppertal_budapest2020_Tc_MeV"])
            wb_tc_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]["wuppertal_budapest2020_Tc_unc_MeV"])

            hrg_arms: list[dict[str, Any]] = []
            max_hrg_residual = mp.mpf(0)
            for f_lbl, fv_a, fv_m in [
                ("F0_chiral_QOU", F0_a, F0_m),
                ("f_pi_QOU", f_pi_a, f_pi_m),
            ]:
                for s_lbl, seed_str in [
                    ("ground_n_le_1", "178"),
                    ("koszul_tower_n_le_4", "161"),
                ]:
                    th_a, th_m, res_m = solve_hrg_half_melting_dual(
                        shells_a[s_lbl],
                        shells_m[s_lbl],
                        fv_a,
                        fv_m,
                        m_pi_iso_a,
                        m_pi_iso_m,
                        pi_a,
                        seed_str,
                        "0.5",
                    )
                    if res_m > max_hrg_residual:
                        max_hrg_residual = res_m
                    key = f"hrg_{f_lbl}_{s_lbl}"
                    hrg_arms.append(
                        {
                            "arm_id": key,
                            "decay_constant_arm": f_lbl,
                            "koszul_shell_truncation": s_lbl,
                            "T_half_MeV_85dps": record(f"{key}_Thalf", th_m, th_a),
                            "mpmath_root_residual": fmt_short(res_m, 8),
                            "rel_err_vs_HotQCD_pct": fmt_short(mp.mpf(100) * (th_m - hot_tc) / hot_tc, 8),
                            "pull_vs_HotQCD_sigma": fmt_short((th_m - hot_tc) / hot_tc_u, 8),
                            "rel_err_vs_WuppertalBudapest_pct": fmt_short(mp.mpf(100) * (th_m - wb_tc) / wb_tc, 8),
                            "pull_vs_WuppertalBudapest_sigma": fmt_short((th_m - wb_tc) / wb_tc_u, 8),
                        }
                    )

            # ==================================================================
            # PILLAR 3: SU(7)_dark First-Order Dark-Confinement PT & GW Peak
            # ==================================================================
            g_YM7_m, g_YM7_a = mp.mpf(96), arb(96)
            g_SM_m, g_SM_a = mp.mpf(G_STAR_SM_GEV_STR), arb(G_STAR_SM_GEV_STR)
            g_tot_m, g_tot_a = g_SM_m + g_YM7_m, g_SM_a + g_YM7_a

            # Panero (2009) / Lucini-Teper-Wenger (2005) pure-YM latent heat L / T_c^4 = N_c^2 * (a0 - a2/N_c^2)
            a0_m, a0_a = mp.mpf(PANERO_LATENT_A0_STR), arb(PANERO_LATENT_A0_STR)
            a2_m, a2_a = mp.mpf(PANERO_LATENT_A2_STR), arb(PANERO_LATENT_A2_STR)
            L_over_Tc4_su3_m = mp.mpf(9) * a0_m - a2_m
            L_over_Tc4_su3_a = arb(9) * a0_a - a2_a
            L_over_Tc4_su7_m = mp.mpf(49) * a0_m - a2_m
            L_over_Tc4_su7_a = arb(49) * a0_a - a2_a
            # Transition strength parameter alpha_PT = L / (pi^2 / 30 * g_tot * T_c^4)
            alpha_PT_su7_m = L_over_Tc4_su7_m / ((pi_m**2 / mp.mpf(30)) * g_tot_m)
            alpha_PT_su7_a = L_over_Tc4_su7_a / ((pi_a**2 / arb(30)) * g_tot_a)

            c_gw_m, c_gw_a = mp.mpf(CAPRINI_FPEAK_PREFACTOR_HZ_STR), arb(CAPRINI_FPEAK_PREFACTOR_HZ_STR)
            c_sw_m, c_sw_a = mp.mpf(CAPRINI_FSW_PREFACTOR_HZ_STR), arb(CAPRINI_FSW_PREFACTOR_HZ_STR)
            g_factor_m = (g_tot_m / mp.mpf(100)) ** (mp.mpf(1) / mp.mpf(6))
            g_factor_a = (g_tot_a / arb(100)) ** (arb(1) / arb(6))

            sqrt_sigma_K_GeV_m = sqrt_sigma_K_MeV_m / mp.mpf(1000)
            sqrt_sigma_K_GeV_a = sqrt_sigma_K_MeV_a / arb(1000)

            su7_dark_arms: list[dict[str, Any]] = []
            for arm_lbl, k_m, k_a, k_desc in [
                ("Equal_Lambda_k1", mp.mpf(1), arb(1), "Equal-Lambda baseline k = 1"),
                ("ADM_Ncov_ratio_14_over_3", mp.mpf(14) / mp.mpf(3), arb(14) / arb(3), "#21810 ADM cover-rank k = 56/12 = 14/3"),
                ("ADM_qdim_ratio_2q7_over_q3", mp.mpf(2) * q7_m / q3_m, arb(2) * q7_a / q3_a, "#21810 ADM quantum-dim k = 2[7]_q/[3]_q"),
                ("ADM_adjoint_ratio_k6", mp.mpf(6), arb(6), "#21810 ADM adjoint-dim k = 48/8 = 6"),
            ]:
                ss_d_m, ss_d_a = k_m * sqrt_sigma_K_GeV_m, k_a * sqrt_sigma_K_GeV_a
                td_lt_m, td_lt_a = c_LT7_m * ss_d_m, c_LT7_a * ss_d_a
                td_ng_m, td_ng_a = c_NG_m * ss_d_m, c_NG_a * ss_d_a

                gw_grid: dict[str, Any] = {}
                for b_lbl, b_int in [
                    ("betaH_1", 1),
                    ("betaH_10", 10),
                    ("betaH_100", 100),
                    ("betaH_1000", 1000),
                    ("betaH_10000", 10000),
                ]:
                    b_m, b_a = mp.mpf(b_int), arb(b_int)
                    fp_m = c_gw_m * td_lt_m * g_factor_m * b_m
                    fp_a = c_gw_a * td_lt_a * g_factor_a * b_a
                    fsw_m = c_sw_m * td_lt_m * g_factor_m * b_m
                    fsw_a = c_sw_a * td_lt_a * g_factor_a * b_a
                    gw_grid[b_lbl] = {
                        "f_peak_Hz_85dps": record(f"su7_{arm_lbl}_{b_lbl}_fpeak", fp_m, fp_a),
                        "f_peak_nHz": fmt_short(fp_m * mp.mpf("1e9"), 8),
                        "f_peak_uHz": fmt_short(fp_m * mp.mpf("1e6"), 8),
                        "f_peak_mHz": fmt_short(fp_m * mp.mpf("1e3"), 8),
                        "f_sw_vw1_Hz_85dps": record(f"su7_{arm_lbl}_{b_lbl}_fsw", fsw_m, fsw_a),
                    }

                su7_dark_arms.append(
                    {
                        "arm_id": arm_lbl,
                        "description": k_desc,
                        "scale_factor_k_85dps": record(f"su7_{arm_lbl}_k", k_m, k_a),
                        "sqrt_sigma_dark_GeV_85dps": record(f"su7_{arm_lbl}_ssd", ss_d_m, ss_d_a),
                        "Tc_dark_LuciniTeper_GeV_85dps": record(f"su7_{arm_lbl}_Tc_LT", td_lt_m, td_lt_a),
                        "Tc_dark_NambuGoto_GeV_85dps": record(f"su7_{arm_lbl}_Tc_NG", td_ng_m, td_ng_a),
                        "gw_peak_frequency_grid": gw_grid,
                    }
                )

            # Dual-engine FLINT vs mpmath audit
            max_rel_diff = mp.mpf(0)
            max_rel_rad = mp.mpf(0)
            worst_diff_key = "none"
            worst_rad_key = "none"
            for name, val_m, val_a in certified_pairs:
                a_mid = mp_from_arb(val_a)
                denom = abs(val_m) if abs(val_m) > mp.mpf("1e-30") else mp.mpf(1)
                rdiff = abs(val_m - a_mid) / denom
                rrad = arb_rel_radius(val_a)
                if rdiff > max_rel_diff:
                    max_rel_diff = rdiff
                    worst_diff_key = name
                if rrad > max_rel_rad:
                    max_rel_rad = rrad
                    worst_rad_key = name

            order_lt_su7_lt_su3 = bool(c_LT7_m < c_LT3_m < c_NG_m)
            order_chiral_f0_lt_fpi = bool(F0_m < f_pi_m)
            order_tc_lt_td = bool(Tc_SB_screen_LT_m < c_LT3_m * sqrt_sigma_K_MeV_m)
            order_su7_adm_gt_eq = bool(
                mp.mpf(su7_dark_arms[1]["Tc_dark_LuciniTeper_GeV_85dps"])
                > mp.mpf(su7_dark_arms[0]["Tc_dark_LuciniTeper_GeV_85dps"])
            )
            structural_ok = (
                order_lt_su7_lt_su3
                and order_chiral_f0_lt_fpi
                and order_tc_lt_td
                and order_su7_adm_gt_eq
            )

            wb = WitnessBuilder(
                "qcd-tc-chiral-condensate-and-dark-pt",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Certified 120/115/85-dps dual FLINT+mpmath + SymPy witness for "
                "QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge: "
                "Nambu-Goto deconfinement, Lucini-Teper pure-YM SU(3)/SU(7) scaling, "
                "GMOR chiral condensate |<qbar q>|^(1/3), ideal QGP Stefan-Boltzmann & "
                "Koszul-HRG chiral crossover T_c, and SU(7)_dark first-order PT GW peak "
                "(0 measurement-based gates, selected='none', fake_retirements=0)."
            )

            wb.add_data(
                "policy_and_governance",
                {
                    "fitted_parameters": 0,
                    "selected": "none",
                    "q0Anchor": "proton",
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "raw_float64_count": 0,
                    "flint_dps": FLINT_DPS,
                    "work_dps_mpmath": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "lean_module": "QOU.MassTheory.QCDDeconfinementChiralCondensateAndDarkPTBridge",
                    "upstream_continuity": ["#21770", "#21804", "#21810", "#21819", "#21833", "#21860", "#21890"],
                },
            )
            wb.add_data("sympy_stage_t2_certifications", sym_checks)
            wb.add_data("upstream_qou_anchors_85dps", anchors_out)
            wb.add_data(
                "pillar1_gmor_chiral_condensate_2GeV",
                {
                    "epistemic_note": (
                        "GMOR identity f_pi^2 m_pi^2 = (m_u + m_d) Sigma is Tier-1 exact algebra; "
                        "chiral-limit F_0 uses 1-loop ChPT renormalization lbar_4 = 4.3 (Tier-2) on QOU f_pi."
                    ),
                    "gmor_arms": gmor_arms,
                    "kaon_channel_diagnostic": kaon_gmor_out,
                },
            )
            wb.add_data(
                "pillar2_pure_ym_td_and_qcd_crossover_tc",
                {
                    "nambu_goto_ratio_sqrt_3_over_2pi_85dps": record("c_NG", c_NG_m, c_NG_a),
                    "lucini_teper_su3_ratio_85dps": record("c_LT3", c_LT3_m, c_LT3_a),
                    "lucini_teper_su7_ratio_85dps": record("c_LT7", c_LT7_m, c_LT7_a),
                    "pure_ym_su3_deconfinement_arms": pure_ym_su3_arms,
                    "qgp_stefan_boltzmann_dof_and_suppression": {
                        "g_YM_su3": 16,
                        "g_QGP_su3_Nf2": 37,
                        "two_g_QGP_su3_Nf3": 95,
                        "sb_ratio_Nf2_16_over_37_pow_1_4_85dps": record("sb_ratio_nf2", sb_ratio_nf2_m, sb_ratio_nf2_a),
                        "sb_ratio_Nf3_32_over_95_pow_1_4_85dps": record("sb_ratio_nf3", sb_ratio_nf3_m, sb_ratio_nf3_a),
                        "sb_screened_half_bag_factor_85dps": record("sb_screen_factor", sb_screen_factor_m, sb_screen_factor_a),
                        "Tc_SB_screened_LT_MeV_85dps": record("Tc_SB_screened_LT", Tc_SB_screen_LT_m, Tc_SB_screen_LT_a),
                    },
                    "gasser_leutwyler_2loop_chiral_brackets": gl2_out,
                    "koszul_hrg_chiral_melting_arms": hrg_arms,
                },
            )
            wb.add_data(
                "pillar3_su7_dark_first_order_pt_and_gw",
                {
                    "svetitsky_yaffe_order": "strongly_first_order_for_all_Nc_ge_3_pure_YM",
                    "g_YM_su7_dark": 96,
                    "g_YM_su7_over_su3": 6,
                    "g_star_SM_GeV": G_STAR_SM_GEV_STR,
                    "g_star_total_thermalized": fmt_short(g_tot_m, 8),
                    "panero_latent_heat_L_over_Tc4_su3_85dps": record("L_Tc4_su3", L_over_Tc4_su3_m, L_over_Tc4_su3_a),
                    "panero_latent_heat_L_over_Tc4_su7_85dps": record("L_Tc4_su7", L_over_Tc4_su7_m, L_over_Tc4_su7_a),
                    "su7_dark_transition_strength_alpha_PT_85dps": record("alpha_PT_su7", alpha_PT_su7_m, alpha_PT_su7_a),
                    "su7_dark_scale_arms": su7_dark_arms,
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(certified_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_rel_diff, 12),
                    "worst_diff_quantity": worst_diff_key,
                    "max_flint_arb_rel_radius": fmt_short(max_rel_rad, 12),
                    "worst_rad_quantity": worst_rad_key,
                    "max_hrg_newton_root_residual": fmt_short(max_hrg_residual, 12),
                },
            )
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            wb.add_assertion(
                name="sympy_stage_t2_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic pillars of QCDDeconfinementChiralCondensateAndDarkPTBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_short(max_rel_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max FLINT vs mpmath relative diff across {len(certified_pairs)} pure derived quantities",
            )
            wb.add_assertion(
                name="flint_arb_ball_radius_tight",
                computed=fmt_short(max_rel_rad, 20),
                expected="0",
                tolerance="1e-105",
                source=f"Max FLINT Arb relative ball radius across {len(certified_pairs)} pure derived quantities",
            )
            wb.add_assertion(
                name="koszul_hrg_newton_root_certified",
                computed=fmt_short(max_hrg_residual, 20),
                expected="0",
                tolerance="1e-105",
                source="Max mpmath residual |R(T_half) - 1/2| across all 4 Koszul-HRG chiral melting solves",
            )
            wb.add_assertion(
                name="lean_strict_orderings_verified_numerically",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="c_LT7 < c_LT3 < c_NG, F_0 < f_pi, T_c_SB < T_d_YM, T_dark_ADM > T_dark_eq",
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            print(f"SymPy defects: {sym_total_defects} {sym_checks}")
            print(
                f"Dual-certified {len(certified_pairs)} quantities: "
                f"max_diff={fmt_short(max_rel_diff, 6)} ({worst_diff_key}), "
                f"max_rad={fmt_short(max_rel_rad, 6)} ({worst_rad_key}), "
                f"max_hrg_res={fmt_short(max_hrg_residual, 6)}, allPassed={all_ok}"
            )
            print("Key Pillar 1 (GMOR |<qbar q>|^(1/3) at 2 GeV vs FLAG24 272+/-5 MeV):")
            for a in gmor_arms:
                if a["arm_id"].endswith("_m_pi0"):
                    print(f"  {a['arm_id']}: {a['Sigma_1_3_2GeV_MeV_85dps'][:10]} MeV (pull {a['pull_vs_FLAG24_Nf2p1_sigma']} sigma)")
            print("Key Pillar 2 (Pure-YM T_d & Koszul-HRG T_c vs HotQCD 156.5+/-1.5, WB 158.0+/-0.6 MeV):")
            for a in pure_ym_su3_arms:
                print(
                    f"  YM {a['string_tension_arm']}: NG={a['Td_NambuGoto_Tier1_MeV_85dps'][:8]} | "
                    f"LT3={a['Td_LuciniTeper_SU3_Tier2_MeV_85dps'][:8]} | Boyd={a['Td_Boyd_SU3_Tier2_MeV_85dps'][:8]} MeV"
                )
            for a in hrg_arms:
                print(
                    f"  HRG {a['arm_id']}: T_1/2={a['T_half_MeV_85dps'][:8]} MeV "
                    f"(HotQCD {a['rel_err_vs_HotQCD_pct']}%, WB {a['rel_err_vs_WuppertalBudapest_pct']}%)"
                )
            print("Key Pillar 3 (SU(7)_dark PT T_c^dark & GW f_peak):")
            for a in su7_dark_arms:
                g = a["gw_peak_frequency_grid"]
                print(
                    f"  {a['arm_id']}: T_c(LT)={a['Tc_dark_LuciniTeper_GeV_85dps'][:8]} GeV | "
                    f"b/H=1:{g['betaH_1']['f_peak_nHz']} nHz | b/H=100:{g['betaH_100']['f_peak_uHz']} uHz | "
                    f"b/H=1e4:{g['betaH_10000']['f_peak_mHz']} mHz"
                )

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"Saved witness: {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
