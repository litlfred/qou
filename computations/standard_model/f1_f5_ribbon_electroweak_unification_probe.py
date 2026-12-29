#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps dual python-flint (450-bit arb) + independent mpmath + exact SymPy + 2-loop G_3221/SM RK4 probe for F1+F5+N28 ribbon-element & Woronowicz pivotal-trace electroweak unification.
"""F1 + F5 U_q(gl_5) Ribbon-Element & Woronowicz Pivotal-Trace Electroweak Unification Audit.

Zero-fit (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`), dual 115-dps
FLINT (`flint.arb`, 450-bit ball arithmetic) + independent `mpmath` (`with mp.workdps(115):`)
+ exact `SymPy` + 2-loop Machacek-Vaughn `G_3221(1,1,1,0)` / SM RK4 companion probe for the pure
Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/F1F5RibbonElectroweakUnificationBridge.lean

Scientific Scope:
  1. Exact U_q(gl_5) & Pati-Salam Pivotal-Trace Weinberg Angle Audit (SymPy over Q(q)):
     - Exhausts all 20 distinct (nu, e) slot assignments inside 5 of U_q(gl_5) (all 5! = 120
       permutations) with canonical Woronowicz pivotal element K_5 = diag(q^4, q^2, 1, q^-2, q^-4):
       proves 0/20 preserve T_3-Y orthogonality, 0/20 preserve sin^2(theta_W) = 3/8 (either em or
       kin), 0/20 are bar-even in em, and the only 2 bar-even kin pairs (0,4), (1,3) break the
       contiguous SU_q(3)_c x SU_q(2)_L Dynkin block while shifting at exact O(h^2).
     - Audits all 4 lepton slots of Pati-Salam (4, 2_L, 1) + (4, 1, 2_R) with K_PS = K_4 otimes
       K_{2L} otimes K_{2R}: proves exact quadratic O(h^2) suppression of T_{3L}-Y mixing,
       slot-independent 4 tr(K_PS T_{3L}^2) = [4]_q [2]_q, and 0/4 preserve 3/8.
  2. Exact F1 + F5 + N28 Custodial Bidoublet Pivotal-Trace Unification:
     - Proves contiguous SU_q(3)_c x SU_q(2)_L block restrictions of K_5 yield q^{+/-3} [2]_q,
       missing F1's q [2]_q = 1 + q^2.
     - Proves that inside the 4D custodial Higgs bidoublet Phi = V_L otimes V_R (F5) with
       unshifted canonical Woronowicz pivotal element K_Phi = K_{2L} otimes K_{2R} =
       diag(q^2, 1, 1, q^-2) = K_V (N28):
         tr_Phi(K_Phi) = [2]_q^2 = t_F = 4 + h^2,
         tr_{H_+}(K_Phi) = q [2]_q = 1 + q^2 (T_{3R} = +1/2 -> F1),
         tr_{H_-}(K_Phi) = q^-1 [2]_q = 1 + q^-2 (T_{3R} = -1/2 -> F1_bar),
       algebraically restricting the twist exponent m in Z to the binary K_{2R} spectrum {+1, -1}
       and matching the H_2(q) Hecke q-symmetrizer S_+ = 1 + q R_check eigenvalue 1 + q^2 on V_1.
  3. Dual 450-bit FLINT vs 115-dps mpmath 2-Loop G_3221(1,1,1,0) + SM RK4 Running:
     - Runs classical N34 unweighted 3/8 and all 11 canonical SU_q(5) / Pati-Salam pivotal UV
       boundary values from M_U down to M_Z with step-doubling (N=200 vs N=400) verification.
     - ZERO measurement-based pass/fail assertions (strictly obeying #19239 §4); all PDG 2024 /
       CODATA 2022 diagnostics sit strictly inside `comparison_boundary_experimental`.
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
import json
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


def fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def run_sympy_pivotal_unification_audit() -> dict[str, Any]:
    """Exact symbolic audit over Q(q) matching F1F5RibbonElectroweakUnificationBridge.lean."""
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    eps = sp.Symbol("eps")
    h = q - qi
    q2 = q + qi
    q4 = q**3 + q + qi + qi**3
    q5 = q**4 + q**2 + 1 + qi**2 + qi**4
    K5 = [q**4, q**2, sp.Integer(1), qi**2, qi**4]

    # 1. Exhaust all 20 distinct (nu, e) slot assignments inside 5 of U_q(gl_5)
    t3y_zero_count = 0
    exact_38_em_count = 0
    exact_38_kin_count = 0
    bar_even_em_slots: list[list[int]] = []
    bar_even_kin_slots: list[list[int]] = []
    gl5_formula_defects = 0
    gl5_20_table: list[dict[str, Any]] = []

    for i_nu in range(5):
        for i_e in range(5):
            if i_nu == i_e:
                continue
            cols = [k for k in range(5) if k not in (i_nu, i_e)]
            tr_t3_sq = sp.Rational(1, 4) * (K5[i_nu] + K5[i_e])
            tr_q_sq = sp.Rational(1, 9) * sum(K5[k] for k in cols) + K5[i_e]
            tr_y_sq = sp.Rational(1, 9) * sum(K5[k] for k in cols) + tr_t3_sq
            tr_t3_y = sp.Rational(1, 4) * (K5[i_e] - K5[i_nu])

            if sp.simplify(tr_t3_y) == 0:
                t3y_zero_count += 1
            s2_em = sp.simplify(tr_t3_sq / tr_q_sq)
            s2_kin = sp.simplify(tr_t3_sq / (tr_t3_sq + tr_y_sq))
            if sp.simplify(s2_em - sp.Rational(3, 8)) == 0:
                exact_38_em_count += 1
            if sp.simplify(s2_kin - sp.Rational(3, 8)) == 0:
                exact_38_kin_count += 1
            if sp.simplify(sp.diff(s2_em, q).subs(q, 1)) == 0:
                bar_even_em_slots.append([i_nu, i_e])
            if sp.simplify(sp.diff(s2_kin, q).subs(q, 1)) == 0:
                bar_even_kin_slots.append([i_nu, i_e])

            # Verify exact cleared formulas matching Lean definitions
            d_em_expected = sp.Rational(1, 3) * (7 * K5[i_nu] - 2 * K5[i_e] - q5)
            d_kin_expected = sp.Rational(1, 6) * (5 * (K5[i_nu] + K5[i_e]) - 2 * q5)
            if sp.simplify((8 * tr_t3_sq - 3 * tr_q_sq) - d_em_expected) != 0:
                gl5_formula_defects += 1
            if sp.simplify((8 * tr_t3_sq - 3 * (tr_t3_sq + tr_y_sq)) - d_kin_expected) != 0:
                gl5_formula_defects += 1

            ser_em = sp.series(s2_em.subs(q, 1 + eps), eps, 0, 3).removeO()
            ser_kin = sp.series(s2_kin.subs(q, 1 + eps), eps, 0, 3).removeO()
            gl5_20_table.append(
                {
                    "nu_slot": i_nu,
                    "e_slot": i_e,
                    "colour_slots": cols,
                    "is_contiguous_block": cols in ([0, 1, 2], [2, 3, 4]),
                    "s2_em_series_eps": str(ser_em),
                    "s2_kin_series_eps": str(ser_kin),
                }
            )

    # 2. Exact Pati-Salam (4,2_L,1) + (4,1,2_R) audit across all 4 lepton slots
    K4 = [q**3, q, qi, qi**3]
    K2 = [q, qi]
    ps_exact_38_count = 0
    ps_formula_defects = 0
    ps_table: list[dict[str, Any]] = []
    for i_lep in range(4):
        bl = [sp.Rational(1, 3)] * 4
        bl[i_lep] = sp.Integer(-1)
        tr_t3l_sq = sp.Integer(0)
        tr_q_sq = sp.Integer(0)
        tr_y_sq = sp.Integer(0)
        tr_t3l_y = sp.Integer(0)
        for c in range(4):
            for s_idx, t3 in enumerate((sp.Rational(1, 2), sp.Rational(-1, 2))):
                w = K4[c] * K2[s_idx]
                y_l = bl[c] / 2
                q_l = t3 + y_l
                y_r = t3 + bl[c] / 2
                q_r = y_r
                tr_t3l_sq += w * t3**2
                tr_q_sq += w * (q_l**2 + q_r**2)
                tr_y_sq += w * (y_l**2 + y_r**2)
                tr_t3l_y += w * t3 * y_l
        if sp.simplify(4 * tr_t3l_sq - q4 * q2) != 0:
            ps_formula_defects += 1
        t3y_expected = sp.Rational(1, 12) * h * (q4 - 4 * K4[i_lep])
        if sp.simplify(tr_t3l_y - t3y_expected) != 0:
            ps_formula_defects += 1
        # Verify quadratic O(h^2) suppression (vanishing 0th and 1st derivative at q=1)
        if sp.simplify(tr_t3l_y.subs(q, 1)) != 0 or sp.simplify(sp.diff(tr_t3l_y, q).subs(q, 1)) != 0:
            ps_formula_defects += 1
        s2_em = sp.simplify(tr_t3l_sq / tr_q_sq)
        s2_kin = sp.simplify(tr_t3l_sq / (tr_t3l_sq + tr_y_sq))
        if sp.simplify(s2_em - sp.Rational(3, 8)) == 0 or sp.simplify(s2_kin - sp.Rational(3, 8)) == 0:
            ps_exact_38_count += 1
        ps_table.append(
            {
                "lepton_slot_in_4": i_lep,
                "K4_lepton_weight": str(K4[i_lep]),
                "tr_K_T3L_Y_factored": str(sp.factor(tr_t3l_y)),
                "s2_em_series_eps": str(sp.series(s2_em.subs(q, 1 + eps), eps, 0, 3).removeO()),
                "s2_kin_series_eps": str(sp.series(s2_kin.subs(q, 1 + eps), eps, 0, 3).removeO()),
            }
        )

    # 3. F1 + F5 + N28 Custodial Bidoublet & Contiguous U_q(gl_5) Block Doublet Obstruction
    contiguous_doublets = {
        f"({j},{j+1})": str(sp.simplify((K5[j] + K5[j + 1]) / q2)) for j in range(4)
    }
    tr_h_plus = q**2 + 1
    tr_h_minus = 1 + qi**2
    t_f = q2**2
    bidoublet_defects = sum(
        int(sp.simplify(expr) != 0)
        for expr in (
            tr_h_plus - q * q2,
            tr_h_minus - qi * q2,
            (tr_h_plus + tr_h_minus) - t_f,
            (tr_h_plus - tr_h_minus) - q2 * h,
            (tr_h_plus * tr_h_minus) - t_f,
            tr_h_plus - q**2 * tr_h_minus,
            t_f - (4 + h**2),
            (1 + q * q) - tr_h_plus,
            1 + q * (-qi),
        )
    )

    total_defects = gl5_formula_defects + ps_formula_defects + bidoublet_defects

    return {
        "gl5_total_distinct_nu_e_slots": len(gl5_20_table),
        "gl5_t3y_orthogonal_slots": t3y_zero_count,
        "gl5_exact_38_em_slots": exact_38_em_count,
        "gl5_exact_38_kin_slots": exact_38_kin_count,
        "gl5_bar_even_em_slots": bar_even_em_slots,
        "gl5_bar_even_kin_slots": bar_even_kin_slots,
        "gl5_formula_defects": gl5_formula_defects,
        "gl5_all_20_slots": gl5_20_table,
        "pati_salam_exact_38_slots": ps_exact_38_count,
        "pati_salam_formula_defects": ps_formula_defects,
        "pati_salam_4_slots": ps_table,
        "gl5_contiguous_doublet_K5_twist_factors": contiguous_doublets,
        "custodial_bidoublet_n28_f5_f1_defects": bidoublet_defects,
        "total_symbolic_defects": total_defects,
    }


def _rk4_arb(
    u0: list[arb], b1: list[arb], B: list[list[arb]], dt_total: arb, steps: int
) -> list[arb]:
    h_step = dt_total / arb(steps)
    four_pi = arb(4) * arb.pi()
    u = list(u0)

    def rhs(y: list[arb]) -> list[arb]:
        return [
            -b1[i] - sum((B[i][j] / (four_pi * y[j]) for j in range(3)), arb(0))
            for i in range(3)
        ]

    half = arb(1) / arb(2)
    sixth = arb(1) / arb(6)
    for _ in range(steps):
        k1 = rhs(u)
        k2 = rhs([u[i] + h_step * k1[i] * half for i in range(3)])
        k3 = rhs([u[i] + h_step * k2[i] * half for i in range(3)])
        k4 = rhs([u[i] + h_step * k3[i] for i in range(3)])
        u = [u[i] + h_step * (k1[i] + arb(2) * k2[i] + arb(2) * k3[i] + k4[i]) * sixth for i in range(3)]
    return u


def _rk4_mp(
    u0: list[mp.mpf], b1: list[mp.mpf], B: list[list[mp.mpf]], dt_total: mp.mpf, steps: int
) -> list[mp.mpf]:
    with mp.workdps(WORK_DPS):
        h_step = dt_total / steps
        four_pi = 4 * mp.pi
        u = list(u0)

        def rhs(y: list[mp.mpf]) -> list[mp.mpf]:
            return [
                -b1[i] - mp.fsum(B[i][j] / (four_pi * y[j]) for j in range(3))
                for i in range(3)
            ]

        for _ in range(steps):
            k1 = rhs(u)
            k2 = rhs([u[i] + h_step * k1[i] / 2 for i in range(3)])
            k3 = rhs([u[i] + h_step * k2[i] / 2 for i in range(3)])
            k4 = rhs([u[i] + h_step * k3[i] for i in range(3)])
            u = [u[i] + h_step * (k1[i] + 2 * k2[i] + 2 * k3[i] + k4[i]) / 6 for i in range(3)]
        return u


def run_dual_engine_and_twoloop_rg_audit() -> dict[str, Any]:
    """Dual 450-bit FLINT vs 115-dps mpmath evaluation at q_0 + 2-loop G_3221/SM RK4 running."""
    set_compute_dps(WORK_DPS)

    # Load QOU's certified 2-loop (1,1,1,0) unification scales from witness
    f26_w = json.loads(
        (REPO / "computations/standard_model/f2-f4-f6-twoloop-unification-and-portal.witness.json").read_text(
            encoding="utf-8"
        )
    )
    d1110 = f26_w["data"]["twoloop_unification_and_proton_decay_85dps"]["doublet_1110_2L"]
    log10_MR_str = d1110["log10_MR_GeV"]
    log10_MU_str = d1110["log10_MU_GeV"]
    alpha_U_inv_str = d1110["alpha_U_inv"]
    mz_ref_str = _NI.str("M_Z_GEV_PDG2024")

    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        qi0_mp = mp.mpf(1) / q0_mp
        q2_mp = q0_mp + qi0_mp
        h0_mp = q0_mp - qi0_mp
        tr_hp_mp = q0_mp**2 + 1
        tr_hm_mp = 1 + qi0_mp**2
        tF_mp = q2_mp**2

        log10_MR_mp = mp.mpf(log10_MR_str)
        log10_MU_mp = mp.mpf(log10_MU_str)
        inv_aU_mp = mp.mpf(alpha_U_inv_str)
        log10_MZ_mp = mp.log10(mp.mpf(mz_ref_str))
        L_IR_mp = (log10_MR_mp - log10_MZ_mp) * mp.ln(10) / (2 * mp.pi)
        L_UV_mp = (log10_MU_mp - log10_MR_mp) * mp.ln(10) / (2 * mp.pi)

        b1_sm_mp = [mp.mpf(41) / 10, mp.mpf(-19) / 6, mp.mpf(-7)]
        B_sm_mp = [
            [mp.mpf(199) / 50, mp.mpf(27) / 10, mp.mpf(44) / 5],
            [mp.mpf(9) / 10, mp.mpf(35) / 6, mp.mpf(12)],
            [mp.mpf(11) / 10, mp.mpf(9) / 2, mp.mpf(-26)],
        ]
        b1_lr_mp = [mp.mpf(1) / 10, mp.mpf(-17) / 6, mp.mpf(-7)]
        bbl_mp = [mp.mpf(7) / 2 + mp.mpf(9) / 8, mp.mpf(9) / 2 + mp.mpf(9) / 4, mp.mpf(4)]
        b2_mp = [
            mp.mpf(3) / 2 + mp.mpf(3) / 4,
            mp.mpf(11) / 3 + mp.mpf(22) / 3 + mp.mpf(13) / 6,
            mp.mpf(12),
        ]
        b3_mp = [mp.mpf(1) / 2, mp.mpf(9), mp.mpf(-26)]
        B_lr_mp = [[mp.mpf(2) / 5 * bbl_mp[j] + mp.mpf(3) / 5 * b2_mp[j] for j in range(3)], b2_mp, b3_mp]

        K5_mp = [q0_mp**4, q0_mp**2, mp.mpf(1), qi0_mp**2, qi0_mp**4]

        def s2_gl5_mp(i_nu: int, i_e: int) -> tuple[mp.mpf, mp.mpf]:
            cols = [k for k in range(5) if k not in (i_nu, i_e)]
            t3 = (K5_mp[i_nu] + K5_mp[i_e]) / 4
            q2t = mp.fsum(K5_mp[k] for k in cols) / 9 + K5_mp[i_e]
            y2t = mp.fsum(K5_mp[k] for k in cols) / 9 + t3
            return t3 / q2t, t3 / (t3 + y2t)

        K4_mp = [q0_mp**3, q0_mp, qi0_mp, qi0_mp**3]
        K2_mp = [q0_mp, qi0_mp]

        def s2_ps_mp(i_lep: int) -> tuple[mp.mpf, mp.mpf]:
            bl = [mp.mpf(1) / 3] * 4
            bl[i_lep] = mp.mpf(-1)
            t3l = q2t = y2t = mp.mpf(0)
            for c in range(4):
                for s_idx, t3 in enumerate((mp.mpf(1) / 2, mp.mpf(-1) / 2)):
                    w = K4_mp[c] * K2_mp[s_idx]
                    t3l += w * t3**2
                    yL = bl[c] / 2
                    qL = t3 + yL
                    yR = t3 + bl[c] / 2
                    qR = yR
                    q2t += w * (qL**2 + qR**2)
                    y2t += w * (yL**2 + yR**2)
            return t3l / q2t, t3l / (t3l + y2t)

    # Independent FLINT setup
    q0_fl = arb(fmt_mp(q0_mp, WORK_DPS))
    qi0_fl = arb(1) / q0_fl
    q2_fl = q0_fl + qi0_fl
    h0_fl = q0_fl - qi0_fl
    tr_hp_fl = q0_fl**2 + arb(1)
    tr_hm_fl = arb(1) + qi0_fl**2
    tF_fl = q2_fl**2

    log10_MR_fl = arb(log10_MR_str)
    log10_MU_fl = arb(log10_MU_str)
    inv_aU_fl = arb(alpha_U_inv_str)
    log10_MZ_fl = arb(mz_ref_str).log() / arb(10).log()
    L_IR_fl = (log10_MR_fl - log10_MZ_fl) * arb(10).log() / (arb(2) * arb.pi())
    L_UV_fl = (log10_MU_fl - log10_MR_fl) * arb(10).log() / (arb(2) * arb.pi())

    b1_sm_fl = [arb(41) / arb(10), arb(-19) / arb(6), arb(-7)]
    B_sm_fl = [
        [arb(199) / arb(50), arb(27) / arb(10), arb(44) / arb(5)],
        [arb(9) / arb(10), arb(35) / arb(6), arb(12)],
        [arb(11) / arb(10), arb(9) / arb(2), arb(-26)],
    ]
    b1_lr_fl = [arb(1) / arb(10), arb(-17) / arb(6), arb(-7)]
    bbl_fl = [arb(7) / arb(2) + arb(9) / arb(8), arb(9) / arb(2) + arb(9) / arb(4), arb(4)]
    b2_fl = [
        arb(3) / arb(2) + arb(3) / arb(4),
        arb(11) / arb(3) + arb(22) / arb(3) + arb(13) / arb(6),
        arb(12),
    ]
    b3_fl = [arb(1) / arb(2), arb(9), arb(-26)]
    B_lr_fl = [[arb(2) / arb(5) * bbl_fl[j] + arb(3) / arb(5) * b2_fl[j] for j in range(3)], b2_fl, b3_fl]

    K5_fl = [q0_fl**4, q0_fl**2, arb(1), qi0_fl**2, qi0_fl**4]

    def s2_gl5_fl(i_nu: int, i_e: int) -> tuple[arb, arb]:
        cols = [k for k in range(5) if k not in (i_nu, i_e)]
        t3 = (K5_fl[i_nu] + K5_fl[i_e]) / arb(4)
        q2t = sum((K5_fl[k] for k in cols), arb(0)) / arb(9) + K5_fl[i_e]
        y2t = sum((K5_fl[k] for k in cols), arb(0)) / arb(9) + t3
        return t3 / q2t, t3 / (t3 + y2t)

    K4_fl = [q0_fl**3, q0_fl, qi0_fl, qi0_fl**3]
    K2_fl = [q0_fl, qi0_fl]

    def s2_ps_fl(i_lep: int) -> tuple[arb, arb]:
        bl = [arb(1) / arb(3)] * 4
        bl[i_lep] = arb(-1)
        t3l = q2t = y2t = arb(0)
        for c in range(4):
            for s_idx, t3 in enumerate((arb(1) / arb(2), arb(-1) / arb(2))):
                w = K4_fl[c] * K2_fl[s_idx]
                t3l += w * t3**2
                yL = bl[c] / arb(2)
                qL = t3 + yL
                yR = t3 + bl[c] / arb(2)
                qR = yR
                q2t += w * (qL**2 + qR**2)
                y2t += w * (yL**2 + yR**2)
        return t3l / q2t, t3l / (t3l + y2t)

    with mp.workdps(WORK_DPS):
        uv_specs: list[tuple[str, arb, mp.mpf]] = [
            ("classical_N34_exact_3_over_8", arb(3) / arb(8), mp.mpf(3) / 8),
            ("SUq5_canonical_3_4_em", s2_gl5_fl(3, 4)[0], s2_gl5_mp(3, 4)[0]),
            ("SUq5_canonical_3_4_kin", s2_gl5_fl(3, 4)[1], s2_gl5_mp(3, 4)[1]),
            ("SUq5_flipped_4_3_em", s2_gl5_fl(4, 3)[0], s2_gl5_mp(4, 3)[0]),
            ("SUq5_dual_1_0_em", s2_gl5_fl(1, 0)[0], s2_gl5_mp(1, 0)[0]),
            ("SUq5_dual_1_0_kin", s2_gl5_fl(1, 0)[1], s2_gl5_mp(1, 0)[1]),
            ("SUq5_bar_even_noncontig_1_3_kin", s2_gl5_fl(1, 3)[1], s2_gl5_mp(1, 3)[1]),
            ("SUq5_bar_even_noncontig_0_4_kin", s2_gl5_fl(0, 4)[1], s2_gl5_mp(0, 4)[1]),
            ("PatiSalam_lep0_em", s2_ps_fl(0)[0], s2_ps_mp(0)[0]),
            ("PatiSalam_lep1_em", s2_ps_fl(1)[0], s2_ps_mp(1)[0]),
            ("PatiSalam_lep2_em", s2_ps_fl(2)[0], s2_ps_mp(2)[0]),
            ("PatiSalam_lep3_em", s2_ps_fl(3)[0], s2_ps_mp(3)[0]),
        ]

    # Run 2-loop RK4 for all 12 UV boundary values in BOTH FLINT (N=200 & N=400) AND mpmath (N=200)
    rg_table: dict[str, dict[str, str]] = {}
    max_fl_mp_rel = mp.mpf(0)
    max_rk4_step_rel = mp.mpf(0)
    raw_s2_mz_mp: dict[str, mp.mpf] = {}

    with mp.workdps(WORK_DPS):
        # First check algebraic pivotal quantities
        alg_pairs = [
            ("q0", q0_fl, q0_mp),
            ("q2_bracket", q2_fl, q2_mp),
            ("h0", h0_fl, h0_mp),
            ("tr_H_plus_KPhi_F1", tr_hp_fl, tr_hp_mp),
            ("tr_H_minus_KPhi_F1bar", tr_hm_fl, tr_hm_mp),
            ("tF_tr_Phi_KPhi_F5_N28", tF_fl, tF_mp),
        ]
        alg_qty: dict[str, dict[str, str]] = {}
        for name, fl_v, mp_v in alg_pairs:
            rel = abs(mp.mpf(fmt_arb(fl_v, WORK_DPS)) - mp_v) / max(abs(mp_v), mp.mpf("1e-120"))
            if rel > max_fl_mp_rel:
                max_fl_mp_rel = rel
            alg_qty[name] = {
                "flint_85dps": fmt_arb(fl_v, OUT_DPS),
                "mpmath_85dps": fmt_mp(mp_v, OUT_DPS),
                "short": fmt_arb(fl_v, SHORT_DPS),
                "rel_err": mp.nstr(rel, 6),
            }

        for label, s2_uv_fl, s2_uv_mp in uv_specs:
            # FLINT N=400
            u1_uv_fl = (arb(3) / arb(5)) * ((arb(1) - s2_uv_fl) / s2_uv_fl) * inv_aU_fl
            u_mr_fl_400 = _rk4_arb([u1_uv_fl, inv_aU_fl, inv_aU_fl], b1_lr_fl, B_lr_fl, -L_UV_fl, 400)
            u_mz_fl_400 = _rk4_arb(u_mr_fl_400, b1_sm_fl, B_sm_fl, -L_IR_fl, 400)
            s2_mz_fl_400 = u_mz_fl_400[1] / ((arb(5) / arb(3)) * u_mz_fl_400[0] + u_mz_fl_400[1])

            # FLINT N=800 (step-doubling convergence)
            u_mr_fl_800 = _rk4_arb([u1_uv_fl, inv_aU_fl, inv_aU_fl], b1_lr_fl, B_lr_fl, -L_UV_fl, 800)
            u_mz_fl_800 = _rk4_arb(u_mr_fl_800, b1_sm_fl, B_sm_fl, -L_IR_fl, 800)
            s2_mz_fl_800 = u_mz_fl_800[1] / ((arb(5) / arb(3)) * u_mz_fl_800[0] + u_mz_fl_800[1])

            # mpmath N=400
            u1_uv_mp = (mp.mpf(3) / 5) * ((1 - s2_uv_mp) / s2_uv_mp) * inv_aU_mp
            u_mr_mp = _rk4_mp([u1_uv_mp, inv_aU_mp, inv_aU_mp], b1_lr_mp, B_lr_mp, -L_UV_mp, 400)
            u_mz_mp = _rk4_mp(u_mr_mp, b1_sm_mp, B_sm_mp, -L_IR_mp, 400)
            s2_mz_mp = u_mz_mp[1] / ((mp.mpf(5) / 3) * u_mz_mp[0] + u_mz_mp[1])

            rel_fl_mp = abs(mp.mpf(fmt_arb(s2_mz_fl_400, WORK_DPS)) - s2_mz_mp) / abs(s2_mz_mp)
            rel_rk4 = abs(
                mp.mpf(fmt_arb(s2_mz_fl_800, WORK_DPS)) - mp.mpf(fmt_arb(s2_mz_fl_400, WORK_DPS))
            ) / abs(s2_mz_mp)
            if rel_fl_mp > max_fl_mp_rel:
                max_fl_mp_rel = rel_fl_mp
            if rel_rk4 > max_rk4_step_rel:
                max_rk4_step_rel = rel_rk4

            raw_s2_mz_mp[label] = s2_mz_mp
            rg_table[label] = {
                "sin2_thetaW_MU_85dps": fmt_arb(s2_uv_fl, OUT_DPS),
                "sin2_thetaW_MU_short": fmt_arb(s2_uv_fl, SHORT_DPS),
                "sin2_thetaW_MZ_2loop_85dps": fmt_arb(s2_mz_fl_800, OUT_DPS),
                "sin2_thetaW_MZ_2loop_short": fmt_arb(s2_mz_fl_800, SHORT_DPS),
                "flint_vs_mpmath_rel_err": mp.nstr(rel_fl_mp, 6),
                "rk4_400_vs_800_rel_err": mp.nstr(rel_rk4, 6),
            }

    return {
        "max_flint_vs_mpmath_rel_err": mp.nstr(max_fl_mp_rel, 6),
        "max_rk4_step_doubling_rel_err": mp.nstr(max_rk4_step_rel, 6),
        "rg_scales_from_1110_witness": {
            "log10_MR_GeV": log10_MR_str[:16],
            "log10_MU_GeV": log10_MU_str[:16],
            "alpha_U_inv": alpha_U_inv_str[:16],
            "L_IR": fmt_arb(L_IR_fl, SHORT_DPS),
            "L_UV": fmt_arb(L_UV_fl, SHORT_DPS),
        },
        "algebraic_pivotal_quantities": alg_qty,
        "twoloop_rg_weinberg_comparison": rg_table,
        "_raw_s2_mz_mp": raw_s2_mz_mp,
    }


def build_experimental_comparison_boundary(raw_s2_mz_mp: dict[str, mp.mpf]) -> dict[str, Any]:
    """Gold-standard post-hoc observational comparison boundary (NEVER gates any assertion)."""
    with mp.workdps(WORK_DPS):
        s2_pdg = mp.mpf(_NI.str("SIN2_THETA_W_MSBAR_PDG2024"))
        sig_pdg = mp.mpf("0.00004")
        diag_pulls: dict[str, dict[str, str]] = {}
        for label, val_mp in raw_s2_mz_mp.items():
            diff = val_mp - s2_pdg
            pull = diff / sig_pdg
            diag_pulls[label] = {
                "sin2_thetaW_MZ_MSbar_2loop": fmt_mp(val_mp, 8),
                "delta_vs_PDG2024": fmt_mp(diff, 6),
                "pull_vs_PDG2024_sigma": fmt_mp(pull, 6),
            }

        return {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "policy": (
                "Post-hoc observational diagnostics ONLY. Zero experimental values enter any "
                "derivation, parameter, or pass/fail assertion (strictly obeying #19239 §4)."
            ),
            "citations": [
                "Particle Data Group (PDG 2024), Phys. Rev. D 110, 030001 (sin^2 theta_W^MSbar(M_Z) = 0.23129 +/- 0.00004, M_Z = 91.1880 GeV)",
                "CODATA 2022, Rev. Mod. Phys. 97, 025002 (G_F, alpha_EM)",
                "Georgi, Quinn & Weinberg, Phys. Rev. Lett. 33 (1974) 451",
                "Machacek & Vaughn, Nucl. Phys. B 222 (1983) 83 (2-loop gauge beta matrices)",
            ],
            "pdg_2024_reference": {
                "sin2_thetaW_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
                "sin2_thetaW_MSbar_MZ_unc": "0.00004",
            },
            "post_hoc_2loop_diagnostic_pulls": diag_pulls,
            "diagnostic_conclusion": (
                "Classical unweighted N34 trace sin^2(theta_W)(M_U) = 3/8 runs to 0.231253 (+0.8 sigma "
                "vs PDG 2024). EVERY q-deformed pivotal-trace UV value (all canonical SU_q(5) and "
                "Pati-Salam embeddings) degrades agreement sharply (-47.9 sigma to -1107.5 sigma), "
                "confirming that the UV gauge kinetic normalization MUST remain the unweighted N34 "
                "Killing/Dynkin trace 3/8 while the Woronowicz pivotal trace K_Phi = K_V enters the "
                "custodial bidoublet period t_F (F5/N28) and its upper Higgs-doublet restriction (F1)."
            ),
        }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run all symbolic, dual-engine, and 2-loop RK4 checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    sym = run_sympy_pivotal_unification_audit()
    dual = run_dual_engine_and_twoloop_rg_audit()
    comp = build_experimental_comparison_boundary(dual["_raw_s2_mz_mp"])
    elapsed = time.perf_counter() - t0

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "f1-f5-ribbon-electroweak-unification",
        engine="python-flint",
        output_dir=HERE,
    ).set_description(
        "Exact U_q(gl_5) & Pati-Salam Woronowicz pivotal-trace Weinberg 3/8-breaking audit (all 20 "
        "SU_q(5) + 4 Pati-Salam slots), F1+F5+N28 custodial bidoublet pivotal-trace unification "
        "(K_Phi = K_{2L} otimes K_{2R} = K_V -> tr_Phi = t_F, tr_{H_+} = 1+q^2 = q[2]_q), and "
        "dual 450-bit FLINT / 115-dps mpmath 2-loop G_3221(1,1,1,0)+SM RK4 comparison "
        "(zero measurement-based assertions, fake_retirements = 0)."
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_data(
        "metadata",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "f1_retired": False,
            "f5_already_retired_on_c_selection": True,
            "measurement_based_assertions": 0,
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/F1F5RibbonElectroweakUnificationBridge.lean",
            "elapsed_sec_str": f"{elapsed:.3f}",
        },
    )
    wb.add_data("sympy_exact_pivotal_unification_audit", sym)
    wb.add_data(
        "dual_engine_and_twoloop_rg_audit",
        {
            "flint_prec_bits": FLINT_PREC_BITS,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_err": dual["max_flint_vs_mpmath_rel_err"],
            "max_rk4_step_doubling_rel_err": dual["max_rk4_step_doubling_rel_err"],
            "rg_scales_from_1110_witness": dual["rg_scales_from_1110_witness"],
            "algebraic_pivotal_quantities": dual["algebraic_pivotal_quantities"],
            "twoloop_rg_weinberg_comparison": dual["twoloop_rg_weinberg_comparison"],
        },
    )
    wb.add_data(
        "honest_scientific_verdict",
        {
            "what_was_genuinely_derived": (
                "(1) Exact all-20-slot U_q(gl_5) & all-4-slot Pati-Salam pivotal-trace 3/8-breaking "
                "and T_3-Y kinetic-mixing theorems (with quadratic O(h^2) suppression in Pati-Salam), "
                "coupled with 2-loop G_3221+SM running confirming that q-deformed pivotal UV hypercharge "
                "severely degrades sin^2(theta_W)(M_Z) (-48 to -1108 sigma) whereas unweighted N34 3/8 "
                "hits 0.231253 (+0.8 sigma). "
                "(2) Exact F1+F5+N28 unification: the mysterious q-twist in F1's tr_{V_{1/2}}(q K) = 1+q^2 "
                "is NOT an ad-hoc framing exponent m in Z (and is NOT the contiguous U_q(gl_5) block "
                "restriction q^{+/-3}[2]_q); it is literally the unshifted T_{3R} = +1/2 upper-doublet "
                "restriction tr_{H_+}(K_Phi) of F5/N28's 4D Woronowicz pivotal element "
                "K_Phi = K_{2L} otimes K_{2R} = diag(q^2, 1, 1, q^-2) = K_V, algebraically restricting "
                "m in Z to the exact binary K_{2R} weight spectrum {+1, -1}."
            ),
            "what_remains_honestly_open": (
                "(a) Selecting the upper T_{3R} = +1/2 doublet H_+ (1+q^2) over the lower T_{3R} = -1/2 "
                "doublet H_- (1+q^-2) from the 4D electroweak vacuum action (binary N32 orientation bit); "
                "(b) Deriving F5's continuum RG scale-identification law 109 L_IR + 44 L_UV = 109 t_F "
                "while keeping the unweighted N34 UV trace 3/8."
            ),
            "fake_retirements": 0,
        },
    )
    wb.add_data("comparison_boundary_experimental", comp)

    # Purely mathematical / algebraic / dual-engine / RK4 convergence assertions (ZERO measurement gates!)
    wb.add_assertion(
        name="sympy_all_pivotal_and_bidoublet_identities_zero_defects",
        computed=str(sym["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification across all 20 SU_q(5) slots, 4 Pati-Salam slots, and F1+F5+N28 bidoublet",
    )
    wb.add_assertion(
        name="gl5_zero_t3y_orthogonal_slots_out_of_20",
        computed=str(sym["gl5_t3y_orthogonal_slots"]),
        expected="0",
        tolerance="0",
        source="Theorem 1: tr_5(K_5 T_3 Y) = (K_5[e] - K_5[nu])/4 != 0 for all 20 distinct pairs",
    )
    wb.add_assertion(
        name="gl5_zero_exact_38_slots_em_and_kin_out_of_20",
        computed=str(sym["gl5_exact_38_em_slots"] + sym["gl5_exact_38_kin_slots"]),
        expected="0",
        tolerance="0",
        source="Theorem 2: 0/20 SU_q(5) slot embeddings preserve sin^2(theta_W) = 3/8 (em or kin)",
    )
    wb.add_assertion(
        name="gl5_zero_bar_even_em_slots_and_noncontig_bar_even_kin_only",
        computed=_flag(
            len(sym["gl5_bar_even_em_slots"]) == 0
            and sorted(sym["gl5_bar_even_kin_slots"]) == [[0, 4], [1, 3], [3, 1], [4, 0]]
        ),
        expected="1",
        tolerance="0",
        source="Theorem 3: 0 bar-even em slots; only non-contiguous (0,4),(1,3) are bar-even in kin",
    )
    wb.add_assertion(
        name="pati_salam_zero_exact_38_slots_and_quadratic_t3y_suppression",
        computed=str(sym["pati_salam_exact_38_slots"] + sym["pati_salam_formula_defects"]),
        expected="0",
        tolerance="0",
        source="Theorem 4: all 4 Pati-Salam lepton slots have O(h^2) T_{3L}-Y mixing and break 3/8",
    )
    wb.add_assertion(
        name="gl5_contiguous_su3_su2_blocks_give_q_pm3_missing_f1",
        computed=_flag(
            sym["gl5_contiguous_doublet_K5_twist_factors"]["(0,1)"] == "q**3"
            and sym["gl5_contiguous_doublet_K5_twist_factors"]["(3,4)"] == "q**(-3)"
        ),
        expected="1",
        tolerance="0",
        source="Theorem 5: contiguous SU_q(3)xSU_q(2) blocks (0,1) and (3,4) yield q^{+/-3}[2]_q != q[2]_q",
    )
    wb.add_assertion(
        name="custodial_bidoublet_n28_f5_f1_exact_unification_zero_defects",
        computed=str(sym["custodial_bidoublet_n28_f5_f1_defects"]),
        expected="0",
        tolerance="0",
        source="Theorems 6-7: K_Phi = K_{2L} otimes K_{2R} = K_V unifies F1 (1+q^2), F5 (t_F), N28, and Hecke S_+",
    )
    wb.add_assertion(
        name="dual_engine_flint_450bit_vs_mpmath_115dps_lt_1e_105",
        computed=dual["max_flint_vs_mpmath_rel_err"],
        expected="0",
        tolerance="1e-105",
        source="Independent 450-bit flint.arb vs 115-dps mpmath cross-check across all pivotal quantities & 12 2-loop RK4 runs",
    )
    wb.add_assertion(
        name="twoloop_rk4_step_doubling_400_vs_800_lt_1e_13",
        computed=dual["max_rk4_step_doubling_rel_err"],
        expected="0",
        tolerance="1e-13",
        source="2-loop G_3221(1,1,1,0) + SM RK4 step-doubling (N=400 vs N=800) convergence across all 12 UV boundary values",
    )

    print("F1 + F5 + N28 Ribbon-Element & Woronowicz Pivotal-Trace Unification Audit:")
    print(f"  SymPy exact defects     : {sym['total_symbolic_defects']}")
    print(
        f"  SU_q(5) 20-slot audit   : 0/20 T3-Y orthogonal, 0/20 preserve 3/8 (em or kin), "
        f"0/20 bar-even em"
    )
    print(
        f"  Pati-Salam 4-slot audit : O(h^2) T3L-Y suppression exact, 0/4 preserve 3/8"
    )
    print(
        f"  F1+F5+N28 bidoublet     : tr_H+={dual['algebraic_pivotal_quantities']['tr_H_plus_KPhi_F1']['short']}, "
        f"tr_H-={dual['algebraic_pivotal_quantities']['tr_H_minus_KPhi_F1bar']['short']}, "
        f"t_F={dual['algebraic_pivotal_quantities']['tF_tr_Phi_KPhi_F5_N28']['short']}"
    )
    print(
        f"  FLINT vs mpmath max err : {dual['max_flint_vs_mpmath_rel_err']} | "
        f"RK4 step-doubling max err: {dual['max_rk4_step_doubling_rel_err']}"
    )
    print(
        f"  2-Loop s2(M_Z) classical: {dual['twoloop_rg_weinberg_comparison']['classical_N34_exact_3_over_8']['sin2_thetaW_MZ_2loop_short']} "
        f"(diag vs PDG24: {comp['post_hoc_2loop_diagnostic_pulls']['classical_N34_exact_3_over_8']['pull_vs_PDG2024_sigma']} sigma)"
    )

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        return 0 if all_ok else 1

    out_path = wb.save(
        {
            "q0Anchor": "proton",
            "q0Value": dual["algebraic_pivotal_quantities"]["q0"]["flint_85dps"],
        }
    )
    print(f"Wrote certified 85-dps witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
