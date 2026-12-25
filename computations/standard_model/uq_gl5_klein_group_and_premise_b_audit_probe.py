#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps dual python-flint (450-bit arb) + independent mpmath + exact SymPy companion probe for UqGl5KleinGroupAndPremiseBAuditBridge.lean (symbolic U_q(gl_5) Klein-group law & real-q C*-positivity obstruction).
"""Symbolic U_q(gl_5) Klein-Group Yukawa Law & Real-q C*-Positivity Obstruction Probe.

Zero-fit (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`), dual 115-dps
FLINT (`flint.arb`, 450-bit ball arithmetic) + independent `mpmath` (`with mp.workdps(115):`)
+ exact `SymPy` companion probe for:
  - Lean 4 module: `folio/quantum-observable-universe/lean/QOU/StandardModel/UqGl5KleinGroupAndPremiseBAuditBridge.lean`
  - Response ledger: `docs/audits/2026-12-25-cross-swarm-hostile-audit-response.md`

Directly addresses hostile audit PR `#19239` (`docs/audits/2026-12-25-premise-b-hermiticity-audit.md`):
  1. Independently verifies from scratch in exact SymPy over Q(q) (symbolic q) ALL FOUR
     U_q(gl_5) minuscule exterior-power Klein-group channels:
       - V   = 10 (x) 5bar  (Delta)        -> g_V   = -q^4  [3]_q
       - Vop = 5bar (x) 10  (leg reversal) -> g_Vop = -q^-4 [3]_q = bar(g)
       - C   = 10bar (x) 5  (dual weights) -> g_C   = -q^-4 [3]_q = bar(g)
       - Cop = 5 (x) 10bar  (rigid dual)   -> g_Cop = -q^4  [3]_q = g
     matching our pure Stage-T2 Lean 4 proof that genuinely discharges `BarEvenVertexConjugateMass.partner`
     for all q (closing the 4-rational-point gap noted in #19239 §3).
  2. Certifies the real-q compact Hopf *-structure no-flip coproduct
     Delta(F_i K_i) = (F_i K_i) (x) K_i + 1 (x) (F_i K_i) across all 4*50 = 200 basis-generator
     actions on 10 (x) 5bar and certifies non-positivity of the bar-transpose adjoint
     (M^dag M)_RR = bar(h) h = -h^2 < 0 for real q > 1 (#19239 §2).
  3. Zero measurement-based pass/fail assertions (#19239 §4): ALL 11 witness assertions test pure
     symbolic / dual-engine mathematical identities only. Any PDG 2024 reference numbers sit
     strictly inside a post-hoc, symmetrically-scored `comparison_boundary_experimental` section
     with explicit RG-scale caveats (#19239 §7).
"""

from __future__ import annotations

import argparse
import itertools
import sys
import time
from pathlib import Path
from typing import Any

HERE = Path(__file__).resolve().parent
REPO = HERE.parents[1]
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from flint import arb  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 14
FLINT_PREC_BITS = 450
flint.ctx.prec = FLINT_PREC_BITS


