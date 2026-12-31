#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.MassTheory.AdlerRatioThresholdStaircaseAndDrellYanColorBridge (4-loop Baikov-Chetyrkin-Kuhn Adler R(s) threshold staircase 2 -> 10/3 -> 11/3 -> 5 across BESIII/KEDR, CLEO/MD-1, PETRA/TRISTAN, LEP Z-pole R_l^0, and 500 GeV n_f=6; opposite-power Drell-Yan 1/N_c color-averaging law; exact N_c^2 = 9 ratio isolation; and N_c = 1, 2, 3, 4 exclusion table).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
e+e- -> Hadrons 4-Loop Adler R(s) Threshold Staircase (2 -> 10/3 -> 11/3 -> 5),
Opposite-Power Drell-Yan 1/N_c Color-Averaging Law, Exact N_c^2 = 9 Ratio Isolation,
and Z-Pole R_l^0 Color Scaling.

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 [Field], 0 Module, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/MassTheory/AdlerRatioThresholdStaircaseAndDrellYanColorBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps witness output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero AST float literals
  - Zero measurement-based pass/fail gates; all BESIII/KEDR/CLEO/PETRA/LEP/E866/ATLAS/CMS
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
from qou_substrate.constants import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

FLINT_DPS = 120
WORK_DPS = 115
OUT_DPS = 85

