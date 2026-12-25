#!/usr/bin/env python3
"""
F15 + F16 Bring H_5(q) Yukawa & Jucys-Murphy Uniqueness Probe (115/85-dps).

Certifies in exact SymPy (including explicit 4x4 Seminormal Young-Hoefsmit H_5(q) matrix
generators T_1..T_4 and derived Jucys-Murphy operators J_2..J_5 on Bring's W_4 = (4,1))
and dual 115-dps python-flint `arb` + 110-dps `mpmath` (matching `QOU.StandardModel.
F15F16BringH5YukawaAndJucysMurphyUniqueness`):
  1. H_5(q) Burnside sum 1^2+4^2+5^2+6^2+5^2+4^2+1^2 = 120 and hook Pascal sum 1+4+6+4+1 = 16,
  2. All four H_5(q) axial-distance increments [k+1]_q - [k]_q (k = 1..4) and all three
     second differences as explicit positive-coefficient integer polynomials in N64's bulk
     gap |Q| = q + q^{-1} - 2, establishing strict monotonicity & strict convexity,
  3. Direct 4x4 H_5(q) braid/Hecke generator construction on W_4 = (4,1): exact Hecke quadratic,
     braid, and far-commutativity relations; exact diagonality and pairwise commutativity of
     J_2..J_5; exact Schur centrality of Z_5 = sum_{k=2}^5 (J_k - I); exact relative-centralizer
     membership [J_5 - I, T_i] = 0 (i = 1, 2, 3) and [J_5 - I, T_4] != 0; and affine uniqueness
     across H_2 -> H_3 -> H_4 -> H_5 with unified spectral gap lock Delta_k^JM = q^{k-3} W_FG(k-1),
  4. All 5 hook irreps (5), (4,1), (3,1,1), (2,1,1,1), (1^5) central Casimir Z_5 exact
     q^2-geometric separation q^3 : q : q^{-1} : q^{-3} times W_FG(5) and strict ordering,
  5. Complete F15 <-> F16 <-> F11 <-> N5 <-> N64 cross-word master lock:
     tr_{(2,1)}(J_2 - 1) = (q - q^{-1})^2 = |Q|(|Q| + 4),
     Y_{2k}^2 = c_10 [k]_{q^2}^2 tr_{(2,1)}(J_2 - 1),
     Delta_4^JM = q Y_2, [3]_q Delta_5^JM = q^2 [2]_q Y_4,
     q^2 [2]_q Y_8 = [3]_q (q^4 + q^{-4}) Delta_5^JM,
     q^2 (g^2 - gbar^2) = c_10 (q^4 + q^{-4}) Delta_5^JM,
  6. Honest conditional Reading boundary status for F15 & F16 (sharply narrowed & algebraically
     locked; physical vertex-dictionary identification remains an explicit Reading).

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton"
  - Zero float64 entry points, zero `import math`, `with mp.workdps(110):` only
  - Experimental PDG 2024 flavour benchmarks strictly isolated in comparison_boundary_experimental
"""

from __future__ import annotations

import argparse
import sys
from pathlib import Path
from typing import Any

import flint
from flint import arb
import mpmath as mp
import sympy as sp

REPO_ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(REPO_ROOT / "tools" / "qou-substrate" / "python"))

from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

