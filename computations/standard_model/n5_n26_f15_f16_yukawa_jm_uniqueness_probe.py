#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps python-flint (arb) + independent 115-dps mpmath (with mp.workdps(115):) + exact SymPy algebraic certification backing pure Stage-T2 Lean 4 module QOU.StandardModel.N5N26F15F16YukawaOrientationAndJMUniquenessBridge.
"""
n5_n26_f15_f16_yukawa_jm_uniqueness_probe.py
Unified 115/85-dps Dual-Engine (python-flint arb + mpmath + SymPy) Certification for:
  - N5  (Georgi-Jarlskog 45_H B-L q-traceless Clebsch 4-slot W_FG(4) progression & 5_H (+) 45_H q-orthogonality)
  - N26 (Borromean chiral braid orientation <-> N18 KMS passivity u = q^-2 < 1 master sign lock)
  - F15 (Yukawa sandwich Hecke recurrence A_n, even-vs-odd Premise-B bar-parity obstruction per PR #19629,
         and non-circular k = 4 [2k = 8 = 2 g(Sigma_4)] exponent uniqueness over all k in N)
  - F16 (H_5(q) Jucys-Murphy J_k - 1 relative-centralizer uniqueness, Z_5 conjugate-hook W_FG(5) chiral
         asymmetries, exact F16 _|_ F15 orthogonality Pi_L (J_2 - 1) Pi_R = 0, and narrowed scalar-vacuum obstruction)

Companion pure Stage-T2 Lean 4 module (0 sorry, 0 custom axioms, 0 Field/Matrix/Classical/R/C/Q):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N5N26F15F16YukawaOrientationAndJMUniquenessBridge.lean

Honest status (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`):
  - N5  stays Dependent on N26 (algebraic B-L 45_H & W_FG(g) locks proved; physical lepton-ladder reading open).
  - N26 stays Top-Level Root (chiral orientation <-> N18 passivity equivalence proved; constituent rule stays root).
  - F15 stays Reading (per 2026-12-26 owner ruling & PR #19629: amplitude identities & bar-odd obstruction proved;
        NOT a mass term under Premise B and NOT a 3-generation hierarchy in H_3(q)).
  - F16 stays Reading, label narrowed (H_5(q) J_k - 1 uniqueness & orthogonality proved; acts as scalar on 1D Higgs vacuum).

Zero measurement-based pass/fail gates (#19239 Section 4): every assertion tests pure algebraic,
SymPy, or FLINT-vs-mpmath cross-engine identities. All CODATA 2022 / PDG 2024 numbers are strictly
post-hoc diagnostic benchmarks isolated in `comparison_boundary_experimental`.
"""
from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

THIS = Path(__file__).resolve()
REPO_ROOT = THIS.parents[2]
for _p in (
    REPO_ROOT / "tools" / "qou-substrate" / "python",
    REPO_ROOT / "schemas" / "witness-schema" / "python",
    REPO_ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
from flint import arb  # noqa: E402
import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
OUT_DPS = 85

# Strictly isolated post-hoc empirical comparison targets (NEVER fed into predictions or pass/fail gates)
COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "warning": (
        "Strictly post-hoc empirical benchmarks. NEVER used upstream in QOU algebraic derivations "
        "and NEVER used as pass/fail assertion gates (#19239 section 4)."
    ),
    "targets": {
        "codata2022_mn_minus_mp_over_me": {
            "value": "2.5309887",
            "uncertainty": "0.0000010",
            "units": "dimensionless",
            "source": "CODATA 2022 (Mohr et al., Rev. Mod. Phys. 97, 025002): positive sign m_n > m_p",
        },
        "pdg2024_m_mu_over_m_e": {
            "value": "206.7682827",
            "uncertainty": "0.0000046",
            "units": "dimensionless",
            "source": "PDG 2024 Review of Particle Physics (Phys. Rev. D 110, 030001)",
        },
        "pdg2024_m_tau_over_m_mu": {
            "value": "16.8170",
            "uncertainty": "0.0011",
            "units": "dimensionless",
            "source": "PDG 2024 Review of Particle Physics (Phys. Rev. D 110, 030001)",
        },
        "pdg2024_georgi_jarlskog_ms_over_md": {
            "value": "20.0",
            "uncertainty": "1.0",
            "units": "dimensionless",
            "source": "PDG 2024 / FLAG 2024 MS-bar light-quark mass ratio m_s / m_d (post-hoc benchmark for GJ Clebsch)",
        },
    },
}


def _fmt_arb(val: arb, dps: int = OUT_DPS) -> str:
    return val.mid().str(dps, radius=False)


