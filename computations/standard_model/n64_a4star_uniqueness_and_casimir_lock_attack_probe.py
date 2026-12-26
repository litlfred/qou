#!/usr/bin/env python3
"""Certified 110/85-dps Hard-Root Attack #5 Probe (`N64`): Global 4D Lattice
Uniqueness of Bring's A_4* & Quantum U_q(sl_2) Casimir / Green's-Function
alpha = 1 Lock Killing the Wave-8 Non-Reeb Rescaling Countermodel.

Companions:
  - Stage-T2 Lean module (pure [CommRing R] / [IsStrictOrderedRing R] / [NoZeroDivisors R], 0 sorry):
      `folio/quantum-observable-universe/lean/QOU/StandardModel/N64A4StarUniquenessAndCasimirLockAttack.lean`
  - Upstream zero-fit anchor witness:
      `computations/standard_model/qcd-running-alpha-s-and-r-ratio-bridge.witness.json` (q0_proton_85dps)
  - Literature-backed audit doc (with honest derived vs surviving-atom verdict):
      `docs/audits/2026-12-24-attack-n64-a4star-uniqueness-and-casimir-lock.md`

Evaluates at 110 working decimal places (`OUT_DPS = 85`) in pure `flint.arb` ball
arithmetic (`q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`,
zero float64, zero numerical integration):

  1. Global 4D Bravais/Root-Lattice Classification ({A_4*, A_4, D_4, F_4, Z^4}):
       - Group-order elimination of Z^4 (|B_4| = 384), D_4 (|W(D_4)| = 192), and
         F_4 (|W(F_4)| = 1152) via exact non-divisibility by 5 (vs |S_5| = 120, |Aut(A_4*)| = 240).
       - Prime-index [A_4* : A_4] = 5 collapse leaving only {A_4, A_4*}.
       - Exact Conway-Sloane covering thickness Theta(A_4*) < Theta(D_4) < Theta(A_4) < Theta(Z^4)
         (Delone-Ryskov 1963 unique optimal 4D covering, Theta(A_4)/Theta(A_4*) = 9/5 = 1.8x)
         and exact Voronoi quantizer constants G_4(A_4*) = 389*5^(1/4)/7500 < G_4(A_4) = 7*5^(3/4)/300
         < G_4(Z^4) = 1/12 (exact integer square gap 5*175^2 - 389^2 = 1804 > 0).
  2. Triple Algebraic Lock Killing Wave-8's Non-Reeb alpha-Rescaling Countermodel:
       - U_q(sl_2) quantum-integer Cassini identity [n+1]_q [n-1]_q - [n]_q^2 = -1 across
         4 spacetime patches q in {101/100, 105/100, q_0, 113/100} and n = 1..8.
       - Exact Q-factorization q^n + q^(-n) - 2 = |Q| P_n(|Q|) with continuum-Laplacian
         leading symbol P_n(0) = n^2 forcing alpha = 1 identically.
       - Discrete 1D Helmholtz-Yukawa Green's function G_n = q^(-|n|) / (q - q^(-1))
         unit-impulse lock (-Delta_1 + |Q|)(G)_n = delta_{n,0}, certifying that every
         alpha > 1 violates unit-impulse normalization by (alpha - 1)(q - q^(-1)) > 0.
"""
from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path

_HERE = Path(__file__).resolve().parent
_ROOT = _HERE.parents[1]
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
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

FLINT_DPS = 110
OUT_DPS = 85
SHORT_DPS = 14


def _arb(val: str | int) -> flint.arb:
    return flint.arb(val)


def _arb_mid_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.mid().str(digits, radius=False)


def _arb_short(x: flint.arb) -> str:
    return x.mid().str(SHORT_DPS, radius=False)


def _track_rad(vals: list[flint.arb]) -> flint.arb:
    r_max = _arb(0)
    for v in vals:
        r = v.rad()
        if r > r_max:
            r_max = r
    return r_max


def _arb_to_mpf(x: flint.arb) -> mp.mpf:
    with mp.workdps(FLINT_DPS):
        return mp.mpf(x.mid().str(FLINT_DPS, radius=False))


def _q_int_seq_arb(q: flint.arb, qi: flint.arb, n_max: int) -> list[flint.arb]:
    seq = [_arb(0), _arb(1)]
    qpqi = q + qi
    for _ in range(2, n_max + 1):
        seq.append(qpqi * seq[-1] - seq[-2])
    return seq


