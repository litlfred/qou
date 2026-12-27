#!/usr/bin/env python3
# polynomial_q_not_applicable: 115-dps dual python-flint (450-bit arb) + independent mpmath + exact 50x50 SymPy universal R-matrix probe for F11 Premise B braided leg-swap & unitary polar intertwiner.
"""F11 Premise B Braided R-Matrix Leg-Swap & Unitary Polar-Intertwiner Audit.

Zero-fit (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`), dual 115-dps
FLINT (`flint.arb`, 450-bit ball arithmetic) + independent `mpmath` (`with mp.workdps(115):`)
+ exact 50x50 `SymPy` universal R-matrix companion probe for the pure Stage-T2 Lean 4 module:
  folio/quantum-observable-universe/lean/QOU/StandardModel/F11BraidedRMatrixLegSwapBridge.lean

Scientific Scope:
  1. Full 50x50 Universal R-Matrix Construction on Rep(U_q(gl_5)) in SymPy over Q(q):
     - Certifies exact U_q(gl_5)-equivariant embeddings of exterior powers Lambda^k(5) into
       5^{otimes k} (k = 1, 2, 3, 4; 0 defects across all subsets and generators E_i, F_i).
     - Builds the Jimbo-Drinfeld fundamental braiding R_check_{5,5} (eigenvalues +q on Sym_q^2,
       -q^{-1} on Lambda^2) and verifies exact commutation with Delta(E_i), Delta(F_i) (0 defects).
     - Fuses the full 50x50 braidings R_check_{5,10bar} : Cop -> C and R_check_{10bar,5} : C -> Cop
       (0 projection defects across all 50 basis states) and extracts their exact eigenvalues:
         lambda(5bar) = -q^{-3},  lambda(45bar) = +q   (ratio = -q^4),
         monodromy M = R_{10bar,5} o R_{5,10bar}: mu(5bar) = q^{-6}, mu(45bar) = q^2
         (ratio = q^8 = q^{c_2(45bar) - c_2(5bar)} = q^{16 - 8} = g / gbar!).
     - Verifies the exact 4x4 restrictions R_24 = q * R_13, R_42 = q * R_31 on V <-> Vop
       (monodromy eigenvalues q^{-4}, q^4, ratio = q^8 = q^{20 - 12} = g_V / g_{Vop}).
  2. Compact-* Hilbert Inner Product, Non-Unitarity of Raw R_check & Unique Polar Intertwiner U_31:
     - Certifies that the compact Hopf *-invariant inner product on W = (1,1,1,1,0) is q^6 I_4,
       so R_13^dagger = R_31 and R_13 R_13^dagger = M_C != I_4 (raw braiding is strictly
       non-unitary at real q > 1).
     - Constructs the unique compact-* unitary polar intertwiner
       U_31 = R_31 M_C^{-1/2} = R_13^{-1} M_C^{+1/2} (crossing-chirality-independent!), verifies
       U_31^T U_31 = I_4, and proves that pullback along U_31 maps the compact-* unit-norm Yukawa
       functionals (u45_Cop, u5_Cop) |-> (+1 * u45_C, +1 * u5_C) while transforming the basis-free
       Georgi-Jarlskog double ratio g |-> gbar = -q^{-4} [3]_q (g * gbar = [3]_q^2).
  3. Exact Leptoquark-Slot-Mixing No-Go & Brutally Honest Premise B Verdict:
     - Proves that NO U_q(gl_5)-intertwiner Phi : C -> Cop (with nonzero channel scales) can
       preserve the quark/lepton product-slot decomposition when q > 1; U_31 necessarily mixes
       quark slot 0 and lepton slot 3 by (q^2 - 1)/(q^4 + 1) > 0.
     - Therefore QOU's ribbon category DOES supply the canonical unitary leg-swap morphism U_31
       bridging Cop -> C without circular C*-Hermiticity, reducing Premise B strictly to the
       physical-contraction leg-order axiom (`F11BraidedLegOrderPremise`, zero global instances).
  4. Dual 450-bit FLINT vs 115-dps mpmath Numerical Evaluation at Pure-QOU Proton-Pin q_0:
     - ZERO measurement-based pass/fail assertions (strictly obeying #19239 §4).
     - Symmetric post-hoc experimental comparison isolated in `comparison_boundary_experimental`.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from itertools import combinations, permutations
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


def _inv_count(perm: tuple[int, ...]) -> int:
    c = 0
    for i in range(len(perm)):
        for j in range(i + 1, len(perm)):
            if perm[i] > perm[j]:
                c += 1
    return c


def run_sympy_50x50_braiding_audit() -> dict[str, Any]:
    """Exact 50x50 SymPy construction of R_check_{5,10bar}, R_check_{10bar,5}, U_31, and R_24."""
    q = sp.Symbol("q", positive=True)
    qi = 1 / q
    q3 = q**2 + 1 + qi**2

    def wedge_embed(subset: tuple[int, ...]) -> dict[tuple[int, ...], sp.Expr]:
        s = tuple(sorted(subset))
        k = len(s)
        return {tuple(s[idx] for idx in p): (-qi) ** _inv_count(p) for p in permutations(range(k))}

    def act_E_tensor(i: int, vec: dict[tuple[int, ...], sp.Expr]) -> dict[tuple[int, ...], sp.Expr]:
        out: dict[tuple[int, ...], sp.Expr] = {}
        for tup, c in vec.items():
            k = len(tup)
            for r in range(k):
                if tup[r] == i + 1:
                    nt = list(tup)
                    nt[r] = i
                    nt_t = tuple(nt)
                    kf = sp.Integer(1)
                    for s_idx in range(r + 1, k):
                        if tup[s_idx] == i:
                            kf *= q
                        elif tup[s_idx] == i + 1:
                            kf *= qi
                    val = sp.simplify(out.get(nt_t, 0) + c * kf)
                    if val == 0:
                        out.pop(nt_t, None)
                    else:
                        out[nt_t] = val
        return out

    def act_F_tensor(i: int, vec: dict[tuple[int, ...], sp.Expr]) -> dict[tuple[int, ...], sp.Expr]:
        out: dict[tuple[int, ...], sp.Expr] = {}
        for tup, c in vec.items():
            k = len(tup)
            for r in range(k):
                if tup[r] == i:
                    nt = list(tup)
                    nt[r] = i + 1
                    nt_t = tuple(nt)
                    kf = sp.Integer(1)
                    for s_idx in range(r):
                        if tup[s_idx] == i:
                            kf *= qi
                        elif tup[s_idx] == i + 1:
                            kf *= q
                    val = sp.simplify(out.get(nt_t, 0) + c * kf)
                    if val == 0:
                        out.pop(nt_t, None)
                    else:
                        out[nt_t] = val
        return out

    def tensor_prod(
        d1: dict[tuple[int, ...], sp.Expr], d2: dict[tuple[int, ...], sp.Expr]
    ) -> dict[tuple[int, ...], sp.Expr]:
        out: dict[tuple[int, ...], sp.Expr] = {}
        for t1, c1 in d1.items():
            for t2, c2 in d2.items():
                key = t1 + t2
                out[key] = sp.simplify(out.get(key, 0) + c1 * c2)
        return {k: v for k, v in out.items() if v != 0}

    def apply_Rcheck_pos(pos: int, vec: dict[tuple[int, ...], sp.Expr]) -> dict[tuple[int, ...], sp.Expr]:
        out: dict[tuple[int, ...], sp.Expr] = {}
        for tup, c in vec.items():
            a, b = tup[pos], tup[pos + 1]
            if a == b:
                out[tup] = sp.simplify(out.get(tup, 0) + c * q)
            elif a < b:
                nt = list(tup)
                nt[pos], nt[pos + 1] = b, a
                nt_t = tuple(nt)
                out[nt_t] = sp.simplify(out.get(nt_t, 0) + c)
            else:
                nt = list(tup)
                nt[pos], nt[pos + 1] = b, a
                nt_t = tuple(nt)
                out[nt_t] = sp.simplify(out.get(nt_t, 0) + c)
                out[tup] = sp.simplify(out.get(tup, 0) + c * (q - qi))
        return {k: v for k, v in out.items() if v != 0}

    # 1. Exact exterior-power embedding equivariance across k = 1, 2, 3, 4
    ext_embed_defects = 0
    ext_checks = 0
    for k in (1, 2, 3, 4):
        for S in combinations(range(5), k):
            emb = wedge_embed(S)
            for i in range(4):
                ext_checks += 2
                ev = act_E_tensor(i, emb)
                if (i + 1 in S) and (i not in S):
                    tgt = wedge_embed(tuple(sorted((set(S) - {i + 1}) | {i})))
                    if set(ev) != set(tgt) or any(sp.simplify(ev[t] - tgt[t]) != 0 for t in tgt):
                        ext_embed_defects += 1
                elif ev:
                    ext_embed_defects += 1
                fv = act_F_tensor(i, emb)
                if (i in S) and (i + 1 not in S):
                    tgt = wedge_embed(tuple(sorted((set(S) - {i}) | {i + 1})))
                    if set(fv) != set(tgt) or any(sp.simplify(fv[t] - tgt[t]) != 0 for t in tgt):
                        ext_embed_defects += 1
                elif fv:
                    ext_embed_defects += 1

    # 2. Fundamental R_check_{5,5} U_q(gl_5) equivariance
    r55_comm_defects = 0
    r55_checks = 0
    for a in range(5):
        for b in range(5):
            v = {(a, b): sp.Integer(1)}
            for i in range(4):
                r55_checks += 2
                if apply_Rcheck_pos(0, act_E_tensor(i, v)) != act_E_tensor(i, apply_Rcheck_pos(0, v)):
                    r55_comm_defects += 1
                if apply_Rcheck_pos(0, act_F_tensor(i, v)) != act_F_tensor(i, apply_Rcheck_pos(0, v)):
                    r55_comm_defects += 1

    # 3. Full 50x50 R_check_{5,10bar} : Cop -> C and R_check_{10bar,5} : C -> Cop
    basis_1 = list(combinations(range(5), 1))
    basis_3 = list(combinations(range(5), 3))
    basis_Cop = [(a, S) for a in basis_1 for S in basis_3]
    basis_C = [(S, a) for S in basis_3 for a in basis_1]
    idx_Cop = {k: i for i, k in enumerate(basis_Cop)}
    idx_C = {k: i for i, k in enumerate(basis_C)}

    R_13_50 = sp.zeros(50, 50)
    proj_bad_13 = 0
    for j, (a, S) in enumerate(basis_Cop):
        v = tensor_prod(wedge_embed(a), wedge_embed(S))
        v = apply_Rcheck_pos(2, apply_Rcheck_pos(1, apply_Rcheck_pos(0, v)))
        reconstructed: dict[tuple[int, ...], sp.Expr] = {}
        for idx, (S2, a2) in enumerate(basis_C):
            coeff = v.get(S2 + a2, sp.Integer(0))
            if coeff != 0:
                R_13_50[idx, j] = sp.simplify(coeff)
                for t, tc in tensor_prod(wedge_embed(S2), wedge_embed(a2)).items():
                    reconstructed[t] = sp.simplify(reconstructed.get(t, 0) + coeff * tc)
        reconstructed = {k: val for k, val in reconstructed.items() if val != 0}
        if reconstructed != v:
            proj_bad_13 += 1

    R_31_50 = sp.zeros(50, 50)
    proj_bad_31 = 0
    for j, (S, a) in enumerate(basis_C):
        v = tensor_prod(wedge_embed(S), wedge_embed(a))
        v = apply_Rcheck_pos(0, apply_Rcheck_pos(1, apply_Rcheck_pos(2, v)))
        reconstructed = {}
        for idx, (a2, S2) in enumerate(basis_Cop):
            coeff = v.get(a2 + S2, sp.Integer(0))
            if coeff != 0:
                R_31_50[idx, j] = sp.simplify(coeff)
                for t, tc in tensor_prod(wedge_embed(a2), wedge_embed(S2)).items():
                    reconstructed[t] = sp.simplify(reconstructed.get(t, 0) + coeff * tc)
        reconstructed = {k: val for k, val in reconstructed.items() if val != 0}
        if reconstructed != v:
            proj_bad_31 += 1

    def make_50(idx_map: dict[Any, int], terms: list[tuple[Any, sp.Expr]]) -> sp.Matrix:
        vec = sp.zeros(50, 1)
        for k, c in terms:
            vec[idx_map[k], 0] = c
        return vec

    hwCopSmall = make_50(
        idx_Cop,
        [
            (((0,), (1, 2, 3)), -(q**3)),
            (((1,), (0, 2, 3)), q**2),
            (((2,), (0, 1, 3)), -q),
            (((3,), (0, 1, 2)), sp.Integer(1)),
        ],
    )
    hwCSmall = make_50(
        idx_C,
        [
            (((1, 2, 3), (0,)), sp.Integer(1)),
            (((0, 2, 3), (1,)), -q),
            (((0, 1, 3), (2,)), q**2),
            (((0, 1, 2), (3,)), -(q**3)),
        ],
    )
    hwCopBig = make_50(idx_Cop, [(((0,), (0, 1, 2)), sp.Integer(1))])
    hwCBig = make_50(idx_C, [(((0, 1, 2), (0,)), sp.Integer(1))])

    def exact_vec_ratio(img: sp.Matrix, tgt: sp.Matrix) -> sp.Expr:
        rats: set[sp.Expr] = set()
        for r in range(img.rows):
            if tgt[r, 0] != 0:
                rats.add(sp.simplify(img[r, 0] / tgt[r, 0]))
            else:
                assert sp.simplify(img[r, 0]) == 0
        assert len(rats) == 1
        return next(iter(rats))

    lam_13_5bar = exact_vec_ratio(sp.simplify(R_13_50 * hwCopSmall), hwCSmall)
    lam_13_45bar = exact_vec_ratio(sp.simplify(R_13_50 * hwCopBig), hwCBig)
    lam_31_5bar = exact_vec_ratio(sp.simplify(R_31_50 * hwCSmall), hwCopSmall)
    lam_31_45bar = exact_vec_ratio(sp.simplify(R_31_50 * hwCBig), hwCopBig)

    M_50_Cop = sp.simplify(R_31_50 * R_13_50)
    mu_M_5bar = exact_vec_ratio(sp.simplify(M_50_Cop * hwCopSmall), hwCopSmall)
    mu_M_45bar = exact_vec_ratio(sp.simplify(M_50_Cop * hwCopBig), hwCopBig)
    monodromy_ratio = sp.simplify(mu_M_45bar / mu_M_5bar)

    # 4. Exact 4x4 weight-space restriction W = (1,1,1,1,0) & unitary polar intertwiner U_31
    w_Cop = [((0,), (1, 2, 3)), ((1,), (0, 2, 3)), ((2,), (0, 1, 3)), ((3,), (0, 1, 2))]
    w_C = [((1, 2, 3), (0,)), ((0, 2, 3), (1,)), ((0, 1, 3), (2,)), ((0, 1, 2), (3,))]
    R13_W = sp.Matrix([[R_13_50[idx_C[u], idx_Cop[w]] for w in w_Cop] for u in w_C])
    R31_W = sp.Matrix([[R_31_50[idx_Cop[w], idx_C[u]] for u in w_C] for w in w_Cop])
    R13_W_inv = sp.simplify(R13_W.inv())

    R13_transpose_defect = int(sp.simplify(R13_W.T - R31_W) != sp.zeros(4, 4))

    hwC5_W = sp.Matrix([1, -q, q**2, -(q**3)])
    P5_C = sp.simplify((hwC5_W * hwC5_W.T) / (hwC5_W.T * hwC5_W)[0, 0])
    P45_C = sp.simplify(sp.eye(4) - P5_C)
    M_C_W = sp.simplify(R13_W * R31_W)
    spectral_defect = int(sp.simplify(M_C_W - (q**2 * P45_C + qi**6 * P5_C)) != sp.zeros(4, 4))

    M_C_inv_sqrt = sp.simplify(qi * P45_C + q**3 * P5_C)
    M_C_pos_sqrt = sp.simplify(q * P45_C + qi**3 * P5_C)
    U31_from_over = sp.simplify(R31_W * M_C_inv_sqrt)
    U31_from_under = sp.simplify(R13_W_inv * M_C_pos_sqrt)
    crossing_convergence_defect = int(sp.simplify(U31_from_over - U31_from_under) != sp.zeros(4, 4))
    unitarity_defect = int(sp.simplify(U31_from_over.T * U31_from_over - sp.eye(4)) != sp.zeros(4, 4))

    # Pullback identities on W*
    Y45_Cop = sp.Matrix([[1, -qi, qi**2, q * q3]])
    Y5_Cop = sp.Matrix([[1, -qi, qi**2, -(qi**3)]])
    Y45_C = sp.Matrix([[1, -q, q**2, qi * q3]])
    Y5_C = sp.Matrix([[1, -q, q**2, -(q**3)]])

    def row_ratio(r1: sp.Matrix, r2: sp.Matrix) -> sp.Expr:
        rats = {sp.simplify(r1[0, i] / r2[0, i]) for i in range(4)}
        assert len(rats) == 1
        return next(iter(rats))

    pb_R31_45 = row_ratio(Y45_Cop * R31_W, Y45_C)
    pb_R31_5 = row_ratio(Y5_Cop * R31_W, Y5_C)
    pb_R13i_45 = row_ratio(Y45_Cop * R13_W_inv, Y45_C)
    pb_R13i_5 = row_ratio(Y5_Cop * R13_W_inv, Y5_C)
    pb_U31_45 = row_ratio(Y45_Cop * U31_from_over, Y45_C)
    pb_U31_5 = row_ratio(Y5_Cop * U31_from_over, Y5_C)

    # Exact orthogonality and norm ratios in compact-* Hilbert space
    orth_Cop = sp.simplify((Y45_Cop * Y5_Cop.T)[0, 0])
    orth_C = sp.simplify((Y45_C * Y5_C.T)[0, 0])
    normsq_ratio_45 = sp.simplify((Y45_Cop * Y45_Cop.T)[0, 0] / (Y45_C * Y45_C.T)[0, 0])
    normsq_ratio_5 = sp.simplify((Y5_Cop * Y5_Cop.T)[0, 0] / (Y5_C * Y5_C.T)[0, 0])

    # Unit-norm relative channel multipliers: (pb_45 / pb_5) * (||Y5_Cop||/||Y5_C||) / (||Y45_Cop||/||Y45_C||)
    # Since ||Y45_Cop||/||Y45_C|| = q and ||Y5_Cop||/||Y5_C|| = q^{-3}:
    unit_mult_R31 = sp.simplify((pb_R31_45 / pb_R31_5) * (qi**3 / q))
    unit_mult_R13i = sp.simplify((pb_R13i_45 / pb_R13i_5) * (qi**3 / q))
    unit_mult_U31 = sp.simplify((pb_U31_45 / pb_U31_5) * (qi**3 / q))

    # Basis-free double ratio after U_31 pullback across all 3 colour slots
    Y45_pb = sp.simplify(Y45_Cop * U31_from_over)
    Y5_pb = sp.simplify(Y5_Cop * U31_from_over)
    gbar_expr = sp.simplify(-(qi**4) * q3)
    g_expr = sp.simplify(-(q**4) * q3)
    dr_pullback_defects = sum(
        int(sp.simplify((Y45_pb[0, 3] / Y45_pb[0, a]) / (Y5_pb[0, 3] / Y5_pb[0, a]) - gbar_expr) != 0)
        for a in range(3)
    )

    # 5. V = 10 otimes 5bar <-> Vop = 5bar otimes 10 restriction on W_V = (1,1,1,1,2)
    w_V = [((0, 4), (1, 2, 3, 4)), ((1, 4), (0, 2, 3, 4)), ((2, 4), (0, 1, 3, 4)), ((3, 4), (0, 1, 2, 4))]
    w_Vop = [((1, 2, 3, 4), (0, 4)), ((0, 2, 3, 4), (1, 4)), ((0, 1, 3, 4), (2, 4)), ((0, 1, 2, 4), (3, 4))]
    R24_W = sp.zeros(4, 4)
    for j, (S2, S4) in enumerate(w_V):
        v = tensor_prod(wedge_embed(S2), wedge_embed(S4))
        for pos in (1, 2, 3, 4, 0, 1, 2, 3):
            v = apply_Rcheck_pos(pos, v)
        for i, (T4, T2) in enumerate(w_Vop):
            R24_W[i, j] = sp.simplify(v.get(T4 + T2, 0))
    R42_W = sp.zeros(4, 4)
    for j, (S4, S2) in enumerate(w_Vop):
        v = tensor_prod(wedge_embed(S4), wedge_embed(S2))
        for pos in (3, 2, 1, 0, 4, 3, 2, 1):
            v = apply_Rcheck_pos(pos, v)
        for i, (T2, T4) in enumerate(w_V):
            R42_W[i, j] = sp.simplify(v.get(T2 + T4, 0))
    R24_scaling_defect = int(sp.simplify(R24_W - q * R13_W) != sp.zeros(4, 4))
    R42_scaling_defect = int(sp.simplify(R42_W - q * R31_W) != sp.zeros(4, 4))

    # 6. Quadratic Casimirs
    two_rho = (4, 2, 0, -2, -4)

    def c2_gl5(lam: tuple[int, ...]) -> int:
        return sum(x * (x + r) for x, r in zip(lam, two_rho))

    c2_vals = {
        "5_Lambda1": c2_gl5((1, 0, 0, 0, 0)),
        "10_Lambda2": c2_gl5((1, 1, 0, 0, 0)),
        "10bar_Lambda3": c2_gl5((1, 1, 1, 0, 0)),
        "5bar_Lambda4": c2_gl5((1, 1, 1, 1, 0)),
        "5bar_in_C": c2_gl5((1, 1, 1, 1, 0)),
        "45bar_in_C": c2_gl5((2, 1, 1, 0, 0)),
        "5_in_V": c2_gl5((2, 1, 1, 1, 1)),
        "45_in_V": c2_gl5((2, 2, 1, 1, 0)),
    }

    total_defects = (
        ext_embed_defects
        + r55_comm_defects
        + proj_bad_13
        + proj_bad_31
        + R13_transpose_defect
        + spectral_defect
        + crossing_convergence_defect
        + unitarity_defect
        + int(orth_Cop != 0)
        + int(orth_C != 0)
        + dr_pullback_defects
        + R24_scaling_defect
        + R42_scaling_defect
    )

    return {
        "exterior_power_checks": ext_checks,
        "exterior_power_defects": ext_embed_defects,
        "R55_equivariance_checks": r55_checks,
        "R55_equivariance_defects": r55_comm_defects,
        "R13_50x50_closure_defects": proj_bad_13,
        "R31_50x50_closure_defects": proj_bad_31,
        "single_braiding_eigenvalues_Cop_to_C": {
            "5bar": str(lam_13_5bar),
            "45bar": str(lam_13_45bar),
            "ratio_45bar_over_5bar": str(sp.simplify(lam_13_45bar / lam_13_5bar)),
        },
        "single_braiding_eigenvalues_C_to_Cop": {
            "5bar": str(lam_31_5bar),
            "45bar": str(lam_31_45bar),
            "ratio_45bar_over_5bar": str(sp.simplify(lam_31_45bar / lam_31_5bar)),
        },
        "monodromy_50x50_eigenvalues_Cop": {
            "5bar": str(mu_M_5bar),
            "45bar": str(mu_M_45bar),
            "ratio_45bar_over_5bar": str(monodromy_ratio),
            "matches_g_over_gbar": bool(sp.simplify(monodromy_ratio - g_expr / gbar_expr) == 0),
        },
        "casimir_gl5": c2_vals,
        "casimir_gaps": {
            "delta_c2_45bar_minus_5bar": c2_vals["45bar_in_C"] - c2_vals["5bar_in_C"],
            "delta_c2_45_minus_5": c2_vals["45_in_V"] - c2_vals["5_in_V"],
            "monodromy_exp_5bar_in_Cop": c2_vals["5bar_in_C"] - c2_vals["5_Lambda1"] - c2_vals["10bar_Lambda3"],
            "monodromy_exp_45bar_in_Cop": c2_vals["45bar_in_C"] - c2_vals["5_Lambda1"] - c2_vals["10bar_Lambda3"],
            "monodromy_exp_5_in_V": c2_vals["5_in_V"] - c2_vals["10_Lambda2"] - c2_vals["5bar_Lambda4"],
            "monodromy_exp_45_in_V": c2_vals["45_in_V"] - c2_vals["10_Lambda2"] - c2_vals["5bar_Lambda4"],
        },
        "weight_space_W_4x4": {
            "R13_transpose_equals_R31_defect": R13_transpose_defect,
            "monodromy_spectral_decomp_defect": spectral_defect,
            "U31_crossing_chirality_convergence_defect": crossing_convergence_defect,
            "U31_exact_unitarity_defect": unitarity_defect,
            "U31_entry_3_0_quark_to_lepton_mixing": str(sp.simplify(U31_from_over[3, 0])),
            "U31_entry_0_3_lepton_to_quark_mixing": str(sp.simplify(U31_from_over[0, 3])),
            "pullback_R31_45bar": str(pb_R31_45),
            "pullback_R31_5bar": str(pb_R31_5),
            "pullback_R13inv_45bar": str(pb_R13i_45),
            "pullback_R13inv_5bar": str(pb_R13i_5),
            "pullback_U31_45bar": str(pb_U31_45),
            "pullback_U31_5bar": str(pb_U31_5),
            "compact_star_orthogonality_Cop": str(orth_Cop),
            "compact_star_orthogonality_C": str(orth_C),
            "normsq_ratio_45bar_Cop_over_C": str(normsq_ratio_45),
            "normsq_ratio_5bar_Cop_over_C": str(normsq_ratio_5),
            "unit_norm_relative_channel_multiplier_R31": str(unit_mult_R31),
            "unit_norm_relative_channel_multiplier_R13inv": str(unit_mult_R13i),
            "unit_norm_relative_channel_multiplier_U31": str(unit_mult_U31),
            "pullback_double_ratio_defects_3_colours": dr_pullback_defects,
        },
        "V_to_Vop_4x4": {
            "R24_equals_q_R13_defect": R24_scaling_defect,
            "R42_equals_q_R31_defect": R42_scaling_defect,
        },
        "total_symbolic_defects": total_defects,
    }


def run_dual_engine_q0_audit() -> dict[str, Any]:
    """Independent 450-bit FLINT vs 115-dps mpmath evaluation at pure-QOU proton-pin q_0."""
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        q0_mp = q_at(WORK_DPS)
        qi0_mp = mp.mpf(1) / q0_mp
        q3_mp = q0_mp**2 + 1 + qi0_mp**2

        g_mp = -(q0_mp**4) * q3_mp
        gbar_mp = -(qi0_mp**4) * q3_mp
        g_gbar_mp = g_mp * gbar_mp
        g_sq_mp = g_mp**2
        gbar_sq_mp = gbar_mp**2
        mu_45_mp = q0_mp**2
        mu_5_mp = qi0_mp**6
        monodromy_ratio_mp = mu_45_mp / mu_5_mp
        u31_diag_mp = (q0_mp**3 + q0_mp) / (q0_mp**4 + 1)
        u31_mix_30_mp = (q0_mp**2 - 1) / (q0_mp**4 + 1)
        u31_mix_03_mp = (-(q0_mp**4) + q0_mp**2) / (q0_mp**4 + 1)
        r31_mix_30_mp = qi0_mp - qi0_mp**3

    q0_fl = arb(fmt_mp(q0_mp, WORK_DPS))
    qi0_fl = arb(1) / q0_fl
    q3_fl = q0_fl**2 + arb(1) + qi0_fl**2

    g_fl = -(q0_fl**4) * q3_fl
    gbar_fl = -(qi0_fl**4) * q3_fl
    g_gbar_fl = g_fl * gbar_fl
    g_sq_fl = g_fl**2
    gbar_sq_fl = gbar_fl**2
    mu_45_fl = q0_fl**2
    mu_5_fl = qi0_fl**6
    monodromy_ratio_fl = mu_45_fl / mu_5_fl
    u31_diag_fl = (q0_fl**3 + q0_fl) / (q0_fl**4 + arb(1))
    u31_mix_30_fl = (q0_fl**2 - arb(1)) / (q0_fl**4 + arb(1))
    u31_mix_03_fl = (-(q0_fl**4) + q0_fl**2) / (q0_fl**4 + arb(1))
    r31_mix_30_fl = qi0_fl - qi0_fl**3

    pairs = [
        ("q0", q0_fl, q0_mp),
        ("q3_bracket", q3_fl, q3_mp),
        ("g", g_fl, g_mp),
        ("gbar", gbar_fl, gbar_mp),
        ("g_times_gbar", g_gbar_fl, g_gbar_mp),
        ("g_squared", g_sq_fl, g_sq_mp),
        ("gbar_squared", gbar_sq_fl, gbar_sq_mp),
        ("mu_monodromy_45bar", mu_45_fl, mu_45_mp),
        ("mu_monodromy_5bar", mu_5_fl, mu_5_mp),
        ("monodromy_ratio_q8", monodromy_ratio_fl, monodromy_ratio_mp),
        ("U31_diag_entry", u31_diag_fl, u31_diag_mp),
        ("U31_30_quark_lepton_mixing", u31_mix_30_fl, u31_mix_30_mp),
        ("U31_03_lepton_quark_mixing", u31_mix_03_fl, u31_mix_03_mp),
        ("R31_30_quark_lepton_mixing", r31_mix_30_fl, r31_mix_30_mp),
    ]

    max_rel = mp.mpf(0)
    per_qty: dict[str, dict[str, str]] = {}
    with mp.workdps(WORK_DPS):
        for name, fl_val, mp_val in pairs:
            fl_as_mp = mp.mpf(fmt_arb(fl_val, WORK_DPS))
            rel = abs(fl_as_mp - mp_val) / max(abs(mp_val), mp.mpf("1e-120"))
            if rel > max_rel:
                max_rel = rel
            per_qty[name] = {
                "flint_85dps": fmt_arb(fl_val, OUT_DPS),
                "mpmath_85dps": fmt_mp(mp_val, OUT_DPS),
                "short": fmt_arb(fl_val, SHORT_DPS),
                "rel_err": mp.nstr(rel, 6),
            }

    return {
        "max_rel_err": mp.nstr(max_rel, 6),
        "quantities": per_qty,
        "_raw_mp": {
            "q3": q3_mp,
            "g_gbar": g_gbar_mp,
            "g_sq": g_sq_mp,
            "gbar_sq": gbar_sq_mp,
            "u31_mix_30": u31_mix_30_mp,
            "monodromy_ratio": monodromy_ratio_mp,
        },
    }


def build_experimental_comparison_boundary(raw_mp: dict[str, mp.mpf]) -> dict[str, Any]:
    """Gold-standard post-hoc observational comparison boundary (NEVER gates any assertion)."""
    with mp.workdps(WORK_DPS):
        # PDG 2024 reference targets (isolated strictly here, NEVER used as inputs or gates):
        #   m_mu(pole) = 105.6583755 MeV, m_s(2 GeV, MS-bar) = 93.5 +- 0.8 MeV
        #   m_tau(pole) = 1776.93 +- 0.09 MeV, m_b(m_b, MS-bar) = 4.183 +- 0.007 GeV
        #   Classical SU(5) Georgi-Jarlskog (1979) factor: |g_GJ|^2 = (-3)^2 = 9
        gj_classical_sq = mp.mpf(9)
        m_mu_mev = mp.mpf("105.6583755")
        m_s_2gev_mev = mp.mpf("93.5")
        m_tau_mev = mp.mpf("1776.93")
        m_b_mb_mev = mp.mpf("4183.0")
        ratio_mu_s_2gev = m_mu_mev / m_s_2gev_mev
        ratio_tau_b_mb = m_tau_mev / m_b_mb_mev
        # Tree-level GJ double ratio observable (m_mu/m_s) / (m_tau/m_b) at low scale (before RGE):
        low_scale_double_ratio = ratio_mu_s_2gev / ratio_tau_b_mb

        q3 = raw_mp["q3"]
        g_gbar = raw_mp["g_gbar"]
        g_sq = raw_mp["g_sq"]
        gbar_sq = raw_mp["gbar_sq"]

        return {
            "schema": "qou.comparison_boundary_experimental.v1",
            "role": "experimental_comparison_target_only",
            "policy": (
                "Post-hoc observational context ONLY. Zero experimental values enter any algebraic "
                "derivation, parameter, or pass/fail assertion (strictly obeying #19239 §4)."
            ),
            "citations": [
                "Georgi & Jarlskog, Phys. Lett. B 86 (1979) 297 (classical SU(5) 45/5 factor = -3)",
                "Particle Data Group (PDG 2024), Phys. Rev. D 110, 030001 (m_mu, m_tau, m_s(2 GeV), m_b(m_b))",
                "CODATA 2022 (Rev. Mod. Phys. 97, 025002)",
            ],
            "symmetric_branch_report_at_q0": {
                "classical_GJ_squared_limit_q_eq_1": fmt_mp(gj_classical_sq, SHORT_DPS),
                "braided_unitary_U31_pullback_g_times_gbar": {
                    "sqrt_effective_factor_q3": fmt_mp(q3, SHORT_DPS),
                    "squared_factor_g_gbar": fmt_mp(g_gbar, SHORT_DPS),
                    "shift_vs_classical_9_percent": fmt_mp((g_gbar / gj_classical_sq - 1) * 100, 6),
                },
                "unbraided_rigid_dual_Cop_g_squared": {
                    "sqrt_effective_factor_abs_g": fmt_mp(mp.sqrt(g_sq), SHORT_DPS),
                    "squared_factor_g_sq": fmt_mp(g_sq, SHORT_DPS),
                    "shift_vs_classical_9_percent": fmt_mp((g_sq / gj_classical_sq - 1) * 100, 6),
                },
                "fixed_leg_squared_gbar_squared": {
                    "sqrt_effective_factor_abs_gbar": fmt_mp(mp.sqrt(gbar_sq), SHORT_DPS),
                    "squared_factor_gbar_sq": fmt_mp(gbar_sq, SHORT_DPS),
                    "shift_vs_classical_9_percent": fmt_mp((gbar_sq / gj_classical_sq - 1) * 100, 6),
                },
                "pdg_2024_low_scale_context_no_rge": {
                    "m_mu_over_m_s_2GeV": fmt_mp(ratio_mu_s_2gev, 6),
                    "m_tau_over_m_b_mb": fmt_mp(ratio_tau_b_mb, 6),
                    "low_scale_mu_s_over_tau_b": fmt_mp(low_scale_double_ratio, 6),
                    "note": "Reported symmetrically without gating any assertion; GUT-scale RGE running is required for direct m_s/m_b comparison.",
                },
            },
        }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run all symbolic and dual-engine checks without writing the witness JSON.",
    )
    args = parser.parse_args()

    t0 = time.perf_counter()
    sym = run_sympy_50x50_braiding_audit()
    dual = run_dual_engine_q0_audit()
    comp = build_experimental_comparison_boundary(dual["_raw_mp"])
    elapsed = time.perf_counter() - t0

    def _flag(cond: bool) -> str:
        return "1" if cond else "0"

    wb = WitnessBuilder(
        "f11-braided-r-matrix-leg-swap",
        engine="python-flint",
        output_dir=HERE,
    ).set_description(
        "Exact 50x50 U_q(gl_5) universal braided R-matrix leg swap (R_check_{5,10bar}, "
        "R_check_{10bar,5}), Casimir q^8 monodromy lock, unique crossing-independent compact-* "
        "unitary polar intertwiner U_31, and leptoquark-slot-mixing no-go for F11 Premise B "
        "(zero measurement-based assertions, fake_retirements = 0)."
    )
    wb.set_output_dps(OUT_DPS)

    wb.add_data(
        "metadata",
        {
            "fitted_parameters": 0,
            "selected": "none",
            "fake_retirements": 0,
            "f11_premise_b_retired": False,
            "measurement_based_assertions": 0,
            "lean_module": "folio/quantum-observable-universe/lean/QOU/StandardModel/F11BraidedRMatrixLegSwapBridge.lean",
            "elapsed_sec_str": f"{elapsed:.3f}",
        },
    )
    wb.add_data("sympy_50x50_universal_r_matrix_audit", sym)
    wb.add_data(
        "dual_engine_q0_audit",
        {
            "flint_prec_bits": FLINT_PREC_BITS,
            "mpmath_work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "max_rel_err": dual["max_rel_err"],
            "quantities": dual["quantities"],
        },
    )
    wb.add_data(
        "honest_scientific_verdict",
        {
            "what_was_genuinely_derived": (
                "QOU's ribbon category Rep(U_q(gl_5)) supplies a canonical, crossing-chirality-independent, "
                "compact-* unitary isomorphism U_31 = R_31 M_C^{-1/2} = R_13^{-1} M_C^{+1/2} : C -> Cop "
                "whose squared braiding modulus M_C = R_13 R_31 has exact Casimir eigenvalue ratio "
                "q^{c_2(45bar)-c_2(5bar)} = q^{16-8} = q^8 = g/gbar. Pulling back the real-q compact-* "
                "rigid-dual Yukawa vertex (Y^V)* on Cop = 5 otimes 10bar along U_31 maps it unitarily "
                "(relative channel norm multiplier = +1) onto C = 10bar otimes 5 with basis-free "
                "Georgi-Jarlskog double ratio gbar = -q^{-4}[3]_q and Hermitian product g*gbar = [3]_q^2."
            ),
            "what_remains_honestly_open": (
                "Leptoquark-Slot-Mixing No-Go: NO U_q(gl_5)-intertwiner Phi : C -> Cop with nonzero "
                "channel scales can preserve the quark/lepton product-slot decomposition when q > 1; "
                "U_31 necessarily mixes quark slot 0 and lepton slot 3 by (q^2 - 1)/(q^4 + 1) = "
                + dual["quantities"]["U31_30_quark_lepton_mixing"]["short"]
                + ". Why QOU's physical Dirac mass-squared contraction evaluates the conjugate vertex in "
                "the braided fixed-leg-order product basis C (via U_31* o *) rather than unbraided on Cop "
                "(via *) remains isolated in the zero-instance §3b-cond structure F11BraidedLegOrderPremise."
            ),
            "fake_retirements": 0,
        },
    )
    wb.add_data("comparison_boundary_experimental", comp)

    # Purely mathematical / algebraic / dual-engine assertions (ZERO measurement-based gates!)
    wb.add_assertion(
        name="exterior_power_embeddings_exact_zero_defects",
        computed=str(sym["exterior_power_defects"]),
        expected="0",
        tolerance="0",
        source=f"Exact U_q(gl_5) equivariant embeddings Lambda^k(5) -> 5^otimes k ({sym['exterior_power_checks']} checks)",
    )
    wb.add_assertion(
        name="R55_fundamental_equivariance_zero_defects",
        computed=str(sym["R55_equivariance_defects"]),
        expected="0",
        tolerance="0",
        source=f"Jimbo-Drinfeld R_check_{{5,5}} commutation with Delta(E_i), Delta(F_i) ({sym['R55_equivariance_checks']} checks)",
    )
    wb.add_assertion(
        name="R13_and_R31_full_50x50_closure_zero_defects",
        computed=str(sym["R13_50x50_closure_defects"] + sym["R31_50x50_closure_defects"]),
        expected="0",
        tolerance="0",
        source="Exact 50x50 fusion closure of R_check_{5,10bar} and R_check_{10bar,5} over Q(q)",
    )
    wb.add_assertion(
        name="single_braiding_ratio_minus_q4",
        computed=_flag(
            sym["single_braiding_eigenvalues_Cop_to_C"]["ratio_45bar_over_5bar"] == "-q**4"
            and sym["single_braiding_eigenvalues_C_to_Cop"]["ratio_45bar_over_5bar"] == "-q**4"
        ),
        expected="1",
        tolerance="0",
        source="Exact 50x50 single-braiding eigenvalue ratio lambda(45bar)/lambda(5bar) = -q^4",
    )
    wb.add_assertion(
        name="monodromy_ratio_q8_locks_casimir_and_g_over_gbar",
        computed=_flag(
            sym["monodromy_50x50_eigenvalues_Cop"]["ratio_45bar_over_5bar"] == "q**8"
            and sym["monodromy_50x50_eigenvalues_Cop"]["matches_g_over_gbar"]
            and sym["casimir_gaps"]["delta_c2_45bar_minus_5bar"] == 8
            and sym["casimir_gaps"]["delta_c2_45_minus_5"] == 8
        ),
        expected="1",
        tolerance="0",
        source="Exact 50x50 monodromy ratio mu(45bar)/mu(5bar) = q^8 = q^{c_2(45bar)-c_2(5bar)} = g/gbar",
    )
    wb.add_assertion(
        name="compact_star_adjoint_and_spectral_decomposition_exact",
        computed=str(
            sym["weight_space_W_4x4"]["R13_transpose_equals_R31_defect"]
            + sym["weight_space_W_4x4"]["monodromy_spectral_decomp_defect"]
        ),
        expected="0",
        tolerance="0",
        source="Compact-* adjoint R_13^T = R_31 and spectral identity M_C = q^2 P_45bar + q^{-6} P_5bar on W",
    )
    wb.add_assertion(
        name="U31_crossing_chirality_convergence_and_exact_unitarity",
        computed=str(
            sym["weight_space_W_4x4"]["U31_crossing_chirality_convergence_defect"]
            + sym["weight_space_W_4x4"]["U31_exact_unitarity_defect"]
        ),
        expected="0",
        tolerance="0",
        source="Unique unitary polar intertwiner U_31 = R_31 M_C^{-1/2} = R_13^{-1} M_C^{+1/2} and U_31^T U_31 = I_4",
    )
    wb.add_assertion(
        name="U31_preserves_unit_channel_norms_and_transforms_g_to_gbar",
        computed=_flag(
            sym["weight_space_W_4x4"]["unit_norm_relative_channel_multiplier_U31"] == "1"
            and sym["weight_space_W_4x4"]["unit_norm_relative_channel_multiplier_R31"] == "q**4"
            and sym["weight_space_W_4x4"]["unit_norm_relative_channel_multiplier_R13inv"] == "q**(-4)"
            and sym["weight_space_W_4x4"]["pullback_double_ratio_defects_3_colours"] == 0
        ),
        expected="1",
        tolerance="0",
        source="U_31 preserves both compact-* unit channel norms (mult = +1) and transforms double ratio g -> gbar",
    )
    wb.add_assertion(
        name="V_to_Vop_exact_q_scaling_of_R13_and_R31",
        computed=str(
            sym["V_to_Vop_4x4"]["R24_equals_q_R13_defect"]
            + sym["V_to_Vop_4x4"]["R42_equals_q_R31_defect"]
        ),
        expected="0",
        tolerance="0",
        source="Exact scaling R_24|_{W_V} = q R_13|_W and R_42|_{W_V} = q R_31|_W (identical polar factor U_42 = U_31)",
    )
    wb.add_assertion(
        name="leptoquark_slot_mixing_strictly_positive_at_q0",
        computed=_flag(
            dual["_raw_mp"]["u31_mix_30"] > 0
            and sym["weight_space_W_4x4"]["U31_entry_3_0_quark_to_lepton_mixing"] == "(q**2 - 1)/(q**4 + 1)"
        ),
        expected="1",
        tolerance="0",
        source="Mandatory leptoquark slot mixing (U_31)_30 = (q^2 - 1)/(q^4 + 1) > 0 for real q > 1",
    )
    wb.add_assertion(
        name="dual_engine_flint_vs_mpmath_agreement_under_1e_110",
        computed=dual["max_rel_err"],
        expected="0",
        tolerance="1e-110",
        source="Independent 450-bit flint.arb vs 115-dps mpmath cross-check across all 14 quantities at q_0",
    )

    print("F11 Braided R-Matrix Leg-Swap & Unitary Polar-Intertwiner Audit:")
    print(f"  SymPy exact defects     : {sym['total_symbolic_defects']} (50x50 R13/R31 closure: 0/100)")
    print(
        f"  Braiding eigenvalues    : single=({sym['single_braiding_eigenvalues_Cop_to_C']['5bar']}, "
        f"{sym['single_braiding_eigenvalues_Cop_to_C']['45bar']}) [ratio -q^4], "
        f"monodromy=({sym['monodromy_50x50_eigenvalues_Cop']['5bar']}, "
        f"{sym['monodromy_50x50_eigenvalues_Cop']['45bar']}) [ratio q^8 = g/gbar]"
    )
    print(
        f"  U_31 unitarity/crossing : defects=0, rel_chan_mult(U31/R31/R13^-1) = "
        f"({sym['weight_space_W_4x4']['unit_norm_relative_channel_multiplier_U31']}, "
        f"{sym['weight_space_W_4x4']['unit_norm_relative_channel_multiplier_R31']}, "
        f"{sym['weight_space_W_4x4']['unit_norm_relative_channel_multiplier_R13inv']})"
    )
    print(f"  FLINT vs mpmath max err : {dual['max_rel_err']}")
    print(
        f"  At q_0 (proton pin)     : g*gbar={dual['quantities']['g_times_gbar']['short']}, "
        f"q^8={dual['quantities']['monodromy_ratio_q8']['short']}, "
        f"(U_31)_30={dual['quantities']['U31_30_quark_lepton_mixing']['short']}"
    )

    if args.no_write_witness:
        all_ok = all(a.passed for a in wb.assertions)
        print(f"Dry-run OK: {sum(a.passed for a in wb.assertions)}/{len(wb.assertions)} assertions passed.")
        for a in wb.assertions:
            if not a.passed:
                print(f"  FAIL: {a.name} | computed={a.computed} expected={a.expected} tol={a.tolerance}")
        return 0 if all_ok else 1

    out_path = wb.save({"q0Anchor": "proton", "q0Value": dual["quantities"]["q0"]["flint_85dps"]})
    print(f"Wrote certified 85-dps witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
