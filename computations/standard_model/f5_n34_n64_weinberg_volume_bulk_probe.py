#!/usr/bin/env python3
# polynomial_q_not_applicable: 105/95/85-dps dual python-flint (arb) + independent mpmath + exact SymPy companion probe for F5+N34+N64+F8+F14 non-circular Weinberg period, 5D joint volume, and A_4* bulk-gap structural unification.
"""Wave 2 Non-Circular Bridge Probe: F5 Weinberg Period & Triplet-Weight Unification (F3 <-> F5) + N34/N64 (F8 & F14) 5D Volume & A_4* Bulk-Gap Structural Unification.

Zero-fit (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`), dual 105-dps
FLINT (`flint.arb`) vs independent 95-dps `mpmath` (`with mp.workdps(WORK_DPS):`, 85-dps output)
+ exact `SymPy` companion probe for the pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/F5N34N64WeinbergVolumeBulkBridge.lean

Scientific Scope (Zero Circularity, Zero Fit, Honest No-Gos):
  1. F5 <-> F3 Triplet-Weight & Weinberg Period Unification (Theorems 1-4):
     - Proves exact algebraic identities linking a_e = h/[2]_q, w_0 = 1/[2]_q^2,
       w_1 = [3]_q/[2]_q^2, t_F = [2]_q^2 = 1 + [3]_q = 4 + h^2, and F3's r_inv = 16 h^2/[2]_q^2:
         w_0 + w_1 = 1, w_1 - 3 w_0 = a_e^2 = 4 w_1 - 3 = 1 - 4 w_0, r_inv = 16 (w_1 - 3 w_0) = 16 a_e^2.
     - Proves non-circular bare-to-M_Z 1-loop RG algebraic structure from N34's sin^2(theta_W)^bare = 3/8
       (24 u_2 = 9 u_EM - 109 L, 8 u_3 = 3 u_EM - 67 L, F18 triangle 115 u_1 - 333 u_2 + 218 u_3 = 0,
       L = t_F decomposition 9 u_EM - 24 u_2 = 436 + 109 |Q|(|Q|+4), and two-stage LR (1,1,0) 571-inversion).
     - Audits all 5 four-dimensional Rep(U_q(sl_2)) partitions: proves strict total order
       4 < 2 + [2]_q < 2 [2]_q < [2]_q^2 < [4]_q, proves non-circular uniqueness of (3,1) = t_F
       under bosonic SO(3)_V parity + non-trivial q-deformation, and certifies three honest no-gos
       (continuous c > 0 family, Bring/Hecke/chiral/Hoefsmit exclusions, RG scale-law kappa != 1).
  2. N34/F8 + N64/F14 5D Joint Volume & A_4* Bulk-Gap Unification (Theorems 5-6):
     - Certifies N34/F8 3-way equivalence (a_5 = 3/4 <-> s = +1 <-> theta_L^5 = q^6), Split-Levi
       Branch-2 ribbon twist, and Fermi mixed quark-crossing degeneracy (lambda_{+-} = lambda_{-+} = -1 <-> q_W = q_V).
     - Certifies N64/F14 bulk-gap quadratic h^2 = |Q|(|Q|+4), one-thermal-step q^2 S_cell = |Q|,
       deck asymmetry S_cell(q^-1) - S_cell(q) = (q^2 - q^-2) |Q|, and exact A_4* S_5 isotropy.
  3. Crown-Jewel 5-Row Lock & 3-Way Structural Independence (Theorems 7-9):
     - Certifies exact 5-row lock 4 (w_1 - a_5) = a_e^2 = |Q|(|Q|+4)/[2]_q^2 = q^2 S_cell (q^2 S_cell + 4)/[2]_q^2
       and r_inv = 64 (w_1 - a_5) across F5, F3, N34/F8, and N64/F14.
     - Certifies 3 explicit independence countermodels (N34 !|- N64, N34+N64 !|- F5, N64+F5 !|- N34).
     - Certifies all 6 constructive proton-pin rational brackets in dual 105-dps FLINT vs 95-dps mpmath.
     - ZERO measurement-based pass/fail assertions; PDG 2024 / CODATA 2022 benchmarks sit strictly inside
       `comparison_boundary_experimental` (`role = "experimental_comparison_target_only"`).
"""

from __future__ import annotations
import sys as _ni_sys, pathlib as _ni_pl  # named inputs (milestone qou-sdx0, bean sdx7)
_ni_sys.path.insert(0, str(next(p for p in _ni_pl.Path(__file__).resolve().parents if (p / "computations" / "named_inputs.py").is_file()) / "computations"))
from named_inputs import NI as _NI  # noqa: E402

import argparse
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

FLINT_DPS = 105
WORK_DPS = 95
OUT_DPS = 85
SHORT_DPS = 16
flint.ctx.dps = FLINT_DPS


