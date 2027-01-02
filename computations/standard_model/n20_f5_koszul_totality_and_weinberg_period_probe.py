#!/usr/bin/env python3
# polynomial_q_not_applicable: 115/85-dps dual python-flint (arb) + mpmath + SymPy probe certifying QOU.StandardModel.N20F5KoszulTotalityAndWeinbergPeriodRootBridge (N20 continuous statistics dichotomy, Koszul epsilon=+1 lock, finite-level Koszul-Symmetric product duality P_M^ext * P_M^bos = P_M^sq, N20<->N70<->N32 deck-dual lock Dbar_{2m+1} = 1 + h K_m > 1 vs D_15 > 0 > D_17 bosonic pole wall; F5 custodial Weinberg period t_F = [2]_q^2 = 4 + h^2, exact single-desert (109, 67) laws & alpha_s obstruction, complete 5-candidate N64 bulk-gap ordering, conj:weinberg-angle-categorical Hoefsmit single-generator collapse no-go s_Hecke > 1/2 > 3/8, and exact 571-cleared two-stage Left-Right (1,1,0) period inversion resolving the single-desert obstruction).
"""115/85-dps dual python-flint + mpmath + SymPy probe for Root N20 (Koszul
Exterior Totality & N70/N32 Deck-Dual Lock) and F5 (Custodial Weinberg Period,
Single-Desert Strong-Coupling Obstruction, Hoefsmit No-Go & Exact 571-Cleared
Two-Stage Left-Right Period Inversion).

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 [Field],
0 R/C/Q, 0 Matrix, 0 Classical, 0 by_contra):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N20F5KoszulTotalityAndWeinbergPeriodRootBridge.lean

Strict precision, anti-fit, and Owner Ruling #23 provenance invariants:
  - Working precision: WORK_DPS = 115 via `with mp.workdps(WORK_DPS):` ONLY
    (zero import-time or global mp.dps mutation) and FLINT `arb` at 115 dps.
  - Output precision: OUT_DPS = 85 digits.
  - Anchor: proton pin q_0 = q_at(115) (`q0Anchor = "proton"`).
  - Zero float64 entry points, zero `import math`, zero 4+ sig-digit float literals.
  - Zero fitted parameters (`fitted_parameters = 0`, `fake_retirements = 0`).
  - Authoritative PDG 2024 & CODATA 2022 electroweak benchmarks live strictly
    in `comparison_boundary_experimental` (`role = "experimental_comparison_target_only"`).
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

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

import flint  # noqa: E402
from flint import arb  # noqa: E402
from mpmath import mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

# Owner tap 2026-12-26 12:56Z ("Swap and cascade"): the model's M_Z is the paper's two-stage
# on-shell value (conditional on conj:wz-carrier-fibre-surface-mass); PDG M_Z is comparison-only.
_QOU_MZ_STR = __import__("json").loads(
    (__import__("pathlib").Path(__file__).resolve().parent / "weinberg-two-stage-chiral-threshold.witness.json").read_text()
)["data"]["calibration_and_electroweak_scales"]["MZ_qou_onshell_GeV_85dps"]


WORK_DPS = 115
FLINT_DPS = 115
OUT_DPS = 85
PRODUCT_DEPTH_M = 40

# Strictly isolated experimental comparison boundary (NEVER enters any QOU derivation)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "owner_ruling": (
        "#23 (comparison against external experimental datasets requires explicit "
        "citation and provenance; zero experimental values enter QOU predictions)"
    ),
    "benchmarks": {
        "sin2_theta_W_MZ_MSbar": {
            "value": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
            "uncertainty": "0.00004",
            "unit": "dimensionless",
            "citation": "PDG 2024 (Electroweak Model Review, MS-bar at M_Z)",
        },
        "inv_alpha_EM_MZ_MSbar": {
            "value": "127.951",
            "uncertainty": "0.009",
            "unit": "dimensionless",
            "citation": "PDG 2024 (Electroweak Model Review, MS-bar at M_Z)",
        },
        "alpha_s_MZ": {
            "value": "0.1180",
            "uncertainty": "0.0009",
            "unit": "dimensionless",
            "citation": "PDG 2024 (QCD world average at M_Z)",
        },
        "M_Z_GeV": {
            "value": "91.1880",
            "uncertainty": "0.0020",
            "unit": "GeV",
            "citation": "PDG 2024 (LEP Z-boson mass)",
        },
        "inv_alpha_EM_0": {
            "value": "137.035999177",
            "uncertainty": "0.000000021",
            "unit": "dimensionless",
            "citation": "CODATA 2022 / PDG 2024 (fine-structure constant inverse at q^2 = 0)",
        },
    },
}


def _arb_str(x: arb, dps: int = OUT_DPS) -> str:
    return x.str(dps, radius=False)


def _arb_sci(x: arb, digits: int = 10) -> str:
    return x.str(digits, radius=False)


def run_sympy_exact_checks() -> dict[str, bool]:
    """Verify all Pillar I (N20) and Pillar II (F5) algebraic identities symbolically."""
    q, x, eps = sp.symbols("q x eps", positive=True)
    qi = sp.Integer(1) / q
    h = q - qi
    bulk_gap = q + qi - 2
    q2 = q + qi
    q4 = q**3 + q + qi + qi**3

    # 1. N20 negative statistics cleared pole wall u_m(-eps, q^(2m+1)/eps, qi) = 0
    pole_wall_ok = True
    for m in range(0, 6):
        x_wall = q ** (2 * m + 1) / eps
        u_wall = 1 + (-eps) * x_wall * qi ** (2 * m + 1)
        if sp.simplify(u_wall) != 0:
            pole_wall_ok = False

    # 2. N20 finite-level Koszul-Symmetric product duality P_M^ext * P_M^bos = P_M^sq
    duality_ok = True
    p_ext = sp.Integer(1)
    p_bos = sp.Integer(1)
    p_sq = sp.Integer(1)
    for m in range(0, 6):
        p_ext *= 1 + x * qi ** (2 * m + 1)
        p_bos *= 1 - x * qi ** (2 * m + 1)
        p_sq *= 1 - x**2 * qi ** (4 * m + 2)
        if sp.simplify(p_ext * p_bos - p_sq) != 0:
            duality_ok = False

    # 3. N20 <-> N70 <-> N32 deck-dual lock for m = 0..8
    deck_dual_ok = True
    for m in range(0, 9):
        n = 2 * m + 1
        d_n = 1 - h * q**n
        dbar_n = 1 + h * qi**n
        u_ext = 1 + h * qi**n
        u_bos_mir = 1 - h * q**n
        w_fg = q**n - qi**n
        monotone_form = 1 - q ** (2 * m) * (q**2 - 1)
        if (
            sp.simplify(dbar_n - u_ext) != 0
            or sp.simplify(d_n - u_bos_mir) != 0
            or sp.simplify(d_n - monotone_form) != 0
            or sp.simplify(d_n * dbar_n - (1 - h * w_fg - bulk_gap * (bulk_gap + 4)))
            != 0
        ):
            deck_dual_ok = False

    # 4. F5 N64 bulk-gap factorizations for t_F - t_G and t_Q - t_F
    t_G = sp.Integer(4)
    t_F = q2**2
    t_Q = q4
    f5_gap_ok = (
        sp.simplify((t_F - t_G) - bulk_gap * (bulk_gap + 4)) == 0
        and sp.simplify((t_Q - t_F) - q2 * bulk_gap * (bulk_gap + 3)) == 0
        and sp.simplify(t_Q - (q2**3 - 2 * q2)) == 0
    )

    # 5. F5 single-desert exact (109, 67) laws & F18 coupling triangle
    uU, tau = sp.symbols("uU tau")
    L = 30 * tau
    u1 = uU + 123 * tau
    u2 = uU - 95 * tau
    u3 = uU - 210 * tau
    uEM = (5 * u1 + 3 * u2) / 3
    sm1_tri = 115 * u1 - 333 * u2 + 218 * u3
    single_desert_ok = (
        sp.simplify(24 * u2 - (9 * uEM - 109 * L)) == 0
        and sp.simplify(8 * u3 - (3 * uEM - 67 * L)) == 0
        and sp.simplify(67 * (9 * uEM - 24 * u2) - 109 * (3 * uEM - 8 * u3)) == 0
        and sp.simplify(69 * uEM - 402 * u2 + 218 * u3) == 0
        and sp.simplify(sm1_tri) == 0
    )

    # 6. F5 two-stage LR (1,1,0) exact 571-cleared inversion & 2284 effective-period separation
    tauIR, tauUV = sp.symbols("tauIR tauUV")
    LIR = 30 * tauIR
    LUV = 30 * tauUV
    u1_ts = uU + 3 * tauUV + 123 * tauIR
    u2_ts = uU - 85 * tauUV - 95 * tauIR
    u3_ts = uU - 210 * tauUV - 210 * tauIR
    uEM_ts = (5 * u1_ts + 3 * u2_ts) / 3
    tri_ts = 115 * u1_ts - 333 * u2_ts + 218 * u3_ts
    two_stage_ok = (
        sp.simplify(24 * u2_ts - (9 * uEM_ts - 109 * LIR - 44 * LUV)) == 0
        and sp.simplify(8 * u3_ts - (3 * uEM_ts - 67 * LIR - 48 * LUV)) == 0
        and sp.simplify(571 * LUV - (402 * u2_ts - 69 * uEM_ts - 218 * u3_ts)) == 0
        and sp.simplify(571 * LUV + tri_ts) == 0
        and sp.simplify(571 * LIR - (75 * uEM_ts - 288 * u2_ts + 88 * u3_ts)) == 0
        and sp.simplify(571 * (LIR + LUV) - (6 * uEM_ts + 114 * u2_ts - 130 * u3_ts))
        == 0
        and sp.simplify(
            109 * (3 * uEM_ts - 8 * u3_ts)
            - 67 * (9 * uEM_ts - 24 * u2_ts)
            - 2284 * LUV
        )
        == 0
    )

    # 7. Hoefsmit single-generator collapse defect identities
    s_hecke = q**8 / (q**8 + 1)
    hoefsmit_ok = (
        sp.simplify(2 * (q**8 + 1) * s_hecke - (q**8 + 1) - (q**8 - 1)) == 0
        and sp.simplify(8 * (q**8 + 1) * s_hecke - 3 * (q**8 + 1) - (5 * q**8 - 3))
        == 0
    )

    return {
        "n20_negative_statistics_cleared_pole_wall": bool(pole_wall_ok),
        "n20_koszul_symmetric_product_duality_M0_to_6": bool(duality_ok),
        "n20_n70_n32_deck_dual_lock_m0_to_8": bool(deck_dual_ok),
        "f5_n64_bulk_gap_factorizations": bool(f5_gap_ok),
        "f5_n34_single_desert_109_67_and_triangle": bool(single_desert_ok),
        "f5_two_stage_lr_571_cleared_inversion": bool(two_stage_ok),
        "f5_hoefsmit_single_generator_collapse_defects": bool(hoefsmit_ok),
    }


def main() -> int:
    t0 = time.perf_counter()

    # Exact symbolic verification
    sympy_checks = run_sympy_exact_checks()

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        q0_str_115 = mp.nstr(q0_mp, WORK_DPS)
        q0_str_85 = fmt(q0_mp, OUT_DPS)

        flint.ctx.dps = FLINT_DPS
        q0_a = arb(q0_str_115)
        qi_a = arb(1) / q0_a
        h_a = q0_a - qi_a
        q2_a = q0_a + qi_a
        bulk_gap_a = q2_a - arb(2)
        q4_a = q0_a**3 + q0_a + qi_a + qi_a**3

        # === Pillar I: N20 Koszul-Symmetric Duality & N70/N32 Deck-Dual Lock (FLINT 115 dps) ===
        # Finite-level products at x = 1 (inside 0 < x < q_0) and at the m=0 bosonic pole wall x = q_0
        p_ext_1_a = arb(1)
        p_bos_1_a = arb(1)
        p_sq_1_a = arb(1)
        p_ext_q_a = arb(1)
        p_bos_q_a = arb(1)
        for m in range(PRODUCT_DEPTH_M):
            km = qi_a ** (2 * m + 1)
            p_ext_1_a *= arb(1) + km
            p_bos_1_a *= arb(1) - km
            p_sq_1_a *= arb(1) - km**2
            p_ext_q_a *= arb(1) + q0_a * km
            p_bos_q_a *= arb(1) - q0_a * km

        duality_residual_1_a = abs(p_ext_1_a * p_bos_1_a - p_sq_1_a)
        pole_wall_bos_residual_a = abs(p_bos_q_a)
        interior_order_ok = bool(
            arb(0) < p_bos_1_a
            and p_bos_1_a < arb(1)
            and arb(1) < p_ext_1_a
            and p_ext_1_a * p_bos_1_a < arb(1) - qi_a**2 + arb("1e-100")
            and arb(2) < p_ext_q_a
        )

        # N20 <-> N70 <-> N32 deck-dual checks across m = 0..10 (n = 1..21)
        d15_a = arb(1) - h_a * (q0_a**15)
        d17_a = arb(1) - h_a * (q0_a**17)
        dbar15_a = arb(1) + h_a * (qi_a**15)
        dbar17_a = arb(1) + h_a * (qi_a**17)
        max_deck_norm_residual_a = arb(0)
        n20_all_dbar_gt1 = True
        for m in range(0, 12):
            n = 2 * m + 1
            dn = arb(1) - h_a * (q0_a**n)
            dbarn = arb(1) + h_a * (qi_a**n)
            if not bool(dbarn > arb(1)):
                n20_all_dbar_gt1 = False
            w_fg = q0_a**n - qi_a**n
            rhs = arb(1) - h_a * w_fg - bulk_gap_a * (bulk_gap_a + arb(4))
            res = abs(dn * dbarn - rhs)
            if bool(res > max_deck_norm_residual_a):
                max_deck_norm_residual_a = res

        n70_ceiling_dichotomy_ok = bool(
            d15_a > arb(0) and d17_a < arb(0) and dbar17_a > arb(1) and n20_all_dbar_gt1
        )

        # === Pillar II: F5 Custodial Period, 5 Candidates, Hoefsmit No-Go & 571-Cleared Two-Stage LR ===
        t_G_a = arb(4)
        t_211_a = arb(2) + q2_a
        t_22_a = arb(2) * q2_a
        t_F_a = q2_a**2
        t_Q_a = q4_a
        q0_pow8_a = q0_a**8
        s_hecke_a = q0_pow8_a / (q0_pow8_a + arb(1))

        # Proton-pin constructive brackets matching Lean Theorems 4 & 9
        q0_pin_ok = bool(
            arb(1109978) <= arb(1000000) * q0_a
            and arb(1000000) * q0_a <= arb(1109979)
        )
        tF_bracket_ok = bool(
            arb(4043) < arb(1000) * t_F_a and arb(1000) * t_F_a < arb(4044)
        )
        tQ_bracket_ok = bool(
            arb(4109) < arb(1000) * t_Q_a and arb(1000) * t_Q_a < arb(4110)
        )
        q8_bracket_ok = bool(
            arb(230) < arb(100) * q0_pow8_a and arb(100) * q0_pow8_a < arb(231)
        )
        hoefsmit_bracket_ok = bool(
            arb(696) < arb(1000) * s_hecke_a and arb(1000) * s_hecke_a < arb(698)
        )
        five_period_order_ok = bool(
            t_G_a < t_211_a and t_211_a < t_22_a and t_22_a < t_F_a and t_F_a < t_Q_a
        )

        # N64 bulk-gap factorization residuals
        gap_tF_tG_res_a = abs((t_F_a - t_G_a) - bulk_gap_a * (bulk_gap_a + arb(4)))
        gap_tQ_tF_res_a = abs(
            (t_Q_a - t_F_a) - q2_a * bulk_gap_a * (bulk_gap_a + arb(3))
        )

        # === Strictly isolated post-hoc comparison against PDG 2024 (Owner Ruling #23) ===
        bm = COMPARISON_BOUNDARY_EXPERIMENTAL["benchmarks"]
        sW_exp = arb(bm["sin2_theta_W_MZ_MSbar"]["value"])
        sW_unc = arb(bm["sin2_theta_W_MZ_MSbar"]["uncertainty"])
        uEM_exp = arb(bm["inv_alpha_EM_MZ_MSbar"]["value"])
        alpha_s_exp = arb(bm["alpha_s_MZ"]["value"])
        alpha_s_unc = arb(bm["alpha_s_MZ"]["uncertainty"])
        mZ_qou = arb(_QOU_MZ_STR)  # two-stage on-shell M_Z
        u2_exp = uEM_exp * sW_exp
        u3_exp = arb(1) / alpha_s_exp

        # 1-loop single-desert evaluations at all five 4D F5 candidates (post-hoc using PDG u_EM(M_Z))
        def _compare_sW_desert(t_val: arb) -> arb:
            return (arb(9) * uEM_exp - arb(109) * t_val) / (arb(24) * uEM_exp)

        def _compare_u3_desert(t_val: arb) -> arb:
            return (arb(3) * uEM_exp - arb(67) * t_val) / arb(8)

        sW_G_vs_exp = _compare_sW_desert(t_G_a)
        sW_211_vs_exp = _compare_sW_desert(t_211_a)
        sW_22_vs_exp = _compare_sW_desert(t_22_a)
        sW_F_vs_exp = _compare_sW_desert(t_F_a)
        sW_Q_vs_exp = _compare_sW_desert(t_Q_a)
        u3_F_desert_vs_exp = _compare_u3_desert(t_F_a)
        alpha_s_F_desert_vs_exp = arb(1) / u3_F_desert_vs_exp

        # Exact single-desert periods inferred independently from sin^2 theta_W and alpha_s
        t_W_1L_exp = (arb(9) * uEM_exp - arb(24) * u2_exp) / arb(109)
        t_s_1L_exp = (arb(3) * uEM_exp - arb(8) * u3_exp) / arb(67)
        desert_period_gap = t_s_1L_exp - t_W_1L_exp

        # Z-scores of F5 candidates and collapsed Hoefsmit no-go vs PDG 2024 sin^2 theta_W
        z_tF_1L = abs(sW_F_vs_exp - sW_exp) / sW_unc
        z_tG_1L = abs(sW_G_vs_exp - sW_exp) / sW_unc
        z_tQ_1L = abs(sW_Q_vs_exp - sW_exp) / sW_unc
        z_hoefsmit = abs(s_hecke_a - sW_exp) / sW_unc
        z_alphas_desert_tF = abs(alpha_s_F_desert_vs_exp - alpha_s_exp) / alpha_s_unc

        # Exact 571-cleared two-stage Left-Right (1,1,0) inversion at PDG 2024 (u_EM, u_2, u_3)
        L_UV_inv_a = (arb(402) * u2_exp - arb(69) * uEM_exp - arb(218) * u3_exp) / arb(571)
        L_IR_inv_a = (arb(75) * uEM_exp - arb(288) * u2_exp + arb(88) * u3_exp) / arb(571)
        L_tot_inv_a = L_IR_inv_a + L_UV_inv_a
        L_eff_W_check = L_IR_inv_a + (arb(44) / arb(109)) * L_UV_inv_a
        L_eff_s_check = L_IR_inv_a + (arb(48) / arb(67)) * L_UV_inv_a
        inv_res_W = abs(L_eff_W_check - t_W_1L_exp)
        inv_res_s = abs(L_eff_s_check - t_s_1L_exp)
        two_pi_a = arb(2) * arb.pi()
        M_R_inv_vs_exp_GeV = mZ_qou * (two_pi_a * L_IR_inv_a).exp()
        M_U_inv_vs_exp_GeV = mZ_qou * (two_pi_a * L_tot_inv_a).exp()

        # Compare against QOU F2 Sweedler rung k_R = 14: M_R^(14) = M_Z * (q_0^2 - 1)^(-14)
        s_sweedler_a = q0_a**2 - arb(1)
        L_IR_k14_a = (arb(14) * (arb(1) / s_sweedler_a).log()) / two_pi_a
        M_R_k14_GeV = mZ_qou * (s_sweedler_a ** (-14))
        rel_diff_tF_vs_tW_exp = abs(t_F_a - t_W_1L_exp) / t_W_1L_exp

        # === Independent mpmath (115 dps) cross-check ===
        qi_mp = mp.mpf(1) / q0_mp
        h_mp = q0_mp - qi_mp
        q2_mp = q0_mp + qi_mp
        bulk_gap_mp = q2_mp - 2
        q4_mp = q0_mp**3 + q0_mp + qi_mp + qi_mp**3
        t_F_mp = q2_mp**2
        t_Q_mp = q4_mp
        q0_pow8_mp = q0_mp**8
        s_hecke_mp = q0_pow8_mp / (q0_pow8_mp + 1)
        d15_mp = 1 - h_mp * (q0_mp**15)
        d17_mp = 1 - h_mp * (q0_mp**17)
        dbar17_mp = 1 + h_mp * (qi_mp**17)
        p_ext_1_mp = mp.mpf(1)
        p_bos_1_mp = mp.mpf(1)
        for m in range(PRODUCT_DEPTH_M):
            km = qi_mp ** (2 * m + 1)
            p_ext_1_mp *= 1 + km
            p_bos_1_mp *= 1 - km

        crosscheck_pairs = [
            ("q0", q0_a, q0_mp),
            ("h", h_a, h_mp),
            ("bulk_gap", bulk_gap_a, bulk_gap_mp),
            ("t_F", t_F_a, t_F_mp),
            ("t_Q", t_Q_a, t_Q_mp),
            ("q0_pow8", q0_pow8_a, q0_pow8_mp),
            ("s_hecke", s_hecke_a, s_hecke_mp),
            ("D_15", d15_a, d15_mp),
            ("D_17", d17_a, d17_mp),
            ("Dbar_17", dbar17_a, dbar17_mp),
            ("P_ext_1", p_ext_1_a, p_ext_1_mp),
            ("P_bos_1", p_bos_1_a, p_bos_1_mp),
        ]
        max_rel_diff = mp.mpf(0)
        max_arb_rad = arb(0)
        for _name, a_val, m_val in crosscheck_pairs:
            a_mid_mp = mp.mpf(a_val.mid().str(WORK_DPS, radius=False))
            rel = abs(a_mid_mp - m_val) / abs(m_val)
            if rel > max_rel_diff:
                max_rel_diff = rel
            rad = arb(a_val.rad())
            if bool(rad > max_arb_rad):
                max_arb_rad = rad

        elapsed_ms = int((time.perf_counter() - t0) * 1000)

        # === Assemble Witness ===
        wb = WitnessBuilder(
            "n20-f5-koszul-totality-and-weinberg-period",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.add_parameter(
            "lean_module",
            "QOU.StandardModel.N20F5KoszulTotalityAndWeinbergPeriodRootBridge",
        )
        wb.add_parameter("q0", q0_str_85)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("product_depth_M", PRODUCT_DEPTH_M)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("fake_retirements", 0)
        wb.add_parameter("selected", "none")

        # Assertions (16 strict checks)
        wb.add_assertion(
            "sympy_all_7_algebraic_identities_exact",
            computed="1" if all(sympy_checks.values()) else "0",
            expected="1",
            tolerance="0",
            source="SymPy exact verification of N20 pole-wall, Koszul-Symmetric duality, N20-N70-N32 deck dual, F5 (109, 67) & 571-cleared LR inversion",
        )
        wb.add_assertion(
            "n20_koszul_symmetric_product_duality_M40",
            computed=_arb_sci(duality_residual_1_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 2: P_40^ext(1; q_0) * P_40^bos(1; q_0) = P_40^sq(1; q_0)",
        )
        wb.add_assertion(
            "n20_bosonic_pole_wall_vanishes_at_x_eq_q0",
            computed=_arb_sci(pole_wall_bos_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 2: P_40^bos(q_0; q_0) = 0 while P_40^ext(q_0; q_0) > 2",
        )
        wb.add_assertion(
            "n20_interior_separation_0_lt_Pbos_lt_1_lt_Pext",
            computed="1" if interior_order_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 2: 0 < P_40^bos(1) < 1 < P_40^ext(1) and P_40^ext(q_0) > 2",
        )
        wb.add_assertion(
            "n20_n70_n32_deck_norm_identity_m0_to_11",
            computed=_arb_sci(max_deck_norm_residual_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 3: D_{2m+1} * Dbar_{2m+1} = 1 - h W_FG(2m+1) - |Q|(|Q|+4)",
        )
        wb.add_assertion(
            "n20_totality_vs_n70_ceiling_D15_pos_D17_neg_Dbar17_gt1",
            computed="1" if n70_ceiling_dichotomy_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 4: D_15(q_0) > 0, D_17(q_0) < 0, and Dbar_{2m+1}(q_0) > 1 for all m",
        )
        wb.add_assertion(
            "proton_pin_q0_tight_bracket_1109978_1109979",
            computed="1" if q0_pin_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 4 & 9 hypothesis: 1109978 <= 1000000 * q_0 <= 1109979",
        )
        wb.add_assertion(
            "f5_n64_bulk_gap_tF_minus_tG_exact",
            computed=_arb_sci(gap_tF_tG_res_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 7: t_F - t_G = |Q|(|Q| + 4)",
        )
        wb.add_assertion(
            "f5_n64_bulk_gap_tQ_minus_tF_exact",
            computed=_arb_sci(gap_tQ_tF_res_a),
            expected="0",
            tolerance="1e-105",
            source="Theorem 7: t_Q - t_F = [2]_{q_0} |Q|(|Q| + 3)",
        )
        wb.add_assertion(
            "f5_five_4d_candidates_strict_order_verified",
            computed="1" if five_period_order_ok else "0",
            expected="1",
            tolerance="0",
            source="Theorem 7: 4 = t_G < 2+[2]_q < 2[2]_q < t_F < t_Q",
        )
        wb.add_assertion(
            "f5_proton_pin_tF_tQ_q8_hoefsmit_brackets_verified",
            computed="1"
            if (tF_bracket_ok and tQ_bracket_ok and q8_bracket_ok and hoefsmit_bracket_ok)
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 9: t_F in (4.043, 4.044), t_Q in (4.109, 4.110), q^8 in (2.30, 2.31), s_Hecke in (0.696, 0.698)",
        )
        wb.add_assertion(
            "f5_hoefsmit_no_go_exceeds_half_and_excluded_10000sigma",
            computed="1"
            if (bool(s_hecke_a > arb("0.5")) and bool(z_hoefsmit > arb(10000)))
            else "0",
            expected="1",
            tolerance="0",
            source="Theorem 8: collapsed Hoefsmit s_Hecke = q_0^8/(q_0^8+1) > 1/2 > 3/8 (>11,600 sigma vs PDG 2024)",
        )
        wb.add_assertion(
            "f5_single_desert_alphas_obstruction_over_50sigma",
            computed="1" if bool(z_alphas_desert_tF > arb(50)) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 5: 8 u_3 = 3 u_EM - 67 t_F forces alpha_s^desert ~ 0.0708 (-52 sigma vs PDG 2024)",
        )
        wb.add_assertion(
            "f5_two_stage_571_inversion_reproduces_tW_and_ts",
            computed=_arb_sci(inv_res_W if bool(inv_res_W > inv_res_s) else inv_res_s),
            expected="0",
            tolerance="1e-105",
            source="Theorem 6: 571-cleared two-stage LR (1,1,0) inversion reproduces both (t_W^1L, t_s^1L) identically",
        )
        wb.add_assertion(
            "f5_two_stage_active_lr_LUV_positive_resolves_triangle",
            computed="1" if bool(L_UV_inv_a > arb(0) and L_IR_inv_a > arb(0)) else "0",
            expected="1",
            tolerance="0",
            source="Theorem 6 & 10: L_UV > 0 and L_IR > 0 resolve the single-desert coupling-triangle obstruction",
        )
        wb.add_assertion(
            "flint_vs_mpmath_115dps_crosscheck",
            computed=mp.nstr(max_rel_diff, 10),
            expected="0",
            tolerance="1e-105",
            source="Dual FLINT (arb, 115 dps) vs mpmath (with mp.workdps(115)) agreement",
        )

        # Structured witness data
        wb.add_data("sympy_exact_checks", sympy_checks)
        wb.add_data(
            "substrate_at_q0",
            {
                "q0_85dps": q0_str_85,
                "qi_85dps": _arb_str(qi_a),
                "h_85dps": _arb_str(h_a),
                "qDim2_85dps": _arb_str(q2_a),
                "bulk_gap_absQ_85dps": _arb_str(bulk_gap_a),
                "qDim4_85dps": _arb_str(q4_a),
                "q0_pow8_85dps": _arb_str(q0_pow8_a),
            },
        )
        wb.add_data(
            "pillar1_n20_koszul_totality_and_n70_deck_lock",
            {
                "P_ext_at_x1_M40_85dps": _arb_str(p_ext_1_a),
                "P_bos_at_x1_M40_85dps": _arb_str(p_bos_1_a),
                "P_sq_at_x1_M40_85dps": _arb_str(p_sq_1_a),
                "P_ext_at_pole_wall_x_q0_M40_85dps": _arb_str(p_ext_q_a),
                "duality_residual_M40": _arb_sci(duality_residual_1_a),
                "bosonic_pole_wall_residual_x_q0": _arb_sci(pole_wall_bos_residual_a),
                "N70_D15_85dps": _arb_str(d15_a),
                "N70_D17_85dps": _arb_str(d17_a),
                "N20_Dbar15_85dps": _arb_str(dbar15_a),
                "N20_Dbar17_85dps": _arb_str(dbar17_a),
                "max_deck_norm_residual_m0_to_11": _arb_sci(max_deck_norm_residual_a),
            },
        )
        wb.add_data(
            "pillar2_f5_periods_hoefsmit_and_two_stage_lr",
            {
                "periods_85dps": {
                    "t_G_classical": _arb_str(t_G_a),
                    "t_211": _arb_str(t_211_a),
                    "t_22": _arb_str(t_22_a),
                    "t_F_custodial_qDim2_sq": _arb_str(t_F_a),
                    "t_Q_fermionic_qDim4": _arb_str(t_Q_a),
                },
                "hoefsmit_collapsed_s_Hecke_85dps": _arb_str(s_hecke_a),
                "n64_gap_residuals": {
                    "tF_minus_tG_res": _arb_sci(gap_tF_tG_res_a),
                    "tQ_minus_tF_res": _arb_sci(gap_tQ_tF_res_a),
                },
                "post_hoc_comparison_vs_pdg2024": {
                    "note": "Post-hoc experimental comparison using PDG 2024 inputs strictly from comparison_boundary_experimental",
                    "sW_1L_desert_tG": _arb_str(sW_G_vs_exp, 10),
                    "sW_1L_desert_t211": _arb_str(sW_211_vs_exp, 10),
                    "sW_1L_desert_t22": _arb_str(sW_22_vs_exp, 10),
                    "sW_1L_desert_tF": _arb_str(sW_F_vs_exp, 10),
                    "sW_1L_desert_tQ": _arb_str(sW_Q_vs_exp, 10),
                    "z_score_tF_1L_vs_pdg2024_sW": _arb_str(z_tF_1L, 6),
                    "z_score_tG_1L_vs_pdg2024_sW": _arb_str(z_tG_1L, 6),
                    "z_score_tQ_1L_vs_pdg2024_sW": _arb_str(z_tQ_1L, 6),
                    "z_score_hoefsmit_collapse_vs_pdg2024_sW": _arb_str(z_hoefsmit, 8),
                    "alpha_s_1L_desert_at_tF": _arb_str(alpha_s_F_desert_vs_exp, 10),
                    "z_score_alpha_s_desert_tF_vs_pdg2024": _arb_str(
                        z_alphas_desert_tF, 6
                    ),
                    "t_W_1L_inferred_from_pdg2024": _arb_str(t_W_1L_exp, 10),
                    "t_s_1L_inferred_from_pdg2024": _arb_str(t_s_1L_exp, 10),
                    "single_desert_period_mismatch_ts_minus_tW": _arb_str(
                        desert_period_gap, 10
                    ),
                    "rel_diff_tF_vs_tW_1L_exp": _arb_str(rel_diff_tF_vs_tW_exp, 8),
                    "two_stage_lr_571_L_IR": _arb_str(L_IR_inv_a, 10),
                    "two_stage_lr_571_L_UV": _arb_str(L_UV_inv_a, 10),
                    "two_stage_lr_571_L_tot": _arb_str(L_tot_inv_a, 10),
                    "two_stage_lr_571_M_R_GeV": _arb_sci(M_R_inv_vs_exp_GeV, 8),
                    "two_stage_lr_571_M_U_GeV": _arb_sci(M_U_inv_vs_exp_GeV, 8),
                    "F2_kR14_L_IR_comparison": _arb_str(L_IR_k14_a, 10),
                    "F2_kR14_M_R_GeV_comparison": _arb_sci(M_R_k14_GeV, 8),
                },
            },
        )
        wb.add_data(
            "honest_scope_boundary",
            {
                "fake_retirements": 0,
                "n20_status": "already_retired_into_exclusion_principle_N36_sharpened_by_continuous_dichotomy_and_N70_deck_lock",
                "f5_status": "c_eq_1_already_retired_by_custodial_SO3V_while_scale_law_and_kR14_remain_honestly_open",
                "lean_premise_structure": (
                    "QOU.StandardModel.N20F5KoszulTotalityAndWeinbergPeriodRootBridge."
                    "N20F5PeriodAndKoszulReadingPremise"
                ),
                "unconditionally_proved": [
                    "N20 continuous statistics dichotomy: for u_m(eps, x, qi) = 1 + eps x qi^(2m+1), every eps < 0 hits an exact cleared pole wall (-eps)x = q^(2m+1) and turns strictly negative beyond it; eps = 0 collapses identically to 1; global totality (eps >= 0) + Koszul single-mode dimension 1 + eps = 2 (or N18 unit slope) uniquely locks eps = +1.",
                    "Exact finite-level Koszul-Symmetric duality P_M^ext * P_M^bos = P_M^sq, strict interior separation 0 < P_M^bos < 1 < P_M^ext on 0 < x < q, and exact pole-wall collapse P_M^bos(q) = 0 vs P_M^ext(q) >= 2.",
                    "Exact N20 <-> N70 <-> N32 deck-dual lock: Dbar_{2m+1} = 1 + h K_m = slotFactor(+1, h, qi, m) > 1 globally for all m, whereas primal N70 D_{2m+1} = 1 - h q^(2m+1) sits on the bosonic mirror side and crosses zero between n = 15 (D_15 > 0) and n = 17 (D_17 < 0) on the proton-pin bracket.",
                    "Exact single-desert SM laws 24 u_2 = 9 u_EM - 109 L and 8 u_3 = 3 u_EM - 67 L (factor-of-109 cancellation) forcing the F18 coupling-triangle constraint 115 u_1 - 333 u_2 + 218 u_3 = 0 and an irreducible -52 sigma alpha_s(M_Z) single-desert undershoot at t_F.",
                    "Exact N64 bulk-gap factorizations t_F - t_G = |Q|(|Q|+4) and t_Q - t_F = [2]_q |Q|(|Q|+3) ordering all five 4D Rep(U_q(sl_2)) period candidates.",
                    "Algebraic no-go for conj:weinberg-angle-categorical: collapsed single-generator Hoefsmit ratio cot(theta_W) = q^-4 forces s_Hecke > 1/2 > 3/8 for every q > 1 (s_Hecke in (0.696, 0.698) at q_0, excluded by >11,600 sigma vs PDG 2024).",
                    "Exact 571-cleared two-stage Left-Right (1,1,0) period inversion (det = 2284 = 4*571): 571 L_UV = -sm1Triangle, 571 L_IR = 75 u_EM - 288 u_2 + 88 u_3, resolving the single-desert alpha_s obstruction for every L_UV > 0.",
                ],
                "stays_conditional": [
                    "N20: adopting the cited exclusion principle (N36) / single-mode Koszul Hilbert dimension 1 + eps = 2 (or N18 unit slope).",
                    "F5: deriving the scale-identification law 109 L_IR + 44 L_UV = 109 t_F (i.e. ln(M_U/M_Z)/(2*pi) = [2]_q^2 in effective two-stage running) from first principles beyond selecting c = 1 inside 4 + c h^2.",
                    "F2/F6: deriving the intermediate Left-Right threshold rung k_R = 14 (M_R^(14) ~ 6.94e10 GeV) needed to pin L_IR and L_UV independently.",
                ],
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "flint_vs_mpmath_crosscheck",
            {
                "flint_dps": FLINT_DPS,
                "mpmath_work_dps": WORK_DPS,
                "max_rel_diff": mp.nstr(max_rel_diff, 12),
                "max_arb_radius": _arb_sci(max_arb_rad),
                "elapsed_ms": elapsed_ms,
            },
        )

        # Measured-input label (owner tap 2026-12-25 17:27Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMVzJuqfVodJXXH6No64NHD4).
        wb.add_caveat("Measured inputs: uses PDG M_Z (row F22 External input) for M_R(k=14) and PDG alpha^-1(M_Z) in the post-hoc desert arms; the witness numbers are not pure-QOU predictions.")
        if wb.description:
            for _zf in ("Zero-fit ", "zero-fit ", "Zero-Fit ", "zero-Fit "):
                wb.description = wb.description.replace(_zf, "")
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_str_85})
        print(
            f"t_F = {_arb_str(t_F_a, 14)}, sW_1L(t_F) = {_arb_str(sW_F_vs_exp, 8)}, "
            f"alpha_s_desert(t_F) = {_arb_str(alpha_s_F_desert_vs_exp, 8)}, "
            f"s_Hecke = {_arb_str(s_hecke_a, 8)}"
        )
        print(
            f"Two-stage LR (1,1,0) 571-inversion: L_IR = {_arb_str(L_IR_inv_a, 8)}, "
            f"L_UV = {_arb_str(L_UV_inv_a, 8)}, M_R = {_arb_sci(M_R_inv_vs_exp_GeV, 6)} GeV, "
            f"M_U = {_arb_sci(M_U_inv_vs_exp_GeV, 6)} GeV"
        )
        print(f"FLINT vs mpmath max rel diff: {mp.nstr(max_rel_diff, 10)}")
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)} ({elapsed_ms} ms)")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
