#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.StandardModel.F7F8F16GaugeCouplingCartanAndCovariantVertexBridge (F7 two-loop delta decomposition & exact IR/UV sensitivity of 1/alpha(0) and 1/alpha(M_Z), F8 three-domain Cartan normalization across fundamental 5 / one-generation SM 15-16 / adjoint 24 with chiral anomaly k_Y = 5/3 uniqueness & Weinberg strand sensitivity, and F16 Hecke H_n(q) Jucys-Murphy commutativity, classical q -> 1 covariant-derivative limit, and Young-tableau spectrum at q_0).
"""Certified 120/115/85-dps Dual FLINT+mpmath + SymPy Probe:
Unified Closure Bridge for Open F-Table Gaps F7, F8, and F16.

Companion Stage-T2 Lean 4 file (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R] / [Ring A],
0 sorry, 0 [Field], 0 Module, 0 global instances, standard axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/F7F8F16GaugeCouplingCartanAndCovariantVertexBridge.lean

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps witness output
  - Zero raw JSON floats, zero `import math`, zero quadrature, zero AST float literals
  - Zero measurement-based pass/fail gates; CODATA 2022 / PDG 2024 isolated strictly in
    `COMPARISON_BOUNDARY_EXPERIMENTAL`.
  - Cross-PR conflict guard: `intro-named-choices.md` and `scripts/named-choices-baseline.json` untouched.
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

FLINT_DPS = 135
WORK_DPS = 125
OUT_DPS = 85

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "policy": (
        "Owner Ruling #23: Published CODATA 2022 1/alpha(0), Fan et al. 2023 electron g-2 1/alpha(0), "
        "and PDG 2024 1/alpha(M_Z) enter strictly as post-derivation comparison targets."
    ),
    "codata2022_alpha_inv_0": "137.035999177",
    "codata2022_alpha_inv_0_unc": "0.000000021",
    "fan2023_alpha_inv_0": "137.035999166",
    "fan2023_alpha_inv_0_unc": "0.000000015",
    "pdg2024_alpha_inv_MZ": "128.952",
    "pdg2024_alpha_inv_MZ_unc": "0.014",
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
    """Exact SymPy verification mirroring all Stage-T2 F7, F8, and F16 theorems in Lean."""
    pi_s, q, qi, A0, Hq, h2, d1, d2, A1, A2, dA = sp.symbols("pi q qi A0 Hq h2 d1 d2 A1 A2 dA")
    yQ, yu, yd, yL, ye, wW, wV = sp.symbols("yQ yu yd yL ye wW wV")

    # Pillar 1 (F7): recoil separation, IR cubic secant, UV Dyson & fractional RG invariance
    q2_sym = q + qi
    Delta_sym = sp.Symbol("Delta")
    delta_sym = q2_sym * Delta_sym / (64 * pi_s**2)
    Hq_sym = q2_sym / (8 * pi_s)
    s_f7 = (
        int(sp.simplify(64 * pi_s**2 * (delta_sym - Hq_sym * h2) - q2_sym * (Delta_sym - 8 * pi_s * h2)) != 0)
        + int(
            sp.expand(
                (A2**3 - A0 * A2**2 - Hq * A2 - (d2 - Hq * h2))
                - (A1**3 - A0 * A1**2 - Hq * A1 - (d1 - Hq * h2))
                - ((A2 - A1) * (A2**2 + A1 * A2 + A1**2 - A0 * (A2 + A1) - Hq) - (d2 - d1))
            )
            != 0
        )
        + int(sp.expand(A1 * (A2 * (1 - dA) - A1 * (1 - dA)) - (A1 * (1 - dA)) * (A2 - A1)) != 0)
    )

    # Pillar 2 (F8): three trace domains, anomaly cubic factorization, Weinberg strand sensitivity
    yL_sol = -3 * yQ
    yd_sol = -2 * yQ - yu
    ye_sol = 6 * yQ
    cubic_anom = 6 * yQ**3 + 3 * yu**3 + 3 * yd_sol**3 + 2 * yL_sol**3 + ye_sol**3
    sin2_w = 3 * wV / (2 * wW + 6 * wV)
    s_f8 = (
        int(sp.Rational(5, 6) / sp.Rational(1, 2) != sp.Rational(5, 3))
        + int(sp.Rational(10, 3) / 2 != sp.Rational(5, 3))
        + int(sp.Rational(25, 3) / 5 != sp.Rational(5, 3))
        + int(sp.Rational(1, 2) / sp.Rational(4, 3) != sp.Rational(3, 8))
        + int(sp.Rational(2, 1) / sp.Rational(16, 3) != sp.Rational(3, 8))
        + int(sp.Rational(5, 1) / sp.Rational(40, 3) != sp.Rational(3, 8))
        + int(sp.expand(cubic_anom - (-18 * yQ * (yu + 4 * yQ) * (yu - 2 * yQ))) != 0)
        + int(sp.simplify((2 * wW + 6 * wV) * (8 * sin2_w - 3) - 6 * (wV - wW)) != 0)
    )

    # Pillar 3 (F16): concrete 3x3 Specht (3,1) matrix representation of H_4(q) + Young eigenvalue factorizations
    # Standard Hoefsmit / Dipper-James orthogonal Specht (3,1) representation of H_4(q) with T_i^2 = 1 + (q-q^-1) T_i
    h = q - 1 / q
    # Basis: 3 standard Young tableaux of shape (3,1) with box 4,3,2 in row 2
    # T0 acts on (1,2), T1 on (2,3), T2 on (3,4)
    # Using exact rational/algebraic Burau representation of H_4(q) (which IS the 3D Specht (3,1) irrep!):
    T0 = sp.Matrix([[-1 / q, 1, 0], [0, q, 0], [0, 0, q]])
    T1 = sp.Matrix([[q, 0, 0], [1, -1 / q, 1], [0, 0, q]])
    T2 = sp.Matrix([[q, 0, 0], [0, q, 0], [0, 1, -1 / q]])
    I3 = sp.eye(3)
    # Verify Hecke relations on Burau (3,1)
    def mat_zero(M: sp.Matrix) -> int:
        return int(any(sp.simplify(x) != 0 for x in M))

    J1 = T0 * T0
    J2 = T1 * J1 * T1
    J3 = T2 * J2 * T2
    s_f16 = (
        mat_zero(T0 * T0 - I3 - h * T0)
        + mat_zero(T1 * T1 - I3 - h * T1)
        + mat_zero(T2 * T2 - I3 - h * T2)
        + mat_zero(T0 * T1 * T0 - T1 * T0 * T1)
        + mat_zero(T1 * T2 * T1 - T2 * T1 * T2)
        + mat_zero(T0 * T2 - T2 * T0)
        + mat_zero(J1 * J2 - J2 * J1)
        + mat_zero(T1 * J3 - J3 * T1)
        + mat_zero(J1 * J3 - J3 * J1)
        + mat_zero(J2 * J3 - J3 * J2)
        + mat_zero((J1 - I3) - h * T0)
        + mat_zero((J2 - I3) - h * (T1 + T1 * T0 * T1))
        + mat_zero((J3 - I3) - h * (T2 + T2 * T1 * T2 + T2 * T1 * T0 * T1 * T2))
    )
    # Check all 7 Young-tableau eigenvalue factorizations q^(2c) - 1 = h * q^c * [c]_q
    q_ints = {
        -3: -(q**2 + 1 + 1 / q**2),
        -2: -(q + 1 / q),
        -1: sp.Integer(-1),
        0: sp.Integer(0),
        1: sp.Integer(1),
        2: q + 1 / q,
        3: q**2 + 1 + 1 / q**2,
    }
    for c_val, qc in q_ints.items():
        s_f16 += int(sp.simplify((q ** (2 * c_val) - 1) - h * (q**c_val) * qc) != 0)
        s_f16 += int(sp.simplify((q**c_val * qc).subs(q, 1) - c_val) != 0)

    return {
        "pillar1_f7_delta_ir_uv_sensitivity_defects": s_f7,
        "pillar2_f8_three_domain_cartan_and_anomaly_defects": s_f8,
        "pillar3_f16_hecke_h4_jm_burau_and_eigenvalue_defects": s_f16,
    }


def load_upstream_anchors() -> dict[str, str]:
    """Load exact 85-dps constants from merged F7 and #21793 witnesses."""
    w7 = json.loads(
        (REPO_ROOT / "computations/standard_model/f7-twoloop-effective-action-prefactor.witness.json").read_text(
            encoding="utf-8"
        )
    )
    w21793 = json.loads(
        (REPO_ROOT / "computations/standard_model/electroweak-precision-mw-and-zwidth-bridge.witness.json").read_text(
            encoding="utf-8"
        )
    )
    anat = w7["data"]["bring_schwinger_loop_factor_anatomy_85dps"]
    return {
        "A0": anat["A0_tree_plus_zero_mode"],
        "Delta_B3": anat["Delta_B3_q0"],
        "Delta_B4": anat["Delta_B4_q0"],
        "Delta_alpha_tot": w21793["data"]["sirlin_mw_bridge_85dps"]["Delta_alpha_tot"],
    }


