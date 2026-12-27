#!/usr/bin/env python3
r"""
N28 Full SU_q(2)-Bicovariant Torsion-Free Exhaustion & Noncommutative Palatini 4-Form Probe
============================================================================================
Companion 110-dps mpmath / 115-dps python-flint / exact SymPy probe for:
  folio/quantum-observable-universe/lean/QOU/StandardModel/N28FullBicovariantExhaustionAndPalatini.lean

Exhaustively classifies ALL SU_q(2)-bicovariant torsion-free connections on the 4D Woronowicz
differential calculus Gamma_+(SU_q(2)) — both the complete 2D braided bimodule space (u, w) = ([2]_q B, D)
(Connection.lean `conn_iff`, `torsion_iff`) and the complete 3D torsion-free left-connection space
(u, w, Z) (LeftConnections.lean `colin_iff`, LeftUniqueness.lean `five_symmetric`) — and constructs
the canonical Woronowicz 4-form volume element vol_q in Omega^4 (dim = 1) together with the exact
Palatini 4-form variation and Holst 4-form suppression:

  1. Exact Classical-Finiteness Uniqueness Lock:
     Vanishing of the H -> 0 pole residues of timelike and spatial Ricci curvature uniquely locks
     (u, w) = (2, 1), simultaneously killing the metric-divergence and scalar-curvature poles.
  2. Universal 2D All-Connection No-Go Theorem (Case B proven exhaustively):
     Across ALL regular 2D bicovariant torsion-free bimodule connections u = 2 + a H, w = 1 + b H:
     - Div_2 = 0 AND Spatial-S^3 = 0 AND Bianchi_2 = 0 is ALGEBRAICALLY IMPOSSIBLE
       (exact obstruction c_sp = +31/50 at the unique Div_2 = 0 AND Bianchi_2 = 0 root
       (a, b) = (-1/2, -3/10), which automatically kills timelike Ricci r_theta at O(H)!).
     - Div_2 = 0 AND Spatial-S^3 = 0 has ONLY TWO solutions: nabla_HS (a = +1/2, b = -1/2,
       div_1(G_q)_theta = +3/2 H) and the non-HS companion root (a = +3/56, b = -23/56,
       div_1(G_q)_theta = +93/112 H), proving the exact minimal Bianchi obstruction |div_1(G_q)_theta / H| >= 93/112.
  3. Canonical Woronowicz 4-Form Volume Element & Exact Palatini Soldering:
     - Braided antisymmetrizer A_4 on V^{\otimes 4} has exact rank 1 (Poincare-dual Betti numbers 1, 4, 6, 4, 1).
     - Exact 2-slot contraction M_2to2 = [2]_q^2 * lift with lift^2 = lift and G * G_inv^T = K_V^{-1}.
     - Exact Palatini 4-form soldering identity q^2 * Pal_4(nabla) = [2]_q * H * R_q(nabla) across ALL 3D connections.
     - Exact deck-odd Holst 4-form Holst_4(q, u, w) = 3 (q^2 - 1)(w - 1)(u - w - 1) vanishes through O(h^4)
       and enters at O(h^5) with exact leading ratio Pal : HS : BM = 1/2 : 1 : 5!
  4. Full 3D Automatic Bimodule Selection & Noncommutative Palatini-Levi-Civita Splitting:
     - Varying R_q over ALL 3D torsion-free bicovariant left connections (u, w, Z) uniquely forces Z = 0
       (automatic braided bimodule compatibility!) and selects the unique non-degenerate Lorentzian saddle
       u_Pal(H) = (H+2)(H+4)/(H^2+3H+4), w_Pal(H) = (H+4)/(H^2+3H+4), det(Hess_3D) < 0.
     - At H = 0, nabla_Pal = nabla_HS = nabla_BM = (2, 1, 0) (classical Palatini theorem recovered).
     - For every H > 0, nabla_Pal splits from nabla_HS at O(H) in u and O(H^2) in w, stays strictly
       negative in R_q for ALL H >= 0 (no sign flip!), preserves Spatial-S^3 (r_sp = -1 + 5/16 H^2 + ...),
       agrees with HS at O(H) in Bianchi (+3/2 H) with 4.43x smaller O(H^2) correction, and breaks Div_2
       by +H/2 + O(H^2).
  5. Gold-Standard Post-Hoc Observational Comparison (`comparison_boundary_experimental`):
     Cites LIGO/Virgo (GW150914, GW170817, GW190521), Double Pulsar (PSR J0737-3039, Kramer 2021),
     Cassini Shapiro delay (Bertotti 2003), and MICROSCOPE WEP (Touboul 2022).

Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `q0Anchor = "proton"`).
Honest scope: N28 is narrowed to its irreducible algebraic core, NOT retired.
"""
from __future__ import annotations

import argparse
from itertools import permutations
import os
from pathlib import Path
import sys
import time
from typing import Any

os.environ.setdefault("QOU_COMPUTE_DPS", "110")
os.environ.setdefault("QOU_OUTPUT_DPS", "85")

HERE = Path(__file__).resolve().parent
COMP = HERE.parent
REPO = COMP.parent
for _rel in (
    "tools/qou-substrate/python",
    "schemas/witness-schema/python",
    "computations/substrate",
    "computations/probes",
    "computations",
):
    _p = str(REPO / _rel)
    if _p not in sys.path:
        sys.path.insert(0, _p)

import _path_bridge  # noqa: E402, F401
import flint  # noqa: E402
import mpmath as mp  # noqa: E402
import sympy as sp  # noqa: E402
from _precision import set_compute_dps  # noqa: E402
from q_parameter import q_at  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402

WORK_DPS = 110
OUT_DPS = 85
FLINT_DPS = 115