MZ_GEV_STR = "91.1876"

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: Published BESIII/KEDR, CLEO/MD-1, PETRA/TRISTAN, LEP R_l^0, "
        "and E866/ATLAS/CMS Drell-Yan color-factor measurements enter strictly as "
        "post-derivation comparison targets."
    ),
    "ee_to_hadrons_plateaus": {
        "besiii_kedr_2to3GeV_R_low": "2.18",
        "besiii_kedr_2to3GeV_R_high": "2.22",
        "besiii_2022_3GeV_R": "2.20",
        "besiii_2022_3GeV_R_unc": "0.05",
        "cleo_bes_nf4_R_low": "3.55",
        "cleo_bes_nf4_R_high": "3.61",
        "cleo2007_9p46GeV_R": "3.56",
        "cleo2007_9p46GeV_R_unc": "0.06",
        "petra_tristan_34GeV_R": "3.89",
        "petra_tristan_34GeV_R_unc": "0.06",
        "bck2008_R_QCD_MZ": "1.03904",
        "bck2008_R_QCD_MZ_unc": "0.00087",
    },
    "lep_z_pole_pdg2024": {
        "R_l0": "20.767",
        "R_l0_unc": "0.025",
    },
    "drell_yan_color_factor": {
        "e866_atlas_cms_1_over_Nc": "0.3333",
        "e866_atlas_cms_1_over_Nc_unc": "0.015",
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
    Nc, Cee, CDY, Gq, Gl, RQCD, s_w = sp.symbols("Nc Cee CDY Gq Gl RQCD s_w")
    pi_s, b0, b1, d1, d2, d3, d4, a = sp.symbols("pi b0 b1 d1 d2 d3 d4 a")

    # Section 1: Threshold staircase & 4:1 charm-vs-bottom jump & Minkowskian continuation
    R3 = sp.Rational(6, 9) * Nc
    R4 = sp.Rational(10, 9) * Nc
    R5 = sp.Rational(11, 9) * Nc
    R6 = sp.Rational(15, 9) * Nc
    s1a = (
        int(R3.subs(Nc, 3) != 2)
        + int(R4.subs(Nc, 3) != sp.Rational(10, 3))
        + int(R5.subs(Nc, 3) != sp.Rational(11, 3))
        + int(R6.subs(Nc, 3) != 5)
    )
    s1b = int(sp.simplify((R4 - R3) - 4 * (R5 - R4)) != 0)
    r3 = d3 - pi_s**2 * b0**2 * d1 / 3
    r4 = d4 - pi_s**2 * b0 * (6 * b0 * d2 + 5 * b1 * d1) / 6
    D4 = 1 + d1 * a + d2 * a**2 + d3 * a**3 + d4 * a**4
    R4_p = 1 + d1 * a + d2 * a**2 + r3 * a**3 + r4 * a**4
    s1c = int(sp.simplify(6 * (D4 - R4_p) - pi_s**2 * b0 * (2 * b0 * d1 * a**3 + (6 * b0 * d2 + 5 * b1 * d1) * a**4)) != 0)
    s1_defects = s1a + s1b + s1c

    # Section 2: Opposite-power N_c invariance & N_c^2 isolation
    Ree = Nc * Cee
    sigDY = CDY / Nc
    s2a = int(sp.simplify(Ree * sigDY - Cee * CDY) != 0)
    s2b = int(sp.simplify(CDY * Ree - Nc**2 * (Cee * sigDY)) != 0)
    s2_defects = s2a + s2b

    # Section 3: Z-pole R_l^0 color scaling & neutral-current charge polynomials
    Rl0 = Nc * Gq * RQCD / Gl
    s3a = int(sp.simplify(Gl * Rl0 - Nc * Gq * RQCD) != 0)
    p_q = sp.expand(2 * (2 * ((3 - 8 * s_w) ** 2 + 9) + 3 * ((-3 + 4 * s_w) ** 2 + 9)) - (180 - 336 * s_w + 352 * s_w**2))
    p_l = sp.expand((-1 + 4 * s_w) ** 2 + 1 - (2 - 8 * s_w + 16 * s_w**2))
    s3_defects = s3a + int(p_q != 0) + int(p_l != 0)

    return {
        "section1_adler_staircase_and_minkowskian_defects": s1_defects,
        "section2_drell_yan_nc_sq_isolation_defects": s2_defects,
        "section3_z_pole_rl0_and_nc_poly_defects": s3_defects,
    }


def load_upstream_witness_strings() -> dict[str, str]:
    """Load exact 85-dps anchors from merged QOU witnesses (#21770, #21793, #21900)."""
    w900 = json.loads(
        (REPO_ROOT / "computations/standard_model/heavy-quark-unification-rg.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["alpha_s_threshold_fixed_point"]["legacy_arms"]["type_b_alpha_s_mid__type_b_leptons__NH2"][
        "M4C_PatiSalam_Sweedler_k8_4hop"
    ]["c10_eq_qDim3_sq"]

    w770 = json.loads(
        (REPO_ROOT / "computations/standard_model/light-top-quark-and-neutrino-mass-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["pillar1_quarks_md_minus_mu_and_top"]["six_quark_families_BD1_k14"]["GJ_norm_qdim3"][
        "after_SO10_45_cQ_and_unimodular_cup_GST"
    ]

    wbq = json.loads(
        (REPO_ROOT / "computations/standard_model/bring-curve-cp-and-heavy-quark-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["heavy_quark_pole_running_and_f11_f15_bridge"]["pole_to_msbar_renormalon_hierarchy"]["top"]

    w793 = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )["data"]["z_boson_widths_bridge_85dps"]

    return {
        "alpha_s_MZ": w900["alpha_s_MZ_star"],
        "m_t_GeV": wbq["m_msbar_gev_85dps"],
        "m_b_GeV": w770["m_b_msbar_GeV_85dps"],
        "m_c_GeV": w770["m_c_msbar_GeV_85dps_21727_invariant"],
        "z_Born_R_l": w793["Born_R_l"],
        "z_R_QCD_3L_21793": w793["R_QCD_3L"],
        "z_R_l_armA_3L_21793": w793["arm_A_pure_1L_top_higgs_plus_3L_QCD"]["R_l"],
    }


def _beta_4loop_generic(nf: int, one: Any, z3: Any) -> tuple[Any, Any, Any, Any]:
    """Exact 4-loop MSbar QCD beta-function coefficients in a = alpha_s / pi (van Ritbergen et al. 1997)."""
    b0 = (one * (33 - 2 * nf)) / 12
    b1 = (one * (153 - 19 * nf)) / 24
    b2 = (one * 2857 - (one * 5033 / 9) * nf + (one * 325 / 27) * (nf * nf)) / 128
    b3 = (
        ((one * 149753 / 6) + (one * 3564) * z3)
        - ((one * 1078361 / 162) + (one * 6508 / 27) * z3) * nf
        + ((one * 50065 / 162) + (one * 6472 / 81) * z3) * (nf * nf)
        + (one * 1093 / 729) * (nf * nf * nf)
    ) / 256
    return b0, b1, b2, b3


def _taylor_4loop_step(a0: Any, h: Any, b0: Any, b1: Any, b2: Any, b3: Any, order: int = 56) -> Any:
    """Exact Cauchy-Kovalevskaya polynomial Taylor step for da/dt = -(b0 a^2 + b1 a^3 + b2 a^4 + b3 a^5)."""
    c = [a0]
    p2 = [a0 * a0]
    p3 = [p2[0] * a0]
    p4 = [p3[0] * a0]
    p5 = [p4[0] * a0]
    for k in range(order):
        rhs = -(b0 * p2[k] + b1 * p3[k] + b2 * p4[k] + b3 * p5[k])
        ck1 = rhs / (k + 1)
        c.append(ck1)
        if k + 1 < order:
            n = k + 1
            s2 = c[0] * c[n]
            for j in range(1, n + 1):
                s2 = s2 + c[j] * c[n - j]
            p2.append(s2)
            s3 = p2[0] * c[n]
            for j in range(1, n + 1):
                s3 = s3 + p2[j] * c[n - j]
            p3.append(s3)
            s4 = p3[0] * c[n]
            for j in range(1, n + 1):
                s4 = s4 + p3[j] * c[n - j]
            p4.append(s4)
            s5 = p4[0] * c[n]
            for j in range(1, n + 1):
                s5 = s5 + p4[j] * c[n - j]
            p5.append(s5)
    acc = c[order]
    for k in range(order - 1, -1, -1):
        acc = acc * h + c[k]
    return acc


def run_as_4loop_exact(
    as_init: Any, mu_init: Any, mu_fin: Any, nf: int, one: Any, pi_val: Any, z3: Any, log_fn: Any, nsteps: int = 36
) -> Any:
    """Integrate 4-loop QCD RG equation via exact 56-order Taylor stepping (0 quadrature, <1e-115 precision)."""
    a = as_init / pi_val
    dt = (one * 2) * (log_fn(mu_fin) - log_fn(mu_init))
    h = dt / nsteps
    b0, b1, b2, b3 = _beta_4loop_generic(nf, one, z3)
    for _ in range(nsteps):
        a = _taylor_4loop_step(a, h, b0, b1, b2, b3, order=56)
    return a * pi_val


def _adler_and_R_coeffs_generic(
    nf: int, one: Any, pi_val: Any, z3: Any, z5: Any, z7: Any
) -> tuple[Any, Any, Any, Any, Any, Any, Any]:
    """Exact Baikov-Chetyrkin-Kuhn (2008 PRL 101, 012002 Eq. 4 & 5) 4-loop Adler D and Minkowskian R."""
    CF = (one * 4) / 3
    CA = one * 3
    T = one / 2
    Tf = T * nf
    b0 = (one * (33 - 2 * nf)) / 12
    b1 = (one * (153 - 19 * nf)) / 24

    d1 = one
    d2 = -(one * 3 / 32) * CF**2 + CF * Tf * (z3 - one * 11 / 8) + CF * CA * ((one * 123 / 32) - (one * 11 / 4) * z3)
    d3 = (
        -(one * 69 / 128) * CF**3
        + CF**2 * Tf * (-(one * 29 / 64) + (one * 19 / 4) * z3 - (one * 5) * z5)
        + CF * Tf**2 * ((one * 151 / 54) - (one * 19 / 9) * z3)
        + CF**2 * CA * (-(one * 127 / 64) - (one * 143 / 16) * z3 + (one * 55 / 4) * z5)
        + CF * Tf * CA * (-(one * 485 / 27) + (one * 112 / 9) * z3 + (one * 5 / 6) * z5)
        + CF * CA**2 * ((one * 90445 / 3456) - (one * 2737 / 144) * z3 - (one * 55 / 24) * z5)
    )
    d4 = (
        (one * (nf**3)) * (-(one * 6131 / 5832) + (one * 203 / 324) * z3 + (one * 5 / 18) * z5)
        + (one * (nf**2)) * ((one * 1045381 / 15552) - (one * 40655 / 864) * z3 + (one * 5 / 6) * z3**2 - (one * 260 / 27) * z5)
        + (one * nf) * (-(one * 13044007 / 10368) + (one * 12205 / 12) * z3 - (one * 55) * z3**2 + (one * 29675 / 432) * z5 + (one * 665 / 72) * z7)
        + ((one * 144939499 / 20736) - (one * 5693495 / 864) * z3 + (one * 5445 / 8) * z3**2 + (one * 65945 / 288) * z5 - (one * 7315 / 48) * z7)
    )
    r1 = d1
    r2 = d2
    r3_ns = d3 - (pi_val**2 / 3) * (b0**2) * d1
    r4_ns = d4 - (pi_val**2) * (b0**2) * (d2 + (one * 5 / 6) * (b1 / b0) * d1)

    # Exact 3-loop singlet (light-by-light) coefficient r3_SI = ((sum Q_f)^2 / (3 sum Q_f^2)) * (55/72 - 5/3 * z3)
    # Using exact integer charge sums: 3*sum Q_f = {3: 0, 4: 2, 5: 1, 6: 3}, 9*sum Q_f^2 = {3: 6, 4: 10, 5: 11, 6: 15}
    q_sum_num = {3: 0, 4: 2, 5: 1, 6: 3}[nf]
    q_sq_num = {3: 6, 4: 10, 5: 11, 6: 15}[nf]
    singlet_ratio = (one * (q_sum_num**2)) / (one * (3 * q_sq_num))
    r3_si = singlet_ratio * ((one * 55 / 72) - (one * 5 / 3) * z3)
    return d2, d3, d4, r1, r2, r3_ns + r3_si, r4_ns


def main() -> None:
    parser = argparse.ArgumentParser(
        description="4-Loop Adler R(s) Threshold Staircase, Opposite-Power Drell-Yan 1/N_c, and Z-Pole R_l^0 Probe"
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
            one_m, one_a = mp.mpf(1), arb(1)
            pi_m, pi_a = mp.pi, arb.pi()
            z3_m, z3_a = mp.zeta(3), arb(3).zeta()
            z5_m, z5_a = mp.zeta(5), arb(5).zeta()
            z7_m, z7_a = mp.zeta(7), arb(7).zeta()

            as_MZ_m, as_MZ_a = mp.mpf(up["alpha_s_MZ"]), arb(up["alpha_s_MZ"])
            MZ_m, MZ_a = mp.mpf(MZ_GEV_STR), arb(MZ_GEV_STR)
            mt_m, mt_a = mp.mpf(up["m_t_GeV"]), arb(up["m_t_GeV"])
            mb_m, mb_a = mp.mpf(up["m_b_GeV"]), arb(up["m_b_GeV"])
            mc_m, mc_a = mp.mpf(up["m_c_GeV"]), arb(up["m_c_GeV"])

            # Exact 4-loop Adler & Minkowskian R(s) coefficients for nf = 3, 4, 5, 6
            adler_m = {nf: _adler_and_R_coeffs_generic(nf, one_m, pi_m, z3_m, z5_m, z7_m) for nf in (3, 4, 5, 6)}
            adler_a = {nf: _adler_and_R_coeffs_generic(nf, one_a, pi_a, z3_a, z5_a, z7_a) for nf in (3, 4, 5, 6)}

            coeffs_out: dict[str, Any] = {}
            for nf in (3, 4, 5, 6):
                d2m, d3m, d4m, _, r2m, r3m, r4m = adler_m[nf]
                d2a, d3a, d4a, _, r2a, r3a, r4a = adler_a[nf]
                coeffs_out[f"nf_{nf}"] = {
                    "d2_85dps": record(f"adler_nf{nf}_d2", d2m, d2a),
                    "d3_85dps": record(f"adler_nf{nf}_d3", d3m, d3a),
                    "d4_85dps": record(f"adler_nf{nf}_d4", d4m, d4a),
                    "r3_total_85dps": record(f"R_nf{nf}_r3", r3m, r3a),
                    "r4_ns_85dps": record(f"R_nf{nf}_r4", r4m, r4a),
                }

            # Exact 4-loop running across all thresholds: nf = 5 -> 6 (up through m_t) and nf = 5 -> 4 -> 3 (down through m_b, m_c)
            as_mt5_m = run_as_4loop_exact(as_MZ_m, MZ_m, mt_m, 5, one_m, pi_m, z3_m, mp.log, nsteps=24)
            as_mt5_a = run_as_4loop_exact(as_MZ_a, MZ_a, mt_a, 5, one_a, pi_a, z3_a, arb.log, nsteps=24)
            # Decoupling upward nf=5 -> nf=6 at mu = m_t(m_t): a_6 = a_5 * (1 - 11/72 * a_5^2)
            as_mt6_m = as_mt5_m * (one_m - (one_m * 11 / 72) * (as_mt5_m / pi_m) ** 2)
            as_mt6_a = as_mt5_a * (one_a - (one_a * 11 / 72) * (as_mt5_a / pi_a) ** 2)

            as_mb5_m = run_as_4loop_exact(as_MZ_m, MZ_m, mb_m, 5, one_m, pi_m, z3_m, mp.log, nsteps=36)
            as_mb5_a = run_as_4loop_exact(as_MZ_a, MZ_a, mb_a, 5, one_a, pi_a, z3_a, arb.log, nsteps=36)
            as_mb4_m = as_mb5_m * (one_m + (one_m * 11 / 72) * (as_mb5_m / pi_m) ** 2)
            as_mb4_a = as_mb5_a * (one_a + (one_a * 11 / 72) * (as_mb5_a / pi_a) ** 2)

            as_mc4_m = run_as_4loop_exact(as_mb4_m, mb_m, mc_m, 4, one_m, pi_m, z3_m, mp.log, nsteps=28)
            as_mc4_a = run_as_4loop_exact(as_mb4_a, mb_a, mc_a, 4, one_a, pi_a, z3_a, arb.log, nsteps=28)
            as_mc3_m = as_mc4_m * (one_m + (one_m * 11 / 72) * (as_mc4_m / pi_m) ** 2)
            as_mc3_a = as_mc4_a * (one_a + (one_a * 11 / 72) * (as_mc4_a / pi_a) ** 2)

            # Evaluate 4-loop R(s) staircase across ALL 4 flavor plateaus
            sum_q2_num = {3: 6, 4: 10, 5: 11, 6: 15}
            ee_bench = COMPARISON_BOUNDARY_EXPERIMENTAL["ee_to_hadrons_plateaus"]
            bes_3 = mp.mpf(ee_bench["besiii_2022_3GeV_R"])
            bes_3_u = mp.mpf(ee_bench["besiii_2022_3GeV_R_unc"])
            cleo_9 = mp.mpf(ee_bench["cleo2007_9p46GeV_R"])
            cleo_9_u = mp.mpf(ee_bench["cleo2007_9p46GeV_R_unc"])
            petra_34 = mp.mpf(ee_bench["petra_tristan_34GeV_R"])
            petra_34_u = mp.mpf(ee_bench["petra_tristan_34GeV_R_unc"])
            bck_rqcd = mp.mpf(ee_bench["bck2008_R_QCD_MZ"])
            bck_rqcd_u = mp.mpf(ee_bench["bck2008_R_QCD_MZ_unc"])

            staircase_points = [
                ("sqrt_s_2p0_nf3", "2.0", 3),
                ("sqrt_s_3p0_nf3", "3.0", 3),
                ("sqrt_s_4p5_nf4", "4.5", 4),
                ("sqrt_s_9p46_nf4", "9.46", 4),
                ("sqrt_s_11p2_nf5", "11.2", 5),
                ("sqrt_s_34p0_nf5", "34.0", 5),
                ("sqrt_s_91p188_nf5", MZ_GEV_STR, 5),
                ("sqrt_s_500p0_nf6", "500.0", 6),
            ]

            staircase_out: list[dict[str, Any]] = []
            saved_R: dict[str, tuple[mp.mpf, arb]] = {}
            R_QCD_MZ_m = one_m
            R_QCD_MZ_a = one_a

            for tag, sqs_str, nf in staircase_points:
                mu_m, mu_a = mp.mpf(sqs_str), arb(sqs_str)
                if nf == 3:
                    as_m = run_as_4loop_exact(as_mc3_m, mc_m, mu_m, 3, one_m, pi_m, z3_m, mp.log, nsteps=24)
                    as_a = run_as_4loop_exact(as_mc3_a, mc_a, mu_a, 3, one_a, pi_a, z3_a, arb.log, nsteps=24)
                elif nf == 4:
                    as_m = run_as_4loop_exact(as_mb4_m, mb_m, mu_m, 4, one_m, pi_m, z3_m, mp.log, nsteps=24)
                    as_a = run_as_4loop_exact(as_mb4_a, mb_a, mu_a, 4, one_a, pi_a, z3_a, arb.log, nsteps=24)
                elif nf == 5:
                    if sqs_str == MZ_GEV_STR:
                        as_m, as_a = as_MZ_m, as_MZ_a
                    else:
                        as_m = run_as_4loop_exact(as_MZ_m, MZ_m, mu_m, 5, one_m, pi_m, z3_m, mp.log, nsteps=28)
                        as_a = run_as_4loop_exact(as_MZ_a, MZ_a, mu_a, 5, one_a, pi_a, z3_a, arb.log, nsteps=28)
                else:
                    as_m = run_as_4loop_exact(as_mt6_m, mt_m, mu_m, 6, one_m, pi_m, z3_m, mp.log, nsteps=24)
                    as_a = run_as_4loop_exact(as_mt6_a, mt_a, mu_a, 6, one_a, pi_a, z3_a, arb.log, nsteps=24)

                a_m, a_a = as_m / pi_m, as_a / pi_a
                _, _, _, r1m, r2m, r3m, r4m = adler_m[nf]
                _, _, _, r1a, r2a, r3a, r4a = adler_a[nf]
                rqcd_3L_m = one_m + r1m * a_m + r2m * a_m**2 + r3m * a_m**3
                rqcd_3L_a = one_a + r1a * a_a + r2a * a_a**2 + r3a * a_a**3
                rqcd_4L_m = rqcd_3L_m + r4m * a_m**4
                rqcd_4L_a = rqcd_3L_a + r4a * a_a**4

                r0_m = (one_m * (3 * sum_q2_num[nf])) / 9
                r0_a = (one_a * (3 * sum_q2_num[nf])) / 9
                R_tot_m, R_tot_a = r0_m * rqcd_4L_m, r0_a * rqcd_4L_a
                saved_R[tag] = (R_tot_m, R_tot_a)
                if tag == "sqrt_s_91p188_nf5":
                    R_QCD_MZ_m, R_QCD_MZ_a = rqcd_4L_m, rqcd_4L_a

                row: dict[str, Any] = {
                    "point_id": tag,
                    "sqrt_s_GeV": sqs_str,
                    "n_f": nf,
                    "R_parton_Nc3_85dps": record(f"{tag}_R0", r0_m, r0_a),
                    "alpha_s_4L_85dps": record(f"{tag}_as", as_m, as_a),
                    "R_QCD_factor_3L_85dps": record(f"{tag}_RQCD_3L", rqcd_3L_m, rqcd_3L_a),
                    "R_QCD_factor_4L_85dps": record(f"{tag}_RQCD_4L", rqcd_4L_m, rqcd_4L_a),
                    "R_total_4L_Nc3_85dps": record(f"{tag}_R_tot", R_tot_m, R_tot_a),
                }
                if tag == "sqrt_s_3p0_nf3":
                    row["pull_vs_BESIII_3GeV_sigma"] = fmt_short((R_tot_m - bes_3) / bes_3_u, 6)
                elif tag == "sqrt_s_9p46_nf4":
                    row["pull_vs_CLEO_9p46GeV_sigma"] = fmt_short((R_tot_m - cleo_9) / cleo_9_u, 6)
                elif tag == "sqrt_s_34p0_nf5":
                    row["pull_vs_PETRA_34GeV_sigma"] = fmt_short((R_tot_m - petra_34) / petra_34_u, 6)
                elif tag == "sqrt_s_91p188_nf5":
                    row["RQCD_pull_vs_BCK2008_pseudoobs_sigma"] = fmt_short((rqcd_4L_m - bck_rqcd) / bck_rqcd_u, 6)
                staircase_out.append(row)

            # Pillar 3: Z-pole R_l^0 upgraded to 4-loop QCD from #21793 + N_c = 1, 2, 3, 4 exclusion table
            rl_3L_m, rl_3L_a = mp.mpf(up["z_R_l_armA_3L_21793"]), arb(up["z_R_l_armA_3L_21793"])
            rqcd_3L_793_m, rqcd_3L_793_a = mp.mpf(up["z_R_QCD_3L_21793"]), arb(up["z_R_QCD_3L_21793"])
            rl_4L_Nc3_m = rl_3L_m * (R_QCD_MZ_m / rqcd_3L_793_m)
            rl_4L_Nc3_a = rl_3L_a * (R_QCD_MZ_a / rqcd_3L_793_a)

            lep_rl = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["lep_z_pole_pdg2024"]["R_l0"])
            lep_rl_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["lep_z_pole_pdg2024"]["R_l0_unc"])
            dy_exp = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["drell_yan_color_factor"]["e866_atlas_cms_1_over_Nc"])
            dy_exp_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["drell_yan_color_factor"]["e866_atlas_cms_1_over_Nc_unc"])

            R34_Nc3_m, R34_Nc3_a = saved_R["sqrt_s_34p0_nf5"]
            nc_exclusion_table: list[dict[str, Any]] = []
            for nc_int in (1, 2, 3, 4):
                nc_m, nc_a = mp.mpf(nc_int), arb(nc_int)
                r34_m = (nc_m / 3) * R34_Nc3_m
                r34_a = (nc_a / 3) * R34_Nc3_a
                rl_m = (nc_m / 3) * rl_4L_Nc3_m
                rl_a = (nc_a / 3) * rl_4L_Nc3_a
                dy_cf_m, dy_cf_a = one_m / nc_m, one_a / nc_a
                # Opposite-power isolation ratio: R(34 GeV) / (1/N_c) = N_c^2 * (R_34_Nc3 / 3)
                iso_rat_m, iso_rat_a = r34_m / dy_cf_m, r34_a / dy_cf_a
                iso_prod_m, iso_prod_a = r34_m * dy_cf_m, r34_a * dy_cf_a
                nc_exclusion_table.append(
                    {
                        "N_c": nc_int,
                        "N_c_sq": nc_int * nc_int,
                        "R_34GeV_85dps": record(f"nc{nc_int}_R34", r34_m, r34_a),
                        "R_34GeV_pull_vs_PETRA_sigma": fmt_short((r34_m - petra_34) / petra_34_u, 6),
                        "R_l0_4L_85dps": record(f"nc{nc_int}_Rl0", rl_m, rl_a),
                        "R_l0_pull_vs_LEP_sigma": fmt_short((rl_m - lep_rl) / lep_rl_u, 6),
                        "drell_yan_1_over_Nc_85dps": record(f"nc{nc_int}_DY", dy_cf_m, dy_cf_a),
                        "drell_yan_pull_vs_exp_sigma": fmt_short((dy_cf_m - dy_exp) / dy_exp_u, 6),
                        "opposite_power_product_invariant_85dps": record(f"nc{nc_int}_prod", iso_prod_m, iso_prod_a),
                        "opposite_power_ratio_Nc_sq_85dps": record(f"nc{nc_int}_ratio", iso_rat_m, iso_rat_a),
                    }
                )

            q0_s = record("q0", q0_m, q0_a)
            as_MZ_s = record("alpha_s_MZ", as_MZ_m, as_MZ_a)
            as_mt6_s = record("as_mt_nf6", as_mt6_m, as_mt6_a)
            as_mb4_s = record("as_mb_nf4", as_mb4_m, as_mb4_a)
            as_mc3_s = record("as_mc_nf3", as_mc3_m, as_mc3_a)

            # Dual-engine FLINT vs mpmath check across all recorded quantities
            max_rel_diff = mp.mpf(0)
            max_rel_rad = mp.mpf(0)
            worst_diff_key = "none"
            worst_rad_key = "none"
            for name, val_m, val_a in certified_pairs:
                a_mid = mp_from_arb(val_a)
                denom = abs(val_m) if abs(val_m) > mp.mpf("1e-30") else one_m
                rdiff = abs(val_m - a_mid) / denom
                rrad = arb_rel_radius(val_a)
                if rdiff > max_rel_diff:
                    max_rel_diff = rdiff
                    worst_diff_key = name
                if rrad > max_rel_rad:
                    max_rel_rad = rrad
                    worst_rad_key = name

            # Pure mathematical/structural orderings proved in Lean
            p0_prod = mp.mpf(nc_exclusion_table[0]["opposite_power_product_invariant_85dps"])
            p2_prod = mp.mpf(nc_exclusion_table[2]["opposite_power_product_invariant_85dps"])
            prod_invariance_err = abs(p0_prod - p2_prod) / p0_prod
            structural_ok = bool(
                (saved_R["sqrt_s_3p0_nf3"][0] < saved_R["sqrt_s_4p5_nf4"][0] < saved_R["sqrt_s_11p2_nf5"][0] < saved_R["sqrt_s_500p0_nf6"][0])
                and (prod_invariance_err < mp.mpf("1e-80"))
                and (mp.mpf(nc_exclusion_table[0]["R_l0_4L_85dps"]) < mp.mpf(nc_exclusion_table[1]["R_l0_4L_85dps"]) < mp.mpf(nc_exclusion_table[2]["R_l0_4L_85dps"]) < mp.mpf(nc_exclusion_table[3]["R_l0_4L_85dps"]))
            )

            wb = WitnessBuilder(
                "adler-ratio-threshold-staircase-and-drell-yan",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Certified 120/115/85-dps dual FLINT+mpmath + SymPy witness for "
                "QOU.MassTheory.AdlerRatioThresholdStaircaseAndDrellYanColorBridge: "
                "4-loop Baikov-Chetyrkin-Kuhn Adler R(s) threshold staircase (2 -> 10/3 -> 11/3 -> 5), "
                "opposite-power Drell-Yan 1/N_c color-averaging law and exact N_c^2 = 9 ratio isolation, "
                "Z-pole R_l^0 4-loop color scaling, and N_c = 1..4 exclusion table "
                "(selected='none', fitted_parameters=0, fake_retirements=0, 0 measurement-based gates)."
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
                    "lean_module": "QOU.MassTheory.AdlerRatioThresholdStaircaseAndDrellYanColorBridge",
                    "upstream_continuity": ["#21770", "#21793", "#21900", "#21967"],
                },
            )
            wb.add_data("sympy_stage_t2_certifications", sym_checks)
            wb.add_data(
                "upstream_anchors_85dps",
                {
                    "q0_85dps": q0_s,
                    "alpha_s_MZ_21900_85dps": as_MZ_s,
                    "alpha_s_mt_nf6_85dps": as_mt6_s,
                    "alpha_s_mb_nf4_85dps": as_mb4_s,
                    "alpha_s_mc_nf3_85dps": as_mc3_s,
                },
            )
            wb.add_data(
                "pillar1_4loop_adler_r_staircase",
                {
                    "bck2008_exact_4loop_coefficients": coeffs_out,
                    "staircase_plateaus": staircase_out,
                },
            )
            wb.add_data(
                "pillar2_and_3_drell_yan_zpole_and_nc_exclusion",
                {
                    "opposite_power_product_invariance_rel_err": fmt_short(prod_invariance_err, 8),
                    "nc_1_to_4_exclusion_table": nc_exclusion_table,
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
                source="Exact SymPy ring verification of all 3 algebraic sections of AdlerRatioThresholdStaircaseAndDrellYanColorBridge.lean",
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
                source="Staircase R(nf=3) < R(nf=4) < R(nf=5) < R(nf=6), opposite-power product invariance, R_l^0(1)<R_l^0(2)<R_l^0(3)<R_l^0(4)",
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
            print("Staircase R(s) plateaus (N_c = 3):")
            for r in staircase_out:
                pulls = [f"{k}={v}" for k, v in r.items() if "pull_" in k]
                pull_str = (" | " + ", ".join(pulls)) if pulls else ""
                print(
                    f"  {r['point_id']:18s} (nf={r['n_f']}): as={r['alpha_s_4L_85dps'][:9]} | "
                    f"R_QCD(4L)={r['R_QCD_factor_4L_85dps'][:9]} | R_tot={r['R_total_4L_Nc3_85dps'][:9]}{pull_str}"
                )
            print("N_c = 1..4 Exclusion Table:")
            for e in nc_exclusion_table:
                print(
                    f"  N_c={e['N_c']} (N_c^2={e['N_c_sq']:2d}): R(34)={e['R_34GeV_85dps'][:8]} ({e['R_34GeV_pull_vs_PETRA_sigma']}s PETRA) | "
                    f"R_l^0={e['R_l0_4L_85dps'][:8]} ({e['R_l0_pull_vs_LEP_sigma']}s LEP) | "
                    f"DY 1/Nc={e['drell_yan_1_over_Nc_85dps'][:8]} ({e['drell_yan_pull_vs_exp_sigma']}s) | "
                    f"prod={e['opposite_power_product_invariant_85dps'][:8]} | ratio={e['opposite_power_ratio_Nc_sq_85dps'][:8]}"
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
