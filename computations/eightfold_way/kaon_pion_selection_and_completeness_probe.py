#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit evaluation of all 15 non-trivial two-row Temperley-Lieb fusion pairs (1 <= a < b <= 6), 6 parameter-free Dashen and short-distance electromagnetic arms (including transcendental log(1 + hbar_q) and sqrt(1 + 2 hbar_q) resummations), and 85-dps W(A_3) Chevalley / Wigner centralizer / S_d-Haar 3-port completeness cross-checks.
"""85-dps proton-pinned zero-fit probe for Wave-8 Premise Discharge, Strange (3, 4) Kaon
Selection & Operator/Multipole Completeness Package (`w8a3`).

Preregistered prior to execution in:
  computations/eightfold_way/PREREGISTRATION_kaon_pion_selection_and_completeness.md

Companion Stage-T2 Lean 4 modules ([CommRing R] / [CommRing R] [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 R/C, 0 Float, 0 division):
  1. folio/quantum-observable-universe/lean/QOU/Core/OperatorAndMultipoleCompleteness.lean
  2. folio/quantum-observable-universe/lean/QOU/Nuclear/S3HaarUniformThreePortPlacement.lean
  3. folio/quantum-observable-universe/lean/QOU/EightfoldWay/StrangeFusionPairSelectionAndDashenShift.lean

Strict precision & anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95, serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(WORK_DPS) (q0Anchor = "proton").
  - fitted_parameters = 0, selected = "none".
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py clean).
  - Zero numeric quadratures, root-finders, or bare json.dump calls (nonexact-compute-audit.py clean).
"""
from __future__ import annotations

import argparse
import itertools
import sys
import time
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from codata_constants import (  # noqa: E402
    M_E_MEV,
    M_K_0_MEV_VALIDATION,
    M_K_PM_MEV_VALIDATION,
    M_PI_0_MEV_VALIDATION,
    M_PI_PM_MEV_VALIDATION,
)
from meson_em_sinh_closed_form import alpha_em_inv_derived  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85


def _qint(n: int, q: mp.mpf) -> mp.mpf:
    qi = mp.mpf(1) / q
    return (q**n - qi**n) / (q - qi)


def _ppb(pred: mp.mpf, ref: mp.mpf) -> mp.mpf:
    return (pred / ref - mp.mpf(1)) * (mp.mpf(10) ** 9)


def _ppm(pred: mp.mpf, ref: mp.mpf) -> mp.mpf:
    return (pred / ref - mp.mpf(1)) * (mp.mpf(10) ** 6)