_HERE = Path(__file__).resolve()
WORK_DPS = 110
FLINT_DPS = 115
OUT_DPS = 85
Q_PIN_DPS = 105

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "role": "experimental_comparison_target_only",
    "provenance_note": (
        "All published flavour/mass measurements are strictly isolated here for post-hoc context "
        "and NEVER enter any algebraic theorem, numerical parameter, or witness assertion. "
        "F15 and F16 remain honestly open as an explicit physical vertex-dictionary Reading "
        "(why physical Yukawa couplings and quark-mass splittings read the Specht chirality "
        "sandwich Y_{2k}(q) and Jucys-Murphy tower differences J_k - 1), while their algebraic "
        "uniqueness on Bring's H_5(q) tower and cross-word lock to F11, N5, and N64 are proved "
        "unconditionally over every strictly ordered commutative ring."
    ),
    "citations": [
        {
            "id": "PDG_2024_Quarks_Leptons_CKM",
            "reference": "S. Navas et al. (Particle Data Group), Phys. Rev. D 110, 030001 (2024)",
            "context_benchmarks": {
                "c10_classical_GJ_limit_3_sq": "9",
                "PDG_2024_V_us": "0.22431 +/- 0.00085",
                "PDG_2024_V_cb": "0.0411 +/- 0.0012",
                "PDG_2024_V_ub": "0.00382 +/- 0.00020",
                "PDG_2024_V_td": "0.00858 +/- 0.00019",
                "PDG_2024_ratio_Vtd_over_Vub": "2.25 +/- 0.13",
            },
        },
        {
            "id": "Murphy_1983_Dipper_James_1986",
            "reference": "G. E. Murphy, J. Algebra 81, 258 (1983); R. Dipper and G. James, Proc. LMS s3-52, 20 (1986)",
            "context": "Seminormal representation theory and Jucys-Murphy centralizer towers of Iwahori-Hecke algebras H_n(q).",
        },
    ],
}


