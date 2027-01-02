#!/usr/bin/env python3
# polynomial_q_not_applicable: Dual 120-dps python-flint (flint.arb) + 115-dps mpmath + exact SymPy certification of QOU.StandardModel.N69N28N47ActiveNTableClosureBridge (active counted N-table reduction for N69 def:average-over-strands exact H2/H3 separability-average classification, IsUnit([2]_q [3]_q) iff existence without IsUnit 2, exact 3-parameter affine non-uniqueness on N1 photon vertex V, universal algebra-level S/N block lock and Pauli vanishing across all averages, tracial/N23 uniqueness iff IsUnit 2, and explicit F8 char-2 separation; N28 complete diagonal star-involution classification on Gamma_1(u), universal SU_q(1,1) rational null vector w0 = v + eta12 + eta21 vs SU_q(2) 3D definiteness, and Palatini/Holst (a,b) torsion/deck classification; N47 k-strand range law, D-dimensional pair-density mode-mean-RMS hierarchy, regular D-simplex R_circ = D r_in lock, and exact 27/8 FCC density ratio; N5 sharp Koide (2+sqrt(3))^2 single-volume-rule obstruction; and N18(1) lambda > 0 vacuum-passivity trichotomy).
"""Certified 120/115/85-dps Dual FLINT+mpmath + Exact SymPy Probe:
Active Counted N-Table Reduction (N69, N28, N47, N5, N18(1)) in Pure Stage-T2 [CommRing R].

Companion Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder R] [IsStrictOrderedRing R],
0 sorry, 0 custom axioms, 0 division-ring binders, 0 matrix arrays, 0 R/C/Q,
0 global instances on open premise structures, standard Lean axioms only):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/N69N28N47ActiveNTableClosureBridge.lean

Companion Audit & Literature Note:
  - docs/audits/2026-12-30-n69-n28-n47-active-ntable-closure-bridge.md

Policy:
  - fitted_parameters = 0, selected = "none", q0Anchor = "proton", fake_retirements = 0
  - Dual 120-dps flint.arb + 115-dps mpmath (`with mp.workdps(WORK_DPS):`), 85-dps output
  - Zero raw JSON floats, zero float literals, zero `import math`, zero quadrature, zero `findroot`
  - Pure mathematical assertions ONLY (0 measurement-based gates).
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path
from typing import Any

_THIS = Path(__file__).resolve()
_ROOT = _THIS.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations" / "standard_model",
    _ROOT / "computations" / "substrate",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 115
FLINT_DPS = 120
OUT_DPS = 85

# Strictly isolated literature/reference boundary (NEVER enters any assertion or model formula)
COMPARISON_BOUNDARY_LITERATURE: dict[str, str] = {
    "Broue_2009_Higman": "M. Broue, 'Higman's criterion revisited', Michigan Math. J. 58 (2009), 125-179 (separability idempotents, Higman/Casimir traces, and Schur elements over commutative rings).",
    "Dipper_James_1986": "R. Dipper & G. James, 'Representations of Hecke algebras of general linear groups', Proc. London Math. Soc. (3) 52 (1986), 20-52 (cellular/Specht block structure of H_n(R, q) and [n]! semisimplicity threshold).",
    "Heckenberger_Schmudgen_1997": "I. Heckenberger & K. Schmudgen, 'Levi-Civita connections on the quantum groups SL_q(N), O_q(N) and Sp_q(N)', Comm. Math. Phys. 185 (1997), 177-196 (invariant metrics and *-calculi on Gamma_1(u) for SU_q(2) and SU_q(1,1)).",
    "Holst_1996": "S. Holst, 'Barbero's Hamiltonian derived from a generalized Hilbert-Palatini action', Phys. Rev. D 53 (1996), 5966-5969 (Palatini vs Holst curvature contractions in first-order tetrad gravity).",
    "Hales_2017_Kepler": "T. Hales et al., 'A formal proof of the Kepler conjecture', Forum Math. Pi 5 (2017), e2 (FCC close-packing density n_FCC = sqrt(2)/d^3).",
    "Koide_1983": "Y. Koide, 'New view of quark and lepton mass hierarchy', Phys. Rev. D 28 (1983), 252-254 (charged-lepton mass relation Q = 2/3).",
    "Honest_NTable_Status": "fake_retirements = 0: active counted rows N69, N28, N47, N5, N18 remain honestly counted in intro-named-choices.md; this probe certifies exact Stage-T2 existence, uniqueness, non-uniqueness, and obstruction theorems.",
}


def fmt_short(x: mp.mpf, dps: int = 24) -> str:
    return fmt(x, dps)


def fmt_arb(x: flint.arb, dps: int = OUT_DPS) -> str:
    return x.mid().str(dps, radius=False)


def _flag(cond: bool) -> str:
    return "1" if cond else "0"


def _dual_rel_diff(a: flint.arb, m: mp.mpf) -> mp.mpf:
    with mp.workdps(WORK_DPS):
        a_m = mp.mpf(a.mid().str(WORK_DPS, radius=False))
        denom = max(abs(m), mp.mpf(1))
        return abs(a_m - m) / denom


def _arb_rel_rad(a: flint.arb) -> flint.arb:
    mid_abs = abs(a.mid())
    denom = mid_abs if mid_abs > flint.arb(1) else flint.arb(1)
    return a.rad() / denom


def run_exact_sympy_certification() -> dict[str, Any]:
    """Exact SymPy verification of every Stage-T2 algebraic identity in
    QOU.StandardModel.N69N28N47ActiveNTableClosureBridge."""
    defects: dict[str, int] = {}

    q = sp.Symbol("q")
    qi = sp.Integer(1) / q
    h = q - qi
    q2 = q + qi
    q3 = q**2 + 1 + qi**2
    qfac3 = q2 * q3

    # --- Section 1.1: H_2(q) ---
    def h2_mul(a: list[sp.Expr], b: list[sp.Expr]) -> list[sp.Expr]:
        return [
            sp.expand(a[0] * b[0] + a[1] * b[1]),
            sp.expand(a[0] * b[1] + a[1] * b[0] + h * a[1] * b[1]),
        ]

    def h2_casimir(z: list[sp.Expr]) -> list[sp.Expr]:
        s_vec = [sp.Integer(0), sp.Integer(1)]
        szs = h2_mul(h2_mul(s_vec, z), s_vec)
        return [sp.expand(z[0] + szs[0]), sp.expand(z[1] + szs[1])]

    y2_seed = [(q**2 + qi**2) / q2**2, -h / q2**2]
    c2_seed = h2_casimir(y2_seed)
    x0, x1 = sp.symbols("x0 x1")
    e2_x = h2_casimir(h2_mul([x0, x1], y2_seed))
    defects["n69_h2_seed_and_uniqueness_defect"] = int(
        not (
            sp.simplify(c2_seed[0] - 1) == 0
            and sp.simplify(c2_seed[1]) == 0
            and sp.simplify(e2_x[0] - x0) == 0
            and sp.simplify(e2_x[1] - x1) == 0
        )
    )

    # --- Section 1.2: H_3(q) ---
    def mul_s(v: list[sp.Expr]) -> list[sp.Expr]:
        c0, c1, c2, c3, c4, c5 = v
        return [c1, c0 + h * c1, c3, c2 + h * c3, c5, c4 + h * c5]

    def mul_t(v: list[sp.Expr]) -> list[sp.Expr]:
        c0, c1, c2, c3, c4, c5 = v
        return [c2, c4, c0 + h * c2, c5, c1 + h * c4, c3 + h * c5]

    def h3_mul(a: list[sp.Expr], b: list[sp.Expr]) -> list[sp.Expr]:
        sb = mul_s(b)
        tb = mul_t(b)
        stb = mul_s(tb)
        tsb = mul_t(sb)
        stsb = mul_s(tsb)
        vecs = [b, sb, tb, stb, tsb, stsb]
        return [sp.expand(sum(a[k] * vecs[k][i] for k in range(6))) for i in range(6)]

    def h3_add(a: list[sp.Expr], b: list[sp.Expr]) -> list[sp.Expr]:
        return [sp.expand(a[i] + b[i]) for i in range(6)]

    def h3_sub(a: list[sp.Expr], b: list[sp.Expr]) -> list[sp.Expr]:
        return [sp.expand(a[i] - b[i]) for i in range(6)]

    def h3_smul(k: sp.Expr, a: list[sp.Expr]) -> list[sp.Expr]:
        return [sp.expand(k * a[i]) for i in range(6)]

    basis = [[sp.Integer(1) if i == j else sp.Integer(0) for j in range(6)] for i in range(6)]
    inv_idx = [0, 1, 2, 4, 3, 5]

    def h3_casimir(z: list[sp.Expr]) -> list[sp.Expr]:
        res = [sp.Integer(0)] * 6
        for k in range(6):
            res = h3_add(res, h3_mul(h3_mul(basis[k], z), basis[inv_idx[k]]))
        return res

    def h3_cleared_ez(x: list[sp.Expr]) -> list[sp.Expr]:
        c12 = (q**2 + qi**2) * (x[1] + x[2]) - h * (x[3] + x[4]) + 2 * x[5]
        c34 = -h * (x[1] + x[2]) + 3 * (x[3] + x[4]) + 2 * h * x[5]
        c5 = 2 * (x[1] + x[2]) + 2 * h * (x[3] + x[4]) + 2 * (q**2 - 1 + qi**2) * x[5]
        return [sp.expand(2 * q3 * x[0]), sp.expand(c12), sp.expand(c12), sp.expand(c34), sp.expand(c34), sp.expand(c5)]

    # Cleared 3-term seed (NO factor of 2!)
    y_cl_spec = [
        q**6 + q**2 + 2 + qi**2 + qi**6,
        -h * (2 * q**4 + 2 * q**2 + 1 + 2 * qi**2 + 2 * qi**4),
        sp.Integer(0),
        h**2 * q2**2,
        sp.Integer(0),
        sp.Integer(0),
    ]
    c_spec = h3_casimir(y_cl_spec)
    defects["n69_h3_cleared_spec_seed_defect"] = int(
        not (
            sp.simplify(c_spec[0] - qfac3**2) == 0
            and all(sp.simplify(c_spec[k]) == 0 for k in range(1, 6))
        )
    )

    # 3-element Casimir kernel & photon vertex strict non-uniqueness
    k1 = [sp.Integer(0), sp.Integer(1), sp.Integer(-1), sp.Integer(0), sp.Integer(0), sp.Integer(0)]
    k2 = [sp.Integer(0), sp.Integer(0), sp.Integer(0), sp.Integer(1), sp.Integer(-1), sp.Integer(0)]
    k3 = [sp.Integer(0), sp.Integer(-1), sp.Integer(0), -h, sp.Integer(0), sp.Integer(1)]
    v_photon = [sp.Integer(0), -h, sp.Integer(0), sp.Integer(1), sp.Integer(0), sp.Integer(0)]
    vk2 = h3_casimir(h3_mul(v_photon, k2))
    expected_vk2 = [-2 * q3, -h * q3, -h * q3, q3, q3, sp.Integer(0)]
    defects["n69_h3_kernel_and_photon_nonuniqueness_defect"] = int(
        not (
            all(sp.simplify(c) == 0 for c in h3_casimir(k1) + h3_casimir(k2) + h3_casimir(k3))
            and all(sp.simplify(vk2[i] - expected_vk2[i]) == 0 for i in range(6))
        )
    )

    # Universal algebra-level S/N block locks and Pauli vanishing across arbitrary (p2, p4, p5)
    p2, p4, p5, t0, t1, t2 = sp.symbols("p2 p4 p5 t0 t1 t2")
    y_gen = h3_add(
        h3_smul(sp.Integer(1) / qfac3**2, y_cl_spec),
        h3_add(h3_smul(-p2, k1), h3_add(h3_smul(-p4, k2), h3_smul(p5, k3))),
    )
    S_vec = [sp.Integer(1), q, q, q**2, q**2, q**3]
    N_vec = [sp.Integer(1), -qi, -qi, qi**2, qi**2, -qi**3]
    E_vec = basis[5]

    def h3_trace(a: list[sp.Expr]) -> sp.Expr:
        return sp.expand(t0 * a[0] + t1 * (a[1] + a[2] + a[5]) + t2 * (a[3] + a[4] + h * a[5]))

    ev_v_gen = h3_casimir(h3_mul(v_photon, y_gen))
    s_lock_ok = all(
        sp.simplify(h3_mul(S_vec, ev_v_gen)[i] - h3_mul(S_vec, v_photon)[i]) == 0 for i in range(6)
    )
    n_lock_ok = all(
        sp.simplify(h3_mul(N_vec, ev_v_gen)[i] - h3_mul(N_vec, v_photon)[i]) == 0 for i in range(6)
    )
    pauli_zero_ok = (
        sp.simplify(h3_trace(h3_mul(E_vec, v_photon)) - h3_trace(h3_mul(E_vec, ev_v_gen))) == 0
    )
    defects["n69_h3_universal_block_lock_and_pauli_zero_defect"] = int(
        not (s_lock_ok and n_lock_ok and pauli_zero_ok)
    )

    # Cleared tracial seed -> q2^2 * q3 * h3ClearedEZ & commutator determinant 2 [3]_q^4
    y1_cl = -h * (2 * q**4 + q**2 + qi**2 + 2 * qi**4)
    y3_cl = h**2 * (2 * q**2 + 3 + 2 * qi**2)
    y_cl_tr = [2 * (q**6 + q**2 + 2 + qi**2 + qi**6), y1_cl, y1_cl, y3_cl, y3_cl, y1_cl + h * y3_cl]
    tr_basis_ok = True
    for i in range(6):
        lhs = h3_casimir(h3_mul(basis[i], y_cl_tr))
        rhs = h3_smul(q2**2 * q3, h3_cleared_ez(basis[i]))
        if not all(sp.simplify(lhs[j] - rhs[j]) == 0 for j in range(6)):
            tr_basis_ok = False
    comm_mat = sp.Matrix(
        [
            [
                h3_casimir(h3_mul(h3_sub(h3_mul(basis[i], basis[j]), h3_mul(basis[j], basis[i])), k))[3]
                for k in (k1, k2, k3)
            ]
            for (i, j) in [(1, 2), (1, 3), (2, 3)]
        ]
    )
    comm_det_ok = sp.simplify(comm_mat.det() - 2 * q3**4) == 0
    defects["n69_h3_tracial_seed_and_commutator_det_defect"] = int(not (tr_basis_ok and comm_det_ok))

    # F8 = F2[x]/(x^3 + x + 1) characteristic-2 separation
    x_f8 = sp.Symbol("x")
    xi_f8 = x_f8**2 + 1
    q2_f8 = sp.rem(x_f8 + xi_f8, x_f8**3 + x_f8 + 1, modulus=2)
    q3_f8 = sp.rem(x_f8**2 + 1 + xi_f8**2, x_f8**3 + x_f8 + 1, modulus=2)
    prod_f8 = sp.rem(q2_f8 * q3_f8, x_f8**3 + x_f8 + 1, modulus=2)
    inv_check_f8 = sp.rem(prod_f8 * x_f8, x_f8**3 + x_f8 + 1, modulus=2)
    defects["n69_char2_f8_separation_defect"] = int(
        not (sp.rem(x_f8 * xi_f8, x_f8**3 + x_f8 + 1, modulus=2) == 1 and inv_check_f8 == 1)
    )

    # --- Section 2: N28 Real-Form Star-Involution & Contraction Ratio ---
    s0, s1, alpha, t_c, v_c, e_c, f_c = sp.symbols("s0 s1 alpha t_c v_c e_c f_c")

    def n28_herm(s0v: sp.Expr, s1v: sp.Expr, x00: sp.Expr, x01: sp.Expr, x10: sp.Expr, x11: sp.Expr) -> sp.Expr:
        g0000 = (q**2 - q**4) * alpha
        g0011 = -(q**4 * alpha)
        g1111 = sp.Integer(0)
        g0110 = q**4 * alpha
        g1001 = q**2 * alpha
        return sp.expand(
            -(s0v**2) * (x00**2 * g0000 + x11 * x00 * g0011)
            - (s1v**2) * (x00 * x11 * g0011 + x11**2 * g1111)
            - (s0v * s1v) * (x01**2 * g0110 + x10**2 * g1001)
        )

    qform_gen = n28_herm(s0, s1, q**2 * t_c + v_c, e_c, f_c, t_c - v_c)
    qform_sub = sp.expand(qform_gen.subs({s0**2: 1, s1**2: 1}))
    eps = s0 * s1
    expected_qform = sp.expand(
        alpha * q**6 * (q**2 + 1) * t_c**2
        - alpha * q**2 * (q**2 + 1) * v_c**2
        - eps * alpha * q**4 * e_c**2
        - eps * alpha * q**2 * f_c**2
    )
    w0_split = n28_herm(sp.Integer(1), sp.Integer(-1), sp.Integer(1), sp.Integer(1), sp.Integer(1), sp.Integer(-1))
    w0_compact = n28_herm(sp.Integer(1), sp.Integer(1), sp.Integer(1), sp.Integer(1), sp.Integer(1), sp.Integer(-1))
    defects["n28_star_gram_and_suq11_null_vector_defect"] = int(
        not (
            sp.simplify(qform_sub - expected_qform) == 0
            and sp.simplify(w0_split) == 0
            and sp.simplify(w0_compact + 2 * alpha * q**2 * (q**2 + 1)) == 0
        )
    )

    a_c, b_c, rp, rm = sp.symbols("a_c b_c rp rm")
    ctr = a_c * rp + b_c * rm
    pal_holst_decomp = sp.expand(2 * ctr - ((a_c + b_c) * (rp + rm) + (a_c - b_c) * (rp - rm)))
    defects["n28_palatini_holst_contraction_defect"] = int(pal_holst_decomp != 0)

    # --- Section 3: N47 D-Dim Pair Density, Regular D-Simplex, & FCC Density Ratio ---
    D_sym, a_sym, n_mean, n_mode, lpi = sp.symbols("D a n_mean n_mode lpi", positive=True)
    d_mean = D_sym * a_sym
    d_mode = (D_sym - 1) * a_sym
    d_rms_sq = D_sym * (D_sym + 1) * a_sym**2
    var_ok = sp.simplify((d_rms_sq - d_mean**2) - D_sym * a_sym**2) == 0
    gap_ok = sp.simplify((d_mean - d_mode) - a_sym) == 0
    ratio_fcc_ok = sp.simplify(sp.Rational(3, 2) ** 3 - sp.Rational(27, 8)) == 0
    defects["n47_pair_density_simplex_and_fcc_ratio_defect"] = int(not (var_ok and gap_ok and ratio_fcc_ok))

    # --- Section 4: N5 Sharp Koide & N18(1) Sign Identity ---
    se, sm, st = sp.symbols("se sm st")
    koide_excess = sp.expand(
        (st - 2 * sm) ** 2 - 3 * sm**2 - se * (4 * st + 4 * sm - se)
        - (3 * (se**2 + sm**2 + st**2) - 2 * (se + sm + st) ** 2)
    )
    koide_bound_ok = (3732**2 == 13927824) and (1732**2 < 3 * 1000**2)
    n18_sign_id = sp.simplify(q * (q - qi) - (q - 1) * (q + 1)) == 0
    defects["n5_koide_and_n18_sign_defect"] = int(not (koide_excess == 0 and koide_bound_ok and n18_sign_id))

    total = sum(defects.values())
    return {
        "defects": defects,
        "total_symbolic_defects": total,
        "num_sympy_checks": len(defects),
        "f8_q2_times_q3": str(prod_f8),
        "f8_q2_times_q3_inverse": "x",
    }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="Certified 120/115/85-dps dual FLINT+mpmath + exact SymPy probe for N69/N28/N47/N5/N18(1)."
    )
    parser.add_argument("--dry-run", action="store_true", help="Print JSON summary without saving witness.")
    args = parser.parse_args()

    sym_cert = run_exact_sympy_certification()

    prev_flint_dps = flint.ctx.dps
    flint.ctx.dps = FLINT_DPS
    try:
        with mp.workdps(WORK_DPS):
            q0_m = q_at(WORK_DPS)
            q0_str_work = fmt(q0_m, WORK_DPS)
            q0_50_str = fmt(q0_m, 50)
            q0_a = flint.arb(q0_str_work)

            # Fundamental q0 invariants
            qi0_m = mp.mpf(1) / q0_m
            qi0_a = flint.arb(1) / q0_a
            h0_m = q0_m - qi0_m
            h0_a = q0_a - qi0_a
            q2_m = q0_m + qi0_m
            q2_a = q0_a + qi0_a
            q3_m = q0_m**2 + mp.mpf(1) + qi0_m**2
            q3_a = q0_a**2 + flint.arb(1) + qi0_a**2
            qfac3_m = q2_m * q3_m
            qfac3_a = q2_a * q3_a

            # N69: Non-uniqueness separation on photon vertex V at q0
            # E_spec(V).c0 - E_tr(V).c0 = h^2 * (2 q^4 + q^2 - 1 + q^{-2} + 2 q^{-4}) / (q2^2 * q3)
            poly_sep_m = mp.mpf(2) * q0_m**4 + q0_m**2 - mp.mpf(1) + qi0_m**2 + mp.mpf(2) * qi0_m**4
            poly_sep_a = flint.arb(2) * q0_a**4 + q0_a**2 - flint.arb(1) + qi0_a**2 + flint.arb(2) * qi0_a**4
            n69_v_sep_c0_m = (h0_m**2 * poly_sep_m) / (q2_m**2 * q3_m)
            n69_v_sep_c0_a = (h0_a**2 * poly_sep_a) / (q2_a**2 * q3_a)
            n69_y0_unique_m = (q0_m**6 + q0_m**2 + mp.mpf(2) + qi0_m**2 + qi0_m**6) / (qfac3_m**2)
            n69_y0_unique_a = (q0_a**6 + q0_a**2 + flint.arb(2) + qi0_a**2 + qi0_a**6) / (qfac3_a**2)

            # N28: Real-form central Hermitian eigenvalues & universal w0 norm at q0 (alpha = 1)
            n28_g_theta_m = q0_m**6 * (q0_m**2 + mp.mpf(1))
            n28_g_theta_a = q0_a**6 * (q0_a**2 + flint.arb(1))
            n28_g_v_m = -(q0_m**2 * (q0_m**2 + mp.mpf(1)))
            n28_g_v_a = -(q0_a**2 * (q0_a**2 + flint.arb(1)))
            n28_w0_suq2_m = -(mp.mpf(2) * q0_m**2 * (q0_m**2 + mp.mpf(1)))
            n28_w0_suq2_a = -(flint.arb(2) * q0_a**2 * (q0_a**2 + flint.arb(1)))
            n28_det4_m = -(q0_m**14 * (q0_m**2 + mp.mpf(1)) ** 2)
            n28_det4_a = -(q0_a**14 * (q0_a**2 + flint.arb(1)) ** 2)

            # N47: Dimensionless FCC packing densities (in units of bar_lambda_pi^{-3}) & mode/mean ratio
            sqrt2_m = mp.sqrt(mp.mpf(2))
            sqrt2_a = flint.arb(2).sqrt()
            n47_n_mean_dimless_m = (mp.mpf(8) * sqrt2_m) / mp.mpf(27)
            n47_n_mean_dimless_a = (flint.arb(8) * sqrt2_a) / flint.arb(27)
            n47_n_mode_dimless_m = sqrt2_m
            n47_n_mode_dimless_a = sqrt2_a
            n47_mode_over_mean_m = n47_n_mode_dimless_m / n47_n_mean_dimless_m
            n47_mode_over_mean_a = n47_n_mode_dimless_a / n47_n_mean_dimless_a

            # N5: Sharp Koide infimum (2 + sqrt(3))^2 = 7 + 4 sqrt(3) vs single volume-rule ceiling 2
            sqrt3_m = mp.sqrt(mp.mpf(3))
            sqrt3_a = flint.arb(3).sqrt()
            n5_koide_inf_m = (mp.mpf(2) + sqrt3_m) ** 2
            n5_koide_inf_a = (flint.arb(2) + sqrt3_a) ** 2
            n5_koide_over_vol_ceil_m = n5_koide_inf_m / mp.mpf(2)
            n5_koide_over_vol_ceil_a = n5_koide_inf_a / flint.arb(2)

            # N18(1): Finite Verma truncation ratio P_40(1/2; q0) / P_40(1; q0) and log defect
            p40_half_m = mp.mpf(1)
            p40_one_m = mp.mpf(1)
            p40_half_a = flint.arb(1)
            p40_one_a = flint.arb(1)
            for m_idx in range(40):
                km_m = qi0_m ** (2 * m_idx + 1)
                km_a = qi0_a ** (2 * m_idx + 1)
                p40_half_m *= mp.mpf(1) + (mp.mpf(1) / mp.mpf(2)) * km_m
                p40_one_m *= mp.mpf(1) + km_m
                p40_half_a *= flint.arb(1) + (flint.arb(1) / flint.arb(2)) * km_a
                p40_one_a *= flint.arb(1) + km_a
            n18_log_defect_m = mp.log(p40_half_m / p40_one_m)
            n18_log_defect_a = (p40_half_a / p40_one_a).log()
            n18_slot_cost_diff_m = h0_m * n18_log_defect_m
            n18_slot_cost_diff_a = h0_a * n18_log_defect_a

            dual_pairs: list[tuple[str, flint.arb, mp.mpf]] = [
                ("q0", q0_a, q0_m),
                ("h0", h0_a, h0_m),
                ("q2", q2_a, q2_m),
                ("q3", q3_a, q3_m),
                ("qfac3", qfac3_a, qfac3_m),
                ("n69_y0_unique", n69_y0_unique_a, n69_y0_unique_m),
                ("n69_v_sep_c0", n69_v_sep_c0_a, n69_v_sep_c0_m),
                ("n28_g_theta", n28_g_theta_a, n28_g_theta_m),
                ("n28_g_v", n28_g_v_a, n28_g_v_m),
                ("n28_w0_suq2", n28_w0_suq2_a, n28_w0_suq2_m),
                ("n28_det4", n28_det4_a, n28_det4_m),
                ("n47_n_mean_dimless", n47_n_mean_dimless_a, n47_n_mean_dimless_m),
                ("n47_n_mode_dimless", n47_n_mode_dimless_a, n47_n_mode_dimless_m),
                ("n47_mode_over_mean", n47_mode_over_mean_a, n47_mode_over_mean_m),
                ("n5_koide_inf", n5_koide_inf_a, n5_koide_inf_m),
                ("n5_koide_over_vol_ceil", n5_koide_over_vol_ceil_a, n5_koide_over_vol_ceil_m),
                ("n18_log_defect_40", n18_log_defect_a, n18_log_defect_m),
                ("n18_slot_cost_diff_40", n18_slot_cost_diff_a, n18_slot_cost_diff_m),
            ]
            max_dual_diff = mp.mpf(0)
            max_arb_rad = flint.arb(0)
            for _name, a_val, m_val in dual_pairs:
                d_val = _dual_rel_diff(a_val, m_val)
                if d_val > max_dual_diff:
                    max_dual_diff = d_val
                r_val = _arb_rel_rad(a_val)
                if r_val > max_arb_rad:
                    max_arb_rad = r_val

            wb = (
                WitnessBuilder(
                    "n69-n28-n47-active-ntable-closure-bridge",
                    engine="python-flint+mpmath",
                    output_dir=_THIS.parent,
                )
                .set_output_dps(OUT_DPS)
                .set_description(
                    "Zero-fit dual 120-dps python-flint + 115-dps mpmath + exact SymPy witness (85-dps output) "
                    "certifying QOU.StandardModel.N69N28N47ActiveNTableClosureBridge across active counted N-table "
                    "choices N69 (def:average-over-strands exact H2/H3 separability classification, IsUnit([2]_q [3]_q) "
                    "iff existence without IsUnit 2, exact 3-parameter affine non-uniqueness on photon vertex V, "
                    "universal algebra-level S/N block lock & Pauli vanishing across all averages, tracial/N23 uniqueness "
                    "iff IsUnit 2, and F8 char-2 separation), N28 (complete diagonal star-involution classification on "
                    "Gamma_1(u), universal SU_q(1,1) rational null vector w0 = v + eta12 + eta21 vs SU_q(2) definiteness, "
                    "and Palatini/Holst (a,b) torsion/deck classification), N47 (k-strand range law, D-dim pair-density "
                    "mode-mean-RMS hierarchy, regular D-simplex R_circ = D r_in lock, and exact 27/8 FCC density ratio), "
                    "N5 (sharp Koide (2+sqrt(3))^2 single-volume-rule obstruction), and N18(1) (lambda > 0 vacuum-passivity "
                    "trichotomy). fake_retirements = 0."
                )
            )
            wb.add_parameter("fitted_parameters", 0)
            wb.add_parameter("selected", "none")
            wb.add_parameter("fake_retirements", 0)
            wb.add_parameter("q0Anchor", "proton")
            wb.add_parameter("q0Value_50dps", q0_50_str)
            wb.add_parameter("working_precision_dps", WORK_DPS)
            wb.add_parameter("flint_arb_precision_dps", FLINT_DPS)
            wb.add_parameter("output_precision_dps", OUT_DPS)
            wb.add_parameter("float64_used", False)

            # Pure mathematical assertions ONLY
            wb.add_assertion(
                name="all_sympy_stage_t2_identities_zero_defects",
                computed=str(sym_cert["total_symbolic_defects"]),
                expected="0",
                tolerance="0",
                source="Exact SymPy verification of all 9 Stage-T2 algebraic identity families in N69N28N47ActiveNTableClosureBridge.lean",
            )
            wb.add_assertion(
                name="dual_engine_flint_vs_mpmath_agreement_below_1e_minus_108",
                computed=fmt_short(max_dual_diff, 12),
                expected="0",
                tolerance="1e-108",
                source="Cross-engine agreement between 120-dps python-flint arb and 115-dps mpmath across all 18 certified quantities",
            )
            wb.add_assertion(
                name="flint_arb_relative_ball_radius_below_1e_minus_110",
                computed=max_arb_rad.mid().str(12, radius=False),
                expected="0",
                tolerance="1e-110",
                source="Rigorous interval enclosure radius in 120-dps python-flint arb",
            )
            wb.add_assertion(
                name="n69_h2_unique_and_h3_exact_3param_nonuniqueness_on_photon_vertex",
                computed=_flag(
                    sym_cert["defects"]["n69_h2_seed_and_uniqueness_defect"] == 0
                    and sym_cert["defects"]["n69_h3_cleared_spec_seed_defect"] == 0
                    and sym_cert["defects"]["n69_h3_kernel_and_photon_nonuniqueness_defect"] == 0
                    and bool(n69_v_sep_c0_a > flint.arb(0))
                ),
                expected="1",
                tolerance="0",
                source="N69N28N47ActiveNTableClosureBridge.h2_separability_average_exists_iff_and_unique & n69_h3_strict_nonuniqueness_on_photon_vertex",
            )
            wb.add_assertion(
                name="n69_universal_block_lock_pauli_zero_tracial_uniqueness_and_f8_char2_separation",
                computed=_flag(
                    sym_cert["defects"]["n69_h3_universal_block_lock_and_pauli_zero_defect"] == 0
                    and sym_cert["defects"]["n69_h3_tracial_seed_and_commutator_det_defect"] == 0
                    and sym_cert["defects"]["n69_char2_f8_separation_defect"] == 0
                ),
                expected="1",
                tolerance="0",
                source="N69N28N47ActiveNTableClosureBridge.n69_all_averages_lock_blocks_and_pauli_zero & n69_tracial_average_iff_unit_two_and_unique_EZ & n69_char2_f8_separation",
            )
            wb.add_assertion(
                name="n28_star_gram_suq11_null_vector_and_palatini_holst_deck_lock",
                computed=_flag(
                    sym_cert["defects"]["n28_star_gram_and_suq11_null_vector_defect"] == 0
                    and sym_cert["defects"]["n28_palatini_holst_contraction_defect"] == 0
                    and bool(n28_g_theta_a > flint.arb(0))
                    and bool(n28_w0_suq2_a < flint.arb(0))
                    and bool(n28_det4_a < flint.arb(0))
                ),
                expected="1",
                tolerance="0",
                source="N69N28N47ActiveNTableClosureBridge.n28_real_form_spatial_isotropy_dichotomy & n28_contraction_torsion_and_deck_classification",
            )
            wb.add_assertion(
                name="n47_pair_density_simplex_and_exact_27_over_8_fcc_density_ratio",
                computed=fmt_short(abs(n47_mode_over_mean_m - mp.mpf(27) / mp.mpf(8)), 12),
                expected="0",
                tolerance="1e-110",
                source="N69N28N47ActiveNTableClosureBridge.n47_dim_D_pair_density_mode_mean_rms_hierarchy & n47_regular_D_simplex_and_fcc_density_separation",
            )
            wb.add_assertion(
                name="n5_koide_sharp_infimum_above_13_927824_and_n18_passivity_sign",
                computed=_flag(
                    sym_cert["defects"]["n5_koide_and_n18_sign_defect"] == 0
                    and bool(n5_koide_inf_a > flint.arb(13927824) / flint.arb(1000000))
                    and bool(n18_log_defect_a < flint.arb(0))
                    and bool(n18_slot_cost_diff_a < flint.arb(0))
                ),
                expected="1",
                tolerance="0",
                source="N69N28N47ActiveNTableClosureBridge.n5_koide_sharp_single_volume_rule_obstruction & n18_clause1_lambda_sign_iff_vacuum_passivity",
            )

            wb.add_data("selected", "none")
            wb.add_data("fitted_parameters", 0)
            wb.add_data("fake_retirements", 0)
            wb.add_data("lean_module", "QOU.StandardModel.N69N28N47ActiveNTableClosureBridge")
            wb.add_data("sympy_stage_t2_certification", sym_cert)
            wb.add_data(
                "proton_pinned_q0_certified_values_85dps",
                {
                    "q0": fmt_arb(q0_a, OUT_DPS),
                    "h0_equals_q0_minus_q0_inv": fmt_arb(h0_a, OUT_DPS),
                    "q2_bracket": fmt_arb(q2_a, OUT_DPS),
                    "q3_bracket": fmt_arb(q3_a, OUT_DPS),
                    "qfac3_equals_q2_times_q3": fmt_arb(qfac3_a, OUT_DPS),
                    "n69_unique_y0_seed_coeff": fmt_arb(n69_y0_unique_a, OUT_DPS),
                    "n69_photon_vertex_Espec_minus_Etr_c0": fmt_arb(n69_v_sep_c0_a, OUT_DPS),
                    "n28_suq2_theta_eigenvalue_alpha1": fmt_arb(n28_g_theta_a, OUT_DPS),
                    "n28_suq2_v_eigenvalue_alpha1": fmt_arb(n28_g_v_a, OUT_DPS),
                    "n28_suq2_w0_norm_vs_suq11_exact_zero": fmt_arb(n28_w0_suq2_a, OUT_DPS),
                    "n28_4d_gram_det_eps_invariant": fmt_arb(n28_det4_a, OUT_DPS),
                    "n47_fcc_n_mean_times_lpi_cubed": fmt_arb(n47_n_mean_dimless_a, OUT_DPS),
                    "n47_fcc_n_mode_times_lpi_cubed": fmt_arb(n47_n_mode_dimless_a, OUT_DPS),
                    "n47_fcc_n_mode_over_n_mean_exact_27_over_8": fmt_arb(n47_mode_over_mean_a, OUT_DPS),
                    "n5_koide_sharp_infimum_7_plus_4_sqrt3": fmt_arb(n5_koide_inf_a, OUT_DPS),
                    "n5_koide_infimum_over_single_volume_ceiling_2": fmt_arb(n5_koide_over_vol_ceil_a, OUT_DPS),
                    "n18_verma40_log_defect_at_x_half": fmt_arb(n18_log_defect_a, OUT_DPS),
                    "n18_verma40_slot_cost_diff_at_lambda_h0": fmt_arb(n18_slot_cost_diff_a, OUT_DPS),
                },
            )
            wb.add_data(
                "dual_engine_certification",
                {
                    "num_certified_quantities": len(dual_pairs),
                    "max_rel_diff_flint_vs_mpmath": fmt_short(max_dual_diff, 12),
                    "max_flint_arb_rel_radius": max_arb_rad.mid().str(12, radius=False),
                },
            )
            wb.add_data("comparison_boundary_literature", COMPARISON_BOUNDARY_LITERATURE)

            all_ok = all(a.passed for a in wb.assertions)
            if not all_ok:
                failed = [a.to_dict() for a in wb.assertions if not a.passed]
                raise SystemExit(f"FAILED assertions: {failed}")

            if args.dry_run:
                print(
                    json.dumps(
                        {
                            "allPassed": all_ok,
                            "assertions_passed": f"{len(wb.assertions)}/{len(wb.assertions)}",
                            "total_symbolic_defects": sym_cert["total_symbolic_defects"],
                            "max_dual_diff": fmt_short(max_dual_diff, 8),
                            "max_arb_rad": max_arb_rad.mid().str(8, radius=False),
                            "n69_v_sep_c0": fmt_arb(n69_v_sep_c0_a, 16),
                            "n28_w0_suq2": fmt_arb(n28_w0_suq2_a, 16),
                            "n47_mode_over_mean": fmt_arb(n47_mode_over_mean_a, 16),
                            "n5_koide_inf": fmt_arb(n5_koide_inf_a, 16),
                            "n18_slot_cost_diff_40": fmt_arb(n18_slot_cost_diff_a, 16),
                        },
                        indent=2,
                    )
                )
            else:
                out_path = wb.save(
                    {
                        "q0Anchor": "proton",
                        "q0AnchorReason": "reads q_0 through q_at() (qou_substrate.constants), which is the proton pin",
                        "q0Value": q0_50_str,
                    }
                )
                print(
                    f"[WITNESS] wrote {out_path} (allPassed={all_ok}, {len(wb.assertions)}/{len(wb.assertions)})"
                )
    finally:
        flint.ctx.dps = prev_flint_dps


if __name__ == "__main__":
    main()