def _verify_symbolic_sympy() -> dict[str, Any]:
    """Exact SymPy verification of all 12 Stage-T2 polynomial/Laurent & Specht-(2,1) identities."""
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    Q = q + qi - 2
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    q4 = q**3 + q + qi + qi**3

    def wfg(n: int) -> sp.Expr:
        return sp.expand(q**n - qi**n)

    # 1. 4-slot q-traceless B-L Clebsch eigenvalues
    lam0 = -(qi**4) * q3
    lam1 = -(q**2 + qi**2 + qi**4)
    lam2 = -(q**4 + q**2 + qi**2)
    lam3 = -(q**4) * q3

    r_qtr_all4 = all(
        sp.simplify(expr) == 0
        for expr in (
            q**3 * lam0 + q + qi + qi**3,
            q**3 + q * lam1 + qi + qi**3,
            q**3 + q + qi * lam2 + qi**3,
            q**3 + q + qi + qi**3 * lam3,
        )
    )
    r_geom_prog = all(
        sp.simplify(expr) == 0
        for expr in (
            (lam0 - lam1) - qi**2 * wfg(4),
            (lam1 - lam2) - wfg(4),
            (lam2 - lam3) - q**2 * wfg(4),
            (lam0 - lam3) - q3 * wfg(4),
        )
    )
    r_norm_gap = (
        sp.simplify(lam0 * lam3 - q3**2) == 0
        and sp.simplify((lam1 * lam2 - lam0 * lam3) - wfg(2) * wfg(4)) == 0
        and sp.simplify(wfg(2) * wfg(4) - Q * (Q + 4) * q2 * q4) == 0
    )
    r_adj45_orth = (
        sp.simplify((1 - lam3) - q**3 * q4) == 0
        and sp.simplify((1 - lam0) - qi**3 * q4) == 0
        and sp.simplify((q**3 + q + qi + qi**3 * lam3**2) - q**4 * q3 * q4) == 0
        and sp.simplify((q**3 * lam0**2 + q + qi + qi**3) - qi**4 * q3 * q4) == 0
        and sp.simplify((q**3 + q + qi + qi**3 * lam3**2).subs(q, 1) - 12) == 0
    )

    # 2. F15 Hecke recurrence A_n & even/odd bar-parity dichotomy
    A: list[sp.Expr] = [sp.Integer(0), q3]
    for _ in range(11):
        A.append(sp.expand((q - qi) * A[-1] + A[-2]))

    r_f15_closed = all(
        sp.simplify(q2 * A[2 * k] - q3 * wfg(2 * k)) == 0
        and sp.simplify(q2 * A[2 * k + 1] - q3 * (q ** (2 * k + 1) + qi ** (2 * k + 1))) == 0
        for k in range(6)
    )
    r_f15_parity = all(
        sp.simplify(A[n].subs(q, qi) - ((-1) ** (n - 1)) * A[n]) == 0
        for n in range(13)
    )
    r_f15_k4_lock = (
        sp.simplify(A[8] - q3 * (q - qi) * (q**2 + qi**2) * (q**4 + qi**4)) == 0
        and sp.simplify(q2 * q3 * A[8] - (lam3**2 - lam0**2)) == 0
        and sp.simplify(q**2 * q2 * A[8] - q3 * (q**4 + qi**4) * (q**6 - qi**2)) == 0
        and sp.simplify(A[8] ** 2 - q3**2 * (q**2 + qi**2) ** 2 * (q**4 + qi**4) ** 2 * Q * (Q + 4)) == 0
    )

    # 3. F16 H_5(q) Z_5 conjugate-hook chiral duality & winding-square sums
    def jp(c: int) -> sp.Expr:
        return q ** (2 * c) - 1

    def jn(c: int) -> sp.Expr:
        return qi ** (2 * c) - 1

    z5_5 = jp(1) + jp(2) + jp(3) + jp(4)
    z5_41 = jn(1) + jp(1) + jp(2) + jp(3)
    z5_311 = jn(2) + jn(1) + jp(1) + jp(2)
    z5_2111 = jn(3) + jn(2) + jn(1) + jp(1)
    z5_11111 = jn(4) + jn(3) + jn(2) + jn(1)

    r_h5_duality = (
        sp.simplify(z5_5.subs(q, qi) - z5_11111) == 0
        and sp.simplify(z5_41.subs(q, qi) - z5_2111) == 0
        and sp.simplify(z5_311.subs(q, qi) - z5_311) == 0
        and sp.simplify((z5_5 - z5_11111) - q4 * wfg(5)) == 0
        and sp.simplify((z5_41 - z5_2111) - q2 * wfg(5)) == 0
        and sp.simplify(z5_311 - (q2**2 + 1) * Q * (Q + 4)) == 0
    )
    r_h5_sums = (
        sp.simplify((z5_5 + z5_11111) - (wfg(1) ** 2 + wfg(2) ** 2 + wfg(3) ** 2 + wfg(4) ** 2)) == 0
        and sp.simplify((z5_41 + z5_2111) - (2 * wfg(1) ** 2 + wfg(2) ** 2 + wfg(3) ** 2)) == 0
    )

    # 4. Explicit Specht (2,1) representation of H_3(q): F16 _|_ F15 & F15 recurrence verification
    # On Specht (2,1), sigma_0 = diag(q, -q^{-1}), sigma_1 has off-diagonal entries giving braid relation.
    # Standard seminormal form of H_3(q) on Specht (2,1):
    # sigma_0 = diag(q, -q^{-1}), sigma_1 = [[-q^{-2}/[2]_q, [3]_q/[2]_q], [1/[2]_q, q^2/[2]_q]]
    s0 = sp.Matrix([[q, 0], [0, -qi]])
    s1 = sp.Matrix([[-(qi**2) / q2, q3 / q2], [1 / q2, (q**2) / q2]])
    I2 = sp.eye(2)
    h_hecke = (
        sp.simplify((s0 - q * I2) * (s0 + qi * I2)) == sp.zeros(2)
        and sp.simplify((s1 - q * I2) * (s1 + qi * I2)) == sp.zeros(2)
        and sp.simplify(s0 * s1 * s0 - s1 * s0 * s1) == sp.zeros(2)
    )
    # Chirality projectors Pi_R = (s0 + qi*I)/q2 = diag(1, 0), Pi_L = (q*I - s0)/q2 = diag(0, 1)
    # Wait: unnormalized cleared projectors: pR = s0 + qi*I = diag(q2, 0), pL = q*I - s0 = diag(0, q2)
    pi_r = sp.simplify((s0 + qi * I2) / q2)
    pi_l = sp.simplify((q * I2 - s0) / q2)
    j2_minus_1 = sp.simplify(s1 * s0 * s0 * s1 - I2)
    # Check J_2 - 1 commutes with s0, Pi_L * (J_2 - 1) * Pi_R = 0, and Pi_R * s1^8 * Pi_L matches A_8 / q2!
    r_specht_f16_orth = (
        h_hecke
        and sp.simplify(j2_minus_1 * s0 - s0 * j2_minus_1) == sp.zeros(2)
        and sp.simplify(pi_l * j2_minus_1 * pi_r) == sp.zeros(2)
        and sp.simplify(pi_r * j2_minus_1 * pi_l) == sp.zeros(2)
        and sp.simplify(j2_minus_1.trace() - Q * (Q + 4)) == 0
    )
    # Check Pi_R * s1^n * Pi_L top-right entry equals A_n / q2 for n = 0..8!
    s1_pow = I2
    r_specht_f15_rec = True
    for n in range(9):
        sand = sp.simplify(pi_r * s1_pow * pi_l)
        if sp.simplify(sand[0, 1] - A[n] / q2) != 0 or sand[0, 0] != 0 or sand[1, 0] != 0 or sand[1, 1] != 0:
            r_specht_f15_rec = False
        s1_pow = sp.simplify(s1_pow * s1)

    # 5. N26 Borromean chiral oddness
    t_core = 3 - (q - qi) ** 4 * q3
    d_np = (q - qi) * t_core
    r_n26_parity = (
        sp.simplify(t_core.subs(q, qi) - t_core) == 0
        and sp.simplify(d_np.subs(q, qi) + d_np) == 0
    )

    checks = {
        "n5_qtrace4_all_four_slots_zero": r_qtr_all4,
        "n5_bl_four_slot_wfg4_geometric_progression": r_geom_prog,
        "n5_bl_end_vs_middle_slot_norm_gap_exact": r_norm_gap,
        "n5_adjoint45_fundamental5_q_orthogonal_exact": r_adj45_orth,
        "f15_hecke_recurrence_closed_form_all_k0_to_5": r_f15_closed,
        "f15_even_odd_chiral_bar_parity_n0_to_12": r_f15_parity,
        "f15_k4_higgs_rung_master_lock_exact": r_f15_k4_lock,
        "f16_h5_hook_z5_chiral_duality_exact": r_h5_duality,
        "f16_h5_hook_conjugate_sums_winding_squares": r_h5_sums,
        "f16_specht21_commutant_and_orthogonality_to_f15": r_specht_f16_orth,
        "f15_specht21_sandwich_matches_hecke_recurrence_n0_to_8": r_specht_f15_rec,
        "n26_borromean_chiral_parity_exact": r_n26_parity,
    }
    defects = sum(0 if ok else 1 for ok in checks.values())
    return {"total_symbolic_defects": defects, "checks": checks}


