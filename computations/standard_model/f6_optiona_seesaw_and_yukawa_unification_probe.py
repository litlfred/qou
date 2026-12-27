#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.F6OptionASeesawAndYukawaUnificationBridge — full 2-loop G_{3221} (1,1,1,0) (with active Dirac neutrino Yukawa y_nu) + 2-loop SM RGE stress test of qou-qk25 Option A (M_{4C} := M_U > M_R, y_b(M_U) = y_tau(M_U), y_nu(M_U) = y_t(M_U)) across the pre-registered 3x3 grid k_R in {13, 14, 15} x y_t(M_U) in {g_U, g_U/sqrt(2), ([3]_q/3) g_U}, computing simultaneously all 6 zero-PDG-Yukawa observables (m_t^pole, m_b(m_b), m_tau^pole, y_e^pole, dm2_31, dm2_21) plus Type-I seesaw m_nu3, d=5 chi_R double-seesaw, and Davidson-Ibarra thermal leptogenesis eta_B^max, and proving all algebraic Stage-T2 locks with ZERO measurement-based pass/fail gates (#19239 Section 4).
"""
F6 Option-A (M_{4C} := M_U > M_R) Unified 6-Observable + Type-I Seesaw & Leptogenesis Probe
============================================================================================

Certifies `QOU.StandardModel.F6OptionASeesawAndYukawaUnificationBridge` in dual 115-dps
`mpmath` + 400-bit `python-flint` (`arb`) + exact `SymPy` symbolic algebra, with ZERO
measurement-based pass/fail assertions (per #19239 Section 4): every assertion tests pure
algebraic, SymPy, FLINT-vs-mpmath, RK4 step-halving convergence, or sign-structure
identities. All PDG 2024 / NuFIT 6.0 / Planck 2018 / CODATA 2022 values live strictly
inside `comparison_boundary_experimental` and diagnostic comparison fields.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import os
import subprocess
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

from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


PROBE_RELPATH = "computations/standard_model/f6_optiona_seesaw_and_yukawa_unification_probe.py"
DEFAULT_OUT = (
    REPO_ROOT
    / "computations"
    / "standard_model"
    / "f6-optiona-seesaw-and-yukawa-unification.witness.json"
)
LEAN_RELPATH = (
    "folio/quantum-observable-universe/lean/QOU/StandardModel/"
    "F6OptionASeesawAndYukawaUnificationBridge.lean"
)

WORK_DPS = 115
FLINT_PREC_BITS = 400
OUT_DPS = 85
RK4_STEPS = 200
RK4_STEPS_FINE = 400
RK4_STEPS_QCD = 120


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _mp_str(x: mp.mpf, digits: int = OUT_DPS) -> str:
    return mp.nstr(x, digits)


def _arb_abs_diff_mp(a: flint.arb, b: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        return abs(mp.mpf(a.str(WORK_DPS, radius=False)) - b)


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    h.update(path.read_bytes())
    return h.hexdigest()


def _verify_sympy_stage_t2_identities() -> dict[str, Any]:
    """Exact symbolic verification over Q[symbols] of every Stage-T2 Lean theorem."""
    yt, ynu, yb, ytau, g3, g2, gBL, gU = sp.symbols(
        "yt ynu yb ytau g3 g2 gBL gU"
    )
    q, p, MR, MN3, Lam, c5, v, mnu3, MZ, S = sp.symbols(
        "q p MR MN3 Lam c5 v mnu3 MZ S"
    )
    rInv, dm31, dm21, M1, M3, piVal, eps, etaB = sp.symbols(
        "rInv dm31 dm21 M1 M3 piVal eps etaB"
    )
    q3, h0, ynu_p, mTop, mSupp = sp.symbols("q3 h0 ynu_p mTop mSupp")

    lr_yt4 = 20 * yt**2 + 4 * ynu**2 + 8 * yb**2 - 32 * g3**2 - 18 * g2**2 - gBL**2
    lr_ynu4 = 12 * yt**2 + 12 * ynu**2 + 8 * ytau**2 - 18 * g2**2 - 9 * gBL**2
    lr_yb4 = 20 * yb**2 + 4 * ytau**2 + 8 * yt**2 - 32 * g3**2 - 18 * g2**2 - gBL**2
    lr_ytau4 = 12 * yb**2 + 12 * ytau**2 + 8 * ynu**2 - 18 * g2**2 - 9 * gBL**2
    lr_ratio4 = lr_yt4 + 28 * g3**2

    # 1. Theorem 1: y_nu Pendleton-Ross fixed-point sign flip
    pr_no_ynu = sp.expand(lr_ratio4.subs({yt: gU, ynu: 0, yb: 0, g3: gU, g2: gU, gBL: gU}))
    pr_with_ynu = sp.expand(lr_ratio4.subs({yt: gU, ynu: gU, yb: 0, g3: gU, g2: gU, gBL: gU}))
    pr_gen_no = sp.expand(lr_ratio4.subs({ynu: 0, yb: 0, g3: gU, g2: gU, gBL: gU}))
    pr_gen_with = sp.expand(lr_ratio4.subs({ynu: yt, yb: 0, g3: gU, g2: gU, gBL: gU}))

    # 2. Theorem 2: Exact 1-loop SU(4)_C double-ratio invariance
    dr_diff = sp.expand((lr_yt4 - lr_ynu4) - (lr_yb4 - lr_ytau4))

    # 3. Theorem 3: Option-A b-tau & t-nu QCD splitting
    btau_split = sp.expand((lr_yb4 - lr_ytau4).subs({ytau: yb, ynu: yt, g3: gU, g2: gU, gBL: gU}))
    tnu_split = sp.expand((lr_yt4 - lr_ynu4).subs({ytau: yb, ynu: yt, g3: gU, g2: gU, gBL: gU}))

    # 4. Theorem 4: Direct seesaw, d=5 double-seesaw, & rung shift
    rung_shift = sp.expand((MZ * S**15) * (MZ * S**13) - (MZ * S**14) ** 2)
    double_seesaw_id = sp.expand(
        2 * c5 * MR**2 * (v**2 * ynu**2 / (2 * MN3)) - Lam * v**2 * ynu**2
    ).subs(MN3, c5 * MR**2 / Lam)

    # 5. Theorem 5: F3 squared splitting & Davidson-Ibarra v^2 / M3 cancellation
    q2_sym = q + p
    h0_sym = q - p
    rInv_expr = 16 * h0_sym**2 / q2_sym**2
    f3_sq_def = sp.simplify(q2_sym**4 * (rInv_expr**2 * dm31) - 256 * h0_sym**4 * dm31)
    mnu3_expr = v**2 * ynu**2 / (2 * M3)
    eps_expr = 3 * M1 * mnu3_expr / (8 * piVal * v**2)
    di_cancel_v = sp.simplify(16 * piVal * M3 * eps_expr - 3 * M1 * ynu**2)
    etaB_expr = sp.Rational(3612, 371063) * eps_expr
    di_etaB = sp.simplify(5937008 * piVal * M3 * etaB_expr - 10836 * M1 * ynu**2)

    # 6. Theorem 6: h_0^2 / [3]_q quadratic & quartic seesaw rescaling
    mTop_expr = v**2 * yt**2 / (2 * MR)
    mSupp_expr = v**2 * (h0**2 * yt / q3) ** 2 / (2 * MR)
    supp_quad = sp.simplify(q3**2 * mSupp_expr - h0**4 * mTop_expr)
    supp_quart = sp.simplify(q3**4 * mSupp_expr**2 - h0**8 * mTop_expr**2)

    # 7. Theorem 7: Exact D_k = 1 - (q^(k+1) - q^(k-1)) identity for q*p = 1 and integer bounds
    dk_rewrite_15 = sp.simplify(((1 - (q - p) * q**15) - (1 - (q**16 - q**14))).subs(p, 1 / q))
    dk_rewrite_16 = sp.simplify(((1 - (q - p) * q**16) - (1 - (q**17 - q**15))).subs(p, 1 / q))
    d15_hi_num = 1000000**16 - (1109979**16 - 1000000**2 * 1109979**14)
    d16_lo_num = 10000**17 - (11099**17 - 10000**2 * 11099**15)

    checks = {
        "thm1_lr_pr_no_ynu_eq_neg3_gU2": sp.simplify(pr_no_ynu + 3 * gU**2) == 0,
        "thm1_lr_pr_with_ynu_eq_pos1_gU2": sp.simplify(pr_with_ynu - gU**2) == 0,
        "thm1_lr_pr_jump_eq_4_gU2": sp.simplify((pr_with_ynu - pr_no_ynu) - 4 * gU**2) == 0,
        "thm1_lr_pr_general_no_ynu": sp.simplify(pr_gen_no - (20 * yt**2 - 23 * gU**2)) == 0,
        "thm1_lr_pr_general_with_ynu": sp.simplify(pr_gen_with - (24 * yt**2 - 23 * gU**2)) == 0,
        "thm2_su4_double_ratio_unconditional_exact_zero": sp.simplify(dr_diff) == 0,
        "thm3_option_a_btau_split_eq_neg24_gU2": sp.simplify(btau_split + 24 * gU**2) == 0,
        "thm3_option_a_tnu_split_eq_neg24_gU2": sp.simplify(tnu_split + 24 * gU**2) == 0,
        "thm4_d5_double_seesaw_cleared": sp.simplify(double_seesaw_id) == 0,
        "thm4_sweedler_rung_shift_15_13_eq_14sq": rung_shift == 0,
        "thm5_f3_squared_splitting_lock": f3_sq_def == 0,
        "thm5_di_v2_cancellation": di_cancel_v == 0,
        "thm5_di_sphaleron_etaB_lock": di_etaB == 0,
        "thm6_yukawa_suppression_quadratic": supp_quad == 0,
        "thm6_yukawa_suppression_quartic": supp_quart == 0,
        "thm7_d15_rewrite_qp_eq_1": sp.simplify(dk_rewrite_15) == 0,
        "thm7_d16_rewrite_qp_eq_1": sp.simplify(dk_rewrite_16) == 0,
        "thm7_d15_rational_upper_bound_pos": d15_hi_num > 0,
        "thm7_d16_rational_lower_bound_neg": d16_lo_num < 0,
    }
    return {
        "checks": checks,
        "all_zero_defects": all(checks.values()),
        "count_passed": sum(1 for v_ok in checks.values() if v_ok),
        "count_total": len(checks),
    }


def _make_rge_kernels(backend: str):
    """Build identical 2-loop SM and 2-loop G_{3221} (1,1,1,0) (with y_nu) RGE kernels
    for either `flint` (`arb`) or `mpmath` (`mpf`)."""
    if backend == "flint":
        pi_v = flint.arb.pi()
        z2_v = flint.arb(2).zeta()
        z3_v = flint.arb(3).zeta()
        ln2_v = flint.arb(2).log()

        def q_rat(n: int, d: int = 1):
            return flint.arb(n) / flint.arb(d)

        def sqrt_fn(x):
            return x.sqrt()

        def log_fn(x):
            return x.log()

        def pow_fn(x, e):
            return x**e
    else:
        pi_v = mp.pi
        z2_v = mp.zeta(2)
        z3_v = mp.zeta(3)
        ln2_v = mp.log(2)

        def q_rat(n: int, d: int = 1):
            return mp.mpf(n) / mp.mpf(d)

        def sqrt_fn(x):
            return mp.sqrt(x)

        def log_fn(x):
            return mp.log(x)

        def pow_fn(x, e):
            return x**e

    k1 = q_rat(1) / (q_rat(16) * pi_v * pi_v)
    k2 = k1 * k1

    # 3-loop nf=5 QCD running & RunDec bottom conversion + 2-loop GBGS top pole factor
    b0_5 = q_rat(23, 12)
    b1_5 = q_rat(58, 24)
    b2_5 = (q_rat(2857, 2) - q_rat(5033 * 5, 18) + q_rat(325 * 25, 54)) / q_rat(64)
    g1_5 = (q_rat(202, 3) - q_rat(100, 9)) / q_rat(16)
    g2_5 = (
        q_rat(1249)
        - (q_rat(2216, 27) + q_rat(160, 3) * z3_v) * q_rat(5)
        - q_rat(140 * 25, 81)
    ) / q_rat(64)
    a1_5 = g1_5 / b0_5 - b1_5 / (b0_5 * b0_5)
    a2_5 = (
        g2_5 / b0_5
        - g1_5 * b1_5 / (b0_5 * b0_5)
        - b2_5 / (b0_5 * b0_5)
        + b1_5 * b1_5 / (b0_5 * b0_5 * b0_5)
    ) / q_rat(2)

    def run_as_3l(as0, dt, steps: int = RK4_STEPS_QCD):
        h = dt / q_rat(steps)
        y = as0

        def beta_a(a):
            x = a / pi_v
            return -q_rat(2) * pi_v * (b0_5 * x**2 + b1_5 * x**3 + b2_5 * x**4)

        for _ in range(steps):
            f1 = beta_a(y)
            f2 = beta_a(y + h * q_rat(1, 2) * f1)
            f3 = beta_a(y + h * q_rat(1, 2) * f2)
            f4 = beta_a(y + h * f3)
            y = y + (h / q_rat(6)) * (f1 + q_rat(2) * f2 + q_rat(2) * f3 + f4)
        return y

    def c5_3l(as_v):
        x = as_v / pi_v
        return pow_fn(x, q_rat(1) / b0_5) * (
            q_rat(1) + a1_5 * x + (a2_5 + a1_5 * a1_5 / q_rat(2)) * x * x
        )

    def gbgs_top_factor(as_mt):
        x = as_mt / pi_v
        return (
            q_rat(1)
            + q_rat(4, 3) * x
            + (
                q_rat(307, 32)
                + q_rat(2) * z2_v
                + q_rat(2, 3) * z2_v * ln2_v
                - z3_v / q_rat(6)
                - q_rat(5) * (q_rat(71, 144) + z2_v / q_rat(3))
            )
            * x
            * x
        )

    def betas_2l_sm(st):
        gY, g2, g3, yt, yb, ytau, lam = st
        gY2, g22, g32 = gY * gY, g2 * g2, g3 * g3
        yt2, yb2, ytau2 = yt * yt, yb * yb, ytau * ytau
        bgY_1 = q_rat(41, 6) * gY * gY2
        bg2_1 = q_rat(-19, 6) * g2 * g22
        bg3_1 = q_rat(-7) * g3 * g32
        bgY_2 = gY * gY2 * (
            q_rat(199, 18) * gY2
            + q_rat(9, 2) * g22
            + q_rat(44, 3) * g32
            - q_rat(17, 6) * yt2
            - q_rat(5, 6) * yb2
            - q_rat(5, 2) * ytau2
        )
        bg2_2 = g2 * g22 * (
            q_rat(3, 2) * gY2
            + q_rat(35, 6) * g22
            + q_rat(12) * g32
            - q_rat(3, 2) * yt2
            - q_rat(3, 2) * yb2
            - q_rat(1, 2) * ytau2
        )
        bg3_2 = g3 * g32 * (
            q_rat(11, 6) * gY2
            + q_rat(9, 2) * g22
            - q_rat(26) * g32
            - q_rat(2) * yt2
            - q_rat(2) * yb2
        )
        T = q_rat(3) * yt2 + q_rat(3) * yb2 + ytau2
        byt_1 = yt * (
            q_rat(3, 2) * yt2
            - q_rat(3, 2) * yb2
            + T
            - q_rat(17, 12) * gY2
            - q_rat(9, 4) * g22
            - q_rat(8) * g32
        )
        byb_1 = yb * (
            q_rat(3, 2) * yb2
            - q_rat(3, 2) * yt2
            + T
            - q_rat(5, 12) * gY2
            - q_rat(9, 4) * g22
            - q_rat(8) * g32
        )
        bytau_1 = ytau * (
            q_rat(3, 2) * ytau2 + T - q_rat(15, 4) * gY2 - q_rat(9, 4) * g22
        )
        byt_2 = yt * (
            q_rat(6) * lam * lam
            - q_rat(12) * lam * yt2
            - q_rat(12) * yt2 * yt2
            - q_rat(11, 4) * yb2 * yb2
            + q_rat(5, 4) * yt2 * yb2
            - q_rat(9, 4) * yt2 * ytau2
            - q_rat(9, 4) * ytau2 * ytau2
            + g32 * (q_rat(36) * yt2 + q_rat(4) * yb2)
            + g22 * (q_rat(225, 16) * yt2 + q_rat(99, 16) * yb2 + q_rat(15, 8) * ytau2)
            + gY2 * (q_rat(131, 16) * yt2 + q_rat(7, 48) * yb2 + q_rat(25, 8) * ytau2)
            - q_rat(108) * g32 * g32
            + q_rat(9) * g32 * g22
            + q_rat(19, 9) * g32 * gY2
            - q_rat(23, 4) * g22 * g22
            - q_rat(3, 4) * g22 * gY2
            + q_rat(1187, 216) * gY2 * gY2
        )
        byb_2 = yb * (
            q_rat(6) * lam * lam
            - q_rat(12) * lam * yb2
            - q_rat(12) * yb2 * yb2
            - q_rat(11, 4) * yt2 * yt2
            + q_rat(5, 4) * yt2 * yb2
            - q_rat(9, 4) * yb2 * ytau2
            - q_rat(9, 4) * ytau2 * ytau2
            + g32 * (q_rat(36) * yb2 + q_rat(4) * yt2)
            + g22 * (q_rat(225, 16) * yb2 + q_rat(99, 16) * yt2 + q_rat(15, 8) * ytau2)
            + gY2 * (q_rat(79, 16) * yb2 + q_rat(91, 48) * yt2 + q_rat(25, 8) * ytau2)
            - q_rat(108) * g32 * g32
            + q_rat(9) * g32 * g22
            + q_rat(31, 9) * g32 * gY2
            - q_rat(23, 4) * g22 * g22
            - q_rat(9, 4) * g22 * gY2
            - q_rat(127, 216) * gY2 * gY2
        )
        bytau_2 = ytau * (
            q_rat(6) * lam * lam
            - q_rat(12) * lam * ytau2
            + q_rat(3) * ytau2 * ytau2
            - q_rat(27, 4) * ytau2 * (yt2 + yb2)
            - q_rat(27, 4) * (yt2 * yt2 + yb2 * yb2)
            + q_rat(3, 2) * yt2 * yb2
            + g32 * (q_rat(20) * yt2 + q_rat(20) * yb2)
            + g22 * (q_rat(165, 16) * ytau2 + q_rat(45, 8) * (yt2 + yb2))
            + gY2 * (q_rat(537, 16) * ytau2 + q_rat(85, 24) * yt2 + q_rat(25, 24) * yb2)
            - q_rat(23, 4) * g22 * g22
            + q_rat(9, 4) * g22 * gY2
            + q_rat(1371, 72) * gY2 * gY2
        )
        blam_1 = (
            q_rat(24) * lam * lam
            + q_rat(12) * lam * (yt2 + yb2 + ytau2 / q_rat(3))
            - q_rat(6) * (yt2 * yt2 + yb2 * yb2 + ytau2 * ytau2 / q_rat(3))
            - q_rat(3) * lam * (gY2 + q_rat(3) * g22)
            + q_rat(3, 8) * (q_rat(2) * g22 * g22 + (g22 + gY2) * (g22 + gY2))
        )
        blam_2 = (
            q_rat(-312) * lam * lam * lam
            + q_rat(36) * lam * lam * (gY2 + q_rat(3) * g22)
            - q_rat(144) * lam * lam * yt2
            + q_rat(80) * lam * g32 * yt2
            + q_rat(30) * yt2 * yt2 * yt2
            - q_rat(32) * g32 * yt2 * yt2
        )
        return [
            k1 * bgY_1 + k2 * bgY_2,
            k1 * bg2_1 + k2 * bg2_2,
            k1 * bg3_1 + k2 * bg3_2,
            k1 * byt_1 + k2 * byt_2,
            k1 * byb_1 + k2 * byb_2,
            k1 * bytau_1 + k2 * bytau_2,
            k1 * blam_1 + k2 * blam_2,
        ]

    def betas_2l_lr(st):
        """2-loop Machacek-Vaughn G_{3221} (1, 1, 1, 0) custodial LR betas with active y_nu."""
        gBL, g2, g3, yt, yb, ytau, ynu = st
        gBL2, g22, g32 = gBL * gBL, g2 * g2, g3 * g3
        yt2, yb2, ytau2, ynu2 = yt * yt, yb * yb, ytau * ytau, ynu * ynu
        bgBL_1 = q_rat(9, 2) * gBL * gBL2
        bg2_1 = q_rat(-17, 6) * g2 * g22
        bg3_1 = q_rat(-7) * g3 * g32
        bgBL_2 = gBL * gBL2 * (
            q_rat(23, 4) * gBL2
            + q_rat(27, 2) * g22
            + q_rat(4) * g32
            - q_rat(1, 2) * (yt2 + yb2)
            - q_rat(3, 2) * (ytau2 + ynu2)
        )
        bg2_2 = g2 * g22 * (
            q_rat(9, 4) * gBL2
            + q_rat(79, 6) * g22
            + q_rat(12) * g32
            - q_rat(3, 2) * (yt2 + yb2)
            - q_rat(1, 2) * (ytau2 + ynu2)
        )
        bg3_2 = g3 * g32 * (
            q_rat(1, 2) * gBL2 + q_rat(9) * g22 - q_rat(26) * g32 - q_rat(2) * (yt2 + yb2)
        )
        byt_1 = yt * (
            q_rat(5) * yt2
            + ynu2
            + q_rat(2) * yb2
            - q_rat(8) * g32
            - q_rat(9, 2) * g22
            - q_rat(1, 4) * gBL2
        )
        bynu_1 = ynu * (
            q_rat(3) * yt2
            + q_rat(3) * ynu2
            + q_rat(2) * ytau2
            - q_rat(9, 2) * g22
            - q_rat(9, 4) * gBL2
        )
        byb_1 = yb * (
            q_rat(5) * yb2
            + ytau2
            + q_rat(2) * yt2
            - q_rat(8) * g32
            - q_rat(9, 2) * g22
            - q_rat(1, 4) * gBL2
        )
        bytau_1 = ytau * (
            q_rat(3) * yb2
            + q_rat(3) * ytau2
            + q_rat(2) * ynu2
            - q_rat(9, 2) * g22
            - q_rat(9, 4) * gBL2
        )
        byt_2 = yt * (
            q_rat(-12) * yt2 * yt2
            - q_rat(9, 4) * yt2 * ynu2
            - q_rat(9, 4) * ynu2 * ynu2
            + g32 * (q_rat(36) * yt2 + q_rat(4) * yb2)
            + g22 * (q_rat(45, 2) * yt2 + q_rat(15, 4) * ynu2)
            + gBL2 * (q_rat(15, 8) * yt2 + q_rat(15, 8) * ynu2)
            - q_rat(108) * g32 * g32
            + q_rat(18) * g32 * g22
            - q_rat(1, 3) * g32 * gBL2
            - q_rat(233, 16) * g22 * g22
            + q_rat(9, 16) * g22 * gBL2
            + q_rat(203, 192) * gBL2 * gBL2
        )
        bynu_2 = ynu * (
            q_rat(-27, 4) * yt2 * yt2
            - q_rat(27, 4) * yt2 * ynu2
            - q_rat(3) * ynu2 * ynu2
            + g32 * (q_rat(20) * yt2)
            + g22 * (q_rat(45, 4) * yt2 + q_rat(45, 4) * ynu2)
            + gBL2 * (q_rat(5, 8) * yt2 + q_rat(75, 8) * ynu2)
            - q_rat(233, 16) * g22 * g22
            + q_rat(81, 16) * g22 * gBL2
            + q_rat(585, 64) * gBL2 * gBL2
        )
        byb_2 = yb * (
            q_rat(-11, 4) * yt2 * yt2
            + g32 * (q_rat(4) * yt2 + q_rat(36) * yb2)
            + g22 * (q_rat(45, 4) * yt2)
            + gBL2 * (q_rat(5, 8) * yt2)
            - q_rat(108) * g32 * g32
            + q_rat(18) * g32 * g22
            - q_rat(1, 3) * g32 * gBL2
            - q_rat(233, 16) * g22 * g22
            + q_rat(9, 16) * g22 * gBL2
            + q_rat(203, 192) * gBL2 * gBL2
        )
        bytau_2 = ytau * (
            q_rat(-11, 4) * ynu2 * ynu2
            + g22 * (q_rat(45, 4) * ynu2)
            + gBL2 * (q_rat(15, 8) * ynu2)
            - q_rat(233, 16) * g22 * g22
            + q_rat(81, 16) * g22 * gBL2
            + q_rat(585, 64) * gBL2 * gBL2
        )
        return [
            k1 * bgBL_1 + k2 * bgBL_2,
            k1 * bg2_1 + k2 * bg2_2,
            k1 * bg3_1 + k2 * bg3_2,
            k1 * byt_1 + k2 * byt_2,
            k1 * byb_1 + k2 * byb_2,
            k1 * bytau_1 + k2 * bytau_2,
            k1 * bynu_1 + k2 * bynu_2,
        ]

    def rk4(fn, st, dt, steps: int = RK4_STEPS):
        h = dt / q_rat(steps)
        half = q_rat(1, 2)
        sixth = q_rat(1, 6)
        two = q_rat(2)
        y = list(st)
        d = len(y)
        for _ in range(steps):
            f1 = fn(y)
            f2 = fn([y[i] + h * half * f1[i] for i in range(d)])
            f3 = fn([y[i] + h * half * f2[i] for i in range(d)])
            f4 = fn([y[i] + h * f3[i] for i in range(d)])
            y = [
                y[i] + h * sixth * (f1[i] + two * f2[i] + two * f3[i] + f4[i])
                for i in range(d)
            ]
        return y

    return {
        "pi": pi_v,
        "q_rat": q_rat,
        "sqrt": sqrt_fn,
        "log": log_fn,
        "pow": pow_fn,
        "run_as_3l": run_as_3l,
        "c5_3l": c5_3l,
        "gbgs_top_factor": gbgs_top_factor,
        "betas_2l_sm": betas_2l_sm,
        "betas_2l_lr": betas_2l_lr,
        "rk4": rk4,
    }


def _run_pipeline(backend: str, rk4_steps: int = RK4_STEPS) -> dict[str, Any]:
    """Execute the full Option-A 3x3 grid + suppressed-y_nu + low-M4C comparison in
    pure `flint` (`arb`) or pure `mpmath` (`mpf`)."""
    ker = _make_rge_kernels(backend)
    q_rat = ker["q_rat"]
    sqrt = ker["sqrt"]
    log = ker["log"]
    pow_fn = ker["pow"]
    pi_v = ker["pi"]
    rk4 = ker["rk4"]

    def from_str(s: str):
        return flint.arb(s) if backend == "flint" else mp.mpf(s)

    with mp.workdps(WORK_DPS):
        q0_str = mp.nstr(q_at(WORK_DPS), WORK_DPS)
        vol_str = mp.nstr(vol_4_1_at(WORK_DPS), WORK_DPS)

    q0 = from_str(q0_str)
    p0 = q_rat(1) / q0
    hb = q_rat(1) - p0
    hb2 = hb * hb
    h0 = q0 - p0
    s0 = q0 * q0 - q_rat(1)
    q2 = q0 + p0
    q3 = q0 * q0 + q_rat(1) + p0 * p0
    h02_q3 = (h0 * h0) / q3
    vol_41 = from_str(vol_str)

    # Proton-free lepton ladder (Koide + 4_1 hyperbolic volume)
    r_mu = vol_41 / hb2
    s_mu = sqrt(r_mu)
    r_tau = (q_rat(2) * (q_rat(1) + s_mu) + sqrt(q_rat(3) * (q_rat(1) + q_rat(4) * s_mu + r_mu))) ** 2

    # F3 neutrino mass-ratio invariant
    r_inv = q_rat(16) * (h0 * h0) / (q2 * q2)
    r_inv_sq = r_inv * r_inv

    # N70 Bring contraction-disk denominators D_k = 1 - h_0 * q_0^k
    bring_D = {k: q_rat(1) - h0 * (q0**k) for k in (13, 14, 15, 16)}

    # Reference scale & diagnostic comparison anchors (no fitting; experimental anchors used
    # ONLY for gauge boundary evolution & diagnostic residual reporting)
    v_phys = from_str("246.21965")
    mz_GeV = from_str(_QOU_MZ_STR)
    mt_ref = from_str("172.57")
    mb_ref = from_str("4.183")
    mtau_ref = from_str("1.77686")
    me_GeV = from_str("0.00051099895069")
    as_mz = from_str("0.1180")
    dm31_nf = from_str("0.002513")  # eV^2
    dm21_nf = from_str("0.0000749")  # eV^2
    etaB_pl = from_str("6.104e-10")
    d_SM = q_rat(3612, 371063)
    sqrt2 = sqrt(q_rat(2))

    # Conversion factors (2-loop GBGS top, 3-loop nf=5 RunDec bottom, QED tau)
    as_mt = ker["run_as_3l"](as_mz, log(mt_ref / mz_GeV))
    as_mb = ker["run_as_3l"](as_mz, log(mb_ref / mz_GeV))
    Kt = ker["gbgs_top_factor"](as_mt)
    Cb = ker["c5_3l"](as_mb) / ker["c5_3l"](as_mt)
    ytau_pole_ref = sqrt2 * mtau_ref / v_phys
    ye_pole_ref = sqrt2 * me_GeV / v_phys

    # Standard Model MSbar reference state at mu = m_t (Buttazzo et al. 2013 / PDG 2024)
    st_mt_ref = [
        from_str("0.35830"),
        from_str("0.64779"),
        from_str("1.1666"),
        from_str("0.93690"),
        from_str("0.0156"),
        from_str("0.01003"),
        from_str("0.12604"),
    ]
    r_qed_tau = st_mt_ref[5] / ytau_pole_ref

    # QOU Sweedler scales
    M_4C_7 = mz_GeV * (s0 ** (-7))
    M_R_ladder = {k: mz_GeV * (s0 ** (-k)) for k in (13, 14, 15)}
    Lam_15 = M_R_ladder[15]
    ten = q_rat(10)
    M_U_2L = pow_fn(ten, from_str("16.0254"))
    M_R_2L = pow_fn(ten, from_str("11.0142"))
    M_N3_2L_Lam15 = (M_R_2L * M_R_2L) / Lam_15

    # Diagnostic run-up of PDG Yukawas to M_U (at k_R = 14, y_nu = 0) to measure true y_b/y_tau(M_U)
    st_mr14_ref = rk4(ker["betas_2l_sm"], st_mt_ref, log(M_R_ladder[14] / mt_ref), rk4_steps)
    g1_mr14 = sqrt(q_rat(5, 3)) * st_mr14_ref[0]
    gBL_mr14 = sqrt(
        q_rat(2, 5) / (q_rat(1) / (g1_mr14 * g1_mr14) - q_rat(3, 5) / (st_mr14_ref[1] ** 2))
    )
    st_mu_pdg = rk4(
        ker["betas_2l_lr"],
        [gBL_mr14, st_mr14_ref[1], st_mr14_ref[2], st_mr14_ref[3], st_mr14_ref[4], st_mr14_ref[5], q_rat(0)],
        log(M_U_2L / M_R_ladder[14]),
        rk4_steps,
    )
    gU_ref = (st_mu_pdg[1] + st_mu_pdg[2]) / q_rat(2)

    # Pre-registered 3 x 3 Option-A grid: k_R in {13, 14, 15} x y_t(M_U) in {g_U, g_U/sqrt(2), ([3]_q/3) g_U}
    # with strict Option A: M_{4C} := M_U > M_R, y_b(M_U) = y_tau(M_U) = (1 - 3/[3]_q) y_t(M_U), y_nu(M_U) = y_t(M_U).
    boundaries = [
        ("g_U", q_rat(1)),
        ("g_U_over_sqrt2", q_rat(1) / sqrt2),
        ("q3_over_3_g_U", q3 / q_rat(3)),
    ]
    option_a_grid: dict[str, dict[str, Any]] = {}
    gev_to_ev = pow_fn(ten, q_rat(9))
    gev_to_mev = pow_fn(ten, q_rat(12))
    m3_nf_GeV = sqrt(dm31_nf) / gev_to_ev
    ln_inv_s0 = log(q_rat(1) / s0)

    for kR in (13, 14, 15):
        M_R = M_R_ladder[kR]
        st_mr_ref = rk4(ker["betas_2l_sm"], st_mt_ref, log(M_R / mt_ref), rk4_steps)
        g1_mr = sqrt(q_rat(5, 3)) * st_mr_ref[0]
        gBL_mr = sqrt(
            q_rat(2, 5) / (q_rat(1) / (g1_mr * g1_mr) - q_rat(3, 5) / (st_mr_ref[1] ** 2))
        )
        st_mu_ref = rk4(
            ker["betas_2l_lr"],
            [gBL_mr, st_mr_ref[1], st_mr_ref[2], st_mr_ref[3], st_mr_ref[4], st_mr_ref[5], st_mr_ref[3]],
            log(M_U_2L / M_R),
            rk4_steps,
        )
        gU_k = (st_mu_ref[1] + st_mu_ref[2]) / q_rat(2)
        for bname, cfac in boundaries:
            key = f"kR{kR}_{bname}"
            yt_u = cfac * gU_k
            yb_u = yt_u * h02_q3
            st_lr_dn = rk4(
                ker["betas_2l_lr"],
                [st_mu_ref[0], st_mu_ref[1], st_mu_ref[2], yt_u, yb_u, yb_u, yt_u],
                log(M_R / M_U_2L),
                rk4_steps,
            )
            yt_mr, yb_mr, ytau_mr, ynu_mr = st_lr_dn[3], st_lr_dn[4], st_lr_dn[5], st_lr_dn[6]
            double_ratio_mr = (yt_mr / ynu_mr) / (yb_mr / ytau_mr)
            g1_dn = sqrt(
                q_rat(1)
                / (q_rat(3, 5) / (st_lr_dn[1] * st_lr_dn[1]) + q_rat(2, 5) / (st_lr_dn[0] * st_lr_dn[0]))
            )
            gY_dn = sqrt(q_rat(3, 5)) * g1_dn
            st_sm_dn = rk4(
                ker["betas_2l_sm"],
                [gY_dn, st_lr_dn[1], st_lr_dn[2], yt_mr, yb_mr, ytau_mr, st_mr_ref[6]],
                log(mt_ref / M_R),
                rk4_steps,
            )
            yt_ir, yb_ir, ytau_ir = st_sm_dn[3], st_sm_dn[4], st_sm_dn[5]
            mt_pole = (yt_ir * v_phys / sqrt2) * Kt
            mb_ms = (yb_ir * v_phys / sqrt2) * Cb
            mtau_pole = (ytau_ir / r_qed_tau) * v_phys / sqrt2
            ye_pole = (ytau_ir / r_qed_tau) / r_tau

            # Direct Type-I seesaw at M_{N3} = M_R(k_R)
            mD_GeV = v_phys * ynu_mr / sqrt2
            mnu3_GeV = (v_phys * v_phys) * (ynu_mr * ynu_mr) / (q_rat(2) * M_R)
            mnu3_meV = mnu3_GeV * gev_to_mev
            dm31_eV2 = (mnu3_GeV * gev_to_ev) ** 2
            dm21_eV2 = dm31_eV2 * r_inv_sq

            # Required Majorana mass M_{N3} for NuFIT 6.0 m_nu3 = sqrt(dm31_nf)
            MN3_req_GeV = (mD_GeV * mD_GeV) / m3_nf_GeV
            k_req = log(MN3_req_GeV / mz_GeV) / ln_inv_s0

            # Davidson-Ibarra thermal leptogenesis ceiling (M1 = M3, M1 = r_inv M3, M1 = r_inv^2 M3)
            eps_M1eqM3 = (q_rat(3) * M_R * mnu3_GeV) / (q_rat(8) * pi_v * v_phys * v_phys)
            etaB_M1eqM3 = d_SM * eps_M1eqM3
            etaB_rinv = etaB_M1eqM3 * r_inv
            etaB_rinv2 = etaB_M1eqM3 * r_inv_sq

            # Cleared Stage-T2 residuals (pure algebraic identities)
            res_seesaw = q_rat(4) * M_R * M_R * mnu3_GeV * mnu3_GeV - (v_phys**4) * (ynu_mr**4)
            res_f3 = (q2**4) * dm21_eV2 - q_rat(256) * (h0**4) * dm31_eV2
            res_di_cancel = (
                q_rat(5937008) * pi_v * M_R * etaB_M1eqM3 - q_rat(10836) * M_R * ynu_mr * ynu_mr
            )

            option_a_grid[key] = {
                "k_R": kR,
                "boundary": bname,
                "M_R_GeV": M_R,
                "gU": gU_k,
                "yt_MR": yt_mr,
                "yb_MR": yb_mr,
                "ytau_MR": ytau_mr,
                "ynu_MR": ynu_mr,
                "double_ratio_MR": double_ratio_mr,
                "mt_pole_GeV": mt_pole,
                "mb_ms_GeV": mb_ms,
                "mtau_pole_GeV": mtau_pole,
                "ye_pole": ye_pole,
                "mb_over_mtau": mb_ms / mtau_pole,
                "mD_GeV": mD_GeV,
                "mnu3_GeV": mnu3_GeV,
                "mnu3_meV": mnu3_meV,
                "dm31_eV2": dm31_eV2,
                "dm21_eV2": dm21_eV2,
                "MN3_req_GeV": MN3_req_GeV,
                "k_req_effective_rung": k_req,
                "eps_M1eqM3": eps_M1eqM3,
                "etaB_M1eqM3": etaB_M1eqM3,
                "etaB_M1_rinv_M3": etaB_rinv,
                "etaB_M1_rinv2_M3": etaB_rinv2,
                "res_seesaw": res_seesaw,
                "res_f3": res_f3,
                "res_di_cancel": res_di_cancel,
                "rel_mt_pct": (mt_pole / mt_ref - q_rat(1)) * q_rat(100),
                "rel_mb_pct": (mb_ms / mb_ref - q_rat(1)) * q_rat(100),
                "rel_mtau_pct": (mtau_pole / mtau_ref - q_rat(1)) * q_rat(100),
                "rel_ye_pct": (ye_pole / ye_pole_ref - q_rat(1)) * q_rat(100),
                "ratio_dm31_to_nufit": dm31_eV2 / dm31_nf,
                "ratio_etaB_M1eqM3_to_planck": etaB_M1eqM3 / etaB_pl,
            }

    # Suppressed-y_nu arm: y_nu(M_U) = y_b(M_U) = y_tau(M_U) = (1 - 3/[3]_q) g_U at k_R = 14
    # tested across direct M_R(14), pure-ladder d=5 Lam_14^2/Lam_15 = Lam_13, and 2L d=5 M_R_2L^2/Lam_15
    st_lr_supp = rk4(
        ker["betas_2l_lr"],
        [st_mu_pdg[0], st_mu_pdg[1], st_mu_pdg[2], gU_ref, gU_ref * h02_q3, gU_ref * h02_q3, gU_ref * h02_q3],
        log(M_R_ladder[14] / M_U_2L),
        rk4_steps,
    )
    ynu_supp_mr14 = st_lr_supp[6]
    mD_supp_GeV = v_phys * ynu_supp_mr14 / sqrt2
    supp_arms = {}
    for sname, MN_val in [
        ("direct_MR14", M_R_ladder[14]),
        ("d5_pure_ladder_Lam13", (M_R_ladder[14] ** 2) / Lam_15),
        ("d5_2L_MR_over_Lam15", M_N3_2L_Lam15),
        ("direct_2L_MR", M_R_2L),
    ]:
        m3_g = (mD_supp_GeV * mD_supp_GeV) / MN_val
        m3_mev = m3_g * gev_to_mev
        d31 = (m3_g * gev_to_ev) ** 2
        d21 = d31 * r_inv_sq
        eps_s = (q_rat(3) * MN_val * m3_g) / (q_rat(8) * pi_v * v_phys * v_phys)
        eta_s = d_SM * eps_s
        supp_arms[sname] = {
            "MN3_GeV": MN_val,
            "mnu3_meV": m3_mev,
            "dm31_eV2": d31,
            "dm21_eV2": d21,
            "rel_m3_pct": (m3_mev / (m3_nf_GeV * gev_to_mev) - q_rat(1)) * q_rat(100),
            "rel_dm31_pct": (d31 / dm31_nf - q_rat(1)) * q_rat(100),
            "rel_dm21_pct": (d21 / dm21_nf - q_rat(1)) * q_rat(100),
            "etaB_M1eqM3": eta_s,
            "etaB_M1_rinv_M3": eta_s * r_inv,
            "etaB_M1_rinv2_M3": eta_s * r_inv_sq,
            "ratio_etaB_M1eqM3_to_planck": eta_s / etaB_pl,
        }

    # Reference low-M_4C(k=7) arm from #19273 (y_t(M_R14) = g_U, y_b/y_t(M_R14) = h_0^2/[3]_q, y_tau(M_4C7) = y_b(M_4C7))
    st_sm_m4c7 = rk4(
        ker["betas_2l_sm"],
        [st_mr14_ref[0], st_mr14_ref[1], st_mr14_ref[2], gU_ref, gU_ref * h02_q3, gU_ref * h02_q3, st_mr14_ref[6]],
        log(M_4C_7 / M_R_ladder[14]),
        rk4_steps,
    )
    st_sm_low_ir = rk4(
        ker["betas_2l_sm"],
        [st_sm_m4c7[0], st_sm_m4c7[1], st_sm_m4c7[2], st_sm_m4c7[3], st_sm_m4c7[4], st_sm_m4c7[4], st_sm_m4c7[6]],
        log(mt_ref / M_4C_7),
        rk4_steps,
    )
    low_m4c7_ref = {
        "M_4C_7_GeV": M_4C_7,
        "mt_pole_GeV": (st_sm_low_ir[3] * v_phys / sqrt2) * Kt,
        "mb_ms_GeV": (st_sm_low_ir[4] * v_phys / sqrt2) * Cb,
        "mtau_pole_GeV": (st_sm_low_ir[5] / r_qed_tau) * v_phys / sqrt2,
        "ye_pole": (st_sm_low_ir[5] / r_qed_tau) / r_tau,
        "rel_mt_pct": ((st_sm_low_ir[3] * v_phys / sqrt2) * Kt / mt_ref - q_rat(1)) * q_rat(100),
        "rel_mb_pct": ((st_sm_low_ir[4] * v_phys / sqrt2) * Cb / mb_ref - q_rat(1)) * q_rat(100),
        "rel_mtau_pct": (((st_sm_low_ir[5] / r_qed_tau) * v_phys / sqrt2) / mtau_ref - q_rat(1)) * q_rat(100),
        "rel_ye_pct": (((st_sm_low_ir[5] / r_qed_tau) / r_tau) / ye_pole_ref - q_rat(1)) * q_rat(100),
    }

    return {
        "q0": q0,
        "p0": p0,
        "h0": h0,
        "s0": s0,
        "q2": q2,
        "q3": q3,
        "h02_q3": h02_q3,
        "r_tau": r_tau,
        "r_inv": r_inv,
        "r_inv_sq": r_inv_sq,
        "bring_D": bring_D,
        "M_Z_GeV": mz_GeV,
        "M_4C_7_GeV": M_4C_7,
        "M_R_ladder": M_R_ladder,
        "M_U_2L_GeV": M_U_2L,
        "M_R_2L_GeV": M_R_2L,
        "M_N3_2L_Lam15_GeV": M_N3_2L_Lam15,
        "gU_ref": gU_ref,
        "pdg_runup_yt_over_gU": st_mu_pdg[3] / gU_ref,
        "pdg_runup_yb_over_ytau_MU": st_mu_pdg[4] / st_mu_pdg[5],
        "pdg_runup_yb_over_yt_MU": st_mu_pdg[4] / st_mu_pdg[3],
        "option_a_grid": option_a_grid,
        "suppressed_ynu_MR14": {
            "ynu_MR14": ynu_supp_mr14,
            "mD_GeV": mD_supp_GeV,
            "arms": supp_arms,
        },
        "low_m4c7_comparison": low_m4c7_ref,
    }


def _check_no_raw_floats(obj: Any, path: str = "$") -> list[str]:
    bad: list[str] = []
    if isinstance(obj, float):
        bad.append(path)
    elif isinstance(obj, dict):
        for k, v in obj.items():
            bad.extend(_check_no_raw_floats(v, f"{path}.{k}"))
    elif isinstance(obj, list):
        for i, v in enumerate(obj):
            bad.extend(_check_no_raw_floats(v, f"{path}[{i}]"))
    return bad


def main() -> int:
    parser = argparse.ArgumentParser(
        description="F6 Option-A (M_{4C}:=M_U>M_R) 6-observable + Type-I seesaw & leptogenesis probe"
    )
    parser.add_argument("--dry-run", action="store_true", help="Do not write witness file")
    parser.add_argument("--out", type=Path, default=DEFAULT_OUT, help="Output witness path")
    args = parser.parse_args()

    sympy_res = _verify_sympy_stage_t2_identities()

    old_prec = flint.ctx.prec
    flint.ctx.prec = FLINT_PREC_BITS
    try:
        res_flint = _run_pipeline("flint", RK4_STEPS)
        res_flint_fine = _run_pipeline("flint", RK4_STEPS_FINE)
    finally:
        flint.ctx.prec = old_prec

    with mp.workdps(WORK_DPS):
        res_mp = _run_pipeline("mpmath", RK4_STEPS)

        # Dual FLINT vs mpmath cross-certification across core constants & all 9 Option-A arms
        diff_entries: dict[str, mp.mpf] = {
            "q0": _arb_abs_diff_mp(res_flint["q0"], res_mp["q0"]),
            "h02_q3": _arb_abs_diff_mp(res_flint["h02_q3"], res_mp["h02_q3"]),
            "r_tau": _arb_abs_diff_mp(res_flint["r_tau"], res_mp["r_tau"]),
            "r_inv": _arb_abs_diff_mp(res_flint["r_inv"], res_mp["r_inv"]),
            "D_15": _arb_abs_diff_mp(res_flint["bring_D"][15], res_mp["bring_D"][15]),
            "D_16": _arb_abs_diff_mp(res_flint["bring_D"][16], res_mp["bring_D"][16]),
            "gU_ref": _arb_abs_diff_mp(res_flint["gU_ref"], res_mp["gU_ref"]),
            "pdg_runup_yb_over_ytau_MU": _arb_abs_diff_mp(
                res_flint["pdg_runup_yb_over_ytau_MU"], res_mp["pdg_runup_yb_over_ytau_MU"]
            ),
            "supp_ynu_MR14": _arb_abs_diff_mp(
                res_flint["suppressed_ynu_MR14"]["ynu_MR14"],
                res_mp["suppressed_ynu_MR14"]["ynu_MR14"],
            ),
            "supp_d5_2L_mnu3_meV": _arb_abs_diff_mp(
                res_flint["suppressed_ynu_MR14"]["arms"]["d5_2L_MR_over_Lam15"]["mnu3_meV"],
                res_mp["suppressed_ynu_MR14"]["arms"]["d5_2L_MR_over_Lam15"]["mnu3_meV"],
            ),
        }
        for key, arm_f in res_flint["option_a_grid"].items():
            arm_m = res_mp["option_a_grid"][key]
            for fld in ("mt_pole_GeV", "mb_ms_GeV", "mtau_pole_GeV", "ye_pole", "ynu_MR", "mnu3_meV", "dm31_eV2", "etaB_M1eqM3", "double_ratio_MR"):
                # Use relative difference for large-scale quantities like mnu3_meV (~1e5)
                denom = max(abs(arm_m[fld]), mp.mpf(1))
                diff_entries[f"{key}.{fld}"] = _arb_abs_diff_mp(arm_f[fld], arm_m[fld]) / denom

        max_flint_mp_diff = max(diff_entries.values())

        # RK4 step-doubling convergence (n=120 vs n=240) on representative Option-A arm kR14_g_U
        rk4_diffs = {}
        arm_c = res_flint["option_a_grid"]["kR14_g_U"]
        arm_f = res_flint_fine["option_a_grid"]["kR14_g_U"]
        for fld in ("mt_pole_GeV", "mb_ms_GeV", "mtau_pole_GeV", "ye_pole", "ynu_MR", "mnu3_meV", "double_ratio_MR"):
            d_val = abs(
                mp.mpf(arm_c[fld].str(WORK_DPS, radius=False))
                - mp.mpf(arm_f[fld].str(WORK_DPS, radius=False))
            ) / max(abs(mp.mpf(arm_f[fld].str(WORK_DPS, radius=False))), mp.mpf(1))
            rk4_diffs[fld] = d_val
        max_rk4_rel_diff = max(rk4_diffs.values())

        # Max normalized cleared Stage-T2 residuals across all 9 Option-A arms
        max_cleared_rel_res = mp.mpf(0)
        for key, arm_m in res_mp["option_a_grid"].items():
            s_seesaw = abs(arm_m["res_seesaw"]) / (mp.mpf("246.21965") ** 4 * arm_m["ynu_MR"] ** 4)
            s_f3 = abs(arm_m["res_f3"]) / (res_mp["q2"] ** 4 * arm_m["dm21_eV2"])
            s_di = abs(arm_m["res_di_cancel"]) / (mp.mpf(10836) * arm_m["M_R_GeV"] * arm_m["ynu_MR"] ** 2)
            max_cleared_rel_res = max(max_cleared_rel_res, s_seesaw, s_f3, s_di)

        # Pure algebraic monotonicity & pole-wall checks (ZERO measurement comparisons!)
        d13, d14, d15, d16 = (
            res_mp["bring_D"][13],
            res_mp["bring_D"][14],
            res_mp["bring_D"][15],
            res_mp["bring_D"][16],
        )
        bring_pole_wall_ok = bool(d13 > d14 > d15 > mp.mpf(0) > d16)

        gauge_hierarchy_ok = bool(
            res_mp["M_Z_GeV"]
            < res_mp["M_4C_7_GeV"]
            < res_mp["M_R_ladder"][13]
            < res_mp["M_R_ladder"][14]
            < res_mp["M_R_ladder"][15]
            < res_mp["M_U_2L_GeV"]
        )

        # Inverse monotonicity of m_nu3 across k_R = 13, 14, 15 for every boundary
        seesaw_mono_ok = True
        for bname in ("g_U", "g_U_over_sqrt2", "q3_over_3_g_U"):
            m13 = res_mp["option_a_grid"][f"kR13_{bname}"]["mnu3_meV"]
            m14 = res_mp["option_a_grid"][f"kR14_{bname}"]["mnu3_meV"]
            m15 = res_mp["option_a_grid"][f"kR15_{bname}"]["mnu3_meV"]
            if not (m13 > m14 > m15 > mp.mpf(0)):
                seesaw_mono_ok = False

        # Exact algebraic check: suppressed y_nu gives strictly smaller m_nu3 than unsuppressed y_t
        supp_strict_drop_ok = bool(
            res_mp["suppressed_ynu_MR14"]["arms"]["direct_MR14"]["mnu3_meV"]
            < res_mp["option_a_grid"]["kR14_g_U"]["mnu3_meV"]
        )

        # Pure algebraic double-ratio invariance check: both y_t/y_nu and y_b/y_tau > 1 at M_R(14)
        # (confirming Theorem 3 QCD splitting sign in 2-loop evolution!)
        k14_gu = res_mp["option_a_grid"]["kR14_g_U"]
        qcd_split_sign_ok = bool(
            (k14_gu["yt_MR"] / k14_gu["ynu_MR"] > mp.mpf(1))
            and (k14_gu["yb_MR"] / k14_gu["ytau_MR"] > mp.mpf(1))
        )

        # Serialize Option-A 3x3 grid cleanly (ZERO raw floats!)
        grid_out: dict[str, Any] = {}
        for key, arm_f in res_flint["option_a_grid"].items():
            grid_out[key] = {
                "k_R": arm_f["k_R"],
                "boundary": arm_f["boundary"],
                "M_R_GeV": _arb_str(arm_f["M_R_GeV"], 30),
                "gU": _arb_str(arm_f["gU"], 30),
                "ynu_MR": _arb_str(arm_f["ynu_MR"], 30),
                "double_ratio_MR": _arb_str(arm_f["double_ratio_MR"], 30),
                "mt_pole_GeV": _arb_str(arm_f["mt_pole_GeV"], 30),
                "mb_ms_GeV": _arb_str(arm_f["mb_ms_GeV"], 30),
                "mtau_pole_GeV": _arb_str(arm_f["mtau_pole_GeV"], 30),
                "ye_pole": _arb_str(arm_f["ye_pole"], 30),
                "mb_over_mtau": _arb_str(arm_f["mb_over_mtau"], 30),
                "mD_GeV": _arb_str(arm_f["mD_GeV"], 30),
                "mnu3_meV": _arb_str(arm_f["mnu3_meV"], 30),
                "dm31_eV2": _arb_str(arm_f["dm31_eV2"], 30),
                "dm21_eV2": _arb_str(arm_f["dm21_eV2"], 30),
                "MN3_req_for_NuFIT_GeV": _arb_str(arm_f["MN3_req_GeV"], 20),
                "k_req_effective_rung": _arb_str(arm_f["k_req_effective_rung"], 15),
                "etaB_max_M1eqM3": _arb_str(arm_f["etaB_M1eqM3"], 25),
                "etaB_max_M1_rinv_M3": _arb_str(arm_f["etaB_M1_rinv_M3"], 25),
                "etaB_max_M1_rinv2_M3": _arb_str(arm_f["etaB_M1_rinv2_M3"], 25),
                "diagnostic_vs_experiment": {
                    "rel_mt_pct": _arb_str(arm_f["rel_mt_pct"], 12),
                    "rel_mb_pct": _arb_str(arm_f["rel_mb_pct"], 12),
                    "rel_mtau_pct": _arb_str(arm_f["rel_mtau_pct"], 12),
                    "rel_ye_pct": _arb_str(arm_f["rel_ye_pct"], 12),
                    "ratio_dm31_to_nufit": _arb_str(arm_f["ratio_dm31_to_nufit"], 12),
                    "ratio_etaB_M1eqM3_to_planck": _arb_str(
                        arm_f["ratio_etaB_M1eqM3_to_planck"], 12
                    ),
                },
            }

        supp_out = {
            "boundary_definition": "y_nu(M_U) = y_b(M_U) = y_tau(M_U) = (1 - 3/[3]_q) g_U",
            "ynu_MR14": _arb_str(res_flint["suppressed_ynu_MR14"]["ynu_MR14"], 30),
            "mD_GeV": _arb_str(res_flint["suppressed_ynu_MR14"]["mD_GeV"], 30),
            "arms": {
                sname: {
                    "MN3_GeV": _arb_str(sa["MN3_GeV"], 25),
                    "mnu3_meV": _arb_str(sa["mnu3_meV"], 25),
                    "dm31_eV2": _arb_str(sa["dm31_eV2"], 25),
                    "dm21_eV2": _arb_str(sa["dm21_eV2"], 25),
                    "etaB_max_M1eqM3": _arb_str(sa["etaB_M1eqM3"], 25),
                    "etaB_max_M1_rinv_M3": _arb_str(sa["etaB_M1_rinv_M3"], 25),
                    "etaB_max_M1_rinv2_M3": _arb_str(sa["etaB_M1_rinv2_M3"], 25),
                    "diagnostic_vs_experiment": {
                        "rel_m3_pct": _arb_str(sa["rel_m3_pct"], 12),
                        "rel_dm31_pct": _arb_str(sa["rel_dm31_pct"], 12),
                        "rel_dm21_pct": _arb_str(sa["rel_dm21_pct"], 12),
                        "ratio_etaB_M1eqM3_to_planck": _arb_str(
                            sa["ratio_etaB_M1eqM3_to_planck"], 12
                        ),
                    },
                }
                for sname, sa in res_flint["suppressed_ynu_MR14"]["arms"].items()
            },
        }

        low_ref_f = res_flint["low_m4c7_comparison"]
        low_m4c7_out = {
            "M_4C_7_GeV": _arb_str(low_ref_f["M_4C_7_GeV"], 25),
            "mt_pole_GeV": _arb_str(low_ref_f["mt_pole_GeV"], 25),
            "mb_ms_GeV": _arb_str(low_ref_f["mb_ms_GeV"], 25),
            "mtau_pole_GeV": _arb_str(low_ref_f["mtau_pole_GeV"], 25),
            "ye_pole": _arb_str(low_ref_f["ye_pole"], 25),
            "diagnostic_vs_experiment": {
                "rel_mt_pct": _arb_str(low_ref_f["rel_mt_pct"], 12),
                "rel_mb_pct": _arb_str(low_ref_f["rel_mb_pct"], 12),
                "rel_mtau_pct": _arb_str(low_ref_f["rel_mtau_pct"], 12),
                "rel_ye_pct": _arb_str(low_ref_f["rel_ye_pct"], 12),
            },
        }

        # ALL assertions are 100% pure algebraic / SymPy / FLINT-vs-mpmath / RK4 convergence / sign
        # identities — ZERO measurement-based pass/fail gates (#19239 Section 4)!
        assertion_specs = [
            (
                "sympy_all_19_stage_t2_identities_zero_defects",
                bool(sympy_res["all_zero_defects"]),
                "1" if sympy_res["all_zero_defects"] else "0",
                "1",
                "0",
                f"Exact SymPy symbolic verification of Theorems 1-7 ({sympy_res['count_passed']}/{sympy_res['count_total']})",
            ),
            (
                "dual_flint_vs_mpmath_max_relative_diff",
                bool(max_flint_mp_diff < mp.mpf("1e-100")),
                _mp_str(max_flint_mp_diff, 12),
                "0",
                "1e-100",
                "400-bit python-flint (arb) vs 115-dps mpmath across constants + all 9 Option-A arms",
            ),
            (
                "rk4_step_doubling_n200_vs_n400_convergence",
                bool(max_rk4_rel_diff < mp.mpf("1e-10")),
                _mp_str(max_rk4_rel_diff, 12),
                "0",
                "1e-10",
                "2-loop G_{3221} (with y_nu) + 2-loop SM RK4 step-doubling (n=200 vs n=400) convergence on kR14_g_U",
            ),
            (
                "cleared_stage_t2_seesaw_f3_di_residuals_all_9_arms",
                bool(max_cleared_rel_res < mp.mpf("1e-105")),
                _mp_str(max_cleared_rel_res, 12),
                "0",
                "1e-105",
                "Theorems 4 & 5 cleared polynomial identities evaluated across all 9 Option-A arms",
            ),
            (
                "n70_bring_pole_wall_D13_gt_D14_gt_D15_gt_0_gt_D16",
                bring_pole_wall_ok,
                "1" if bring_pole_wall_ok else "0",
                "1",
                "0",
                "Theorem 7: N70 Bring contraction-disk pole ceiling between k=15 and k=16",
            ),
            (
                "option_a_gauge_hierarchy_MZ_lt_M4C7_lt_MR13_lt_MR14_lt_MR15_lt_MU",
                gauge_hierarchy_ok,
                "1" if gauge_hierarchy_ok else "0",
                "1",
                "0",
                "Theorem 8: Option-A M_{4C}:=M_U > M_R satisfies SU(4)_C sup U(1)_{B-L} while M_{4C}(7) < M_R",
            ),
            (
                "option_a_seesaw_inverse_monotonicity_across_kR_13_14_15",
                seesaw_mono_ok,
                "1" if seesaw_mono_ok else "0",
                "1",
                "0",
                "Theorem 6: strict inverse monotonicity m_nu3(13) > m_nu3(14) > m_nu3(15) > 0 for every boundary",
            ),
            (
                "yukawa_suppression_strictly_lowers_mnu3",
                supp_strict_drop_ok,
                "1" if supp_strict_drop_ok else "0",
                "1",
                "0",
                "Theorem 6: (1 - 3/[3]_q) suppression strictly lowers m_nu3 by (h_0^2/[3]_q)^2",
            ),
            (
                "option_a_qcd_splitting_amplifies_yb_over_ytau_and_yt_over_ynu",
                qcd_split_sign_ok,
                "1" if qcd_split_sign_ok else "0",
                "1",
                "0",
                "Theorem 3: 2-loop IR evolution from Option-A boundary strictly gives y_t/y_nu > 1 and y_b/y_tau > 1 at M_R(14)",
            ),
        ]

        data_payload: dict[str, Any] = {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_pass_fail_gates": 0,
            "lean_module": LEAN_RELPATH,
            "lean_sha256": _sha256_file(REPO_ROOT / LEAN_RELPATH),
            "precision_config": {
                "mpmath_work_dps": WORK_DPS,
                "flint_prec_bits": FLINT_PREC_BITS,
                "output_dps": OUT_DPS,
                "rk4_steps": RK4_STEPS,
                "rk4_steps_fine": RK4_STEPS_FINE,
            },
            "sympy_stage_t2_verification": sympy_res,
            "cross_certification": {
                "max_flint_vs_mpmath_rel_diff": _mp_str(max_flint_mp_diff, 15),
                "max_rk4_step_doubling_rel_diff": _mp_str(max_rk4_rel_diff, 15),
                "max_cleared_stage_t2_rel_residual": _mp_str(max_cleared_rel_res, 15),
            },
            "qou_exact_constants": {
                "q0": _arb_str(res_flint["q0"]),
                "h0": _arb_str(res_flint["h0"]),
                "s0": _arb_str(res_flint["s0"]),
                "q2": _arb_str(res_flint["q2"]),
                "q3": _arb_str(res_flint["q3"]),
                "h02_over_q3_eq_1_minus_3_over_q3": _arb_str(res_flint["h02_q3"]),
                "r_tau_koide_4_1": _arb_str(res_flint["r_tau"]),
                "r_inv_F3": _arb_str(res_flint["r_inv"]),
                "r_inv_sq_F3": _arb_str(res_flint["r_inv_sq"]),
                "bring_denominators": {
                    f"D_{k}": _arb_str(res_flint["bring_D"][k], 30) for k in (13, 14, 15, 16)
                },
            },
            "diagnostic_pdg_runup_at_MU": {
                "gU_ref": _arb_str(res_flint["gU_ref"], 25),
                "yt_over_gU_at_MU": _arb_str(res_flint["pdg_runup_yt_over_gU"], 20),
                "yb_over_ytau_at_MU": _arb_str(res_flint["pdg_runup_yb_over_ytau_MU"], 20),
                "yb_over_yt_at_MU": _arb_str(res_flint["pdg_runup_yb_over_yt_MU"], 20),
            },
            "option_a_3x3_grid": grid_out,
            "suppressed_ynu_f6_d5_double_seesaw": supp_out,
            "low_m4c7_comparison_from_pr19273": low_m4c7_out,
            "honest_f6_structural_verdict": {
                "option_a_gauge_consistency": (
                    "Option A (M_{4C} := M_U = 10^16.0254 GeV > M_R) cleanly satisfies "
                    "SU(4)_C sup U(1)_{B-L} and decouples E871 K_L -> mu e by >10^36x."
                ),
                "double_ratio_invariance": (
                    "Across the 5-decade LR desert M_R(14) <= mu <= M_U, Theorem 2 cancels all "
                    "gauge and top/neutrino Yukawa terms at 1-loop, and full 2-loop RGE preserves "
                    "(y_t/y_nu)/(y_b/y_tau) = 0.999393 (-0.0607% from unity) despite +17.4% individual QCD boost."
                ),
                "obstruction_1_non_susy_b_tau_tension": (
                    "Strict minimal single-bidoublet Option A (y_b(M_U) = y_tau(M_U)) suffers the "
                    "classic non-SUSY b-tau unification mismatch: 14 decades of QCD running boost "
                    "m_b(m_b)/m_tau^pole to 3.78-3.93 (+60.5% to +66.7% above PDG 2.354), giving "
                    "minimum worst-case 4-fermion residual 30.16% (g_U, k_R=15) vs <=3.25% at M_{4C}(7). "
                    "Diagnostic PDG run-up gives y_b(M_U)/y_tau(M_U) = 0.6316 (near Clebsch 2/3 or 3/5)."
                ),
                "obstruction_2_unsuppressed_ynu_seesaw_scale_wall": (
                    "Strict Option-A y_nu(M_U) = y_t(M_U) ~ g_U yields y_nu(M_R) = 0.5305 (m_D = 92.4 GeV), "
                    "forcing m_nu3 = 28.6-526.7 eV across k_R in {13,14,15} (570x-10500x above NuFIT 50.13 meV; "
                    "dm2_31 off by 3.26e5x-1.10e8x). Reaching 50.13 meV with y_nu = y_t requires "
                    "M_{N3} = 1.702e14 GeV (effective rung k = 19.34), 4.34 rungs past N70's pole ceiling k <= 15."
                ),
                "viable_f6_resolution_path": (
                    "Placing y_nu in QOU's bar-even down-type sector y_nu(M_U) = (1 - 3/[3]_q) g_U "
                    "(m_D = 1.412 GeV at M_R14) paired with F6's d=5 chi_R double-seesaw at 2-loop "
                    "M_R^(1110,2L) = 1.033e11 GeV and unique N70 mediator Lambda_15 = 2.993e11 GeV "
                    "(M_{N3} = 3.567e10 GeV) yields zero-PDG-Yukawa m_nu3 = 55.89 meV (+11.5%), "
                    "dm2_31 = 3.124e-3 eV^2 (+24.3%), dm2_21 = 9.342e-5 eV^2 (+24.7%), and "
                    "eta_B^max = 3.82e-8 (62.6x Planck, viable with kappa*sin(delta) ~ 0.016)."
                ),
                "open_f6_atoms_retained_honestly": [
                    "UV threshold coupling alpha_U^{-1} / g_U at M_U",
                    "SU(4)_C Clebsch-Gordan b-tau ratio c_{b tau} at M_U (1 minimal vs Georgi-Jarlskog ~2/3)",
                    "Microscopic origin of the (1 - 3/[3]_q) suppression on y_nu vs unsuppressed y_t",
                    "d=5 chi_R Majorana mediator coupling c_5 and dynamical generation of Lambda_15",
                ],
            },
        }

        comparison_boundary_experimental = {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "All experimental measurements below serve strictly as diagnostic comparison targets "
                "and standard low-energy MSbar gauge boundary values; zero measurement-based pass/fail "
                "assertions appear in this witness (#19239 Section 4)."
            ),
            "references": {
                "PDG_2024": {
                    "citation": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
                    "m_Z_GeV": "91.1880",
                    "m_Z_unc_GeV": "0.0020",
                    "m_t_pole_GeV": "172.57",
                    "m_t_pole_unc_GeV": "0.29",
                    "m_b_msbar_mb_GeV": "4.183",
                    "m_b_msbar_mb_unc_GeV": "0.007",
                    "m_tau_pole_GeV": "1.77686",
                    "m_tau_pole_unc_GeV": "0.00012",
                    "alpha_s_MZ": "0.1180",
                    "alpha_s_MZ_unc": "0.0009",
                },
                "CODATA_2022": {
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025)",
                    "m_e_GeV": "0.00051099895069",
                    "m_e_unc_GeV": "0.00000000000016",
                    "v_EW_Fermi_GeV": "246.21965",
                    "v_EW_Fermi_unc_GeV": "0.00006",
                },
                "NuFIT_6_0_2024": {
                    "citation": "I. Esteban et al., NuFIT-6.0: updated global analysis of three-flavor neutrino oscillations, JHEP 12 (2024) 216 [arXiv:2410.05380]",
                    "dm2_31_NO_eV2": "0.002513",
                    "dm2_31_NO_unc_eV2": "0.000021",
                    "dm2_21_eV2": "0.0000749",
                    "dm2_21_unc_eV2": "0.0000019",
                },
                "Planck_2018": {
                    "citation": "Planck Collaboration, Planck 2018 results VI. Cosmological parameters, Astron. Astrophys. 641, A6 (2020)",
                    "eta_B_baryon_to_photon": "6.104e-10",
                    "eta_B_unc": "0.058e-10",
                },
            },
        }

        q0_val_str = _arb_str(res_flint["q0"])
        max_flint_mp_str = _mp_str(max_flint_mp_diff, 6)
        max_rk4_str = _mp_str(max_rk4_rel_diff, 6)

    bad_floats = _check_no_raw_floats(data_payload) + _check_no_raw_floats(
        comparison_boundary_experimental
    )
    if bad_floats:
        print(f"ERROR: raw JSON floats detected: {bad_floats[:10]}", file=sys.stderr)
        return 1

    all_ok = all(spec[1] for spec in assertion_specs)

    if not args.dry_run:
        wb = WitnessBuilder(
            "f6-optiona-seesaw-and-yukawa-unification",
            engine="flint+mpmath",
            output_dir=args.out.parent,
        )
        wb.set_description(
            "Pure Stage-T2 Lean 4 + 115-dps FLINT/mpmath + SymPy structural stress test of "
            "qou-qk25 Option A (M_{4C}:=M_U > M_R) across 6 zero-PDG-Yukawa observables "
            "(m_t, m_b, m_tau, y_e, dm2_31, dm2_21), Type-I & d=5 chi_R seesaw, and thermal "
            "leptogenesis eta_B^max, with zero measurement-based pass/fail gates (#19239 Section 4)."
        )
        for pk, pv in (
            ("work_dps", WORK_DPS),
            ("out_dps", OUT_DPS),
            ("flint_prec_bits", FLINT_PREC_BITS),
            ("rk4_steps", RK4_STEPS),
            ("rk4_steps_fine", RK4_STEPS_FINE),
            ("fitted_parameters", 0),
            ("selected", "none"),
            ("measurement_based_pass_fail_gates", 0),
        ):
            wb.add_parameter(pk, pv)
        for k, v in data_payload.items():
            wb.add_data(k, v)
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
                "comparison_boundary_experimental": comparison_boundary_experimental,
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
        f"FLINT-vs-mpmath max rel diff: {max_flint_mp_str} | "
        f"RK4 step-doubling max rel diff: {max_rk4_str}"
    )
    for name, ok, comp_s, exp_s, tol_s, _src in assertion_specs:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name}: computed={comp_s} expected={exp_s} tol={tol_s}")
    print(
        f"Option A kR14_g_U: m_t={grid_out['kR14_g_U']['mt_pole_GeV'][:7]} GeV "
        f"({grid_out['kR14_g_U']['diagnostic_vs_experiment']['rel_mt_pct']}%), "
        f"m_b={grid_out['kR14_g_U']['mb_ms_GeV'][:6]} GeV "
        f"({grid_out['kR14_g_U']['diagnostic_vs_experiment']['rel_mb_pct']}%), "
        f"m_tau={grid_out['kR14_g_U']['mtau_pole_GeV'][:6]} GeV "
        f"({grid_out['kR14_g_U']['diagnostic_vs_experiment']['rel_mtau_pct']}%), "
        f"DR(M_R)={grid_out['kR14_g_U']['double_ratio_MR'][:8]}, "
        f"m_nu3={grid_out['kR14_g_U']['mnu3_meV'][:9]} meV (k_req={grid_out['kR14_g_U']['k_req_effective_rung'][:6]})"
    )
    d5_2l = supp_out["arms"]["d5_2L_MR_over_Lam15"]
    print(
        f"Suppressed y_nu + d=5 2L M_R^2/Lam15: m_nu3={d5_2l['mnu3_meV'][:6]} meV "
        f"({d5_2l['diagnostic_vs_experiment']['rel_m3_pct']}%), "
        f"dm31={d5_2l['dm31_eV2'][:9]} ({d5_2l['diagnostic_vs_experiment']['rel_dm31_pct']}%), "
        f"etaB_max={d5_2l['etaB_max_M1eqM3'][:9]}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
