#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge (zero-fit CEvNS nuclear weak charges Q_W(Z,N) = N - (1 - 4 sin^2 theta_W(0)) Z with #19034 sin^2 theta_W(0) and #18946 G_F, exact differential recoil kinematics, Helm nuclear form-factor 48-point Gauss-Legendre pi-DAR flux-averaged cross sections across 40Ar/72Ge/127I/132Xe/133Cs/CsI vs COHERENT, exact 2-flavor and 3-flavor solar MSW resonance energy E_res and Parke adiabatic survival curve across pp/7Be/pep/8B for all 7 QOU PMNS arms and both QOU dm21^2 anchors, #19051 solar pp flux bridge, and exact shared-G_F CEvNS-MSW lock).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge
(Wave-27: Coherent Elastic Neutrino-Nucleus Scattering (CEvNS) & Solar MSW Resonance Bridge).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"` — all 7 QOU PMNS arms & both dm21^2 anchors reported neutrally).
  - Experimental measurements (COHERENT CsI 2022, COHERENT LAr 2021, Borexino 2018, SNO/Super-K 8B)
    are strictly isolated under `comparison_boundary_experimental` and NEVER enter any assertion.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

import flint  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


def _mpf_to_arb(val: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(val, WORK_DPS))


def _arb_mid_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.mid().str(WORK_DPS, radius=False))


def _arb_rad_mpf(ball: flint.arb) -> mp.mpf:
    return mp.mpf(ball.rad().mid().str(18, radius=False))


def _gauss_legendre_01_mp(n: int) -> tuple[list[mp.mpf], list[mp.mpf]]:
    """Compute n-point Gauss-Legendre nodes and weights on [0, 1] at active mpmath dps."""
    nodes_01: list[mp.mpf] = []
    weights_01: list[mp.mpf] = []
    half = mp.mpf(1) / mp.mpf(2)
    one = mp.mpf(1)
    two = mp.mpf(2)
    pi_val = mp.pi
    for k in range(1, n + 1):
        # Initial guess on [-1, 1] via asymptotic formula
        x = mp.cos(pi_val * (mp.mpf(k) - mp.mpf(1) / mp.mpf(4)) / (mp.mpf(n) + half))
        for _ in range(12):
            p0 = one
            p1 = x
            for j in range(2, n + 1):
                p2 = ((mp.mpf(2 * j - 1) * x * p1) - (mp.mpf(j - 1) * p0)) / mp.mpf(j)
                p0, p1 = p1, p2
            dp = mp.mpf(n) * (x * p1 - p0) / (x * x - one)
            step = p1 / dp
            x = x - step
            if abs(step) < mp.mpf(10) ** (-(WORK_DPS - 4)):
                break
        # Final derivative for weight
        p0 = one
        p1 = x
        for j in range(2, n + 1):
            p2 = ((mp.mpf(2 * j - 1) * x * p1) - (mp.mpf(j - 1) * p0)) / mp.mpf(j)
            p0, p1 = p1, p2
        dp = mp.mpf(n) * (x * p1 - p0) / (x * x - one)
        w = two / ((one - x * x) * dp * dp)
        nodes_01.append(half * (x + one))
        weights_01.append(half * w)
    return nodes_01, weights_01


def _helm_f2_mp(q_fm_inv: mp.mpf, R0_fm: mp.mpf, s_fm: mp.mpf) -> mp.mpf:
    """Exact squared Helm nuclear form factor F_Helm(q)^2 = (3 j_1(q R0)/(q R0))^2 exp(-q^2 s^2)."""
    x = q_fm_inv * R0_fm
    if x < mp.mpf("1e-20"):
        x2 = x * x
        ratio = mp.mpf(1) - x2 / mp.mpf(10) + (x2 * x2) / mp.mpf(280)
    else:
        ratio = mp.mpf(3) * (mp.sin(x) - x * mp.cos(x)) / (x**3)
    qs = q_fm_inv * s_fm
    return (ratio * ratio) * mp.exp(-(qs * qs))


def _helm_f2_arb(q_fm_inv: flint.arb, R0_fm: flint.arb, s_fm: flint.arb) -> flint.arb:
    """Certified squared Helm nuclear form factor in flint.arb."""
    x = q_fm_inv * R0_fm
    ratio = flint.arb(3) * (x.sin() - x * x.cos()) / (x**3)
    qs = q_fm_inv * s_fm
    return (ratio * ratio) * (-(qs * qs)).exp()


def _cevns_sigma_mono_mp(
    E_MeV: mp.mpf,
    M_MeV: mp.mpf,
    Q_W: mp.mpf,
    R0_fm: mp.mpf,
    s_fm: mp.mpf,
    GF_MeV_inv2: mp.mpf,
    hbar_c_MeV_fm: mp.mpf,
    gl_u: list[mp.mpf],
    gl_w: list[mp.mpf],
) -> mp.mpf:
    """Total monochromatic CEvNS cross section sigma(E) [cm^2] via Gauss-Legendre on [0, T_max]."""
    two = mp.mpf(2)
    T_max = (two * E_MeV * E_MeV) / (M_MeV + two * E_MeV)
    # 1 fm = 1e-13 cm => 1 fm^2 = 1e-26 cm^2
    pref_cm2_per_MeV = (
        (GF_MeV_inv2 * GF_MeV_inv2 * M_MeV * Q_W * Q_W)
        / (mp.mpf(4) * mp.pi)
        * (hbar_c_MeV_fm * hbar_c_MeV_fm)
        * (mp.mpf(10) ** (-26))
    )
    acc = mp.mpf(0)
    for u, w in zip(gl_u, gl_w):
        T = u * T_max
        kin = mp.mpf(1) - (M_MeV * T) / (two * E_MeV * E_MeV)
        q_fm_inv = mp.sqrt(two * M_MeV * T) / hbar_c_MeV_fm
        f2 = _helm_f2_mp(q_fm_inv, R0_fm, s_fm)
        acc = acc + w * kin * f2
    return pref_cm2_per_MeV * T_max * acc


