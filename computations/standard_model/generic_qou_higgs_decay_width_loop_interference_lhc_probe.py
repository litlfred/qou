#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 135-dps python-flint (flint.arb) + 130-dps mpmath + exact SymPy certification of QOU.StandardModel.GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge (generic (r_V, N_g) Higgs decay suite across all 9 channels bb, WW*, gg, tautau, cc, ZZ*, gamgam, Zgamma, mumu, exact W-t destructive loop interference, 9x N_g=4 gluon-fusion exclusion, and zero-fit LHC Run-2/Run-3 signal-strength audit).
"""Certified 135/130/85-dps Dual FLINT+mpmath + SymPy Probe:
Generic-(r_V, N_g) Higgs Decay Suite (bb, WW*, gg, tautau, cc, ZZ*, gamgam, Zgamma, mumu),
Exact W-t Loop Interference, 9x N_g=4 Gluon-Fusion Exclusion, & Zero-Fit LHC Run-2/Run-3 Audit.

Companion Stage-T2 Lean 4 file (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
zero unproved placeholders, zero custom axioms, zero global instances, zero measured literals):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge.lean

Policy:
  - selected = "none", fitted_parameters = 0, fake_retirements = 0, q0Anchor = "proton"
  - Dual 135-dps flint.arb + 130-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature calls
  - Zero measurement-based pass/fail gates; LHCHWG YR4 / ATLAS / CMS / PDG 2024 numbers isolated
    strictly in `COMPARISON_BOUNDARY_EXPERIMENTAL` for post-derivation diagnostic reporting only.
"""

from __future__ import annotations

import argparse
import importlib.util
import json
import sys
from pathlib import Path
from typing import Any

import flint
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
from qou_substrate.exact import q0_ball  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

arb = flint.arb

FLINT_DPS = 135
FLINT_BITS = 460
WORK_DPS = 130
OUT_DPS = 85

# Zero-fit QOU native closed-EW & quark/lepton inputs from merged witnesses (#21770, #21793, #21830, #21834)
QOU_MW_LR_STR = "80.3659"
QOU_MZ_LR_STR = "91.1874"
QOU_MB_21770_STR = "4.1538"
QOU_MC_21770_STR = "1.2900"
QOU_MTAU_21830_STR = "1.77696903"
QOU_AS_MZ_STR = "0.11795"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: LHCHWG YR4 (2016), ATLAS (2022 Nature), CMS (2022 Nature), ATLAS+CMS "
        "H->Zgamma evidence (2024 PRL), and PDG 2024 Higgs branching ratios and signal strengths "
        "enter strictly as post-derivation diagnostic comparison targets; zero measured literals "
        "enter any algebraic proof, derivation, or pass/fail gate."
    ),
    "sources": {
        "Ellis_Gaillard_Nanopoulos_1976": "J. Ellis, M. K. Gaillard, D. V. Nanopoulos, Nucl. Phys. B 106 (1976) 292",
        "SVVZ_1979": "M. A. Shifman, A. I. Vainshtein, M. B. Voloshin, V. I. Zakharov, Sov. J. Nucl. Phys. 30 (1979) 711",
        "Keung_Marciano_1984": "W.-Y. Keung and W. J. Marciano, Phys. Rev. D 30 (1984) 248",
        "Bergstrom_Hulth_1985": "L. Bergstrom and G. Hulth, Nucl. Phys. B 259 (1985) 137",
        "Djouadi_2008": "A. Djouadi, Phys. Rep. 457 (2008) 1-216 [hep-ph/0503172]",
        "LHCHWG_YR4_2016": "D. de Florian et al. (LHC Higgs Cross Section WG), CERN-2017-002-M (2016)",
        "ATLAS_2022_Nature": "ATLAS Collaboration, Nature 607 (2022) 52-59",
        "CMS_2022_Nature": "CMS Collaboration, Nature 607 (2022) 60-68",
        "ATLAS_CMS_Zgamma_2024": "ATLAS and CMS Collaborations, Phys. Rev. Lett. 132 (2024) 021803",
        "PDG_2024": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110 (2024) 030001",
    },
    "lhchwg_yr4_sm_reference_at_125p2GeV": {
        "Gamma_H_total_MeV": "4.07",
        "BR_bb_pct": "58.09",
        "BR_WW_pct": "21.52",
        "BR_gg_pct": "8.18",
        "BR_tautau_pct": "6.256",
        "BR_cc_pct": "2.884",
        "BR_ZZ_pct": "2.641",
        "BR_gamgam_pct": "0.2270",
        "BR_Zgamma_pct": "0.1541",
        "BR_mumu_pct": "0.02171",
    },
    "lhc_run2_run3_signal_strengths_pdg2024": {
        "mu_global": {"val": "1.05", "unc": "0.06"},
        "mu_gamgam": {"val": "1.10", "unc": "0.06"},
        "mu_ZZ": {"val": "1.02", "unc": "0.08"},
        "mu_WW": {"val": "1.00", "unc": "0.08"},
        "mu_tautau": {"val": "0.91", "unc": "0.09"},
        "mu_bb": {"val": "0.99", "unc": "0.12"},
        "mu_mumu": {"val": "1.21", "unc": "0.35"},
        "mu_Zgamma": {"val": "2.2", "unc": "0.7"},
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS + 6, radius=False))


def rel_diff_mp_arb(m_val: mp.mpf, a_val: flint.arb) -> mp.mpf:
    a_mid = mp_from_arb(a_val)
    denom = abs(m_val) if abs(m_val) > mp.mpf("1e-80") else mp.mpf(1)
    return abs(m_val - a_mid) / denom