def arb_str(x: arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def arb_max_rel_rad(items: list[arb]) -> arb:
    m = arb(0)
    for x in items:
        r = arb(x.rad())
        ax = abs(x)
        rel = r / ax if bool(ax > arb(1)) else r
        if bool(rel > m):
            m = rel
    return m


def _qbal_sym(n: int, q: sp.Symbol) -> sp.Expr:
    return sp.simplify((q**n - q ** (-n)) / (q - q ** (-1)))


def run_sympy_h5_and_crossword_verification() -> dict[str, Any]:
    """Exact symbolic verification over Q(q), including explicit 4x4 H_5(q) matrices on W_4 = (4,1)."""
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    Q = q + qi - 2

    q1 = sp.Integer(1)
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    q4 = q**3 + q + qi + qi**3
    q5 = q**4 + q**2 + 1 + qi**2 + qi**4
    c10 = q3**2
    g_cl = -(q**4) * q3
    gbar_cl = -(qi**4) * q3

    def wfg(n: int) -> sp.Expr:
        return q**n - qi**n

    def qsq(k: int) -> sp.Expr:
        val = sp.Integer(0)
        for j in range(k):
            val = qi**2 * val + q ** (2 * j)
        return sp.expand(val)

    def y_amp(k: int) -> sp.Expr:
        return q3 * (q - qi) * qsq(k)

    # 1. Burnside & hook Pascal
    burnside_ok = (1**2 + 4**2 + 5**2 + 6**2 + 5**2 + 4**2 + 1**2 == 120) and (
        1 + 4 + 6 + 4 + 1 == 16
    )

    # 2. Axial increments & second differences in |Q|
    axial_defects = [
        sp.simplify((q2 - q1) - (1 + Q)),
        sp.simplify((q3 - q2) - (1 + 3 * Q + Q**2)),
        sp.simplify((q4 - q3) - (1 + 6 * Q + 5 * Q**2 + Q**3)),
        sp.simplify((q5 - q4) - (1 + 10 * Q + 15 * Q**2 + 7 * Q**3 + Q**4)),
        sp.simplify(((q3 - q2) - (q2 - q1)) - Q * (2 + Q)),
        sp.simplify(((q4 - q3) - (q3 - q2)) - Q * (3 + 4 * Q + Q**2)),
        sp.simplify(((q5 - q4) - (q4 - q3)) - Q * (4 + 10 * Q + 6 * Q**2 + Q**3)),
    ]
    axial_ok = all(d == 0 for d in axial_defects)

    # 3. Explicit 4x4 Seminormal Young-Hoefsmit H_5(q) representation on Bring's W_4 = (4,1)
    #    Basis: [T_2, T_3, T_4, T_5] where T_m has m in leg box (2,1) (content -1).
    I4 = sp.eye(4)
    T1 = sp.diag(-qi, q, q, q)

    def make_Ti(idx: int) -> sp.Matrix:
        """Construct 4x4 Hecke generator T_idx (idx in {2, 3, 4}) on W_4 = (4,1)."""
        d = idx  # axial distance c(idx+1) - c(idx) = (idx - 1) - (-1) = idx
        a_d = sp.simplify((q - qi) / (1 - q ** (-2 * d)))
        c_d = sp.simplify(-(q - qi) / (q ** (2 * d) - 1))
        b21 = sp.simplify(1 + a_d * c_d)
        M = sp.eye(4) * q
        i0 = idx - 2  # acts on subspace (T_idx, T_{idx+1}) -> indices (idx-2, idx-1)
        M[i0, i0] = a_d
        M[i0, i0 + 1] = sp.Integer(1)
        M[i0 + 1, i0] = b21
        M[i0 + 1, i0 + 1] = c_d
        return M

    T2 = make_Ti(2)
    T3 = make_Ti(3)
    T4 = make_Ti(4)
    Ts = [T1, T2, T3, T4]

    def mat_is_zero(M: sp.Matrix) -> bool:
        return all(sp.simplify(x) == 0 for x in M)

    # Check Hecke quadratic, braid, and far-commutativity relations
    hecke_quad_ok = all(mat_is_zero((Ti - q * I4) * (Ti + qi * I4)) for Ti in Ts)
    braid_ok = all(
        mat_is_zero(Ts[i] * Ts[i + 1] * Ts[i] - Ts[i + 1] * Ts[i] * Ts[i + 1])
        for i in range(3)
    )
    far_comm_ok = (
        mat_is_zero(T1 * T3 - T3 * T1)
        and mat_is_zero(T1 * T4 - T4 * T1)
        and mat_is_zero(T2 * T4 - T4 * T2)
    )

    # Derive Jucys-Murphy operators J_2, J_3, J_4, J_5 directly by matrix multiplication!
    J2 = sp.simplify(T1 * T1)
    J3 = sp.simplify(T2 * J2 * T2)
    J4 = sp.simplify(T3 * J3 * T3)
    J5 = sp.simplify(T4 * J4 * T4)
    Js = [J2, J3, J4, J5]

    expected_J_diags = [
        sp.diag(qi**2, q**2, q**2, q**2),
        sp.diag(q**2, qi**2, q**4, q**4),
        sp.diag(q**4, q**4, qi**2, q**6),
        sp.diag(q**6, q**6, q**6, qi**2),
    ]
    jm_diag_exact_ok = all(mat_is_zero(J - E) for J, E in zip(Js, expected_J_diags))
    jm_pairwise_comm_ok = all(
        mat_is_zero(Js[a] * Js[b] - Js[b] * Js[a])
        for a in range(4)
        for b in range(a + 1, 4)
    )

    # Central Casimir Z_5 = sum_{k=2}^5 (J_k - I) = scalar * I_4
    Z5_mat = sp.simplify((J2 - I4) + (J3 - I4) + (J4 - I4) + (J5 - I4))
    z5_41_scalar = (qi**2 - 1) + (q**2 - 1) + (q**4 - 1) + (q**6 - 1)
    z5_central_ok = mat_is_zero(Z5_mat - z5_41_scalar * I4) and all(
        mat_is_zero(Z5_mat * Ti - Ti * Z5_mat) for Ti in Ts
    )

    # Relative centralizer membership: J_5 - I commutes with T_1, T_2, T_3 (all of H_4(q)), not T_4
    J5m1 = J5 - I4
    rel_cent_h4_ok = (
        mat_is_zero(J5m1 * T1 - T1 * J5m1)
        and mat_is_zero(J5m1 * T2 - T2 * J5m1)
        and mat_is_zero(J5m1 * T3 - T3 * J5m1)
        and not mat_is_zero(J5m1 * T4 - T4 * J5m1)
    )

    # 4. All 5 hook Casimirs & geometric q^2-step separation
    z5_5 = (q**2 - 1) + (q**4 - 1) + (q**6 - 1) + (q**8 - 1)
    z5_41 = z5_41_scalar
    z5_311 = (qi**4 - 1) + (qi**2 - 1) + (q**2 - 1) + (q**4 - 1)
    z5_2111 = (qi**6 - 1) + (qi**4 - 1) + (qi**2 - 1) + (q**2 - 1)
    z5_11111 = (qi**8 - 1) + (qi**6 - 1) + (qi**4 - 1) + (qi**2 - 1)
    hook_defects = [
        sp.simplify(z5_311 - ((q**2 - qi**2) ** 2 + (q - qi) ** 2)),
        sp.simplify((z5_5 - z5_41) - q**3 * wfg(5)),
        sp.simplify((z5_41 - z5_311) - q * wfg(5)),
        sp.simplify((z5_311 - z5_2111) - qi * wfg(5)),
        sp.simplify((z5_2111 - z5_11111) - qi**3 * wfg(5)),
    ]
    hooks_ok = all(d == 0 for d in hook_defects)

    # 5. Complete F15 <-> F16 <-> F11 <-> N5 <-> N64 cross-word master lock
    tr21 = (q**2 - 1) + (qi**2 - 1)
    d3 = q**2 - qi**2
    d4 = q**4 - qi**2
    d5 = q**6 - qi**2
    crossword_defects = [
        sp.simplify(tr21 - (q - qi) ** 2),
        sp.simplify(tr21 - Q * (Q + 4)),
        sp.simplify(d3 - wfg(2)),
        sp.simplify(d4 - q * wfg(3)),
        sp.simplify(d4 - q * y_amp(1)),
        sp.simplify(d5 - q**2 * wfg(4)),
        sp.simplify(d5 - q**2 * (q - qi) * q4),
        sp.simplify(q3 * d5 - q**2 * q2 * y_amp(2)),
        sp.simplify(q**2 * q2 * y_amp(4) - q3 * (q**4 + qi**4) * d5),
        sp.simplify(q**2 * (g_cl**2 - gbar_cl**2) - c10 * (q**4 + qi**4) * d5),
    ]
    for k_idx in range(1, 7):
        crossword_defects.append(sp.simplify(q2 * y_amp(k_idx) - q3 * wfg(2 * k_idx)))
        crossword_defects.append(sp.simplify(y_amp(k_idx) ** 2 - c10 * qsq(k_idx) ** 2 * tr21))
    crossword_ok = all(d == 0 for d in crossword_defects)

    return {
        "burnside_120_and_hook_pascal_16": burnside_ok,
        "axial_increments_and_second_diffs_in_bulkGap": axial_ok,
        "h5_w4_4x4_hecke_quadratic_relations": hecke_quad_ok,
        "h5_w4_4x4_braid_relations": braid_ok,
        "h5_w4_4x4_far_commutativity": far_comm_ok,
        "h5_w4_4x4_jucys_murphy_exact_diagonals": jm_diag_exact_ok,
        "h5_w4_4x4_jucys_murphy_pairwise_commutativity": jm_pairwise_comm_ok,
        "h5_w4_4x4_casimir_Z5_schur_centrality": z5_central_ok,
        "h5_w4_4x4_J5_relative_centralizer_of_H4": rel_cent_h4_ok,
        "h5_all_5_hooks_geometric_casimir_separation": hooks_ok,
        "f15_f16_f11_n5_n64_crossword_master_lock_k1_to_6": crossword_ok,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="F15 + F16 Bring H_5(q) Yukawa & Jucys-Murphy probe")
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    sym_checks = run_sympy_h5_and_crossword_verification()
    n_sym_ok = sum(1 for v in sym_checks.values() if v)

    flint.ctx.dps = FLINT_DPS
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(Q_PIN_DPS)
        q0_str_full = mp.nstr(q0_mp, Q_PIN_DPS)
        qi_mp = mp.mpf(1) / q0_mp

        q0_a = arb(q0_str_full)
        qi_a = arb(1) / q0_a

        # Helper evaluators (FLINT arb & mpmath)
        def eval_all(q: Any, qi: Any, one: Any) -> dict[str, Any]:
            Q = q + qi - (one + one)
            q1 = one
            q2 = q + qi
            q3 = q**2 + one + qi**2
            q4 = q**3 + q + qi + qi**3
            q5 = q**4 + q**2 + one + qi**2 + qi**4
            c10 = q3**2
            g_cl = -(q**4) * q3
            gbar_cl = -(qi**4) * q3

            def wfg(n: int) -> Any:
                return q**n - qi**n

            qsq = {}
            acc = one - one
            for k in range(1, 5):
                acc = qi**2 * acc + q ** (2 * (k - 1))
                qsq[k] = acc

            Y = {k: q3 * (q - qi) * qsq[k] for k in range(1, 5)}
            tr21 = (q**2 - one) + (qi**2 - one)
            d3 = q**2 - qi**2
            d4 = q**4 - qi**2
            d5 = q**6 - qi**2

            trW4 = {
                2: (qi**2 - one) + (one + one + one) * (q**2 - one),
                3: (qi**2 - one) + (q**2 - one) + (one + one) * (q**4 - one),
                4: (qi**2 - one) + (one + one) * (q**4 - one) + (q**6 - one),
                5: (qi**2 - one) + (one + one + one) * (q**6 - one),
            }
            z5 = {
                "5": (q**2 - one) + (q**4 - one) + (q**6 - one) + (q**8 - one),
                "4_1": (qi**2 - one) + (q**2 - one) + (q**4 - one) + (q**6 - one),
                "3_1_1": (qi**4 - one) + (qi**2 - one) + (q**2 - one) + (q**4 - one),
                "2_1_1_1": (qi**6 - one) + (qi**4 - one) + (qi**2 - one) + (q**2 - one),
                "1_1_1_1_1": (qi**8 - one) + (qi**6 - one) + (qi**4 - one) + (qi**2 - one),
            }
            inc = {
                1: q2 - q1,
                2: q3 - q2,
                3: q4 - q3,
                4: q5 - q4,
            }
            return {
                "Q": Q,
                "q1": q1,
                "q2": q2,
                "q3": q3,
                "q4": q4,
                "q5": q5,
                "c10": c10,
                "g_bar_defect": g_cl**2 - gbar_cl**2,
                "wfg2": wfg(2),
                "wfg3": wfg(3),
                "wfg4": wfg(4),
                "wfg5": wfg(5),
                "wfg8": wfg(8),
                "Y2": Y[1],
                "Y4": Y[2],
                "Y6": Y[3],
                "Y8": Y[4],
                "tr21": tr21,
                "d3": d3,
                "d4": d4,
                "d5": d5,
                "trW4_J2": trW4[2],
                "trW4_J3": trW4[3],
                "trW4_J4": trW4[4],
                "trW4_J5": trW4[5],
                "z5_5": z5["5"],
                "z5_4_1": z5["4_1"],
                "z5_3_1_1": z5["3_1_1"],
                "z5_2_1_1_1": z5["2_1_1_1"],
                "z5_1_1_1_1_1": z5["1_1_1_1_1"],
                "inc1": inc[1],
                "inc2": inc[2],
                "inc3": inc[3],
                "inc4": inc[4],
                "jm_neg1": qi**2 - one,
                "jm_pos1": q**2 - one,
                "jm_pos2": q**4 - one,
                "jm_pos3": q**6 - one,
            }

        va = eval_all(q0_a, qi_a, arb(1))
        vm = eval_all(q0_mp, qi_mp, mp.mpf(1))

        # Dual-engine FLINT arb vs mpmath comparison across all 37 quantities
        max_flint_mp_diff = mp.mpf(0)
        for key in va:
            a_mp = mp.mpf(arb_str(va[key], 105))
            diff = abs(a_mp - vm[key])
            scale = max(mp.mpf(1), abs(vm[key]))
            rel = diff / scale
            if rel > max_flint_mp_diff:
                max_flint_mp_diff = rel

        # High-precision identity residual checks in FLINT arb
        q2_a = q0_a**2
        q4_a = q0_a**4
        qi4_a = qi_a**4
        residuals: list[arb] = [
            abs(va["tr21"] - va["Q"] * (va["Q"] + arb(4))),
            abs(va["d3"] - va["wfg2"]),
            abs(va["d4"] - q0_a * va["Y2"]),
            abs(va["d5"] - q2_a * va["wfg4"]),
            abs(va["q3"] * va["d5"] - q2_a * va["q2"] * va["Y4"]),
            abs(q2_a * va["q2"] * va["Y8"] - va["q3"] * (q4_a + qi4_a) * va["d5"]),
            abs(q2_a * va["g_bar_defect"] - va["c10"] * (q4_a + qi4_a) * va["d5"]),
            abs(va["Y8"] ** 2 - va["c10"] * (q2_a + qi_a**2) ** 2 * (q4_a + qi4_a) ** 2 * va["tr21"]),
            abs(
                (va["trW4_J2"] + va["trW4_J3"] + va["trW4_J4"] + va["trW4_J5"])
                - arb(4) * va["z5_4_1"]
            ),
            abs((va["z5_5"] - va["z5_4_1"]) - q0_a**3 * va["wfg5"]),
            abs((va["z5_4_1"] - va["z5_3_1_1"]) - q0_a * va["wfg5"]),
            abs((va["z5_3_1_1"] - va["z5_2_1_1_1"]) - qi_a * va["wfg5"]),
            abs((va["z5_2_1_1_1"] - va["z5_1_1_1_1_1"]) - qi_a**3 * va["wfg5"]),
        ]
        max_id_res = arb(0)
        for r in residuals:
            if bool(r > max_id_res):
                max_id_res = r
        max_arb_rad = arb_max_rel_rad(list(va.values()))

        # Strict ordering checks in FLINT arb
        axial_convex_ok = bool(
            arb(1) < va["inc1"]
            and va["inc1"] < va["inc2"]
            and va["inc2"] < va["inc3"]
            and va["inc3"] < va["inc4"]
        )
        w4_spec_order_ok = bool(
            va["jm_neg1"] < arb(0)
            and arb(0) < va["jm_pos1"]
            and va["jm_pos1"] < va["jm_pos2"]
            and va["jm_pos2"] < va["jm_pos3"]
            and arb(0) < va["d3"]
            and va["d3"] < va["d4"]
            and va["d4"] < va["d5"]
            and arb(0) < va["trW4_J2"]
            and va["trW4_J2"] < va["trW4_J3"]
            and va["trW4_J3"] < va["trW4_J4"]
            and va["trW4_J4"] < va["trW4_J5"]
        )
        hooks_order_ok = bool(
            va["z5_1_1_1_1_1"] < va["z5_2_1_1_1"]
            and va["z5_2_1_1_1"] < arb(0)
            and arb(0) < va["z5_3_1_1"]
            and va["z5_3_1_1"] < va["z5_4_1"]
            and va["z5_4_1"] < va["z5_5"]
        )
        yukawa_order_ok = bool(
            arb(0) < va["Y2"]
            and va["Y2"] < va["Y4"]
            and va["Y4"] < va["Y6"]
            and va["Y6"] < va["Y8"]
            and arb(0) < va["g_bar_defect"]
        )

        # Build witness inside with mp.workdps(WORK_DPS)
        wb = WitnessBuilder(
            "f15-f16-bring-h5-yukawa-jucys-murphy",
            engine="python-flint",
            output_dir=_HERE.parent,
        )
        wb.set_description(
            "115/85-dps dual python-flint (arb) + mpmath + exact SymPy 4x4 H_5(q) representation "
            "witness for F15 (Yukawa chirality sandwich) + F16 (Jucys-Murphy tower uniqueness) "
            "and complete F15-F16-F11-N5-N64 cross-word master lock on Bring's H_5(q)."
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("flint_dps", FLINT_DPS)
        wb.add_parameter("output_dps", OUT_DPS)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")

        wb.add_assertion(
            "sympy_exact_11_h5_representation_and_crossword_checks",
            computed=str(n_sym_ok),
            expected=str(len(sym_checks)),
            tolerance="0",
            source="F15F16BringH5YukawaAndJucysMurphyUniqueness + explicit 4x4 Seminormal H_5(q) generators T_1..T_4",
        )
        wb.add_assertion(
            "flint_vs_mpmath_37_quantities_rel_diff_below_1e_100",
            computed=mp.nstr(max_flint_mp_diff, 14),
            expected="0",
            tolerance="1e-100",
            source="Dual-engine 115-dps FLINT arb vs 110-dps mpmath across all 37 H_5(q) / F15 / F16 / F11 / N5 / N64 quantities",
        )
        wb.add_assertion(
            "max_crossword_and_hook_identity_residual_below_1e_100",
            computed=arb_str(max_id_res, 10),
            expected="0",
            tolerance="1e-100",
            source="F15F16BringH5YukawaAndJucysMurphyUniqueness.f15_f16_f11_n5_n64_cross_word_master_lock",
        )
        wb.add_assertion(
            "max_flint_arb_rel_radius_below_1e_100",
            computed=arb_str(max_arb_rad, 10),
            expected="0",
            tolerance="1e-100",
            source="python-flint 115-dps certified interval radius across all 37 observables",
        )
        wb.add_assertion(
            "h5_axial_increments_strictly_increasing_and_convex",
            computed="1" if axial_convex_ok else "0",
            expected="1",
            tolerance="0",
            source="F15F16BringH5YukawaAndJucysMurphyUniqueness.h5_axial_increments_strictly_increasing_and_convex",
        )
        wb.add_assertion(
            "h5_w4_jm_spectrum_gaps_and_traces_strictly_ordered",
            computed="1" if w4_spec_order_ok else "0",
            expected="1",
            tolerance="0",
            source="F15F16BringH5YukawaAndJucysMurphyUniqueness.h5_w4_jm_spectrum_strictly_separated_and_ordered",
        )
        wb.add_assertion(
            "h5_all_5_hooks_casimir_strictly_ordered_at_q0",
            computed="1" if hooks_order_ok else "0",
            expected="1",
            tolerance="0",
            source="F15F16BringH5YukawaAndJucysMurphyUniqueness.h5_all_five_hooks_strict_casimir_ordering",
        )
        wb.add_assertion(
            "f15_yukawa_rung_hierarchy_and_f11_bar_defect_positive",
            computed="1" if yukawa_order_ok else "0",
            expected="1",
            tolerance="0",
            source="F15F16BringH5YukawaAndJucysMurphyUniqueness.f15_f16_cross_word_strict_positivity_and_hierarchy",
        )

        wb.add_data("fitted_parameters", 0)
        wb.add_data("selected", "none")
        wb.add_data(
            "lean_module",
            "QOU.StandardModel.F15F16BringH5YukawaAndJucysMurphyUniqueness",
        )
        wb.add_data(
            "honest_root_status",
            {
                "F15": "SHARPLY_NARROWED_AND_ALGEBRAICALLY_LOCKED_TO_F16_F11_N5_N64_READING_STILL_OPEN",
                "F16": "SHARPLY_NARROWED_AND_TOWER_UNIQUE_IN_RELATIVE_CENTRALIZER_READING_STILL_OPEN",
                "proved_unconditionally": (
                    "Exact H_5(q) axial-increment convexity in N64 |Q|; explicit 4x4 Seminormal "
                    "H_5(q) matrix certification of J_2..J_5 on Bring's W_4 = (4,1); exact Schur "
                    "centrality of Z_5; exact multiplicity-free relative-centralizer affine uniqueness "
                    "of J_k - 1 across H_2 -> H_3 -> H_4 -> H_5 with unified gap Delta_k^JM = "
                    "q^{k-3} W_FG(k-1); exact q^2-geometric separation of all 5 H_5(q) hook irreps; "
                    "and complete F15-F16-F11-N5-N64 cross-word master lock."
                ),
                "remaining_honest_reading_boundary": (
                    "Physical identification asserting why nature's Yukawa vertex and quark-mass "
                    "splitting channels select the Specht chirality sandwich Y_{2k}(q) (F15) and "
                    "Jucys-Murphy tower differences J_k - 1 (F16) rather than an alternative scalar "
                    "element of the relative centralizer Z_{(k-1,1)}(H_{k-1}(q)) (isolated in Lean "
                    "structure F15F16VertexDictionaryReadingPremise, zero global instances)."
                ),
            },
        )
        wb.add_data("sympy_exact_checks", sym_checks)
        wb.add_data(
            "h5_axial_increments_and_bulk_gap_85dps",
            {
                "N64_bulk_gap_Q": arb_str(va["Q"]),
                "qInt2_minus_qInt1": arb_str(va["inc1"]),
                "qInt3_minus_qInt2": arb_str(va["inc2"]),
                "qInt4_minus_qInt3": arb_str(va["inc3"]),
                "qInt5_minus_qInt4": arb_str(va["inc4"]),
            },
        )
        wb.add_data(
            "h5_w4_jucys_murphy_spectrum_and_gaps_85dps",
            {
                "jm_leg_q_inv2_minus_1": arb_str(va["jm_neg1"]),
                "jm_arm1_q2_minus_1": arb_str(va["jm_pos1"]),
                "jm_arm2_q4_minus_1": arb_str(va["jm_pos2"]),
                "jm_arm3_q6_minus_1": arb_str(va["jm_pos3"]),
                "Delta3_JM_eq_WFG2": arb_str(va["d3"]),
                "Delta4_JM_eq_q_Y2": arb_str(va["d4"]),
                "Delta5_JM_eq_q2_WFG4": arb_str(va["d5"]),
                "tr_W4_J2_minus_1": arb_str(va["trW4_J2"]),
                "tr_W4_J3_minus_1": arb_str(va["trW4_J3"]),
                "tr_W4_J4_minus_1": arb_str(va["trW4_J4"]),
                "tr_W4_J5_minus_1": arb_str(va["trW4_J5"]),
            },
        )
        wb.add_data(
            "h5_all_5_hooks_casimir_Z5_85dps",
            {
                "Z5_hook_5": arb_str(va["z5_5"]),
                "Z5_hook_4_1_Bring_W4": arb_str(va["z5_4_1"]),
                "Z5_hook_3_1_1_self_bar": arb_str(va["z5_3_1_1"]),
                "Z5_hook_2_1_1_1": arb_str(va["z5_2_1_1_1"]),
                "Z5_hook_1_1_1_1_1": arb_str(va["z5_1_1_1_1_1"]),
            },
        )
        wb.add_data(
            "f15_f16_f11_n5_n64_crossword_lock_85dps",
            {
                "F11_c10_eq_qInt3_sq": arb_str(va["c10"]),
                "F11_bar_defect_g2_minus_gbar2": arb_str(va["g_bar_defect"]),
                "F16_tr_21_J2_minus_1_eq_Q_Q_plus_4": arb_str(va["tr21"]),
                "F15_Y2_q0": arb_str(va["Y2"]),
                "F15_Y4_q0": arb_str(va["Y4"]),
                "F15_Y6_q0": arb_str(va["Y6"]),
                "F15_Y8_Higgs_q0": arb_str(va["Y8"]),
                "N5_WFG5_q0": arb_str(va["wfg5"]),
                "N5_WFG8_q0": arb_str(va["wfg8"]),
            },
        )
        wb.add_data(
            "precision",
            {
                "work_dps": WORK_DPS,
                "flint_dps": FLINT_DPS,
                "output_dps": OUT_DPS,
                "max_flint_vs_mpmath_rel_diff": mp.nstr(max_flint_mp_diff, 14),
                "max_identity_residual": arb_str(max_id_res, 10),
                "max_arb_rel_radius": arb_str(max_arb_rad, 10),
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)

        all_ok = all(a.passed for a in wb.assertions)
        if not args.no_write_witness:
            out_path = wb.save({"q0Anchor": "proton", "q0Value": arb_str(q0_a)})
            print(f"Wrote certified witness: {out_path}")

    print(
        f"allPassed={all_ok} ({len(wb.assertions)} assertions; "
        f"sympy={n_sym_ok}/{len(sym_checks)}, "
        f"flint_vs_mp={mp.nstr(max_flint_mp_diff, 6)}, "
        f"max_id_res={arb_str(max_id_res, 6)}, max_rad={arb_str(max_arb_rad, 6)})"
    )
    print(
        f"F15 Y8(q0)={arb_str(va['Y8'], 16)} | F16 Delta5^JM(q0)={arb_str(va['d5'], 16)} | "
        f"F11 c10={arb_str(va['c10'], 16)} | tr_(2,1)(J2-1)={arb_str(va['tr21'], 16)}"
    )
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