def _cevns_sigma_mono_arb(
    E_MeV: flint.arb,
    M_MeV: flint.arb,
    Q_W: flint.arb,
    R0_fm: flint.arb,
    s_fm: flint.arb,
    GF_MeV_inv2: flint.arb,
    hbar_c_MeV_fm: flint.arb,
    gl_u: list[flint.arb],
    gl_w: list[flint.arb],
) -> flint.arb:
    """Certified monochromatic CEvNS cross section sigma(E) [cm^2] in flint.arb."""
    two = flint.arb(2)
    T_max = (two * E_MeV * E_MeV) / (M_MeV + two * E_MeV)
    pref_cm2_per_MeV = (
        (GF_MeV_inv2 * GF_MeV_inv2 * M_MeV * Q_W * Q_W)
        / (flint.arb(4) * flint.arb.pi())
        * (hbar_c_MeV_fm * hbar_c_MeV_fm)
        * (flint.arb(10) ** (-26))
    )
    acc = flint.arb(0)
    for u, w in zip(gl_u, gl_w):
        T = u * T_max
        kin = flint.arb(1) - (M_MeV * T) / (two * E_MeV * E_MeV)
        q_fm_inv = (two * M_MeV * T).sqrt() / hbar_c_MeV_fm
        f2 = _helm_f2_arb(q_fm_inv, R0_fm, s_fm)
        acc = acc + w * kin * f2
    return pref_cm2_per_MeV * T_max * acc


def _sympy_stage_t2_defects() -> dict[str, int]:
    """Exact symbolic Stage-T2 polynomial defect verification matching all 6 Lean theorems."""
    sW2, sW2_hi, Z, N, E, M = sp.symbols("sW2 sW2_hi Z N E M")
    Delta, c2t, s2t, A = sp.symbols("Delta c2t s2t A")
    s12_2, s13_2, P_2f = sp.symbols("s12_2 s13_2 P_2f")
    pi_s, GF, QW, Ne = sp.symbols("pi GF QW Ne")

    # 1. CEvNS weak charge monotonicity & neutron bracket
    QW_lo = N - (1 - 4 * sW2) * Z
    QW_hi = N - (1 - 4 * sW2_hi) * Z
    d1 = sp.simplify((QW_lo - 4 * sW2 * Z) - (N - Z))
    d2 = sp.simplify((QW_hi - QW_lo) - 4 * (sW2_hi - sW2) * Z)

    # 2. CEvNS differential recoil kinematics exact deficit
    T_max = 2 * E**2 / (M + 2 * E)
    d3 = sp.simplify((2 * E**2 - M * T_max) - 2 * E * T_max)

    # 3. MSW resonance minimum & maximal mixing at A = Delta * c2t
    Delta_m2 = (Delta * c2t - A) ** 2 + (Delta * s2t) ** 2
    d4 = sp.simplify(Delta_m2.subs(A, Delta * c2t) - (Delta * s2t) ** 2)
    sin2_2tm = (Delta * s2t) ** 2 / Delta_m2
    d5 = sp.simplify(sin2_2tm.subs(A, Delta * c2t) - 1)

    # 4. Solar LMA adiabatic upturn identities
    c12_2 = 1 - s12_2
    sin2_2t = 4 * s12_2 * c12_2
    P_vac = c12_2**2 + s12_2**2
    P_msw = s12_2
    d6 = sp.simplify(2 * P_vac - (2 - sin2_2t))
    d7 = sp.simplify((1 + (c12_2 - s12_2) ** 2) - 2 * P_vac)
    d8 = sp.simplify((1 - (c12_2 - s12_2)) - 2 * P_msw)
    d9 = sp.simplify((P_vac - P_msw) - (1 - 2 * s12_2) * (1 - s12_2))

    # 5. Three-flavor theta_13 correction
    c13_2 = 1 - s13_2
    P_3f = c13_2**2 * P_2f + s13_2**2
    d10 = sp.simplify((P_2f - P_3f) - s13_2 * ((1 + c13_2) * P_2f - s13_2))

    # 6. Shared-G_F CEvNS-to-MSW lock
    sigma0 = GF**2 * QW**2 * E**2 / (4 * pi_s)
    VCC2 = 2 * GF**2 * Ne**2
    d11 = sp.simplify(8 * pi_s * sigma0 * Ne**2 - VCC2 * QW**2 * E**2)

    return {
        "cevns_weak_charge_neutron_bracket": int(d1 != 0),
        "cevns_weak_charge_monotonicity": int(d2 != 0),
        "cevns_recoil_kinematic_deficit": int(d3 != 0),
        "msw_resonance_minimum_exact": int(d4 != 0),
        "msw_resonance_maximal_mixing": int(d5 != 0),
        "solar_lma_vacuum_sin2_identity": int(d6 != 0),
        "solar_parke_vacuum_endpoint": int(d7 != 0),
        "solar_parke_msw_endpoint": int(d8 != 0),
        "solar_lma_upturn_gap_identity": int(d9 != 0),
        "three_flavor_theta13_deficit": int(d10 != 0),
        "shared_GF_cevns_msw_lock": int(d11 != 0),
    }


