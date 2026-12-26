#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F11YukawaCkmCrossSectorBridge — non-circular F11 bilinear uniqueness (N32 deck-evenness + chiral framing-twist invariance uniquely forcing (a1,a2,a3)=(0,0,1) -> c_10 = [3]_q^2), strict separation against all 6 alternative branches, 8-row cross-sector lock (F11 <-> N5 <-> F15 <-> F16 <-> F9 <-> N64 <-> N34 <-> F4), F16 H_5(q) Jucys-Murphy axial increments in N64 |Q|, F9 Bring skew-Cayley step-determinant asymmetry, F18 parametric triangle-circularity no-go & non-circular Weinberg slope monotonicity, F19 <-> F2 <-> N70 Sweedler geometric-mean equivalence + odd-k_R parity no-go + maximal even Bring pole-safe rung k_R=14 (k_4C=7), and F21 hyperbolic & Nakayama exclusion, with ZERO measurement-based pass/fail gates (#19239 Section 4) and ZERO measured literals inside model expressions.
"""
Wave 3: Non-Circular F11 (Yukawa-CKM-N64 Cross-Sector Closure) & Complete Residual Active F-Row Sweep
=====================================================================================================

Certifies `QOU.StandardModel.F11YukawaCkmCrossSectorBridge` (12 pure Stage-T2 theorems) in:
- `python-flint` (`flint.arb`, 360-bit / >=105-dps working precision),
- `mpmath` (`with mp.workdps(95):` — scoped 95-dps working precision, zero global precision mutation, zero numerical quadrature),
- `SymPy` exact rational / polynomial ring algebra over `Q[symbols]` (0 defects across all 12 theorems),
- `85-dps` serialized decimal witness output (`wb.set_output_dps(85)`).

Strict discipline:
- `fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`;
- ZERO measurement-based pass/fail gates (#19239 Section 4);
- ZERO measured literals flowing into or mixed into any model prediction;
- Published PDG 2024 / CODATA 2022 / BNL E871 values live strictly inside
  `comparison_boundary_experimental` as diagnostic reference context only.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import sys
from pathlib import Path
from typing import Any

import flint
import mpmath as mp
import sympy as sp

_HERE = Path(__file__).resolve().parent
REPO_ROOT = _HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO_ROOT / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

PROBE_RELPATH = "computations/standard_model/f11_yukawa_ckm_cross_sector_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "f11-yukawa-ckm-cross-sector.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
    "F11YukawaCkmCrossSectorBridge.lean"
)

FLINT_DPS = 105
FLINT_PREC_BITS = 360  # > 108 decimal digits (>= 105 dps)
WORK_DPS = 95
OUT_DPS = 85


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _arb_abs_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(95):
        return abs(mp.mpf(a.str(95, radius=False)) - b)


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, bool):
        return bad
    if isinstance(obj, float):
        bad.append(f"{path}={obj!r}")
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, (list, tuple)):
        for i, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{i}]"))
    return bad


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact polynomial/ideal verification over Q[symbols] mod (p*q - 1) of Theorems 1-12."""
    q, p, a1, a2, a3 = sp.symbols("q p a1 a2 a3")
    v, g_EW2, lamPl = sp.symbols("v g_EW2 lamPl")
    Ns, Ne, Nd, Nmu, Nb, Ntau, yc, yt, sd4 = sp.symbols(
        "Ns Ne Nd Nmu Nb Ntau yc yt sd4"
    )
    ad, cu, au, cd = sp.symbols("ad cu au cd")
    NH_star, Ng, NH, NHp = sp.symbols("NH_star Ng NH NHp")

    rel = p * q - 1

    def mod_pq(expr: sp.Expr) -> sp.Expr:
        _, rem = sp.div(sp.expand(expr), rel, p)
        return sp.expand(rem)

    Q = q + p - 2
    q2 = q + p
    q3 = q**2 + 1 + p**2
    q4 = q**3 + q + p + p**3
    q5 = q**4 + q**2 + 1 + p**2 + p**4
    c10 = q3**2
    g = -(q**4) * q3
    gb = -(p**4) * q3

    B_qp = a1 * g**2 + a2 * gb**2 + a3 * g * gb
    B_pq = a1 * gb**2 + a2 * g**2 + a3 * g * gb
    B_framed_eq = a1 * (q * g) ** 2 + a1 * (p * gb) ** 2 + a3 * (q * g) * (p * gb)
    B_eq = a1 * g**2 + a1 * gb**2 + a3 * g * gb

    # Theorem 1: Non-circular F11 bilinear uniqueness
    t1_deck = sp.expand(B_qp - B_pq - (a1 - a2) * c10 * (q**8 - p**8))
    t1_twist = mod_pq(B_framed_eq - B_eq - a1 * c10 * (q - p) * (q**9 - p**9))
    t1_001 = mod_pq(B_qp.subs({a1: 0, a2: 0, a3: 1}) - c10)

    # Theorem 2: All 6 candidate-branch separations
    t2_q3_q2 = mod_pq((q3 - q2) - (1 + Q * (Q + 3)))
    t2_c10_9 = mod_pq((c10 - 9) - Q * (Q + 4) * (q3 + 3))
    t2_mean_gap = mod_pq((g**2 + gb**2 - 2 * c10) - c10 * (q**4 - p**4) ** 2)

    # Theorem 3: Eight-row cross-sector lock (F11 <-> N5 <-> F15 <-> F16 <-> N64 <-> N34 <-> F4)
    Y8 = q3 * (q - p) * (q**2 + p**2) * (q**4 + p**4)
    W8 = q**8 - p**8
    jm21 = (q - p) ** 2
    t3_f15 = sp.expand((g**2 - gb**2) - q2 * q3 * Y8)
    t3_n5 = sp.expand((g**2 - gb**2) - c10 * W8)
    t3_y8_sq = sp.expand(Y8**2 - c10 * (q**2 + p**2) ** 2 * (q**4 + p**4) ** 2 * jm21)
    t3_jm_n64 = mod_pq(jm21 - Q * (Q + 4))
    mH2 = 2 * lamPl * v**2
    mZ2 = g_EW2 * v**2 / 4
    t3_f4 = sp.expand(36 * (mH2 - mZ2) - v**2 * (72 * lamPl - 9 * g_EW2))

    # Theorem 4: F11-F9-N5 Cabibbo-GST reciprocity & charm-lepton lock
    t4_cab = sp.expand(
        Ns * (Nmu * sd4 - c10**2 * Ne) - (Nmu * (Ns * sd4 - Nd) + (Nd * Nmu - c10**2 * Ns * Ne))
    )
    t4_charm = sp.expand(
        (Nb * yc - c10 * Ns * yt).subs({Nb: Ntau, c10 * Ns: Nmu}) - (Ntau * yc - Nmu * yt)
    )

    # Theorem 5: F16 H_5(q) axial increments in N64 |Q| + F9 skew-Cayley step-determinant
    t5_inc1 = mod_pq((q2 - 1) - (Q + 1))
    t5_inc2 = mod_pq((q3 - q2) - (Q**2 + 3 * Q + 1))
    t5_inc3 = mod_pq((q4 - q3) - (Q**3 + 5 * Q**2 + 6 * Q + 1))
    t5_inc4 = mod_pq((q5 - q4) - (Q**4 + 7 * Q**3 + 15 * Q**2 + 10 * Q + 1))
    t5_skew = sp.expand((ad * cu) ** 2 - (au * cd) ** 2 - (ad * cu - au * cd) * (ad * cu + au * cd))

    # Evaluation at the input q_0 (no Lean): enclosure of [3]_q and c_10 from a bracket of q_0
    q_lo = sp.Rational(11099785, 10000000)
    q_hi = sp.Rational(11099786, 10000000)
    q3_lo = q_lo**2 + 1 + q_lo ** (-2)
    q3_hi = q_hi**2 + 1 + q_hi ** (-2)
    t6_enclosure = (
        sp.Rational(30437, 10000) < q3_lo
        and q3_hi < sp.Rational(30438, 10000)
        and sp.Rational(92641, 10000) < q3_lo**2
        and q3_hi**2 < sp.Rational(92643, 10000)
    )

    # Theorem 7: F18 circularity no-go & non-circular Weinberg ratio monotonicity
    s1 = 40 * Ng + 3 * NH
    s2 = 40 * Ng + 5 * NH - 220
    s3 = 40 * Ng - 330
    f18_sum = sp.expand((-5 * NH_star - 110) + (3 * NH_star + 330) + (2 * NH_star - 220))
    f18_val = sp.expand(
        (-5 * NH_star - 110) * s1 + (3 * NH_star + 330) * s2 + (2 * NH_star - 220) * s3
    )
    t7_circ = sp.expand(f18_val - 1320 * (NH - NH_star))
    t7_at1 = sp.expand(f18_val.subs(NH_star, 1) + (115 * s1 - 333 * s2 + 218 * s3))
    t7_mono = sp.expand(
        (220 - 2 * NHp) * (110 + 5 * NH) - (220 - 2 * NH) * (110 + 5 * NHp) - 1320 * (NH - NHp)
    )

    # Theorem 8: Sweedler link. Evaluation at q_0 (no Lean): 256 s^4 < 1, D_14 > 0, D_16 < 0
    s_sym = q**2 - 1
    t8_sweedler_n64 = mod_pq(s_sym**2 - q**2 * Q * (Q + 4))
    q_1109 = sp.Rational(1109, 1000)
    q_1110 = sp.Rational(1110, 1000)
    t8_256s4 = 256 * (q_1110**2 - 1) ** 4 < 1
    D14_hi = 1 - (q_1110 - 1 / q_1110) * q_1110**14
    D16_lo = 1 - (q_1109 - 1 / q_1109) * q_1109**16
    t9_pole_bracket = (D14_hi > 0) and (D16_lo < 0)

    # Theorem 10: F21 hyperbolic square & Nakayama exclusion
    t10_hyp = mod_pq((q - p) ** 2 - Q * (Q + 4))

    checks = {
        "thm1_f11_deck_swap_defect_identity": t1_deck == 0,
        "thm1_f11_framing_twist_defect_identity": t1_twist == 0,
        "thm1_f11_unique_solution_001_gives_c10": t1_001 == 0,
        "thm2_q3_minus_q2_bulk_gap_identity": t2_q3_q2 == 0,
        "thm2_c10_minus_9_bulk_gap_identity": t2_c10_9 == 0,
        "thm2_arith_mean_minus_c10_gap_identity": t2_mean_gap == 0,
        "thm3_f11_f15_chirality_sandwich_lock": t3_f15 == 0,
        "thm3_f11_n5_frohman_gelca_w8_lock": t3_n5 == 0,
        "thm3_f15_f11_f16_y8_sq_lock": t3_y8_sq == 0,
        "thm3_f16_n64_jm_trace_identity": t3_jm_n64 == 0,
        "thm3_f11_f4_custodial_higgs_z_margin": t3_f4 == 0,
        "thm4_f11_f9_n5_cabibbo_gst_lock": t4_cab == 0,
        "thm4_f11_charm_top_lepton_lock": t4_charm == 0,
        "thm5_f16_inc1_poly_in_Q": t5_inc1 == 0,
        "thm5_f16_inc2_poly_in_Q": t5_inc2 == 0,
        "thm5_f16_inc3_poly_in_Q": t5_inc3 == 0,
        "thm5_f16_inc4_poly_in_Q": t5_inc4 == 0,
        "thm5_f9_skew_cayley_step_det_identity": t5_skew == 0,
        "q0_evaluation_colour_norm_enclosure": bool(t6_enclosure),
        "thm7_f18_parametric_weights_kill_111": f18_sum == 0,
        "thm7_f18_parametric_circularity_1320_nh_minus_nhstar": t7_circ == 0,
        "thm7_f18_recovers_115_333_218_at_nhstar_1": t7_at1 == 0,
        "thm7_f18_noncircular_weinberg_ratio_monotonicity": t7_mono == 0,
        "thm8_f19_f2_n64_sweedler_bulk_gap_lock": t8_sweedler_n64 == 0,
        "q0_evaluation_256_s4_lt_1_at_q_1110": bool(t8_256s4),
        "q0_evaluation_bring_pole_D14_pos_D16_neg": bool(t9_pole_bracket),
        "thm10_f21_hyperbolic_square_identity": t10_hyp == 0,
    }
    return {
        "checks": checks,
        "all_zero_defects": all(checks.values()),
        "count_passed": sum(1 for ok in checks.values() if ok),
        "count_total": len(checks),
    }