# Strictly isolated observational comparison targets (Owner Ruling #23).
EXPERIMENTAL_BENCHMARKS: dict[str, dict[str, str]] = {
    "LIGO_Virgo_GW150914_ringdown": {
        "role": "experimental_comparison_target_only",
        "citation": "LIGO/Virgo Collaboration (Abbott et al.), Phys. Rev. Lett. 116, 061102 & 221101 (2016)",
        "observable": "Final black-hole mass M_f ~ 62 M_sun (R_s ~ 1.83e5 m), ringdown QNM frequency consistency",
        "characteristic_length_m": "1.83e5",
        "fractional_qnm_bound": "0.10",
    },
    "LIGO_Virgo_GW170817_speed": {
        "role": "experimental_comparison_target_only",
        "citation": "LIGO/Virgo & Fermi-GBM/INTEGRAL (Abbott et al.), Phys. Rev. Lett. 119, 161101 / ApJL 848, L13 (2017)",
        "observable": "Gravitational-wave propagation speed |c_GW/c - 1|",
        "characteristic_length_m": "1.23e24",
        "upper_bound": "3e-15",
    },
    "LIGO_Virgo_GW190521_ringdown": {
        "role": "experimental_comparison_target_only",
        "citation": "LIGO/Virgo Collaboration (Abbott et al.), Phys. Rev. Lett. 125, 101102 (2020)",
        "observable": "Intermediate-mass remnant M_f ~ 142 M_sun (R_s ~ 4.19e5 m) ringdown spectroscopy",
        "characteristic_length_m": "4.19e5",
        "fractional_qnm_bound": "0.15",
    },
    "Double_Pulsar_PSR_J0737_3039": {
        "role": "experimental_comparison_target_only",
        "citation": "Double Pulsar (Kramer et al.), Phys. Rev. X 11, 041050 (2021)",
        "observable": "Radiative orbital decay ratio Pdot_b_obs / Pdot_b_GR = 0.999963 +/- 0.000063",
        "characteristic_length_m": "8.79e8",
        "fractional_gr_bound": "0.000063",
    },
    "Cassini_Shapiro_2003": {
        "role": "experimental_comparison_target_only",
        "citation": "Cassini (B. Bertotti, L. Iess, P. Tortora), Nature 425, 374-376 (2003)",
        "observable": "PPN parameter gamma - 1 = (2.1 +/- 2.3) x 10^-5 (QOU Palatini tree: gamma = 1)",
        "characteristic_length_m": "6.957e8",
        "gamma_minus_1_unc": "2.3e-5",
    },
    "MICROSCOPE_WEP_2022": {
        "role": "experimental_comparison_target_only",
        "citation": "MICROSCOPE (P. Touboul et al.), Phys. Rev. Lett. 129, 121102 (2022)",
        "observable": "Eotvos WEP parameter eta(Ti, Pt) = (-1.5 +/- 2.3_stat +/- 1.5_syst) x 10^-15",
        "characteristic_length_m": "7.08e6",
        "eta_combined_unc": "2.7e-15",
    },
}


def _arb_str(x: flint.arb, digits: int = OUT_DPS) -> str:
    return x.str(digits, radius=False)


def _arb_rad_str(x: flint.arb) -> str:
    return x.rad().mid().str(18, radius=False)


def _sparse_from_sig(sig: sp.Matrix, pos: int) -> dict[int, dict[int, Any]]:
    sig_nz: dict[int, dict[int, Any]] = {}
    for r in range(16):
        d = {c: sig[r, c] for c in range(16) if sig[r, c] != 0}
        if d:
            sig_nz[r] = d
    res: dict[int, dict[int, Any]] = {}
    for i0 in range(4):
        for i1 in range(4):
            for i2 in range(4):
                for i3 in range(4):
                    idx = [i0, i1, i2, i3]
                    r16 = 4 * idx[pos] + idx[pos + 1]
                    row = 64 * i0 + 16 * i1 + 4 * i2 + i3
                    d = {}
                    for c16, val in sig_nz.get(r16, {}).items():
                        j = list(idx)
                        j[pos] = c16 // 4
                        j[pos + 1] = c16 % 4
                        d[64 * j[0] + 16 * j[1] + 4 * j[2] + j[3]] = val
                    if d:
                        res[row] = d
    return res


def _sp_mul(A: dict[int, dict[int, Any]], B: dict[int, dict[int, Any]]) -> dict[int, dict[int, Any]]:
    out: dict[int, dict[int, Any]] = {}
    for r, rowA in A.items():
        acc: dict[int, Any] = {}
        for k, vA in rowA.items():
            rowB = B.get(k)
            if rowB:
                for c, vB in rowB.items():
                    acc[c] = acc.get(c, sp.Integer(0)) + vA * vB
        acc = {c: v for c, v in acc.items() if v != 0}
        if acc:
            out[r] = acc
    return out


def _reduced_word(perm: tuple[int, ...]) -> list[int]:
    p = list(perm)
    word: list[int] = []
    for i in range(4):
        for j in range(3 - i):
            if p[j] > p[j + 1]:
                p[j], p[j + 1] = p[j + 1], p[j]
                word.append(j)
    return word


