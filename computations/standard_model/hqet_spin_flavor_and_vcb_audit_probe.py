#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge (HQET 1/m_Q quadratic hyperfine invariant across D*/D, Ds*/Ds, B*/B, Bs*/Bs and Sigma_c, Xi_c', Sigma_b, Xi_b' heavy-baryon doublets with #21818 chromomagnetic RG running, Bjorken rho^2 >= 1/4 and Uraltsev rho^2 >= 3/4 sum rules, and #21750 Stage 4A / #21851 Bring arm6 |V_cb| and |V_ub| audit vs HFLAV 2024 exclusive vs. inclusive).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
Heavy-Quark Spin-Flavor Symmetry (HQET), Exact 1/m_Q Hyperfine Invariant,
Bjorken / Uraltsev Sum Rules for the Isgur-Wise Slope rho^2, and
Exclusive vs. Inclusive |V_cb| / |V_ub| Audit.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 Module, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/HQETSpinFlavorSymmetryAndVcbAuditBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps witness output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero AST float literals
  - Zero measurement-based pass/fail gates; all PDG 2024 / HFLAV 2024 / FNAL-MILC / HPQCD
    benchmarks isolated strictly in `COMPARISON_BOUNDARY_EXPERIMENTAL`.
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

CAL_M_P_OVER_M_E_STR = "1836.152673426"

# Tier-2 lattice zero-recoil F(1) and EW radiative enhancement eta_EW (FNAL/MILC 2022, Sirlin 1982)
ETA_EW_STR = "1.0066"
FNAL_MILC_F1_DSTAR_STR = "0.906"
FNAL_MILC_F1_DSTAR_UNC_STR = "0.013"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: Published PDG 2024 hadron masses, HFLAV 2024 exclusive/inclusive "
        "|V_cb| and |V_ub| averages, HFLAV Isgur-Wise slope rho^2, and FNAL/MILC-HPQCD lattice "
        "F(1) enter strictly as post-derivation comparison targets and never feed back into derivations."
    ),
    "heavy_meson_masses_pdg2024_GeV": {
        "D_pm": "1.86966",
        "Dstar_pm": "2.01026",
        "D_0": "1.86484",
        "Dstar_0": "2.00685",
        "D_s": "1.96835",
        "Dstar_s": "2.1122",
        "B_pm": "5.27934",
        "B_0": "5.27966",
        "Bstar": "5.32471",
        "B_s": "5.36692",
        "Bstar_s": "5.4154",
    },
    "heavy_baryon_masses_pdg2024_MeV": {
        "Sigma_c_pp": "2453.97",
        "Sigma_c_star_pp": "2518.41",
        "Xi_c_prime_p": "2578.2",
        "Xi_c_star_p": "2645.57",
        "Sigma_b_avg": "5813.10",
        "Sigma_b_star_avg": "5832.53",
        "Xi_b_prime_m": "5935.02",
        "Xi_b_star_m": "5955.33",
    },
    "isgur_wise_hflav2024": {
        "rho2_cln_bgl_central": "1.12",
        "rho2_cln_bgl_unc": "0.03",
        "eta_EW_F1_Vcb_x1e3": "35.61",
        "eta_EW_F1_Vcb_unc_x1e3": "0.43",
        "F1_fnal_milc": FNAL_MILC_F1_DSTAR_STR,
        "F1_fnal_milc_unc": FNAL_MILC_F1_DSTAR_UNC_STR,
    },
    "vcb_vub_hflav2024_and_pdg2024": {
        "hflav24_Vcb_excl_x1e3": "39.8",
        "hflav24_Vcb_excl_unc_x1e3": "0.6",
        "hflav24_Vcb_incl_x1e3": "42.2",
        "hflav24_Vcb_incl_unc_x1e3": "0.5",
        "pdg24_Vcb_global_x1e3": "41.83",
        "pdg24_Vcb_global_unc_x1e3": "0.79",
        "hflav24_Vub_excl_x1e3": "3.51",
        "hflav24_Vub_excl_unc_x1e3": "0.12",
        "hflav24_Vub_incl_x1e3": "4.19",
        "hflav24_Vub_incl_unc_x1e3": "0.17",
        "pdg24_Vub_global_x1e3": "3.732",
        "pdg24_Vub_global_unc_x1e3": "0.090",
        "pdg24_Vub_over_Vcb": "0.0892",
        "pdg24_Vub_over_Vcb_unc": "0.0027",
        "lhcb_Lambda_b_Vub_over_Vcb": "0.083",
        "lhcb_Lambda_b_Vub_over_Vcb_unc": "0.006",
        "pdg24_mb_msbar_GeV": "4.183",
        "pdg24_mb_msbar_unc_GeV": "0.007",
    },
}