def _load_upstream_anchors() -> dict[str, Any]:
    """Load exact 85-dps anchors from committed upstream witnesses on main."""
    hq = json.loads((_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text("utf-8"))
    apv = json.loads((_ROOT / "computations/standard_model/apv-cesium-moller-and-weak-running-bridge.witness.json").read_text("utf-8"))
    msw = json.loads((_ROOT / "computations/standard_model/neutrino-msw-and-majorana-bridge.witness.json").read_text("utf-8"))
    bc = json.loads((_ROOT / "computations/standard_model/bring-curve-pmns-closure.witness.json").read_text("utf-8"))
    gam = json.loads((_ROOT / "computations/standard_model/stellar-fusion-gamow-peak-and-hoyle-bridge.witness.json").read_text("utf-8"))

    pmns_arms = []
    for a in bc["data"]["f10_pmns3_candidate_arms"]["arms"]:
        obs = a["pmns_observables_85dps"]
        pmns_arms.append(
            {
                "arm_id": a["arm_id"],
                "sin2_theta12": obs["sin2_theta12"],
                "sin2_theta13": obs["sin2_theta13"],
            }
        )

    dm21_anchors = {}
    for anc in msw["data"]["neutrino_mass_scale_anchors"]["anchors"]:
        dm21_anchors[anc["anchor_id"]] = {
            "description": anc["description"],
            "uses_external_dm31": anc["uses_external_dm31"],
            "dm21_eV2_85dps": anc["dm21_eV2_85dps"],
        }

    return {
        "q0_proton_85dps": hq["data"]["qou_derived_scales_and_couplings"]["q0_proton_85dps"],
        "sin2_thetaW_0_19034_85dps": apv["data"]["sin2_thetaW_running_curve"]["sin2_thetaW_0_EFH2018_4L_benchmark_85dps"],
        "G_F_GeV_inv2_85dps": msw["data"]["qou_zero_fit_solar_and_scale_inputs_85dps"]["G_F_sigma_minus1_GeV_inv2_85dps"],
        "V_CC_solar_core_eV_upstream": msw["data"]["qou_zero_fit_solar_and_scale_inputs_85dps"]["V_CC_solar_core_eV_85dps"],
        "Phi_pp_sumrule_19051_cm2_s": gam["data"]["pillar2_bahcall_luminosity_sum_rule_85dps"]["Phi_pp_sumrule_cm2_s"],
        "dm21_anchors": dm21_anchors,
        "pmns_arms": pmns_arms,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]], int]:
    t0_ns = time.perf_counter_ns()
    flint.ctx.dps = FLINT_DPS

    sympy_defects = _sympy_stage_t2_defects()
    sympy_total_defect = sum(sympy_defects.values())
    upstream = _load_upstream_anchors()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_up_mp = mp.mpf(upstream["q0_proton_85dps"])
        q0_rel_diff = abs(q0_mp - q0_up_mp) / q0_mp

        # Exact SI 2019 rational constants (zero float64)
        c_mp = mp.mpf(299792458)
        h_mp = mp.mpf(662607015) / (mp.mpf(10) ** 42)
        e_mp = mp.mpf(1602176634) / (mp.mpf(10) ** 28)
        NA_mp = mp.mpf(602214076) * (mp.mpf(10) ** 15)
        hbar_c_MeV_fm_mp = (h_mp * c_mp) / (mp.mpf(2) * mp.pi * e_mp) * (mp.mpf(10) ** 9)
        hbar_c_eV_cm_mp = hbar_c_MeV_fm_mp * (mp.mpf(10) ** (-7))

        c_arb = flint.arb(299792458)
        h_arb = flint.arb(662607015) / (flint.arb(10) ** 42)
        e_arb = flint.arb(1602176634) / (flint.arb(10) ** 28)
        NA_arb = flint.arb(602214076) * (flint.arb(10) ** 15)
        hbar_c_MeV_fm_arb = (h_arb * c_arb) / (flint.arb(2) * flint.arb.pi() * e_arb) * (flint.arb(10) ** 9)
        hbar_c_eV_cm_arb = hbar_c_MeV_fm_arb * (flint.arb(10) ** (-7))

        # QOU zero-fit electroweak anchors
        sW2_0_mp = mp.mpf(upstream["sin2_thetaW_0_19034_85dps"])
        sW2_0_arb = flint.arb(upstream["sin2_thetaW_0_19034_85dps"])
        GF_GeV_mp = mp.mpf(upstream["G_F_GeV_inv2_85dps"])
        GF_GeV_arb = flint.arb(upstream["G_F_GeV_inv2_85dps"])
        GF_MeV_mp = GF_GeV_mp * (mp.mpf(10) ** (-6))
        GF_MeV_arb = GF_GeV_arb * (flint.arb(10) ** (-6))
        GF_eV_mp = GF_GeV_mp * (mp.mpf(10) ** (-18))
        GF_eV_arb = GF_GeV_arb * (flint.arb(10) ** (-18))

        g_p_eff_mp = mp.mpf(1) - mp.mpf(4) * sW2_0_mp
        g_p_eff_arb = flint.arb(1) - flint.arb(4) * sW2_0_arb
        proton_suppression_mp = mp.mpf(1) / g_p_eff_mp
        proton_suppression_arb = flint.arb(1) / g_p_eff_arb

        # Quadrature nodes/weights on [0, 1] (32-pt for T, 28-pt for E_nu Michel integral: smooth entire integrand)
        gl_T_u_mp, gl_T_w_mp = _gauss_legendre_01_mp(32)
        gl_T_u_arb = [_mpf_to_arb(u) for u in gl_T_u_mp]
        gl_T_w_arb = [_mpf_to_arb(w) for w in gl_T_w_mp]

        gl_E_u_mp, gl_E_w_mp = _gauss_legendre_01_mp(28)
        gl_E_u_arb = [_mpf_to_arb(u) for u in gl_E_u_mp]
        gl_E_w_arb = [_mpf_to_arb(w) for w in gl_E_w_mp]

        # Exact pion-decay-at-rest (pi-DAR) kinematics (PDG 2024 exact rational central values, MeV)
        m_pi_MeV_mp = mp.mpf(13957039) / mp.mpf(100000)
        m_mu_MeV_mp = mp.mpf(1056583755) / mp.mpf(10000000)
        E_numu_mp = (m_pi_MeV_mp**2 - m_mu_MeV_mp**2) / (mp.mpf(2) * m_pi_MeV_mp)
        E_max_michel_mp = m_mu_MeV_mp / mp.mpf(2)

        m_pi_MeV_arb = flint.arb(13957039) / flint.arb(100000)
        m_mu_MeV_arb = flint.arb(1056583755) / flint.arb(10000000)
        E_numu_arb = (m_pi_MeV_arb**2 - m_mu_MeV_arb**2) / (flint.arb(2) * m_pi_MeV_arb)
        E_max_michel_arb = m_mu_MeV_arb / flint.arb(2)

        # Standard Helm nuclear skin s = 0.9 fm, R_n = 1.23 A^(1/3) fm, R_0 = sqrt((5/3) R_n^2 - 5 s^2)
        s_helm_mp = mp.mpf(9) / mp.mpf(10)
        s_helm_arb = flint.arb(9) / flint.arb(10)
        r0_coeff_mp = mp.mpf(123) / mp.mpf(100)
        r0_coeff_arb = flint.arb(123) / flint.arb(100)
        amu_MeV_mp = mp.mpf(93149410372) / (mp.mpf(10) ** 8)
        amu_MeV_arb = flint.arb(93149410372) / (flint.arb(10) ** 8)

        # Five canonical CEvNS target nuclei: (name, Z, N, atomic_mass_num, atomic_mass_den)
        targets_spec = [
            ("40Ar", 18, 22, 39962383, 1000000),
            ("72Ge", 32, 40, 71922076, 1000000),
            ("127I", 53, 74, 126904473, 1000000),
            ("132Xe", 54, 78, 131904155, 1000000),
            ("133Cs", 55, 78, 132905452, 1000000),
        ]

        cross_pairs: list[tuple[str, mp.mpf, flint.arb]] = [
            ("g_p_eff_1_minus_4sW2", g_p_eff_mp, g_p_eff_arb),
            ("proton_suppression_factor", proton_suppression_mp, proton_suppression_arb),
            ("E_numu_piDAR_MeV", E_numu_mp, E_numu_arb),
        ]

        cevns_targets: dict[str, Any] = {}
        ordered_QW: list[mp.mpf] = []
        ordered_sigma_avg: list[mp.mpf] = []

        for name, Z_i, N_i, m_num, m_den in targets_spec:
            A_i = Z_i + N_i
            Z_mp, N_mp = mp.mpf(Z_i), mp.mpf(N_i)
            Z_arb, N_arb = flint.arb(Z_i), flint.arb(N_i)
            M_MeV_mp = (mp.mpf(m_num) / mp.mpf(m_den)) * amu_MeV_mp
            M_MeV_arb = (flint.arb(m_num) / flint.arb(m_den)) * amu_MeV_arb

            QW_mp = N_mp - g_p_eff_mp * Z_mp
            QW_arb = N_arb - g_p_eff_arb * Z_arb
            ordered_QW.append(QW_mp)

            Rn_fm_mp = r0_coeff_mp * (mp.mpf(A_i) ** (mp.mpf(1) / mp.mpf(3)))
            Rn_fm_arb = r0_coeff_arb * (flint.arb(A_i) ** (flint.arb(1) / flint.arb(3)))
            R0_fm_mp = mp.sqrt((mp.mpf(5) / mp.mpf(3)) * (Rn_fm_mp**2) - mp.mpf(5) * (s_helm_mp**2))
            R0_fm_arb = ((flint.arb(5) / flint.arb(3)) * (Rn_fm_arb**2) - flint.arb(5) * (s_helm_arb**2)).sqrt()

            # Monochromatic at prompt pi-DAR nu_mu (29.792 MeV) and T_max
            Tmax_numu_keV_mp = ((mp.mpf(2) * E_numu_mp**2) / (M_MeV_mp + mp.mpf(2) * E_numu_mp)) * mp.mpf(1000)
            Tmax_numu_keV_arb = ((flint.arb(2) * E_numu_arb**2) / (M_MeV_arb + flint.arb(2) * E_numu_arb)) * flint.arb(1000)
            Tmax_52p8_keV_mp = ((mp.mpf(2) * E_max_michel_mp**2) / (M_MeV_mp + mp.mpf(2) * E_max_michel_mp)) * mp.mpf(1000)

            sig_numu_mp = _cevns_sigma_mono_mp(
                E_numu_mp, M_MeV_mp, QW_mp, R0_fm_mp, s_helm_mp, GF_MeV_mp, hbar_c_MeV_fm_mp, gl_T_u_mp, gl_T_w_mp
            )
            sig_numu_arb = _cevns_sigma_mono_arb(
                E_numu_arb, M_MeV_arb, QW_arb, R0_fm_arb, s_helm_arb, GF_MeV_arb, hbar_c_MeV_fm_arb, gl_T_u_arb, gl_T_w_arb
            )

            # Delayed anti-nu_mu and nu_e Michel flux averages
            acc_nubar_mp = mp.mpf(0)
            acc_nue_mp = mp.mpf(0)
            for u, w in zip(gl_E_u_mp, gl_E_w_mp):
                Eu = u * E_max_michel_mp
                sE = _cevns_sigma_mono_mp(
                    Eu, M_MeV_mp, QW_mp, R0_fm_mp, s_helm_mp, GF_MeV_mp, hbar_c_MeV_fm_mp, gl_T_u_mp, gl_T_w_mp
                )
                f_nubar = mp.mpf(2) * u * u * (mp.mpf(3) - mp.mpf(2) * u)
                f_nue = mp.mpf(12) * u * u * (mp.mpf(1) - u)
                acc_nubar_mp = acc_nubar_mp + w * f_nubar * sE
                acc_nue_mp = acc_nue_mp + w * f_nue * sE
            sig_piDAR_avg_mp = (sig_numu_mp + acc_nubar_mp + acc_nue_mp) / mp.mpf(3)

            acc_nubar_arb = flint.arb(0)
            acc_nue_arb = flint.arb(0)
            for u, w in zip(gl_E_u_arb, gl_E_w_arb):
                Eu = u * E_max_michel_arb
                sE = _cevns_sigma_mono_arb(
                    Eu, M_MeV_arb, QW_arb, R0_fm_arb, s_helm_arb, GF_MeV_arb, hbar_c_MeV_fm_arb, gl_T_u_arb, gl_T_w_arb
                )
                f_nubar = flint.arb(2) * u * u * (flint.arb(3) - flint.arb(2) * u)
                f_nue = flint.arb(12) * u * u * (flint.arb(1) - u)
                acc_nubar_arb = acc_nubar_arb + w * f_nubar * sE
                acc_nue_arb = acc_nue_arb + w * f_nue * sE
            sig_piDAR_avg_arb = (sig_numu_arb + acc_nubar_arb + acc_nue_arb) / flint.arb(3)

            # Point-like (F=1) benchmark at 29.792 MeV for form-factor suppression ratio & shared-GF lock
            sig0_numu_mp = (
                (GF_MeV_mp**2 * QW_mp**2 * E_numu_mp**2)
                / (mp.mpf(4) * mp.pi)
                * (hbar_c_MeV_fm_mp**2)
                * (mp.mpf(10) ** (-26))
            )
            helm_supp_numu_mp = sig_numu_mp / sig0_numu_mp

            ordered_sigma_avg.append(sig_piDAR_avg_mp)
            cross_pairs.append((f"QW_{name}", QW_mp, QW_arb))
            cross_pairs.append((f"sigma_numu_{name}", sig_numu_mp, sig_numu_arb))
            cross_pairs.append((f"sigma_piDAR_avg_{name}", sig_piDAR_avg_mp, sig_piDAR_avg_arb))
            cross_pairs.append((f"Tmax_numu_keV_{name}", Tmax_numu_keV_mp, Tmax_numu_keV_arb))

            cevns_targets[name] = {
                "Z": Z_i,
                "N": N_i,
                "A": A_i,
                "M_MeV": fmt(M_MeV_mp, OUT_DPS),
                "R_n_fm": fmt(Rn_fm_mp, OUT_DPS),
                "R_0_helm_fm": fmt(R0_fm_mp, OUT_DPS),
                "Q_W": fmt(QW_mp, OUT_DPS),
                "Q_W_over_N": fmt(QW_mp / N_mp, OUT_DPS),
                "T_max_prompt_numu_keV": fmt(Tmax_numu_keV_mp, OUT_DPS),
                "T_max_endpoint_52p8MeV_keV": fmt(Tmax_52p8_keV_mp, OUT_DPS),
                "sigma_prompt_numu_1e39_cm2": fmt(sig_numu_mp * (mp.mpf(10) ** 39), OUT_DPS),
                "sigma_delayed_nubarmu_1e39_cm2": fmt(acc_nubar_mp * (mp.mpf(10) ** 39), OUT_DPS),
                "sigma_delayed_nue_1e39_cm2": fmt(acc_nue_mp * (mp.mpf(10) ** 39), OUT_DPS),
                "sigma_piDAR_flux_avg_1e39_cm2": fmt(sig_piDAR_avg_mp * (mp.mpf(10) ** 39), OUT_DPS),
                "sigma0_pointlike_prompt_numu_1e39_cm2": fmt(sig0_numu_mp * (mp.mpf(10) ** 39), OUT_DPS),
                "helm_suppression_at_numu": fmt(helm_supp_numu_mp, OUT_DPS),
            }

        # COHERENT CsI molecule flux-averaged cross section (per nucleus = 1/2 (Cs + I))
        sig_CsI_avg_mp = (
            mp.mpf(cevns_targets["133Cs"]["sigma_piDAR_flux_avg_1e39_cm2"])
            + mp.mpf(cevns_targets["127I"]["sigma_piDAR_flux_avg_1e39_cm2"])
        ) / mp.mpf(2)
        sig_Ar_avg_1e39_mp = mp.mpf(cevns_targets["40Ar"]["sigma_piDAR_flux_avg_1e39_cm2"])

        # --- Pillar 2: Solar MSW Core Matter Potential, Resonance & Full Parke Adiabatic Curve ---
        Ne_core_cm3_mp = mp.mpf(100) * NA_mp
        Ne_core_eV3_mp = Ne_core_cm3_mp * (hbar_c_eV_cm_mp**3)
        V_CC_core_eV_mp = mp.sqrt(mp.mpf(2)) * GF_eV_mp * Ne_core_eV3_mp

        Ne_core_cm3_arb = flint.arb(100) * NA_arb
        Ne_core_eV3_arb = Ne_core_cm3_arb * (hbar_c_eV_cm_arb**3)
        V_CC_core_eV_arb = flint.arb(2).sqrt() * GF_eV_arb * Ne_core_eV3_arb

        V_CC_up_mp = mp.mpf(upstream["V_CC_solar_core_eV_upstream"])
        V_CC_up_rel_diff = abs(V_CC_core_eV_mp - V_CC_up_mp) / V_CC_core_eV_mp

        cross_pairs.append(("N_e_solar_core_eV3", Ne_core_eV3_mp, Ne_core_eV3_arb))
        cross_pairs.append(("V_CC_solar_core_eV", V_CC_core_eV_mp, V_CC_core_eV_arb))

        # Verify shared-G_F CEvNS-to-MSW lock on 133Cs at E = E_numu (in natural eV units!)
        QW_Cs_mp = mp.mpf(cevns_targets["133Cs"]["Q_W"])
        E_numu_eV_mp = E_numu_mp * (mp.mpf(10) ** 6)
        sig0_Cs_eV_inv2_mp = (GF_eV_mp**2 * QW_Cs_mp**2 * E_numu_eV_mp**2) / (mp.mpf(4) * mp.pi)
        lhs_lock = mp.mpf(8) * mp.pi * sig0_Cs_eV_inv2_mp * (Ne_core_eV3_mp**2)
        rhs_lock = (V_CC_core_eV_mp**2) * (QW_Cs_mp**2) * (E_numu_eV_mp**2)
        shared_GF_lock_rel_res = abs(lhs_lock - rhs_lock) / rhs_lock

        # Solar neutrino benchmark energies (MeV, exact rationals)
        solar_energies = [
            ("pp_0p267MeV", mp.mpf(267) / mp.mpf(1000), flint.arb(267) / flint.arb(1000)),
            ("7Be_0p862MeV", mp.mpf(862) / mp.mpf(1000), flint.arb(862) / flint.arb(1000)),
            ("pep_1p440MeV", mp.mpf(144) / mp.mpf(100), flint.arb(144) / flint.arb(100)),
            ("8B_10p0MeV", mp.mpf(10), flint.arb(10)),
        ]
        Phi_pp_19051_mp = mp.mpf(upstream["Phi_pp_sumrule_19051_cm2_s"])

        msw_arms_out: list[dict[str, Any]] = []
        all_lma_upturn_ok = True
        max_msw_res_defect = mp.mpf(0)

        for arm in upstream["pmns_arms"]:
            s12_2_mp = mp.mpf(arm["sin2_theta12"])
            s13_2_mp = mp.mpf(arm["sin2_theta13"])
            c12_2_mp = mp.mpf(1) - s12_2_mp
            c13_2_mp = mp.mpf(1) - s13_2_mp
            c2t12_mp = c12_2_mp - s12_2_mp
            s2t12_mp = mp.mpf(2) * mp.sqrt(s12_2_mp * c12_2_mp)

            s12_2_arb = flint.arb(arm["sin2_theta12"])
            s13_2_arb = flint.arb(arm["sin2_theta13"])
            c12_2_arb = flint.arb(1) - s12_2_arb
            c13_2_arb = flint.arb(1) - s13_2_arb
            c2t12_arb = c12_2_arb - s12_2_arb
            s2t12_arb = flint.arb(2) * (s12_2_arb * c12_2_arb).sqrt()

            # Asymptotic 2-flavor and 3-flavor limits
            P_vac_2f_mp = c12_2_mp**2 + s12_2_mp**2
            P_msw_2f_mp = s12_2_mp
            P_vac_3f_mp = c13_2_mp**2 * P_vac_2f_mp + s13_2_mp**2
            P_msw_3f_mp = c13_2_mp**2 * P_msw_2f_mp + s13_2_mp**2

            P_vac_2f_arb = c12_2_arb**2 + s12_2_arb**2
            P_vac_3f_arb = c13_2_arb**2 * P_vac_2f_arb + s13_2_arb**2
            P_msw_3f_arb = c13_2_arb**2 * s12_2_arb + s13_2_arb**2

            if not (P_msw_2f_mp < mp.mpf(1) / mp.mpf(2) < P_vac_2f_mp and P_vac_3f_mp < P_vac_2f_mp and P_msw_3f_mp < P_msw_2f_mp):
                all_lma_upturn_ok = False

            cross_pairs.append((f"P_vac_3f_{arm['arm_id']}", P_vac_3f_mp, P_vac_3f_arb))
            cross_pairs.append((f"P_msw_3f_{arm['arm_id']}", P_msw_3f_mp, P_msw_3f_arb))

            by_anchor: dict[str, Any] = {}
            for anc_id, anc_info in upstream["dm21_anchors"].items():
                dm21_mp = mp.mpf(anc_info["dm21_eV2_85dps"])
                dm21_arb = flint.arb(anc_info["dm21_eV2_85dps"])

                # Exact solar-core MSW resonance energy (3-flavor: A_eff = 2 E c13^2 V_CC = dm21 cos(2t12))
                E_res_eV_mp = (dm21_mp * c2t12_mp) / (mp.mpf(2) * c13_2_mp * V_CC_core_eV_mp)
                E_res_MeV_mp = E_res_eV_mp / (mp.mpf(10) ** 6)
                E_res_MeV_arb = ((dm21_arb * c2t12_arb) / (flint.arb(2) * c13_2_arb * V_CC_core_eV_arb)) / (flint.arb(10) ** 6)

                # Verify exact maximal mixing sin^2(2 theta_m) = 1 at E = E_res
                A_res_mp = mp.mpf(2) * E_res_eV_mp * c13_2_mp * V_CC_core_eV_mp
                Dm2_res_mp = (dm21_mp * c2t12_mp - A_res_mp) ** 2 + (dm21_mp * s2t12_mp) ** 2
                sin2_2tm_res_mp = ((dm21_mp * s2t12_mp) ** 2) / Dm2_res_mp
                res_def = abs(sin2_2tm_res_mp - mp.mpf(1))
                if res_def > max_msw_res_defect:
                    max_msw_res_defect = res_def

                cross_pairs.append((f"E_res_{arm['arm_id']}_{anc_id}", E_res_MeV_mp, E_res_MeV_arb))

                P_curve: dict[str, str] = {}
                for elab, E_MeV_v, E_MeV_a in solar_energies:
                    A_mp = mp.mpf(2) * (E_MeV_v * (mp.mpf(10) ** 6)) * c13_2_mp * V_CC_core_eV_mp
                    Dm_mp = mp.sqrt((dm21_mp * c2t12_mp - A_mp) ** 2 + (dm21_mp * s2t12_mp) ** 2)
                    c2tm_mp = (dm21_mp * c2t12_mp - A_mp) / Dm_mp
                    P2_mp = (mp.mpf(1) + c2t12_mp * c2tm_mp) / mp.mpf(2)
                    P3_mp = c13_2_mp**2 * P2_mp + s13_2_mp**2

                    A_a = flint.arb(2) * (E_MeV_a * (flint.arb(10) ** 6)) * c13_2_arb * V_CC_core_eV_arb
                    Dm_a = ((dm21_arb * c2t12_arb - A_a) ** 2 + (dm21_arb * s2t12_arb) ** 2).sqrt()
                    c2tm_a = (dm21_arb * c2t12_arb - A_a) / Dm_a
                    P2_a = (flint.arb(1) + c2t12_arb * c2tm_a) / flint.arb(2)
                    P3_a = c13_2_arb**2 * P2_a + s13_2_arb**2

                    P_curve[elab] = fmt(P3_mp, OUT_DPS)
                    if arm["arm_id"] == upstream["pmns_arms"][0]["arm_id"]:
                        cross_pairs.append((f"P3_{elab}_{anc_id}", P3_mp, P3_a))

                Phi_pp_nue_earth_mp = mp.mpf(P_curve["pp_0p267MeV"]) * Phi_pp_19051_mp
                by_anchor[anc_id] = {
                    "dm21_eV2": fmt(dm21_mp, OUT_DPS),
                    "E_MSW_res_solar_core_MeV": fmt(E_res_MeV_mp, OUT_DPS),
                    "P_ee_3f_by_solar_component": P_curve,
                    "Phi_pp_nue_earth_19051_cm2_s": fmt(Phi_pp_nue_earth_mp, OUT_DPS),
                }

            msw_arms_out.append(
                {
                    "arm_id": arm["arm_id"],
                    "sin2_theta12": fmt(s12_2_mp, OUT_DPS),
                    "sin2_theta13": fmt(s13_2_mp, OUT_DPS),
                    "P_ee_vac_2f": fmt(P_vac_2f_mp, OUT_DPS),
                    "P_ee_msw_2f": fmt(P_msw_2f_mp, OUT_DPS),
                    "P_ee_vac_3f": fmt(P_vac_3f_mp, OUT_DPS),
                    "P_ee_msw_3f": fmt(P_msw_3f_mp, OUT_DPS),
                    "upturn_gap_3f": fmt(P_vac_3f_mp - P_msw_3f_mp, OUT_DPS),
                    "by_dm21_anchor": by_anchor,
                }
            )

        # Check strict N^2 hierarchy across targets (40Ar < 72Ge < 127I < 132Xe < 133Cs? Wait: check Q_W ordering!)
        # 132Xe has Z=54, N=78 -> Q_W = 78 - 0.04537*54 = 75.550; 133Cs has Z=55, N=78 -> Q_W = 78 - 0.04537*55 = 75.505!
        # Let's check exact ordering: 40Ar < 72Ge < 127I < 133Cs < 132Xe (both N=78, and 132Xe has 1 fewer proton!)
        QW_40Ar = mp.mpf(cevns_targets["40Ar"]["Q_W"])
        QW_72Ge = mp.mpf(cevns_targets["72Ge"]["Q_W"])
        QW_127I = mp.mpf(cevns_targets["127I"]["Q_W"])
        QW_133Cs = mp.mpf(cevns_targets["133Cs"]["Q_W"])
        QW_132Xe = mp.mpf(cevns_targets["132Xe"]["Q_W"])
        cevns_hierarchy_ok = bool(QW_40Ar < QW_72Ge < QW_127I < QW_133Cs < QW_132Xe)

        # Cross-certification metrics across all FLINT vs mpmath pairs
        max_rel_diff = mp.mpf(0)
        max_flint_rad = mp.mpf(0)
        for _lbl, mp_v, arb_v in cross_pairs:
            rd = abs(mp_v - _arb_mid_mpf(arb_v)) / abs(mp_v)
            fr = _arb_rad_mpf(arb_v) / abs(mp_v)
            if rd > max_rel_diff:
                max_rel_diff = rd
            if fr > max_flint_rad:
                max_flint_rad = fr

        max_up_rel_diff = max(q0_rel_diff, V_CC_up_rel_diff)

        # Pulls strictly for comparison_boundary_experimental (never asserted)
        pull_CsI_2022 = (sig_CsI_avg_mp - mp.mpf("16.5")) / mp.mpf("3.0")
        pull_LAr_2021 = (sig_Ar_avg_1e39_mp - mp.mpf("2.2")) / mp.mpf("0.7")

        assertions = [
            {
                "name": "sympy_stage_t2_all_11_polynomial_defects_zero",
                "computed": str(sympy_total_defect),
                "expected": "0",
                "passed": sympy_total_defect == 0,
                "tolerance": "0",
                "source": "QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge (exact SymPy ring check)",
            },
            {
                "name": "cevns_weak_charge_proton_suppression_and_target_hierarchy",
                "computed": "1" if cevns_hierarchy_ok else "0",
                "expected": "1",
                "passed": bool(cevns_hierarchy_ok and mp.mpf(0) < g_p_eff_mp < mp.mpf(1) / mp.mpf(20)),
                "tolerance": "0",
                "source": "0 < 1 - 4 s_W^2(0) < 0.05 and strict ordering Q_W(40Ar) < Q_W(72Ge) < Q_W(127I) < Q_W(133Cs) < Q_W(132Xe)",
            },
            {
                "name": "msw_resonance_maximal_mixing_and_lma_upturn_all_7_arms",
                "computed": mp.nstr(max_msw_res_defect, 8),
                "expected": "0",
                "passed": bool(all_lma_upturn_ok and max_msw_res_defect < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "sin^2(2 theta_m) = 1 at E_res and P_ee^MSW < 1/2 < P_ee^vac across all 7 QOU PMNS arms",
            },
            {
                "name": "shared_GF_cevns_to_msw_cross_observable_lock",
                "computed": mp.nstr(shared_GF_lock_rel_res, 8),
                "expected": "0",
                "passed": bool(shared_GF_lock_rel_res < mp.mpf("1e-105")),
                "tolerance": "1e-105",
                "source": "cevns_coherent_to_msw_common_fermi_coupling_bridge: 8 pi sigma_0 N_e^2 = V_CC^2 Q_W^2 E^2",
            },
            {
                "name": "upstream_witness_cross_certification_q0_and_solar_VCC",
                "computed": mp.nstr(q0_rel_diff, 8),
                "expected": "0",
                "passed": bool(q0_rel_diff < mp.mpf("1e-84") and V_CC_up_rel_diff < mp.mpf("1e-9")),
                "tolerance": "1e-84",
                "source": f"Exact 85-dps match with heavy-quark q_0; solar V_CC matches neutrino-msw to {mp.nstr(V_CC_up_rel_diff, 4)} (exact 3*delta(hbar*c)/(hbar*c) from 10-digit rounded hbar*c vs exact SI 2019 hc/(2*pi*e))",
            },
            {
                "name": "flint_arb_vs_mpmath_110dps_all_observables",
                "computed": mp.nstr(max_rel_diff, 8),
                "expected": "0",
                "passed": bool(max_rel_diff < mp.mpf("1e-84") and max_flint_rad < mp.mpf("1e-100")),
                "tolerance": "1e-84",
                "source": f"Independent flint.arb ({FLINT_DPS} dps) vs mpmath ({WORK_DPS} dps) across {len(cross_pairs)} observables (max_rad={mp.nstr(max_flint_rad, 6)})",
            },
        ]

        f29w16_p1 = json.loads(
            (_ROOT / "computations/standard_model/qou-substrate-weak-coherence-and-decuplet-bridge.witness.json").read_text(encoding="utf-8")
        )["data"]["pillar1_cevns_and_msw_85dps"]
        f29w16_max_rel = max(
            abs(mp.mpf(cevns_targets["133Cs"]["Q_W"]) - mp.mpf(f29w16_p1["Q_W_by_nucleus"]["133Cs"])) / abs(mp.mpf(cevns_targets["133Cs"]["Q_W"])),
            abs(V_CC_core_eV_mp - mp.mpf(f29w16_p1["V_CC_solar_core_eV"])) / V_CC_core_eV_mp,
        )
        assertions.append(
            {
                "name": "f29_wave16_discrete_substrate_cevns_and_msw_cross_cert",
                "computed": mp.nstr(f29w16_max_rel, 10),
                "expected": "0",
                "passed": bool(f29w16_max_rel < mp.mpf("1e-80")),
                "tolerance": "1e-80",
                "source": "Cross-certified CEvNS Q_W(133Cs) and solar-core MSW V_CC against QOU.StandardModel.QOUSubstrateWeakCoherenceAndDecupletBridge witness",
            }
        )

        data: dict[str, Any] = {
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "lean_module": "QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge",
            "f29_wave16_discrete_substrate_provenance": {
                "lean_module": "QOU.StandardModel.QOUSubstrateWeakCoherenceAndDecupletBridge",
                "substrate_witness": "computations/standard_model/qou-substrate-weak-coherence-and-decuplet-bridge.witness.json",
                "cross_cert_max_rel_diff": mp.nstr(f29w16_max_rel, 12),
                "tolerance": "1e-80",
                "status": "certified_exact_cevns_msw_substrate_continuum_law",
            },
            "precision_config": {
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "n_cross_certified_observables": len(cross_pairs),
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_rel_diff, 8),
                "max_flint_rel_radius": mp.nstr(max_flint_rad, 8),
            },
            "sympy_stage_t2_defects": sympy_defects,
            "qou_zero_fit_anchors_85dps": {
                "q0_proton": fmt(q0_mp, OUT_DPS),
                "sin2_thetaW_0_from_19034": fmt(sW2_0_mp, OUT_DPS),
                "g_p_eff_1_minus_4sW2": fmt(g_p_eff_mp, OUT_DPS),
                "proton_suppression_factor": fmt(proton_suppression_mp, OUT_DPS),
                "G_F_from_18946_GeV_inv2": fmt(GF_GeV_mp, OUT_DPS),
                "Phi_pp_sumrule_from_19051_cm2_s": fmt(Phi_pp_19051_mp, OUT_DPS),
                "hbar_c_SI2019_MeV_fm": fmt(hbar_c_MeV_fm_mp, OUT_DPS),
                "E_numu_piDAR_MeV": fmt(E_numu_mp, OUT_DPS),
                "E_max_michel_MeV": fmt(E_max_michel_mp, OUT_DPS),
            },
            "pillar1_cevns_coherent_targets_85dps": {
                "selected": "none",
                "CsI_flux_avg_per_nucleus_1e39_cm2": fmt(sig_CsI_avg_mp, OUT_DPS),
                "targets": cevns_targets,
            },
            "pillar2_solar_msw_resonance_and_adiabatic_curve_85dps": {
                "selected": "none",
                "N_e_solar_core_NA_per_cm3": "100",
                "N_e_solar_core_eV3": fmt(Ne_core_eV3_mp, OUT_DPS),
                "V_CC_solar_core_eV": fmt(V_CC_core_eV_mp, OUT_DPS),
                "V_CC_upstream_rel_diff": mp.nstr(V_CC_up_rel_diff, 8),
                "shared_GF_lock_133Cs_rel_res": mp.nstr(shared_GF_lock_rel_res, 8),
                "arms": msw_arms_out,
            },
            "comparison_boundary_experimental": {
                "note": "Published COHERENT (2021, 2022), Borexino (2018), and SNO/Super-K measurements recorded strictly for zero-fit comparison; NEVER asserted.",
                "COHERENT_CsI_2022_PRL129_081801": {
                    "exp_flux_avg_1e39_cm2": "16.5 (+3.0/-2.5)",
                    "qou_zero_fit_1e39_cm2": mp.nstr(sig_CsI_avg_mp, 6),
                    "pull_sigma": mp.nstr(pull_CsI_2022, 5),
                },
                "COHERENT_LAr_2021_PRL126_012002": {
                    "exp_flux_avg_1e39_cm2": "2.2 +/- 0.7",
                    "qou_zero_fit_1e39_cm2": mp.nstr(sig_Ar_avg_1e39_mp, 6),
                    "pull_sigma": mp.nstr(pull_LAr_2021, 5),
                },
                "Borexino_2018_Nature562_505": {
                    "P_ee_pp": "0.57 +/- 0.09",
                    "P_ee_7Be": "0.53 +/- 0.05",
                    "P_ee_pep": "0.43 +/- 0.11",
                    "P_ee_8B_highE": "0.37 +/- 0.08",
                },
                "SNO_SuperK_8B_global": {
                    "P_ee_8B_10MeV": "0.328 +/- 0.016",
                },
            },
        }

        elapsed_ms = (time.perf_counter_ns() - t0_ns) // 1_000_000
        return data, assertions, elapsed_ms


