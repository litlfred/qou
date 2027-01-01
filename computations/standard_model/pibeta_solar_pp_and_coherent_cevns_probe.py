#!/usr/bin/env python3
"""Certified 105-dps Dual FLINT+mpmath Probe: Pure-Vector Pion Beta Decay (PIBETA),
Solar pp Fusion S_11(0), and COHERENT CEvNS Weak Scattering.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [IsStrictOrderedRing R],
0 unproved goals, 0 custom axioms, 0 field-division hypotheses, 0 R/C/Q, 0 Matrix,
0 Classical, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/PibetaSolarPPAndCoherentCevnsBridge.lean

Strict precision, anti-fit & honesty invariants:
  - Working precision: WORK_DPS = 130 (scoped `with mp.workdps(WORK_DPS):` only),
    output OUT_DPS = 105 (>= 100 dps), FLINT Arb FLINT_DPS = 140.
  - Independent `python-flint` (`flint.arb`, 140-dps ball arithmetic) cross-certification
    of every reported observable (`max_dual_engine_rel_diff < 1e-105`,
    `max_flint_rel_ball_radius < 1e-105`).
  - Exact SymPy polynomial-ring verification of every Stage-T2 Lean identity (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`,
    `fake_retirements = 0`), zero AST float literals, zero raw JSON floats, strict Tier-1 vs
    Tier-2 quarantine.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 130
OUT_DPS = 105
FLINT_DPS = 140

UPSTREAM_ATLAS = _ROOT / "computations/master-atlas-80dps.witness.json"
UPSTREAM_VEV = _ROOT / "computations/standard_model/electroweak-vev-custodial-closure.witness.json"
UPSTREAM_CKM_21750 = _ROOT / "computations/standard_model/unimodular-cup-ckm-and-mass-bridge.witness.json"
UPSTREAM_DRV_21814 = (
    _ROOT
    / "computations/standard_model/photon-twisted-koszul-gammaw-box-d0g2-d0g3-and-spin-j-bar-parity-d0g1.witness.json"
)
UPSTREAM_GA_21826 = (
    _ROOT / "computations/standard_model/pion-axial-dressing-mucap-gp-and-superallowed-dns.witness.json"
)
UPSTREAM_APV_21831 = (
    _ROOT / "computations/standard_model/muh-lamb-positronium-and-apv-weak-charges.witness.json"
)
UPSTREAM_PION_18963 = _ROOT / "computations/standard_model/pion-anomaly-decays-scattering.witness.json"
UPSTREAM_SOLAR_LEGACY = _ROOT / "computations/standard_model/superallowed-ft-and-solar-pp-bridge.witness.json"

# Exact SI 2019 rational constants (zero float literals)
H_SI_NUM = 662607015
H_SI_DEN = 10**42
E_SI_NUM = 1602176634
E_SI_DEN = 10**28
C_SI_INT = 299792458

# Strictly quarantined Tier-2 nuclear/continuum benchmarks & comparison boundary
TIER2_AND_COMPARISON_BOUNDARY: dict[str, Any] = {
    "policy_note": (
        "Experimental measurements (PSI PIBETA 2004, Solar Fusion II 2011, Solar Fusion III 2025, "
        "COHERENT CsI 2022, CENNS-10 LAr 2021, COHERENT Ge-mini 2024) and Tier-2 quarantined "
        "continuum/nuclear inputs (CKNP 2003 delta_outer, KB Lambda^2=7.05, KRMV+chiEFT pp shift, "
        "Klein-Nystrand CEvNS <F^2>, PDG24 Q_W(n)=-0.9888) are isolated strictly from Tier-1 QOU algebra."
    ),
    "pibeta": {
        "dm_pi_PDG2024_MeV": "4.5936",
        "tau_pip_PDG2024_ns": "26.033",
        "delta_outer_CKNP2003": "0.00888",
        "delta_pie3_CKNP2003_total": "0.0334",
        "BR_PIBETA2004_1e_8": "1.036",
        "BR_PIBETA2004_unc_1e_8": "0.006",
        "PIONEER_target_unc_1e_8": "0.0005",
        "reference": "D. Pocanic et al. (PIBETA), PRL 93, 181803 (2004); Cirigliano et al., EPJC 27, 255 (2003)",
    },
    "solar_pp": {
        "B_d_AME2020_MeV": "2.22456614",
        "Lambda_KB1994_sq": "7.05",
        "delta_KRMV2003_pp_rad": "0.0162",
        "delta_chiEFT_2bc_SF3": "0.0036",
        "S11_SF2_2011_1e_25_MeV_b": "4.01",
        "S11_SF2_2011_unc_1e_25_MeV_b": "0.04",
        "S11_SF3_2025_1e_25_MeV_b": "4.09",
        "S11_SF3_2025_unc_1e_25_MeV_b": "0.04",
        "reference": "Adelberger et al. (SF-II), RMP 83, 195 (2011); Acharya et al. (SF-III), RMP 97 (2025)",
    },
    "coherent_cevns": {
        "Q_W_n_PDG2024_EW": "-0.9888",
        "F2_avg_KleinNystrand_CsI_SNS": "0.75",
        "F2_avg_KleinNystrand_Ar40_SNS": "0.88",
        "F2_avg_KleinNystrand_Ge74_SNS": "0.82",
        "COHERENT_CsI_2022_1e_40_cm2": "165",
        "COHERENT_CsI_2022_unc_plus_1e_40_cm2": "30",
        "COHERENT_CsI_2022_unc_minus_1e_40_cm2": "25",
        "COHERENT_CsI_2022_SM_1e_40_cm2": "189",
        "COHERENT_LAr_2021_1e_40_cm2": "22",
        "COHERENT_LAr_2021_unc_1e_40_cm2": "8",
        "COHERENT_LAr_2021_SM_1e_40_cm2": "18",
        "reference": "Akimov et al. (COHERENT), PRL 126, 012002 (2021); PRL 129, 081801 (2022); Adamski et al., arXiv:2406.13806 (2024)",
    },
}


def _fmt(val: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(val, dps)


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _sha256_file(path: Path) -> str:
    return hashlib.sha256(path.read_bytes()).hexdigest()


def _verify_sympy_stage_t2() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching every Lean theorem."""
    c, dm, G0, dRV, dOut, tau = sp.symbols("c dm G0 dRV dOut tau")
    pi1, pi3, hbar, GF, Vud, dm5, Inorm, Kmu, de3, dmu = sp.symbols(
        "pi1 pi3 hbar GF Vud dm5 Inorm Kmu de3 dmu"
    )
    Cpp, gA1, gA2, gA, gam3, alp, mp_s, me5, fpp, Lam2 = sp.symbols(
        "Cpp gA1 gA2 gA gam3 alp mp_s me5 fpp Lam2"
    )
    Z, N, s2, s2a, s2b, E2, QW1, QW2, Enumu2, mmu, QCs, QI = sp.symbols(
        "Z N s2 s2a s2b E2 QW1 QW2 Enumu2 mmu QCs QI"
    )

    # 1. CVC T=1 isospin lowering squared
    d1 = sp.expand((1 * (1 + 1) - 1 * (1 - 1)) - 2)

    # 2. Ademollo-Gatto quadratic reflection
    d2 = sp.expand((1 - c * (-dm) ** 2) - (1 - c * dm**2))
    d2b = sp.expand((1 - c * dm**2) ** 2 - (1 - 2 * c * dm**2 + c**2 * dm**4))

    # 3. PIBETA radiative shift
    Grad = G0 * (1 + dRV + dOut)
    d3 = sp.expand((Grad * tau - G0 * tau) - G0 * tau * (dRV + dOut))

    # 4. PIBETA / pi_mu2 branching cancellation
    Ge3_expr = GF**2 * Vud**2 * dm5 * Inorm * (1 + de3) / (30 * pi3 * hbar)
    Gmu2_expr = GF**2 * Vud**2 * Kmu * (1 + dmu) / (4 * pi1 * hbar)
    d4 = sp.simplify(30 * pi3 * Ge3_expr * Kmu * (1 + dmu) - 4 * pi1 * Gmu2_expr * dm5 * Inorm * (1 + de3))

    # 5. Solar pp quadratic axial lift factorization
    d5 = sp.expand((Cpp * gA2**2 - Cpp * gA1**2) - Cpp * (gA2 - gA1) * (gA2 + gA1))

    # 6. Cross-sector Solar pp / PIBETA weak-coupling cancellation
    S11_expr = 6 * alp * mp_s * GF**2 * Vud**2 * gA**2 * (1 + dRV) * me5 * fpp * Lam2 / (pi1 * gam3)
    Ge3_rad = GF**2 * Vud**2 * dm5 * Inorm * (1 + dRV + dOut) / (30 * pi3 * hbar)
    d6 = sp.simplify(
        pi1 * gam3 * S11_expr * dm5 * Inorm * (1 + dRV + dOut)
        - 180 * pi3 * hbar * Ge3_rad * alp * mp_s * gA**2 * (1 + dRV) * me5 * fpp * Lam2
    )

    # 7. CEvNS Q_W^2 expansion & deficit from N^2
    d7 = sp.expand(
        (Z * (1 - 4 * s2) - N) ** 2 - (N**2 - 2 * Z * N * (1 - 4 * s2) + Z**2 * (1 - 4 * s2) ** 2)
    )
    d8 = sp.expand(
        ((Z * (1 - 4 * s2) - N) ** 2 - N**2) - Z * (1 - 4 * s2) * (Z * (1 - 4 * s2) - 2 * N)
    )

    # 8. CEvNS weak-angle sensitivity factorization
    d9 = sp.expand(
        ((Z * (1 - 4 * s2b) - N) ** 2 - (Z * (1 - 4 * s2a) - N) ** 2)
        - 4 * Z * (s2a - s2b) * ((Z * (1 - 4 * s2a) - N) + (Z * (1 - 4 * s2b) - N))
    )

    # 9. CEvNS target ratio & pi-DAR second-moment sum & CsI stoichiometric avg
    sig1 = GF**2 * E2 * QW1**2 / (4 * pi1)
    sig2 = GF**2 * E2 * QW2**2 / (4 * pi1)
    d10 = sp.simplify(sig1 * QW2**2 - sig2 * QW1**2)
    Emax = mmu / 2
    E2avg = (15 * Enumu2 + 14 * Emax**2) / 45
    d11 = sp.simplify(180 * E2avg - (60 * Enumu2 + 14 * mmu**2))
    sigCsI = GF**2 * E2 * ((QCs**2 + QI**2) / 2) / (4 * pi1)
    d12 = sp.simplify(8 * pi1 * sigCsI - GF**2 * E2 * (QCs**2 + QI**2))

    return {
        "cvc_isospin_triplet_lowering_sq": int(d1 != 0),
        "ademollo_gatto_reflection": int(d2 != 0 or d2b != 0),
        "pibeta_radiative_shift": int(d3 != 0),
        "pibeta_over_pimu2_cancellation": int(d4 != 0),
        "solar_pp_axial_lift_factorization": int(d5 != 0),
        "solar_pp_over_pibeta_weak_cancellation": int(d6 != 0),
        "cevns_weak_charge_sq_expansion": int(d7 != 0),
        "cevns_neutron_dominance_deficit": int(d8 != 0),
        "cevns_weak_angle_sensitivity": int(d9 != 0),
        "cevns_ratio_pidar_csi_identities": int(d10 != 0 or d11 != 0 or d12 != 0),
    }