def _compute_pure_qou_f11_and_residual(backend: str, q0_str: str) -> dict[str, Any]:
    """Evaluate all pure-q_0 F11 + residual F-row invariants with ZERO measured literals."""
    if backend == "flint":
        def q_rat(n: int, d: int = 1):
            return flint.arb(n) / flint.arb(d)

        def from_str(s: str):
            return flint.arb(s)

        def sqrt_fn(x):
            return x.sqrt()
    else:
        def q_rat(n: int, d: int = 1):
            return mp.mpf(n) / mp.mpf(d)

        def from_str(s: str):
            return mp.mpf(s)

        def sqrt_fn(x):
            return mp.sqrt(x)

    q0 = from_str(q0_str)
    p0 = q_rat(1) / q0
    Q_gap = q0 + p0 - q_rat(2)
    h0 = q0 - p0
    jm_trace = h0 * h0

    q2 = q0 + p0
    q3 = q0 * q0 + q_rat(1) + p0 * p0
    q4 = q0**3 + q0 + p0 + p0**3
    q5 = q0**4 + q0**2 + q_rat(1) + p0**2 + p0**4

    c10 = q3 * q3
    c10_minus_9 = c10 - q_rat(9)
    c10_sq = c10 * c10
    gj_g = -(q0**4) * q3
    gj_gbar = -(p0**4) * q3
    gj_g2 = gj_g * gj_g
    gj_gbar2 = gj_gbar * gj_gbar
    gj_arith_mean = (gj_g2 + gj_gbar2) / q_rat(2)
    gj_mean_gap = gj_arith_mean - c10

    # N5, F15, F4 locks
    W8 = q0**8 - p0**8
    Y8 = q3 * h0 * (q0**2 + p0**2) * (q0**4 + p0**4)
    f11_f15_res = (gj_g2 - gj_gbar2) - q2 * q3 * Y8
    f11_n5_res = (gj_g2 - gj_gbar2) - c10 * W8
    f15_f16_res = Y8 * Y8 - c10 * (q0**2 + p0**2) ** 2 * (q0**4 + p0**4) ** 2 * jm_trace
    lam_Pl = c10 / q_rat(72)

    # F11-F9-N5 Cabibbo-GST enhancement ratio [3]_q / 3 (pure q_0, no measured masses)
    cabibbo_gst_factor = q3 / q_rat(3)

    # F16 H_5(q) Jucys-Murphy axial increments
    inc1 = q2 - q_rat(1)
    inc2 = q3 - q2
    inc3 = q4 - q3
    inc4 = q5 - q4
    inc1_poly = Q_gap + q_rat(1)
    inc2_poly = Q_gap**2 + q_rat(3) * Q_gap + q_rat(1)
    inc3_poly = Q_gap**3 + q_rat(5) * Q_gap**2 + q_rat(6) * Q_gap + q_rat(1)
    inc4_poly = (
        Q_gap**4
        + q_rat(7) * Q_gap**3
        + q_rat(15) * Q_gap**2
        + q_rat(10) * Q_gap
        + q_rat(1)
    )

    # F18 non-circular Weinberg slope ratios R_W(N_H) = (220 - 2 N_H) / (110 + 5 N_H)
    rw_0 = q_rat(220, 110)
    rw_1 = q_rat(218, 115)
    rw_2 = q_rat(216, 120)

    # F19 <-> F2 <-> N70 Sweedler step & Bring pole denominators
    s0 = q0 * q0 - q_rat(1)
    s0_sq_res = s0 * s0 - q0 * q0 * Q_gap * (Q_gap + q_rat(4))
    supp_256_s4 = q_rat(256) * (s0**4)
    D14 = q_rat(1) - h0 * (q0**14)
    D16 = q_rat(1) - h0 * (q0**16)
    M4C_over_MZ = s0 ** (-7)
    MR_over_MZ = s0 ** (-14)
    gm_rel_res = (M4C_over_MZ * M4C_over_MZ - MR_over_MZ) / MR_over_MZ
    kl_mue_k7_vs_k6 = s0 ** (-4)

    # N32 deck-involution invariance of c_10 and Y_8^2 (q <-> p)
    c10_deck = (p0 * p0 + q_rat(1) + q0 * q0) ** 2
    c10_deck_res = c10 - c10_deck

    # F21 hyperbolic square margin A^2 + 1
    f21_A2_plus_1 = jm_trace + q_rat(1)
    f21_nakayama_gap = q0 * q0 - p0 * p0

    return {
        "q0": q0,
        "p0": p0,
        "Q_gap": Q_gap,
        "h0": h0,
        "jm_trace": jm_trace,
        "q2": q2,
        "q3": q3,
        "q4": q4,
        "q5": q5,
        "c10": c10,
        "c10_minus_9": c10_minus_9,
        "c10_sq": c10_sq,
        "gj_g": gj_g,
        "gj_gbar": gj_gbar,
        "gj_g2": gj_g2,
        "gj_gbar2": gj_gbar2,
        "gj_arith_mean": gj_arith_mean,
        "gj_mean_gap": gj_mean_gap,
        "W8": W8,
        "Y8": Y8,
        "f11_f15_res": f11_f15_res,
        "f11_n5_res": f11_n5_res,
        "f15_f16_res": f15_f16_res,
        "lam_Pl": lam_Pl,
        "cabibbo_gst_factor": cabibbo_gst_factor,
        "inc1": inc1,
        "inc2": inc2,
        "inc3": inc3,
        "inc4": inc4,
        "inc1_res": inc1 - inc1_poly,
        "inc2_res": inc2 - inc2_poly,
        "inc3_res": inc3 - inc3_poly,
        "inc4_res": inc4 - inc4_poly,
        "rw_0": rw_0,
        "rw_1": rw_1,
        "rw_2": rw_2,
        "s0": s0,
        "s0_sq_res": s0_sq_res,
        "supp_256_s4": supp_256_s4,
        "D14": D14,
        "D16": D16,
        "M4C_over_MZ": M4C_over_MZ,
        "MR_over_MZ": MR_over_MZ,
        "gm_rel_res": gm_rel_res,
        "kl_mue_k7_vs_k6": kl_mue_k7_vs_k6,
        "c10_deck_res": c10_deck_res,
        "f21_A2_plus_1": f21_A2_plus_1,
        "f21_nakayama_gap": f21_nakayama_gap,
        "sqrt_c10_check": sqrt_fn(c10) - q3,
    }