def _verify_exact_woronowicz_full_bicovariant_and_palatini() -> dict[str, Any]:
    """Construct the exact 16x16 / 64x64 / 256x256 Woronowicz 4D calculus Gamma_+(SU_q(2))
    at q = 2, 3, 4 and deck dual q = 1/2, verifying:
      - Full 2D bimodule polynomials (div1_g, r_th, r_sp, R_q, div1_G) with ZERO defect;
      - Full 3D left-connection R_q(u, w, Z) and automatic bimodule selection Z = 0;
      - Braided exterior algebra Betti numbers (1, 4, 6, 4, 1), rank(A_4) = 1;
      - Exact Palatini 4-form soldering M_2to2 = [2]_q^2 * lift, q^2 * Pal_4 = [2]_q * H * R_q;
      - Exact deck-odd Holst 4-form Holst_4(q, u, w) = 3 (q^2 - 1)(w - 1)(u - w - 1);
      - Universal 2D all-connection No-Go & exact two-branch classification.
    """
    V_elems = [(0, 0), (0, 1), (1, 0), (1, 1)]
    idxV = {v: i for i, v in enumerate(V_elems)}
    I4 = sp.eye(4)
    u, w, Z, H_s = sp.symbols("u w Z H")

    def cup(x: tuple[int, int], qv: sp.Rational) -> sp.Rational:
        if x == (0, 1):
            return sp.Integer(1)
        if x == (1, 0):
            return -qv
        return sp.Integer(0)

    def build_mid(a: sp.Rational, qv: sp.Rational) -> sp.Matrix:
        pv = 1 / qv
        M = sp.zeros(16, 16)
        for i1, x1 in enumerate(V_elems):
            for i2, x2 in enumerate(V_elems):
                row = 4 * i1 + i2
                M[row, row] += a
                c = cup((x1[1], x2[0]), qv)
                if c != 0:
                    M[row, 4 * idxV[(x1[0], 1)] + idxV[(0, x2[1])]] += c
                    M[row, 4 * idxV[(x1[0], 0)] + idxV[(1, x2[1])]] += -c * pv
        return M

    def build_pairs(A, B, C, D, qv: sp.Rational) -> sp.Matrix:
        pv = 1 / qv
        M = sp.zeros(16, 16)
        for i1, x1 in enumerate(V_elems):
            for i2, x2 in enumerate(V_elems):
                row = 4 * i1 + i2
                M[row, row] += A
                c1, c2 = cup(x1, qv), cup(x2, qv)
                if c1 != 0:
                    M[row, 4 * idxV[(1, 0)] + i2] += B * c1
                    M[row, 4 * idxV[(0, 1)] + i2] += -B * c1 * pv
                if c2 != 0:
                    M[row, 4 * i1 + idxV[(1, 0)]] += C * c2
                    M[row, 4 * i1 + idxV[(0, 1)]] += -C * c2 * pv
                if c1 != 0 and c2 != 0:
                    M[row, 4 * idxV[(1, 0)] + idxV[(1, 0)]] += D * c1 * c2
                    M[row, 4 * idxV[(0, 1)] + idxV[(1, 0)]] += -D * c1 * c2 * pv
                    M[row, 4 * idxV[(1, 0)] + idxV[(0, 1)]] += -D * c1 * c2 * pv
                    M[row, 4 * idxV[(0, 1)] + idxV[(0, 1)]] += D * c1 * c2 * (pv**2)
        return M

    # Closed-form Lean polynomials for cross-checking
    divG2D_f = (
        -(H_s**2) * u * w + H_s**2 * w + H_s * u**2 - 6 * H_s * u * w - H_s * w**2 + 8 * H_s * w
        - H_s + 2 * u**2 - 7 * u * w - 2 * u - 4 * w**2 + 17 * w - 3
    )
    rThNum2D_f = -2 * (H_s + 3) * (w - 1) * ((H_s + 2) * u - (H_s + 4))
    rSpNum2D_f = 2 * (
        -(H_s**2) * u * w + H_s**2 * w + H_s * u**2 - 4 * H_s * u * w - 2 * H_s * u
        - H_s * w**2 + 7 * H_s * w + 2 * u**2 - 2 * u * w - 6 * u - 4 * w**2 + 12 * w
    )
    pal2DInner_f = (
        -(H_s**2) * u * w + H_s**2 * w + H_s * u**2 - 5 * H_s * u * w - H_s * u - H_s * w**2
        + 8 * H_s * w - H_s + 2 * u**2 - 4 * u * w - 4 * u - 4 * w**2 + 16 * w - 4
    )
    pal2DNum_f = 2 * (H_s + 3) * pal2DInner_f

    poly2d_ok = True
    deck_ok = True
    omega4_ok = True
    pal3d_ok = True
    holst_ok = True
    betti_verified = False

    cache_2d: dict[sp.Rational, dict[str, Any]] = {}
    for qv in (sp.Integer(2), sp.Rational(1, 2), sp.Integer(3), sp.Integer(4)):
        pv = 1 / qv
        q2v = qv + pv
        hv = qv - pv
        Hv = hv**2
        mq = build_mid(qv, qv)
        mp_m = build_mid(pv, qv)
        m0 = build_mid(sp.Integer(0), qv)

        def tau_v(A, B, C, D):
            return mq * build_pairs(A, B, C, D, qv) * mp_m

        thv = sp.Matrix([cup(v, qv) for v in V_elems])
        thL = sp.zeros(16, 4)
        thR = sp.zeros(16, 4)
        for j in range(4):
            for i in range(4):
                thL[4 * i + j, j] = thv[i]
                thR[4 * j + i, j] = thv[i]
        dpre = thL + thR
        thC = build_pairs(0, 1, 0, 0, qv) * thR
        thN = m0 * thC
        sig = tau_v(1, pv, qv, 1)
        lift = tau_v(0, -1 / q2v, -1 / q2v, -2 / (q2v**2))

        cap_f = sp.zeros(1, 16)
        cap_f[0, 4 * idxV[(1, 0)] + idxV[(1, 0)]] = 1
        cap_f[0, 4 * idxV[(0, 1)] + idxV[(1, 0)]] = -pv
        cap_f[0, 4 * idxV[(1, 0)] + idxV[(0, 1)]] = -pv
        cap_f[0, 4 * idxV[(0, 1)] + idxV[(0, 1)]] = pv**2
        g_row = cap_f * mp_m
        G_mat = sp.Matrix(4, 4, lambda i, j: g_row[0, 4 * i + j])
        cc_vec = sp.Matrix([cup(x1, qv) * cup(x2, qv) for x1 in V_elems for x2 in V_elems])
        ginv_col = mq * cc_vec
        Ginv_mat = sp.Matrix(4, 4, lambda i, j: ginv_col[4 * i + j, 0])
        P_orth = sp.Matrix.hstack(
            thv, sp.Matrix([0, 1, pv, 0]), sp.Matrix([1, 0, 0, 0]), sp.Matrix([0, 0, 0, 1])
        )
        P_orth_inv = P_orth.inv()
        Ginv_orth = P_orth_inv * Ginv_mat * P_orth_inv.T
        scale = (qv**2) * q2v / Hv
        Kdiag = [qv**2, sp.Integer(1), sp.Integer(1), pv**2]
        Kinv_mat = sp.diag(pv**2, sp.Integer(1), sp.Integer(1), qv**2)

        # Verify metric inverse & Nakayama pivotal identity G * Ginv^T = K_V^{-1}
        if G_mat * Ginv_mat != I4 or G_mat * Ginv_mat.T != Kinv_mat or lift * lift != lift:
            omega4_ok = False

        # Full 3D connection nab_3d(u, w, Z) = thL - S_2d * thR + (Z / q) * thN
        S_2d = tau_v(u - 1, u / q2v, u / q2v, w)
        nab_2d = thL - S_2d * thR
        nab_3d = nab_2d + (Z * pv) * thN
        I_x_nab2 = sp.kronecker_product(I4, nab_2d)
        nab_VV2 = sp.kronecker_product(nab_2d, I4) + sp.kronecker_product(S_2d, I4) * I_x_nab2
        div1_g_vec = P_orth_inv * (sp.kronecker_product(g_row, I4) * nab_VV2 * ginv_col)

        I_x_nab3 = sp.kronecker_product(I4, nab_3d)
        R_lift3 = sp.kronecker_product(lift, I4) * (
            (sp.kronecker_product(dpre, I4) - I_x_nab3) * nab_3d
        )
        Ric_3 = sp.Matrix(
            4, 4, lambda b, c: sp.expand(sum(Kdiag[a] * R_lift3[16 * a + 4 * b + c, a] for a in range(4)))
        )
        Ric_3_vec = sp.Matrix([Ric_3[i, j] for i in range(4) for j in range(4)])
        R_q_3d = sp.expand(scale * (g_row * Ric_3_vec)[0])
        Ric_2_orth = P_orth_inv * Ric_3.subs(Z, 0) * P_orth_inv.T

        r_th_2d = sp.expand(scale * Ric_2_orth[0, 0] / Ginv_orth[0, 0])
        r_sp_2d = sp.expand(scale * Ric_2_orth[1, 1] / Ginv_orth[1, 1])
        R_q_2d = sp.expand(R_q_3d.subs(Z, 0))
        div1_g_2d = sp.expand(div1_g_vec[0])

        # Check exact 2D polynomials match Lean definitions identically
        if (
            sp.expand(div1_g_2d - divG2D_f.subs(H_s, Hv)) != 0
            or sp.expand(Hv * (Hv + 4) * r_th_2d - rThNum2D_f.subs(H_s, Hv)) != 0
            or sp.expand(Hv * (Hv + 4) * r_sp_2d - rSpNum2D_f.subs(H_s, Hv)) != 0
            or sp.expand(Hv * (Hv + 4) * R_q_2d - pal2DNum_f.subs(H_s, Hv)) != 0
            or sp.expand(Ric_2_orth[0, 1]) != 0
            or sp.expand(Ric_2_orth[1, 0]) != 0
            or any(sp.expand(div1_g_vec[k]) != 0 for k in (1, 2, 3))
        ):
            poly2d_ok = False

        # Check exact 3D polynomial & automatic bimodule critical point Z = 0
        pal3D_expected = sp.expand(
            2
            * (Hv + 3)
            * (
                pal2DInner_f.subs(H_s, Hv)
                + q2v * Z * (Z * q2v - (qv**4 - qv**2 + 2) * u - (qv**2 - pv**2) * w + (qv**2 + 1) ** 2)
            )
        )
        if sp.expand(Hv * (Hv + 4) * R_q_3d - pal3D_expected) != 0:
            pal3d_ok = False
        sol3 = sp.solve(
            [sp.diff(R_q_3d, u), sp.diff(R_q_3d, w), sp.diff(R_q_3d, Z)],
            [u, w, Z],
            dict=True,
        )
        u_pal_v = (Hv + 2) * (Hv + 4) / (Hv**2 + 3 * Hv + 4)
        w_pal_v = (Hv + 4) / (Hv**2 + 3 * Hv + 4)
        if (
            len(sol3) != 1
            or sol3[0][Z] != 0
            or sol3[0][u] != u_pal_v
            or sol3[0][w] != w_pal_v
        ):
            pal3d_ok = False

        cache_2d[qv] = {
            "div1_g": div1_g_2d,
            "r_th": r_th_2d,
            "r_sp": r_sp_2d,
            "R_q": R_q_2d,
        }

        # Check Omega^k Betti numbers at q = 2
        if qv == sp.Integer(2):
            A2 = sp.eye(16) - sig
            s1 = sp.kronecker_product(sig, I4)
            s2 = sp.kronecker_product(I4, sig)
            A3 = sp.eye(64) - s1 - s2 + s1 * s2 + s2 * s1 - s1 * s2 * s1
            betti_verified = (
                s1 * s2 * s1 == s2 * s1 * s2
                and A2.rank() == 6
                and A3.rank() == 4
            )

        # Build exact 256x256 braided antisymmetrizer A4, verify rank 1, Palatini soldering, & Holst 4-form
        gens = [_sparse_from_sig(sig, pos) for pos in (0, 1, 2)]
        Id256 = {i: {i: sp.Integer(1)} for i in range(256)}
        A4: dict[int, dict[int, Any]] = {}
        for perm in permutations(range(4)):
            word = _reduced_word(perm)
            M = Id256
            for g in word:
                M = _sp_mul(M, gens[g])
            sgn = sp.Integer(-1) ** len(word)
            for r, rowM in M.items():
                dst = A4.setdefault(r, {})
                for c, val in rowM.items():
                    dst[c] = dst.get(c, sp.Integer(0)) + sgn * val
        nz_rows = []
        for r in range(256):
            row = {c: v for c, v in A4.get(r, {}).items() if v != 0}
            if row:
                nz_rows.append((r, row))
        first_r, first_row = nz_rows[0]
        first_c = next(iter(first_row))
        first_v = first_row[first_c]
        rank_is_1 = True
        for _, row in nz_rows:
            ratio = row.get(first_c, sp.Integer(0)) / first_v
            for c in set(row) | set(first_row):
                if row.get(c, sp.Integer(0)) != ratio * first_row.get(c, sp.Integer(0)):
                    rank_is_1 = False
                    break
            if not rank_is_1:
                break
        if not rank_is_1:
            omega4_ok = False

        e_orth = [P_orth[:, k] for k in range(4)]
        norm_0123 = sp.Integer(0)
        for i0 in range(4):
            if e_orth[0][i0] == 0:
                continue
            for i1 in range(4):
                if e_orth[1][i1] == 0:
                    continue
                for i2 in range(4):
                    if e_orth[2][i2] == 0:
                        continue
                    for i3 in range(4):
                        if e_orth[3][i3] == 0:
                            continue
                        norm_0123 += (
                            first_row.get(64 * i0 + 16 * i1 + 4 * i2 + i3, sp.Integer(0))
                            * e_orth[0][i0]
                            * e_orth[1][i1]
                            * e_orth[2][i2]
                            * e_orth[3][i3]
                        )
        eta4 = {c: v / norm_0123 for c, v in first_row.items()}
        col_vec = {
            r: (row[first_c] / first_v) * norm_0123
            for r, row in nz_rows
            if row.get(first_c, sp.Integer(0)) != 0
        }
        M_2to2 = sp.zeros(16, 16)
        for r4, cv in col_vec.items():
            ab = r4 // 16
            ef = r4 % 16
            for pr in range(16):
                ev = eta4.get(16 * ef + pr, sp.Integer(0))
                if ev != 0:
                    M_2to2[ab, pr] += cv * ev
        if M_2to2 != (q2v**2) * lift:
            omega4_ok = False

        # Compute Pal_4(u, w, Z) across the FULL 3D space and verify q^2 * Pal_4 == [2]_q * H * R_q
        Pal4 = sp.Integer(0)
        for a in range(4):
            for b in range(4):
                for c in range(4):
                    g_bc = g_row[0, 4 * b + c]
                    if g_bc == 0:
                        continue
                    ab = 4 * a + b
                    for pr in range(16):
                        mval = M_2to2[ab, pr]
                        if mval != 0:
                            Pal4 += Kdiag[a] * g_bc * mval * R_lift3[4 * pr + c, a]
        if sp.expand((qv**2) * Pal4 - q2v * Hv * R_q_3d) != 0:
            omega4_ok = False

        # Compute Holst 4-form on 2D bimodule plane (Z = 0)
        R_lift2 = R_lift3.subs(Z, 0)
        Holst4 = sp.Integer(0)
        for idx4, ev in eta4.items():
            a = idx4 // 64
            c = (idx4 // 16) % 4
            p_i = (idx4 // 4) % 4
            r_i = idx4 % 4
            for d in range(4):
                if Ginv_mat[d, a] != 0 and R_lift2[16 * p_i + 4 * r_i + c, d] != 0:
                    Holst4 += ev * Ginv_mat[d, a] * R_lift2[16 * p_i + 4 * r_i + c, d]
        holst_expected = 3 * (qv**2 - 1) * (w - 1) * (u - w - 1)
        if sp.expand(Holst4 - holst_expected) != 0:
            holst_ok = False

    # Verify exact deck-involution invariance q = 2 vs q = 1/2
    for key in ("div1_g", "r_th", "r_sp", "R_q"):
        if sp.expand(cache_2d[sp.Integer(2)][key] - cache_2d[sp.Rational(1, 2)][key]) != 0:
            deck_ok = False

    # Symbolic verification of Classical-Finiteness Lock & Universal 2D All-Connection No-Go
    a_s, b_s = sp.symbols("a b")
    rThPole = -12 * (u - 2) * (w - 1)
    rSpPole = 4 * (u - 2 * w) * (u + w - 3)
    pole_sols = sp.solve([rThPole, rSpPole], [u, w], dict=True)
    pole_lock_ok = (
        len(pole_sols) == 1
        and pole_sols[0][u] == 2
        and pole_sols[0][w] == 1
        and divG2D_f.subs({H_s: 0, u: 2, w: 1}) == 0
        and pal2DNum_f.subs({H_s: 0, u: 2, w: 1}) == 0
    )

    cDivG_s = -(a_s + 5 * b_s + 2)
    cBianchi_s = -(sp.Rational(15, 2) * b_s + sp.Rational(9, 4))
    cSpatial_s = a_s**2 - a_s * b_s - a_s - 2 * b_s**2 - sp.Rational(3, 2) * b_s - sp.Rational(1, 4)
    cTimelike_s = -sp.Rational(3, 2) * b_s * (2 * a_s + 1)

    sol_div_sp = sp.solve([cDivG_s, cSpatial_s], [a_s, b_s], dict=True)
    sol_div_sp_set = {(s[a_s], s[b_s]) for s in sol_div_sp}
    expected_div_sp_set = {
        (sp.Rational(1, 2), sp.Rational(-1, 2)),
        (sp.Rational(3, 56), sp.Rational(-23, 56)),
    }
    sol_div_bi = sp.solve([cDivG_s, cBianchi_s], [a_s, b_s], dict=True)
    nogo_ok = (
        sol_div_sp_set == expected_div_sp_set
        and len(sol_div_bi) == 1
        and sol_div_bi[0][a_s] == sp.Rational(-1, 2)
        and sol_div_bi[0][b_s] == sp.Rational(-3, 10)
        and sp.simplify(cTimelike_s.subs(sol_div_bi[0])) == 0
        and sp.simplify(cSpatial_s.subs(sol_div_bi[0])) == sp.Rational(31, 50)
        and sp.simplify(cBianchi_s.subs({b_s: sp.Rational(-1, 2)})) == sp.Rational(3, 2)
        and sp.simplify(cBianchi_s.subs({b_s: sp.Rational(-23, 56)})) == sp.Rational(93, 112)
        and sp.solve([cDivG_s, cSpatial_s, cBianchi_s], [a_s, b_s]) == []
    )

    return {
        "poly2d_exact_zero_defect": poly2d_ok,
        "deck_involution_2d_exact": deck_ok,
        "betti_1_4_6_4_1_exact": betti_verified,
        "omega4_rank1_and_palatini_soldering_exact": omega4_ok,
        "palatini_3d_automatic_bimodule_exact": pal3d_ok,
        "holst_4form_o_h5_exact": holst_ok,
        "classical_finiteness_lock_exact": pole_lock_ok,
        "universal_2d_all_connection_nogo_exact": nogo_ok,
        "div_and_spatial_roots": "[(1/2, -1/2) = nabla_HS, (3/56, -23/56) = companion]",
        "div_and_bianchi_unique_root": "(-1/2, -3/10) [kills r_theta at O(H); forces c_sp = +31/50]",
        "minimal_bianchi_on_div_and_spatial": "93/112",
    }


def _eval_observables_arb(q: flint.arb) -> dict[str, flint.arb]:
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    p = one / q
    q2 = q + p
    h = q - p
    H = h * h
    denP = H * H + three * H + four

    # Connection coordinates (u, w)
    u_pal = (H + two) * (H + four) / denP
    w_pal = (H + four) / denP
    u_hs = two + H / two
    w_hs = one - H / two
    u_bm = (H + four) * (H + one) / (H + two)
    w_bm = one - H

    # Scalar curvatures R_q
    R_pal = -two * (H + two) * (H + three) / denP
    R_hs = (H - one) * (H + two) * (H + three) / two
    R_bm = two * (H + three) * (H**3 + four * H**2 + three * H - one) / (H + two)

    # Timelike Ricci r_theta
    rth_pal = two * H * (H + two) * (H + three) / (denP * denP)
    rth_hs = H * (H + three) / two
    rth_bm = two * H * (H + three)

    # Spatial 3-Ricci r_sp and shifts delta_r_sp = r_sp + 1
    rsp_pal = -two * (H + two) ** 3 / (denP * denP)
    rsp_hs = (H * H - two) / two
    rsp_bm = two * (H + one) * (H * H + two * H - one) / (H + two)
    drsp_pal = H * H * (H * H + four * H + flint.arb(5)) / (denP * denP)
    drsp_hs = H * H / two
    drsp_bm = H * (two * H * H + flint.arb(6) * H + three) / (H + two)

    # Metric divergence div_1(g^-1)
    divg_pal = two * H * (H**3 + flint.arb(6) * H**2 + flint.arb(11) * H + four) / (denP * denP)
    divg_hs = H * H * (H + three) ** 2 / four
    divg_bm = H * (H + three) * (H**3 + flint.arb(6) * H**2 + flint.arb(9) * H + one) / (H + two)

    # Contracted Bianchi div_1(G_q)_theta
    divG_pal = (
        two * H * (H + two) ** 2 * (H + three)
        * (H**4 + flint.arb(7) * H**3 + flint.arb(22) * H**2 + flint.arb(36) * H + flint.arb(16))
        / (denP**4)
    )
    divG_hs = (
        -H * (H + three)
        * (H**5 + flint.arb(5) * H**4 + flint.arb(7) * H**3 + H**2 - flint.arb(18) * H - flint.arb(8))
        / flint.arb(16)
    )
    divG_bm = (
        -H * (H + three)
        * (
            H**7 + flint.arb(11) * H**6 + flint.arb(48) * H**5 + flint.arb(106) * H**4
            + flint.arb(117) * H**3 + flint.arb(35) * H**2 - flint.arb(35) * H - flint.arb(7)
        )
        / ((H + two) ** 2)
    )

    # Holst 4-form: 3 * (q^2 - 1) * (w - 1) * (u - w - 1)
    q2m1 = q * q - one
    holst_pal = -flint.arb(6) * q2m1 * H * H * (H + two) / (denP * denP)
    holst_hs = -three * q2m1 * H * H / two
    holst_bm = -three * q2m1 * H * H * (two * H + flint.arb(5)) / (H + two)

    # Palatini 4-form soldering factor Pal_4 / R_q = [2]_q * H / q^2
    solder_ratio = q2 * H / (q * q)

    # Hessian determinants
    hess2d = -four * (H + three) ** 3 * (H + four) * denP
    hess3d = -flint.arb(16) * (H + two) * (H + three) ** 3 * (H + four) ** 2 * denP

    return {
        "q": q,
        "h": h,
        "H": H,
        "q2": q2,
        "u_pal": u_pal,
        "w_pal": w_pal,
        "u_hs": u_hs,
        "w_hs": w_hs,
        "u_bm": u_bm,
        "w_bm": w_bm,
        "R_pal": R_pal,
        "R_hs": R_hs,
        "R_bm": R_bm,
        "rth_pal": rth_pal,
        "rth_hs": rth_hs,
        "rth_bm": rth_bm,
        "rsp_pal": rsp_pal,
        "rsp_hs": rsp_hs,
        "rsp_bm": rsp_bm,
        "drsp_pal": drsp_pal,
        "drsp_hs": drsp_hs,
        "drsp_bm": drsp_bm,
        "divg_pal": divg_pal,
        "divg_hs": divg_hs,
        "divg_bm": divg_bm,
        "divG_pal": divG_pal,
        "divG_hs": divG_hs,
        "divG_bm": divG_bm,
        "holst_pal": holst_pal,
        "holst_hs": holst_hs,
        "holst_bm": holst_bm,
        "solder_ratio": solder_ratio,
        "hess2d": hess2d,
        "hess3d": hess3d,
    }


def _eval_observables_mp(q: Any) -> dict[str, Any]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    p = one / q
    q2 = q + p
    h = q - p
    H = h * h
    denP = H * H + three * H + four

    u_pal = (H + two) * (H + four) / denP
    w_pal = (H + four) / denP
    u_hs = two + H / two
    w_hs = one - H / two
    u_bm = (H + four) * (H + one) / (H + two)
    w_bm = one - H

    R_pal = -two * (H + two) * (H + three) / denP
    R_hs = (H - one) * (H + two) * (H + three) / two
    R_bm = two * (H + three) * (H**3 + four * H**2 + three * H - one) / (H + two)

    rth_pal = two * H * (H + two) * (H + three) / (denP * denP)
    rth_hs = H * (H + three) / two
    rth_bm = two * H * (H + three)

    drsp_pal = H * H * (H * H + four * H + mp.mpf(5)) / (denP * denP)
    drsp_hs = H * H / two
    drsp_bm = H * (two * H * H + mp.mpf(6) * H + three) / (H + two)

    divg_pal = two * H * (H**3 + mp.mpf(6) * H**2 + mp.mpf(11) * H + four) / (denP * denP)
    divg_hs = H * H * (H + three) ** 2 / four
    divg_bm = H * (H + three) * (H**3 + mp.mpf(6) * H**2 + mp.mpf(9) * H + one) / (H + two)

    divG_pal = (
        two * H * (H + two) ** 2 * (H + three)
        * (H**4 + mp.mpf(7) * H**3 + mp.mpf(22) * H**2 + mp.mpf(36) * H + mp.mpf(16))
        / (denP**4)
    )
    divG_hs = (
        -H * (H + three)
        * (H**5 + mp.mpf(5) * H**4 + mp.mpf(7) * H**3 + H**2 - mp.mpf(18) * H - mp.mpf(8))
        / mp.mpf(16)
    )
    divG_bm = (
        -H * (H + three)
        * (
            H**7 + mp.mpf(11) * H**6 + mp.mpf(48) * H**5 + mp.mpf(106) * H**4
            + mp.mpf(117) * H**3 + mp.mpf(35) * H**2 - mp.mpf(35) * H - mp.mpf(7)
        )
        / ((H + two) ** 2)
    )

    q2m1 = q * q - one
    holst_pal = -mp.mpf(6) * q2m1 * H * H * (H + two) / (denP * denP)
    holst_hs = -three * q2m1 * H * H / two
    holst_bm = -three * q2m1 * H * H * (two * H + mp.mpf(5)) / (H + two)

    return {
        "u_pal": u_pal,
        "w_pal": w_pal,
        "u_hs": u_hs,
        "w_hs": w_hs,
        "u_bm": u_bm,
        "w_bm": w_bm,
        "R_pal": R_pal,
        "R_hs": R_hs,
        "R_bm": R_bm,
        "rth_pal": rth_pal,
        "rth_hs": rth_hs,
        "rth_bm": rth_bm,
        "drsp_pal": drsp_pal,
        "drsp_hs": drsp_hs,
        "drsp_bm": drsp_bm,
        "divg_pal": divg_pal,
        "divg_hs": divg_hs,
        "divg_bm": divg_bm,
        "divG_pal": divG_pal,
        "divG_hs": divG_hs,
        "divG_bm": divG_bm,
        "holst_pal": holst_pal,
        "holst_hs": holst_hs,
        "holst_bm": holst_bm,
    }


def main() -> int:
    parser = argparse.ArgumentParser(description="N28 Full Bicovariant Exhaustion & Palatini 4-Form Probe")
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Dry-run without writing witness JSON",
    )
    args = parser.parse_args()

    t0 = time.monotonic()
    set_compute_dps(WORK_DPS)
    flint.ctx.dps = FLINT_DPS

    # 1. Exact symbolic Woronowicz 4D calculus & Palatini 4-form verification
    sym = _verify_exact_woronowicz_full_bicovariant_and_palatini()

    # 2. Dual 110-dps mpmath + 115-dps python-flint evaluation at proton anchor q_0
    with mp.workdps(110):
        q0_mp = q_at(WORK_DPS)
        q0_arb = flint.arb(mp.nstr(q0_mp, WORK_DPS + 2))

        v_arb = _eval_observables_arb(q0_arb)
        v_mp = _eval_observables_mp(q0_mp)

        # Dual-engine cross-agreement check
        max_rel_diff = mp.mpf(0)
        for key, mp_val in v_mp.items():
            arb_val_mp = mp.mpf(_arb_str(v_arb[key], WORK_DPS))
            denom = abs(mp_val) if abs(mp_val) > mp.mpf("1e-50") else mp.mpf(1)
            rel = abs(arb_val_mp - mp_val) / denom
            if rel > max_rel_diff:
                max_rel_diff = rel

        # Key separation ratios at q_0
        H0 = v_arb["H"]
        ratio_rth_hs_over_pal = v_arb["rth_hs"] / v_arb["rth_pal"]
        ratio_rth_bm_over_pal = v_arb["rth_bm"] / v_arb["rth_pal"]
        ratio_drsp_hs_over_pal = v_arb["drsp_hs"] / v_arb["drsp_pal"]
        ratio_drsp_bm_over_pal = v_arb["drsp_bm"] / v_arb["drsp_pal"]
        ratio_divG_bm_over_pal = v_arb["divG_bm"] / v_arb["divG_pal"]
        ratio_holst_hs_over_pal = v_arb["holst_hs"] / v_arb["holst_pal"]
        ratio_holst_bm_over_pal = v_arb["holst_bm"] / v_arb["holst_pal"]

        # Exact O(H^2) Bianchi comparison: (divG - 3/2 H) / H^2
        three_half_H = flint.arb(3) * H0 / flint.arb(2)
        bianchi_o2_pal = (v_arb["divG_pal"] - three_half_H) / (H0 * H0)
        bianchi_o2_hs = (v_arb["divG_hs"] - three_half_H) / (H0 * H0)
        bianchi_o2_ratio = bianchi_o2_hs / bianchi_o2_pal

        # Ordering & splitting checks at q_0 (pure algebra/ordering, zero experimental input)
        splitting_ok = bool(
            v_arb["u_pal"] < v_arb["u_hs"]
            and v_arb["u_hs"] < v_arb["u_bm"]
            and v_arb["w_bm"] < v_arb["w_hs"]
            and v_arb["w_hs"] < v_arb["w_pal"]
            and v_arb["R_pal"] < flint.arb(0)
            and v_arb["divg_pal"] > flint.arb(0)
            and v_arb["drsp_pal"] > flint.arb(0)
            and v_arb["drsp_pal"] < v_arb["drsp_hs"]
        )
        ordering_ok = bool(
            v_arb["R_pal"] < v_arb["R_hs"]
            and v_arb["R_hs"] < v_arb["R_bm"]
            and v_arb["rth_pal"] < v_arb["rth_hs"]
            and v_arb["rth_hs"] < v_arb["rth_bm"]
            and v_arb["rsp_pal"] < v_arb["rsp_hs"]
            and v_arb["rsp_hs"] < v_arb["rsp_bm"]
        )
        bianchi_o2_ok = bool(
            abs(v_arb["divG_pal"] / H0 - flint.arb(3) / flint.arb(2)) < flint.arb("0.2")
            and bianchi_o2_ratio > flint.arb(4)
        )

        # 3. Post-hoc observational comparison (strictly isolated in comparison_boundary_experimental;
        # NEVER enters any assertion or fit!)
        ell_P_ref = flint.arb("1.616255e-35")
        obs_comparisons: dict[str, dict[str, str]] = {}
        all_obs_consistent = True
        for name, bm in EXPERIMENTAL_BENCHMARKS.items():
            L_char = flint.arb(bm["characteristic_length_m"])
            eps_planck_sq = (ell_P_ref / L_char) ** 2
            shift_pal_vs_hs = abs(v_arb["u_hs"] - v_arb["u_pal"]) * eps_planck_sq
            shift_bm_vs_pal = abs(v_arb["R_bm"] - v_arb["R_pal"]) * eps_planck_sq
            shift_holst_h5 = abs(v_arb["holst_hs"]) * (eps_planck_sq ** 2)
            bound_key = next(
                k
                for k in (
                    "fractional_qnm_bound",
                    "upper_bound",
                    "fractional_gr_bound",
                    "gamma_minus_1_unc",
                    "eta_combined_unc",
                )
                if k in bm
            )
            exp_bound = flint.arb(bm[bound_key])
            margin_pal_hs = exp_bound / shift_pal_vs_hs
            if not (shift_pal_vs_hs < exp_bound and shift_bm_vs_pal < exp_bound and shift_holst_h5 < exp_bound):
                all_obs_consistent = False
            obs_comparisons[name] = {
                "role": bm["role"],
                "citation": bm["citation"],
                "observable": bm["observable"],
                "experimental_bound": bm[bound_key],
                "planck_suppression_ellP_over_L_sq": _arb_str(eps_planck_sq, 30),
                "o_H_palatini_vs_hs_shift": _arb_str(shift_pal_vs_hs, 30),
                "o_H_bm_vs_palatini_shift": _arb_str(shift_bm_vs_pal, 30),
                "o_h5_holst_parity_shift": _arb_str(shift_holst_h5, 30),
                "safety_margin_vs_bound": _arb_str(margin_pal_hs, 20),
            }

    elapsed_ms = int((time.monotonic() - t0) * 1000)

    lean_mod = "QOU.StandardModel.N28FullBicovariantExhaustionAndPalatini"
    assertions: list[dict[str, str]] = [
        {
            "name": "woronowicz_2d_exact_polynomials_and_deck_involution",
            "computed": "1" if (sym["poly2d_exact_zero_defect"] and sym["deck_involution_2d_exact"]) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_exact_curvatures_cleared",
        },
        {
            "name": "classical_finiteness_unique_lock_u2_w1",
            "computed": "1" if sym["classical_finiteness_lock_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.classical_finiteness_unique_lock",
        },
        {
            "name": "universal_2d_all_connection_nogo_and_two_branch_classification",
            "computed": "1" if sym["universal_2d_all_connection_nogo_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.universal_2d_all_connection_nogo",
        },
        {
            "name": "woronowicz_betti_1_4_6_4_1_and_omega4_rank1",
            "computed": "1" if (sym["betti_1_4_6_4_1_exact"] and sym["omega4_rank1_and_palatini_soldering_exact"]) else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_4form_soldering_and_holst_suppression",
        },
        {
            "name": "palatini_3d_automatic_bimodule_selection_Z_eq_0",
            "computed": "1" if sym["palatini_3d_automatic_bimodule_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_3d_automatic_bimodule_selection",
        },
        {
            "name": "holst_4form_deck_odd_o_h5_suppression",
            "computed": "1" if sym["holst_4form_o_h5_exact"] else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_4form_soldering_and_holst_suppression",
        },
        {
            "name": "palatini_levi_civita_splitting_and_curvature_permanence_at_q0",
            "computed": "1" if splitting_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_hs_bm_splitting",
        },
        {
            "name": "strict_curvature_ordering_chain_Pal_lt_HS_lt_BM_at_q0",
            "computed": "1" if ordering_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.palatini_hs_bm_ordering_chain",
        },
        {
            "name": "bianchi_o_h_lock_and_o_h2_suppression_over_4x",
            "computed": "1" if bianchi_o2_ok else "0",
            "expected": "1",
            "tolerance": "0",
            "source": f"{lean_mod}.divGBianchiPalNum",
        },
        {
            "name": "dual_engine_110dps_flint_mpmath_agreement",
            "computed": mp.nstr(max_rel_diff, 18),
            "expected": "0",
            "tolerance": "1e-85",
            "source": "Dual python-flint (115-dps) vs mpmath (110-dps) cross-verification",
        },
    ]

    data: dict[str, Any] = {
        "q0Anchor": "proton",
        "fitted_parameters": 0,
        "selected": "none",
        "lean_module": lean_mod,
        "lean_file": "folio/quantum-observable-universe/lean/QOU/StandardModel/N28FullBicovariantExhaustionAndPalatini.lean",
        "n28_honest_status": {
            "retired": False,
            "status": "NARROWED_EXHAUSTIVELY_NOT_RETIRED",
            "remaining_atoms": [
                "Continuum coframe soldering Reading mapping algebraic Pal_4 = ([2]_q H / q^2) R_q onto physical spacetime tetrad e^a_mu.",
                "Irreducible O(H) universal Bianchi obstruction (|div_1(G_q)_theta / H| >= 93/112 on Div_2 AND Spatial-S^3; exact 2D No-Go).",
                "Irreducible O(H) noncommutative Palatini-vs-metricity split between nabla_HS (Div_2 = 0, Spatial-S^3 = 0, div1_G = +3/2 H) and nabla_Pal (delta S_Pal = 0, Z = 0 automatic, R_q < 0 permanent, Spatial-S^3 = 0, div1_g = +H/2, div1_G = +3/2 H).",
            ],
            "eliminated_candidate": "nabla_BM (fails Div_2 by +3/2 H, fails Spatial-S^3 by +3/2 H, premature R_q sign flip at H_crit = 0.2449, 5x larger O(h^5) Holst term than HS and 10x larger than Pal).",
        },
        "precision": {
            "work_dps": WORK_DPS,
            "output_dps": OUT_DPS,
            "flint_dps": FLINT_DPS,
            "elapsed_ms": elapsed_ms,
            "flint_max_radius": _arb_rad_str(v_arb["R_pal"]),
            "dual_engine_max_rel_diff": mp.nstr(max_rel_diff, 18),
        },
        "exact_woronowicz_verification": sym,
        "anchor_q0_proton": {
            "q0": _arb_str(v_arb["q"]),
            "h0": _arb_str(v_arb["h"]),
            "H0": _arb_str(v_arb["H"]),
            "q2_0": _arb_str(v_arb["q2"]),
            "palatini_soldering_ratio_Pal4_over_Rq": _arb_str(v_arb["solder_ratio"]),
            "hess2d_det_at_q0": _arb_str(v_arb["hess2d"]),
            "hess3d_det_at_q0": _arb_str(v_arb["hess3d"]),
        },
        "connections_at_q0": {
            "Palatini_saddle": {
                "u": _arb_str(v_arb["u_pal"]),
                "w": _arb_str(v_arb["w_pal"]),
                "Z_non_bimodule": "0",
                "R_q": _arb_str(v_arb["R_pal"]),
                "r_theta": _arb_str(v_arb["rth_pal"]),
                "r_sp": _arb_str(v_arb["rsp_pal"]),
                "delta_r_sp": _arb_str(v_arb["drsp_pal"]),
                "div1_g": _arb_str(v_arb["divg_pal"]),
                "div1_G_theta": _arb_str(v_arb["divG_pal"]),
                "holst_4form": _arb_str(v_arb["holst_pal"]),
            },
            "Heckenberger_Schmudgen": {
                "u": _arb_str(v_arb["u_hs"]),
                "w": _arb_str(v_arb["w_hs"]),
                "Z_non_bimodule": "0",
                "R_q": _arb_str(v_arb["R_hs"]),
                "r_theta": _arb_str(v_arb["rth_hs"]),
                "r_sp": _arb_str(v_arb["rsp_hs"]),
                "delta_r_sp": _arb_str(v_arb["drsp_hs"]),
                "div1_g": _arb_str(v_arb["divg_hs"]),
                "div1_G_theta": _arb_str(v_arb["divG_hs"]),
                "holst_4form": _arb_str(v_arb["holst_hs"]),
            },
            "Bhowmick_Mukhopadhyay": {
                "u": _arb_str(v_arb["u_bm"]),
                "w": _arb_str(v_arb["w_bm"]),
                "Z_non_bimodule": "0",
                "R_q": _arb_str(v_arb["R_bm"]),
                "r_theta": _arb_str(v_arb["rth_bm"]),
                "r_sp": _arb_str(v_arb["rsp_bm"]),
                "delta_r_sp": _arb_str(v_arb["drsp_bm"]),
                "div1_g": _arb_str(v_arb["divg_bm"]),
                "div1_G_theta": _arb_str(v_arb["divG_bm"]),
                "holst_4form": _arb_str(v_arb["holst_bm"]),
            },
        },
        "separations_and_ratios_at_q0": {
            "u_HS_minus_u_Pal": _arb_str(v_arb["u_hs"] - v_arb["u_pal"]),
            "w_Pal_minus_w_HS": _arb_str(v_arb["w_pal"] - v_arb["w_hs"]),
            "u_BM_minus_u_Pal": _arb_str(v_arb["u_bm"] - v_arb["u_pal"]),
            "w_Pal_minus_w_BM": _arb_str(v_arb["w_pal"] - v_arb["w_bm"]),
            "R_HS_minus_R_Pal": _arb_str(v_arb["R_hs"] - v_arb["R_pal"]),
            "R_BM_minus_R_Pal": _arb_str(v_arb["R_bm"] - v_arb["R_pal"]),
            "rth_HS_over_Pal": _arb_str(ratio_rth_hs_over_pal),
            "rth_BM_over_Pal": _arb_str(ratio_rth_bm_over_pal),
            "drsp_HS_over_Pal": _arb_str(ratio_drsp_hs_over_pal),
            "drsp_BM_over_Pal": _arb_str(ratio_drsp_bm_over_pal),
            "divG_BM_over_Pal": _arb_str(ratio_divG_bm_over_pal),
            "bianchi_o_H2_coeff_Pal": _arb_str(bianchi_o2_pal),
            "bianchi_o_H2_coeff_HS": _arb_str(bianchi_o2_hs),
            "bianchi_o_H2_HS_over_Pal": _arb_str(bianchi_o2_ratio),
            "holst_HS_over_Pal": _arb_str(ratio_holst_hs_over_pal),
            "holst_BM_over_Pal": _arb_str(ratio_holst_bm_over_pal),
        },
        "comparison_boundary_experimental": {
            "role": "experimental_comparison_target_only",
            "note": (
                "All LIGO/Virgo, Double Pulsar, Cassini, and MICROSCOPE experimental benchmarks "
                "are strictly isolated here for post-hoc comparison and NEVER enter any assertion "
                "or fit. All Planck-suppressed O(H) Palatini-vs-HS shifts and O(h^5) Holst shifts "
                "sit > 68 orders of magnitude below observational bounds."
            ),
            "benchmarks": obs_comparisons,
            "all_benchmarks_within_bounds": all_obs_consistent,
        },
    }

    print(f"=== N28 Full Bicovariant Exhaustion & Palatini 4-Form ({elapsed_ms} ms) ===")
    print(f"q0 = {_arb_str(v_arb['q'], 20)} | H0 = {_arb_str(H0, 18)}")
    print(f"R_q: Pal = {_arb_str(v_arb['R_pal'], 14)} | HS = {_arb_str(v_arb['R_hs'], 14)} | BM = {_arb_str(v_arb['R_bm'], 14)}")
    print(f"r_th ratio (HS/Pal) = {_arb_str(ratio_rth_hs_over_pal, 10)}x | (BM/Pal) = {_arb_str(ratio_rth_bm_over_pal, 10)}x")
    print(f"Holst O(h^5) ratio (HS/Pal) = {_arb_str(ratio_holst_hs_over_pal, 10)}x | (BM/Pal) = {_arb_str(ratio_holst_bm_over_pal, 10)}x")
    print(f"Bianchi O(H^2) ratio (HS/Pal) = {_arb_str(bianchi_o2_ratio, 10)}x | dual-engine max diff = {mp.nstr(max_rel_diff, 10)}")

    wb = WitnessBuilder(
        "n28-full-bicovariant-exhaustion-palatini",
        engine="mpmath",
        output_dir=str(HERE),
    )
    wb.set_output_dps(OUT_DPS)
    for a_item in assertions:
        wb.add_assertion(
            a_item["name"],
            computed=a_item["computed"],
            expected=a_item["expected"],
            tolerance=a_item["tolerance"],
            source=a_item["source"],
        )
    all_ok = all(a.passed for a in wb.assertions)
    print(f"All passed = {all_ok} ({len(wb.assertions)} assertions)")
    if not args.no_write_witness:
        out_path = wb.save(data)
        print(f"Witness written to {out_path}")
    return 0 if all_ok else 1


if __name__ == "__main__":
    raise SystemExit(main())