def _verify_chevalley_a3_completeness() -> dict[str, Any]:
    """Verify W(A_3) Chevalley invariant completeness in degrees {2, 3, 4} symbolically & at 85 dps."""
    x1, x2, x3 = sp.symbols("x1 x2 x3")
    x4 = -(x1 + x2 + x3)  # trace-zero hyperplane e_1 = 0
    coords = (x1, x2, x3, x4)

    e1 = sp.expand(sum(coords))
    e2 = sp.expand(
        x1 * x2 + x1 * x3 + x1 * x4 + x2 * x3 + x2 * x4 + x3 * x4
    )
    e3 = sp.expand(
        x1 * x2 * x3 + x1 * x2 * x4 + x1 * x3 * x4 + x2 * x3 * x4
    )
    e4 = sp.expand(x1 * x2 * x3 * x4)

    def p_sym(k: int) -> sp.Expr:
        return sp.expand(sum(c**k for c in coords))

    identities_zero = {
        "e1": e1,
        "p1": p_sym(1),
        "p2_plus_2e2": sp.expand(p_sym(2) + 2 * e2),
        "p3_minus_3e3": sp.expand(p_sym(3) - 3 * e3),
        "p4_minus_2e2sq_plus_4e4": sp.expand(p_sym(4) - (2 * e2**2 - 4 * e4)),
        "p5_plus_5e2e3": sp.expand(p_sym(5) + 5 * e2 * e3),
        "p6_closed": sp.expand(
            p_sym(6) - (-2 * e2**3 + 3 * e3**2 + 6 * e2 * e4)
        ),
    }
    for k in range(0, 7):
        identities_zero[f"recurrence_p_{k + 4}"] = sp.expand(
            p_sym(k + 4)
            - (-e2 * p_sym(k + 2) + e3 * p_sym(k + 1) - e4 * p_sym(k))
        )

    all_symbolic_zero = all(v == 0 for v in identities_zero.values())

    # 85-dps irrational tetrahedral configuration check on e_1 = 0
    v1 = mp.sqrt(mp.mpf(2))
    v2 = mp.sqrt(mp.mpf(3))
    v3 = -mp.pi / mp.mpf(5)
    v4 = -(v1 + v2 + v3)
    e2_v = v1 * v2 + v1 * v3 + v1 * v4 + v2 * v3 + v2 * v4 + v3 * v4
    e3_v = (
        v1 * v2 * v3 + v1 * v2 * v4 + v1 * v3 * v4 + v2 * v3 * v4
    )
    e4_v = v1 * v2 * v3 * v4

    p_direct = [v1**k + v2**k + v3**k + v4**k for k in range(11)]
    p_rec = [
        mp.mpf(4),
        mp.mpf(0),
        -mp.mpf(2) * e2_v,
        mp.mpf(3) * e3_v,
    ]
    for k in range(0, 7):
        p_rec.append(-e2_v * p_rec[k + 2] + e3_v * p_rec[k + 1] - e4_v * p_rec[k])

    max_abs_res = max(abs(p_direct[k] - p_rec[k]) for k in range(11))
    return {
        "chevalley_degrees": [2, 3, 4],
        "symbolic_identities_checked": len(identities_zero),
        "all_symbolic_identities_exact_zero": all_symbolic_zero,
        "irrational_test_max_abs_residual_p0_to_p10": fmt(max_abs_res, OUT_DPS),
        "max_residual_below_1e_85": bool(max_abs_res < mp.mpf("1e-85")),
    }