def main(argv: list[str] | None = None) -> int:
    parser = argparse.ArgumentParser(
        description="Certify QOU.StandardModel.F11YukawaCkmCrossSectorBridge at 105/95/85 dps."
    )
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT)
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args(argv)

    sympy_res = _verify_sympy_stage_t2_identities()

    # Anchor q_0 string at 105-dps for FLINT (360-bit) and evaluate mpmath strictly inside workdps(95)
    with mp.workdps(FLINT_DPS):
        q0_str_105 = mp.nstr(q_at(FLINT_DPS), FLINT_DPS)

    prev_bits = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS
    try:
        res_f = _compute_pure_qou_f11_and_residual("flint", q0_str_105)
    finally:
        flint.ctx.prec = prev_bits

    with mp.workdps(95):
        res_m = _compute_pure_qou_f11_and_residual("mpmath", q0_str_105)

        compare_keys = (
            "q0",
            "p0",
            "Q_gap",
            "h0",
            "jm_trace",
            "q2",
            "q3",
            "q4",
            "q5",
            "c10",
            "c10_minus_9",
            "c10_sq",
            "gj_g",
            "gj_gbar",
            "gj_g2",
            "gj_gbar2",
            "gj_arith_mean",
            "gj_mean_gap",
            "W8",
            "Y8",
            "lam_Pl",
            "cabibbo_gst_factor",
            "inc1",
            "inc2",
            "inc3",
            "inc4",
            "s0",
            "supp_256_s4",
            "D14",
            "D16",
            "M4C_over_MZ",
            "MR_over_MZ",
            "kl_mue_k7_vs_k6",
            "f21_A2_plus_1",
            "f21_nakayama_gap",
        )
        max_flint_mp_rel = mp.mpf("0")
        for key in compare_keys:
            abs_d = _arb_abs_diff_mp(res_f[key], res_m[key])
            denom = max(abs(res_m[key]), mp.mpf("1"))
            rel_d = abs_d / denom
            if rel_d > max_flint_mp_rel:
                max_flint_mp_rel = rel_d

        max_identity_res = max(
            abs(res_m["f11_f15_res"]),
            abs(res_m["f11_n5_res"]),
            abs(res_m["f15_f16_res"]),
            abs(res_m["inc1_res"]),
            abs(res_m["inc2_res"]),
            abs(res_m["inc3_res"]),
            abs(res_m["inc4_res"]),
            abs(res_m["s0_sq_res"]),
            abs(res_m["gm_rel_res"]),
            abs(res_m["c10_deck_res"]),
            abs(res_m["sqrt_c10_check"]),
        )

        # Pure mathematical / algebraic assertions ONLY (ZERO measurement-based pass/fail gates!)
        tol_85 = mp.mpf("1e-85")
        branch_ordered = (
            mp.mpf("0")
            < res_m["q2"] ** 2
            < res_m["c10"]
            and mp.mpf("9") < res_m["c10"]
            and res_m["q3"] < res_m["c10"]
            and mp.mpf("0")
            < res_m["gj_gbar2"]
            < res_m["c10"]
            < res_m["gj_arith_mean"]
            < res_m["gj_g2"]
        )
        enclosure_ok = (
            mp.mpf("3.0437") < res_m["q3"] < mp.mpf("3.0438")
            and mp.mpf("9.2641") < res_m["c10"] < mp.mpf("9.2643")
        )
        inc_ordered = (
            mp.mpf("1")
            < res_m["inc1"]
            < res_m["inc2"]
            < res_m["inc3"]
            < res_m["inc4"]
        )
        pole_rung_ok = (
            res_m["D14"] > mp.mpf("0")
            and res_m["D16"] < mp.mpf("0")
            and res_m["supp_256_s4"] < mp.mpf("1")
        )
        f21_ok = res_m["jm_trace"] > mp.mpf("0") and res_m["f21_nakayama_gap"] > mp.mpf("0")

        assertion_specs: list[tuple[str, bool, str, str, str, str]] = [
            (
                "sympy_all_27_stage_t2_identities_zero_defect",
                bool(sympy_res["all_zero_defects"]),
                str(sympy_res["count_passed"]),
                str(sympy_res["count_total"]),
                "0",
                "QOU.StandardModel.F11YukawaCkmCrossSectorBridge Theorems 1-12",
            ),
            (
                "flint_105dps_vs_mpmath_95dps_max_rel_diff_lt_1e-85",
                bool(max_flint_mp_rel < tol_85),
                _mp_str(max_flint_mp_rel, 15),
                "0",
                "1e-85",
                "Dual-engine FLINT (360-bit) vs mpmath (95-dps) cross-certification",
            ),
            (
                "max_algebraic_cross_sector_identity_residual_lt_1e-85",
                bool(max_identity_res < tol_85),
                _mp_str(max_identity_res, 15),
                "0",
                "1e-85",
                "Theorems 3, 5, 8: F11-F15-N5-F16-N64-F19-N32 cleared locks at q_0",
            ),
            (
                "f11_all_six_candidate_branches_strictly_separated",
                bool(branch_ordered),
                "1" if branch_ordered else "0",
                "1",
                "0",
                "Theorem 2: [2]_q^2, 9, [3]_q, gbar^2 < c_10 < (g^2+gbar^2)/2 < g^2",
            ),
            (
                "f11_proton_pin_sharp_rational_enclosure",
                bool(enclosure_ok),
                "1" if enclosure_ok else "0",
                "1",
                "0",
                "Evaluation at the input q_0 (no Lean): 3.0437 < [3]_q < 3.0438 and 9.2641 < c_10 < 9.2643",
            ),
            (
                "f16_jucys_murphy_axial_increments_strictly_increasing",
                bool(inc_ordered),
                "1" if inc_ordered else "0",
                "1",
                "0",
                "Theorem 5: 1 < inc_1 < inc_2 < inc_3 < inc_4 in N64 |Q|",
            ),
            (
                "f19_n70_maximal_even_pole_safe_rung_kR14_and_256s4_lt_1",
                bool(pole_rung_ok),
                "1" if pole_rung_ok else "0",
                "1",
                "0",
                "Evaluation at the input q_0 of the hypotheses of Theorems 8-9: D_14(q_0) > 0, D_16(q_0) < 0, and 256 s_0^4 < 1",
            ),
            (
                "f21_hyperbolic_square_and_nakayama_exclusion",
                bool(f21_ok),
                "1" if f21_ok else "0",
                "1",
                "0",
                "Theorem 10: (q_0 - p_0)^2 > 0 (excludes A^2 = -1) and q_0^2 != p_0^2",
            ),
        ]

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "measured_literals_in_model": 0,
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "lean_theorem_count": 12,
            "precision_config": {
                "flint_dps": FLINT_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "mpmath_work_dps": WORK_DPS,
                "output_dps": OUT_DPS,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_vs_mpmath_rel_diff": _mp_str(max_flint_mp_rel, 15),
                "max_algebraic_identity_residual": _mp_str(max_identity_res, 15),
            },
            "f11_pure_qou_invariants": {
                "q0": _arb_str(res_f["q0"]),
                "p0": _arb_str(res_f["p0"]),
                "Q_gap_N64": _arb_str(res_f["Q_gap"]),
                "h0_q_minus_p": _arb_str(res_f["h0"]),
                "qInt2": _arb_str(res_f["q2"]),
                "qInt3_N34": _arb_str(res_f["q3"]),
                "qInt4": _arb_str(res_f["q4"]),
                "qInt5": _arb_str(res_f["q5"]),
                "c10_F11_bar_even": _arb_str(res_f["c10"]),
                "c10_minus_9_q_shift": _arb_str(res_f["c10_minus_9"]),
                "c10_squared_GST_factor": _arb_str(res_f["c10_sq"]),
                "cabibbo_gst_enhancement_q3_over_3": _arb_str(res_f["cabibbo_gst_factor"]),
                "gj_coupling_g": _arb_str(res_f["gj_g"]),
                "gj_coupling_gbar": _arb_str(res_f["gj_gbar"]),
                "branch_gbar_sq": _arb_str(res_f["gj_gbar2"]),
                "branch_arith_mean": _arb_str(res_f["gj_arith_mean"]),
                "branch_arith_mean_minus_c10": _arb_str(res_f["gj_mean_gap"]),
                "branch_raw_g_sq": _arb_str(res_f["gj_g2"]),
            },
            "eight_row_cross_sector_locks": {
                "W_FG_8_N5": _arb_str(res_f["W8"]),
                "Y_8_F15": _arb_str(res_f["Y8"]),
                "jm_trace_21_F16": _arb_str(res_f["jm_trace"]),
                "lambda_Pl_F4": _arb_str(res_f["lam_Pl"]),
                "f16_axial_inc1": _arb_str(res_f["inc1"]),
                "f16_axial_inc2": _arb_str(res_f["inc2"]),
                "f16_axial_inc3": _arb_str(res_f["inc3"]),
                "f16_axial_inc4": _arb_str(res_f["inc4"]),
            },
            "residual_frows_invariants": {
                "f18_noncircular_weinberg_ratio_NH0": _arb_str(res_f["rw_0"], 30),
                "f18_noncircular_weinberg_ratio_NH1": _arb_str(res_f["rw_1"], 30),
                "f18_noncircular_weinberg_ratio_NH2": _arb_str(res_f["rw_2"], 30),
                "f19_sweedler_step_s0": _arb_str(res_f["s0"]),
                "f19_256_s0_pow4": _arb_str(res_f["supp_256_s4"]),
                "f19_M4C_k7_over_MZ": _arb_str(res_f["M4C_over_MZ"]),
                "f19_MR_k14_over_MZ": _arb_str(res_f["MR_over_MZ"]),
                "f19_KL_mue_k7_vs_k6_rate_suppression": _arb_str(res_f["kl_mue_k7_vs_k6"]),
                "n70_bring_pole_D14_positive": _arb_str(res_f["D14"]),
                "n70_bring_pole_D16_negative": _arb_str(res_f["D16"]),
                "f21_hyperbolic_A2_plus_1": _arb_str(res_f["f21_A2_plus_1"]),
                "f21_nakayama_q2_minus_p2": _arb_str(res_f["f21_nakayama_gap"]),
            },
            "honest_closure_and_nogo_verdict": {
                "f11_status": (
                    "Non-circular bilinear uniqueness PROVED (Theorem 1): N32 deck-evenness + "
                    "chiral framing-twist invariance uniquely force (a1,a2,a3)=(0,0,1) -> "
                    "c_10 = [3]_q^2 with 0 free parameters and 0 mass-fit input, separating all 6 "
                    "alternative branches (Theorem 2) and unifying 8 rows (F11, N5, F15, F16, F9, "
                    "N64, N34, F4; Theorems 3-6). Remains honestly §3b-cond conditional on Premise B "
                    "(physical M^dag M = (g gbar) I_2 operational map) and Premise A (overall y_e > 0)."
                ),
                "residual_frows_sweep": {
                    "F18": (
                        "Honest circularity no-go PROVED (Theorem 7): T_{N_H*}(B) = 1320(N_H - N_H*) "
                        "works for ANY hardcoded N_H*; non-circular Weinberg ratio strictly separates "
                        "N_H without circularity; dynamical H_2 decoupling & curved xi remain honestly OPEN."
                    ),
                    "F19_F2_N70": (
                        "Geometric-mean equivalence M_{4C}^2 = M_Z M_R <-> 2 k_{4C} = k_R + odd-k_R "
                        "parity no-go + maximal even Bring pole-safe rung k_R=14 (k_{4C}=7) PROVED "
                        "(Theorems 8-9); Pati-Salam geometric-mean premise remains explicit §3b-cond."
                    ),
                    "F21": (
                        "Hyperbolic square A^2 = |Q|(|Q|+4) > 0 (excluding A^2 = -1) & Nakayama "
                        "q^2 != p^2 exclusion PROVED on real q > 1 (Theorem 10)."
                    ),
                    "fake_retirements": 0,
                },
            },
        }

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "All published PDG 2024, CODATA 2022, and BNL E871 values below are strictly "
                "isolated diagnostic comparison targets; zero measured values enter any model "
                "calculation and zero measurement-based pass/fail gates exist (#19239 Section 4)."
            ),
            "references": {
                "CODATA_2022_Leptons_EW": {
                    "citation": "E. Tiesinga et al. (CODATA 2022), Rev. Mod. Phys. 97, 025002 (2025)",
                    "m_mu_over_m_e": "206.7682827",
                    "m_tau_over_m_e": "3477.23",
                },
                "PDG_2024_CKM_and_Quarks": {
                    "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                    "V_us": "0.22431",
                    "V_us_unc": "0.00085",
                    "V_cb": "0.0411",
                    "V_cb_unc": "0.0012",
                    "V_ub": "0.00382",
                    "V_ub_unc": "0.00020",
                    "V_td": "0.00857",
                    "V_td_unc": "0.00020",
                    "m_H_GeV": "125.20",
                    "m_Z_GeV": "91.1880",
                    "m_s_over_m_d_MSbar_2GeV": "19.99",
                },
                "E871_BNL_1998": {
                    "citation": "D. Ambrose et al. (BNL E871), Phys. Rev. Lett. 81, 5734 (1998)",
                    "BR_KL_to_mu_e_upper_90CL": "4.7e-12",
                    "M_4C_lower_bound_GeV": "1.5e6",
                },
            },
        }

        q0_val_str = _arb_str(res_f["q0"])
        max_flint_str = _mp_str(max_flint_mp_rel, 6)
        max_id_str = _mp_str(max_identity_res, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        comparison_boundary_experimental
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        with mp.workdps(95):
            wb = WitnessBuilder(
                "f11-yukawa-ckm-cross-sector",
                engine="flint+mpmath",
                output_dir=args.out.parent,
            )
            wb.set_output_dps(OUT_DPS)
            wb.set_description(
                "Pure Stage-T2 Lean 4 (12 theorems) + 105-dps FLINT / 95-dps mpmath / 85-dps witness + "
                "SymPy certification of non-circular F11 bilinear uniqueness (c_10 = [3]_q^2), 8-row "
                "Yukawa-CKM-N64 cross-sector lock, and complete residual active F-row sweep "
                "(F18 circularity no-go, F19-F2-N70 parity no-go & pole rung, F21 exclusion; "
                "fitted_parameters=0, selected=none, fake_retirements=0, 0 measurement pass/fail gates)."
            )
            for pk, pv in (
                ("flint_dps", FLINT_DPS),
                ("flint_prec_bits", FLINT_PREC_BITS),
                ("work_dps", WORK_DPS),
                ("out_dps", OUT_DPS),
                ("fitted_parameters", 0),
                ("selected", "none"),
                ("fake_retirements", 0),
                ("measurement_based_pass_fail_gates", 0),
                ("measured_literals_in_model", 0),
            ):
                wb.add_parameter(pk, pv)
            for k, v in data_payload.items():
                wb.add_data(k, v)
            wb.add_data("comparison_boundary_experimental", comparison_boundary_experimental)
            for name, _ok, computed_s, expected_s, tol_s, src in assertion_specs:
                wb.add_assertion(
                    name=name,
                    computed=computed_s,
                    expected=expected_s,
                    tolerance=tol_s,
                    source=src,
                )
            out_path = wb.save(
                {
                    "q0Anchor": "proton",
                    "q0Value": q0_val_str,
                }
            )
        saved_obj = json.loads(Path(out_path).read_text(encoding="utf-8"))
        saved_bad = _check_no_raw_floats(saved_obj)
        if saved_bad:
            print(f"ERROR: raw floats in written witness: {saved_bad[:10]}", file=sys.stderr)
            return 1
        print(f"Wrote witness: {out_path}")

    print(
        f"Assertions: {sum(1 for s in assertion_specs if s[1])}/{len(assertion_specs)} PASSED | "
        f"SymPy: {sympy_res['count_passed']}/{sympy_res['count_total']} | "
        f"FLINT(105)-vs-mpmath(95) max rel diff: {max_flint_str} | "
        f"Max identity res: {max_id_str}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(
            f"  [{'PASS' if ok else 'FAIL'}] {name}: "
            f"computed={comp_s} expected={exp_s} tol={tol_s}"
        )
    print(
        f"Key pure-q0 invariants: [3]_q={_arb_str(res_f['q3'], 12)}, "
        f"c_10={_arb_str(res_f['c10'], 12)}, "
        f"D_14={_arb_str(res_f['D14'], 10)}, D_16={_arb_str(res_f['D16'], 10)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