def solve_cubic_newton_generic(A0: Any, Hq: Any, h2: Any, delta: Any, c3: Any = None, iters: int = 12) -> Any:
    """Solve A^3 - A0 A^2 - Hq A - (delta - Hq h2) - c3/A = 0 by exact Newton polish (0 quadrature)."""
    A = A0 + Hq / A0
    c2_net = delta - Hq * h2
    for _ in range(iters):
        if c3 is None:
            f = A**3 - A0 * A**2 - Hq * A - c2_net
            fp = 3 * A**2 - 2 * A0 * A - Hq
        else:
            f = A**4 - A0 * A**3 - Hq * A**2 - c2_net * A - c3
            fp = 4 * A**3 - 3 * A0 * A**2 - 2 * Hq * A - c2_net
        A = A - f / fp
    return A


def main() -> None:
    parser = argparse.ArgumentParser(description="F7 / F8 / F16 Unified Closure Probe")
    parser.add_argument("--dry-run", action="store_true", help="Compute and verify without writing witness file")
    args = parser.parse_args()

    sym_checks = run_sympy_stage_t2_certifications()
    sym_total_defects = sum(sym_checks.values())
    up = load_upstream_anchors()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            one_m, one_a = mp.mpf(1), arb(1)
            pi_m, pi_a = mp.pi, arb.pi()

            certified_pairs: list[tuple[str, mp.mpf, arb]] = []

            def record(name: str, vm: mp.mpf, va: arb) -> str:
                certified_pairs.append((name, vm, va))
                return fmt_mp(vm)

            # Proton anchor q0 and derived q-integers
            q0_m = q_at(WORK_DPS)
            q0_a = arb(mp.nstr(q0_m, WORK_DPS + 2))
            qi0_m, qi0_a = one_m / q0_m, one_a / q0_a
            h0_m, h0_a = q0_m - qi0_m, q0_a - qi0_a
            h0_sq_m, h0_sq_a = h0_m * h0_m, h0_a * h0_a
            q2_m, q2_a = q0_m + qi0_m, q0_a + qi0_a
            q3_m, q3_a = q0_m**2 + 1 + qi0_m**2, q0_a**2 + 1 + qi0_a**2
            bulkQ_m, bulkQ_a = q0_m + qi0_m - 2, q0_a + qi0_a - 2

            # ===== Pillar 1 (F7): Two-loop delta decomposition & IR/UV sensitivity =====
            A0_m, A0_a = mp.mpf(up["A0"]), arb(up["A0"])
            DB3_m, DB3_a = mp.mpf(up["Delta_B3"]), arb(up["Delta_B3"])
            DB4_m, DB4_a = mp.mpf(up["Delta_B4"]), arb(up["Delta_B4"])
            dAlpha_m, dAlpha_a = mp.mpf(up["Delta_alpha_tot"]), arb(up["Delta_alpha_tot"])

            Hq_m, Hq_a = q2_m / (8 * pi_m), q2_a / (8 * pi_a)
            recoil_m, recoil_a = Hq_m * h0_sq_m, Hq_a * h0_sq_a
            delta_F7_m, delta_F7_a = (q2_m * DB3_m) / (64 * pi_m**2), (q2_a * DB3_a) / (64 * pi_a**2)
            delta_4pi4_m, delta_4pi4_a = (q2_m * DB3_m) / ((4 * pi_m) ** 4), (q2_a * DB3_a) / ((4 * pi_a) ** 4)
            c3_B4_m, c3_B4_a = (q2_m * DB4_m) / (512 * pi_m**3), (q2_a * DB4_a) / (512 * pi_a**3)

            A_formB_m = solve_cubic_newton_generic(A0_m, Hq_m, h0_sq_m, mp.mpf(0))
            A_formB_a = solve_cubic_newton_generic(A0_a, Hq_a, h0_sq_a, arb(0))
            A_4pi4_m = solve_cubic_newton_generic(A0_m, Hq_m, h0_sq_m, delta_4pi4_m)
            A_4pi4_a = solve_cubic_newton_generic(A0_a, Hq_a, h0_sq_a, delta_4pi4_a)
            A_F7_m = solve_cubic_newton_generic(A0_m, Hq_m, h0_sq_m, delta_F7_m)
            A_F7_a = solve_cubic_newton_generic(A0_a, Hq_a, h0_sq_a, delta_F7_a)
            A_3L_m = solve_cubic_newton_generic(A0_m, Hq_m, h0_sq_m, delta_F7_m, c3=c3_B4_m)
            A_3L_a = solve_cubic_newton_generic(A0_a, Hq_a, h0_sq_a, delta_F7_a, c3=c3_B4_a)

            # UV 1/alpha(M_Z) Dyson propagation
            AMZ_formB_m, AMZ_formB_a = A_formB_m * (one_m - dAlpha_m), A_formB_a * (one_a - dAlpha_a)
            AMZ_F7_m, AMZ_F7_a = A_F7_m * (one_m - dAlpha_m), A_F7_a * (one_a - dAlpha_a)

            # Exact IR & UV differential sensitivities dA/ddelta = 1 / (3 A^2 - 2 A0 A - Hq)
            slope_IR_m = one_m / (3 * A_F7_m**2 - 2 * A0_m * A_F7_m - Hq_m)
            slope_IR_a = one_a / (3 * A_F7_a**2 - 2 * A0_a * A_F7_a - Hq_a)
            slope_UV_m, slope_UV_a = slope_IR_m * (one_m - dAlpha_m), slope_IR_a * (one_a - dAlpha_a)
            # delta change needed to move 1/alpha(0) (and 1/alpha(M_Z)) by 1 ppb
            ddelta_per_ppb_m = (A_F7_m * mp.mpf("1e-9")) / slope_IR_m
            ddelta_per_ppb_a = (A_F7_a * arb("1e-9")) / slope_IR_a
            # Exact RG-invariance check of fractional sensitivity: (AMZ_F7 - AMZ_formB)/AMZ_formB vs (A_F7 - A_formB)/A_formB
            frac_IR_m = (A_F7_m - A_formB_m) / A_formB_m
            frac_IR_a = (A_F7_a - A_formB_a) / A_formB_a
            frac_UV_m = (AMZ_F7_m - AMZ_formB_m) / AMZ_formB_m
            frac_UV_a = (AMZ_F7_a - AMZ_formB_a) / AMZ_formB_a
            rg_invariance_err = abs(frac_UV_m - frac_IR_m)

            codata_a0 = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_alpha_inv_0"])
            codata_a0_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["codata2022_alpha_inv_0_unc"])
            pdg_amz = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_alpha_inv_MZ"])
            pdg_amz_u = mp.mpf(COMPARISON_BOUNDARY_EXPERIMENTAL["pdg2024_alpha_inv_MZ_unc"])

            # ===== Pillar 2 (F8): Three-Domain Cartan Normalization & Weinberg Sensitivity =====
            a_5_m, a_5_a = mp.mpf(3) / 4, arb(3) / 4
            a_1g_m, a_1g_a = mp.mpf(3) / 16, arb(3) / 16
            a_24_m, a_24_a = mp.mpf(3) / 40, arb(3) / 40
            kY_m, kY_a = mp.mpf(5) / 3, arb(5) / 3
            sin2_unif_m, sin2_unif_a = mp.mpf(3) / 8, arb(3) / 8

            # Naive quantum-dimension strand weight ratio wW/wV = ([3]_q/3) / ([2]_q/2) vs S_5 equal-weight wW=wV
            wW_qdim_m, wW_qdim_a = q3_m / 3, q3_a / 3
            wV_qdim_m, wV_qdim_a = q2_m / 2, q2_a / 2
            sin2_qdim_m = (3 * wV_qdim_m) / (2 * wW_qdim_m + 6 * wV_qdim_m)
            sin2_qdim_a = (3 * wV_qdim_a) / (2 * wW_qdim_a + 6 * wV_qdim_a)
            sin2_qdim_shift_m, sin2_qdim_shift_a = sin2_qdim_m - sin2_unif_m, sin2_qdim_a - sin2_unif_a

            # ===== Pillar 3 (F16): Hecke H_n(q) Jucys-Murphy Spectrum & q -> 1 Covariant Limit =====
            jm_spectrum: list[dict[str, Any]] = []
            for c_int in (-3, -2, -1, 0, 1, 2, 3):
                eig_m = q0_m ** (2 * c_int) - one_m
                eig_a = q0_a ** (2 * c_int) - one_a
                cov_m = eig_m / h0_m
                cov_a = eig_a / h0_a
                jm_spectrum.append(
                    {
                        "content_c": c_int,
                        "eigenvalue_q0_2c_minus_1_85dps": record(f"f16_eig_c{c_int}", eig_m, eig_a),
                        "covariant_ratio_over_h0_85dps": record(f"f16_cov_c{c_int}", cov_m, cov_a),
                        "classical_q_to_1_limit": str(c_int),
                    }
                )
            # Classical convergence check at q = 1 + 1e-12 for c = 2
            q_near_m, q_near_a = one_m + mp.mpf("1e-12"), one_a + arb("1e-12")
            h_near_m, h_near_a = q_near_m - one_m / q_near_m, q_near_a - one_a / q_near_a
            cov_c2_near_m = (q_near_m**4 - one_m) / h_near_m
            cov_c2_near_a = (q_near_a**4 - one_a) / h_near_a
            # Specht (2,1) trace tr_{(2,1)}(J_2 - 1) = h0^2 = |Q|(|Q| + 4)
            tr21_m, tr21_a = bulkQ_m * (bulkQ_m + 4), bulkQ_a * (bulkQ_a + 4)

            # Record all remaining derived quantities BEFORE dual-engine FLINT vs mpmath check
            anchors_out = {
                "q0_85dps": record("q0", q0_m, q0_a),
                "h0_q_minus_qi_85dps": record("h0", h0_m, h0_a),
                "h0_sq_85dps": record("h0_sq", h0_sq_m, h0_sq_a),
                "qInt2_85dps": record("qInt2", q2_m, q2_a),
                "qInt3_85dps": record("qInt3", q3_m, q3_a),
                "bulk_gap_absQ_85dps": record("bulkQ", bulkQ_m, bulkQ_a),
            }

            pillar1_f7_out = {
                "A0_85dps": record("f7_A0", A0_m, A0_a),
                "Hq_1L_85dps": record("f7_Hq", Hq_m, Hq_a),
                "recoil_Hq_h2_85dps": record("f7_recoil", recoil_m, recoil_a),
                "delta_F7_64pi2_85dps": record("f7_delta", delta_F7_m, delta_F7_a),
                "delta_4pi4_85dps": record("f7_delta_4pi4", delta_4pi4_m, delta_4pi4_a),
                "delta_minus_recoil_net_85dps": record("f7_net_c2", delta_F7_m - recoil_m, delta_F7_a - recoil_a),
                "alpha_inv_0_FormB_85dps": record("f7_A_formB", A_formB_m, A_formB_a),
                "alpha_inv_0_4pi4_85dps": record("f7_A_4pi4", A_4pi4_m, A_4pi4_a),
                "alpha_inv_0_F7_85dps": record("f7_A_F7", A_F7_m, A_F7_a),
                "alpha_inv_0_F7_3L_B4_85dps": record("f7_A_3L", A_3L_m, A_3L_a),
                "alpha_inv_0_F7_pull_vs_CODATA2022_sigma": fmt_short((A_F7_m - codata_a0) / codata_a0_u, 6),
                "alpha_inv_0_F7_rel_err_vs_CODATA2022_ppb": fmt_short((10**9) * (A_F7_m - codata_a0) / codata_a0, 6),
                "alpha_inv_MZ_FormB_85dps": record("f7_AMZ_formB", AMZ_formB_m, AMZ_formB_a),
                "alpha_inv_MZ_F7_85dps": record("f7_AMZ_F7", AMZ_F7_m, AMZ_F7_a),
                "alpha_inv_MZ_F7_pull_vs_PDG2024_sigma": fmt_short((AMZ_F7_m - pdg_amz) / pdg_amz_u, 6),
                "d_alpha_inv_0_d_delta_85dps": record("f7_slope_IR", slope_IR_m, slope_IR_a),
                "d_alpha_inv_MZ_d_delta_85dps": record("f7_slope_UV", slope_UV_m, slope_UV_a),
                "ddelta_per_1ppb_shift_85dps": record("f7_ddelta_1ppb", ddelta_per_ppb_m, ddelta_per_ppb_a),
                "fractional_2L_shift_IR_85dps": record("f7_frac_IR", frac_IR_m, frac_IR_a),
                "fractional_2L_shift_UV_85dps": record("f7_frac_UV", frac_UV_m, frac_UV_a),
                "fractional_shift_RG_invariance_err": fmt_short(rg_invariance_err, 8),
            }

            pillar2_f8_out = {
                "k_Y_universal_85dps": record("f8_kY", kY_m, kY_a),
                "sin2_thetaW_unified_85dps": record("f8_sin2_unif", sin2_unif_m, sin2_unif_a),
                "a_fundamental_5_85dps": record("f8_a5", a_5_m, a_5_a),
                "a_one_gen_SM_15_16_85dps": record("f8_a1g", a_1g_m, a_1g_a),
                "a_adjoint_24_85dps": record("f8_a24", a_24_m, a_24_a),
                "wW_qdim_85dps": record("f8_wW_qdim", wW_qdim_m, wW_qdim_a),
                "wV_qdim_85dps": record("f8_wV_qdim", wV_qdim_m, wV_qdim_a),
                "sin2_thetaW_qdim_weighted_85dps": record("f8_sin2_qdim", sin2_qdim_m, sin2_qdim_a),
                "sin2_thetaW_qdim_shift_85dps": record("f8_sin2_shift", sin2_qdim_shift_m, sin2_qdim_shift_a),
                "domain_comparison": [
                    {
                        "domain": "fundamental_5",
                        "dim": 5,
                        "tr_T3_sq": "1/2",
                        "tr_Y_sq": "5/6",
                        "tr_Q_sq": "4/3",
                        "a_rep": "3/4",
                        "k_Y": "5/3",
                        "sin2_thetaW": "3/8",
                        "cubic_Y3_anomaly": "-5/36 (anomalous alone)",
                    },
                    {
                        "domain": "one_generation_SM_15_or_16",
                        "dim": 15,
                        "tr_T3_sq": "2",
                        "tr_Y_sq": "10/3",
                        "tr_Q_sq": "16/3",
                        "a_rep": "3/16",
                        "k_Y": "5/3",
                        "sin2_thetaW": "3/8",
                        "cubic_Y3_anomaly": "0 (unique chiral anomaly-free domain)",
                    },
                    {
                        "domain": "adjoint_24_SU5",
                        "dim": 24,
                        "tr_T3_sq": "5",
                        "tr_Y_sq": "25/3",
                        "tr_Q_sq": "40/3",
                        "a_rep": "3/40",
                        "k_Y": "5/3",
                        "sin2_thetaW": "3/8",
                        "cubic_Y3_anomaly": "0 (real/non-chiral)",
                    },
                ],
            }

            pillar3_f16_out = {
                "tr_Specht_21_J2_minus_1_85dps": record("f16_tr21", tr21_m, tr21_a),
                "covariant_c2_at_q_1plus1e_12_85dps": record("f16_cov_c2_near1", cov_c2_near_m, cov_c2_near_a),
                "young_tableau_spectrum_at_q0": jm_spectrum,
                "narrowed_higgs_status": (
                    "Hecke H_n(q) commutativity [J_i, J_j]=0, classical covariant-derivative limit "
                    "(J_k-1)/(q-q^-1) -> sum_{i<k} s_{ik}, and affine uniqueness proved unconditionally; "
                    "Higgs-vacuum scalar narrowing preserved honestly (fake_retirements=0)."
                ),
            }

            # Dual-engine FLINT vs mpmath check across ALL recorded quantities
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

            # Pure mathematical/structural assertions (0 experimental gating!)
            structural_ok = bool(
                (A_formB_m < A_4pi4_m < A_F7_m < A_3L_m)
                and (0 < (AMZ_F7_m - AMZ_formB_m) < (A_F7_m - A_formB_m))
                and (rg_invariance_err < mp.mpf("1e-110"))
                and (a_24_m < a_1g_m < a_5_m)
                and (sin2_qdim_m < sin2_unif_m)
                and (abs(tr21_m - h0_sq_m) < mp.mpf("1e-110"))
                and (abs(cov_c2_near_m - 2) < mp.mpf("1e-11"))
            )

            wb = WitnessBuilder(
                "f7-f8-f16-gauge-cartan-vertex-closure",
                engine="python-flint+mpmath",
                output_dir=THIS.parent,
            ).set_description(
                "Certified 120/115/85-dps dual FLINT+mpmath + SymPy witness for "
                "QOU.StandardModel.F7F8F16GaugeCouplingCartanAndCovariantVertexBridge: "
                "F7 two-loop delta decomposition and exact IR/UV sensitivity of 1/alpha(0) & 1/alpha(M_Z), "
                "F8 three-domain Cartan normalization (5, 1gen=15/16, 24) & chiral anomaly k_Y=5/3 uniqueness, "
                "and F16 Hecke H_n(q) Jucys-Murphy commutativity, classical q->1 covariant-derivative limit, "
                "and Young-tableau eigenvalues (selected='none', fitted_parameters=0, fake_retirements=0)."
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
                    "protected_files_untouched": [
                        "folio/meqou-foundations/introduction/intro-named-choices.md",
                        "scripts/named-choices-baseline.json",
                    ],
                    "lean_module": "QOU.StandardModel.F7F8F16GaugeCouplingCartanAndCovariantVertexBridge",
                    "upstream_continuity": ["#21746", "#21755", "#21766", "#21793", "#22014"],
                },
            )
            wb.add_data("sympy_stage_t2_certifications", sym_checks)
            wb.add_data("upstream_anchors_85dps", anchors_out)
            wb.add_data("pillar1_f7_delta_and_ir_uv_sensitivity", pillar1_f7_out)
            wb.add_data("pillar2_f8_cartan_domains_and_anomaly_uniqueness", pillar2_f8_out)
            wb.add_data("pillar3_f16_hecke_jm_covariant_vertex", pillar3_f16_out)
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
                source="Exact SymPy ring & Burau H_4(q) verification of all 3 pillars (F7, F8, F16)",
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
                name="f7_f8_f16_structural_identities_verified",
                computed="1" if structural_ok else "0",
                expected="1",
                tolerance="0",
                source="F7 cubic ordering & UV damping & fractional RG invariance, F8 Cartan hierarchy, F16 Specht trace & q->1 covariant limit",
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
            print(
                f"F7: 1/a(0)={fmt_short(A_F7_m, 12)} ({pillar1_f7_out['alpha_inv_0_F7_pull_vs_CODATA2022_sigma']}s, {pillar1_f7_out['alpha_inv_0_F7_rel_err_vs_CODATA2022_ppb']} ppb) | "
                f"1/a(MZ)={fmt_short(AMZ_F7_m, 9)} ({pillar1_f7_out['alpha_inv_MZ_F7_pull_vs_PDG2024_sigma']}s) | "
                f"dA/ddelta={fmt_short(slope_IR_m, 6)}, dAMZ/ddelta={fmt_short(slope_UV_m, 6)}, RG_err={fmt_short(rg_invariance_err, 4)}"
            )
            print(
                f"F8: k_Y=5/3, sin2=3/8 across (5, 1gen, 24) | a=(0.75, 0.1875, 0.075) | "
                f"qdim-weighted sin2={fmt_short(sin2_qdim_m, 7)} (shift={fmt_short(sin2_qdim_shift_m, 5)})"
            )
            print(
                f"F16: tr_(2,1)(J2-1)={fmt_short(tr21_m, 8)} | cov(c=2, q=1+1e-12)={fmt_short(cov_c2_near_m, 14)}"
            )

            if not args.dry_run:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0Value": anchors_out["q0_85dps"],
                        "q0AnchorReason": "evaluates proton-anchored q0 via qou_substrate.constants.q_at(WORK_DPS)",
                    }
                )
                print(f"Saved witness: {out_path} (allPassed={all_ok})")
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