def _verify_wigner_spin_isospin_completeness() -> dict[str, Any]:
    """Verify rank-4 Wigner supermultiplet projectors on the 4x4 spin x isospin exchange space."""
    # Two-qubit swap matrix P on C^2 x C^2 (4x4 integer SymPy matrix)
    swap2 = sp.Matrix(
        [
            [1, 0, 0, 0],
            [0, 0, 1, 0],
            [0, 1, 0, 0],
            [0, 0, 0, 1],
        ]
    )
    i4 = sp.eye(4)
    # Kronecker product on (spin 4-dim) x (isospin 4-dim) = 16x16 exact integer space
    from sympy.physics.quantum import TensorProduct

    i16 = TensorProduct(i4, i4)
    p_sigma = TensorProduct(swap2, i4)
    p_tau = TensorProduct(i4, swap2)

    proj = {
        "4e_11": (i16 + p_sigma) * (i16 + p_tau),
        "4e_10": (i16 + p_sigma) * (i16 - p_tau),
        "4e_01": (i16 - p_sigma) * (i16 + p_tau),
        "4e_00": (i16 - p_sigma) * (i16 - p_tau),
    }
    z16 = sp.zeros(16, 16)
    orth_ok = all(
        proj[a] * proj[b] == z16
        for a, b in itertools.permutations(proj.keys(), 2)
    )
    idemp_ok = all(proj[a] * proj[a] == 4 * proj[a] for a in proj)
    unity_ok = sum(proj.values(), z16) == 4 * i16
    traces_div4 = {k: int((v.trace()) // 4) for k, v in proj.items()}
    # Ranks/multiplicities on 2-spin x 2-isospin (16 states): (3*3=9, 3*1=3, 1*3=3, 1*1=1), sum=16
    basis_matrix = sp.Matrix(
        [
            [1, 1, 1, 1],
            [1, 1, -1, -1],
            [1, -1, 1, -1],
            [1, -1, -1, 1],
        ]
    )
    det_hadamard = int(basis_matrix.det())
    return {
        "centralizer_rank": 4,
        "pairwise_orthogonal_12_pairs": orth_ok,
        "cleared_idempotent_all_4": idemp_ok,
        "cleared_partition_of_unity": unity_ok,
        "channel_dimensions_on_16_state_two_nucleon_space": traces_div4,
        "change_of_basis_determinant_to_WBHM": det_hadamard,
        "full_rank_4_verified": bool(
            orth_ok and idemp_ok and unity_ok and abs(det_hadamard) == 16
        ),
    }


def _verify_sd_haar_three_port_cap() -> dict[str, Any]:
    """Verify exact S_d-Haar 3-port averaging across bond degrees d in {1, 2, 3, 4, 5, 6}."""
    rows = []
    all_ok = True
    for d in range(1, 7):
        m = min(3, d)
        seed = frozenset(range(m))
        fact_d = int(sp.factorial(d))
        occ = [0] * d
        total = 0
        for perm in itertools.permutations(range(d)):
            mapped = frozenset(perm[i] for i in seed)
            if len(mapped) != m:
                all_ok = False
            total += 1
            for bond in mapped:
                occ[bond] += 1
        uniform_ok = len(set(occ)) == 1
        cleared_law_ok = all(d * c == m * fact_d for c in occ)
        total_ok = total == fact_d
        all_ok = all_ok and uniform_ok and cleared_law_ok and total_ok
        share_mpf = mp.mpf(occ[0]) / mp.mpf(fact_d)
        cap_mpf = min(mp.mpf(1), mp.mpf(3) / mp.mpf(d))
        all_ok = all_ok and (share_mpf == cap_mpf)
        rows.append(
            {
                "degree_d": d,
                "saturated_card_m": m,
                "factorial_d": fact_d,
                "per_bond_haar_occupancy_unnormalized": occ[0],
                "cleared_lhs_d_mul_occ": d * occ[0],
                "cleared_rhs_m_mul_d_fact": m * fact_d,
                "normalized_share_85dps": fmt(share_mpf, OUT_DPS),
                "exact_match": bool(
                    uniform_ok and cleared_law_ok and total_ok and share_mpf == cap_mpf
                ),
            }
        )
    return {
        "degrees_tested": [1, 2, 3, 4, 5, 6],
        "all_degrees_exact": all_ok,
        "degree_table": rows,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, str]]]:
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    qi = mp.mpf(1) / q0
    hbar_q = mp.mpf(1) - qi
    t_bal = q0 + qi

    m_e = +mp.mpf(str(M_E_MEV))
    m_pi_pm = +mp.mpf(str(M_PI_PM_MEV_VALIDATION))
    m_pi_0 = +mp.mpf(str(M_PI_0_MEV_VALIDATION))
    m_k_pm = +mp.mpf(str(M_K_PM_MEV_VALIDATION))
    m_k_0 = +mp.mpf(str(M_K_0_MEV_VALIDATION))

    pdg_ratio = m_k_pm / m_pi_pm
    pdg_ratio_sq = pdg_ratio**2

    alpha_inv = alpha_em_inv_derived(q0)
    alpha_em = mp.mpf(1) / alpha_inv
    alpha_over_pi = alpha_em / mp.pi

    # 1. Exhaustive evaluation of all 15 non-trivial pairs 1 <= a < b <= 6
    ladder_rows: list[dict[str, Any]] = []
    structural_matches: list[list[int]] = []
    for a in range(1, 7):
        for b in range(a + 1, 7):
            prod_sq = _qint(a, q0) * _qint(b, q0)
            pred_ratio = mp.sqrt(prod_sq)
            s1_fund_bottom = (b - a + 1) == 2
            s2_pion_6ceiling = (a + b - 1) == 6
            s3_halfsum = (2 * a == 6) and (2 * b == 8)
            s4_ladder_coincidence = (a == 3) and (a == b - 1)
            if s1_fund_bottom and s2_pion_6ceiling:
                structural_matches.append([a, b])
            ladder_rows.append(
                {
                    "pair": [a, b],
                    "cg_lowest_channel": b - a + 1,
                    "cg_highest_channel": a + b - 1,
                    "cg_channel_count": a,
                    "S1_fundamental_bottom": s1_fund_bottom,
                    "S2_pion_6crossing_ceiling": s2_pion_6ceiling,
                    "S3_pion_kaon_halfsum": s3_halfsum,
                    "S4_pion_vs_predecessor_coincidence": s4_ladder_coincidence,
                    "strong_ratio_sq_85dps": fmt(prod_sq, OUT_DPS),
                    "strong_ratio_85dps": fmt(pred_ratio, OUT_DPS),
                    "rel_err_ratio_ppm": fmt(_ppm(pred_ratio, pdg_ratio), 18),
                    "rel_err_ratio_ppb": fmt(_ppb(pred_ratio, pdg_ratio), 18),
                }
            )

    # Check balanced Chebyshev identity [3]_q[4]_q = [2]_q + [4]_q + [6]_q at 85 dps
    core_34_sq = _qint(3, q0) * _qint(4, q0)
    cg_34_sum = _qint(2, q0) + _qint(4, q0) + _qint(6, q0)
    cg_34_res = abs(core_34_sq - cg_34_sum)

    # Disagreement of fuseWithPion(5) vs fuseWithPredecessor(5) at q0
    fuse_pion_5 = _qint(3, q0) * _qint(5, q0)
    fuse_pred_5 = _qint(4, q0) * _qint(5, q0)
    ladder_gap_h5 = abs(fuse_pred_5 - fuse_pion_5)

    # 2. Six parameter-free Dashen / short-distance EM arms on (3, 4) (selected = "none")
    # Arm 0: Bare strong [3]_q[4]_q
    r2_arm0 = core_34_sq
    # Arm 1: Exact Dashen chiral-limit equal shift Delta_K / m_pi^2 = Delta_pi / m_pi^2 = alpha_EM / pi
    r2_arm1_dashen_oneloop = (core_34_sq + alpha_over_pi) / (mp.mpf(1) + alpha_over_pi)
    # Also compute validation diagnostic showing empirical pion splitting Delta m_pi^2 = m_pi_pm^2 - m_pi_0^2
    # applied under exact Dashen equality (validation boundary diagnostic only, NOT an arm input):
    delta_pi_emp_mev2 = m_pi_pm**2 - m_pi_0**2
    m_pi0_bar_sq_diag = m_pi_0**2
    m_k0_bar_sq_diag = core_34_sq * m_pi0_bar_sq_diag
    cleared_dashen_shift_diag = (
        (m_k0_bar_sq_diag + delta_pi_emp_mev2) * m_pi0_bar_sq_diag
        - m_k0_bar_sq_diag * (m_pi0_bar_sq_diag + delta_pi_emp_mev2)
    )
    # Arm 2: Short-distance LO unsubtracted kaon radiative addend +(alpha_EM/pi)
    r2_arm2_sd_lo = core_34_sq + alpha_over_pi
    # Arm 3: Short-distance full-log substrate factor +(alpha_EM/pi)*(1 + log(1 + hbar_q))
    f_log = mp.mpf(1) + mp.log(mp.mpf(1) + hbar_q)
    r2_arm3_sd_log = core_34_sq + alpha_over_pi * f_log
    # Arm 4: Short-distance sqrt(1 + 2 hbar_q) resummation (same O(hbar_q^2) jet)
    f_sqrt = mp.sqrt(mp.mpf(1) + mp.mpf(2) * hbar_q)
    r2_arm4_sd_sqrt = core_34_sq + alpha_over_pi * f_sqrt
    # Arm 5: Short-distance [1/1] Pade 1 + hbar_q / (1 + hbar_q / 2) resummation (same O(hbar_q^2) jet)
    f_pade = mp.mpf(1) + hbar_q / (mp.mpf(1) + hbar_q / mp.mpf(2))
    r2_arm5_sd_pade = core_34_sq + alpha_over_pi * f_pade

    arms_raw = [
        (
            "arm_0_bare_strong_3x4",
            "sqrt([3]_q [4]_q) (zero electromagnetic term)",
            r2_arm0,
        ),
        (
            "arm_1_exact_dashen_oneloop_equal_shift",
            "sqrt(([3]_q [4]_q + alpha_EM/pi) / (1 + alpha_EM/pi)) (chiral-limit equal shift Delta_K = Delta_pi)",
            r2_arm1_dashen_oneloop,
        ),
        (
            "arm_2_short_distance_lo_alpha_pi",
            "sqrt([3]_q [4]_q + alpha_EM/pi) (unsubtracted kaon counterterm, f(hbar_q) = 1)",
            r2_arm2_sd_lo,
        ),
        (
            "arm_3_short_distance_log_resummation",
            "sqrt([3]_q [4]_q + (alpha_EM/pi)*(1 + ln(1 + hbar_q))) (de-fitted full logarithm)",
            r2_arm3_sd_log,
        ),
        (
            "arm_4_short_distance_sqrt_resummation",
            "sqrt([3]_q [4]_q + (alpha_EM/pi)*sqrt(1 + 2*hbar_q)) (order-2-jet square-root resummation)",
            r2_arm4_sd_sqrt,
        ),
        (
            "arm_5_short_distance_pade11_resummation",
            "sqrt([3]_q [4]_q + (alpha_EM/pi)*(1 + hbar_q/(1 + hbar_q/2))) (order-2-jet [1/1] Pade)",
            r2_arm5_sd_pade,
        ),
    ]
    em_arms: dict[str, Any] = {}
    for arm_id, formula, r2_val in arms_raw:
        r_val = mp.sqrt(r2_val)
        em_arms[arm_id] = {
            "formula": formula,
            "pred_ratio_sq_85dps": fmt(r2_val, OUT_DPS),
            "pred_ratio_85dps": fmt(r_val, OUT_DPS),
            "shift_vs_bare_core_sq": fmt(r2_val - core_34_sq, 30),
            "err_vs_pdg_charged_ppb": fmt(_ppb(r_val, pdg_ratio), 18),
            "err_vs_pdg_charged_ppm": fmt(_ppm(r_val, pdg_ratio), 18),
        }

    # 3. Structural completeness & S_d-Haar 3-port cross-checks
    chevalley_audit = _verify_chevalley_a3_completeness()
    wigner_audit = _verify_wigner_spin_isospin_completeness()
    haar_port_audit = _verify_sd_haar_three_port_cap()

    # Typed bare-vs-neutral Q_beta boundary check at Z=1 (triton -> 3He electron shell shift)
    # Neutral-atom identity: (E_p + Z m_e - B_e(Z)) - (E_d + (Z+1) m_e - B_e(Z+1)) - ((E_p - E_d - m_e) + (B_e(Z+1) - B_e(Z))) == 0
    e_h_mev = m_e * (alpha_em**2)
    b_e_z1 = mp.mpf("0.5") * e_h_mev  # exact H(1s) Hartree ground state 1/2 E_h
    b_e_z2 = mp.mpf("2.903724377") * e_h_mev  # positive Z=2 > Z=1 test check
    e_nuc_p = mp.mpf("2808.921")
    e_nuc_d = mp.mpf("2808.391")
    m_atom_p = e_nuc_p + mp.mpf(1) * m_e - b_e_z1
    m_atom_d = e_nuc_d + mp.mpf(2) * m_e - b_e_z2
    q_beta_atom = m_atom_p - m_atom_d
    q_beta_nuc = e_nuc_p - e_nuc_d - m_e
    boundary_res = abs(q_beta_atom - (q_beta_nuc + (b_e_z2 - b_e_z1)))

    data: dict[str, Any] = {
        "preregistration": {
            "document": "computations/eightfold_way/PREREGISTRATION_kaon_pion_selection_and_completeness.md",
            "fitted_parameters": 0,
            "selected": "none",
            "epistemic_status_mk_mpi": "Selected",
        },
        "calibration_and_substrate": {
            "q0_anchor": "proton",
            "q0_85dps": fmt(q0, OUT_DPS),
            "hbar_q_85dps": fmt(hbar_q, OUT_DPS),
            "t_balanced_q_plus_qi_85dps": fmt(t_bal, OUT_DPS),
            "m_e_MeV_cal1": fmt(m_e, 30),
            "alpha_em_inv_derived_85dps": fmt(alpha_inv, OUT_DPS),
            "alpha_over_pi_derived_85dps": fmt(alpha_over_pi, OUT_DPS),
            "pdg_validation_m_K_pm_MeV": fmt(m_k_pm, 20),
            "pdg_validation_m_pi_pm_MeV": fmt(m_pi_pm, 20),
            "pdg_validation_m_K_0_MeV": fmt(m_k_0, 20),
            "pdg_validation_m_pi_0_MeV": fmt(m_pi_0, 20),
            "pdg_validation_m_K_pm_over_m_pi_pm": fmt(pdg_ratio, 30),
        },
        "two_row_fusion_ladder_15_pairs": {
            "range": "1 <= a < b <= 6",
            "pair_count": len(ladder_rows),
            "unique_pair_passing_S1_and_S2": structural_matches,
            "cg_3x4_balanced_residual": fmt(cg_34_res, OUT_DPS),
            "h5_pion_vs_predecessor_gap": fmt(ladder_gap_h5, 30),
            "honest_selection_finding": (
                "Axioms S1 (lowest CG channel = [2]_q) + S2 (highest CG channel = pion 6-crossing ceiling [6]_q) "
                "uniquely isolate (3, 4) among all 15 pairs 1 <= a < b <= 6 without target scanning; however, "
                "(3, 4) is also the unique h = 4 coincidence locus of fuseWithPion(h) = [3]_q[h]_q and "
                "fuseWithPredecessor(h) = [h-1]_q[h]_q, which diverge at h = 5 by [5]_q([4]_q - [3]_q)."
            ),
            "candidates": ladder_rows,
        },
        "dashen_and_short_distance_em_arms": {
            "selected": "none",
            "dashen_sign_reversal_verified": bool(
                r2_arm1_dashen_oneloop < core_34_sq and cleared_dashen_shift_diag < 0
            ),
            "cleared_empirical_dashen_limit_shift_MeV4": fmt(cleared_dashen_shift_diag, 25),
            "order2_jet_spread_ppb_across_log_sqrt_pade": fmt(
                max(
                    _ppb(mp.sqrt(r2_arm3_sd_log), pdg_ratio),
                    _ppb(mp.sqrt(r2_arm4_sd_sqrt), pdg_ratio),
                    _ppb(mp.sqrt(r2_arm5_sd_pade), pdg_ratio),
                )
                - min(
                    _ppb(mp.sqrt(r2_arm3_sd_log), pdg_ratio),
                    _ppb(mp.sqrt(r2_arm4_sd_sqrt), pdg_ratio),
                    _ppb(mp.sqrt(r2_arm5_sd_pade), pdg_ratio),
                ),
                15,
            ),
            "honest_em_finding": (
                "Exact chiral-limit Dashen equality (Delta_K = Delta_pi > 0) shifts m_K^2/m_pi^2 strictly downward "
                "(arm_1 = -1,168,099.4 ppb vs bare core -101,553.35 ppb), opposite in sign to the +(alpha_EM/pi)*(1+ln(1+hbar_q)) "
                "short-distance addend (+51.48 ppb on arm_3; +63.68 ppb on arm_4; +44.96 ppb on arm_5). Hence m_K/m_pi "
                "remains honestly classified as Selected until an explicit Wedderburn/chiral derivation discharges both "
                "the h=5 ladder extension and the unsubtracted strange-sector short-distance radiative counterterm."
            ),
            "arms": em_arms,
        },
        "completeness_and_port_cap_crosschecks": {
            "chevalley_w_a3_multipole_completeness": chevalley_audit,
            "wigner_spin_isospin_centralizer_completeness": wigner_audit,
            "sd_haar_three_port_placement": haar_port_audit,
            "typed_bare_vs_neutral_qbeta_boundary_residual_MeV": fmt(boundary_res, OUT_DPS),
        },
    }

    pred_arm3_12 = mp.nstr(mp.sqrt(r2_arm3_sd_log), 12)
    err_arm3_4 = mp.nstr(_ppb(mp.sqrt(r2_arm3_sd_log), pdg_ratio), 4)

    assertions: list[dict[str, Any]] = [
        {
            "name": "unique_structural_pair_3_4_in_15_pair_ladder",
            "computed": "1" if structural_matches == [[3, 4]] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift.strange_kaon_pair_unique_characterization",
            "passed": structural_matches == [[3, 4]],
        },
        {
            "name": "balanced_cg_3x4_identity_85dps",
            "computed": fmt(cg_34_res, 20),
            "expected": "0",
            "tolerance": "1e-85",
            "source": "QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift.qn_three_mul_four",
            "passed": bool(cg_34_res < mp.mpf("1e-85")),
        },
        {
            "name": "dashen_equal_shift_lowers_ratio_sq",
            "computed": "1" if (r2_arm1_dashen_oneloop < core_34_sq and cleared_dashen_shift_diag < 0) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.EightfoldWay.StrangeFusionPairSelectionAndDashenShift.dashen_equal_shift_strictly_negative",
            "passed": bool(r2_arm1_dashen_oneloop < core_34_sq and cleared_dashen_shift_diag < 0),
        },
        {
            "name": "arm3_reproduces_canonical_mk_mpi_dashboard_pred",
            "computed": pred_arm3_12,
            "expected": "3.53711862102",
            "tolerance": "1e-11",
            "source": "computations/meson/mk-mpi-derivation-status.witness.json reproduces_dashboard_pred",
            "passed": pred_arm3_12 == "3.53711862102",
        },
        {
            "name": "arm3_reproduces_canonical_mk_mpi_err_ppb",
            "computed": err_arm3_4,
            "expected": "51.48",
            "tolerance": "0.05",
            "source": "computations/meson/mk-mpi-derivation-status.witness.json reproduces_dashboard_err_ppb",
            "passed": err_arm3_4 == "51.48",
        },
        {
            "name": "chevalley_a3_power_sums_p0_to_p10_exact",
            "computed": "1"
            if (
                chevalley_audit["all_symbolic_identities_exact_zero"]
                and chevalley_audit["max_residual_below_1e_85"]
            )
            else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.Core.OperatorAndMultipoleCompleteness.powerSum_mem_chevalleySubringA3",
            "passed": bool(
                chevalley_audit["all_symbolic_identities_exact_zero"]
                and chevalley_audit["max_residual_below_1e_85"]
            ),
        },
        {
            "name": "wigner_spin_isospin_rank4_completeness",
            "computed": "1" if wigner_audit["full_rank_4_verified"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.Core.OperatorAndMultipoleCompleteness.SpinIsospinCentralizer.four_smul_eq_proj_sum",
            "passed": bool(wigner_audit["full_rank_4_verified"]),
        },
        {
            "name": "sd_haar_three_port_cleared_occupancy_exact",
            "computed": "1" if haar_port_audit["all_degrees_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": "QOU.Nuclear.S3HaarUniformThreePortPlacement.card_mul_occupancy_haarThreePortWeight_factorial",
            "passed": bool(haar_port_audit["all_degrees_exact"]),
        },
        {
            "name": "typed_bare_vs_neutral_qbeta_decomposition_exact",
            "computed": fmt(boundary_res, 20),
            "expected": "0",
            "tolerance": "1e-85",
            "source": "QOU.Core.OperatorAndMultipoleCompleteness.isobaric_atomic_qbeta_decomposition",
            "passed": bool(boundary_res < mp.mpf("1e-85")),
        },
    ]
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    if not all(bool(a["passed"]) for a in assertions):
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    arms = data["dashen_and_short_distance_em_arms"]["arms"]
    print(f"q0 (proton, 85 dps)         : {data['calibration_and_substrate']['q0_85dps'][:28]}...")
    print(f"alpha_EM^-1 (derived)       : {data['calibration_and_substrate']['alpha_em_inv_derived_85dps'][:24]}...")
    print(f"Unique (S1+S2) ladder pair  : {data['two_row_fusion_ladder_15_pairs']['unique_pair_passing_S1_and_S2']}")
    for k, v in arms.items():
        print(f"  {k:40s} pred={v['pred_ratio_85dps'][:14]}  err={v['err_vs_pdg_charged_ppb'][:10]} ppb")
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        q0_50_str = fmt(mp.mpf(data["calibration_and_substrate"]["q0_85dps"]), 50)
        wb = WitnessBuilder(
            "kaon-pion-selection-and-completeness",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "eightfold_way",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for Wave-8 w8a3: exhaustive evaluation of all 15 "
            "non-trivial two-row Temperley-Lieb fusion pairs (1 <= a < b <= 6), 6 parameter-free "
            "Dashen and short-distance electromagnetic arms (selected = none, fitted_parameters = 0), "
            "and 85-dps W(A_3) Chevalley {2,3,4} multipole, rank-4 Wigner spin-isospin centralizer, "
            "S_d-Haar 3-port occupancy, and typed bare-vs-neutral Q_beta boundary cross-checks."
        )
        wb.set_content_block("thm:strange-fusion-pair-selection-and-dashen-shift")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                str(a["name"]),
                computed=str(a["computed"]),
                expected=str(a["expected"]),
                tolerance=str(a["tolerance"]),
                source=str(a["source"]),
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_50_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