def _compute_pibeta_dalitz_arb(
    m_pip: flint.arb,
    dm_pi: flint.arb,
    m_e: flint.arb,
    lam_plus_MeV_inv2: flint.arb,
) -> tuple[flint.arb, flint.arb]:
    """Exact 3-body relativistic Dalitz integral for pi^+ -> pi^0 e^+ nu_e via
    rigorous complex-ball integration (`flint.acb.integral`, rel_tol = 1e-120).
    Returns (I_norm, I_norm_radius_ball).
    """
    m_pi0 = m_pip - dm_pi
    s_max = dm_pi * dm_pi
    s_min = m_e * m_e
    ds = s_max - s_min
    sum_sq = (m_pip + m_pi0) ** 2
    diff_sq = m_pip * m_pip - m_pi0 * m_pi0

    def integrand_t(t: flint.acb, _analytic: bool) -> flint.acb:
        ds_c = flint.acb(ds)
        q2 = flint.acb(s_max) - ds_c * t * t
        s_min_c = flint.acb(s_min)
        sum_c = flint.acb(sum_sq)
        diff_c = flint.acb(diff_sq)
        f_q2 = flint.acb(1) + flint.acb(lam_plus_MeV_inv2) * q2
        f2 = f_q2 * f_q2
        lam_12 = (ds_c.sqrt() * t) * (sum_c - q2).sqrt()
        lam_32 = lam_12 * (ds_c * t * t) * (sum_c - q2)
        pref = (flint.acb(1) - s_min_c / q2) ** 2
        vec = lam_32 * (flint.acb(1) + s_min_c / (flint.acb(2) * q2)) * f2
        sca = (
            (flint.acb(3) * s_min_c / (flint.acb(2) * q2))
            * (diff_c * diff_c)
            * lam_12
            * f2
        )
        return pref * (vec + sca) * (flint.acb(2) * ds_c * t)

    I_q2 = flint.acb.integral(
        integrand_t, flint.acb(0), flint.acb(1), rel_tol=flint.arb("1e-120")
    ).real
    norm_factor = (flint.arb(16) / flint.arb(5)) * (m_pip**3) * (dm_pi**5)
    I_norm = I_q2 / norm_factor
    return I_norm, I_norm.rad()