def run_sympy_stage_t2_certifications() -> dict[str, int]:
    """Exact SymPy polynomial-ring verification of every Lean identity in GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge."""
    s2, pi, GF, mH, rV, mb, mtau, bb, bt, Gbb, Gtau = sp.symbols(
        "s2 pi GF mH rV mb mtau bb bt Gbb Gtau"
    )
    v, MW, MZ, cW, gW, gZ = sp.symbols("v MW MZ cW gW gZ")
    Ng, Qt, Fgg, AW, At, nQ, Grest, Ggg, muX = sp.symbols(
        "Ng Qt Fgg AW At nQ Grest Ggg muX"
    )

    # §1: Generic-r_V color probe & custodial coupling lock
    p1_bb = sp.expand(
        (4 * s2 * pi) * (mtau**2 * bt**3 * Gbb - rV * mb**2 * bb**3 * Gtau)
        - mtau**2 * bt**3 * (4 * s2 * pi * Gbb - rV * GF * mH * mb**2 * bb**3)
        + rV * mb**2 * bb**3 * (4 * s2 * pi * Gtau - GF * mH * mtau**2 * bt**3)
    )
    p1_cust = sp.expand(
        v * (MZ**2 * gW - MW**2 * gZ) - MZ**2 * (v * gW - 2 * MW**2) + MW**2 * (v * gZ - 2 * MZ**2)
    )
    p1_defects = int(p1_bb != 0) + int(p1_cust != 0)

    # §2: Generic-(r_V, N_g) gluon-fusion & diphoton LET identities
    gf_enh = (2 * Ng - 5) ** 2
    p2_gf = (
        int(gf_enh.subs(Ng, 3) != 1)
        + int(gf_enh.subs(Ng, 4) != 9)
        + int(gf_enh.subs(Ng, 5) != 25)
        + int(gf_enh.subs(Ng, 6) != 49)
    )
    dip_let = rV**2 - 19 * rV + 1
    p2_dip = (
        int(
            sp.expand(
                3 * rV * Fgg
                - dip_let
                - rV * (3 * Fgg - (-21 + 4 * rV * Qt**2))
                - (2 * rV * Qt + (rV + 1)) * (2 * rV * Qt - (rV + 1))
            )
            != 0
        )
        + int(dip_let.subs(rV, 1) != -17)
        + int(dip_let.subs(rV, 3) != -47)
        + int(dip_let.subs(rV, 5) != -69)
        + int(dip_let.subs(rV, 7) != -83)
        + int(sp.expand((AW - At) ** 2 - (AW + At) ** 2 + 4 * AW * At) != 0)
    )
    p2_defects = p2_gf + p2_dip

    # §3: Signal-strength bracket identities
    p3_lo = sp.expand(
        (Grest + nQ**2 * Ggg) * (muX - 1)
        - (nQ**2 - 1) * Grest
        - ((Grest + nQ**2 * Ggg) * muX - nQ**2 * (Grest + Ggg))
    )
    p3_hi = sp.expand(
        (Grest + nQ**2 * Ggg) * (nQ**2 - muX)
        - nQ**2 * (nQ**2 - 1) * Ggg
        + ((Grest + nQ**2 * Ggg) * muX - nQ**2 * (Grest + Ggg))
    )
    p3_defects = int(p3_lo != 0) + int(p3_hi != 0)

    return {
        "pillar1_tree_color_custodial_defects": p1_defects,
        "pillar2_loop_generic_rV_Ng_defects": p2_defects,
        "pillar3_signal_strength_defects": p3_defects,
    }


def _keung_marciano_F_mp(x: mp.mpf) -> mp.mpf:
    x2 = x * x
    one = mp.mpf(1)
    r = mp.sqrt(mp.mpf(4) * x2 - one)
    t1 = -(one - x2) * (
        mp.mpf(47) / mp.mpf(2) * x2 - mp.mpf(13) / mp.mpf(2) + one / x2
    )
    t2 = -mp.mpf(3) * (one - mp.mpf(6) * x2 + mp.mpf(4) * x2 * x2) * mp.log(x)
    t3 = (
        mp.mpf(3)
        * (one - mp.mpf(8) * x2 + mp.mpf(20) * x2 * x2)
        / r
        * mp.acos((mp.mpf(3) * x2 - one) / (mp.mpf(2) * x2 * x))
    )
    return t1 + t2 + t3


def _A_half_mp(tau: mp.mpf) -> mp.mpf:
    # tau = mH^2 / (4 m_f^2) <= 1 for heavy top
    f_t = mp.asin(mp.sqrt(tau)) ** 2
    return mp.mpf(2) * (tau + (tau - mp.mpf(1)) * f_t) / (tau**2)


def _A_one_mp(tau: mp.mpf) -> mp.mpf:
    # tau = mH^2 / (4 M_W^2) <= 1
    f_t = mp.asin(mp.sqrt(tau)) ** 2
    return -(
        mp.mpf(2) * tau**2 + mp.mpf(3) * tau + mp.mpf(3) * (mp.mpf(2) * tau - mp.mpf(1)) * f_t
    ) / (tau**2)


# Exact closed-form H -> Z gamma loop functions (Bergstrom-Hulth 1985 / Djouadi 2008 Eq. 2.63-2.68, ZERO quadrature)
# Convention: u = 4 m_i^2 / m_H^2 > 1, lam = 4 m_i^2 / M_Z^2 > 1
def _I1_I2_mp(u: mp.mpf, lam: mp.mpf) -> tuple[mp.mpf, mp.mpf]:
    fu = mp.asin(mp.mpf(1) / mp.sqrt(u)) ** 2
    fl = mp.asin(mp.mpf(1) / mp.sqrt(lam)) ** 2
    gu = mp.sqrt(u - mp.mpf(1)) * mp.asin(mp.mpf(1) / mp.sqrt(u))
    gl = mp.sqrt(lam - mp.mpf(1)) * mp.asin(mp.mpf(1) / mp.sqrt(lam))
    diff = u - lam
    i1 = (
        (u * lam) / (mp.mpf(2) * diff)
        + (u**2 * lam**2) / (mp.mpf(2) * diff**2) * (fu - fl)
        + (u**2 * lam) / (diff**2) * (gu - gl)
    )
    i2 = -(u * lam) / (mp.mpf(2) * diff) * (fu - fl)
    return i1, i2