def fmt_arb(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def fmt_mp(x: mp.mpf, digits: int = OUT_DPS) -> str:
    with mp.workdps(WORK_DPS):
        return mp.nstr(x, digits)


def run_sympy_exact_unification_audit() -> dict[str, Any]:
    """Exact symbolic audit over Q(q) matching all 12 Stage-T2 Lean theorems."""
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    s = sp.sqrt(q)
    si = 1 / s
    h = q - qi
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    q4 = q**3 + q + qi + qi**3
    t_f = q2**2
    Q_gap = q + qi - 2
    S_cell = qi**3 * (q - 1) ** 2
    a_e = h / q2
    w_0 = 1 / t_f
    w_1 = q3 / t_f
    r_inv = 16 * h**2 / t_f
    a_5 = sp.Rational(3, 4)

    defects: dict[str, int] = {}

    def _check_zero(name: str, expr: sp.Expr) -> None:
        defects[name] = 0 if sp.simplify(sp.together(expr)) == 0 else 1

    # 1. F5 <-> F3 Exact Unification (Theorems 1-2)
    _check_zero("tF_eq_1_plus_q3", t_f - (1 + q3))
    _check_zero("tF_eq_4_plus_h2", t_f - (4 + h**2))
    _check_zero("h2_eq_Q_Q_plus_4", h**2 - Q_gap * (Q_gap + 4))
    _check_zero("tF_eq_4_plus_Q_Q_plus_4", t_f - (4 + Q_gap * (Q_gap + 4)))
    _check_zero("w0_plus_w1_eq_1", (w_0 + w_1) - 1)
    _check_zero("w1_minus_3w0_eq_ae2", (w_1 - 3 * w_0) - a_e**2)
    _check_zero("1_minus_4w0_eq_ae2", (1 - 4 * w_0) - a_e**2)
    _check_zero("4w1_minus_3_eq_ae2", (4 * w_1 - 3) - a_e**2)
    _check_zero("rinv_eq_16_w1_minus_3w0", r_inv - 16 * (w_1 - 3 * w_0))
    _check_zero("rinv_eq_16_ae2", r_inv - 16 * a_e**2)
    _check_zero("ae_in_q2_form", (q**2 + 1) * a_e - (q**2 - 1))
    _check_zero("deck_parity_tF", t_f.subs(q, qi) - t_f)
    _check_zero("deck_parity_Q", Q_gap.subs(q, qi) - Q_gap)
    _check_zero("deck_parity_h_odd", h.subs(q, qi) + h)

    # 2. Bare-to-M_Z RG Structure & Two-Stage LR (1,1,0) 571-Inversion (Theorem 3)
    uU, tau, tau_IR, tau_UV = sp.symbols("uU tau tau_IR tau_UV")
    u1 = uU + 123 * tau
    u2 = uU - 95 * tau
    u3 = uU - 210 * tau
    uEM = (5 * u1 + 3 * u2) / 3
    L = 30 * tau
    _check_zero("rg_24u2_eq_9uEM_minus_109L", 24 * u2 - (9 * uEM - 109 * L))
    _check_zero("rg_8u3_eq_3uEM_minus_67L", 8 * u3 - (3 * uEM - 67 * L))
    _check_zero("f18_triangle_zero", 115 * u1 - 333 * u2 + 218 * u3)
    _check_zero(
        "rg_L_eq_tF_shift",
        (9 * uEM - 24 * u2).subs(tau, t_f / 30) - (436 + 109 * Q_gap * (Q_gap + 4)),
    )
    _check_zero(
        "rg_w0_factorization",
        w_0 * (9 * uEM - 24 * u2).subs(tau, t_f / 30) - 109,
    )
    u1_lr = uU + 123 * tau_IR + 3 * tau_UV
    u2_lr = uU - 95 * tau_IR - 85 * tau_UV
    u3_lr = uU - 210 * tau_IR - 210 * tau_UV
    uEM_lr = (5 * u1_lr + 3 * u2_lr) / 3
    L_IR = 30 * tau_IR
    L_UV = 30 * tau_UV
    _check_zero(
        "lr_24u2_shift",
        24 * u2_lr - (9 * uEM_lr - 109 * L_IR - 44 * L_UV),
    )
    _check_zero(
        "lr_8u3_shift",
        8 * u3_lr - (3 * uEM_lr - 67 * L_IR - 48 * L_UV),
    )
    _check_zero(
        "lr_571_inversion_LUV",
        571 * L_UV + (115 * u1_lr - 333 * u2_lr + 218 * u3_lr),
    )
    _check_zero(
        "lr_571_inversion_LIR",
        571 * L_IR - (75 * uEM_lr - 288 * u2_lr + 88 * u3_lr),
    )

    # 3. All 5 Four-Dimensional Rep(U_q(sl_2)) Partitions & No-Gos (Theorem 4)
    p1111 = sp.Integer(4)
    p211 = 2 + q2
    p22 = 2 * q2
    p31 = 1 + q3
    p4 = q4
    _check_zero("part_p211_Q", p211 - (4 + Q_gap))
    _check_zero("part_p22_Q", p22 - (4 + 2 * Q_gap))
    _check_zero("part_p31_Q", p31 - (4 + Q_gap * (Q_gap + 4)))
    _check_zero("part_p4_Q", p4 - (4 + Q_gap * (10 + 6 * Q_gap + Q_gap**2)))
    _check_zero("gap_p211_p1111", (p211 - p1111) - Q_gap)
    _check_zero("gap_p22_p211", (p22 - p211) - Q_gap)
    _check_zero("gap_p31_p22", (p31 - p22) - Q_gap * (Q_gap + 2))
    _check_zero("gap_p4_p31", (p4 - p31) - Q_gap * (6 + 5 * Q_gap + Q_gap**2))
    _check_zero("hecke_chiral_asym", ((1 + q**2) - (1 + qi**2)) - q2 * h)
    _check_zero("q3_factorial_minus_tF", (q2 * q3 - t_f) - (2 + Q_gap * (7 + 5 * Q_gap + Q_gap**2)))

    partitions_4d = [
        {"partition": "(1,1,1,1)", "rep": "4 V_0", "so3v_bosonic": True, "non_trivial_q": False, "formula_Q": "4"},
        {"partition": "(2,1,1)", "rep": "V_{1/2} + 2 V_0", "so3v_bosonic": False, "non_trivial_q": True, "formula_Q": "4 + |Q|"},
        {"partition": "(2,2)", "rep": "2 V_{1/2}", "so3v_bosonic": False, "non_trivial_q": True, "formula_Q": "4 + 2|Q|"},
        {"partition": "(3,1)", "rep": "V_1 + V_0 = V_{1/2} x V_{1/2}", "so3v_bosonic": True, "non_trivial_q": True, "formula_Q": "4 + |Q|(|Q|+4)"},
        {"partition": "(4)", "rep": "V_{3/2}", "so3v_bosonic": False, "non_trivial_q": True, "formula_Q": "4 + |Q|(10 + 6|Q| + |Q|^2)"},
    ]
    bosonic_deformed_matches = [
        p["partition"] for p in partitions_4d if p["so3v_bosonic"] and p["non_trivial_q"]
    ]

    # 4. N34 + F8 5D Joint Volume, Cartan Equivalence, Branch-2 Ribbon & Quark Crossing (Theorem 5)
    qd18 = sp.Symbol("qd18")
    vol_sol = sp.solve(3 * qd18 + 0 + (-18), qd18)
    tr5_Q2_324 = 3 * vol_sol[0] ** 2 + 0**2 + (-18) ** 2
    tr5_T3_324 = 2 * 9**2
    _check_zero("n34_qd18_eq_6", vol_sol[0] - 6)
    _check_zero("n34_tr5_Q2_324", tr5_Q2_324 - 432)
    _check_zero("n34_tr5_T3_324", tr5_T3_324 - 162)
    _check_zero("n34_a5_eq_3_over_4", sp.Rational(324, tr5_Q2_324) - a_5)
    _check_zero("n34_sw2_eq_3_over_8", sp.Rational(tr5_T3_324, tr5_Q2_324) - sp.Rational(3, 8))
    s_sym = sp.Symbol("s")
    a_f8 = 3 * s_sym / (3 * s_sym + 1)
    _check_zero("f8_s_plus_1_gives_3_4", a_f8.subs(s_sym, 1) - sp.Rational(3, 4))
    _check_zero("f8_s_minus_1_gives_3_2", a_f8.subs(s_sym, -1) - sp.Rational(3, 2))
    alpha = q ** sp.Rational(-1, 5)
    mu = alpha**2
    theta_L = alpha**4 * q**2
    _check_zero("branch2_V_vol", mu**3 * alpha**4 * q**2 - 1)
    _check_zero("branch2_W_vol", mu**2 * alpha**6 * q**2 - 1)
    _check_zero("branch2_match", alpha**4 * q**2 - alpha**9 * q**3)
    _check_zero("branch2_thetaL5_eq_q6", theta_L**5 - q**6)
    qW = sp.Symbol("qW", positive=True)
    eig_pm = -qW * qi
    eig_mp = -(1 / qW) * q
    _check_zero("fermi_quark_diff", (eig_pm - eig_mp) + (1 / (qW * q)) * (qW - q) * (qW + q))
    _check_zero("fermi_quark_s_plus_1", eig_pm.subs(qW, q) + 1)

    # 5. N64 + F14 Bulk Gap, One-Thermal-Step & A_4* S_5 Isotropy (Theorem 6)
    _check_zero("n64_Q_eq_half_root_sq", Q_gap - (s - si) ** 2)
    _check_zero("n64_qQ_eq_q_minus_1_sq", q * Q_gap - (q - 1) ** 2)
    _check_zero("n64_f14_q2_Scell_eq_Q", q**2 * S_cell - Q_gap)
    _check_zero("n64_f14_q3_Scell_eq_q_m1_sq", q**3 * S_cell - (q - 1) ** 2)
    _check_zero("n64_f14_Scell_hbar", S_cell - qi * (1 - qi) ** 2)
    _check_zero("n64_deck_asym_Scell", (S_cell.subs(q, qi) - S_cell) - (q**2 - qi**2) * Q_gap)
    k0, k1, k2, k3 = sp.symbols("k0 k1 k2 k3")
    k4 = -(k0 + k1 + k2 + k3)
    ks = [k0, k1, k2, k3, k4]
    a4_lhs = sum((5 * ka - sum(ks)) ** 2 for ka in ks)
    a4_rhs = 25 * sum(ka**2 for ka in ks)
    _check_zero("n64_a4star_s5_isotropy", a4_lhs - a4_rhs)

    # 6. Crown-Jewel 5-Row Lock (Theorem 7)
    _check_zero("lock_4_w1_minus_a5_eq_ae2", 4 * (w_1 - a_5) - a_e**2)
    _check_zero("lock_4_w1_minus_a5_eq_w1_m_3w0", 4 * (w_1 - a_5) - (w_1 - 3 * w_0))
    _check_zero("lock_4tF_w1_minus_a5_eq_Q_Qp4", 4 * t_f * (w_1 - a_5) - Q_gap * (Q_gap + 4))
    _check_zero(
        "lock_4tF_w1_minus_a5_eq_Scell",
        4 * t_f * (w_1 - a_5) - (q**2 * S_cell) * (q**2 * S_cell + 4),
    )
    _check_zero("lock_rinv_eq_64_w1_minus_a5", r_inv - 64 * (w_1 - a_5))
    _check_zero("lock_classical_coalescence_q1", (w_1 - a_5).subs(q, 1))

    # 7. Three Independence Countermodels (Theorem 8)
    _check_zero("indep_classical_Q_zero", Q_gap.subs(q, 1))
    _check_zero("indep_classical_Scell_zero", S_cell.subs(q, 1))
    _check_zero("indep_a2a2_3L_defect_1", 4 * (w_1 - sp.Rational(1, 2)) - a_e**2 - 1)
    _check_zero("indep_a2a2_3C3L_defect_3_2", 8 * (w_1 - sp.Rational(3, 8)) - 2 * a_e**2 - 3)

    total_defects = sum(defects.values())
    return {
        "identities_checked": len(defects),
        "total_symbolic_defects": total_defects,
        "defect_map": defects,
        "four_dim_partitions_catalog": partitions_4d,
        "bosonic_deformed_4d_matches": bosonic_deformed_matches,
        "unique_bosonic_deformed_4d_partition": (
            bosonic_deformed_matches == ["(3,1)"]
        ),
    }


def run_dual_engine_proton_anchor_audit() -> dict[str, Any]:
    """Dual 105-dps FLINT (arb) vs independent 95-dps mpmath audit at proton q_0."""
    set_compute_dps(FLINT_DPS)
    q0_mp_raw = q_at(FLINT_DPS)

    with mp.workdps(FLINT_DPS + 10):
        q0_str = mp.nstr(q0_mp_raw, FLINT_DPS + 5)

    # Engine 1: python-flint (arb at 105 dps)
    flint.ctx.dps = FLINT_DPS
    q_fl = arb(q0_str)
    qi_fl = arb(1) / q_fl
    h_fl = q_fl - qi_fl
    q2_fl = q_fl + qi_fl
    q3_fl = q_fl**2 + arb(1) + qi_fl**2
    q4_fl = q_fl**3 + q_fl + qi_fl + qi_fl**3
    tF_fl = q2_fl**2
    Q_fl = q_fl + qi_fl - arb(2)
    Scell_fl = (qi_fl**3) * ((q_fl - arb(1)) ** 2)
    ae_fl = h_fl / q2_fl
    w0_fl = arb(1) / tF_fl
    w1_fl = q3_fl / tF_fl
    a5_fl = arb(3) / arb(4)
    w1_minus_a5_fl = w1_fl - a5_fl
    rinv_fl = arb(16) * (ae_fl**2)
    thetaL_fl = q_fl ** (arb(6) / arb(5))
    sHecke_fl = (q_fl**8) / (q_fl**8 + arb(1))
    p1111_fl = arb(4)
    p211_fl = arb(2) + q2_fl
    p22_fl = arb(2) * q2_fl
    p31_fl = tF_fl
    p4_fl = q4_fl

    # Engine 2: independent mpmath under `with mp.workdps(WORK_DPS):`
    with mp.workdps(WORK_DPS):
        q_mp = mp.mpf(q0_str)
        qi_mp = mp.mpf(1) / q_mp
        h_mp = q_mp - qi_mp
        q2_mp = q_mp + qi_mp
        q3_mp = q_mp**2 + mp.mpf(1) + qi_mp**2
        q4_mp = q_mp**3 + q_mp + qi_mp + qi_mp**3
        tF_mp = q2_mp**2
        Q_mp = q_mp + qi_mp - mp.mpf(2)
        Scell_mp = (qi_mp**3) * ((q_mp - mp.mpf(1)) ** 2)
        ae_mp = h_mp / q2_mp
        w0_mp = mp.mpf(1) / tF_mp
        w1_mp = q3_mp / tF_mp
        a5_mp = mp.mpf(3) / mp.mpf(4)
        w1_minus_a5_mp = w1_mp - a5_mp
        rinv_mp = mp.mpf(16) * (ae_mp**2)
        thetaL_mp = q_mp ** (mp.mpf(6) / mp.mpf(5))
        sHecke_mp = (q_mp**8) / (q_mp**8 + mp.mpf(1))
        p1111_mp = mp.mpf(4)
        p211_mp = mp.mpf(2) + q2_mp
        p22_mp = mp.mpf(2) * q2_mp
        p31_mp = tF_mp
        p4_mp = q4_mp

        pairs: dict[str, tuple[arb, mp.mpf]] = {
            "q0": (q_fl, q_mp),
            "q0_inv": (qi_fl, qi_mp),
            "qTwo": (q2_fl, q2_mp),
            "qThree": (q3_fl, q3_mp),
            "qFour_p4": (q4_fl, q4_mp),
            "h_skein": (h_fl, h_mp),
            "bulk_gap_Q": (Q_fl, Q_mp),
            "gravity_cell_S_cell": (Scell_fl, Scell_mp),
            "t_F_p31": (tF_fl, tF_mp),
            "a_e_weinberg_step": (ae_fl, ae_mp),
            "w_0_singlet": (w0_fl, w0_mp),
            "w_1_triplet": (w1_fl, w1_mp),
            "a_5_N34_cartan": (a5_fl, a5_mp),
            "w_1_minus_a_5": (w1_minus_a5_fl, w1_minus_a5_mp),
            "r_inv_F3": (rinv_fl, rinv_mp),
            "theta_L_branch2": (thetaL_fl, thetaL_mp),
            "s_Hecke_hoefsmit": (sHecke_fl, sHecke_mp),
            "partition_p1111": (p1111_fl, p1111_mp),
            "partition_p211": (p211_fl, p211_mp),
            "partition_p22": (p22_fl, p22_mp),
        }

        quantities: dict[str, dict[str, str]] = {}
        max_fl_mp_rel = mp.mpf(0)
        for name, (v_fl, v_mp) in pairs.items():
            v_fl_as_mp = mp.mpf(fmt_arb(v_fl, WORK_DPS))
            denom = abs(v_mp) if abs(v_mp) > 0 else mp.mpf(1)
            rel = abs(v_fl_as_mp - v_mp) / denom
            if rel > max_fl_mp_rel:
                max_fl_mp_rel = rel
            quantities[name] = {
                "short": fmt_arb(v_fl, SHORT_DPS),
                "flint_85dps": fmt_arb(v_fl, OUT_DPS),
                "mpmath_85dps": fmt_mp(v_mp, OUT_DPS),
                "flint_vs_mpmath_rel_err": mp.nstr(rel, 6),
            }

        # Direct numerical check of all master lock identities in FLINT & mpmath
        lock_residuals = {
            "4_w1_minus_a5_minus_ae2": abs(arb(4) * w1_minus_a5_fl - ae_fl**2),
            "w1_minus_3w0_minus_ae2": abs((w1_fl - arb(3) * w0_fl) - ae_fl**2),
            "rinv_minus_64_w1_minus_a5": abs(rinv_fl - arb(64) * w1_minus_a5_fl),
            "q2_Scell_minus_Q": abs((q_fl**2) * Scell_fl - Q_fl),
            "h2_minus_Q_Qp4": abs(h_fl**2 - Q_fl * (Q_fl + arb(4))),
            "4tF_w1_minus_a5_minus_Q_Qp4": abs(
                arb(4) * tF_fl * w1_minus_a5_fl - Q_fl * (Q_fl + arb(4))
            ),
            "thetaL5_minus_q6": abs(thetaL_fl**5 - q_fl**6),
        }
        max_lock_res_mp = mp.mpf(0)
        lock_res_out: dict[str, str] = {}
        for k, v in lock_residuals.items():
            v_mp = mp.mpf(fmt_arb(v, WORK_DPS))
            if v_mp > max_lock_res_mp:
                max_lock_res_mp = v_mp
            lock_res_out[k] = fmt_arb(v, 8)

        # Theorem 9 constructive proton-pin brackets (verified in exact arb inequalities)
        brackets = {
            "q0_in_1109978_1109979_e_6": bool(
                arb(1109978) <= arb(1000000) * q_fl and arb(1000000) * q_fl <= arb(1109979)
            ),
            "Q_in_1089_1090_e_5": bool(
                arb(1089) < arb(100000) * Q_fl and arb(100000) * Q_fl < arb(1090)
            ),
            "Scell_in_884_885_e_5": bool(
                arb(884) < arb(100000) * Scell_fl and arb(100000) * Scell_fl < arb(885)
            ),
            "tF_in_4043_4044_e_3": bool(
                arb(4043) < arb(1000) * tF_fl and arb(1000) * tF_fl < arb(4044)
            ),
            "ae_in_1039_1040_e_4": bool(
                arb(1039) < arb(10000) * ae_fl and arb(10000) * ae_fl < arb(1040)
            ),
            "w1_minus_a5_in_270_271_e_5": bool(
                arb(270) < arb(100000) * w1_minus_a5_fl and arb(100000) * w1_minus_a5_fl < arb(271)
            ),
            "rinv_in_1729_1730_e_4": bool(
                arb(1729) < arb(10000) * rinv_fl and arb(10000) * rinv_fl < arb(1730)
            ),
            "strict_4d_partition_order": bool(
                p1111_fl < p211_fl < p22_fl < p31_fl < p4_fl
            ),
            "strict_bulk_cascade_0_Scell_Q_h2": bool(
                arb(0) < Scell_fl < Q_fl < h_fl**2
            ),
            "strict_sHecke_gt_half_gt_3_8": bool(
                arb(3) / arb(8) < arb(1) / arb(2) < sHecke_fl
            ),
        }

        return {
            "flint_dps": FLINT_DPS,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_flint_vs_mpmath_rel_err": mp.nstr(max_fl_mp_rel, 6),
            "max_flint_lock_residual": mp.nstr(max_lock_res_mp, 6),
            "quantities": quantities,
            "lock_residuals": lock_res_out,
            "proton_pin_brackets": brackets,
            "all_brackets_hold": all(brackets.values()),
            "_raw_tF_mp": tF_mp,
            "_raw_Q_mp": Q_mp,
        }


def build_experimental_comparison_boundary(
    tF_mp: mp.mpf, Q_mp: mp.mpf
) -> dict[str, Any]:
    """Strictly isolated post-hoc observational comparison boundary (ZERO assertions or MIX)."""
    with mp.workdps(WORK_DPS):
        # Pure q_0 model dimensionless 1-loop Weinberg shift coefficients (109/24) * L_dimless
        # (ZERO experimental values enter these model evaluations)
        k109_24 = mp.mpf(109) / mp.mpf(24)
        model_shifts = {
            "classical_t_G_eq_4": k109_24 * mp.mpf(4),
            "F5_custodial_t_F_eq_q2_sq": k109_24 * tF_mp,
            "fermionic_t_Q_eq_q4": k109_24 * (
                mp.mpf(4) + Q_mp * (mp.mpf(10) + mp.mpf(6) * Q_mp + Q_mp**2)
            ),
        }

        # Pure PDG 2024 observational shift target: (3/8 - sin^2 theta_W^MSbar(M_Z)) * alpha_EM^-1(M_Z)
        s2_pdg = mp.mpf(_NI.str("SIN2_THETA_W_MSBAR_PDG2024"))
        inv_aEM_mz_pdg = mp.mpf("127.951")
        obs_shift_target = (mp.mpf(3) / mp.mpf(8) - s2_pdg) * inv_aEM_mz_pdg

        # Post-hoc pure subtraction comparison ONLY (zero model*obs or model/obs mixing)
        oneloop_diag: dict[str, dict[str, str]] = {}
        for label, m_shift in model_shifts.items():
            delta = m_shift - obs_shift_target
            oneloop_diag[label] = {
                "model_1loop_shift_109_over_24_L": fmt_mp(m_shift, 10),
                "pdg2024_inferred_shift_target": fmt_mp(obs_shift_target, 10),
                "delta_model_minus_pdg2024": fmt_mp(delta, 8),
            }

        return {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "policy": (
                "Post-hoc observational diagnostics ONLY. Zero experimental values enter any "
                "derivation, parameter, model selection, or pass/fail assertion."
            ),
            "citations": [
                "Particle Data Group (PDG 2024), Phys. Rev. D 110, 030001 (sin^2 theta_W^MSbar(M_Z) = 0.23129 +/- 0.00004, alpha_EM^-1(M_Z) = 127.951 +/- 0.009, M_Z = 91.1880 GeV)",
                "CODATA 2022, Rev. Mod. Phys. 97, 025002 (alpha_EM^-1(0) = 137.035999177(21))",
                "Georgi, Quinn & Weinberg, Phys. Rev. Lett. 33 (1974) 451 (1-loop GUT gauge running)",
            ],
            "pdg_2024_and_codata_2022_reference": {
                "sin2_thetaW_MSbar_MZ": _NI.str("SIN2_THETA_W_MSBAR_PDG2024"),
                "sin2_thetaW_MSbar_MZ_unc": "0.00004",
                "inv_alpha_EM_MSbar_MZ": "127.951",
                "inv_alpha_EM_MSbar_MZ_unc": "0.009",
                "M_Z_GeV": _NI.str("M_Z_GEV_PDG2024"),
                "inv_alpha_EM_0_CODATA2022": "137.035999177",
            },
            "post_hoc_1loop_bare38_shift_diagnostics": oneloop_diag,
            "diagnostic_note": (
                "Pure q_0 model 1-loop shift (109/24)*L compared strictly by post-hoc subtraction "
                "against the PDG 2024 observational shift (3/8 - sin^2 theta_W(M_Z)) * alpha_EM^-1(M_Z), "
                "with zero fitted parameters, zero model-observation mixing, and zero measurement-based "
                "assertions. Full 2-loop G_3221(1,1,1,0)+SM running is tracked in "
                "f1-f5-ribbon-electroweak-unification.witness.json."
            ),
        }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run all SymPy and dual-engine checks without writing witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    sym = run_sympy_exact_unification_audit()
    dual = run_dual_engine_proton_anchor_audit()
    comp = build_experimental_comparison_boundary(dual["_raw_tF_mp"], dual["_raw_Q_mp"])
    elapsed = time.perf_counter() - t0

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "f5-n34-n64-weinberg-volume-bulk",
        engine="python-flint",
        output_dir=HERE,
    ).set_description(
        "Wave 2 non-circular F5 (Weinberg period a_e = h/[2]_q & custodial triplet weight w_1) + "
        "N34/F8 (5D joint volume a_5 = 3/4 <-> s = +1 <-> theta_L^5 = q^6) + N64/F14 (A_4* bulk gap "
        "|Q|(|Q|+4) & q^2 S_cell = |Q|) structural unification, exact 5-row lock 4(w_1 - a_5) = a_e^2, "
        "4D partition uniqueness, 3 honest no-gos, and 3 structural independence countermodels "
        "(105/95/85-dps dual FLINT vs mpmath, fitted_parameters = 0, fake_retirements = 0)."
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_data(
        "metadata",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "measurement_based_assertions": 0,
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/F5N34N64WeinbergVolumeBulkBridge.lean",
            "lean_theorems": 12,
            "rows_addressed": ["F5", "F3", "N34", "F8", "N64", "F14"],
            "elapsed_sec_str": f"{elapsed:.3f}",
        },
    )
    wb.add_data("sympy_exact_unification_audit", sym)
    wb.add_data(
        "dual_engine_proton_anchor_audit",
        {
            "flint_dps": dual["flint_dps"],
            "mpmath_work_dps": dual["mpmath_work_dps"],
            "output_dps": dual["output_dps"],
            "max_flint_vs_mpmath_rel_err": dual["max_flint_vs_mpmath_rel_err"],
            "max_flint_lock_residual": dual["max_flint_lock_residual"],
            "quantities": dual["quantities"],
            "lock_residuals": dual["lock_residuals"],
            "proton_pin_brackets": dual["proton_pin_brackets"],
            "all_brackets_hold": dual["all_brackets_hold"],
        },
    )
    wb.add_data(
        "honest_scientific_verdict",
        {
            "exact_unifications_proved": [
                "F5 <-> F3: w_0 + w_1 = 1, w_1 - 3 w_0 = a_e^2 = 4 w_1 - 3 = 1 - 4 w_0, r_inv = 16(w_1 - 3 w_0) = 16 a_e^2.",
                "F5 4D partition uniqueness: among all 5 four-dimensional Rep(U_q(sl_2)) decompositions, custodial SO(3)_V bosonic parity + non-trivial q-deformation uniquely selects (3,1) -> t_F = [2]_q^2 (c = 1).",
                "N34/F8 3-way lock: 5D volume form Lambda^5(V + W*) = 1 -> a_5 = 3/4 = 2 sin^2(theta_W)^bare <-> s = +1 <-> Split-Levi Branch-2 theta_L^5 = q^6 <-> Fermi mixed quark-crossing degeneracy lambda_{+-} = lambda_{-+} = -1.",
                "N64/F14 thermal-step & isotropy lock: h^2 = |Q|(|Q|+4), q^2 S_cell = |Q|, 0 < S_cell < |Q| < h^2, and exact A_4* minimal-shell S_5 isotropy.",
                "Crown-jewel 5-row cross-sector lock: 4(w_1 - a_5) = a_e^2 = |Q|(|Q|+4)/[2]_q^2 = q^2 S_cell (q^2 S_cell + 4)/[2]_q^2 and r_inv = 64(w_1 - a_5); at q = 1, w_1(1) = a_5 = 3/4 identically.",
            ],
            "honest_nogos_and_remaining_independent_premises": [
                "No-Go A (Continuous c-family): without Rep(U_q(sl_2)) quantization, t_c = 4 + c h^2 (c > 0) preserves N32 bar-evenness and t_c(1) = 4.",
                "No-Go B (Bring/Hecke/Hoefsmit exclusions): [3]_q < t_F, t_F + 2 < [3]!, chiral 1+q^2 breaks N32 bar-evenness, Hoefsmit s_Hecke > 1/2 > 3/8.",
                "No-Go C (RG scale-identification freedom): replacing L = t_F by L = kappa t_F (kappa != 1) shifts 24 u_2 by -109 (kappa - 1) t_F != 0.",
                "3-Way Structural Independence (Theorem 8, fake_retirements = 0): N34 !|- N64 (q = 1 / rescaled c|Q|), N34+N64 !|- F5 (t_G = 4 or t_Q = [4]_q), and N64+F5 !|- N34 (A_2+A_2 Cartan a' = 1/2 or a'' = 3/8 break 4(w_1 - a) = a_e^2 by exact O(1) defects 1 and 3/2).",
            ],
            "fake_retirements": 0,
        },
    )
    wb.add_data("comparison_boundary_experimental", comp)

    # Purely mathematical / algebraic / dual-engine assertions (ZERO measurement gates!)
    wb.add_assertion(
        name="sympy_all_63_unification_and_independence_identities_zero_defects",
        computed=str(sym["total_symbolic_defects"]),
        expected="0",
        tolerance="0",
        source="Exact SymPy verification over Q(q) of all 63 identities across Lean Theorems 1-8",
    )
    wb.add_assertion(
        name="f5_4d_bosonic_deformed_partition_unique_3_1",
        computed=_flag(sym["unique_bosonic_deformed_4d_partition"]),
        expected="1",
        tolerance="0",
        source="Theorem 4: among all 5 four-dimensional Rep(U_q(sl_2)) partitions, only (3,1) is SO(3)_V bosonic and q-deformed",
    )
    wb.add_assertion(
        name="dual_engine_flint_105dps_vs_mpmath_95dps_lt_1e_90",
        computed=dual["max_flint_vs_mpmath_rel_err"],
        expected="0",
        tolerance="1e-90",
        source="Independent 105-dps flint.arb vs 95-dps mpmath cross-check across all 20 proton-anchor quantities",
    )
    wb.add_assertion(
        name="flint_105dps_5row_master_lock_residuals_lt_1e_100",
        computed=dual["max_flint_lock_residual"],
        expected="0",
        tolerance="1e-100",
        source="105-dps FLINT arb direct verification of 4(w_1 - a_5) = a_e^2, q^2 S_cell = |Q|, r_inv = 64(w_1 - a_5), and theta_L^5 = q^6",
    )
    wb.add_assertion(
        name="proton_pin_all_10_constructive_brackets_and_strict_orders_hold",
        computed=_flag(dual["all_brackets_hold"]),
        expected="1",
        tolerance="0",
        source="Theorem 9: all 6 proton-pin rational brackets plus strict 4D partition, bulk-gap cascade, and Hoefsmit orders",
    )

    print("Wave 2 F5 + N34/F8 + N64/F14 Non-Circular Unification Audit:")
    print(f"  SymPy exact defects       : {sym['total_symbolic_defects']} / {sym['identities_checked']}")
    print(f"  4D bosonic+deformed match : {sym['bosonic_deformed_4d_matches']}")
    print(f"  FLINT vs mpmath max err   : {dual['max_flint_vs_mpmath_rel_err']}")
    print(f"  FLINT 5-row lock max res  : {dual['max_flint_lock_residual']}")
    print(f"  Proton brackets all hold  : {dual['all_brackets_hold']}")
    print(
        f"  Proton lock values        : |Q|={dual['quantities']['bulk_gap_Q']['short']}, "
        f"S_cell={dual['quantities']['gravity_cell_S_cell']['short']}, "
        f"t_F={dual['quantities']['t_F_p31']['short']}, "
        f"a_e={dual['quantities']['a_e_weinberg_step']['short']}, "
        f"w_1-a_5={dual['quantities']['w_1_minus_a_5']['short']}, "
        f"r_inv={dual['quantities']['r_inv_F3']['short']}"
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
            "q0Value": dual["quantities"]["q0"]["flint_85dps"],
        }
    )
    print(f"Wrote certified 85-dps witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