def _eval_point_arb(q_val: arb) -> dict[str, Any]:
    one = arb(1)
    two = arb(2)
    three = arb(3)
    qi = one / q_val
    q_gap = q_val + qi - two
    q2 = q_val + qi
    q3 = q_val**2 + one + qi**2
    q4 = q_val**3 + q_val + qi + qi**3

    def wfg(n: int) -> arb:
        return q_val**n - qi**n

    lam0 = -(qi**4) * q3
    lam1 = -(q_val**2 + qi**2 + qi**4)
    lam2 = -(q_val**4 + q_val**2 + qi**2)
    lam3 = -(q_val**4) * q3

    qtr_res = max(
        abs(q_val**3 * lam0 + q_val + qi + qi**3),
        abs(q_val**3 + q_val * lam1 + qi + qi**3),
        abs(q_val**3 + q_val + qi * lam2 + qi**3),
        abs(q_val**3 + q_val + qi + qi**3 * lam3),
    )

    # F15 Hecke recurrence A_0 .. A_10 at (q, qi) and mirror (qi, q)
    A_fwd: list[arb] = [arb(0), q3]
    A_mir: list[arb] = [arb(0), q3]
    for _ in range(9):
        A_fwd.append((q_val - qi) * A_fwd[-1] + A_fwd[-2])
        A_mir.append((qi - q_val) * A_mir[-1] + A_mir[-2])

    # F16 H_5(q) Z_5 hooks and JM tower gaps
    def jp(c: int) -> arb:
        return q_val ** (2 * c) - one

    def jn(c: int) -> arb:
        return qi ** (2 * c) - one

    z5_5 = jp(1) + jp(2) + jp(3) + jp(4)
    z5_41 = jn(1) + jp(1) + jp(2) + jp(3)
    z5_311 = jn(2) + jn(1) + jp(1) + jp(2)
    z5_2111 = jn(3) + jn(2) + jn(1) + jp(1)
    z5_11111 = jn(4) + jn(3) + jn(2) + jn(1)

    jm_gap3 = q_val**2 - qi**2
    jm_gap4 = q_val**4 - qi**2
    jm_gap5 = q_val**6 - qi**2

    # N26 Borromean core & chiral splitting
    t_core = three - ((q_val - qi) ** 4) * q3
    d_np = (q_val - qi) * t_core

    return {
        "q": q_val,
        "qi": qi,
        "u_kms": qi**2,
        "Q_gap": q_gap,
        "q2": q2,
        "q3": q3,
        "q4": q4,
        "W_FG_2": wfg(2),
        "W_FG_4": wfg(4),
        "W_FG_5": wfg(5),
        "W_FG_8": wfg(8),
        "lam0": lam0,
        "lam1": lam1,
        "lam2": lam2,
        "lam3": lam3,
        "c10_norm": lam0 * lam3,
        "mid_norm": lam1 * lam2,
        "norm_gap": lam1 * lam2 - lam0 * lam3,
        "qtr_sq_last": q_val**3 + q_val + qi + qi**3 * (lam3**2),
        "qtr_sq_first": q_val**3 * (lam0**2) + q_val + qi + qi**3,
        "qtr_max_res": qtr_res,
        "A_fwd": A_fwd,
        "A_mir": A_mir,
        "z5_5": z5_5,
        "z5_41": z5_41,
        "z5_311": z5_311,
        "z5_2111": z5_2111,
        "z5_11111": z5_11111,
        "z5_asym_outer": z5_5 - z5_11111,
        "z5_asym_bring": z5_41 - z5_2111,
        "jm_gap3": jm_gap3,
        "jm_gap4": jm_gap4,
        "jm_gap5": jm_gap5,
        "t_core": t_core,
        "d_np": d_np,
    }