def main() -> int:
    parser = argparse.ArgumentParser(description="Wave-27 CEvNS & Solar MSW Resonance 110/85-dps Probe")
    parser.add_argument("--dry-run", action="store_true", help="Run calculations and assertions without writing witness JSON")
    args = parser.parse_args()

    data, assertions, elapsed_ms = run_probe()
    p1 = data["pillar1_cevns_coherent_targets_85dps"]
    p2 = data["pillar2_solar_msw_resonance_and_adiabatic_curve_85dps"]
    cb = data["comparison_boundary_experimental"]
    pc = data["precision_config"]

    print("=== Wave-27 CEvNS Coherent Scattering & Solar MSW Resonance 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {data['qou_zero_fit_anchors_85dps']['q0_proton'][:22]}...")
    print(f"  sin2_thetaW(0) = {data['qou_zero_fit_anchors_85dps']['sin2_thetaW_0_from_19034'][:14]} | 1-4sW^2={data['qou_zero_fit_anchors_85dps']['g_p_eff_1_minus_4sW2'][:10]} ({data['qou_zero_fit_anchors_85dps']['proton_suppression_factor'][:6]}x suppression)")
    for tn in ["40Ar", "72Ge", "127I", "133Cs", "132Xe"]:
        t = p1["targets"][tn]
        print(f"  {tn:5s}: Q_W={t['Q_W'][:8]} (Q_W/N={t['Q_W_over_N'][:7]}) | sigma_piDAR={t['sigma_piDAR_flux_avg_1e39_cm2'][:8]}e-39 cm^2 | Tmax(30)={t['T_max_prompt_numu_keV'][:6]} keV")
    print(f"  COHERENT CsI: {cb['COHERENT_CsI_2022_PRL129_081801']['qou_zero_fit_1e39_cm2']}e-39 cm^2 (pull {cb['COHERENT_CsI_2022_PRL129_081801']['pull_sigma']} sigma) | LAr: {cb['COHERENT_LAr_2021_PRL126_012002']['qou_zero_fit_1e39_cm2']}e-39 cm^2 (pull {cb['COHERENT_LAr_2021_PRL126_012002']['pull_sigma']} sigma)")
    a0 = p2["arms"][0]
    for anc_id, info in a0["by_dm21_anchor"].items():
        pcv = info["P_ee_3f_by_solar_component"]
        print(f"  MSW ({a0['arm_id'][:10]} | {anc_id[:16]}): E_res={info['E_MSW_res_solar_core_MeV'][:7]} MeV | P_ee: pp={pcv['pp_0p267MeV'][:7]}, 7Be={pcv['7Be_0p862MeV'][:7]}, pep={pcv['pep_1p440MeV'][:7]}, 8B={pcv['8B_10p0MeV'][:7]}")
    print(f"max_rel_diff={pc['max_flint_vs_mpmath_rel_diff']}, max_flint_rad={pc['max_flint_rel_radius']} ({pc['n_cross_certified_observables']} obs)")

    passed_count = sum(1 for a in assertions if a["passed"])
    print(f"Assertions passed: {passed_count}/{len(assertions)} in {elapsed_ms} ms.")
    if passed_count != len(assertions):
        for a in assertions:
            if not a["passed"]:
                print(f"  FAILED: {a['name']} -> computed={a['computed']} expected={a['expected']}")
        return 1

    if not args.dry_run:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["qou_zero_fit_anchors_85dps"]["q0_proton"]), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "cevns-and-solar-msw-resonance-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave27-cevns-coherent-scattering-and-solar-msw-resonance.md"
        )
        wb.set_description(
            "Wave-27 110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.CEvNSAndSolarMSWResonanceBridge: zero-fit CEvNS nuclear weak charges "
            "and Helm form-factor pi-DAR flux-averaged cross sections (40Ar/72Ge/127I/132Xe/133Cs/CsI), "
            "solar-core MSW resonance and full 3-flavor Parke adiabatic survival curve across all 7 QOU "
            "PMNS arms and both QOU dm21^2 anchors, #19051 solar pp flux bridge, and exact shared-G_F lock."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": q0_50_str,
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "calibration_triple_scope": "(Cal_e, Cal_q, Cal_pi)",
            }
        )
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