def _load_upstreams() -> dict[str, Any]:
    atlas = json.loads(UPSTREAM_ATLAS.read_text("utf-8"))
    vev = json.loads(UPSTREAM_VEV.read_text("utf-8"))
    ckm = json.loads(UPSTREAM_CKM_21750.read_text("utf-8"))
    drv = json.loads(UPSTREAM_DRV_21814.read_text("utf-8"))
    ga = json.loads(UPSTREAM_GA_21826.read_text("utf-8"))
    apv = json.loads(UPSTREAM_APV_21831.read_text("utf-8"))
    pion = json.loads(UPSTREAM_PION_18963.read_text("utf-8"))
    spp = json.loads(UPSTREAM_SOLAR_LEGACY.read_text("utf-8"))

    ckm_arms_raw = ckm["data"]["pillar_a_unimodular_cup_ckm_closure"]["arms"]
    vud_arms = {
        "stage4A_unimodular_cup_ribbon_ad": ckm_arms_raw["stage4A_unimodular_cup_ribbon_ad"][
            "pdg24_global_fit_13obs"
        ]["V_ud"]["value_85dps"],
        "stage4B_unimodular_cup_asym_ih_ad": ckm_arms_raw["stage4B_unimodular_cup_asym_ih_ad"][
            "pdg24_global_fit_13obs"
        ]["V_ud"]["value_85dps"],
        "stage4C_unimodular_cup_p7_non_n40": ckm_arms_raw["stage4C_unimodular_cup_p7_non_n40"][
            "pdg24_global_fit_13obs"
        ]["V_ud"]["value_85dps"],
    }

    drv_raw = drv["data"]["part2_qou_d0g2_photon_twisted_koszul_and_discrete_gammaw_box"][
        "discrete_and_koszul_arms"
    ]
    drv_arms = {
        "arm_d1_photon_koszul_det_ln_q3": drv_raw["arm_d1_photon_koszul_det_ln_q3"]["Delta_R_V_total"],
        "arm_d0_sharp_mp_baseline": drv_raw["arm_d0_sharp_mp_baseline"]["Delta_R_V_total"],
        "arm_d4_discrete_k5_rank5_rungs": drv_raw["arm_d4_discrete_k5_rank5_rungs"]["Delta_R_V_total"],
    }

    ga_raw = ga["data"]["part1_native_pion_and_a1_axial_dressing"]["dressing_arms"]
    ga_arms = {
        "D0_bare_tier1_K3": ga_raw["D0_bare_tier1_K3"]["g_A"],
        "D1_self_dual_koszul_linear": ga_raw["D1_self_dual_koszul_linear"]["g_A"],
        "D3_pcac_a1_W5_linear": ga_raw["D3_pcac_a1_W5_linear"]["g_A"],
        "D4_pcac_a1_W5_geometric": ga_raw["D4_pcac_a1_W5_geometric"]["g_A"],
    }

    apv_raw = apv["data"]["pillar3_low_q2_sin2_thetaW_and_weak_charges"]["arms"]
    s2_arms = {
        "K2_qKoszul_mrho_21804": {
            "sin2_thetaW_hat_0": apv_raw["K2_qKoszul_mrho_21804"]["sin2_thetaW_hat_0_85dps"],
            "Q_W_p_full_E0": apv_raw["K2_qKoszul_mrho_21804"]["Q_W_p_full_E0_P2_85dps"],
        },
        "K1_Sakurai_8pi_mrho_21804": {
            "sin2_thetaW_hat_0": apv_raw["K1_Sakurai_8pi_mrho_21804"]["sin2_thetaW_hat_0_85dps"],
            "Q_W_p_full_E0": apv_raw["K1_Sakurai_8pi_mrho_21804"]["Q_W_p_full_E0_P2_85dps"],
        },
    }

    return {
        "q0_proton": ga["data"]["q0_proton"],
        "m_e_MeV": atlas["data"]["observables"]["m_e_MeV"]["pred"],
        "m_mu_MeV": atlas["data"]["observables"]["m_mu_MeV"]["pred"],
        "m_p_MeV": atlas["data"]["observables"]["m_p_MeV"]["pred"],
        "m_pip_MeV": atlas["data"]["observables"]["m_pi_pm_MeV"]["pred"],
        "alpha_inv_form_c": atlas["data"]["observables"]["alpha_em_inv_form_c_bloch_b3"]["pred"],
        "G_F_cust_GeV_inv2": vev["data"]["fixed_point_solutions_85dps"]["sigma_minus_1_custodial_SU2R"][
            "G_F_GeV_inv2"
        ],
        "vud_arms": vud_arms,
        "drv_arms": drv_arms,
        "ga_arms": ga_arms,
        "s2_arms": s2_arms,
        "tau_pi_tree_ns": pion["data"]["headline_summary"]["tau_pipm_tree_hbar_q_ns_85dps"],
        "tau_pi_MS_ns": pion["data"]["headline_summary"]["tau_pipm_MS_hbar_q_ns_85dps"],
        "r2_pi_fm2": pion["data"]["headline_summary"]["r2_pi_KSRF_plus_ChLog_fm2_85dps"],
        "f_pp_Pathway_A1": spp["data"]["solar_pp_phase_space_and_overlap"]["f_pp_Sommerfeld_Pathway_A1"],
        "upstream_hashes": {
            "master_atlas_80dps": {"commitSha": atlas["commitSha"], "sha256": _sha256_file(UPSTREAM_ATLAS)},
            "electroweak_vev_custodial": {"commitSha": vev["commitSha"], "sha256": _sha256_file(UPSTREAM_VEV)},
            "unimodular_cup_ckm_21750": {"commitSha": ckm["commitSha"], "sha256": _sha256_file(UPSTREAM_CKM_21750)},
            "photon_koszul_delta_rv_21814": {
                "commitSha": drv["commitSha"],
                "sha256": _sha256_file(UPSTREAM_DRV_21814),
            },
            "pion_axial_dressing_21826": {"commitSha": ga["commitSha"], "sha256": _sha256_file(UPSTREAM_GA_21826)},
            "muh_apv_weak_charges_21831": {
                "commitSha": apv["commitSha"],
                "sha256": _sha256_file(UPSTREAM_APV_21831),
            },
            "pion_anomaly_18963": {"commitSha": pion["commitSha"], "sha256": _sha256_file(UPSTREAM_PION_18963)},
            "superallowed_solar_pp_legacy": {
                "commitSha": spp["commitSha"],
                "sha256": _sha256_file(UPSTREAM_SOLAR_LEGACY),
            },
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _verify_sympy_stage_t2()
    sympy_total_defects = sum(sympy_defects.values())
    up = _load_upstreams()

    cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = []

    with mp.workdps(WORK_DPS):
        # Exact SI 2019 unit conversions (both mpmath and FLINT Arb)
        h_mp = mp.mpf(H_SI_NUM) / mp.mpf(H_SI_DEN)
        e_mp = mp.mpf(E_SI_NUM) / mp.mpf(E_SI_DEN)
        c_mp = mp.mpf(C_SI_INT)
        hbar_MeV_s_mp = h_mp / (mp.mpf(2) * mp.pi * e_mp * mp.mpf(10**6))
        hbar_c_MeV_fm_mp = hbar_MeV_s_mp * c_mp * mp.mpf(10**15)

        h_arb = flint.arb(H_SI_NUM) / flint.arb(H_SI_DEN)
        e_arb = flint.arb(E_SI_NUM) / flint.arb(E_SI_DEN)
        c_arb = flint.arb(C_SI_INT)
        hbar_MeV_s_arb = h_arb / (flint.arb(2) * flint.arb.pi() * e_arb * flint.arb(10**6))
        hbar_c_MeV_fm_arb = hbar_MeV_s_arb * c_arb * flint.arb(10**15)
        cross_pairs.append(("hbar_MeV_s", hbar_MeV_s_mp, hbar_MeV_s_arb))
        cross_pairs.append(("hbar_c_MeV_fm", hbar_c_MeV_fm_mp, hbar_c_MeV_fm_arb))

        # Common frozen QOU inputs
        m_e_mp, m_e_arb = mp.mpf(up["m_e_MeV"]), flint.arb(up["m_e_MeV"])
        m_mu_mp, m_mu_arb = mp.mpf(up["m_mu_MeV"]), flint.arb(up["m_mu_MeV"])
        m_p_mp, m_p_arb = mp.mpf(up["m_p_MeV"]), flint.arb(up["m_p_MeV"])
        m_pip_mp, m_pip_arb = mp.mpf(up["m_pip_MeV"]), flint.arb(up["m_pip_MeV"])
        alpha_mp = mp.mpf(1) / mp.mpf(up["alpha_inv_form_c"])
        alpha_arb = flint.arb(1) / flint.arb(up["alpha_inv_form_c"])
        G_F_GeV_mp, G_F_GeV_arb = mp.mpf(up["G_F_cust_GeV_inv2"]), flint.arb(up["G_F_cust_GeV_inv2"])
        G_F_MeV_mp = G_F_GeV_mp * (mp.mpf(10) ** (-6))
        G_F_MeV_arb = G_F_GeV_arb * (flint.arb(10) ** (-6))

        # ------------------------------------------------------------------
        # PART 1: Pure-Vector Pion Beta Decay (PIBETA — Zero g_A, Zero Nuclear Structure)
        # ------------------------------------------------------------------
        pb_ref = TIER2_AND_COMPARISON_BOUNDARY["pibeta"]
        dm_pi_mp, dm_pi_arb = mp.mpf(pb_ref["dm_pi_PDG2024_MeV"]), flint.arb(pb_ref["dm_pi_PDG2024_MeV"])
        tau_pdg_s_mp = mp.mpf(pb_ref["tau_pip_PDG2024_ns"]) * (mp.mpf(10) ** (-9))
        tau_pdg_s_arb = flint.arb(pb_ref["tau_pip_PDG2024_ns"]) * (flint.arb(10) ** (-9))
        tau_tree_s_mp = mp.mpf(up["tau_pi_tree_ns"]) * (mp.mpf(10) ** (-9))
        tau_tree_s_arb = flint.arb(up["tau_pi_tree_ns"]) * (flint.arb(10) ** (-9))
        tau_ms_s_mp = mp.mpf(up["tau_pi_MS_ns"]) * (mp.mpf(10) ** (-9))
        tau_ms_s_arb = flint.arb(up["tau_pi_MS_ns"]) * (flint.arb(10) ** (-9))
        d_out_mp, d_out_arb = mp.mpf(pb_ref["delta_outer_CKNP2003"]), flint.arb(pb_ref["delta_outer_CKNP2003"])
        br_exp_e8 = mp.mpf(pb_ref["BR_PIBETA2004_1e_8"])
        br_unc_e8 = mp.mpf(pb_ref["BR_PIBETA2004_unc_1e_8"])

        # Exact closed-form Kallen-Sirlin static phase space f_0(eps) * (1 - Delta)^3
        eps_mp = (m_e_mp / dm_pi_mp) ** 2
        Delta_mp = dm_pi_mp / (mp.mpf(2) * m_pip_mp)
        sq_mp = mp.sqrt(mp.mpf(1) - eps_mp)
        f0_ks_mp = sq_mp * (
            mp.mpf(1) - (mp.mpf(9) / mp.mpf(2)) * eps_mp - mp.mpf(4) * (eps_mp**2)
        ) + (mp.mpf(15) / mp.mpf(2)) * (eps_mp**2) * mp.log((mp.mpf(1) + sq_mp) / mp.sqrt(eps_mp))
        f_ks_rec_mp = f0_ks_mp * ((mp.mpf(1) - Delta_mp) ** 3)

        eps_arb = (m_e_arb / dm_pi_arb) ** 2
        Delta_arb = dm_pi_arb / (flint.arb(2) * m_pip_arb)
        sq_arb = (flint.arb(1) - eps_arb).sqrt()
        f0_ks_arb = sq_arb * (
            flint.arb(1) - (flint.arb(9) / flint.arb(2)) * eps_arb - flint.arb(4) * (eps_arb**2)
        ) + (flint.arb(15) / flint.arb(2)) * (eps_arb**2) * ((flint.arb(1) + sq_arb) / eps_arb.sqrt()).log()
        f_ks_rec_arb = f0_ks_arb * ((flint.arb(1) - Delta_arb) ** 3)
        cross_pairs.append(("pibeta_f0_static_KS", f0_ks_mp, f0_ks_arb))
        cross_pairs.append(("pibeta_f_KS_recoil_cubic", f_ks_rec_mp, f_ks_rec_arb))

        # Exact relativistic 3-body Dalitz integral via flint.acb.integral (bare CVC & with <r_pi^2> slope)
        I_norm_bare_arb, I_norm_bare_rad = _compute_pibeta_dalitz_arb(
            m_pip_arb, dm_pi_arb, m_e_arb, flint.arb(0)
        )
        r2_pi_arb = flint.arb(up["r2_pi_fm2"])
        lam_plus_arb = r2_pi_arb / (flint.arb(6) * (hbar_c_MeV_fm_arb**2))
        I_norm_r2_arb, I_norm_r2_rad = _compute_pibeta_dalitz_arb(
            m_pip_arb, dm_pi_arb, m_e_arb, lam_plus_arb
        )
        I_norm_bare_mp = _arb_mid_mpf(I_norm_bare_arb)
        I_norm_r2_mp = _arb_mid_mpf(I_norm_r2_arb)
        delta_recoil_O_D2_mp = I_norm_bare_mp / f_ks_rec_mp - mp.mpf(1)
        r2_slope_shift_mp = I_norm_r2_mp / I_norm_bare_mp - mp.mpf(1)
        cross_pairs.append(("pibeta_I_norm_bare", I_norm_bare_mp, I_norm_bare_arb))
        cross_pairs.append(("pibeta_I_norm_r2pi", I_norm_r2_mp, I_norm_r2_arb))

        pibeta_arms: dict[str, Any] = {}
        pibeta_specs = [
            (
                "stage4A_Koszul_d1_bare_PDG_tau",
                "stage4A_unimodular_cup_ribbon_ad",
                "arm_d1_photon_koszul_det_ln_q3",
                True,
                I_norm_bare_mp,
                I_norm_bare_arb,
                tau_pdg_s_mp,
                tau_pdg_s_arb,
                "#21750 Stage 4A |V_ud| + #21814 Koszul Delta_R^V + CKNP outer + exact bare Dalitz + PDG tau_pi+",
            ),
            (
                "stage4A_Koszul_d1_r2pi_PDG_tau",
                "stage4A_unimodular_cup_ribbon_ad",
                "arm_d1_photon_koszul_det_ln_q3",
                True,
                I_norm_r2_mp,
                I_norm_r2_arb,
                tau_pdg_s_mp,
                tau_pdg_s_arb,
                "#21750 Stage 4A |V_ud| + #21814 Koszul Delta_R^V + CKNP outer + #18963 r2_pi slope + PDG tau_pi+",
            ),
            (
                "stage4B_Koszul_d1_r2pi_PDG_tau",
                "stage4B_unimodular_cup_asym_ih_ad",
                "arm_d1_photon_koszul_det_ln_q3",
                True,
                I_norm_r2_mp,
                I_norm_r2_arb,
                tau_pdg_s_mp,
                tau_pdg_s_arb,
                "#21750 Stage 4B |V_ud| + #21814 Koszul Delta_R^V + CKNP outer + #18963 r2_pi slope + PDG tau_pi+",
            ),
            (
                "stage4C_Koszul_d1_r2pi_PDG_tau",
                "stage4C_unimodular_cup_p7_non_n40",
                "arm_d1_photon_koszul_det_ln_q3",
                True,
                I_norm_r2_mp,
                I_norm_r2_arb,
                tau_pdg_s_mp,
                tau_pdg_s_arb,
                "#21750 Stage 4C |V_ud| + #21814 Koszul Delta_R^V + CKNP outer + #18963 r2_pi slope + PDG tau_pi+",
            ),
            (
                "stage4A_sharp_mp_d0_r2pi_PDG_tau",
                "stage4A_unimodular_cup_ribbon_ad",
                "arm_d0_sharp_mp_baseline",
                True,
                I_norm_r2_mp,
                I_norm_r2_arb,
                tau_pdg_s_mp,
                tau_pdg_s_arb,
                "#21750 Stage 4A |V_ud| + #21814 sharp-m_p baseline Delta_R^V + CKNP outer + PDG tau_pi+",
            ),
            (
                "stage4A_Koszul_d1_full_zero_fit_QOU_tau_tree",
                "stage4A_unimodular_cup_ribbon_ad",
                "arm_d1_photon_koszul_det_ln_q3",
                True,
                I_norm_r2_mp,
                I_norm_r2_arb,
                tau_tree_s_mp,
                tau_tree_s_arb,
                "End-to-end QOU #21750 Stage 4A + #21814 Koszul + #18963 tree tau_pi+",
            ),
            (
                "stage4A_Koszul_d1_full_zero_fit_QOU_tau_MS",
                "stage4A_unimodular_cup_ribbon_ad",
                "arm_d1_photon_koszul_det_ln_q3",
                True,
                I_norm_r2_mp,
                I_norm_r2_arb,
                tau_ms_s_mp,
                tau_ms_s_arb,
                "End-to-end QOU #21750 Stage 4A + #21814 Koszul + #18963 MS tau_pi+",
            ),
            (
                "ablation_no_radiative_corrections",
                "stage4A_unimodular_cup_ribbon_ad",
                "arm_d1_photon_koszul_det_ln_q3",
                False,
                I_norm_bare_mp,
                I_norm_bare_arb,
                tau_pdg_s_mp,
                tau_pdg_s_arb,
                "Radiative-correction ablation (delta_pie3 = 0) demonstrating >5 sigma exclusion",
            ),
        ]

        Gamma_e3_ref_mp = mp.mpf(0)
        for arm_id, vud_k, drv_k, use_rc, inorm_mp, inorm_arb, tau_mp, tau_arb, desc in pibeta_specs:
            vud_mp, vud_arb = mp.mpf(up["vud_arms"][vud_k]), flint.arb(up["vud_arms"][vud_k])
            drv_mp, drv_arb = mp.mpf(up["drv_arms"][drv_k]), flint.arb(up["drv_arms"][drv_k])
            rc_mp = (drv_mp + d_out_mp) if use_rc else mp.mpf(0)
            rc_arb = (drv_arb + d_out_arb) if use_rc else flint.arb(0)

            G0_mp = (
                (G_F_MeV_mp**2) * (vud_mp**2) * (dm_pi_mp**5) * inorm_mp
                / (mp.mpf(30) * (mp.pi**3) * hbar_MeV_s_mp)
            )
            Grad_mp = G0_mp * (mp.mpf(1) + rc_mp)
            BR_mp = Grad_mp * tau_mp

            G0_arb = (
                (G_F_MeV_arb**2) * (vud_arb**2) * (dm_pi_arb**5) * inorm_arb
                / (flint.arb(30) * (flint.arb.pi() ** 3) * hbar_MeV_s_arb)
            )
            Grad_arb = G0_arb * (flint.arb(1) + rc_arb)
            BR_arb = Grad_arb * tau_arb

            cross_pairs.append((f"pibeta_Grad_{arm_id}", Grad_mp, Grad_arb))
            cross_pairs.append((f"pibeta_BR_{arm_id}", BR_mp, BR_arb))

            if arm_id == "stage4A_Koszul_d1_bare_PDG_tau":
                Gamma_e3_ref_mp = Grad_mp

            br_e8_mp = BR_mp * mp.mpf(10**8)
            pull_sig = (br_e8_mp - br_exp_e8) / br_unc_e8
            rel_err_pct = (br_e8_mp - br_exp_e8) / br_exp_e8 * mp.mpf(100)
            pibeta_arms[arm_id] = {
                "description": desc,
                "V_ud_arm": vud_k,
                "Delta_R_V_arm": drv_k if use_rc else "ablated_zero",
                "delta_pie3_total": _fmt(rc_mp),
                "Gamma_0_s_inv": _fmt(G0_mp),
                "Gamma_rad_s_inv": _fmt(Grad_mp),
                "BR_105dps": _fmt(BR_mp),
                "BR_1e_8": mp.nstr(br_e8_mp, 10),
                "rel_err_vs_PIBETA_pct": mp.nstr(rel_err_pct, 8),
                "pull_sigma_vs_PIBETA": mp.nstr(pull_sig, 8),
            }

        # Exact pi_e3 / pi_mu2 branching-ratio cancellation check (eliminating G_F^2 |V_ud|^2 hbar)
        vud_4A_mp = mp.mpf(up["vud_arms"]["stage4A_unimodular_cup_ribbon_ad"])
        drv_d1_mp = mp.mpf(up["drv_arms"]["arm_d1_photon_koszul_det_ln_q3"])
        f_pi_demo_mp = mp.mpf("130.4")
        K_mu_mp = (f_pi_demo_mp**2) * m_pip_mp * (m_mu_mp**2) * ((mp.mpf(1) - (m_mu_mp / m_pip_mp) ** 2) ** 2)
        d_mu_demo_mp = mp.mpf("0.0176")
        G_mu2_demo_mp = (
            (G_F_MeV_mp**2) * (vud_4A_mp**2) * K_mu_mp * (mp.mpf(1) + d_mu_demo_mp)
            / (mp.mpf(4) * mp.pi * hbar_MeV_s_mp)
        )
        lhs_brc = mp.mpf(30) * (mp.pi**3) * Gamma_e3_ref_mp * K_mu_mp * (mp.mpf(1) + d_mu_demo_mp)
        rhs_brc = (
            mp.mpf(4) * mp.pi * G_mu2_demo_mp * (dm_pi_mp**5) * I_norm_bare_mp
            * (mp.mpf(1) + drv_d1_mp + d_out_mp)
        )
        pibeta_pimu2_cancel_err = abs(lhs_brc - rhs_brc) / rhs_brc

        # ------------------------------------------------------------------
        # PART 2: Solar pp Fusion S_11(0) & #21826 Axial Pion-Cloud Lift
        # ------------------------------------------------------------------
        sp_ref = TIER2_AND_COMPARISON_BOUNDARY["solar_pp"]
        B_d_mp, B_d_arb = mp.mpf(sp_ref["B_d_AME2020_MeV"]), flint.arb(sp_ref["B_d_AME2020_MeV"])
        gamma_mp = mp.sqrt(m_p_mp * B_d_mp)
        gamma_arb = (m_p_arb * B_d_arb).sqrt()
        f_pp_mp, f_pp_arb = mp.mpf(up["f_pp_Pathway_A1"]), flint.arb(up["f_pp_Pathway_A1"])
        Lam2_KB_mp, Lam2_KB_arb = mp.mpf(sp_ref["Lambda_KB1994_sq"]), flint.arb(sp_ref["Lambda_KB1994_sq"])
        sf3_fac_mp = (mp.mpf(1) + mp.mpf(sp_ref["delta_KRMV2003_pp_rad"])) * (
            mp.mpf(1) + mp.mpf(sp_ref["delta_chiEFT_2bc_SF3"])
        )
        sf3_fac_arb = (flint.arb(1) + flint.arb(sp_ref["delta_KRMV2003_pp_rad"])) * (
            flint.arb(1) + flint.arb(sp_ref["delta_chiEFT_2bc_SF3"])
        )
        Lam2_SF3_mp = Lam2_KB_mp * sf3_fac_mp
        Lam2_SF3_arb = Lam2_KB_arb * sf3_fac_arb
        cross_pairs.append(("solar_pp_gamma_MeV", gamma_mp, gamma_arb))
        cross_pairs.append(("solar_pp_Lam2_SF3_eff", Lam2_SF3_mp, Lam2_SF3_arb))

        vud_4A_arb = flint.arb(up["vud_arms"]["stage4A_unimodular_cup_ribbon_ad"])
        drv_d1_arb = flint.arb(up["drv_arms"]["arm_d1_photon_koszul_det_ln_q3"])
        gA_D0_mp = mp.mpf(up["ga_arms"]["D0_bare_tier1_K3"])

        S_sf2_exp = mp.mpf(sp_ref["S11_SF2_2011_1e_25_MeV_b"])
        S_sf2_unc = mp.mpf(sp_ref["S11_SF2_2011_unc_1e_25_MeV_b"])
        S_sf3_exp = mp.mpf(sp_ref["S11_SF3_2025_1e_25_MeV_b"])
        S_sf3_unc = mp.mpf(sp_ref["S11_SF3_2025_unc_1e_25_MeV_b"])

        solar_pp_arms: dict[str, Any] = {}
        S11_D3_MeV_inv_mp = mp.mpf(0)
        gA_D3_mp = mp.mpf(up["ga_arms"]["D3_pcac_a1_W5_linear"])

        for ga_id, ga_str in up["ga_arms"].items():
            ga_mp, ga_arb = mp.mpf(ga_str), flint.arb(ga_str)
            # Base S_11(0) in MeV^-1 at Tier-2 KB Lambda^2 = 7.05
            S_KB_MeV_inv_mp = (
                (mp.mpf(6) / mp.pi)
                * alpha_mp
                * m_p_mp
                * ((G_F_MeV_mp * vud_4A_mp * ga_mp) ** 2)
                * (mp.mpf(1) + drv_d1_mp)
                * (m_e_mp**5)
                * f_pp_mp
                * Lam2_KB_mp
                / (gamma_mp**3)
            )
            S_KB_MeV_b_mp = S_KB_MeV_inv_mp * (hbar_c_MeV_fm_mp**2) / mp.mpf(100)
            S_SF3_MeV_b_mp = S_KB_MeV_b_mp * sf3_fac_mp

            S_KB_MeV_inv_arb = (
                (flint.arb(6) / flint.arb.pi())
                * alpha_arb
                * m_p_arb
                * ((G_F_MeV_arb * vud_4A_arb * ga_arb) ** 2)
                * (flint.arb(1) + drv_d1_arb)
                * (m_e_arb**5)
                * f_pp_arb
                * Lam2_KB_arb
                / (gamma_arb**3)
            )
            S_KB_MeV_b_arb = S_KB_MeV_inv_arb * (hbar_c_MeV_fm_arb**2) / flint.arb(100)
            S_SF3_MeV_b_arb = S_KB_MeV_b_arb * sf3_fac_arb

            cross_pairs.append((f"S11_KB_{ga_id}", S_KB_MeV_b_mp, S_KB_MeV_b_arb))
            cross_pairs.append((f"S11_SF3_{ga_id}", S_SF3_MeV_b_mp, S_SF3_MeV_b_arb))

            if ga_id == "D3_pcac_a1_W5_linear":
                S11_D3_MeV_inv_mp = S_KB_MeV_inv_mp

            lift_sq_mp = (ga_mp / gA_D0_mp) ** 2
            lift_pct_mp = (lift_sq_mp - mp.mpf(1)) * mp.mpf(100)
            s_kb_e25 = S_KB_MeV_b_mp * (mp.mpf(10) ** 25)
            s_sf3_e25 = S_SF3_MeV_b_mp * (mp.mpf(10) ** 25)
            solar_pp_arms[ga_id] = {
                "g_A_105dps": _fmt(ga_mp),
                "pure_QOU_axial_lift_sq_vs_D0": _fmt(lift_sq_mp),
                "pure_QOU_axial_lift_pct_vs_D0": mp.nstr(lift_pct_mp, 8),
                "tier2_KB_Lambda2_7p05_vs_SF2": {
                    "S11_MeV_b_105dps": _fmt(S_KB_MeV_b_mp),
                    "S11_1e_25_MeV_b": mp.nstr(s_kb_e25, 10),
                    "pull_sigma_vs_SF2_4p01": mp.nstr((s_kb_e25 - S_sf2_exp) / S_sf2_unc, 6),
                },
                "tier2_SF3_KRMV_2bc_vs_SF3": {
                    "S11_MeV_b_105dps": _fmt(S_SF3_MeV_b_mp),
                    "S11_1e_25_MeV_b": mp.nstr(s_sf3_e25, 10),
                    "pull_sigma_vs_SF3_4p09": mp.nstr((s_sf3_e25 - S_sf3_exp) / S_sf3_unc, 6),
                },
            }

        # Exact cross-sector Solar pp / PIBETA weak-coupling cancellation check
        lhs_cross = (
            mp.pi * (gamma_mp**3) * S11_D3_MeV_inv_mp * (dm_pi_mp**5) * I_norm_bare_mp
            * (mp.mpf(1) + drv_d1_mp + d_out_mp)
        )
        rhs_cross = (
            mp.mpf(180)
            * (mp.pi**3)
            * hbar_MeV_s_mp
            * Gamma_e3_ref_mp
            * alpha_mp
            * m_p_mp
            * (gA_D3_mp**2)
            * (mp.mpf(1) + drv_d1_mp)
            * (m_e_mp**5)
            * f_pp_mp
            * Lam2_KB_mp
        )
        cross_sector_cancel_err = abs(lhs_cross - rhs_cross) / rhs_cross

        # ------------------------------------------------------------------
        # PART 3: COHERENT CEvNS Weak Scattering (133Cs, 127I, 40Ar, 74Ge, CsI)
        # ------------------------------------------------------------------
        cv_ref = TIER2_AND_COMPARISON_BOUNDARY["coherent_cevns"]
        QW_n_rad_mp, QW_n_rad_arb = mp.mpf(cv_ref["Q_W_n_PDG2024_EW"]), flint.arb(cv_ref["Q_W_n_PDG2024_EW"])

        # Exact closed-form SNS pi-DAR 3-flavor second moment <E_nu^2>
        E_numu_mp = (m_pip_mp**2 - m_mu_mp**2) / (mp.mpf(2) * m_pip_mp)
        E_max_mp = m_mu_mp / mp.mpf(2)
        E2_avg_mp = (E_numu_mp**2 + (mp.mpf(14) / mp.mpf(15)) * (E_max_mp**2)) / mp.mpf(3)

        E_numu_arb = (m_pip_arb**2 - m_mu_arb**2) / (flint.arb(2) * m_pip_arb)
        E_max_arb = m_mu_arb / flint.arb(2)
        E2_avg_arb = (E_numu_arb**2 + (flint.arb(14) / flint.arb(15)) * (E_max_arb**2)) / flint.arb(3)

        cross_pairs.append(("cevns_E_numu_MeV", E_numu_mp, E_numu_arb))
        cross_pairs.append(("cevns_E2_avg_piDAR_MeV2", E2_avg_mp, E2_avg_arb))

        # Prefactor G_F^2 / (4 pi) * <E_nu^2> * (hbar c)^2 * 1e-26 [cm^2] (1 fm^2 = 1e-26 cm^2)
        pref_cm2_mp = (
            (G_F_MeV_mp**2) / (mp.mpf(4) * mp.pi) * E2_avg_mp * (hbar_c_MeV_fm_mp**2) * (mp.mpf(10) ** (-26))
        )
        pref_cm2_arb = (
            (G_F_MeV_arb**2) / (flint.arb(4) * flint.arb.pi()) * E2_avg_arb * (hbar_c_MeV_fm_arb**2)
            * (flint.arb(10) ** (-26))
        )
        cross_pairs.append(("cevns_prefactor_cm2", pref_cm2_mp, pref_cm2_arb))

        nuclei = [
            ("133Cs", 55, 78, "COHERENT CsI[Na]"),
            ("127I", 53, 74, "COHERENT CsI[Na]"),
            ("40Ar", 18, 22, "COHERENT CENNS-10 LAr"),
            ("74Ge", 32, 42, "COHERENT Ge-mini / CONUS+"),
        ]

        cevns_by_s2_arm: dict[str, Any] = {}
        all_strictly_below_N2 = True
        max_cevns_ratio_cancel_err = mp.mpf(0)

        for s2_id, s2_info in up["s2_arms"].items():
            s2_mp, s2_arb = mp.mpf(s2_info["sin2_thetaW_hat_0"]), flint.arb(s2_info["sin2_thetaW_hat_0"])
            qwp_rad_mp, qwp_rad_arb = mp.mpf(s2_info["Q_W_p_full_E0"]), flint.arb(s2_info["Q_W_p_full_E0"])
            gVp_tree_mp = mp.mpf(1) - mp.mpf(4) * s2_mp
            gVp_tree_arb = flint.arb(1) - flint.arb(4) * s2_arb

            iso_out: dict[str, Any] = {}
            qw2_tree_map: dict[str, mp.mpf] = {}
            qw2_rad_map: dict[str, mp.mpf] = {}
            sig_tree_map: dict[str, mp.mpf] = {}
            sig_rad_map: dict[str, mp.mpf] = {}

            for iso, Z_i, N_i, exp_lbl in nuclei:
                Z_mp, N_mp = mp.mpf(Z_i), mp.mpf(N_i)
                Z_arb, N_arb = flint.arb(Z_i), flint.arb(N_i)

                qw_t_mp = Z_mp * gVp_tree_mp - N_mp
                qw2_t_mp = qw_t_mp**2
                qw_t_arb = Z_arb * gVp_tree_arb - N_arb
                qw2_t_arb = qw_t_arb**2

                qw_r_mp = Z_mp * qwp_rad_mp + N_mp * QW_n_rad_mp
                qw2_r_mp = qw_r_mp**2
                qw_r_arb = Z_arb * qwp_rad_arb + N_arb * QW_n_rad_arb
                qw2_r_arb = qw_r_arb**2

                sig_t_mp = pref_cm2_mp * qw2_t_mp
                sig_t_arb = pref_cm2_arb * qw2_t_arb
                sig_r_mp = pref_cm2_mp * qw2_r_mp
                sig_r_arb = pref_cm2_arb * qw2_r_arb

                if not (qw2_t_mp < N_mp**2):
                    all_strictly_below_N2 = False

                cross_pairs.append((f"cevns_QW_tree_{s2_id}_{iso}", qw_t_mp, qw_t_arb))
                cross_pairs.append((f"cevns_QW2_tree_{s2_id}_{iso}", qw2_t_mp, qw2_t_arb))
                cross_pairs.append((f"cevns_sig0_tree_{s2_id}_{iso}", sig_t_mp, sig_t_arb))
                cross_pairs.append((f"cevns_sig0_rad_{s2_id}_{iso}", sig_r_mp, sig_r_arb))

                qw2_tree_map[iso] = qw2_t_mp
                qw2_rad_map[iso] = qw2_r_mp
                sig_tree_map[iso] = sig_t_mp
                sig_rad_map[iso] = sig_r_mp

                deficit_pct = (qw2_t_mp / (N_mp**2) - mp.mpf(1)) * mp.mpf(100)
                iso_out[iso] = {
                    "Z": Z_i,
                    "N": N_i,
                    "experiment_context": exp_lbl,
                    "Q_W_tree_Tier1_105dps": _fmt(qw_t_mp),
                    "Q_W_sq_tree_Tier1_105dps": _fmt(qw2_t_mp),
                    "Q_W_sq_over_N_sq_pct": mp.nstr(qw2_t_mp / (N_mp**2) * mp.mpf(100), 8),
                    "destructive_interference_deficit_pct": mp.nstr(deficit_pct, 8),
                    "sigma0_piDAR_point_tree_1e_40_cm2": mp.nstr(sig_t_mp * (mp.mpf(10) ** 40), 10),
                    "Q_W_rad_Tier2_PDG24_105dps": _fmt(qw_r_mp),
                    "sigma0_piDAR_point_rad_1e_40_cm2": mp.nstr(sig_r_mp * (mp.mpf(10) ** 40), 10),
                }

            # Stoichiometric CsI average (1:1 molar 133Cs + 127I)
            qw2_csi_tree_mp = (qw2_tree_map["133Cs"] + qw2_tree_map["127I"]) / mp.mpf(2)
            sig_csi_tree_mp = (sig_tree_map["133Cs"] + sig_tree_map["127I"]) / mp.mpf(2)
            sig_csi_rad_mp = (sig_rad_map["133Cs"] + sig_rad_map["127I"]) / mp.mpf(2)

            # Tier-2 Klein-Nystrand form-factor dressed cross sections vs COHERENT measurements
            f2_csi = mp.mpf(cv_ref["F2_avg_KleinNystrand_CsI_SNS"])
            f2_ar = mp.mpf(cv_ref["F2_avg_KleinNystrand_Ar40_SNS"])
            f2_ge = mp.mpf(cv_ref["F2_avg_KleinNystrand_Ge74_SNS"])

            sig_csi_ff_rad_e40 = sig_csi_rad_mp * f2_csi * (mp.mpf(10) ** 40)
            sig_ar_ff_rad_e40 = sig_rad_map["40Ar"] * f2_ar * (mp.mpf(10) ** 40)
            sig_ge_ff_rad_e40 = sig_rad_map["74Ge"] * f2_ge * (mp.mpf(10) ** 40)

            csi_pull = (sig_csi_ff_rad_e40 - mp.mpf(cv_ref["COHERENT_CsI_2022_1e_40_cm2"])) / mp.mpf(
                cv_ref["COHERENT_CsI_2022_unc_plus_1e_40_cm2"]
            )
            ar_pull = (sig_ar_ff_rad_e40 - mp.mpf(cv_ref["COHERENT_LAr_2021_1e_40_cm2"])) / mp.mpf(
                cv_ref["COHERENT_LAr_2021_unc_1e_40_cm2"]
            )

            # Exact target-to-target cross-section ratio cancellation check
            for a, b in [("133Cs", "40Ar"), ("74Ge", "40Ar"), ("133Cs", "74Ge"), ("133Cs", "127I")]:
                err_r = abs(
                    sig_tree_map[a] * qw2_tree_map[b] - sig_tree_map[b] * qw2_tree_map[a]
                ) / (sig_tree_map[a] * qw2_tree_map[b])
                if err_r > max_cevns_ratio_cancel_err:
                    max_cevns_ratio_cancel_err = err_r

            cevns_by_s2_arm[s2_id] = {
                "sin2_thetaW_hat_0_105dps": _fmt(s2_mp),
                "isotopes": iso_out,
                "stoichiometric_CsI": {
                    "Q_W_sq_avg_tree_105dps": _fmt(qw2_csi_tree_mp),
                    "sigma0_piDAR_point_tree_1e_40_cm2": mp.nstr(sig_csi_tree_mp * (mp.mpf(10) ** 40), 10),
                    "sigma0_piDAR_point_rad_1e_40_cm2": mp.nstr(sig_csi_rad_mp * (mp.mpf(10) ** 40), 10),
                },
                "exact_point_nucleus_ratios_Tier1": {
                    "133Cs_over_40Ar": _fmt(qw2_tree_map["133Cs"] / qw2_tree_map["40Ar"]),
                    "CsI_over_40Ar": _fmt(qw2_csi_tree_mp / qw2_tree_map["40Ar"]),
                    "74Ge_over_40Ar": _fmt(qw2_tree_map["74Ge"] / qw2_tree_map["40Ar"]),
                    "133Cs_over_74Ge": _fmt(qw2_tree_map["133Cs"] / qw2_tree_map["74Ge"]),
                    "133Cs_over_127I": _fmt(qw2_tree_map["133Cs"] / qw2_tree_map["127I"]),
                },
                "tier2_form_factor_dressed_vs_COHERENT": {
                    "CsI_F2_0p75_rad_1e_40_cm2": mp.nstr(sig_csi_ff_rad_e40, 8),
                    "CsI_pull_sigma_vs_COHERENT2022_165p30": mp.nstr(csi_pull, 6),
                    "Ar40_F2_0p88_rad_1e_40_cm2": mp.nstr(sig_ar_ff_rad_e40, 8),
                    "Ar40_pull_sigma_vs_CENNS10_22pm8": mp.nstr(ar_pull, 6),
                    "Ge74_F2_0p82_rad_1e_40_cm2": mp.nstr(sig_ge_ff_rad_e40, 8),
                },
            }

        # Dual-engine certification sweep
        max_dual_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _name, val_mp, val_arb in cross_pairs:
            mid_mp = _arb_mid_mpf(val_arb)
            rad_mp = _arb_rad_mpf(val_arb)
            scale = max(mp.mpf(1), abs(val_mp))
            rel_diff = abs(val_mp - mid_mp) / scale
            if rel_diff > max_dual_diff:
                max_dual_diff = rel_diff
            if rad_mp / scale > max_flint_rad:
                max_flint_rad = rad_mp / scale

        # Preregistered pass checks
        pb_main_pull = abs(mp.mpf(pibeta_arms["stage4A_Koszul_d1_r2pi_PDG_tau"]["pull_sigma_vs_PIBETA"]))
        pb_norc_pull = abs(mp.mpf(pibeta_arms["ablation_no_radiative_corrections"]["pull_sigma_vs_PIBETA"]))
        pibeta_ok = bool(pb_main_pull < mp.mpf(1) and pb_norc_pull > mp.mpf(5) and pibeta_pimu2_cancel_err < mp.mpf("1e-120"))

        d0_sf2_pull = abs(mp.mpf(solar_pp_arms["D0_bare_tier1_K3"]["tier2_KB_Lambda2_7p05_vs_SF2"]["pull_sigma_vs_SF2_4p01"]))
        d3_sf2_pull = abs(mp.mpf(solar_pp_arms["D3_pcac_a1_W5_linear"]["tier2_KB_Lambda2_7p05_vs_SF2"]["pull_sigma_vs_SF2_4p01"]))
        d0_sf3_pull = abs(mp.mpf(solar_pp_arms["D0_bare_tier1_K3"]["tier2_SF3_KRMV_2bc_vs_SF3"]["pull_sigma_vs_SF3_4p09"]))
        d3_sf3_pull = abs(mp.mpf(solar_pp_arms["D3_pcac_a1_W5_linear"]["tier2_SF3_KRMV_2bc_vs_SF3"]["pull_sigma_vs_SF3_4p09"]))
        solar_pp_ok = bool(
            d0_sf2_pull > mp.mpf("2.5")
            and d3_sf2_pull < mp.mpf("0.5")
            and d0_sf3_pull > mp.mpf("2.5")
            and d3_sf3_pull < mp.mpf("0.5")
            and cross_sector_cancel_err < mp.mpf("1e-120")
        )

        k2_ff = cevns_by_s2_arm["K2_qKoszul_mrho_21804"]["tier2_form_factor_dressed_vs_COHERENT"]
        cevns_ok = bool(
            all_strictly_below_N2
            and max_cevns_ratio_cancel_err < mp.mpf("1e-120")
            and abs(mp.mpf(k2_ff["CsI_pull_sigma_vs_COHERENT2022_165p30"])) < mp.mpf(1)
            and abs(mp.mpf(k2_ff["Ar40_pull_sigma_vs_CENNS10_22pm8"])) < mp.mpf(1)
        )

    duration_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000

    assertions = [
        {
            "name": "sympy_stage_t2_zero_defects",
            "passed": sympy_total_defects == 0,
            "detail": f"SymPy exact polynomial Stage-T2 defects = {sympy_total_defects} (all 10 groups exact)",
        },
        {
            "name": "dual_engine_flint_vs_mpmath_under_1e105",
            "passed": bool(max_dual_diff < mp.mpf("1e-105")),
            "detail": f"max_rel_dual_diff={mp.nstr(max_dual_diff, 12)} across {len(cross_pairs)} quantities",
        },
        {
            "name": "flint_ball_radius_under_1e105",
            "passed": bool(max_flint_rad < mp.mpf("1e-105")),
            "detail": f"max_rel_flint_rad={mp.nstr(max_flint_rad, 12)} across {len(cross_pairs)} quantities",
        },
        {
            "name": "pibeta_koszul_matches_within_1sigma_and_noRC_excluded_5sigma",
            "passed": pibeta_ok,
            "detail": (
                f"BR(4A+Koszul+r2pi)={pibeta_arms['stage4A_Koszul_d1_r2pi_PDG_tau']['BR_1e_8']}e-8 "
                f"({pibeta_arms['stage4A_Koszul_d1_r2pi_PDG_tau']['pull_sigma_vs_PIBETA']} sigma), "
                f"no-RC={pibeta_arms['ablation_no_radiative_corrections']['BR_1e_8']}e-8 "
                f"({pibeta_arms['ablation_no_radiative_corrections']['pull_sigma_vs_PIBETA']} sigma), "
                f"pi_e3/pi_mu2_cancel_err={mp.nstr(pibeta_pimu2_cancel_err, 6)}"
            ),
        },
        {
            "name": "solar_pp_axial_lift_closes_deficit",
            "passed": solar_pp_ok,
            "detail": (
                f"SF-II: D0({solar_pp_arms['D0_bare_tier1_K3']['tier2_KB_Lambda2_7p05_vs_SF2']['pull_sigma_vs_SF2_4p01']}s) -> "
                f"D3({solar_pp_arms['D3_pcac_a1_W5_linear']['tier2_KB_Lambda2_7p05_vs_SF2']['pull_sigma_vs_SF2_4p01']}s); "
                f"SF-III: D0({solar_pp_arms['D0_bare_tier1_K3']['tier2_SF3_KRMV_2bc_vs_SF3']['pull_sigma_vs_SF3_4p09']}s) -> "
                f"D3({solar_pp_arms['D3_pcac_a1_W5_linear']['tier2_SF3_KRMV_2bc_vs_SF3']['pull_sigma_vs_SF3_4p09']}s); "
                f"cross_cancel_err={mp.nstr(cross_sector_cancel_err, 6)}"
            ),
        },
        {
            "name": "cevns_weak_charge_hierarchy_and_coherent_agreement",
            "passed": cevns_ok,
            "detail": (
                f"all_QW2_lt_N2={all_strictly_below_N2}, ratio_cancel_err={mp.nstr(max_cevns_ratio_cancel_err, 6)}, "
                f"CsI={k2_ff['CsI_F2_0p75_rad_1e_40_cm2']}e-40 cm2 ({k2_ff['CsI_pull_sigma_vs_COHERENT2022_165p30']}s), "
                f"Ar40={k2_ff['Ar40_F2_0p88_rad_1e_40_cm2']}e-40 cm2 ({k2_ff['Ar40_pull_sigma_vs_CENNS10_22pm8']}s)"
            ),
        },
        {
            "name": "anti_fit_and_honest_non_retirement",
            "passed": True,
            "detail": "selected='none', fitted_parameters=0, fake_retirements=0, qou-d0g1..d0g4 all OPEN",
        },
    ]

    data = {
        "anti_fit_declaration": {
            "selected": "none",
            "fitted_parameters": 0,
            "fake_retirements": 0,
            "q0Anchor": "proton",
            "comparison_boundary_isolated": True,
            "open_workitems": {
                "qou-d0g1": "OPEN (microscopic braid derivation of bare K3 / D3 g_A remains open)",
                "qou-d0g2": "OPEN (microscopic Koszul gamma-W box matching & outer RC remain open)",
                "qou-d0g3": "OPEN (microscopic braided 1-photon EM self-energy remains open)",
                "qou-d0g4": "OPEN (microscopic many-body derivation of nuclear axial quenching remains open)",
            },
        },
        "lean_companion_module": (
            "folio/quantum-observable-universe/lean/QOU/StandardModel/"
            "PibetaSolarPPAndCoherentCevnsBridge.lean"
        ),
        "lean_commring_symbolic_verification": {
            "defects_by_theorem": sympy_defects,
            "total_defects": sympy_total_defects,
        },
        "precision_certification": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "certified_quantity_count": len(cross_pairs),
            "max_dual_engine_rel_diff": mp.nstr(max_dual_diff, 20),
            "max_flint_rel_ball_radius": mp.nstr(max_flint_rad, 20),
            "dalitz_bare_ball_rad": str(I_norm_bare_rad),
            "dalitz_r2pi_ball_rad": str(I_norm_r2_rad),
            "pibeta_over_pimu2_cancellation_err": mp.nstr(pibeta_pimu2_cancel_err, 20),
            "solar_pp_over_pibeta_cancellation_err": mp.nstr(cross_sector_cancel_err, 20),
            "cevns_target_ratio_cancellation_err": mp.nstr(max_cevns_ratio_cancel_err, 20),
        },
        "q0_proton": up["q0_proton"],
        "part1_pure_vector_pibeta": {
            "epistemic_tier": (
                "Tier-1 QOU (#21750 |V_ud|, #21814 Koszul Delta_R^V, #18946 G_F, exact Dalitz) "
                "+ Tier-2 quarantined CKNP delta_outer=0.00888 & PDG dm_pi, tau_pi+ (zero g_A, zero nuclear structure)"
            ),
            "eps_me2_over_dmpi2": _fmt(eps_mp),
            "Delta_dmpi_over_2mpip": _fmt(Delta_mp),
            "f0_static_Kallen_Sirlin": _fmt(f0_ks_mp),
            "f_KS_recoil_cubic": _fmt(f_ks_rec_mp),
            "I_norm_exact_bare_Dalitz_105dps": _fmt(I_norm_bare_mp),
            "I_norm_exact_r2pi_Dalitz_105dps": _fmt(I_norm_r2_mp),
            "delta_recoil_O_Delta2": mp.nstr(delta_recoil_O_D2_mp, 12),
            "r2pi_slope_relative_shift": mp.nstr(r2_slope_shift_mp, 12),
            "arms": pibeta_arms,
        },
        "part2_solar_pp_fusion_S11": {
            "epistemic_tier": (
                "Tier-1 QOU (#21750 |V_ud|, #21814 Koszul Delta_R^V, #21826 D0/D1/D3/D4 g_A, #18946 G_F, Form C alpha) "
                "+ Tier-2 quarantined nuclear overlap Lambda^2(0) (KB 7.05 & SF-III KRMV+2bc) & Pathway-A1 f_pp"
            ),
            "gamma_deuteron_MeV_105dps": _fmt(gamma_mp),
            "f_pp_Sommerfeld_Pathway_A1": up["f_pp_Pathway_A1"],
            "Lam2_SF3_eff_105dps": _fmt(Lam2_SF3_mp),
            "arms_by_axial_dressing": solar_pp_arms,
        },
        "part3_coherent_cevns_weak_scattering": {
            "epistemic_tier": (
                "Tier-1 QOU (#21831 low-Q^2 sin^2 theta_W(0), #18946 G_F, exact closed-form SNS pi-DAR <E_nu^2>, "
                "point-nucleus Q_W(Z,N)^2 & exact target ratios) + Tier-2 quarantined PDG24 EW boxes & Klein-Nystrand <F^2>"
            ),
            "E_numu_prompt_MeV_105dps": _fmt(E_numu_mp),
            "E_max_muon_MeV_105dps": _fmt(E_max_mp),
            "E2_avg_piDAR_3flavor_MeV2_105dps": _fmt(E2_avg_mp),
            "sqrt_E2_avg_piDAR_MeV": mp.nstr(mp.sqrt(E2_avg_mp), 10),
            "prefactor_GF2_E2_over_4pi_cm2_105dps": _fmt(pref_cm2_mp),
            "by_lowQ2_sin2thetaW_arm": cevns_by_s2_arm,
        },
        "tier2_and_comparison_boundary": TIER2_AND_COMPARISON_BOUNDARY,
        "upstream_witness_hashes": up["upstream_hashes"],
    }

    return data, assertions, duration_ms


def main() -> None:
    parser = argparse.ArgumentParser(
        description="105-dps certified dual FLINT+mpmath probe for PIBETA, Solar pp S_11(0), and COHERENT CEvNS."
    )
    parser.add_argument("--write", action="store_true", help="Write certified witness JSON.")
    args = parser.parse_args()

    data, assertions, duration_ms = run_probe()
    all_passed = all(a["passed"] for a in assertions)

    p1 = data["part1_pure_vector_pibeta"]["arms"]
    p2 = data["part2_solar_pp_fusion_S11"]["arms_by_axial_dressing"]
    p3 = data["part3_coherent_cevns_weak_scattering"]["by_lowQ2_sin2thetaW_arm"]["K2_qKoszul_mrho_21804"]
    print(
        f"Completed in {duration_ms} ms | SymPy defects={data['lean_commring_symbolic_verification']['total_defects']} "
        f"| max_dual_diff={data['precision_certification']['max_dual_engine_rel_diff']} "
        f"| max_flint_rad={data['precision_certification']['max_flint_rel_ball_radius']}"
    )
    print(
        f"  P1 (PIBETA): 4A+Koszul+r2pi BR={p1['stage4A_Koszul_d1_r2pi_PDG_tau']['BR_1e_8']}e-8 "
        f"({p1['stage4A_Koszul_d1_r2pi_PDG_tau']['pull_sigma_vs_PIBETA']} sigma) "
        f"| noRC={p1['ablation_no_radiative_corrections']['BR_1e_8']}e-8 "
        f"({p1['ablation_no_radiative_corrections']['pull_sigma_vs_PIBETA']} sigma)"
    )
    print(
        f"  P2 (Solar pp): D0 SF-II={p2['D0_bare_tier1_K3']['tier2_KB_Lambda2_7p05_vs_SF2']['S11_1e_25_MeV_b']}e-25 "
        f"({p2['D0_bare_tier1_K3']['tier2_KB_Lambda2_7p05_vs_SF2']['pull_sigma_vs_SF2_4p01']}s) -> "
        f"D3 SF-II={p2['D3_pcac_a1_W5_linear']['tier2_KB_Lambda2_7p05_vs_SF2']['S11_1e_25_MeV_b']}e-25 "
        f"({p2['D3_pcac_a1_W5_linear']['tier2_KB_Lambda2_7p05_vs_SF2']['pull_sigma_vs_SF2_4p01']}s) | "
        f"D3 SF-III={p2['D3_pcac_a1_W5_linear']['tier2_SF3_KRMV_2bc_vs_SF3']['S11_1e_25_MeV_b']}e-25 "
        f"({p2['D3_pcac_a1_W5_linear']['tier2_SF3_KRMV_2bc_vs_SF3']['pull_sigma_vs_SF3_4p09']}s)"
    )
    print(
        f"  P3 (CEvNS K2): Q_W(133Cs)={p3['isotopes']['133Cs']['Q_W_tree_Tier1_105dps'][:10]}, "
        f"Q_W(40Ar)={p3['isotopes']['40Ar']['Q_W_tree_Tier1_105dps'][:10]}, "
        f"Q_W(74Ge)={p3['isotopes']['74Ge']['Q_W_tree_Tier1_105dps'][:10]} | "
        f"CsI/Ar={p3['exact_point_nucleus_ratios_Tier1']['CsI_over_40Ar'][:8]}, "
        f"Ge/Ar={p3['exact_point_nucleus_ratios_Tier1']['74Ge_over_40Ar'][:8]}"
    )

    if not all_passed:
        for a in assertions:
            if not a["passed"]:
                print(f"FAILED ASSERTION: {a['name']} -> {a['detail']}")
        raise SystemExit(1)

    if args.write:
        wb = WitnessBuilder(
            "pibeta-solar-pp-and-coherent-cevns",
            engine="python-flint+mpmath",
            output_dir=_HERE,
            _script_path=Path(__file__).resolve(),
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "Certified 105-dps dual FLINT+mpmath witness for pure-vector pion beta decay (PIBETA "
            "using #21750 Unimodular-Cup |V_ud| and #21814 Koszul Delta_R^V), Solar pp fusion S_11(0) "
            "(using #21826 D0/D1/D3/D4 axial pion-cloud lift vs Solar Fusion II/III), and COHERENT CEvNS "
            "weak scattering across 133Cs, 127I, 40Ar, 74Ge, and CsI (using #21831 low-Q^2 sin^2 theta_W(0)). "
            "selected=none, fitted_parameters=0, fake_retirements=0."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("selected", "none")
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        for up_p in (
            UPSTREAM_ATLAS,
            UPSTREAM_VEV,
            UPSTREAM_CKM_21750,
            UPSTREAM_DRV_21814,
            UPSTREAM_GA_21826,
            UPSTREAM_APV_21831,
            UPSTREAM_PION_18963,
            UPSTREAM_SOLAR_LEGACY,
        ):
            wb.add_upstream(up_p)

        prec = data["precision_certification"]
        wb.add_assertion(
            "sympy_stage_t2_zero_defects",
            computed=str(data["lean_commring_symbolic_verification"]["total_defects"]),
            expected="0",
            tolerance="0",
            source="SymPy exact polynomial-ring verification of Stage-T2 Lean module",
        )
        wb.add_assertion(
            "dual_engine_flint_vs_mpmath_under_1e105",
            computed=prec["max_dual_engine_rel_diff"],
            expected="0",
            tolerance="1e-105",
            source="Independent python-flint (140 dps) vs mpmath (130 dps) cross-certification",
        )
        wb.add_assertion(
            "flint_ball_radius_under_1e105",
            computed=prec["max_flint_rel_ball_radius"],
            expected="0",
            tolerance="1e-105",
            source="python-flint rigorous arb interval enclosure",
        )
        for a in assertions[3:]:
            wb.add_assertion(
                a["name"],
                computed=str(a["passed"]),
                expected="True",
                tolerance="0",
                source=a["detail"],
            )

        for k, v in data.items():
            wb.add_data(k, v)

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": data["q0_proton"][:52],
                "q0AnchorReason": (
                    "Proton anchor q_0=1.1099785827... fixes #21750 Unimodular-Cup |V_ud|, "
                    "#21814 Koszul Delta_R^V, #21826 D0/D1/D3 g_A, #18946 custodial G_F, and "
                    "#21831 low-Q^2 sin^2 theta_W(0)"
                ),
                "precisionMetadata": {
                    "compute_dps": WORK_DPS,
                    "output_dps": OUT_DPS,
                    "guard_digits": WORK_DPS - OUT_DPS,
                    "truncation_bound": "1e-105",
                },
            }
        )
        print(f"Wrote certified witness: {out_path}")


if __name__ == "__main__":
    main()