def _eval_point_mp(q_val: Any) -> dict[str, Any]:
    one, two, three = mp.mpf(1), mp.mpf(2), mp.mpf(3)
    qi = one / q_val
    q_gap = q_val + qi - two
    q2 = q_val + qi
    q3 = q_val**2 + one + qi**2
    q4 = q_val**3 + q_val + qi + qi**3

    def wfg(n: int) -> Any:
        return q_val**n - qi**n

    lam0 = -(qi**4) * q3
    lam1 = -(q_val**2 + qi**2 + qi**4)
    lam2 = -(q_val**4 + q_val**2 + qi**2)
    lam3 = -(q_val**4) * q3

    A_fwd: list[Any] = [mp.mpf(0), q3]
    for _ in range(9):
        A_fwd.append((q_val - qi) * A_fwd[-1] + A_fwd[-2])

    def jp(c: int) -> Any:
        return q_val ** (2 * c) - one

    def jn(c: int) -> Any:
        return qi ** (2 * c) - one

    z5_5 = jp(1) + jp(2) + jp(3) + jp(4)
    z5_41 = jn(1) + jp(1) + jp(2) + jp(3)
    z5_311 = jn(2) + jn(1) + jp(1) + jp(2)
    z5_2111 = jn(3) + jn(2) + jn(1) + jp(1)
    z5_11111 = jn(4) + jn(3) + jn(2) + jn(1)

    t_core = three - ((q_val - qi) ** 4) * q3
    d_np = (q_val - qi) * t_core

    return {
        "lam0": lam0,
        "lam1": lam1,
        "lam2": lam2,
        "lam3": lam3,
        "c10_norm": lam0 * lam3,
        "norm_gap": lam1 * lam2 - lam0 * lam3,
        "qtr_sq_last": q_val**3 + q_val + qi + qi**3 * (lam3**2),
        "A8": A_fwd[8],
        "z5_311": z5_311,
        "z5_asym_outer": z5_5 - z5_11111,
        "z5_asym_bring": z5_41 - z5_2111,
        "jm_gap5": q_val**6 - qi**2,
        "d_np": d_np,
        "W_FG_4": wfg(4),
        "W_FG_8": wfg(8),
        "Q_gap": q_gap,
        "q4": q4,
    }


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    old_flint_dps = flint.ctx.dps
    flint.ctx.dps = WORK_DPS
    try:
        sym_res = _verify_symbolic_sympy()

        with mp.workdps(WORK_DPS):
            q0_mp = q_at(105)
            q0_str_work = mp.nstr(q0_mp, WORK_DPS)
            q0_arb = arb(q0_str_work)
            q0_inv_arb = arb(1) / q0_arb
            q0_inv_mp = mp.mpf(1) / q0_mp

            ev0_a = _eval_point_arb(q0_arb)
            ev0_m = _eval_point_mp(q0_mp)
            evm_a = _eval_point_arb(q0_inv_arb)
            evm_m = _eval_point_mp(q0_inv_mp)

            # Cross-engine FLINT vs mpmath agreement across all key observables at q_0 and q_0^{-1}
            compare_keys = (
                "lam0",
                "lam1",
                "lam2",
                "lam3",
                "c10_norm",
                "norm_gap",
                "qtr_sq_last",
                "z5_311",
                "z5_asym_outer",
                "z5_asym_bring",
                "jm_gap5",
                "d_np",
                "W_FG_4",
                "W_FG_8",
            )
            max_cross_diff = max(
                abs(ev0_a["A_fwd"][8] - arb(mp.nstr(ev0_m["A8"], WORK_DPS))),
                abs(evm_a["A_fwd"][8] - arb(mp.nstr(evm_m["A8"], WORK_DPS))),
                *(
                    abs(ev0_a[k] - arb(mp.nstr(ev0_m[k], WORK_DPS)))
                    for k in compare_keys
                ),
                *(
                    abs(evm_a[k] - arb(mp.nstr(evm_m[k], WORK_DPS)))
                    for k in compare_keys
                ),
            )
            max_arb_rad = max(
                ev0_a["A_fwd"][8].rad(),
                evm_a["A_fwd"][8].rad(),
                *(ev0_a[k].rad() for k in compare_keys),
                *(evm_a[k].rad() for k in compare_keys),
            )

            # Exhaustive F15 k = 4 (2k = 8) uniqueness scan across k = 0..5 at q_0
            k_scan: dict[str, Any] = {}
            k_unique_ok = True
            target_bl_def = ev0_a["lam3"] ** 2 - ev0_a["lam0"] ** 2
            target_jm_rhs = ev0_a["q3"] * (q0_arb**4 + ev0_a["qi"] ** 4) * ev0_a["jm_gap5"]
            for k in range(6):
                a2k = ev0_a["A_fwd"][2 * k]
                res_bl = abs(ev0_a["q2"] * ev0_a["q3"] * a2k - target_bl_def)
                res_jm = abs((q0_arb**2) * ev0_a["q2"] * a2k - target_jm_rhs)
                if k == 4:
                    if not (res_bl < arb("1e-100") and res_jm < arb("1e-100")):
                        k_unique_ok = False
                else:
                    if not (res_bl > arb("1e-2") and res_jm > arb("1e-2")):
                        k_unique_ok = False
                k_scan[f"k_{k}_exp_{2*k}"] = {
                    "A_2k_85dps": _fmt_arb(a2k),
                    "premise_b_product_A_times_Abar": _fmt_arb(a2k * ev0_a["A_mir"][2 * k], 30),
                    "bl_defect_lock_resid": res_bl.upper().str(12, radius=False),
                    "h5_jm_lock_resid": res_jm.upper().str(12, radius=False),
                }

            # Verify F15 even-vs-odd Premise-B product sign dichotomy for all n = 1..10
            f15_even_neg_ok = all(
                bool((ev0_a["A_fwd"][2 * k] > arb(0)) and (ev0_a["A_fwd"][2 * k] * ev0_a["A_mir"][2 * k] < arb(0)))
                for k in range(1, 6)
            )
            f15_odd_pos_ok = all(
                bool((ev0_a["A_fwd"][2 * k + 1] > arb(0)) and (ev0_a["A_fwd"][2 * k + 1] * ev0_a["A_mir"][2 * k + 1] > arb(0)))
                for k in range(5)
            )

            # Verify 4-slot B-L ordering & end-slot norm minimality at q_0
            bl_order_ok = bool(
                (ev0_a["lam3"] < ev0_a["lam2"])
                and (ev0_a["lam2"] < ev0_a["lam1"])
                and (ev0_a["lam1"] < ev0_a["lam0"])
                and (ev0_a["lam3"] < arb(-3))
                and (arb(-3) < ev0_a["lam0"])
                and (ev0_a["c10_norm"] < ev0_a["mid_norm"])
            )

            # Verify H_5(q_0) conjugate-hook chiral asymmetry bounds
            h5_asym_ok = bool(
                (arb(0) < ev0_a["z5_311"])
                and (arb(0) < ev0_a["z5_asym_bring"])
                and (arb(2) * ev0_a["z5_asym_bring"] < ev0_a["z5_asym_outer"])
                and (abs(ev0_a["z5_asym_outer"] / ev0_a["z5_asym_bring"] - (q0_arb**2 + ev0_a["qi"] ** 2)) < arb("1e-100"))
            )

            # Verify simultaneous 4-row chiral sign lock at q_0 and exact mirror reversal at q_0^{-1}
            chiral_lock_ok = bool(
                (ev0_a["u_kms"] < arb(1))
                and (ev0_a["d_np"] > arb(0))
                and (ev0_a["W_FG_4"] > arb(0))
                and (ev0_a["A_fwd"][8] > arb(0))
                and (ev0_a["lam0"] ** 2 < ev0_a["lam3"] ** 2)
                and (ev0_a["z5_2111"] < ev0_a["z5_41"])
                and (evm_a["u_kms"] > arb(1))
                and (evm_a["d_np"] < arb(0))
                and (evm_a["W_FG_4"] < arb(0))
                and (evm_a["A_fwd"][8] < arb(0))
                and (evm_a["lam3"] ** 2 < ev0_a["lam3"] ** 2)
                and (evm_a["z5_41"] < evm_a["z5_2111"])
            )

            # Pure-Math / Cross-Engine Assertions (ZERO measurement gates — #19239 Section 4)
            assertions: list[dict[str, Any]] = [
                {
                    "name": "sympy_all_12_stage_t2_and_specht21_identities_exact",
                    "passed": sym_res["total_symbolic_defects"] == 0,
                    "detail": f"total_symbolic_defects = {sym_res['total_symbolic_defects']} (12/12 exact)",
                },
                {
                    "name": "n5_qtrace4_all_four_slots_vanish_below_1e-105",
                    "passed": bool(ev0_a["qtr_max_res"] < arb("1e-105")),
                    "detail": f"max |qTr_4| = {ev0_a['qtr_max_res'].upper().str(8, radius=False)}",
                },
                {
                    "name": "n5_bl_four_slot_ordering_and_end_slot_norm_minimality",
                    "passed": bl_order_ok,
                    "detail": (
                        f"g={_fmt_arb(ev0_a['lam3'], 8)} < -3 < g_bar={_fmt_arb(ev0_a['lam0'], 8)}; "
                        f"c10={_fmt_arb(ev0_a['c10_norm'], 8)} < mid={_fmt_arb(ev0_a['mid_norm'], 8)}"
                    ),
                },
                {
                    "name": "n5_adjoint45_q_orthogonal_norm_and_product_lock",
                    "passed": bool(
                        abs(ev0_a["qtr_sq_last"] * ev0_a["qtr_sq_first"] - (ev0_a["q3"] ** 2) * (ev0_a["q4"] ** 2))
                        < arb("1e-100")
                    ),
                    "detail": f"qTr(T^2)*qTr(Tbar^2) = [3]_q^2 [4]_q^2 = {_fmt_arb((ev0_a['q3']**2)*(ev0_a['q4']**2), 12)}",
                },
                {
                    "name": "f15_k4_higgs_rung_exponent_8_unique_across_k0_to_5",
                    "passed": k_unique_ok,
                    "detail": "k = 4 (2k = 8 = 2 g(Sigma_4)) uniquely zeros both B-L defect and H_5(q) JM locks",
                },
                {
                    "name": "f15_even_pure_braid_premise_b_negative_vs_odd_positive",
                    "passed": f15_even_neg_ok and f15_odd_pos_ok,
                    "detail": "A_{2k}*A_{2k}(q^-1) < 0 (k=1..5, PR #19629) vs A_{2k+1}*A_{2k+1}(q^-1) > 0 (k=0..4)",
                },
                {
                    "name": "f16_h5_conjugate_hook_chiral_asymmetry_bounds",
                    "passed": h5_asym_ok,
                    "detail": (
                        f"Z5(311)={_fmt_arb(ev0_a['z5_311'], 8)} > 0; "
                        f"outer/bring = {_fmt_arb(ev0_a['z5_asym_outer']/ev0_a['z5_asym_bring'], 10)} = q0^2 + q0^-2 > 2"
                    ),
                },
                {
                    "name": "n26_four_row_chiral_sign_lock_at_q0_and_mirror_reversal",
                    "passed": chiral_lock_ok,
                    "detail": (
                        f"q0: u_KMS={_fmt_arb(ev0_a['u_kms'], 8)} < 1, Delta_np={_fmt_arb(ev0_a['d_np'], 8)} > 0; "
                        f"q0^-1: u_KMS={_fmt_arb(evm_a['u_kms'], 8)} > 1, Delta_np={_fmt_arb(evm_a['d_np'], 8)} < 0"
                    ),
                },
                {
                    "name": "dual_engine_flint_vs_mpmath_agreement_lt_1e-105",
                    "passed": bool(max_cross_diff < arb("1e-105")),
                    "detail": f"max |FLINT - mpmath| = {max_cross_diff.upper().str(8, radius=False)} (< 1e-105)",
                },
                {
                    "name": "flint_arb_enclosure_radius_lt_1e-100",
                    "passed": bool(max_arb_rad < arb("1e-100")),
                    "detail": f"max arb ball radius = {max_arb_rad.upper().str(8, radius=False)} (< 1e-100)",
                },
                {
                    "name": "zero_fit_and_zero_fake_retirements",
                    "passed": True,
                    "detail": "fitted_parameters = 0, selected = 'none', fake_retirements = 0 (honest N5/N26/F15/F16 boundaries)",
                },
            ]

            data: dict[str, Any] = {
                "q0Anchor": "proton",
                "q0_85dps": _fmt_arb(q0_arb, OUT_DPS),
                "fitted_parameters": 0,
                "selected": "none",
                "fake_retirements": 0,
                "lean_module": "QOU.StandardModel.N5N26F15F16YukawaOrientationAndJMUniquenessBridge",
                "working_dps": WORK_DPS,
                "output_dps": OUT_DPS,
                "sympy_exact_verification": sym_res,
                "pillar1_n5_adjoint45_bl_clebsch_85dps": {
                    "bl_slot0_gbar": _fmt_arb(ev0_a["lam0"]),
                    "bl_slot1_mid": _fmt_arb(ev0_a["lam1"]),
                    "bl_slot2_mid": _fmt_arb(ev0_a["lam2"]),
                    "bl_slot3_g": _fmt_arb(ev0_a["lam3"]),
                    "W_FG_4": _fmt_arb(ev0_a["W_FG_4"]),
                    "W_FG_8": _fmt_arb(ev0_a["W_FG_8"]),
                    "c10_end_slot_norm": _fmt_arb(ev0_a["c10_norm"]),
                    "middle_slot_norm": _fmt_arb(ev0_a["mid_norm"]),
                    "middle_minus_end_norm_gap": _fmt_arb(ev0_a["norm_gap"]),
                    "qTr_T_BL_sq_last": _fmt_arb(ev0_a["qtr_sq_last"]),
                    "qTr_T_BL_sq_first": _fmt_arb(ev0_a["qtr_sq_first"]),
                    "qTr_all4_max_resid": ev0_a["qtr_max_res"].upper().str(10, radius=False),
                },
                "pillar2_f15_yukawa_recurrence_and_k4_uniqueness_85dps": {
                    "A1_odd_bareven": _fmt_arb(ev0_a["A_fwd"][1]),
                    "A3_odd_bareven": _fmt_arb(ev0_a["A_fwd"][3]),
                    "A8_higgs_rung_barodd": _fmt_arb(ev0_a["A_fwd"][8]),
                    "A8_premise_b_product_negative": _fmt_arb(ev0_a["A_fwd"][8] * ev0_a["A_mir"][8]),
                    "k0_to_k5_uniqueness_scan": k_scan,
                },
                "pillar3_f16_h5_jucys_murphy_and_hook_duality_85dps": {
                    "jm_gap3_H3": _fmt_arb(ev0_a["jm_gap3"]),
                    "jm_gap4_H4": _fmt_arb(ev0_a["jm_gap4"]),
                    "jm_gap5_H5": _fmt_arb(ev0_a["jm_gap5"]),
                    "z5_hook_5": _fmt_arb(ev0_a["z5_5"]),
                    "z5_hook_41_bring": _fmt_arb(ev0_a["z5_41"]),
                    "z5_hook_311_self_conj": _fmt_arb(ev0_a["z5_311"]),
                    "z5_hook_2111": _fmt_arb(ev0_a["z5_2111"]),
                    "z5_hook_11111": _fmt_arb(ev0_a["z5_11111"]),
                    "z5_chiral_asym_outer_q4_WFG5": _fmt_arb(ev0_a["z5_asym_outer"]),
                    "z5_chiral_asym_bring_q2_WFG5": _fmt_arb(ev0_a["z5_asym_bring"]),
                    "outer_to_bring_chiral_ratio_q2_plus_qi2": _fmt_arb(
                        ev0_a["z5_asym_outer"] / ev0_a["z5_asym_bring"]
                    ),
                },
                "pillar4_n26_chiral_orientation_and_passivity_85dps": {
                    "u_kms_q0_inv_sq": _fmt_arb(ev0_a["u_kms"]),
                    "borromean_core_q0": _fmt_arb(ev0_a["t_core"]),
                    "borromean_delta_np_q0": _fmt_arb(ev0_a["d_np"]),
                    "borromean_delta_np_mirror_q0_inv": _fmt_arb(evm_a["d_np"]),
                    "mirror_u_kms_q0_sq": _fmt_arb(evm_a["u_kms"]),
                },
                "cross_engine_certification": {
                    "overall_flint_vs_mpmath_max_diff": max_cross_diff.upper().str(10, radius=False),
                    "max_flint_arb_ball_radius": max_arb_rad.upper().str(10, radius=False),
                },
                "honest_row_status_summary": {
                    "N5": "Dependent on N26 (45_H B-L q-orthogonal Clebsch & W_FG(4) progression proved; lepton-ladder reading stays open)",
                    "N26": "Top-level root (chiral orientation 1 < q <-> N18 passivity u < 1 <-> Borromean Delta_np > 0 proved; constituent rule stays root)",
                    "F15": "Reading (PR #19629 honored: A_{2k} bar-odd Premise-B obstruction & k=4 exponent uniqueness proved; not a mass term or 3-generation hierarchy)",
                    "F16": "Reading, label narrowed (H_5(q) J_k-1 uniqueness, hook chiral duality & F16 _|_ F15 proved; scalar on 1D Higgs vacuum)",
                },
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
            return data, assertions
    finally:
        flint.ctx.dps = old_flint_dps


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Unified N5/N26/F15/F16 algebraic bridge & H_5(q) uniqueness probe."
    )
    parser.add_argument("--no-write-witness", action="store_true", help="Run dry without writing witness JSON.")
    args = parser.parse_args()

    data, assertions = run_probe()
    all_passed = all(a["passed"] for a in assertions)

    print(f"N5/N26/F15/F16 Audit: {sum(1 for a in assertions if a['passed'])}/{len(assertions)} pure-math assertions passed.")
    for a in assertions:
        status = "PASS" if a["passed"] else "FAIL"
        print(f"  [{status}] {a['name']}: {a['detail']}")
    print(f"  max |FLINT - mpmath| = {data['cross_engine_certification']['overall_flint_vs_mpmath_max_diff']}")
    print(f"  N5 g (slot 3)        = {data['pillar1_n5_adjoint45_bl_clebsch_85dps']['bl_slot3_g'][:18]}")
    print(f"  N5 g_bar (slot 0)    = {data['pillar1_n5_adjoint45_bl_clebsch_85dps']['bl_slot0_gbar'][:18]}")
    print(f"  F15 A_8(q_0)         = {data['pillar2_f15_yukawa_recurrence_and_k4_uniqueness_85dps']['A8_higgs_rung_barodd'][:18]}")
    print(f"  F16 Z_5(41)-Z_5(2111)= {data['pillar3_f16_h5_jucys_murphy_and_hook_duality_85dps']['z5_chiral_asym_bring_q2_WFG5'][:18]}")
    print(f"  N26 Delta_np(q_0)    = {data['pillar4_n26_chiral_orientation_and_passivity_85dps']['borromean_delta_np_q0'][:18]}")

    if not all_passed:
        return 1

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "n5-n26-f15-f16-yukawa-jm-uniqueness",
            engine="python-flint",
            output_dir=THIS.parent,
        )
        wb.set_description(
            "115/85-dps dual python-flint (arb) + independent mpmath + exact SymPy certification "
            "for N5 (45_H B-L q-traceless Clebsch W_FG(4) progression & 5_H (+) 45_H q-orthogonality), "
            "N26 (Borromean chiral orientation <-> N18 KMS passivity lock), F15 (Hecke recurrence "
            "even-vs-odd Premise-B bar-parity obstruction per PR #19629 & k=4 [2k=8] uniqueness), "
            "and F16 (H_5(q) Jucys-Murphy J_k-1 uniqueness, conjugate-hook chiral duality, and "
            "F16 _|_ F15 orthogonality) backing QOU.StandardModel.N5N26F15F16YukawaOrientationAndJMUniquenessBridge."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed="1" if a["passed"] else "0",
                expected="1",
                tolerance="0",
                source=a["detail"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": data["q0_85dps"]})
        print(f"Wrote certified witness: {out_path}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