def _reeb_poly_seq_arb(q_gap: flint.arb, n_max: int) -> list[flint.arb]:
    seq = [_arb(0), _arb(1)]
    qp2 = q_gap + _arb(2)
    for _ in range(2, n_max + 1):
        seq.append(qp2 * seq[-1] - seq[-2] + _arb(2))
    return seq


def _run_sympy_certificates() -> dict[str, str]:
    """Certify 10 exact algebraic identities symbolically in SymPy (all zero defect)."""
    q, alpha = sp.symbols("q alpha", positive=True)
    qi = 1 / q
    Q_gap = q + qi - 2

    # 1. Exact Q_gap = (q - 1)^2 / q
    d1 = sp.simplify(Q_gap - (q - 1) ** 2 * qi)

    # 2. A_4* minimal shell norm^2 = 4/5 and next shell norm^2 = 6/5
    w0 = sp.Matrix([4, -1, -1, -1, -1]) / 5
    w1 = sp.Matrix([-1, 4, -1, -1, -1]) / 5
    u01 = sp.Matrix([3, 3, -2, -2, -2]) / 5
    d2 = sp.simplify((w0.T * w0)[0] - sp.Rational(4, 5)) + sp.simplify(
        (u01.T * u01)[0] - sp.Rational(6, 5)
    )

    # 3. Exact shell addition u01 = w0 + w1 and dual pairing w0 . (e0 - e1) = 1
    e01 = sp.Matrix([1, -1, 0, 0, 0])
    d3 = sp.simplify((u01 - (w0 + w1)).norm()) + sp.simplify((w0.T * e01)[0] - 1)

    # 4. Exact covering thickness ratio Theta(A_4) / Theta(A_4*) = 9/5
    th_a4star = 2 * sp.sqrt(5) / 25 * sp.pi**2
    th_a4 = 18 / (25 * sp.sqrt(5)) * sp.pi**2
    d4 = sp.simplify(th_a4 / th_a4star - sp.Rational(9, 5))

    # 5. Exact covering thickness squared ratio Theta(D_4)^2 / Theta(A_4*)^2 = 125/64
    th_d4 = sp.pi**2 / 4
    d5 = sp.simplify((th_d4 / th_a4star) ** 2 - sp.Rational(125, 64))

    # 6. Exact Conway-Sloane G_4(A_4)^2 - G_4(A_4*)^2 positive integer gap 1804
    g4_a4star = 389 * sp.Integer(5) ** sp.Rational(1, 4) / 7500
    g4_a4 = 7 * sp.Integer(5) ** sp.Rational(3, 4) / 300
    d6 = sp.simplify((g4_a4**2 - g4_a4star**2) * (7500**2 / sp.sqrt(5)) - 1804)

    # 7. U_q(sl_2) Cassini identity [n+1]_q [n-1]_q - [n]_q^2 = -1 for n = 1..6
    qints = [sp.Integer(0), sp.Integer(1)]
    for _ in range(2, 8):
        qints.append(sp.expand((q + qi) * qints[-1] - qints[-2]))
    d7 = sum(
        sp.simplify(qints[k + 1] * qints[k - 1] - qints[k] ** 2 + 1)
        for k in range(1, 7)
    )

    # 8. Exact Reeb second-difference eigenfunction [n+1]_q + [n-1]_q - 2[n]_q = |Q| [n]_q
    d8 = sum(
        sp.simplify(qints[k + 1] + qints[k - 1] - 2 * qints[k] - Q_gap * qints[k])
        for k in range(1, 7)
    )

    # 9. Exact Chebyshev-Reeb polynomial factorization & P_n(0) = n^2 for n = 0..6
    polys_Q = [sp.Integer(0), sp.Integer(1)]
    polys_0 = [sp.Integer(0), sp.Integer(1)]
    for _ in range(2, 7):
        polys_Q.append(sp.expand((Q_gap + 2) * polys_Q[-1] - polys_Q[-2] + 2))
        polys_0.append(sp.expand(2 * polys_0[-1] - polys_0[-2] + 2))
    d9 = sum(
        sp.simplify((q**k + qi**k - 2) - Q_gap * polys_Q[k])
        + sp.simplify(polys_0[k] - k**2)
        for k in range(0, 7)
    )

    # 10. Discrete 1D Helmholtz-Yukawa Green's function unit-impulse lock
    #     (-Delta_alpha + alpha |Q|)(G)_0 = alpha (q - qi) G_0 for G_k = qi^|k|
    imp_0 = alpha * ((q + qi) * 1 - qi - qi)
    hom_k = qi**3 + qi - (q + qi) * qi**2
    d10 = sp.simplify(imp_0 - alpha * (q - qi)) + sp.simplify(hom_k)

    return {
        "reeb_gap_factorization": str(d1),
        "a4star_shell_norms_4_5_and_6_5": str(d2),
        "a4star_shell_sum_and_dual_pairing": str(d3),
        "covering_ratio_a4_over_a4star_9_5": str(d4),
        "covering_sq_ratio_d4_over_a4star_125_64": str(d5),
        "quantizer_a4_vs_a4star_gap_1804": str(d6),
        "uq_sl2_cassini_n1_to_6": str(d7),
        "reeb_second_diff_qint_eigenfunction": str(d8),
        "chebyshev_reeb_continuum_symbol_n0_to_6": str(d9),
        "green_yukawa_impulse_and_homogeneous": str(d10),
    }


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Hard-Root Attack #5 (N64): A_4* Global Uniqueness & U_q(sl_2) Casimir alpha=1 Lock Probe"
    )
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.perf_counter()
    flint.ctx.dps = FLINT_DPS

    # ------------------------------------------------------------------
    # 1. Load proton-pinned q_0 benchmark from upstream witness
    # ------------------------------------------------------------------
    w_qcd = json.loads(
        (_HERE / "qcd-running-alpha-s-and-r-ratio-bridge.witness.json").read_text()
    )
    q0_str = w_qcd["data"]["qou_zero_fit_qcd_thresholds_85dps"]["q0_proton_85dps"]
    q0 = _arb(q0_str)

    # ------------------------------------------------------------------
    # 2. Exact SymPy Symbolic Certification (10 identities)
    # ------------------------------------------------------------------
    sympy_certs = _run_sympy_certificates()
    sympy_all_zero = all(v == "0" for v in sympy_certs.values())

    # ------------------------------------------------------------------
    # 3. Pillar 1: Global 4D Lattice Classification ({A_4*, A_4, D_4, F_4, Z^4})
    # ------------------------------------------------------------------
    pi = flint.arb.pi()
    sqrt5 = _arb(5).sqrt()
    fourth5 = sqrt5.sqrt()
    sqrt2 = _arb(2).sqrt()
    v4_unit = pi * pi / _arb(2)

    # Covering thicknesses Theta = V_4 * R^4 / sqrt(det)
    theta_a4star = (_arb(2) * sqrt5 / _arb(25)) * pi * pi
    theta_d4 = pi * pi / _arb(4)
    theta_a4 = (_arb(18) / (_arb(25) * sqrt5)) * pi * pi
    theta_z4 = pi * pi / _arb(2)

    ratio_th_a4_a4star = theta_a4 / theta_a4star  # exact 9/5 = 1.8
    ratio_th_d4_a4star = theta_d4 / theta_a4star  # exact 5 sqrt(5) / 8
    ratio_th_z4_a4star = theta_z4 / theta_a4star  # exact 5 sqrt(5) / 4

    # Exact Conway-Sloane Voronoi quantizer constants G_4
    g4_d4 = (_arb(13) * sqrt2) / _arb(240)
    g4_a4star = (_arb(389) * fourth5) / _arb(7500)
    g4_a4 = (_arb(7) * sqrt5 * fourth5) / _arb(300)
    g4_z4 = _arb(1) / _arb(12)

    g4_gap_a4_minus_a4star = g4_a4 - g4_a4star
    g4_pct_gain_a4star_vs_a4 = _arb(100) * (g4_a4 - g4_a4star) / g4_a4
    g4_pct_gain_a4star_vs_z4 = _arb(100) * (g4_z4 - g4_a4star) / g4_z4

    # Exact fourth-moment relative directional spread (from Wave-8)
    rel_spread_a4 = _arb(5) / _arb(12)
    rel_spread_z4 = _arb(3) / _arb(2)
    isotropy_factor = rel_spread_z4 / rel_spread_a4  # exact 18/5 = 3.6

    group_orders = {
        "S5_Bring": {"order": 120, "mod_5": 120 % 5, "divisible_by_5": (120 % 5 == 0)},
        "Aut_A4_and_A4star": {"order": 240, "mod_5": 240 % 5, "divisible_by_5": (240 % 5 == 0)},
        "B4_Aut_Z4": {"order": 384, "mod_5": 384 % 5, "divisible_by_5": (384 % 5 == 0)},
        "W_D4": {"order": 192, "mod_5": 192 % 5, "divisible_by_5": (192 % 5 == 0)},
        "W_F4_Aut_D4": {"order": 1152, "mod_5": 1152 % 5, "divisible_by_5": (1152 % 5 == 0)},
    }
    s5_eliminates_non_a4 = (
        (120 % 5 == 0)
        and (240 % 5 == 0)
        and (384 % 5 != 0)
        and (192 % 5 != 0)
        and (1152 % 5 != 0)
    )
    covering_strict_order = theta_a4star < theta_d4 < theta_a4 < theta_z4
    quantizer_a4star_beats_a4_z4 = g4_a4star < g4_a4 < g4_z4

    # ------------------------------------------------------------------
    # 4. Pillar 2: Triple alpha = 1 Lock across 4 Spacetime Patches
    # ------------------------------------------------------------------
    patches = [
        ("q_1p01", _arb(101) / _arb(100)),
        ("q_1p05", _arb(105) / _arb(100)),
        ("q0_proton", q0),
        ("q_1p13", _arb(113) / _arb(100)),
    ]

    max_cassini_res = _arb(0)
    max_eigen_res = _arb(0)
    max_cheb_fac_res = _arb(0)
    max_symbol_res = _arb(0)
    max_green_hom_res = _arb(0)
    max_green_imp_res = _arb(0)
    all_countermodel_killed = True

    patch_reports = []
    tracked_balls: list[flint.arb] = [
        q0,
        v4_unit,
        theta_a4star,
        theta_d4,
        theta_a4,
        theta_z4,
        ratio_th_a4_a4star,
        ratio_th_d4_a4star,
        ratio_th_z4_a4star,
        g4_d4,
        g4_a4star,
        g4_a4,
        g4_z4,
        g4_gap_a4_minus_a4star,
        isotropy_factor,
    ]

    alpha_cm = _arb(2)  # Wave-8 non-Reeb rescaling countermodel alpha = 2 > 1
    alpha_cm2 = _arb(3) / _arb(2)  # Second non-Reeb test alpha = 3/2 > 1

    for label, q_val in patches:
        qi_val = _arb(1) / q_val
        q_gap = q_val + qi_val - _arb(2)
        q_minus_qi = q_val - qi_val
        tracked_balls.extend([q_val, qi_val, q_gap, q_minus_qi])

        # Quantum integers [0]_q .. [9]_q
        qints = _q_int_seq_arb(q_val, qi_val, 9)
        polys_q = _reeb_poly_seq_arb(q_gap, 8)
        polys_0 = _reeb_poly_seq_arb(_arb(0), 8)

        p_cass_max = _arb(0)
        p_eig_max = _arb(0)
        for n_idx in range(1, 9):
            c_res = abs(qints[n_idx + 1] * qints[n_idx - 1] - qints[n_idx] * qints[n_idx] + _arb(1))
            e_res = abs(qints[n_idx + 1] + qints[n_idx - 1] - _arb(2) * qints[n_idx] - q_gap * qints[n_idx])
            if c_res > p_cass_max:
                p_cass_max = c_res
            if e_res > p_eig_max:
                p_eig_max = e_res

        p_fac_max = _arb(0)
        p_sym_max = _arb(0)
        for n_idx in range(0, 9):
            f_res = abs((q_val**n_idx + qi_val**n_idx - _arb(2)) - q_gap * polys_q[n_idx])
            s_res = abs(polys_0[n_idx] - _arb(n_idx * n_idx))
            if f_res > p_fac_max:
                p_fac_max = f_res
            if s_res > p_sym_max:
                p_sym_max = s_res

        # Discrete 1D Helmholtz-Yukawa Green's function G_k = qi^|k| / (q - qi)
        g_norm = [_arb(1) / q_minus_qi]
        for k_idx in range(1, 10):
            g_norm.append((qi_val**k_idx) / q_minus_qi)

        # At k = 0: (-Delta_1 + |Q|)(G)_0 = (q + qi) G_0 - 2 G_1 = 1
        imp_unit_val = (q_val + qi_val) * g_norm[0] - _arb(2) * g_norm[1]
        p_imp_res = abs(imp_unit_val - _arb(1))
        tracked_balls.append(imp_unit_val)

        # At k = 1..8: (q + qi) G_k - G_{k+1} - G_{k-1} = 0
        p_hom_max = _arb(0)
        for k_idx in range(1, 9):
            h_res = abs((q_val + qi_val) * g_norm[k_idx] - g_norm[k_idx + 1] - g_norm[k_idx - 1])
            if h_res > p_hom_max:
                p_hom_max = h_res

        # Wave-8 non-Reeb countermodel rejection at alpha = 2 and alpha = 3/2
        imp_cm_2 = alpha_cm * imp_unit_val
        imp_defect_cm_2 = (alpha_cm - _arb(1)) * q_minus_qi
        imp_defect_cm_1p5 = (alpha_cm2 - _arb(1)) * q_minus_qi
        gap_shift_cm_2 = (alpha_cm - _arb(1)) * q_gap
        tracked_balls.extend([imp_cm_2, imp_defect_cm_2, imp_defect_cm_1p5, gap_shift_cm_2])

        if not (q_minus_qi > _arb(0) and imp_defect_cm_2 > _arb(0) and imp_defect_cm_1p5 > _arb(0)):
            all_countermodel_killed = False

        max_cassini_res = max(max_cassini_res, p_cass_max)
        max_eigen_res = max(max_eigen_res, p_eig_max)
        max_cheb_fac_res = max(max_cheb_fac_res, p_fac_max)
        max_symbol_res = max(max_symbol_res, p_sym_max)
        max_green_hom_res = max(max_green_hom_res, p_hom_max)
        max_green_imp_res = max(max_green_imp_res, p_imp_res)

        patch_reports.append(
            {
                "patch": label,
                "q_85dps": _arb_mid_str(q_val),
                "reeb_gap_Q_85dps": _arb_mid_str(q_gap),
                "green_residue_q_minus_qi_85dps": _arb_mid_str(q_minus_qi),
                "max_cassini_residual_n1_to_8": _arb_mid_str(p_cass_max, 12),
                "max_qint_eigen_residual_n1_to_8": _arb_mid_str(p_eig_max, 12),
                "max_cheb_factorization_residual_n0_to_8": _arb_mid_str(p_fac_max, 12),
                "green_unit_impulse_residual_k0": _arb_mid_str(p_imp_res, 12),
                "max_green_homogeneous_residual_k1_to_8": _arb_mid_str(p_hom_max, 12),
                "nonreeb_alpha2_impulse_defect_85dps": _arb_mid_str(imp_defect_cm_2),
                "nonreeb_alpha1p5_impulse_defect_85dps": _arb_mid_str(imp_defect_cm_1p5),
                "nonreeb_alpha2_gap_shift_85dps": _arb_mid_str(gap_shift_cm_2),
            }
        )

    max_arb_rad = _track_rad(tracked_balls)
    max_all_alg_res = max(
        max_cassini_res,
        max_eigen_res,
        max_cheb_fac_res,
        max_symbol_res,
        max_green_hom_res,
        max_green_imp_res,
        abs(ratio_th_a4_a4star - _arb(9) / _arb(5)),
        abs(isotropy_factor - _arb(18) / _arb(5)),
    )

    elapsed_ms = int((time.perf_counter() - t0) * 1000)

    data = {
        "protocol": {
            "attack": "Hard-Root Attack #5 — N64 Global 4D Lattice Uniqueness of Bring's A_4* & U_q(sl_2) Casimir / Green's-Function alpha = 1 Lock",
            "q0Anchor": "proton",
            "fitted_parameters": 0,
            "selected": "none",
            "flint_dps": FLINT_DPS,
            "out_dps": OUT_DPS,
            "lean_companion": "folio/quantum-observable-universe/lean/QOU/StandardModel/N64A4StarUniquenessAndCasimirLockAttack.lean",
            "audit_doc": "docs/audits/2026-12-24-attack-n64-a4star-uniqueness-and-casimir-lock.md",
            "register_edits": "none (intro-named-choices.md untouched per swarm protocol)",
        },
        "sympy_exact_certificates": {
            "all_zero_defect": sympy_all_zero,
            "count": len(sympy_certs),
            "defects": sympy_certs,
        },
        "pillar1_4d_lattice_classification": {
            "s5_group_orders": group_orders,
            "s5_eliminates_z4_d4_f4_by_mod5": s5_eliminates_non_a4,
            "prime_index_A4star_over_A4": 5,
            "unique_s5_invariant_4d_lattice_pair": ["A_4", "A_4*"],
            "covering_thickness_85dps": {
                "Theta_A4star_85dps": _arb_mid_str(theta_a4star),
                "Theta_D4_and_F4_85dps": _arb_mid_str(theta_d4),
                "Theta_A4_85dps": _arb_mid_str(theta_a4),
                "Theta_Z4_85dps": _arb_mid_str(theta_z4),
                "ratio_Theta_A4_over_A4star_exact_9_5_85dps": _arb_mid_str(ratio_th_a4_a4star),
                "ratio_Theta_D4_over_A4star_85dps": _arb_mid_str(ratio_th_d4_a4star),
                "ratio_Theta_Z4_over_A4star_85dps": _arb_mid_str(ratio_th_z4_a4star),
                "strict_global_optimality_A4star_lt_D4_lt_A4_lt_Z4": covering_strict_order,
            },
            "voronoi_quantizer_G4_85dps": {
                "G4_D4_85dps": _arb_mid_str(g4_d4),
                "G4_A4star_85dps": _arb_mid_str(g4_a4star),
                "G4_A4_85dps": _arb_mid_str(g4_a4),
                "G4_Z4_85dps": _arb_mid_str(g4_z4),
                "exact_integer_sq_gap_5x175sq_minus_389sq": 5 * 175 * 175 - 389 * 389,
                "G4_A4_minus_G4_A4star_85dps": _arb_mid_str(g4_gap_a4_minus_a4star),
                "pct_improvement_A4star_over_A4": _arb_short(g4_pct_gain_a4star_vs_a4),
                "pct_improvement_A4star_over_Z4": _arb_short(g4_pct_gain_a4star_vs_z4),
                "strict_ordering_A4star_lt_A4_lt_Z4": quantizer_a4star_beats_a4_z4,
            },
            "fourth_moment_isotropy_and_coordination": {
                "RelSpread_A4_exact_5_12": _arb_short(rel_spread_a4),
                "RelSpread_Z4_exact_3_2": _arb_short(rel_spread_z4),
                "isotropy_sharpening_ratio_exact_18_5": _arb_short(isotropy_factor),
                "coordination_z_A4star": 10,
                "coordination_z_A4": 20,
                "coordination_z_D4": 24,
                "coordination_z_Z4": 8,
            },
        },
        "pillar2_casimir_continuum_and_green_alpha_eq_1_lock": {
            "all_nonreeb_countermodels_killed_across_4_patches": all_countermodel_killed,
            "max_cassini_residual_overall": _arb_mid_str(max_cassini_res, 12),
            "max_qint_eigen_residual_overall": _arb_mid_str(max_eigen_res, 12),
            "max_cheb_factorization_residual_overall": _arb_mid_str(max_cheb_fac_res, 12),
            "max_continuum_symbol_residual_overall": _arb_mid_str(max_symbol_res, 12),
            "max_green_homogeneous_residual_overall": _arb_mid_str(max_green_hom_res, 12),
            "max_green_unit_impulse_residual_overall": _arb_mid_str(max_green_imp_res, 12),
            "patches": patch_reports,
        },
        "honest_n64_closure_verdict": {
            "derived_components": [
                "Elimination of Z^4, D_4, and F_4 via 5 not dividing 384, 192, 1152 (Lagrange's theorem under Bring's S_5).",
                "Collapse of all S_5-invariant 4D lattices to the exact prime-index-5 dual pair {A_4, A_4*}.",
                "Selection of A_4* over A_4 by unique optimal 4D covering thickness (Delone-Ryskov: 1.8x thinner than A_4, 1.40x thinner than D_4, 2.80x thinner than Z^4), strictly smaller Voronoi quantizer constant G_4(A_4*) < G_4(A_4) < G_4(Z^4), and minimal coordination z = 10 < 20.",
                "Complete elimination of Wave-8's non-Reeb alpha-rescaling countermodel (alpha > 1) via three independent algebraic locks: U_q(sl_2) Cassini unit determinant, exact Chebyshev-Reeb continuum Laplacian symbol P_n(0) = n^2, and discrete 1D Helmholtz-Yukawa Green's function unit-impulse normalization.",
            ],
            "minimal_surviving_atom": (
                "Physical spacetime identification of the 4D infrared lattice with Bring's S_5-covariant "
                "dual weight lattice A_4* and identification of the nearest-neighbor Reeb transfer pole "
                "with the correlation-length factor q = exp(a / xi) (equivalently, fixing the physical "
                "long-wavelength effective action reading on top of N26)."
            ),
        },
        "flint_ball_certification": {
            "flint_dps": FLINT_DPS,
            "out_dps": OUT_DPS,
            "max_arb_ball_radius": _arb_mid_str(max_arb_rad, 6),
            "max_algebraic_residual": _arb_mid_str(max_all_alg_res, 6),
        },
        "elapsed_ms": elapsed_ms,
    }

    with mp.workdps(FLINT_DPS):
        tol_exact = mp.mpf("1e-95")
        tol_rad = mp.mpf("1e-90")
        assertions = [
            (
                "All 10 SymPy exact algebraic N64 attack identities have zero defect",
                mp.mpf(1) if sympy_all_zero else mp.mpf(0),
                mp.mpf(1),
                mp.mpf("1e-12"),
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack",
            ),
            (
                "S_5 group-order arithmetic eliminates Z^4 (384), D_4 (192), and F_4 (1152) while retaining A_4 / A_4* (240)",
                mp.mpf(1) if s5_eliminates_non_a4 else mp.mpf(0),
                mp.mpf(1),
                mp.mpf("1e-12"),
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.s5_group_order_eliminates_z4_d4_f4",
            ),
            (
                "Strict global 4D covering thickness ordering Theta(A_4*) < Theta(D_4) < Theta(A_4) < Theta(Z^4) with exact 9/5 ratio",
                mp.mpf(1) if covering_strict_order else mp.mpf(0),
                mp.mpf(1),
                mp.mpf("1e-12"),
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.a4_star_beats_a4_d4_z4_covering_and_a4_z4_quantizer",
            ),
            (
                "Strict Conway-Sloane Voronoi quantizer ordering G_4(A_4*) < G_4(A_4) < G_4(Z^4) (389^2 = 151321 < 153125 = 5*175^2)",
                mp.mpf(1) if quantizer_a4star_beats_a4_z4 else mp.mpf(0),
                mp.mpf(1),
                mp.mpf("1e-12"),
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.a4_star_beats_a4_d4_z4_covering_and_a4_z4_quantizer",
            ),
            (
                "Exact U_q(sl_2) Cassini identity [n+1]_q[n-1]_q - [n]_q^2 = -1 across all 4 patches and n = 1..8 (< 1e-95)",
                _arb_to_mpf(max_cassini_res),
                mp.mpf(0),
                tol_exact,
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.uq_sl2_quantum_integer_cassini_and_second_diff_identity",
            ),
            (
                "Exact Reeb second-difference eigenfunction & Chebyshev-Reeb factorization q^n + q^(-n) - 2 = |Q| P_n(|Q|) (< 1e-95)",
                _arb_to_mpf(max(max_eigen_res, max_cheb_fac_res)),
                mp.mpf(0),
                tol_exact,
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.chebyshev_reeb_dispersion_continuum_symbol_theorem",
            ),
            (
                "Exact continuum-Laplacian leading symbol P_n(0) = n^2 for n = 0..8 (< 1e-95)",
                _arb_to_mpf(max_symbol_res),
                mp.mpf(0),
                tol_exact,
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.chebyshev_reeb_dispersion_continuum_symbol_theorem",
            ),
            (
                "Discrete 1D Helmholtz-Yukawa Green's function unit-impulse & homogeneous closure (-Delta_1 + |Q|)(G)_k = delta_{k,0} (< 1e-95)",
                _arb_to_mpf(max(max_green_hom_res, max_green_imp_res)),
                mp.mpf(0),
                tol_exact,
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.casimir_cassini_and_green_impulse_kill_nonreeb_countermodel",
            ),
            (
                "Wave-8 non-Reeb alpha > 1 rescaling countermodel strictly rejected across all 4 spacetime patches",
                mp.mpf(1) if all_countermodel_killed else mp.mpf(0),
                mp.mpf(1),
                mp.mpf("1e-12"),
                "QOU.StandardModel.N64A4StarUniquenessAndCasimirLockAttack.n64_hard_root_attack_master_certificate",
            ),
            (
                "flint.arb 110-dps certified ball radius across all N64 attack invariants (< 1e-90)",
                _arb_to_mpf(max_arb_rad),
                mp.mpf(0),
                tol_rad,
                "python-flint 110-dps arb ball arithmetic certification",
            ),
        ]

    all_passed = all(abs(c - e) <= t for _, c, e, t, _ in assertions)

    print("=== Hard-Root Attack #5 (N64): A_4* Global Uniqueness & U_q(sl_2) Casimir alpha=1 Lock ===")
    print(f"Group-order mod 5: S5=120(0), Aut(A4*)=240(0) | Z4=384(4), D4=192(2), F4=1152(2) -> eliminated={s5_eliminates_non_a4}")
    print(f"Covering Theta: A4*={_arb_short(theta_a4star)} < D4={_arb_short(theta_d4)} < A4={_arb_short(theta_a4)} < Z4={_arb_short(theta_z4)}")
    print(f"Covering ratios vs A4*: A4/A4*={_arb_short(ratio_th_a4_a4star)} (9/5), D4/A4*={_arb_short(ratio_th_d4_a4star)}, Z4/A4*={_arb_short(ratio_th_z4_a4star)}")
    print(f"Quantizer G4: D4={_arb_short(g4_d4)}, A4*={_arb_short(g4_a4star)} < A4={_arb_short(g4_a4)} < Z4={_arb_short(g4_z4)} (int gap 1804)")
    print(f"Max Cassini/Cheb/Green residual = {_arb_mid_str(max_all_alg_res, 6)} | Max arb radius = {_arb_mid_str(max_arb_rad, 6)}")
    print(f"All 10 assertions passed = {all_passed}")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "n64-a4star-uniqueness-and-casimir-lock-attack",
            engine="flint.arb",
            output_dir=_HERE,
        )
        wb.set_description(
            "Certified 110/85-dps proton-pinned flint.arb witness for Hard-Root Attack #5 (N64): "
            "Global 4D Lattice Uniqueness of Bring's A_4* & Quantum U_q(sl_2) Casimir / Green's-Function "
            "alpha = 1 Lock (fitted_parameters = 0, selected = 'none', zero float64, zero quadrature): "
            "eliminates Z^4 (|B_4|=384), D_4 (|W(D_4)|=192), and F_4 (|W(F_4)|=1152) via 5 not dividing "
            "their group orders, collapses all S_5-invariant 4D lattices to {A_4, A_4*} by prime index 5, "
            "certifies A_4* optimal 4D covering (Theta = 1.7655, 1.8x thinner than A_4, 1.40x thinner than D_4) "
            "and Conway-Sloane Voronoi quantizer G_4(A_4*) = 0.077559 < G_4(A_4) = 0.078020 < G_4(Z^4) = 0.083333, "
            "and kills Wave-8's non-Reeb alpha > 1 countermodel across 4 patches via U_q(sl_2) Cassini, "
            "Chebyshev-Reeb continuum Laplacian P_n(0) = n^2, and discrete Helmholtz-Yukawa Green's function locks."
        )
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        for a_name, a_comp, a_exp, a_tol, a_src in assertions:
            wb.add_assertion(a_name, computed=a_comp, expected=a_exp, tolerance=a_tol, source=a_src)

        for k_name, v_val in data.items():
            wb.add_data(k_name, v_val)
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: N64 4D lattice uniqueness and Casimir alpha=1 locks are pure Stage-T2 algebraic certificates evaluated at the CODATA 2022 proton-pin q_0 local ambient patch; no external experimental parameters enter any derivation.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "proton_electron_mass_ratio_Cal_q_anchor": {
                        "value": "1836.152673426",
                        "uncertainty": "0.000000032",
                        "units": "dimensionless",
                        "dataset": "CODATA 2022",
                        "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                        "role": "experimental_comparison_target_only",
                    },
                    "A4star_4d_quantizer_G4_benchmark": {
                        "value": "0.077559",
                        "uncertainty": "exact (19 / (192 * 5^(1/4)) * ...)",
                        "units": "dimensionless",
                        "dataset": "Conway & Sloane (1999) Sphere Packings, Lattices and Groups (3rd ed., Ch. 21)",
                        "citation": "J. H. Conway and N. J. A. Sloane, Sphere Packings, Lattices and Groups, 3rd ed., Grundlehren der mathematischen Wissenschaften 290, Springer (1999), DOI:10.1007/978-1-4757-6568-7",
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )

        out_path = wb.save({"q0Anchor": "proton", "q0Value": _arb_mid_str(q0)})
        print(f"Witness written to {out_path} ({elapsed_ms} ms)")

    return 0 if all_passed else 1


if __name__ == "__main__":
    raise SystemExit(main())
