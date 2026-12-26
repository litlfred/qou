#!/usr/bin/env python3
# polynomial_q_not_applicable: 110/85-dps mpmath + python-flint (arb, 115 dps) + SymPy exact probe certifying QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge (exact parallel-plate EM Casimir pressure -pi^2 hbar c / (240 d^4) and energy density -pi^2 hbar c / (720 d^3) from Riemann zeta(-3)=1/120 / Bernoulli B_4=-1/30, exact 2-polarization EM doubling over scalar, Boyer repulsive 7/8 mixed-BC ratio, Proximity Force Approximation sphere-plate force, exact finite-temperature Lifshitz / Brown-Maclay Matsubara sum at T=300 K with zeta(3) classical limit, and exact Casimir-Polder 1/R^7 retarded potential with hydrogen dipole polarizability alpha_H = 9/2 a_0^3).
"""110/85-dps proton-pinned & python-flint ball-certified probe for
QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge
(Wave-23: Precision Casimir Force, Exact Riemann zeta(-3)=1/120 / B_4=-1/30 Regularization,
Finite-T Lifshitz Crossover, and Casimir-Polder 1/R^7 Retarded van der Waals Bridge).

Strict precision and anti-fit invariants:
  - Working precision: WORK_DPS = 110 via `with mp.workdps(WORK_DPS):` ONLY (zero import-time dps mutation).
  - Serialized output precision: OUT_DPS = 85.
  - Independent ball-arithmetic cross-certification via python-flint (`flint.arb` at FLINT_DPS = 115).
  - Exact symbolic polynomial verification via SymPy.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (`q0Anchor = "proton"`).
  - Zero raw float64 values, zero `import math`, zero inline float literals, zero fitted parameters
    (`fitted_parameters = 0`, `selected = "none"`).
  - Experimental Casimir benchmarks (Lamoreaux 1997, Mohideen-Roy 1998, Bressi et al. 2002)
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


def _polylog_arb(s_ord: int, z: flint.arb, n_terms: int) -> flint.arb:
    """Certified real polylogarithm Li_s(z) for 0 < z < 1 via flint.arb with explicit tail bound."""
    total = flint.arb(0)
    zp = z
    for k in range(1, n_terms + 1):
        total = total + zp / (flint.arb(k) ** s_ord)
        zp = zp * z
    tail = (z ** (n_terms + 1)) / ((flint.arb(n_terms + 1) ** s_ord) * (flint.arb(1) - z))
    return total + flint.arb(0, tail)


def _matsubara_ratio_mp(xi: mp.mpf, n_max: int = 420) -> mp.mpf:
    """Exact ideal-metal finite-T Casimir pressure ratio P(d, T) / P_0(d) via Matsubara sum."""
    pi = mp.pi
    total = mp.zeta(3)
    for n in range(1, n_max + 1):
        a = mp.mpf(2 * n) * xi
        if a > mp.mpf(280):
            break
        z = mp.exp(-a)
        total = total + (a**2) * (-mp.log(mp.mpf(1) - z)) + mp.mpf(2) * a * mp.polylog(2, z) + mp.mpf(2) * mp.polylog(3, z)
    return (mp.mpf(30) / (pi**4)) * xi * total


def _matsubara_ratio_arb(xi: flint.arb, n_max: int = 420) -> flint.arb:
    """Certified ideal-metal finite-T Casimir pressure ratio via flint.arb (115 dps) with tail bound."""
    pi = flint.arb.pi()
    total = flint.arb(3).zeta()
    n_used = 0
    for n in range(1, n_max + 1):
        a = flint.arb(2 * n) * xi
        if a > flint.arb(280):
            break
        n_used = n
        z = (-a).exp()
        # Choose enough polylog terms so z^(k+1) < 10^-118
        # For smallest a >= 0.82, z <= 0.44, 0.44^340 < 10^-120
        k_terms = 360 if a < flint.arb(2) else (160 if a < flint.arb(6) else 60)
        li1 = -(flint.arb(1) - z).log()
        li2 = _polylog_arb(2, z, k_terms)
        li3 = _polylog_arb(3, z, k_terms)
        total = total + (a**2) * li1 + flint.arb(2) * a * li2 + flint.arb(2) * li3
    # Rigorous tail bound for omitted n > n_used: each term <= (a^2 + 2a + 2)/(1 - e^-a) * e^-a
    a_next = flint.arb(2 * (n_used + 1)) * xi
    z_next = (-a_next).exp()
    geom = z_next / (flint.arb(1) - (-flint.arb(2) * xi).exp())
    tail = (a_next**2 + flint.arb(4) * a_next + flint.arb(6)) * geom / (flint.arb(1) - z_next)
    return (flint.arb(30) / (pi**4)) * xi * (total + flint.arb(0, tail))


def _verify_sympy() -> dict[str, Any]:
    pi_s, hc, d, R_s, A_s, kBT, a0 = sp.symbols("pi hc d R A kBT a0", positive=True)

    # 1. Exact Bernoulli B_4 = -1/30, zeta(-3) = 1/120, Hurwitz zeta(-3, 1/2) = -7/960
    B4 = sp.bernoulli(4)
    zm3 = sp.zeta(-3)
    zh_half = sp.zeta(-3, sp.Rational(1, 2))
    zeta_ok = (
        B4 == sp.Rational(-1, 30)
        and zm3 == sp.Rational(1, 120)
        and zh_half == sp.Rational(-7, 960)
        and (zm3 == -B4 / 4)
        and (zh_half == -(1 - sp.Rational(1, 8)) * zm3)
    )

    # 2. Casimir EM/scalar/Boyer/PFA exact relations
    E_EM = -(pi_s**2 * hc) / (720 * d**3)
    P_EM = -sp.diff(E_EM, d)
    P_sc = -(pi_s**2 * hc) / (480 * d**4)
    P_Boyer = (7 * pi_s**2 * hc) / (1920 * d**4)
    F_PFA = 2 * pi_s * R_s * E_EM
    casimir_ok = (
        sp.simplify(P_EM + (pi_s**2 * hc) / (240 * d**4)) == 0
        and sp.simplify(d * P_EM - 3 * E_EM) == 0
        and sp.simplify(P_EM - 2 * P_sc) == 0
        and sp.simplify(8 * P_Boyer + 7 * P_EM) == 0
        and sp.simplify(3 * F_PFA - 2 * pi_s * R_s * d * P_EM) == 0
        and sp.simplify(16 * P_EM.subs(d, 2 * d) - P_EM) == 0
    )

    # 3. Brown-Maclay low-T Stefan-Boltzmann identity
    xi = 2 * pi_s * d * kBT / hc
    P_SB = (pi_s**2 * kBT**4) / (45 * hc**3)
    P_lowT = P_EM - P_SB
    thermal_ok = sp.simplify(3 * pi_s**4 * P_lowT - (3 * pi_s**4 + xi**4) * P_EM) == 0

    # 4. Casimir-Polder & Hydrogen polarizability alpha_H = 9/2 a_0^3
    alpha_H = sp.Rational(9, 2) * a0**3
    V_HH = -(23 * hc * alpha_H**2) / (4 * pi_s * R_s**7)
    polder_ok = sp.simplify(16 * pi_s * R_s**7 * V_HH + 1863 * hc * a0**6) == 0

    return {
        "bernoulli_B4_and_zeta_neg3_exact": zeta_ok,
        "casimir_em_boyer_and_pfa_exact": casimir_ok,
        "brown_maclay_low_T_identity_exact": thermal_ok,
        "casimir_polder_hydrogen_1863_over_16pi_exact": polder_ok,
        "all_symbolic_identities_zero_residual": bool(
            zeta_ok and casimir_ok and thermal_ok and polder_ok
        ),
    }


def _load_upstream_qou_witnesses() -> dict[str, Any]:
    met_path = _ROOT / "computations/standard_model/quantum-metrology-and-alpha-recoil-bridge.witness.json"
    hq_path = _ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json"
    return {
        "met": json.loads(met_path.read_text(encoding="utf-8"))["data"],
        "hq": json.loads(hq_path.read_text(encoding="utf-8"))["data"],
        "upstream_files": {
            "quantum_metrology": str(met_path.relative_to(_ROOT)),
            "hq": str(hq_path.relative_to(_ROOT)),
        },
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    sympy_res = _verify_sympy()
    up = _load_upstream_qou_witnesses()

    with mp.workdps(WORK_DPS):
        pi = mp.pi
        zeta3 = mp.zeta(3)
        q0 = q_at(WORK_DPS)

        met_in = up["met"]["qou_inputs_85dps"]
        met_lad = up["met"]["formC_em_vacuum_and_metrology_ladder_85dps"]
        hq_sc = up["hq"]["qou_derived_scales_and_couplings"]

        q0_upstream = mp.mpf(hq_sc["q0_proton_85dps"])
        q0_agree_diff = abs(q0 - q0_upstream)

        # Exact SI 2019 defining constants & QOU #18978 Form C metrology inputs
        c_SI = mp.mpf("299792458")
        h_SI = mp.mpf("6.62607015e-34")
        hbar_SI = h_SI / (mp.mpf(2) * pi)
        hbarc_SI = hbar_SI * c_SI  # J * m
        kB_SI = mp.mpf("1.380649e-23")
        e_SI = mp.mpf("1.602176634e-19")
        alpha_inv = mp.mpf(met_in["alpha_inv_formC"])
        alpha = mp.mpf(1) / alpha_inv
        a0_m = mp.mpf(met_lad["a_0_m"])
        E_h_J = mp.mpf(met_lad["E_h_J"])

        # Independent python-flint (arb, 115 dps) setup
        flint.ctx.dps = FLINT_DPS
        a_pi = flint.arb.pi()
        a_zeta3 = flint.arb(3).zeta()
        a_c = _mpf_to_arb(c_SI)
        a_hbarc = (_mpf_to_arb(h_SI) / (flint.arb(2) * a_pi)) * a_c
        a_kB = _mpf_to_arb(kB_SI)
        a_a0 = _mpf_to_arb(a0_m)

        max_rel_diff = mp.mpf(0)
        max_rel_rad = mp.mpf(0)
        all_flint_balls_ok = True

        # =====================================================================
        # PILLAR 1: Zero-Temperature Casimir Pressure, Energy, Boyer & PFA
        # =====================================================================
        T_room = mp.mpf("300")
        kBT_room = kB_SI * T_room
        lambda_T_m = hbarc_SI / (mp.mpf(2) * pi * kBT_room)
        a_kBT = a_kB * flint.arb("300")

        separations: list[dict[str, Any]] = []
        p_t0_list: list[mp.mpf] = []
        p_t300_list: list[mp.mpf] = []
        lowT_asym_diff_0p5 = mp.mpf(0)

        for d_um_str in ("0.5", "1.0", "2.0", "3.0", "5.0", "10.0"):
            d_m = mp.mpf(d_um_str) * mp.mpf("1e-6")
            E_EM = -(pi**2 * hbarc_SI) / (mp.mpf(720) * (d_m**3))
            P_EM = -(pi**2 * hbarc_SI) / (mp.mpf(240) * (d_m**4))
            P_sc = -(pi**2 * hbarc_SI) / (mp.mpf(480) * (d_m**4))
            P_Boyer = (mp.mpf(7) * (pi**2) * hbarc_SI) / (mp.mpf(1920) * (d_m**4))
            P_cl = -(zeta3 * kBT_room) / (mp.mpf(4) * pi * (d_m**3))
            xi = d_m / lambda_T_m
            ratio_T300_mp = _matsubara_ratio_mp(xi)
            P_T300 = P_EM * ratio_T300_mp

            if d_um_str == "0.5":
                lowT_asym_diff_0p5 = abs(ratio_T300_mp - (mp.mpf(1) + (mp.mpf(1) / mp.mpf(3)) * ((xi / pi) ** 4)))

            p_t0_list.append(P_EM)
            p_t300_list.append(P_T300)

            # Flint arb 115-dps cross-certification
            a_d = flint.arb(d_um_str) * flint.arb("1e-6")
            a_E = -(a_pi**2 * a_hbarc) / (flint.arb(720) * (a_d**3))
            a_P = -(a_pi**2 * a_hbarc) / (flint.arb(240) * (a_d**4))
            a_B = (flint.arb(7) * (a_pi**2) * a_hbarc) / (flint.arb(1920) * (a_d**4))
            a_xi = (flint.arb(2) * a_pi * a_d * a_kBT) / a_hbarc
            a_rat = _matsubara_ratio_arb(a_xi)

            if not (a_d * a_P - flint.arb(3) * a_E).contains(0):
                all_flint_balls_ok = False
            if not (flint.arb(8) * a_B + flint.arb(7) * a_P).contains(0):
                all_flint_balls_ok = False

            rdiff_P = abs(P_EM - _arb_mid_mpf(a_P)) / abs(P_EM)
            rdiff_rat = abs(ratio_T300_mp - _arb_mid_mpf(a_rat)) / ratio_T300_mp
            rrad_rat = _arb_rad_mpf(a_rat) / ratio_T300_mp
            max_rel_diff = max(max_rel_diff, rdiff_P, rdiff_rat)
            max_rel_rad = max(max_rel_rad, _arb_rad_mpf(a_P) / abs(P_EM), rrad_rat)

            separations.append(
                {
                    "d_um": d_um_str,
                    "xi_300K_85dps": fmt(xi, OUT_DPS),
                    "E_Cas_EM_J_per_m2_85dps": fmt(E_EM, OUT_DPS),
                    "P_Cas_EM_T0_mPa_85dps": fmt(P_EM * mp.mpf(1000), OUT_DPS),
                    "P_Cas_scalar_T0_mPa_85dps": fmt(P_sc * mp.mpf(1000), OUT_DPS),
                    "P_Boyer_repulsive_T0_mPa_85dps": fmt(P_Boyer * mp.mpf(1000), OUT_DPS),
                    "thermal_enhancement_ratio_300K_85dps": fmt(ratio_T300_mp, OUT_DPS),
                    "P_Cas_EM_300K_mPa_85dps": fmt(P_T300 * mp.mpf(1000), OUT_DPS),
                    "P_classical_zeta3_300K_mPa_85dps": fmt(P_cl * mp.mpf(1000), OUT_DPS),
                    "ratio_P300K_over_Pcl_85dps": fmt(P_T300 / P_cl, OUT_DPS),
                    "mp_vs_flint_rel_diff": mp.nstr(rdiff_rat, 6),
                }
            )

        # PFA sphere-plate benchmarks:
        # 1. Lamoreaux (1997): R = 11.3 cm = 0.113 m, d = 1.0 um
        R_lam = mp.mpf("0.113")
        d_lam = mp.mpf("1e-6")
        F_PFA_lam_N = -(pi**3 * hbarc_SI * R_lam) / (mp.mpf(360) * (d_lam**3))
        # 2. Mohideen & Roy (1998): R = 98 um = 98e-6 m, d = 0.1 um
        R_mr = mp.mpf("98e-6")
        d_mr = mp.mpf("0.1e-6")
        F_PFA_mr_N = -(pi**3 * hbarc_SI * R_mr) / (mp.mpf(360) * (d_mr**3))

        # Verify exact PFA identity 3 * F_PFA = 2 * pi * R * d * P_Cas in flint.arb
        a_Rlam = flint.arb("0.113")
        a_dlam = flint.arb("1e-6")
        a_Flam = -(a_pi**3 * a_hbarc * a_Rlam) / (flint.arb(360) * (a_dlam**3))
        a_Plam = -(a_pi**2 * a_hbarc) / (flint.arb(240) * (a_dlam**4))
        if not (flint.arb(3) * a_Flam - flint.arb(2) * a_pi * a_Rlam * a_dlam * a_Plam).contains(0):
            all_flint_balls_ok = False

        # =====================================================================
        # PILLAR 2: Casimir-Polder 1/R^7 Retarded Potential & Hydrogen alpha_H = 9/2 a_0^3
        # =====================================================================
        alpha_H_m3 = (mp.mpf(9) / mp.mpf(2)) * (a0_m**3)
        C6_HH_au = mp.mpf("6.49902670540584")  # Exact H(1s)-H(1s) London C_6 in E_h * a_0^6 (Yan et al. 1996)
        C6_HH_J_m6 = C6_HH_au * E_h_J * (a0_m**6)
        # Crossover where |V_CP(R)| = |V_London(R)|: (1863 / (16 pi)) hbar c a_0^6 / R^7 = C_6 E_h a_0^6 / R^6
        # Since hbar c / (E_h a_0) = 1 / alpha: R_ret / a_0 = 1863 / (16 pi alpha C_6_au)
        R_ret_over_a0 = mp.mpf(1863) / (mp.mpf(16) * pi * alpha * C6_HH_au)
        R_ret_nm = R_ret_over_a0 * a0_m * mp.mpf("1e9")

        polder_points: list[dict[str, Any]] = []
        for R_nm_str in ("10", "50", "100"):
            R_m = mp.mpf(R_nm_str) * mp.mpf("1e-9")
            V_CP_J = -(mp.mpf(23) * hbarc_SI * (alpha_H_m3**2)) / (mp.mpf(4) * pi * (R_m**7))
            V_CP_eV = V_CP_J / e_SI
            V_Lon_eV = -(C6_HH_J_m6 / (R_m**6)) / e_SI

            a_Rm = flint.arb(R_nm_str) * flint.arb("1e-9")
            a_VCP = -(flint.arb(1863) * a_hbarc * (a_a0**6)) / (flint.arb(16) * a_pi * (a_Rm**7))
            rdiff_cp = abs(V_CP_J - _arb_mid_mpf(a_VCP)) / abs(V_CP_J)
            max_rel_diff = max(max_rel_diff, rdiff_cp)
            max_rel_rad = max(max_rel_rad, _arb_rad_mpf(a_VCP) / abs(V_CP_J))

            polder_points.append(
                {
                    "R_nm": R_nm_str,
                    "V_CP_HH_eV_85dps": fmt(V_CP_eV, OUT_DPS),
                    "V_London_HH_eV_85dps": fmt(V_Lon_eV, OUT_DPS),
                    "ratio_VCP_over_VLondon_85dps": fmt(V_CP_eV / V_Lon_eV, OUT_DPS),
                }
            )

        # =====================================================================
        # Certified Assertions (pure algebraic, monotonicity & cross-engine checks!)
        # =====================================================================
        doubling_16x_ok = bool(
            abs(mp.mpf(16) * p_t0_list[1] - p_t0_list[0]) / abs(p_t0_list[0]) < mp.mpf(10) ** (-105)
            and abs(mp.mpf(16) * p_t0_list[2] - p_t0_list[1]) / abs(p_t0_list[1]) < mp.mpf(10) ** (-105)
        )
        thermal_enhance_ok = all(
            p_t300_list[i] < p_t0_list[i] < mp.mpf(0) for i in range(len(p_t0_list))
        ) and (lowT_asym_diff_0p5 < mp.mpf("1e-17")) and (
            abs(mp.mpf(separations[-1]["ratio_P300K_over_Pcl_85dps"]) - mp.mpf(1)) < mp.mpf("2e-5")
        )
        polder_crossover_ok = bool(
            mp.mpf("40") < R_ret_nm < mp.mpf("43")
            and mp.mpf(polder_points[0]["ratio_VCP_over_VLondon_85dps"]) > mp.mpf(1)
            and mp.mpf(polder_points[1]["ratio_VCP_over_VLondon_85dps"]) < mp.mpf(1)
            and mp.mpf(polder_points[2]["ratio_VCP_over_VLondon_85dps"]) < mp.mpf(polder_points[1]["ratio_VCP_over_VLondon_85dps"])
        )

        assertions = [
            {
                "name": "sympy_exact_zeta_casimir_boyer_pfa_thermal_and_polder_identities",
                "computed": 1 if sympy_res["all_symbolic_identities_zero_residual"] else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge (SymPy exact)",
            },
            {
                "name": "q0_proton_pin_consistent_with_upstream_hq_witness",
                "computed": 1 if q0_agree_diff < mp.mpf(10) ** (-84) else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "q_at(110) vs computations/standard_model/heavy-quark-unification-rg.witness.json (85 dps)",
            },
            {
                "name": "casimir_inverse_quartic_16x_doubling_law_exact",
                "computed": 1 if doubling_16x_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge.casimir_em_doubling_and_energy_pressure_relation",
            },
            {
                "name": "finite_T_lifshitz_enhancement_lowT_SB_match_and_zeta3_classical_limit",
                "computed": 1 if thermal_enhance_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge.casimir_thermal_low_T_enhancement_and_classical_limit",
            },
            {
                "name": "casimir_polder_hydrogen_1863_over_16pi_and_retardation_crossover",
                "computed": 1 if polder_crossover_ok else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge.casimir_polder_retarded_and_hydrogen_polarizability",
            },
            {
                "name": "flint_arb_115dps_ball_identities_and_cross_engine_agreement",
                "computed": 1 if (all_flint_balls_ok and max_rel_diff < mp.mpf(10) ** (-100)) else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "python-flint 115-dps arb balls vs mpmath 110-dps across Casimir, Matsubara sum, PFA & Casimir-Polder",
            },
        ]

        sub_slab = json.loads(
            (_ROOT / "computations/standard_model/qou-substrate-thermo-and-qed-vacuum-bridge.witness.json")
            .read_text(encoding="utf-8")
        )["data"]["pillar2_euler_maclaurin_b4_slab_85dps"]
        row_1um = next(r for r in separations if mp.mpf(r["d_um"]) == mp.mpf(1))
        sub_slab_rel_diff = max(
            abs(mp.mpf(row_1um["E_Cas_EM_J_per_m2_85dps"]) / mp.mpf(sub_slab["E_EM_1um_J_per_m2"]) - mp.mpf(1)),
            abs(mp.mpf(row_1um["P_Cas_EM_T0_mPa_85dps"]) / mp.mpf(sub_slab["P_EM_1um_mPa"]) - mp.mpf(1)),
            abs((mp.mpf(row_1um["P_Boyer_repulsive_T0_mPa_85dps"]) / mp.mpf(1000)) / mp.mpf(sub_slab["P_Boyer_1um_Pa"]) - mp.mpf(1)),
        )
        assertions.append(
            {
                "name": "qou_euler_maclaurin_b4_slab_substrate_bridge_matches_to_1e_minus_80",
                "computed": 1 if sub_slab_rel_diff < mp.mpf("1e-80") else 0,
                "expected": 1,
                "tolerance": 0,
                "source": "QOUSubstrateThermoAndQEDVacuumBridge (F29 Wave-2 finite-slab Euler-Maclaurin B_4=-1/30 bulk UV cancellation)",
            }
        )

        data = {
            "calibration_and_precision_scope": {
                "q0_anchor": "proton",
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "q0_upstream_agreement_diff": mp.nstr(q0_agree_diff, 6),
                "work_dps": WORK_DPS,
                "out_dps": OUT_DPS,
                "flint_dps": FLINT_DPS,
                "fitted_parameters": 0,
                "selected": "none",
                "substrate_derivation_lean_module": "QOU.StandardModel.QOUSubstrateThermoAndQEDVacuumBridge",
                "f29_wave2_substrate_bridge": "qou-substrate-thermo-and-qed-vacuum-bridge.witness.json",
                "f29_wave2_substrate_max_rel_err": mp.nstr(sub_slab_rel_diff, 8),
                "upstream_witness_sources": up["upstream_files"],
            },
            "sympy_exact": sympy_res,
            "si2019_and_qou_metrology_inputs_85dps": {
                "hbar_c_J_m": fmt(hbarc_SI, OUT_DPS),
                "alpha_inv_formC": fmt(alpha_inv, OUT_DPS),
                "a_0_m": fmt(a0_m, OUT_DPS),
                "lambda_T_300K_um": fmt(lambda_T_m * mp.mpf("1e6"), OUT_DPS),
                "zeta_3": fmt(zeta3, OUT_DPS),
            },
            "parallel_plate_casimir_and_lifshitz_300K_85dps": {
                "lowT_SB_asymptotic_diff_at_0p5um": mp.nstr(lowT_asym_diff_0p5, 6),
                "separations": separations,
            },
            "pfa_sphere_plate_benchmarks_85dps": {
                "Lamoreaux_1997_R11p3cm_d1um_F_nN": fmt(F_PFA_lam_N * mp.mpf("1e9"), OUT_DPS),
                "Mohideen_Roy_1998_R98um_d0p1um_F_pN": fmt(F_PFA_mr_N * mp.mpf("1e12"), OUT_DPS),
            },
            "casimir_polder_hydrogen_85dps": {
                "alpha_H_m3_exact_9_over_2_a0_cubed": fmt(alpha_H_m3, OUT_DPS),
                "R_retardation_crossover_a0": fmt(R_ret_over_a0, OUT_DPS),
                "R_retardation_crossover_nm": fmt(R_ret_nm, OUT_DPS),
                "distances": polder_points,
            },
            "cross_engine_precision_summary": {
                "max_mp_vs_flint_rel_diff": mp.nstr(max_rel_diff, 6),
                "max_flint_rel_radius": mp.nstr(max_rel_rad, 6),
            },
            "comparison_boundary_experimental": {
                "note": "Experimental Casimir measurements (Lamoreaux 1997, Mohideen-Roy 1998, Bressi et al. 2002) strictly isolated for post-hoc context; NEVER asserted against.",
                "Bressi_2002_parallel_plate_K_Cas_N_m2_um4_ideal": "-1.300e-3",
                "Bressi_2002_measured_K_Cas_N_m2_um4": {"val": "-1.22e-3", "unc": "0.18e-3"},
                "Lamoreaux_1997_agreement_pct": "5",
                "Mohideen_Roy_1998_agreement_pct": "1",
            },
        }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    data, assertions = run_probe()
    dur_ms = int((time.monotonic() - t0) * 1000)

    q0_str = data["calibration_and_precision_scope"]["q0_proton_85dps"]
    passed = sum(1 for a in assertions if a["computed"] == a["expected"])
    print("=== Wave-23 Casimir Force, zeta(-3)=1/120 Regularization, Lifshitz 300K & Casimir-Polder 110/85-dps Probe ===")
    print(f"q0 (proton pin, 85 dps) : {q0_str[:22]}...")
    with mp.workdps(WORK_DPS):
        print(f"  lambda_T(300 K) = {mp.nstr(mp.mpf(data['si2019_and_qou_metrology_inputs_85dps']['lambda_T_300K_um']), 7)} um")
        for row in data["parallel_plate_casimir_and_lifshitz_300K_85dps"]["separations"]:
            print(
                f"  d={row['d_um']:>4s} um | P_0={mp.nstr(mp.mpf(row['P_Cas_EM_T0_mPa_85dps']), 6):>11s} mPa | "
                f"P_300K={mp.nstr(mp.mpf(row['P_Cas_EM_300K_mPa_85dps']), 6):>11s} mPa | "
                f"P_300K/P_0={mp.nstr(mp.mpf(row['thermal_enhancement_ratio_300K_85dps']), 6):>8s} | "
                f"P_300K/P_cl={mp.nstr(mp.mpf(row['ratio_P300K_over_Pcl_85dps']), 6)}"
            )
        pfa = data["pfa_sphere_plate_benchmarks_85dps"]
        cp = data["casimir_polder_hydrogen_85dps"]
        print(
            f"  PFA: Lamoreaux(11.3cm,1um)={mp.nstr(mp.mpf(pfa['Lamoreaux_1997_R11p3cm_d1um_F_nN']), 6)} nN | "
            f"Mohideen-Roy(98um,0.1um)={mp.nstr(mp.mpf(pfa['Mohideen_Roy_1998_R98um_d0p1um_F_pN']), 6)} pN"
        )
        print(
            f"  Casimir-Polder H-H: R_ret={mp.nstr(mp.mpf(cp['R_retardation_crossover_nm']), 6)} nm "
            f"({mp.nstr(mp.mpf(cp['R_retardation_crossover_a0']), 6)} a_0)"
        )
    ce = data["cross_engine_precision_summary"]
    print(f"max_rel_diff={ce['max_mp_vs_flint_rel_diff']}, max_flint_rad={ce['max_flint_rel_radius']}")
    print(f"Assertions passed: {passed}/{len(assertions)} in {dur_ms} ms.")
    if passed != len(assertions):
        for a in assertions:
            if a["computed"] != a["expected"]:
                print(f"FAILED ASSERTION: {a['name']} (computed={a['computed']}, expected={a['expected']})")
        return 1

    if not args.no_write_witness:
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(q0_str), 50)
        out_dir = _ROOT / "computations" / "standard_model"
        out_dir.mkdir(parents=True, exist_ok=True)
        wb = WitnessBuilder(
            "casimir-force-zeta-regularization-and-polder-bridge",
            engine="mpmath",
            output_dir=out_dir,
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_audit_only(
            "docs/audits/2026-12-24-wave23-casimir-force-zeta-regularization-and-casimir-polder.md"
        )
        wb.set_description(
            "110/85-dps proton-pinned & python-flint (115-dps arb) certified witness for "
            "QOU.StandardModel.CasimirForceZetaRegularizationAndPolderBridge: exact parallel-plate "
            "EM Casimir force (-pi^2 hbar c / 240 d^4), Boyer repulsive 7/8 mixed-BC ratio, "
            "PFA sphere-plate force, exact T=300 K Lifshitz Matsubara sum & zeta(3) classical "
            "limit, and Casimir-Polder 1/R^7 retarded potential with hydrogen alpha_H = 9/2 a_0^3."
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