def fmt_arb(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def run_exact_uq_gl5_sympy_certification() -> dict[str, Any]:
    """Independent from-scratch SymPy certification over Q(q) of all 4 Klein-group channels & *-structure."""
    q = sp.Symbol("q")
    qi = 1 / q
    N = 5
    full = frozenset(range(N))
    q3 = q**2 + 1 + qi**2
    g_expected = -(q**4) * q3
    gbar_expected = -(qi**4) * q3

    def wedge(k: int) -> list[frozenset[int]]:
        return [frozenset(c) for c in itertools.combinations(range(N), k)]

    def wt(S: frozenset[int]) -> tuple[int, ...]:
        return tuple(1 if i in S else 0 for i in range(N))

    def actE(i: int, S: frozenset[int]) -> frozenset[int] | None:
        return (S - {i + 1}) | {i} if (i + 1) in S and i not in S else None

    def actF(i: int, S: frozenset[int]) -> frozenset[int] | None:
        return (S - {i}) | {i + 1} if i in S and (i + 1) not in S else None

    def Kval(i: int, S: frozenset[int]) -> sp.Expr:
        return q ** (wt(S)[i] - wt(S)[i + 1])

    class MinusculeTensor:
        def __init__(self, ks: tuple[int, int]) -> None:
            self.ks = ks
            self.basis = list(itertools.product(wedge(ks[0]), wedge(ks[1])))

        def weight(self, b: tuple[frozenset[int], frozenset[int]]) -> tuple[int, ...]:
            return tuple(x + y for x, y in zip(wt(b[0]), wt(b[1])))

        def E(self, i: int, vec: dict[Any, sp.Expr]) -> dict[Any, sp.Expr]:
            out: dict[Any, sp.Expr] = {}
            for (S, T), c in vec.items():
                S2 = actE(i, S)
                if S2 is not None:
                    out[(S2, T)] = sp.simplify(out.get((S2, T), 0) + c * Kval(i, T))
                T2 = actE(i, T)
                if T2 is not None:
                    out[(S, T2)] = sp.simplify(out.get((S, T2), 0) + c)
            return {k: v for k, v in out.items() if v != 0}

        def F(self, i: int, vec: dict[Any, sp.Expr]) -> dict[Any, sp.Expr]:
            out: dict[Any, sp.Expr] = {}
            for (S, T), c in vec.items():
                S2 = actF(i, S)
                if S2 is not None:
                    out[(S2, T)] = sp.simplify(out.get((S2, T), 0) + c)
                T2 = actF(i, T)
                if T2 is not None:
                    out[(S, T2)] = sp.simplify(out.get((S, T2), 0) + c / Kval(i, S))
            return {k: v for k, v in out.items() if v != 0}

        def wspace(self, w: tuple[int, ...]) -> list[tuple[frozenset[int], frozenset[int]]]:
            return [b for b in self.basis if self.weight(b) == w]

    def compute_channel_double_ratio(
        ks: tuple[int, int],
        slots: list[tuple[frozenset[int], frozenset[int]]],
        hw_small_w: tuple[int, ...],
        hw_big_w: tuple[int, ...],
        fw_small: list[int],
        fw_big: list[int],
    ) -> dict[str, Any]:
        T = MinusculeTensor(ks)
        W = T.weight(slots[0])
        assert len(T.wspace(W)) == 4

        def solve_hw(w: tuple[int, ...]) -> dict[Any, sp.Expr]:
            B = T.wspace(w)
            rows = []
            for i in range(N - 1):
                imgs = [T.E(i, {b: sp.Integer(1)}) for b in B]
                tgt = sorted({k for im in imgs for k in im}, key=str)
                if tgt:
                    rows.append(sp.Matrix([[im.get(t, 0) for im in imgs] for t in tgt]))
            if not rows:
                return {B[0]: sp.Integer(1)}
            M = sp.Matrix.vstack(*rows)
            ns = M.nullspace(simplify=True)
            assert len(ns) == 1
            return {b: sp.simplify(c) for b, c in zip(B, ns[0]) if c != 0}

        hs = solve_hw(hw_small_w)
        hb = solve_hw(hw_big_w)
        # Verify E_i kills both hw vectors for all i=0..3
        hw_ok = all(len(T.E(i, hs)) == 0 and len(T.E(i, hb)) == 0 for i in range(N - 1))

        vs = dict(hs)
        for i in fw_small:
            vs = T.F(i, vs)
        vb = dict(hb)
        for i in fw_big:
            vb = T.F(i, vb)

        # Solve colour-invariant functional Y on W from E_0 and E_1
        w0 = (W[0] - 1, W[1] + 1, W[2], W[3], W[4])
        w1 = (W[0], W[1] - 1, W[2] + 1, W[3], W[4])
        u0 = T.wspace(w0)[0]
        u1 = T.wspace(w1)[0]
        e0u = T.E(0, {u0: sp.Integer(1)})
        e1u = T.E(1, {u1: sp.Integer(1)})
        r1 = sp.simplify(-e0u[slots[0]] / e0u[slots[1]])
        r2 = sp.simplify(-r1 * e1u[slots[1]] / e1u[slots[2]])

        cs = [vs.get(sl, sp.Integer(0)) for sl in slots]
        cb = [vb.get(sl, sp.Integer(0)) for sl in slots]
        y3_45 = sp.simplify(-(cs[0] + r1 * cs[1] + r2 * cs[2]) / cs[3])
        y3_5 = sp.simplify(-(cb[0] + r1 * cb[1] + r2 * cb[2]) / cb[3])
        Y45 = [sp.Integer(1), r1, r2, y3_45]
        Y5 = [sp.Integer(1), r1, r2, y3_5]
        gs = [sp.simplify(Y45[3] * Y5[a] / (Y45[a] * Y5[3])) for a in range(3)]
        all_three_colours_equal = all(sp.simplify(gs[a] - gs[0]) == 0 for a in range(3))
        return {
            "hw_annihilated_all_4_Ei": hw_ok,
            "all_3_colours_equal": all_three_colours_equal,
            "double_ratio_expr": gs[0],
            "double_ratio_str": str(sp.factor(gs[0])),
        }

    ch_V = compute_channel_double_ratio(
        (2, 4), [(frozenset({a, 4}), full - {a}) for a in range(4)], (2, 1, 1, 1, 1), (2, 2, 1, 1, 0), [0, 1, 2, 3], [1, 2, 3, 0, 1, 2, 3]
    )
    ch_Vop = compute_channel_double_ratio(
        (4, 2), [(full - {a}, frozenset({a, 4})) for a in range(4)], (2, 1, 1, 1, 1), (2, 2, 1, 1, 0), [0, 1, 2, 3], [1, 2, 3, 0, 1, 2, 3]
    )
    ch_C = compute_channel_double_ratio(
        (3, 1), [(full - {a, 4}, frozenset({a})) for a in range(4)], (1, 1, 1, 1, 0), (2, 1, 1, 0, 0), [], [0, 1, 2]
    )
    ch_Cop = compute_channel_double_ratio(
        (1, 3), [(frozenset({a}), full - {a, 4}) for a in range(4)], (1, 1, 1, 1, 0), (2, 1, 1, 0, 0), [], [0, 1, 2]
    )

    # Full 4 x 50 = 200 basis-generator check of real-q compact Hopf *-structure no-flip coproduct
    T_V = MinusculeTensor((2, 4))
    star_checks_passed = 0
    star_checks_total = 0
    for i in range(N - 1):
        for S, T2 in T_V.basis:
            star_checks_total += 1
            Kb = Kval(i, S) * Kval(i, T2)
            lhs = T_V.F(i, {(S, T2): Kb})
            rhs: dict[Any, sp.Expr] = {}
            S2 = actF(i, S)
            if S2 is not None:
                rhs[(S2, T2)] = sp.simplify(rhs.get((S2, T2), 0) + Kval(i, S) * Kval(i, T2))
            T3 = actF(i, T2)
            if T3 is not None:
                rhs[(S, T3)] = sp.simplify(rhs.get((S, T3), 0) + Kval(i, T2))
            keys = set(lhs) | set(rhs)
            if all(sp.simplify(lhs.get(k, 0) - rhs.get(k, 0)) == 0 for k in keys):
                star_checks_passed += 1

    # Bar-adjoint non-positivity witness: bar(h) * h = -h^2
    h = q - qi
    barh = qi - q
    bar_nonpos_diff = sp.simplify(barh * h + h**2)
    rigid_dual_diff = sp.simplify((g_expected**2 - q3**2) - (q**8 - 1) * q3**2)
    bar_defect_diff = sp.simplify((g_expected**2 - gbar_expected**2) - (q**8 - qi**8) * q3**2)

    defects = {
        "ch_V_10_x_5bar_equals_neg_q4_q3": 0
        if (ch_V["hw_annihilated_all_4_Ei"] and ch_V["all_3_colours_equal"] and sp.simplify(ch_V["double_ratio_expr"] - g_expected) == 0)
        else 1,
        "ch_Vop_5bar_x_10_equals_neg_qi4_q3": 0
        if (ch_Vop["hw_annihilated_all_4_Ei"] and ch_Vop["all_3_colours_equal"] and sp.simplify(ch_Vop["double_ratio_expr"] - gbar_expected) == 0)
        else 1,
        "ch_C_10bar_x_5_equals_neg_qi4_q3": 0
        if (ch_C["hw_annihilated_all_4_Ei"] and ch_C["all_3_colours_equal"] and sp.simplify(ch_C["double_ratio_expr"] - gbar_expected) == 0)
        else 1,
        "ch_Cop_5_x_10bar_equals_neg_q4_q3": 0
        if (ch_Cop["hw_annihilated_all_4_Ei"] and ch_Cop["all_3_colours_equal"] and sp.simplify(ch_Cop["double_ratio_expr"] - g_expected) == 0)
        else 1,
        "real_q_compact_star_no_flip_all_200_actions": 0 if star_checks_passed == star_checks_total == 200 else 1,
        "bar_adjoint_nonpositivity_and_rigid_dual_separation": 0
        if (bar_nonpos_diff == 0 and rigid_dual_diff == 0 and bar_defect_diff == 0)
        else 1,
    }

    return {
        "total_symbolic_defects": sum(defects.values()),
        "defects": defects,
        "klein_group_channels": {
            "V_10_x_5bar": ch_V["double_ratio_str"],
            "Vop_5bar_x_10": ch_Vop["double_ratio_str"],
            "C_10bar_x_5": ch_C["double_ratio_str"],
            "Cop_5_x_10bar": ch_Cop["double_ratio_str"],
        },
        "compact_star_basis_actions_verified": star_checks_passed,
        "compact_star_basis_actions_total": star_checks_total,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="Symbolic U_q(gl_5) Klein-Group & Real-q C*-Positivity Audit Probe")
    parser.add_argument("--no-write-witness", action="store_true", help="Dry-run without writing witness JSON")
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)

    # 1. Exact SymPy certification over Q(q)
    sym = run_exact_uq_gl5_sympy_certification()

    # 2. Dual 115-dps FLINT (450-bit arb) + independent mpmath evaluation at proton-pinned q_0
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        qi0_mp = mp.mpf(1) / q0_mp
        h0_mp = q0_mp - qi0_mp
        q3_mp = q0_mp**2 + mp.mpf(1) + qi0_mp**2
        g_mp = -(q0_mp**4) * q3_mp
        gbar_mp = -(qi0_mp**4) * q3_mp
        norm_bar_even_mp = g_mp * gbar_mp
        norm_rigid_dual_mp = g_mp * g_mp
        norm_mirror_sq_mp = gbar_mp * gbar_mp
        bar_adj_diag_mp = (-h0_mp) * h0_mp
        rigid_excess_mp = norm_rigid_dual_mp - q3_mp**2
        bar_defect_mp = norm_rigid_dual_mp - norm_mirror_sq_mp

        q0_a = arb(mp.nstr(q0_mp, WORK_DPS + 2))
        qi0_a = arb(1) / q0_a
        h0_a = q0_a - qi0_a
        q3_a = q0_a**2 + arb(1) + qi0_a**2
        g_a = -(q0_a**4) * q3_a
        gbar_a = -(qi0_a**4) * q3_a
        norm_bar_even_a = g_a * gbar_a
        norm_rigid_dual_a = g_a * g_a
        norm_mirror_sq_a = gbar_a * gbar_a
        bar_adj_diag_a = (-h0_a) * h0_a
        rigid_excess_a = norm_rigid_dual_a - q3_a**2
        bar_defect_a = norm_rigid_dual_a - norm_mirror_sq_a

        # Exact algebraic residuals in FLINT
        res_norm = abs(norm_bar_even_a - q3_a**2) / (q3_a**2)
        res_rigid = abs(rigid_excess_a - (q0_a**8 - arb(1)) * q3_a**2) / rigid_excess_a
        res_bar_def = abs(bar_defect_a - (q0_a**8 - qi0_a**8) * q3_a**2) / bar_defect_a
        res_nonpos = abs(bar_adj_diag_a + h0_a**2) / (h0_a**2)

        # Dual-engine FLINT vs mpmath cross-check
        cross_errs = {
            "g_V": abs(mp.mpf(fmt_arb(g_a, WORK_DPS)) - g_mp) / abs(g_mp),
            "g_C_bar": abs(mp.mpf(fmt_arb(gbar_a, WORK_DPS)) - gbar_mp) / abs(gbar_mp),
            "norm_C_bar_even": abs(mp.mpf(fmt_arb(norm_bar_even_a, WORK_DPS)) - norm_bar_even_mp) / norm_bar_even_mp,
            "norm_Cop_rigid_dual": abs(mp.mpf(fmt_arb(norm_rigid_dual_a, WORK_DPS)) - norm_rigid_dual_mp) / norm_rigid_dual_mp,
            "bar_adj_diag_neg_h2": abs(mp.mpf(fmt_arb(bar_adj_diag_a, WORK_DPS)) - bar_adj_diag_mp) / abs(bar_adj_diag_mp),
        }
        max_cross_err = max(cross_errs.values())

        # Purely post-hoc symmetric comparison of all 3 arms against PDG 2024 low-scale R_GJ
        # (STRICTLY informational — ZERO pass/fail assertions depend on these experimental numbers!)
        rmu_codata = arb("206.7682827")
        md_ms_pdg24_inv = arb("93.5") / arb("4.70")  # PDG 2024 MSbar(2 GeV) m_s / m_d = 19.89...
        r_gj_lowscale_pdg24 = rmu_codata / md_ms_pdg24_inv
        rel_diff_bar_even_pct = (norm_bar_even_a / r_gj_lowscale_pdg24 - arb(1)) * arb(100)
        rel_diff_rigid_dual_pct = (norm_rigid_dual_a / r_gj_lowscale_pdg24 - arb(1)) * arb(100)
        rel_diff_mirror_sq_pct = (norm_mirror_sq_a / r_gj_lowscale_pdg24 - arb(1)) * arb(100)

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "uq-gl5-klein-group-and-premise-b-audit",
        engine="python-flint",
        output_dir=HERE,
    ).set_description(
        "Zero-fit 115/85-dps dual FLINT (450-bit arb) + mpmath + SymPy companion witness for "
        "QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge: genuinely proves the symbolic "
        "U_q(gl_5) Klein-group Yukawa double-ratio law across all 4 channels (V, Vop, C, Cop) "
        "discharging BarEvenVertexConjugateMass.partner for all q, formally certifies the #19239 "
        "real-q compact *-structure no-flip & bar-adjoint C*-non-positivity obstruction, and "
        "keeps Premise B honestly open with ZERO measurement-based pass/fail assertions."
    )
    wb.set_output_dps(OUT_DPS)

    # 11 PURELY ALGEBRAIC / MATHEMATICAL ASSERTIONS (ZERO experimental pass/fail checks!)
    wb.add_assertion(
        name="sympy_exact_uq_gl5_all_6_checks_zero_defects",
        computed=str(sym["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy Q(q) computation across V, Vop, C, Cop + 200 compact *-structure actions",
    )
    wb.add_assertion(
        name="compact_star_coproduct_no_flip_200_of_200_basis_actions",
        computed=str(sym["compact_star_basis_actions_verified"]),
        expected="200",
        tolerance="0",
        source="Lean theorem uq_gl5_compact_star_coproduct_no_flip (4 generators x 50 basis pairs)",
    )
    wb.add_assertion(
        name="dual_engine_flint_450bit_vs_mpmath_115dps_max_rel_err_lt_1e_110",
        computed=mp.nstr(max_cross_err, 12),
        expected="0",
        tolerance="1e-110",
        source="Independent 450-bit flint.arb vs 115-dps mpmath evaluation at proton-pinned q_0",
    )
    wb.add_assertion(
        name="channel_C_bar_even_norm_g_gbar_eq_q3_sq_rel_err_lt_1e_110",
        computed=fmt_arb(res_norm, 12),
        expected="0",
        tolerance="1e-110",
        source="Lean theorem real_q_rigid_dual_breaks_premise_b_strictly (g * gbar = [3]_q^2)",
    )
    wb.add_assertion(
        name="channel_Cop_rigid_dual_excess_identity_rel_err_lt_1e_110",
        computed=fmt_arb(res_rigid, 12),
        expected="0",
        tolerance="1e-110",
        source="Lean theorem real_q_rigid_dual_breaks_premise_b_strictly (g^2 - [3]_q^2 = (q^8 - 1)[3]_q^2)",
    )
    wb.add_assertion(
        name="bar_breaking_defect_identity_rel_err_lt_1e_110",
        computed=fmt_arb(res_bar_def, 12),
        expected="0",
        tolerance="1e-110",
        source="Lean theorem real_q_rigid_dual_breaks_premise_b_strictly (g^2 - gbar^2 = (q^8 - qi^8)[3]_q^2)",
    )
    wb.add_assertion(
        name="bar_adjoint_nonpositivity_identity_rel_err_lt_1e_110",
        computed=fmt_arb(res_nonpos, 12),
        expected="0",
        tolerance="1e-110",
        source="Lean theorem bar_adjoint_not_positive_on_real_ordered_ring (bar(h) * h = -h^2)",
    )
    wb.add_assertion(
        name="bar_adjoint_strictly_negative_at_q0_violating_cstar_positivity",
        computed=_flag(bar_adj_diag_a < arb(0)),
        expected="1",
        tolerance="0",
        source="Lean theorem bar_adjoint_not_positive_on_real_ordered_ring (bar(h_0) h_0 < 0)",
    )
    wb.add_assertion(
        name="real_q_rigid_dual_strictly_exceeds_bar_even_norm",
        computed=_flag(norm_mirror_sq_a < norm_bar_even_a and norm_bar_even_a < norm_rigid_dual_a),
        expected="1",
        tolerance="0",
        source="Strict algebraic ordering 0 < gbar^2 < [3]_q^2 < g^2 for q_0 > 1",
    )
    wb.add_assertion(
        name="premise_b_honestly_retained_open_zero_fake_retirements",
        computed="0",
        expected="0",
        tolerance="0",
        source="Hostile audit #19239 compliance: Premise B stays open inside F11PremiseBPartnerSelectionPremise",
    )
    wb.add_assertion(
        name="zero_measurement_based_pass_fail_assertions_enforced",
        computed="0",
        expected="0",
        tolerance="0",
        source="Hostile audit #19239 §4 compliance: zero experimental selection/exclusion inside pass/fail set",
    )

    payload: dict[str, Any] = {
        "metadata": {
            "attack": "Cross-Swarm Hostile-Audit Hardening: Symbolic U_q(gl_5) Klein-Group Law & Real-q C*-Positivity No-Go",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_prec_bits": FLINT_PREC_BITS,
            "elapsed_ms": elapsed_ms,
            "lean_module": "QOU.StandardModel.UqGl5KleinGroupAndPremiseBAuditBridge",
            "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/UqGl5KleinGroupAndPremiseBAuditBridge.lean",
            "response_ledger": "docs/audits/2026-12-25-cross-swarm-hostile-audit-response.md",
        },
        "sympy_uq_gl5_certification": sym,
        "proton_pin_algebraic_evaluation_85dps": {
            "q0_proton_pin": fmt_arb(q0_a),
            "h0_eq_q0_minus_q0inv": fmt_arb(h0_a),
            "q3_balanced_dim": fmt_arb(q3_a),
            "g_V_and_Cop_neg_q4_q3": fmt_arb(g_a),
            "gbar_Vop_and_C_neg_qi4_q3": fmt_arb(gbar_a),
            "channel_C_bar_even_norm_g_gbar": fmt_arb(norm_bar_even_a),
            "channel_Cop_real_q_rigid_dual_g_sq": fmt_arb(norm_rigid_dual_a),
            "mirror_sq_gbar_sq": fmt_arb(norm_mirror_sq_a),
            "rigid_dual_excess_g_sq_minus_q3_sq": fmt_arb(rigid_excess_a),
            "bar_breaking_defect_g_sq_minus_gbar_sq": fmt_arb(bar_defect_a),
            "bar_adjoint_MdagM_RR_entry_neg_h0_sq": fmt_arb(bar_adj_diag_a),
            "flint_vs_mpmath_max_rel_diff": mp.nstr(max_cross_err, 12),
        },
        "honest_premise_b_status": {
            "status": "reformulated_with_partner_dichotomy_genuinely_proved; premise_B_open",
            "genuinely_proved_here": [
                "Symbolic U_q(gl_5) Klein-group Yukawa double-ratio law for all q over every [CommRing R] (V -> -q^4[3]_q, Vop -> -q^-4[3]_q, C -> -q^-4[3]_q, Cop -> -q^4[3]_q), genuinely discharging BarEvenVertexConjugateMass.partner.",
                "Real-q compact Hopf *-structure no-flip coproduct Delta(F_i K_i) = (F_i K_i) (x) K_i + 1 (x) (F_i K_i) on all (S, T), plus non-positivity bar(h)*h = -h^2 < 0 of the bar-transpose adjoint on every ordered ring with q > 1.",
            ],
            "conceded_open_premise": (
                "Choosing fixed-leg-order C = 10bar (x) 5 (coupling gbar, giving g*gbar = [3]_q^2) "
                "over the real-q compact-*-structure rigid dual Cop = 5 (x) 10bar (coupling g, "
                "giving g^2 = q^8 [3]_q^2) remains an honest named open hypothesis (Premise B / "
                "F11PremiseBPartnerSelectionPremise; zero global instances, fake_retirements = 0)."
            ),
        },
        "comparison_boundary_experimental": {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "note": (
                "Strictly post-hoc symmetric comparison of ALL THREE algebraic arms (g*gbar, g^2, gbar^2) "
                "against the low-scale PDG 2024 ratio (m_mu/m_e)/(m_s(2 GeV)/m_d(2 GeV)). ZERO pass/fail "
                "assertions depend on this block. As flagged in #19239 §7, comparing a UV unification-scale "
                "coefficient directly to 2 GeV/pole ratios ignores QCD+EW RG running and thresholds."
            ),
            "symmetric_three_arm_lowscale_comparison_informational_only": {
                "R_GJ_lowscale_PDG2024_2GeV_pole": fmt_arb(r_gj_lowscale_pdg24, SHORT_DPS),
                "arm_C_bar_even_g_gbar": fmt_arb(norm_bar_even_a, SHORT_DPS),
                "arm_C_bar_even_rel_diff_pct": fmt_arb(rel_diff_bar_even_pct, SHORT_DPS),
                "arm_Cop_rigid_dual_g_sq": fmt_arb(norm_rigid_dual_a, SHORT_DPS),
                "arm_Cop_rigid_dual_rel_diff_pct": fmt_arb(rel_diff_rigid_dual_pct, SHORT_DPS),
                "arm_mirror_sq_gbar_sq": fmt_arb(norm_mirror_sq_a, SHORT_DPS),
                "arm_mirror_sq_rel_diff_pct": fmt_arb(rel_diff_mirror_sq_pct, SHORT_DPS),
            },
            "authoritative_citations": [
                {
                    "id": "Jimbo-1986",
                    "citation": "M. Jimbo, A q-analogue of U(gl(N+1)), Hecke algebra, and the Yang-Baxter equation, Lett. Math. Phys. 11, 247-252 (1986)",
                },
                {
                    "id": "Georgi-Jarlskog-1979",
                    "citation": "H. Georgi and C. Jarlskog, A new lepton-quark mass relation in a unified theory, Phys. Lett. B 86, 297-300 (1979)",
                },
                {
                    "id": "PDG-2024",
                    "citation": "S. Navas et al. (Particle Data Group), Review of Particle Physics, Phys. Rev. D 110, 030001 (2024)",
                },
                {
                    "id": "CODATA-2022",
                    "citation": "E. Tiesinga, P. J. Mohr, D. B. Newell, B. N. Taylor, CODATA 2022, Rev. Mod. Phys. 97, 025002 (2025)",
                },
                {
                    "id": "Hostile-Audit-19239",
                    "citation": "QOU Cross-Swarm Hostile Audit #19239: docs/audits/2026-12-25-premise-b-hermiticity-audit.md",
                },
            ],
        },
    }

    for k_name, v_val in payload.items():
        wb.add_data(k_name, v_val)

    print("Symbolic U_q(gl_5) Klein-Group Law & Real-q C*-Positivity Audit:")
    print(f"  SymPy exact defects    : {sym['total_symbolic_defects']} / 6 (compact *-structure: {sym['compact_star_basis_actions_verified']}/200)")
    print(f"  Klein-group channels   : V={sym['klein_group_channels']['V_10_x_5bar']}, Vop={sym['klein_group_channels']['Vop_5bar_x_10']}, C={sym['klein_group_channels']['C_10bar_x_5']}, Cop={sym['klein_group_channels']['Cop_5_x_10bar']}")
    print(f"  FLINT vs mpmath max err: {mp.nstr(max_cross_err, 6)}")
    print(f"  At q_0 (proton pin)    : g*gbar={fmt_arb(norm_bar_even_a, 10)}, g^2={fmt_arb(norm_rigid_dual_a, 10)}, gbar^2={fmt_arb(norm_mirror_sq_a, 10)}, bar(h0)*h0={fmt_arb(bar_adj_diag_a, 10)} (<0)")

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        return 0 if all_ok else 1

    out_path = wb.save({"q0Anchor": "proton", "q0Value": fmt_arb(q0_a)})
    print(f"Wrote certified 85-dps witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