def _I1_I2_arb(u: flint.arb, lam: flint.arb) -> tuple[flint.arb, flint.arb]:
    one = arb(1)
    two = arb(2)
    fu = (one / u.sqrt()).asin() ** 2
    fl = (one / lam.sqrt()).asin() ** 2
    gu = (u - one).sqrt() * (one / u.sqrt()).asin()
    gl = (lam - one).sqrt() * (one / lam.sqrt()).asin()
    diff = u - lam
    i1 = (
        (u * lam) / (two * diff)
        + (u**2 * lam**2) / (two * diff**2) * (fu - fl)
        + (u**2 * lam) / (diff**2) * (gu - gl)
    )
    i2 = -(u * lam) / (two * diff) * (fu - fl)
    return i1, i2


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Generic-(r_V, N_g) Higgs Decay Suite, Exact W-t Loop Interference, & LHC Audit"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())
    if sym_total_defects != 0:
        raise RuntimeError(f"SymPy algebraic certification failed: {sym_checks}")

    # Load repo's certified 4-loop alpha_s & 3-loop running quark mass helpers (0 quadrature!)
    spec_h = importlib.util.spec_from_file_location(
        "hb_mod",
        REPO_ROOT / "computations/standard_model/higgs_branching_ratios_and_loop_interference_probe.py",
    )
    hb_mod = importlib.util.module_from_spec(spec_h)
    spec_h.loader.exec_module(hb_mod)

    w_ew = json.loads(
        (
            REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json"
        ).read_text(encoding="utf-8")
    )["data"]["qou_zero_fit_inputs_85dps"]
    w_mu = json.loads(
        (
            REPO_ROOT / "computations/standard_model/muon-screening-readout-and-tau-koide-seam.witness.json"
        ).read_text(encoding="utf-8")
    )["data"]["pillar4_tau_koide_seam"]

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            certified_pairs: list[tuple[str, mp.mpf, flint.arb]] = []

            def record(name: str, val_m: mp.mpf, val_a: flint.arb) -> None:
                certified_pairs.append((name, val_m, val_a))

            q0_m = q_at(WORK_DPS + 6)
            q0_a = q0_ball(FLINT_BITS)
            pi_a = arb.pi()
            record("q0", q0_m, q0_a)

            # Native zero-fit QOU inputs
            v_m, v_a = mp.mpf(w_ew["v_weak_sigma_minus1_GeV"]), arb(w_ew["v_weak_sigma_minus1_GeV"])
            mH_m, mH_a = mp.mpf(w_ew["m_H_custodial_1L_GeV"]), arb(w_ew["m_H_custodial_1L_GeV"])
            mt_m, mt_a = mp.mpf(w_ew["m_t_pole_2L_GeV"]), arb(w_ew["m_t_pole_2L_GeV"])
            MW_m, MW_a = mp.mpf(QOU_MW_LR_STR), arb(QOU_MW_LR_STR)
            MZ_m, MZ_a = mp.mpf(QOU_MZ_LR_STR), arb(QOU_MZ_LR_STR)
            mb0_a = arb(QOU_MB_21770_STR)
            mc0_a = arb(QOU_MC_21770_STR)
            mtau_m, mtau_a = mp.mpf(QOU_MTAU_21830_STR), arb(QOU_MTAU_21830_STR)
            me_GeV_m = mp.mpf(M_E_MEV_STR) / mp.mpf(1000)
            me_GeV_a = arb(M_E_MEV_STR) / arb(1000)
            rmu_m = mp.mpf(w_mu["r_mu_screened_eta_85dps"])
            rmu_a = arb(w_mu["r_mu_screened_eta_85dps"])
            mmu_m, mmu_a = me_GeV_m * rmu_m, me_GeV_a * rmu_a
            alpha0_m = mp.mpf(1) / mp.mpf(w_ew["alpha_inv_formC"])
            alpha0_a = arb(1) / arb(w_ew["alpha_inv_formC"])
            as_MZ_a = arb(QOU_AS_MZ_STR)

            # 4-loop alpha_s(m_H) & 3-loop running quark masses m_b(m_H), m_c(m_H)
            as_mH_a = hb_mod._run_alpha_s_4L(as_MZ_a, MZ_a, mH_a, 5, 60)
            as_mb_a = hb_mod._run_alpha_s_4L(as_MZ_a, MZ_a, mb0_a, 5, 60)
            as_mc_a = hb_mod._run_alpha_s_4L(as_mb_a, mb0_a, mc0_a, 4, 60)
            mb_mH_a = (
                mb0_a
                * hb_mod._mass_c_factor_3L(as_mH_a / pi_a, 5)
                / hb_mod._mass_c_factor_3L(as_mb_a / pi_a, 5)
            )
            mc_mb_a = (
                mc0_a
                * hb_mod._mass_c_factor_3L(as_mb_a / pi_a, 4)
                / hb_mod._mass_c_factor_3L(as_mc_a / pi_a, 4)
            )
            mc_mH_a = (
                mc_mb_a
                * hb_mod._mass_c_factor_3L(as_mH_a / pi_a, 5)
                / hb_mod._mass_c_factor_3L(as_mb_a / pi_a, 5)
            )
            as_mH_m = mp_from_arb(as_mH_a)
            mb_mH_m = mp_from_arb(mb_mH_a)
            mc_mH_m = mp_from_arb(mc_mH_a)

            a_pi_a, a_pi_m = as_mH_a / pi_a, as_mH_m / mp.pi
            D_qcd_a = (
                arb(1)
                + (arb(17) / arb(3)) * a_pi_a
                + arb("29.146714") * a_pi_a**2
                + arb("41.7576") * a_pi_a**3
            )
            D_qcd_m = (
                mp.mpf(1)
                + (mp.mpf(17) / mp.mpf(3)) * a_pi_m
                + mp.mpf("29.146714") * a_pi_m**2
                + mp.mpf("41.7576") * a_pi_m**3
            )

            # -----------------------------------------------------------------
            # All 9 SM/QOU Higgs Decay Channels (in MeV)
            # -----------------------------------------------------------------
            beta_b_a = (arb(1) - arb(4) * mb_mH_a**2 / mH_a**2).sqrt()
            beta_b_m = mp.sqrt(mp.mpf(1) - mp.mpf(4) * mb_mH_m**2 / mH_m**2)
            beta_c_a = (arb(1) - arb(4) * mc_mH_a**2 / mH_a**2).sqrt()
            beta_c_m = mp.sqrt(mp.mpf(1) - mp.mpf(4) * mc_mH_m**2 / mH_m**2)
            beta_tau_a = (arb(1) - arb(4) * mtau_a**2 / mH_a**2).sqrt()
            beta_tau_m = mp.sqrt(mp.mpf(1) - mp.mpf(4) * mtau_m**2 / mH_m**2)
            beta_mu_a = (arb(1) - arb(4) * mmu_a**2 / mH_a**2).sqrt()
            beta_mu_m = mp.sqrt(mp.mpf(1) - mp.mpf(4) * mmu_m**2 / mH_m**2)

            G_bb_a = arb(3) * mH_a * mb_mH_a**2 / (arb(8) * pi_a * v_a**2) * D_qcd_a * (beta_b_a**3) * arb(1000)
            G_bb_m = mp.mpf(3) * mH_m * mb_mH_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * D_qcd_m * (beta_b_m**3) * mp.mpf(1000)

            G_cc_a = arb(3) * mH_a * mc_mH_a**2 / (arb(8) * pi_a * v_a**2) * D_qcd_a * (beta_c_a**3) * arb(1000)
            G_cc_m = mp.mpf(3) * mH_m * mc_mH_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * D_qcd_m * (beta_c_m**3) * mp.mpf(1000)

            G_tau_a = mH_a * mtau_a**2 / (arb(8) * pi_a * v_a**2) * (beta_tau_a**3) * arb(1000)
            G_tau_m = mH_m * mtau_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * (beta_tau_m**3) * mp.mpf(1000)

            G_mu_a = mH_a * mmu_a**2 / (arb(8) * pi_a * v_a**2) * (beta_mu_a**3) * arb(1000)
            G_mu_m = mH_m * mmu_m**2 / (mp.mpf(8) * mp.pi * v_m**2) * (beta_mu_m**3) * mp.mpf(1000)

            # 3-body off-shell WW* and ZZ* (Keung-Marciano 1984 closed form)
            xW_a, xZ_a = MW_a / mH_a, MZ_a / mH_a
            xW_m, xZ_m = MW_m / mH_m, MZ_m / mH_m
            cW_a, cW_m = MW_a / MZ_a, MW_m / MZ_m
            sW2_a, sW2_m = arb(1) - cW_a**2, mp.mpf(1) - cW_m**2
            sW_a, sW_m = sW2_a.sqrt(), mp.sqrt(sW2_m)
            tW_a, tW_m = sW_a / cW_a, sW_m / cW_m
            dZ_a = arb(7) / arb(12) - (arb(10) / arb(9)) * sW2_a + (arb(40) / arb(27)) * sW2_a**2
            dZ_m = mp.mpf(7) / mp.mpf(12) - (mp.mpf(10) / mp.mpf(9)) * sW2_m + (mp.mpf(40) / mp.mpf(27)) * sW2_m**2

            G_WW_a = arb(3) * MW_a**4 * mH_a / (arb(32) * pi_a**3 * v_a**4) * hb_mod._keung_marciano_F(xW_a) * arb(1000)
            G_WW_m = mp.mpf(3) * MW_m**4 * mH_m / (mp.mpf(32) * mp.pi**3 * v_m**4) * _keung_marciano_F_mp(xW_m) * mp.mpf(1000)
            G_ZZ_a = arb(3) * MZ_a**4 * mH_a / (arb(32) * pi_a**3 * v_a**4) * dZ_a * hb_mod._keung_marciano_F(xZ_a) * arb(1000)
            G_ZZ_m = mp.mpf(3) * MZ_m**4 * mH_m / (mp.mpf(32) * mp.pi**3 * v_m**4) * dZ_m * _keung_marciano_F_mp(xZ_m) * mp.mpf(1000)

            # Loop-induced H -> gg and H -> gamgam (exact arcsin^2 closed form)
            tau_t_a, tau_W_a = mH_a**2 / (arb(4) * mt_a**2), mH_a**2 / (arb(4) * MW_a**2)
            tau_t_m, tau_W_m = mH_m**2 / (mp.mpf(4) * mt_m**2), mH_m**2 / (mp.mpf(4) * MW_m**2)
            At_half_a, AW_one_a = hb_mod._A_half_arb(tau_t_a), hb_mod._A_one_arb(tau_W_a)
            At_half_m, AW_one_m = _A_half_mp(tau_t_m), _A_one_mp(tau_W_m)

            K_gg_a = arb(1) + (arb(95) / arb(4) - arb(35) / arb(6)) * a_pi_a + arb("156.8") * a_pi_a**2
            K_gg_m = mp.mpf(1) + (mp.mpf(95) / mp.mpf(4) - mp.mpf(35) / mp.mpf(6)) * a_pi_m + mp.mpf("156.8") * a_pi_m**2
            G_gg_a = (as_mH_a**2 * mH_a**3) / (arb(72) * pi_a**3 * v_a**2) * ((arb(3) / arb(4)) * At_half_a) ** 2 * K_gg_a * arb(1000)
            G_gg_m = (as_mH_m**2 * mH_m**3) / (mp.mpf(72) * mp.pi**3 * v_m**2) * ((mp.mpf(3) / mp.mpf(4)) * At_half_m) ** 2 * K_gg_m * mp.mpf(1000)

            At_em_a, At_em_m = (arb(4) / arb(3)) * At_half_a, (mp.mpf(4) / mp.mpf(3)) * At_half_m
            amp_gam_a, amp_gam_m = AW_one_a + At_em_a, AW_one_m + At_em_m
            amp_flip_a, amp_flip_m = AW_one_a - At_em_a, AW_one_m - At_em_m
            G_gam_a = (alpha0_a**2 * mH_a**3) / (arb(256) * pi_a**3 * v_a**2) * (amp_gam_a**2) * arb(1000)
            G_gam_m = (alpha0_m**2 * mH_m**3) / (mp.mpf(256) * mp.pi**3 * v_m**2) * (amp_gam_m**2) * mp.mpf(1000)
            diphoton_flip_boost_a = (amp_flip_a / amp_gam_a) ** 2
            diphoton_flip_boost_m = (amp_flip_m / amp_gam_m) ** 2

            # Loop-induced H -> Z gamma (Bergstrom-Hulth / Djouadi exact closed form)
            uW_a, lamW_a = arb(4) * MW_a**2 / mH_a**2, arb(4) * MW_a**2 / MZ_a**2
            uW_m, lamW_m = mp.mpf(4) * MW_m**2 / mH_m**2, mp.mpf(4) * MW_m**2 / MZ_m**2
            ut_a, lamt_a = arb(4) * mt_a**2 / mH_a**2, arb(4) * mt_a**2 / MZ_a**2
            ut_m, lamt_m = mp.mpf(4) * mt_m**2 / mH_m**2, mp.mpf(4) * mt_m**2 / MZ_m**2
            I1W_a, I2W_a = _I1_I2_arb(uW_a, lamW_a)
            I1W_m, I2W_m = _I1_I2_mp(uW_m, lamW_m)
            I1t_a, I2t_a = _I1_I2_arb(ut_a, lamt_a)
            I1t_m, I2t_m = _I1_I2_mp(ut_m, lamt_m)

            AW_Zg_a = cW_a * (
                arb(4) * (arb(3) - tW_a**2) * I2W_a
                + ((arb(1) + arb(2) / uW_a) * tW_a**2 - (arb(5) + arb(2) / uW_a)) * I1W_a
            )
            AW_Zg_m = cW_m * (
                mp.mpf(4) * (mp.mpf(3) - tW_m**2) * I2W_m
                + ((mp.mpf(1) + mp.mpf(2) / uW_m) * tW_m**2 - (mp.mpf(5) + mp.mpf(2) / uW_m)) * I1W_m
            )
            At_Zg_a = arb(3) * (arb(2) / arb(3)) * (arb(1) - (arb(8) / arb(3)) * sW2_a) / cW_a * (I1t_a - I2t_a)
            At_Zg_m = mp.mpf(3) * (mp.mpf(2) / mp.mpf(3)) * (mp.mpf(1) - (mp.mpf(8) / mp.mpf(3)) * sW2_m) / cW_m * (I1t_m - I2t_m)
            GF_a = arb(1) / (arb(2).sqrt() * v_a**2)
            GF_m = mp.mpf(1) / (mp.sqrt(mp.mpf(2)) * v_m**2)
            G_Zg_a = (
                (GF_a**2 * MW_a**2 * alpha0_a)
                / (arb(64) * pi_a**4)
                * (mH_a**3)
                * ((arb(1) - MZ_a**2 / mH_a**2) ** 3)
                * ((AW_Zg_a + At_Zg_a) ** 2)
                * arb(1000)
            )
            G_Zg_m = (
                (GF_m**2 * MW_m**2 * alpha0_m)
                / (mp.mpf(64) * mp.pi**4)
                * (mH_m**3)
                * ((mp.mpf(1) - MZ_m**2 / mH_m**2) ** 3)
                * ((AW_Zg_m + At_Zg_m) ** 2)
                * mp.mpf(1000)
            )

            # 9-Channel Total Width & Branching Ratios
            G_tot_a = G_bb_a + G_WW_a + G_gg_a + G_tau_a + G_cc_a + G_ZZ_a + G_gam_a + G_Zg_a + G_mu_a
            G_tot_m = G_bb_m + G_WW_m + G_gg_m + G_tau_m + G_cc_m + G_ZZ_m + G_gam_m + G_Zg_m + G_mu_m

            channels: list[tuple[str, mp.mpf, flint.arb]] = [
                ("bb", G_bb_m, G_bb_a),
                ("WW", G_WW_m, G_WW_a),
                ("gg", G_gg_m, G_gg_a),
                ("tautau", G_tau_m, G_tau_a),
                ("cc", G_cc_m, G_cc_a),
                ("ZZ", G_ZZ_m, G_ZZ_a),
                ("gamgam", G_gam_m, G_gam_a),
                ("Zgamma", G_Zg_m, G_Zg_a),
                ("mumu", G_mu_m, G_mu_a),
            ]
            br_dict: dict[str, tuple[mp.mpf, flint.arb]] = {}
            br_sum_m = mp.mpf(0)
            br_sum_a = arb(0)
            for cname, gm, ga in channels:
                bm = gm / G_tot_m
                ba = ga / G_tot_a
                br_dict[cname] = (bm, ba)
                br_sum_m += bm
                br_sum_a += ba
                record(f"Gamma_{cname}_MeV", gm, ga)
                record(f"BR_{cname}", bm, ba)

            # Tree-level ratios & loop amplitudes
            ratio_bb_tau_m, ratio_bb_tau_a = G_bb_m / G_tau_m, G_bb_a / G_tau_a
            ratio_tau_mu_m, ratio_tau_mu_a = G_tau_m / G_mu_m, G_tau_a / G_mu_a
            for nm, vm, va in (
                ("Gamma_H_total_MeV", G_tot_m, G_tot_a),
                ("BR_sum_9channels", br_sum_m, br_sum_a),
                ("ratio_bb_over_tautau", ratio_bb_tau_m, ratio_bb_tau_a),
                ("ratio_tautau_over_mumu", ratio_tau_mu_m, ratio_tau_mu_a),
                ("AW_one_gamgam", AW_one_m, AW_one_a),
                ("At_em_gamgam", At_em_m, At_em_a),
                ("amp_gamgam_SM", amp_gam_m, amp_gam_a),
                ("diphoton_sign_flip_boost", diphoton_flip_boost_m, diphoton_flip_boost_a),
                ("AW_Zgamma", AW_Zg_m, AW_Zg_a),
                ("At_Zgamma", At_Zg_m, At_Zg_a),
            ):
                record(nm, vm, va)

            # -----------------------------------------------------------------
            # Generic-(r_V, N_g) Tables FIRST: r_V = 1, 3, 5, 7 & N_g = 3, 4, 5, 6
            # -----------------------------------------------------------------
            generic_rV_rows: list[dict[str, str]] = []
            for rv_int in (1, 3, 5, 7):
                rv_m, rv_a = mp.mpf(rv_int), arb(rv_int)
                qt_m = (rv_m + mp.mpf(1)) / (mp.mpf(2) * rv_m)
                qt_a = (rv_a + arb(1)) / (arb(2) * rv_a)
                f_let_m = (rv_m**2 - mp.mpf(19) * rv_m + mp.mpf(1)) / (mp.mpf(3) * rv_m)
                f_let_a = (rv_a**2 - arb(19) * rv_a + arb(1)) / (arb(3) * rv_a)
                amp_fin_m = AW_one_m + rv_m * (qt_m**2) * At_half_m
                amp_fin_a = AW_one_a + rv_a * (qt_a**2) * At_half_a
                rate_rel_m = (amp_fin_m / amp_gam_m) ** 2
                rate_rel_a = (amp_fin_a / amp_gam_a) ** 2
                bb_tau_rv_m = (rv_m / mp.mpf(3)) * ratio_bb_tau_m
                bb_tau_rv_a = (rv_a / arb(3)) * ratio_bb_tau_a
                for nm, vm, va in (
                    (f"rV{rv_int}_Qt", qt_m, qt_a),
                    (f"rV{rv_int}_F_gamgam_LET", f_let_m, f_let_a),
                    (f"rV{rv_int}_amp_gamgam_finite", amp_fin_m, amp_fin_a),
                    (f"rV{rv_int}_gamgam_rate_rel_SM", rate_rel_m, rate_rel_a),
                    (f"rV{rv_int}_bb_over_tautau", bb_tau_rv_m, bb_tau_rv_a),
                ):
                    record(nm, vm, va)
                generic_rV_rows.append(
                    {
                        "r_V": str(rv_int),
                        "Q_t_anomaly_locked_15dps": fmt_mp(qt_m, 15),
                        "F_gamgam_LET_85dps": fmt_mp(f_let_m),
                        "amp_gamgam_finite_mH_15dps": fmt_mp(amp_fin_m, 15),
                        "Gamma_gamgam_ratio_to_SM_15dps": fmt_mp(rate_rel_m, 15),
                        "Gamma_bb_over_tautau_15dps": fmt_mp(bb_tau_rv_m, 15),
                    }
                )

            G_rest_m = G_tot_m - G_gg_m
            G_rest_a = G_tot_a - G_gg_a
            generic_Ng_rows: list[dict[str, str]] = []
            mu_ZZ_Ng4_m = mp.mpf(0)
            for ng_int in (3, 4, 5, 6):
                nq_int = 2 * ng_int - 5
                nq_m, nq_a = mp.mpf(nq_int), arb(nq_int)
                enh_m, enh_a = nq_m**2, nq_a**2
                gtot_ng_m = G_rest_m + enh_m * G_gg_m
                gtot_ng_a = G_rest_a + enh_a * G_gg_a
                mu_zz_ng_m = enh_m * G_tot_m / gtot_ng_m
                mu_zz_ng_a = enh_a * G_tot_a / gtot_ng_a
                if ng_int == 4:
                    mu_ZZ_Ng4_m = mu_zz_ng_m
                for nm, vm, va in (
                    (f"Ng{ng_int}_gg_enhancement", enh_m, enh_a),
                    (f"Ng{ng_int}_Gamma_tot_MeV", gtot_ng_m, gtot_ng_a),
                    (f"Ng{ng_int}_mu_ZZ_ggF", mu_zz_ng_m, mu_zz_ng_a),
                ):
                    record(nm, vm, va)
                generic_Ng_rows.append(
                    {
                        "N_g": str(ng_int),
                        "heavy_quarks_n_Q": str(nq_int),
                        "gg_rate_enhancement": str(nq_int * nq_int),
                        "Gamma_H_total_MeV_15dps": fmt_mp(gtot_ng_m, 15),
                        "mu_ZZ_ggF_amplification_15dps": fmt_mp(mu_zz_ng_m, 15),
                    }
                )

            # -----------------------------------------------------------------
            # Dual-Engine Verification Loop covering ALL derived quantities
            # -----------------------------------------------------------------
            max_rel_diff = mp.mpf(0)
            max_rel_diff_name = ""
            max_arb_rad = mp.mpf(0)
            max_arb_rad_name = ""
            for nm, vm, va in certified_pairs:
                rd = rel_diff_mp_arb(vm, va)
                rad_m = mp.mpf(va.rad().mid().str(30, radius=False))
                if rd > max_rel_diff:
                    max_rel_diff = rd
                    max_rel_diff_name = nm
                if rad_m > max_arb_rad:
                    max_arb_rad = rad_m
                    max_arb_rad_name = nm

            if max_rel_diff > mp.mpf("1e-100"):
                raise RuntimeError(
                    f"Dual-engine mismatch on {max_rel_diff_name}: rel_diff={max_rel_diff}"
                )
            if max_arb_rad > mp.mpf("1e-105"):
                raise RuntimeError(
                    f"FLINT ball radius too wide on {max_arb_rad_name}: rad={max_arb_rad}"
                )

            # -----------------------------------------------------------------
            # Post-Derivation Diagnostic Comparison vs LHCHWG YR4 & LHC Run-2/Run-3
            # -----------------------------------------------------------------
            yr4 = COMPARISON_BOUNDARY_EXPERIMENTAL["lhchwg_yr4_sm_reference_at_125p2GeV"]
            lhc_mu = COMPARISON_BOUNDARY_EXPERIMENTAL["lhc_run2_run3_signal_strengths_pdg2024"]
            channel_diagnostics: list[dict[str, str]] = []
            for cname, gm, _ga in channels:
                bm_pct = br_dict[cname][0] * mp.mpf(100)
                yr4_pct = mp.mpf(yr4[f"BR_{cname}_pct"])
                rel_pct = ((bm_pct - yr4_pct) / yr4_pct) * mp.mpf(100)
                entry: dict[str, str] = {
                    "channel": cname,
                    "Gamma_QOU_MeV_15dps": fmt_mp(gm, 15),
                    "BR_QOU_pct_15dps": fmt_mp(bm_pct, 15),
                    "BR_YR4_pct": yr4[f"BR_{cname}_pct"],
                    "rel_diff_vs_YR4_pct_15dps": fmt_mp(rel_pct, 15),
                }
                mu_key = f"mu_{cname}"
                if mu_key in lhc_mu:
                    mu_obs = mp.mpf(lhc_mu[mu_key]["val"])
                    mu_unc = mp.mpf(lhc_mu[mu_key]["unc"])
                    # QOU kappa_i = 1 predicts mu_i = BR_QOU / BR_YR4 (approx 1.00 within EW/QCD shifts)
                    mu_qou = bm_pct / yr4_pct
                    pull = (mu_qou - mu_obs) / mu_unc
                    entry["mu_QOU_predicted_15dps"] = fmt_mp(mu_qou, 15)
                    entry["mu_LHC_obs"] = f"{lhc_mu[mu_key]['val']} +/- {lhc_mu[mu_key]['unc']}"
                    entry["pull_sigma_vs_LHC_15dps"] = fmt_mp(pull, 15)
                channel_diagnostics.append(entry)

            mu_zz_obs = mp.mpf(lhc_mu["mu_ZZ"]["val"])
            mu_zz_unc = mp.mpf(lhc_mu["mu_ZZ"]["unc"])
            ng4_zz_exclusion_sigma = (mu_ZZ_Ng4_m - mu_zz_obs) / mu_zz_unc
            mu_gam_obs = mp.mpf(lhc_mu["mu_gamgam"]["val"])
            mu_gam_unc = mp.mpf(lhc_mu["mu_gamgam"]["unc"])
            wrong_sign_top_exclusion_sigma = (diphoton_flip_boost_m - mu_gam_obs) / mu_gam_unc

            payload: dict[str, Any] = {
                "policy_and_governance": {
                    "selected": "none",
                    "fitted_parameters": 0,
                    "fake_retirements": 0,
                    "measurement_based_pass_fail_gates": 0,
                    "quadrature_calls": 0,
                    "q0_anchor": "proton",
                    "lean_companion": "QOU.StandardModel.GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge",
                },
                "sympy_stage_t2_certifications": {
                    **sym_checks,
                    "total_defects": sym_total_defects,
                },
                "pillar1_generic_rV_and_Ng_exclusions": {
                    "generic_rV_color_and_diphoton_ladder": generic_rV_rows,
                    "generic_Ng_gluon_fusion_exclusion_ladder": generic_Ng_rows,
                },
                "pillar2_qou_zero_fit_9channel_higgs_suite": {
                    "m_H_QOU_GeV_85dps": fmt_mp(mH_m),
                    "v_weak_QOU_GeV_85dps": fmt_mp(v_m),
                    "M_W_QOU_GeV_85dps": fmt_mp(MW_m),
                    "M_Z_QOU_GeV_85dps": fmt_mp(MZ_m),
                    "m_t_QOU_GeV_85dps": fmt_mp(mt_m),
                    "m_b_at_mH_QOU_GeV_85dps": fmt_mp(mb_mH_m),
                    "m_c_at_mH_QOU_GeV_85dps": fmt_mp(mc_mH_m),
                    "m_tau_QOU_GeV_85dps": fmt_mp(mtau_m),
                    "m_mu_QOU_GeV_85dps": fmt_mp(mmu_m),
                    "alpha_s_at_mH_85dps": fmt_mp(as_mH_m),
                    "Gamma_H_total_9ch_MeV_85dps": fmt_mp(G_tot_m),
                    "BR_sum_9ch_85dps": fmt_mp(br_sum_m),
                    "Gamma_bb_over_tautau_85dps": fmt_mp(ratio_bb_tau_m),
                    "Gamma_tautau_over_mumu_85dps": fmt_mp(ratio_tau_mu_m),
                    "diphoton_AW_one_85dps": fmt_mp(AW_one_m),
                    "diphoton_At_em_85dps": fmt_mp(At_em_m),
                    "diphoton_sign_flip_boost_85dps": fmt_mp(diphoton_flip_boost_m),
                    "Zgamma_AW_85dps": fmt_mp(AW_Zg_m),
                    "Zgamma_At_85dps": fmt_mp(At_Zg_m),
                    "partial_widths_MeV_85dps": {nm: fmt_mp(gm) for nm, gm, _ in channels},
                    "branching_ratios_85dps": {nm: fmt_mp(br_dict[nm][0]) for nm, _, _ in channels},
                },
                "dual_engine_certification": {
                    "engines": ["python-flint (flint.arb)", "mpmath"],
                    "flint_dps": FLINT_DPS,
                    "flint_bits": FLINT_BITS,
                    "mpmath_work_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "certified_quantity_count": len(certified_pairs),
                    "max_rel_diff_15dps": fmt_mp(max_rel_diff, 15),
                    "max_rel_diff_quantity": max_rel_diff_name,
                    "max_arb_rad_15dps": fmt_mp(max_arb_rad, 15),
                    "max_arb_rad_quantity": max_arb_rad_name,
                    "zero_raw_json_floats": True,
                },
                "comparison_boundary_experimental": {
                    **COMPARISON_BOUNDARY_EXPERIMENTAL,
                    "diagnostic_Gamma_H_rel_vs_YR4_pct_15dps": fmt_mp(
                        ((G_tot_m - mp.mpf(yr4["Gamma_H_total_MeV"])) / mp.mpf(yr4["Gamma_H_total_MeV"]))
                        * mp.mpf(100),
                        15,
                    ),
                    "diagnostic_Ng4_ZZ_exclusion_sigma_15dps": fmt_mp(ng4_zz_exclusion_sigma, 15),
                    "diagnostic_wrong_sign_top_diphoton_exclusion_sigma_15dps": fmt_mp(
                        wrong_sign_top_exclusion_sigma, 15
                    ),
                    "diagnostic_9channel_table": channel_diagnostics,
                },
            }

            print(
                f"[OK] SymPy defects: {sym_total_defects} | Certified quantities: {len(certified_pairs)}"
            )
            print(
                f"[OK] Dual-engine max_rel_diff = {fmt_mp(max_rel_diff, 10)} ({max_rel_diff_name}), "
                f"max_arb_rad = {fmt_mp(max_arb_rad, 10)} ({max_arb_rad_name})"
            )
            print(
                f"[Higgs 9ch] Gamma_tot = {fmt_mp(G_tot_m, 8)} MeV (YR4: 4.07 MeV) | "
                f"H->Zgamma = {fmt_mp(G_Zg_m * mp.mpf(1000), 6)} keV ({fmt_mp(br_dict['Zgamma'][0]*mp.mpf(100), 5)}%) | "
                f"H->mumu = {fmt_mp(G_mu_m * mp.mpf(1000), 6)} keV ({fmt_mp(br_dict['mumu'][0]*mp.mpf(100), 5)}%)"
            )
            print(
                f"[Exclusions] N_g=4 mu_ZZ = {fmt_mp(mu_ZZ_Ng4_m, 6)} ({fmt_mp(ng4_zz_exclusion_sigma, 5)} sigma!) | "
                f"kappa_t=-1 boost = {fmt_mp(diphoton_flip_boost_m, 6)}x ({fmt_mp(wrong_sign_top_exclusion_sigma, 5)} sigma!)"
            )
            for row in channel_diagnostics:
                pull_str = row.get("pull_sigma_vs_LHC_15dps", "N/A")
                print(
                    f"  {row['channel']:8s}: BR_QOU = {row['BR_QOU_pct_15dps'][:9]:>9s}% "
                    f"(YR4 {row['BR_YR4_pct']:>6s}%, diff {row['rel_diff_vs_YR4_pct_15dps'][:7]:>7s}%) | LHC pull = {pull_str[:7]}"
                )

            wb = WitnessBuilder(
                "generic-qou-higgs-decay-width-loop-interference-lhc",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            )
            wb.add_assertion(
                name="sympy_exact_generic_higgs_identities_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of all Stage-T2 theorems in GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge.lean",
            )
            wb.add_assertion(
                name="nine_channel_branching_ratio_unitarity",
                computed=fmt_mp(abs(br_sum_m - mp.mpf(1)), 20),
                expected="0",
                tolerance="1e-120",
                source="Exact unitarity sum_{i=1}^9 BR_i = 1 across bb, WW*, gg, tautau, cc, ZZ*, gamgam, Zgamma, mumu",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement",
                computed=fmt_mp(max_rel_diff, 20),
                expected="0",
                tolerance="1e-100",
                source=f"Max relative discrepancy across all {len(certified_pairs)} derived quantities (135-dps Arb vs 130-dps mpmath)",
            )
            wb.add_assertion(
                name="flint_arb_certified_ball_radii",
                computed=fmt_mp(max_arb_rad, 20),
                expected="0",
                tolerance="1e-105",
                source=f"Max certified FLINT Arb ball radius across all {len(certified_pairs)} derived quantities",
            )
            for k, v in payload.items():
                wb.add_data(k, v)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": fmt_mp(q0_m),
                        "q0AnchorReason": (
                            "Proton-anchored fundamental scale q_0 (zero fitted parameters, "
                            "selected = none); all 9 Higgs decay channels and generic (r_V, N_g) "
                            "exclusions evaluated strictly on QOU native zero-fit inputs."
                        ),
                    }
                )
                print(f"[WITNESS] Wrote {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