def fmt_mp(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = 10) -> str:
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
    """Exact SymPy verification mirroring all Stage-T2 ring identities in Lean."""
    mQ, Mstar, M, barLam, cH, muG = sp.symbols("mQ Mstar M barLam cH muG")
    mc, mb, dMc, dMb, cB, muc, mub, Rbc = sp.symbols("mc mb dMc dMb cB muc mub Rbc")
    MV, MP, M32, M12 = sp.symbols("MV MP M32 M12")
    S12, S32 = sp.symbols("S12 S32")
    F1, Vex, Kincl, Vincl = sp.symbols("F1 Vex Kincl Vincl")
    m1, m2, V1, V2 = sp.symbols("m1 m2 V1 V2")

    # Section 1: HQET 1/m_Q hyperfine invariant & spin-average cancellation
    h_lin = cH * muG / (2 * mQ)
    p1a = sp.simplify(2 * mQ * ((M + h_lin) ** 2 - M**2) - (2 * M + h_lin) * (cH * muG))
    p1b = sp.simplify(
        (2 * mQ * (Mstar**2 - M**2 - cH * muG) - 2 * barLam * cH * muG).subs(
            Mstar, M + cH * muG / (2 * mQ)
        ).subs(barLam, M + cH * muG / (4 * mQ) - mQ)
    )
    p1c = sp.simplify(
        (2 * mb * dMb - 2 * Rbc * mc * dMc)
        .subs(dMc, cB * muc / (2 * mc))
        .subs(dMb, cB * mub / (2 * mb))
        .subs(mub, Rbc * muc)
    )
    Mbar_m = (3 * MV + MP) / 4
    p1d = sp.simplify(3 * (MV - Mbar_m) + (MP - Mbar_m))
    Mbar_b = (2 * M32 + M12) / 3
    p1e = sp.simplify(2 * (M32 - Mbar_b) + (M12 - Mbar_b))
    s1_defects = int(p1a != 0) + int(p1b != 0) + int(p1c != 0) + int(p1d != 0) + int(p1e != 0)

    # Section 2: Bjorken & Uraltsev sum-rule identities + canonical dipole realization
    rho2_bj = (1 + 4 * S12 + 8 * S32) / 4
    p2a = sp.simplify((4 * rho2_bj - (3 + 12 * S12)).subs(S32, S12 + sp.Rational(1, 4)))
    p2b = sp.simplify(4 * (sp.Rational(1, 3) - sp.Rational(1, 12)) - 1)
    p2c = sp.simplify(1 + 4 * sp.Rational(1, 12) + 8 * sp.Rational(1, 3) - 4)
    s2_defects = int(p2a != 0) + int(p2b != 0) + int(p2c != 0)

    # Section 3: Exclusive vs inclusive |V_cb| cleared ratio & m_b^5 scaling
    Yex = F1 * Vex
    Gincl = Kincl * mb**5 * Vincl**2
    p3a = sp.expand(Gincl * F1**2 * Vex**2 - Kincl * mb**5 * Yex**2 * Vincl**2)
    G_same = Kincl * m1**5 * V1**2
    p3b = sp.simplify((G_same - Kincl * m2**5 * V2**2).subs(V2**2, (m1 / m2) ** 5 * V1**2))
    s3_defects = int(p3a != 0) + int(p3b != 0)

    return {
        "section1_hqet_hyperfine_and_spin_avg_defects": s1_defects,
        "section2_bjorken_uraltsev_sum_rules_defects": s2_defects,
        "section3_excl_incl_vcb_ratio_defects": s3_defects,
    }


def load_upstream_witness_strings() -> dict[str, str]:
    """Load exact 85-dps strings from merged QOU witnesses (#21750, #21770, #21818, #21819, #21851)."""
    w770 = json.loads(
        (REPO_ROOT / "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]
    gj = w770["pillar1_quarks_md_minus_mu_and_top"]["six_quark_families_BD1_k14"]["GJ_norm_qdim3"][
        "after_SO10_45_cQ_and_unimodular_cup_GST"
    ]

    w818 = json.loads(
        (REPO_ROOT / "computations/standard_model/chiral-weinberg-and-chromomagnetic-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pillar3_hqet_chromomagnetic_running_85dps"]

    w819 = json.loads(
        (REPO_ROOT / "computations/standard_model/pseudoscalar-decay-constants-and-flavor-locks-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pseudoscalar_decay_constants_and_hqet"]

    w750 = json.loads(
        (REPO_ROOT / "computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pillar_a_unimodular_cup_ckm_closure"]["arms"]

    # Extract full 85-dps V_cb and V_ub for Stage 4A and Stage 2 baseline from #21750 / #21829
    s4a = w750["stage4A_unimodular_cup_ribbon_ad"]
    s2 = w750["stage2_wave14_unframed"]

    def extract_85_mod(arm_dict: dict[str, Any], key: str) -> str:
        # Check nested comparison / moduli_85dps structures
        for v in arm_dict.values():
            if isinstance(v, dict) and key in v and isinstance(v[key], dict) and "value_85dps" in v[key]:
                return v[key]["value_85dps"]
        raise RuntimeError(f"Could not find 85-dps {key} in #21750 arm {arm_dict.get('arm_id')}")

    w851 = json.loads(
        (REPO_ROOT / "computations/standard_model/bring-sector-chart-transition-and-koide-isogeny-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pillar_1_bring_vw_sector_chart_transition"]["arms"][6]["key_values_85dps"]

    wbq = json.loads(
        (REPO_ROOT / "computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]

    return {
        "m_c_msbar_GeV": gj["m_c_msbar_GeV_85dps_21727_invariant"],
        "m_b_msbar_GeV": gj["m_b_msbar_GeV_85dps"],
        "m_c_pole_1L_GeV": wbq["charm_k7_F11"]["m_pole_1loop_gev"],
        "m_c_pole_2L_GeV": wbq["charm_k7_F11"]["m_pole_2loop_gev"],
        "m_b_pole_1L_GeV": wbq["bottom_k7"]["m_pole_1loop_gev"],
        "m_b_pole_2L_GeV": wbq["bottom_k7"]["m_pole_2loop_gev"],
        "R_bc_1L": w818["R_bc_anchor_free_1L_85dps"],
        "R_bc_2L": w818["R_bc_anchor_free_2L_85dps"],
        "dM2_D_1L_GeV2": w818["mu0_mp_1L_D_GeV2_85dps"],
        "dM2_B_1L_GeV2": w818["mu0_mp_1L_B_GeV2_85dps"],
        "dM2_D_2L_GeV2": w818["mu0_mp_2L_D_GeV2_85dps"],
        "dM2_B_2L_GeV2": w818["mu0_mp_2L_B_GeV2_85dps"],
        "f_K_over_f_pi": w819["f_K_over_f_pi_GL85_85dps"],
        "stage4A_V_cb": extract_85_mod(s4a, "V_cb"),
        "stage4A_V_ub": extract_85_mod(s4a, "V_ub"),
        "stage2_V_cb": extract_85_mod(s2, "V_cb"),
        "stage2_V_ub": extract_85_mod(s2, "V_ub"),
        "bring_arm6_V_cb": w851["V_cb"],
        "bring_arm6_V_ub": w851["V_ub"],
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="HQET Spin-Flavor 1/m_Q Hyperfine Invariant, Bjorken/Uraltsev Sum Rules, and |V_cb|/|V_ub| Audit Probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Run checks without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())
    up = load_upstream_witness_strings()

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
            p_m, p_a = mp.mpf(1) / q0_m, arb(1) / q0_a
            q2_m, q2_a = q0_m + p_m, q0_a + p_a
            q3_m, q3_a = q0_m**2 + mp.mpf(1) + p_m**2, q0_a**2 + arb(1) + p_a**2

            me_m, me_a = mp.mpf(M_E_MEV_STR), arb(M_E_MEV_STR)
            mp_over_me_m, mp_over_me_a = mp.mpf(CAL_M_P_OVER_M_E_STR), arb(CAL_M_P_OVER_M_E_STR)
            mp_GeV_m = me_m * mp_over_me_m / mp.mpf(1000)
            mp_GeV_a = me_a * mp_over_me_a / arb(1000)
            Delta_M0_sq_m = (q2_m / q3_m) * mp_GeV_m**2
            Delta_M0_sq_a = (q2_a / q3_a) * mp_GeV_a**2

            # Load upstream heavy-quark & HQET running parameters
            mc_ms_m, mc_ms_a = mp.mpf(up["m_c_msbar_GeV"]), arb(up["m_c_msbar_GeV"])
            mb_ms_m, mb_ms_a = mp.mpf(up["m_b_msbar_GeV"]), arb(up["m_b_msbar_GeV"])
            mc_p1_m, mc_p1_a = mp.mpf(up["m_c_pole_1L_GeV"]), arb(up["m_c_pole_1L_GeV"])
            mb_p1_m, mb_p1_a = mp.mpf(up["m_b_pole_1L_GeV"]), arb(up["m_b_pole_1L_GeV"])
            mc_p2_m, mc_p2_a = mp.mpf(up["m_c_pole_2L_GeV"]), arb(up["m_c_pole_2L_GeV"])
            mb_p2_m, mb_p2_a = mp.mpf(up["m_b_pole_2L_GeV"]), arb(up["m_b_pole_2L_GeV"])
            R1L_m, R1L_a = mp.mpf(up["R_bc_1L"]), arb(up["R_bc_1L"])
            R2L_m, R2L_a = mp.mpf(up["R_bc_2L"]), arb(up["R_bc_2L"])
            dM2_D_1L_m, dM2_D_1L_a = mp.mpf(up["dM2_D_1L_GeV2"]), arb(up["dM2_D_1L_GeV2"])
            dM2_B_1L_m, dM2_B_1L_a = mp.mpf(up["dM2_B_1L_GeV2"]), arb(up["dM2_B_1L_GeV2"])
            dM2_D_2L_m, dM2_D_2L_a = mp.mpf(up["dM2_D_2L_GeV2"]), arb(up["dM2_D_2L_GeV2"])
            dM2_B_2L_m, dM2_B_2L_a = mp.mpf(up["dM2_B_2L_GeV2"]), arb(up["dM2_B_2L_GeV2"])
            fK_fpi_m, fK_fpi_a = mp.mpf(up["f_K_over_f_pi"]), arb(up["f_K_over_f_pi"])

            # Strange-flavor SU(3)_f chromomagnetic wavefunction enhancement via sqrt(f_K / f_pi)
            # (linear in light-quark decay-constant ratio: f_Ds/f_D ~ sqrt(f_K/f_pi) ~ 1.080)
            su3_s_enh_m, su3_s_enh_a = mp.sqrt(fK_fpi_m), fK_fpi_a.sqrt()
            dM2_Ds_1L_m, dM2_Ds_1L_a = su3_s_enh_m * dM2_D_1L_m, su3_s_enh_a * dM2_D_1L_a
            dM2_Bs_1L_m, dM2_Bs_1L_a = su3_s_enh_m * dM2_B_1L_m, su3_s_enh_a * dM2_B_1L_a

            # ==================================================================
            # PILLAR 1: Heavy-Meson & Heavy-Baryon 1/m_Q Hyperfine Invariant
            # ==================================================================
            pdg_m = COMPARISON_BOUNDARY_EXPERIMENTAL["heavy_meson_masses_pdg2024_GeV"]
            meson_doublets_spec = [
                ("Dstar_pm_vs_D_pm", pdg_m["Dstar_pm"], pdg_m["D_pm"], dM2_D_1L_m, dM2_D_1L_a, dM2_D_2L_m, dM2_D_2L_a),
                ("Dstar_0_vs_D_0", pdg_m["Dstar_0"], pdg_m["D_0"], dM2_D_1L_m, dM2_D_1L_a, dM2_D_2L_m, dM2_D_2L_a),
                ("Dstar_s_vs_D_s", pdg_m["Dstar_s"], pdg_m["D_s"], dM2_Ds_1L_m, dM2_Ds_1L_a, su3_s_enh_m * dM2_D_2L_m, su3_s_enh_a * dM2_D_2L_a),
                ("Bstar_vs_B_pm", pdg_m["Bstar"], pdg_m["B_pm"], dM2_B_1L_m, dM2_B_1L_a, dM2_B_2L_m, dM2_B_2L_a),
                ("Bstar_vs_B_0", pdg_m["Bstar"], pdg_m["B_0"], dM2_B_1L_m, dM2_B_1L_a, dM2_B_2L_m, dM2_B_2L_a),
                ("Bstar_s_vs_B_s", pdg_m["Bstar_s"], pdg_m["B_s"], dM2_Bs_1L_m, dM2_Bs_1L_a, su3_s_enh_m * dM2_B_2L_m, su3_s_enh_a * dM2_B_2L_a),
            ]
            meson_doublets_out: list[dict[str, Any]] = []
            pdg_dM2_map: dict[str, tuple[mp.mpf, arb]] = {}
            for lbl, mv_s, mp_s, q1_m, q1_a, q2_lm, q2_la in meson_doublets_spec:
                mv_m, mv_a = mp.mpf(mv_s), arb(mv_s)
                mp_mm, mp_ma = mp.mpf(mp_s), arb(mp_s)
                dM2_exp_m, dM2_exp_a = mv_m**2 - mp_mm**2, mv_a**2 - mp_ma**2
                mbar_m = (mp.mpf(3) * mv_m + mp_mm) / mp.mpf(4)
                mbar_a = (arb(3) * mv_a + mp_ma) / arb(4)
                pdg_dM2_map[lbl] = (dM2_exp_m, dM2_exp_a)
                meson_doublets_out.append(
                    {
                        "doublet": lbl,
                        "QOU_1L_dM2_GeV2_85dps": record(f"meson_{lbl}_qou1L", q1_m, q1_a),
                        "QOU_2L_dM2_GeV2_85dps": record(f"meson_{lbl}_qou2L", q2_lm, q2_la),
                        "PDG24_dM2_GeV2_85dps": record(f"meson_{lbl}_pdg", dM2_exp_m, dM2_exp_a),
                        "PDG24_spin_avg_Mbar_GeV_85dps": record(f"meson_{lbl}_Mbar", mbar_m, mbar_a),
                        "QOU_1L_rel_err_pct": fmt_short(mp.mpf(100) * (q1_m - dM2_exp_m) / dM2_exp_m, 8),
                        "QOU_2L_rel_err_pct": fmt_short(mp.mpf(100) * (q2_lm - dM2_exp_m) / dM2_exp_m, 8),
                        "naive_DeltaM0sq_rel_err_pct": fmt_short(
                            mp.mpf(100) * (Delta_M0_sq_m - dM2_exp_m) / dM2_exp_m, 8
                        ),
                    }
                )

            # Bottom-to-charm meson quadratic ratios vs QOU chromomagnetic running R_bc
            rat_Bpm_Dpm_m = pdg_dM2_map["Bstar_vs_B_pm"][0] / pdg_dM2_map["Dstar_pm_vs_D_pm"][0]
            rat_Bpm_Dpm_a = pdg_dM2_map["Bstar_vs_B_pm"][1] / pdg_dM2_map["Dstar_pm_vs_D_pm"][1]
            rat_B0_D0_m = pdg_dM2_map["Bstar_vs_B_0"][0] / pdg_dM2_map["Dstar_0_vs_D_0"][0]
            rat_B0_D0_a = pdg_dM2_map["Bstar_vs_B_0"][1] / pdg_dM2_map["Dstar_0_vs_D_0"][1]
            rat_Bs_Ds_m = pdg_dM2_map["Bstar_s_vs_B_s"][0] / pdg_dM2_map["Dstar_s_vs_D_s"][0]
            rat_Bs_Ds_a = pdg_dM2_map["Bstar_s_vs_B_s"][1] / pdg_dM2_map["Dstar_s_vs_D_s"][1]

            # Heavy-baryon 1/m_Q linear spin-splitting audit
            pdg_b = COMPARISON_BOUNDARY_EXPERIMENTAL["heavy_baryon_masses_pdg2024_MeV"]
            dM_Sc_m = mp.mpf(pdg_b["Sigma_c_star_pp"]) - mp.mpf(pdg_b["Sigma_c_pp"])
            dM_Sc_a = arb(pdg_b["Sigma_c_star_pp"]) - arb(pdg_b["Sigma_c_pp"])
            dM_Xic_m = mp.mpf(pdg_b["Xi_c_star_p"]) - mp.mpf(pdg_b["Xi_c_prime_p"])
            dM_Xic_a = arb(pdg_b["Xi_c_star_p"]) - arb(pdg_b["Xi_c_prime_p"])
            dM_Sb_m = mp.mpf(pdg_b["Sigma_b_star_avg"]) - mp.mpf(pdg_b["Sigma_b_avg"])
            dM_Sb_a = arb(pdg_b["Sigma_b_star_avg"]) - arb(pdg_b["Sigma_b_avg"])
            dM_Xib_m = mp.mpf(pdg_b["Xi_b_star_m"]) - mp.mpf(pdg_b["Xi_b_prime_m"])
            dM_Xib_a = arb(pdg_b["Xi_b_star_m"]) - arb(pdg_b["Xi_b_prime_m"])

            # Spin-averaged heavy-baryon sextet masses M_bar = (2 M_32 + M_12) / 3
            Mbar_Sc_m = (mp.mpf(2) * mp.mpf(pdg_b["Sigma_c_star_pp"]) + mp.mpf(pdg_b["Sigma_c_pp"])) / mp.mpf(3)
            Mbar_Sc_a = (arb(2) * arb(pdg_b["Sigma_c_star_pp"]) + arb(pdg_b["Sigma_c_pp"])) / arb(3)
            Mbar_Sb_m = (mp.mpf(2) * mp.mpf(pdg_b["Sigma_b_star_avg"]) + mp.mpf(pdg_b["Sigma_b_avg"])) / mp.mpf(3)
            Mbar_Sb_a = (arb(2) * arb(pdg_b["Sigma_b_star_avg"]) + arb(pdg_b["Sigma_b_avg"])) / arb(3)

            pdg_Sig_ratio_m, pdg_Sig_ratio_a = dM_Sb_m / dM_Sc_m, dM_Sb_a / dM_Sc_a
            pdg_Xi_ratio_m, pdg_Xi_ratio_a = dM_Xib_m / dM_Xic_m, dM_Xib_a / dM_Xic_a

            # QOU heavy-baryon 1/m_Q splitting ratio predictions: R_bc * (m_c / m_b)
            mc_over_mb_ms_m, mc_over_mb_ms_a = mc_ms_m / mb_ms_m, mc_ms_a / mb_ms_a
            mc_over_mb_p1_m, mc_over_mb_p1_a = mc_p1_m / mb_p1_m, mc_p1_a / mb_p1_a
            mc_over_mb_p2_m, mc_over_mb_p2_a = mc_p2_m / mb_p2_m, mc_p2_a / mb_p2_a

            baryon_ratio_arms = []
            for lbl, r_m, r_a, desc in [
                ("QOU_MSbar_naive_mc_over_mb", mc_over_mb_ms_m, mc_over_mb_ms_a, "Tree-level #21770 MSbar m_c / m_b (no RG)"),
                ("QOU_MSbar_1L_RG", R1L_m * mc_over_mb_ms_m, R1L_a * mc_over_mb_ms_a, "#21818 1L RG * #21770 MSbar m_c / m_b"),
                ("QOU_1L_pole_1L_RG", R1L_m * mc_over_mb_p1_m, R1L_a * mc_over_mb_p1_a, "#21818 1L RG * 1L pole m_c / m_b"),
                ("QOU_2L_pole_1L_RG", R1L_m * mc_over_mb_p2_m, R1L_a * mc_over_mb_p2_a, "#21818 1L RG * 2L pole m_c / m_b"),
                ("QOU_2L_pole_2L_RG", R2L_m * mc_over_mb_p2_m, R2L_a * mc_over_mb_p2_a, "#21818 2L RG * 2L pole m_c / m_b"),
            ]:
                baryon_ratio_arms.append(
                    {
                        "arm_id": lbl,
                        "description": desc,
                        "predicted_bottom_over_charm_ratio_85dps": record(f"baryon_{lbl}", r_m, r_a),
                        "rel_err_vs_PDG_Sigma_b_over_Sigma_c_pct": fmt_short(
                            mp.mpf(100) * (r_m - pdg_Sig_ratio_m) / pdg_Sig_ratio_m, 8
                        ),
                        "rel_err_vs_PDG_Xi_b_over_Xi_c_pct": fmt_short(
                            mp.mpf(100) * (r_m - pdg_Xi_ratio_m) / pdg_Xi_ratio_m, 8
                        ),
                        "predicted_dM_Sigma_b_MeV_from_Sigma_c": fmt_short(r_m * dM_Sc_m, 8),
                    }
                )

            # ==================================================================
            # PILLAR 2: Bjorken (1/4) & Uraltsev (3/4) Sum Rules for rho^2
            # ==================================================================
            rho2_bj_m, rho2_bj_a = mp.mpf(1) / mp.mpf(4), arb(1) / arb(4)
            rho2_mono_m, rho2_mono_a = mp.mpf(1) / mp.mpf(2), arb(1) / arb(2)
            rho2_ur_m, rho2_ur_a = mp.mpf(3) / mp.mpf(4), arb(3) / arb(4)
            rho2_dip_m, rho2_dip_a = mp.mpf(1), arb(1)
            S_half_dip_m, S_half_dip_a = mp.mpf(1) / mp.mpf(12), arb(1) / arb(12)
            S_32_dip_m, S_32_dip_a = mp.mpf(1) / mp.mpf(3), arb(1) / arb(3)

            rho2_exp_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["isgur_wise_hflav2024"]["rho2_cln_bgl_central"])
            rho2_exp_a = arb(COMPARISON_BOUNDARY_EXPERIMENTAL["isgur_wise_hflav2024"]["rho2_cln_bgl_central"])
            # Exact inversion of Uraltsev-Bjorken 4*rho^2 = 3 + 12*S_half => S_half = (4*rho^2 - 3)/12
            S_half_exp_m = (mp.mpf(4) * rho2_exp_m - mp.mpf(3)) / mp.mpf(12)
            S_half_exp_a = (arb(4) * rho2_exp_a - arb(3)) / arb(12)
            S_32_exp_m = S_half_exp_m + mp.mpf(1) / mp.mpf(4)
            S_32_exp_a = S_half_exp_a + arb(1) / arb(4)

            sum_rules_out = {
                "bjorken_floor_85dps": record("rho2_bjorken_floor", rho2_bj_m, rho2_bj_a),
                "naive_monopole_slope_85dps": record("rho2_naive_monopole", rho2_mono_m, rho2_mono_a),
                "uraltsev_floor_85dps": record("rho2_uraltsev_floor", rho2_ur_m, rho2_ur_a),
                "qou_21921_canonical_dipole_slope_85dps": record("rho2_qou_dipole", rho2_dip_m, rho2_dip_a),
                "dipole_S_half_1_over_12_85dps": record("S_half_dipole", S_half_dip_m, S_half_dip_a),
                "dipole_S_three_half_1_over_3_85dps": record("S_three_half_dipole", S_32_dip_m, S_32_dip_a),
                "hflav24_implied_S_half_85dps": record("S_half_hflav24", S_half_exp_m, S_half_exp_a),
                "hflav24_implied_S_three_half_85dps": record("S_three_half_hflav24", S_32_exp_m, S_32_exp_a),
                "monopole_violates_uraltsev_by": fmt_short(rho2_mono_m - rho2_ur_m, 8),
                "dipole_margin_above_uraltsev": fmt_short(rho2_dip_m - rho2_ur_m, 8),
            }

            # ==================================================================
            # PILLAR 3: Exclusive vs. Inclusive |V_cb| & |V_ub| Audit
            # ==================================================================
            cb_bench = COMPARISON_BOUNDARY_EXPERIMENTAL["vcb_vub_hflav2024_and_pdg2024"]
            vcb_excl = mp.mpf(cb_bench["hflav24_Vcb_excl_x1e3"])
            vcb_excl_u = mp.mpf(cb_bench["hflav24_Vcb_excl_unc_x1e3"])
            vcb_incl = mp.mpf(cb_bench["hflav24_Vcb_incl_x1e3"])
            vcb_incl_u = mp.mpf(cb_bench["hflav24_Vcb_incl_unc_x1e3"])
            vcb_glob = mp.mpf(cb_bench["pdg24_Vcb_global_x1e3"])
            vcb_glob_u = mp.mpf(cb_bench["pdg24_Vcb_global_unc_x1e3"])

            vub_excl = mp.mpf(cb_bench["hflav24_Vub_excl_x1e3"])
            vub_excl_u = mp.mpf(cb_bench["hflav24_Vub_excl_unc_x1e3"])
            vub_incl = mp.mpf(cb_bench["hflav24_Vub_incl_x1e3"])
            vub_incl_u = mp.mpf(cb_bench["hflav24_Vub_incl_unc_x1e3"])
            vub_glob = mp.mpf(cb_bench["pdg24_Vub_global_x1e3"])
            vub_glob_u = mp.mpf(cb_bench["pdg24_Vub_global_unc_x1e3"])

            eta_ew_m, eta_ew_a = mp.mpf(ETA_EW_STR), arb(ETA_EW_STR)
            f1_lat_m, f1_lat_a = mp.mpf(FNAL_MILC_F1_DSTAR_STR), arb(FNAL_MILC_F1_DSTAR_STR)
            y_exp_m = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["isgur_wise_hflav2024"]["eta_EW_F1_Vcb_x1e3"])
            y_exp_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["isgur_wise_hflav2024"]["eta_EW_F1_Vcb_unc_x1e3"])

            # Fifth-power m_b^5 sensitivity factor comparing PDG m_b vs QOU #21770 m_b
            mb_pdg_m, mb_pdg_a = mp.mpf(cb_bench["pdg24_mb_msbar_GeV"]), arb(cb_bench["pdg24_mb_msbar_GeV"])
            mb5_shift_m = (mb_pdg_m / mb_ms_m) ** (mp.mpf(5) / mp.mpf(2))
            mb5_shift_a = (mb_pdg_a / mb_ms_a) ** (arb(5) / arb(2))
            # Exact 1% m_b shift impact on |V_cb|_incl: (101/100)^(-5/2) - 1
            one_pct_mb_shift_m = (mp.mpf(101) / mp.mpf(100)) ** (mp.mpf(-5) / mp.mpf(2)) - mp.mpf(1)
            one_pct_mb_shift_a = (arb(101) / arb(100)) ** (arb(-5) / arb(2)) - arb(1)

            ckm_arms_out: list[dict[str, Any]] = []
            for arm_lbl, vcb_s, vub_s, arm_src in [
                ("stage4A_unimodular_cup_21750", up["stage4A_V_cb"], up["stage4A_V_ub"], "PR #21750 Stage 4A unimodular cup"),
                ("bring_arm6_qcolor_21851", up["bring_arm6_V_cb"], up["bring_arm6_V_ub"], "PR #21851 Bring arm6 quantum-color [3]_q/3"),
                ("stage2_wave14_baseline_21750", up["stage2_V_cb"], up["stage2_V_ub"], "PR #21750 Stage 2 unframed baseline"),
            ]:
                vcb_m, vcb_a = mp.mpf(vcb_s), arb(vcb_s)
                vub_m, vub_a = mp.mpf(vub_s), arb(vub_s)
                vcb_x3_m, vcb_x3_a = vcb_m * mp.mpf(1000), vcb_a * arb(1000)
                vub_x3_m, vub_x3_a = vub_m * mp.mpf(1000), vub_a * arb(1000)
                rat_ub_cb_m, rat_ub_cb_a = vub_m / vcb_m, vub_a / vcb_a
                y_pred_m = eta_ew_m * f1_lat_m * vcb_x3_m
                y_pred_a = eta_ew_a * f1_lat_a * vcb_x3_a
                ckm_arms_out.append(
                    {
                        "arm_id": arm_lbl,
                        "source": arm_src,
                        "V_cb_85dps": record(f"ckm_{arm_lbl}_Vcb", vcb_m, vcb_a),
                        "V_ub_85dps": record(f"ckm_{arm_lbl}_Vub", vub_m, vub_a),
                        "V_ub_over_V_cb_85dps": record(f"ckm_{arm_lbl}_ratio", rat_ub_cb_m, rat_ub_cb_a),
                        "eta_EW_F1_Vcb_x1e3_85dps": record(f"ckm_{arm_lbl}_Ypred", y_pred_m, y_pred_a),
                        "V_cb_x1e3": fmt_short(vcb_x3_m, 8),
                        "V_ub_x1e3": fmt_short(vub_x3_m, 8),
                        "V_cb_pull_vs_HFLAV24_excl_sigma": fmt_short((vcb_x3_m - vcb_excl) / vcb_excl_u, 6),
                        "V_cb_pull_vs_HFLAV24_incl_sigma": fmt_short((vcb_x3_m - vcb_incl) / vcb_incl_u, 6),
                        "V_cb_pull_vs_PDG24_global_sigma": fmt_short((vcb_x3_m - vcb_glob) / vcb_glob_u, 6),
                        "V_ub_pull_vs_HFLAV24_excl_sigma": fmt_short((vub_x3_m - vub_excl) / vub_excl_u, 6),
                        "V_ub_pull_vs_HFLAV24_incl_sigma": fmt_short((vub_x3_m - vub_incl) / vub_incl_u, 6),
                        "V_ub_pull_vs_PDG24_global_sigma": fmt_short((vub_x3_m - vub_glob) / vub_glob_u, 6),
                        "eta_EW_F1_Vcb_pull_vs_HFLAV24_sigma": fmt_short((y_pred_m - y_exp_m) / y_exp_u, 6),
                        "V_cb_strictly_between_excl_and_incl": bool(vcb_excl < vcb_x3_m < vcb_incl),
                        "V_ub_strictly_between_excl_and_incl": bool(vub_excl < vub_x3_m < vub_incl),
                    }
                )

            # Record additional summary ratios into dual-engine audit
            q0_s = record("q0", q0_m, q0_a)
            dM0_s = record("Delta_M0_sq_GeV2", Delta_M0_sq_m, Delta_M0_sq_a)
            R1L_s = record("R_bc_1L", R1L_m, R1L_a)
            R2L_s = record("R_bc_2L", R2L_m, R2L_a)
            rat_Bpm_Dpm_s = record("pdg_ratio_Bpm_over_Dpm", rat_Bpm_Dpm_m, rat_Bpm_Dpm_a)
            rat_B0_D0_s = record("pdg_ratio_B0_over_D0", rat_B0_D0_m, rat_B0_D0_a)
            rat_Bs_Ds_s = record("pdg_ratio_Bs_over_Ds", rat_Bs_Ds_m, rat_Bs_Ds_a)
            pdg_Sig_ratio_s = record("pdg_ratio_Sigma_b_over_Sigma_c", pdg_Sig_ratio_m, pdg_Sig_ratio_a)
            pdg_Xi_ratio_s = record("pdg_ratio_Xi_b_over_Xi_c", pdg_Xi_ratio_m, pdg_Xi_ratio_a)
            Mbar_Sc_s = record("Mbar_Sigma_c_MeV", Mbar_Sc_m, Mbar_Sc_a)
            Mbar_Sb_s = record("Mbar_Sigma_b_MeV", Mbar_Sb_m, Mbar_Sb_a)
            mb5_shift_s = record("mb5_shift_PDG_over_QOU", mb5_shift_m, mb5_shift_a)
            one_pct_mb_s = record("one_pct_mb_shift_on_Vcb", one_pct_mb_shift_m, one_pct_mb_shift_a)

            # Dual-engine FLINT vs mpmath check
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

            # Pure mathematical/structural orderings (zero measurement-based gates!)
            structural_ok = bool(
                (dM2_B_1L_m < dM2_D_1L_m)
                and (dM2_B_2L_m < dM2_D_2L_m)
                and (R1L_m * mc_over_mb_p2_m < mp.mpf(1))
                and (rho2_bj_m < rho2_mono_m < rho2_ur_m < rho2_dip_m)
                and (one_pct_mb_shift_m < mp.mpf(0))
            )

            wb = WitnessBuilder(
                "hqet-spin-flavor-and-vcb-audit",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Certified 120/115/85-dps dual FLINT+mpmath + SymPy witness for "
                "QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge: heavy-quark "
                "spin-flavor 1/m_Q hyperfine invariant across heavy-meson and heavy-baryon "
                "doublets, Bjorken (1/4) and Uraltsev (3/4) sum rules for the Isgur-Wise slope "
                "rho^2, and exclusive vs. inclusive |V_cb|/|V_ub| audit (selected='none', "
                "fitted_parameters=0, fake_retirements=0, 0 measurement-based gates)."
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
                    "lean_module": "QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge",
                    "upstream_continuity": ["#21750", "#21770", "#21804", "#21818", "#21819", "#21829", "#21851", "#21876", "#21921"],
                },
            )
            wb.add_data("sympy_stage_t2_certifications", sym_checks)
            wb.add_data(
                "upstream_anchors_85dps",
                {
                    "q0_85dps": q0_s,
                    "Delta_M0_sq_GeV2_85dps": dM0_s,
                    "R_bc_1L_85dps": R1L_s,
                    "R_bc_2L_85dps": R2L_s,
                    "sqrt_fK_over_fpi_SU3_enhancement_85dps": record("sqrt_fK_fpi", su3_s_enh_m, su3_s_enh_a),
                },
            )
            wb.add_data(
                "pillar1_hqet_hyperfine_invariant",
                {
                    "heavy_meson_doublets": meson_doublets_out,
                    "meson_bottom_over_charm_rg_ratios": {
                        "QOU_1L_R_bc_85dps": R1L_s,
                        "QOU_2L_R_bc_85dps": R2L_s,
                        "PDG24_Bpm_over_Dpm_85dps": rat_Bpm_Dpm_s,
                        "PDG24_B0_over_D0_85dps": rat_B0_D0_s,
                        "PDG24_Bs_over_Ds_85dps": rat_Bs_Ds_s,
                        "QOU_1L_rel_err_vs_B0_D0_pct": fmt_short(mp.mpf(100) * (R1L_m - rat_B0_D0_m) / rat_B0_D0_m, 8),
                        "QOU_1L_rel_err_vs_Bpm_Dpm_pct": fmt_short(mp.mpf(100) * (R1L_m - rat_Bpm_Dpm_m) / rat_Bpm_Dpm_m, 8),
                        "QOU_1L_rel_err_vs_Bs_Ds_pct": fmt_short(mp.mpf(100) * (R1L_m - rat_Bs_Ds_m) / rat_Bs_Ds_m, 8),
                    },
                    "heavy_baryon_1_over_mQ_splitting_audit": {
                        "PDG24_dM_Sigma_c_MeV": fmt_short(dM_Sc_m, 8),
                        "PDG24_dM_Xi_c_prime_MeV": fmt_short(dM_Xic_m, 8),
                        "PDG24_dM_Sigma_b_MeV": fmt_short(dM_Sb_m, 8),
                        "PDG24_dM_Xi_b_prime_MeV": fmt_short(dM_Xib_m, 8),
                        "PDG24_spin_avg_Mbar_Sigma_c_MeV_85dps": Mbar_Sc_s,
                        "PDG24_spin_avg_Mbar_Sigma_b_MeV_85dps": Mbar_Sb_s,
                        "PDG24_Sigma_b_over_Sigma_c_ratio_85dps": pdg_Sig_ratio_s,
                        "PDG24_Xi_b_over_Xi_c_ratio_85dps": pdg_Xi_ratio_s,
                        "qou_baryon_ratio_arms": baryon_ratio_arms,
                    },
                },
            )
            wb.add_data("pillar2_bjorken_and_uraltsev_sum_rules", sum_rules_out)
            wb.add_data(
                "pillar3_exclusive_vs_inclusive_vcb_vub_audit",
                {
                    "ckm_arms": ckm_arms_out,
                    "fifth_power_mb_sensitivity": {
                        "d_ln_Vcb_over_d_ln_mb": "-2.5",
                        "one_pct_mb_shift_fractional_Vcb_change_85dps": one_pct_mb_s,
                        "one_pct_mb_shift_pct_Vcb_change": fmt_short(mp.mpf(100) * one_pct_mb_shift_m, 8),
                        "PDG_over_QOU_mb_pow_5_over_2_85dps": mb5_shift_s,
                        "PDG_over_QOU_mb_implied_pct_shift": fmt_short(mp.mpf(100) * (mb5_shift_m - mp.mpf(1)), 8),
                    },
                    "honest_verdict": (
                        "Both flagship zero-fit QOU CKM arms (#21750 Stage 4A: |V_cb|=41.64e-3, |V_ub|=3.763e-3; "
                        "#21851 Bring arm6: |V_cb|=41.83e-3, |V_ub|=3.769e-3) strongly favor HFLAV 2024 INCLUSIVE "
                        "|V_cb| (-1.13 sigma / -0.75 sigma vs inclusive 42.2+/-0.5; >+3.0 sigma above exclusive 39.8+/-0.6) "
                        "while sitting squarely at the midpoint of the |V_ub| puzzle (+2.11/+2.16 sigma above exclusive 3.51, "
                        "-2.51/-2.48 sigma below inclusive 4.19, and within +0.34/+0.41 sigma of the PDG 2024 global fit 3.732)."
                    ),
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
                },
            )
            wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

            wb.add_assertion(
                name="sympy_stage_t2_zero_defects",
                computed=str(sym_total_defects),
                expected="0",
                tolerance="0",
                source="Exact SymPy ring verification of all 3 algebraic sections of HQETSpinFlavorSymmetryAndVcbAuditBridge.lean",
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
                name="lean_strict_orderings_verified_numerically",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="dM2_B < dM2_D, R_bc*(m_c/m_b) < 1, 1/4 < 1/2 < 3/4 < 1 (Bjorken/monopole/Uraltsev/dipole), d(V_cb)/d(m_b) < 0",
            )

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            print(f"SymPy defects: {sym_total_defects} {sym_checks}")
            print(
                f"Dual-certified {len(certified_pairs)} quantities: "
                f"max_diff={fmt_short(max_rel_diff, 6)} ({worst_diff_key}), "
                f"max_rad={fmt_short(max_rel_rad, 6)} ({worst_rad_key}), allPassed={all_ok}"
            )
            print("Pillar 1 (Heavy Mesons dM^2 GeV^2):")
            for m_out in meson_doublets_out:
                print(
                    f"  {m_out['doublet']:18s}: QOU_1L={m_out['QOU_1L_dM2_GeV2_85dps'][:8]} vs "
                    f"PDG={m_out['PDG24_dM2_GeV2_85dps'][:8]} ({m_out['QOU_1L_rel_err_pct']}%)"
                )
            print("Pillar 1 (Heavy Baryon Ratios vs PDG 0.3015):")
            for b_out in baryon_ratio_arms:
                print(
                    f"  {b_out['arm_id']:28s}: {b_out['predicted_bottom_over_charm_ratio_85dps'][:8]} "
                    f"(Sigma: {b_out['rel_err_vs_PDG_Sigma_b_over_Sigma_c_pct']}%, Xi: {b_out['rel_err_vs_PDG_Xi_b_over_Xi_c_pct']}%)"
                )
            print("Pillar 3 (CKM |V_cb| & |V_ub| vs HFLAV 2024 Excl / Incl / PDG Global):")
            for c_out in ckm_arms_out:
                print(
                    f"  {c_out['arm_id']:30s}: |V_cb|={c_out['V_cb_x1e3']}e-3 "
                    f"(excl {c_out['V_cb_pull_vs_HFLAV24_excl_sigma']}s, incl {c_out['V_cb_pull_vs_HFLAV24_incl_sigma']}s, glob {c_out['V_cb_pull_vs_PDG24_global_sigma']}s) | "
                    f"|V_ub|={c_out['V_ub_x1e3']}e-3 (excl {c_out['V_ub_pull_vs_HFLAV24_excl_sigma']}s, incl {c_out['V_ub_pull_vs_HFLAV24_incl_sigma']}s, glob {c_out['V_ub_pull_vs_PDG24_global_sigma']}s)"
                )

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": q0_s,
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"Saved witness: {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
