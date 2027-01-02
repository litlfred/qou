#!/usr/bin/env python3
# polynomial_q_not_applicable: numerical 115/85-dps FLINT+mpmath+SymPy witness at proton pin q_0; Stage-T2 polynomial identities live in QOU.Gravity.N28PalatiniBicovariantUniquenessBridge.
"""Certified 115/85-dps Dual FLINT+mpmath+SymPy Probe: Active N-Table Row N28 — Full 4D
Woronowicz-Trace Palatini-Einstein Uniqueness & Complete 5-Parameter SU_q(2)-Bicovariant
Connection Exhaustion.

Companion pure Stage-T2 Lean 4 module (pure [CommRing R] / [LinearOrder K] [IsStrictOrderedRing K],
0 sorry, 0 custom axioms, 0 [Field], 0 R/C/Q, 0 Matrix, 0 Classical, 0 Float, 0 global instances):
  - folio/quantum-observable-universe/lean/QOU/Gravity/N28PalatiniBicovariantUniquenessBridge.lean

Strict precision, anti-fit, zero-measurement-gate & brutal-honesty invariants:
  - Working precision: WORK_DPS = 115 (scoped `with mp.workdps(WORK_DPS):` ONLY, zero global
    precision mutation), serialized at OUT_DPS = 85 (`wb.set_output_dps(OUT_DPS)`, 0 raw JSON floats).
  - Independent `python-flint` (`flint.arb`, 400-bit ball arithmetic, ~120 dps) cross-certification
    of every QOU algebraic invariant, Hessian minor, orthogonal eigenvalue, Palatini saddle,
    Woronowicz spatial curvature, and Barbero-Immirzi Holst deck-parity split
    (`max |flint - mpmath| < 1e-105`).
  - Independent exact 16x16 / 64x64 operator construction of Woronowicz's 4D differential
    calculus `Gamma_+(SU_q(2))` across ALL 5 bicovariant left-connection parameters `(A, B, C, D, Z)`
    at `q in {2, 1/2, 3, 4}` verifying zero defect against all Stage-T2 Lean polynomials.
  - Exact SymPy symbolic verification of every Stage-T2 Lean identity (`0` defects).
  - Zero fitted parameters (`fitted_parameters = 0`, `selected = "none"`, `fake_retirements = 0`,
    `measurement_pass_fail_gates = 0`). All LIGO/Virgo, Cassini, Double Pulsar, and MICROSCOPE
    observational values live strictly inside `comparison_boundary_experimental` with
    `role = "experimental_comparison_target_only"` and NEVER mix with model computations.
"""

from __future__ import annotations

import argparse
import json
import sys
import time
from pathlib import Path
from typing import Any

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
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

WORK_DPS = 115
OUT_DPS = 85
SHORT_DPS = 12
FLINT_PREC_BITS = 400

COMPARISON_BOUNDARY_EXPERIMENTAL: dict[str, Any] = {
    "schema": "qou.comparison_boundary_experimental.v1",
    "role": "experimental_comparison_target_only",
    "note": (
        "Published LIGO/Virgo, Cassini, Double Pulsar, and MICROSCOPE general-relativity tests "
        "isolated strictly as post-derivation observational context (zero fitting, zero mixing "
        "with QOU model computations, zero measurement-based pass/fail gates, selected = none)."
    ),
    "datasets": {
        "cassini_shapiro_delay_2003": {
            "citation": (
                "B. Bertotti, L. Iess, and P. Tortora, A test of general relativity using radio "
                "links with the Cassini spacecraft, Nature 425 (2003) 374-376"
            ),
            "ppn_gamma_minus_1": "2.1e-5",
            "ppn_gamma_minus_1_unc": "2.3e-5",
        },
        "ligo_virgo_gw170817_graviton_speed": {
            "citation": (
                "B. P. Abbott et al. (LIGO Scientific, Virgo, Fermi-GBM, INTEGRAL), Gravitational "
                "Waves and Gamma-Rays from a Binary Neutron Star Merger: GW170817 and GRB 170817A, "
                "Astrophys. J. Lett. 848 (2017) L13"
            ),
            "delta_c_T_over_c_lo": "-3.0e-15",
            "delta_c_T_over_c_hi": "7.0e-16",
        },
        "ligo_virgo_gw150914_ringdown": {
            "citation": (
                "B. P. Abbott et al. (LIGO Scientific and Virgo Collaborations), Tests of General "
                "Relativity with GW150914, Phys. Rev. Lett. 116 (2016) 221101"
            ),
            "final_remnant_spin_chi_f": "0.67",
            "final_remnant_spin_unc": "0.05",
        },
        "double_pulsar_psr_j0737_3039_2021": {
            "citation": (
                "M. Kramer et al., Strong-Field Gravity Tests with the Double Pulsar, "
                "Phys. Rev. X 11 (2021) 041050 (2021)"
            ),
            "gr_radiative_test_ratio": "0.999963",
            "gr_radiative_test_unc": "0.000063",
        },
        "microscope_wep_2022": {
            "citation": (
                "P. Touboul et al. (MICROSCOPE Collaboration), MICROSCOPE Mission: Final Results "
                "of the Test of the Equivalence Principle, Phys. Rev. Lett. 129 (2022) 121102"
            ),
            "eotvos_eta_Ti_Pt": "-1.5e-15",
            "eotvos_eta_combined_unc": "2.7e-15",
        },
    },
}


def fmt(x: mp.mpf, dps: int = OUT_DPS) -> str:
    return mp.nstr(x, dps)


def fmt_short(x: mp.mpf, dps: int = SHORT_DPS) -> str:
    return mp.nstr(x, dps)


def to_arb(x: mp.mpf) -> flint.arb:
    return flint.arb(mp.nstr(x, WORK_DPS))


def mp_from_arb(x: flint.arb) -> mp.mpf:
    return mp.mpf(x.mid().str(WORK_DPS, radius=False))


def rel_diff_arb_mp(a: flint.arb, m: mp.mpf) -> mp.mpf:
    a_mid = mp_from_arb(a)
    denom = abs(m) if abs(m) > mp.mpf("1e-95") else mp.mpf(1)
    return abs(a_mid - m) / denom


def verify_woronowicz_operator_5d_bicovariant() -> dict[str, Any]:
    """Direct 16x16 / 64x64 Woronowicz 4D calculus Gamma_+(SU_q(2)) operator construction
    at q in {2, 1/2, 3, 4}, certifying exact match of R_q(A, B, C, D, Z), div_1(g^-1)(A, B, C, D),
    and 4-parameter pal4PInner(u, w, t, Z) against every Stage-T2 Lean polynomial."""
    V_elems = [(0, 0), (0, 1), (1, 0), (1, 1)]
    idxV = {v: i for i, v in enumerate(V_elems)}
    I4 = sp.eye(4)
    A, B, C, D, Z = sp.symbols("A B C D Z")
    u, w, t = sp.symbols("u w t")

    def cup(x: tuple[int, int], qv: sp.Rational) -> sp.Rational:
        if x == (0, 1):
            return sp.Integer(1)
        if x == (1, 0):
            return -qv
        return sp.Integer(0)

    def build_mid(a: sp.Rational, qv: sp.Rational) -> sp.Matrix:
        pv = sp.Integer(1) / qv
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

    def build_pairs(Av, Bv, Cv, Dv, qv: sp.Rational) -> sp.Matrix:
        pv = sp.Integer(1) / qv
        M = sp.zeros(16, 16)
        for i1, x1 in enumerate(V_elems):
            for i2, x2 in enumerate(V_elems):
                row = 4 * i1 + i2
                M[row, row] += Av
                c1, c2 = cup(x1, qv), cup(x2, qv)
                if c1 != 0:
                    M[row, 4 * idxV[(1, 0)] + i2] += Bv * c1
                    M[row, 4 * idxV[(0, 1)] + i2] += -Bv * c1 * pv
                if c2 != 0:
                    M[row, 4 * i1 + idxV[(1, 0)]] += Cv * c2
                    M[row, 4 * i1 + idxV[(0, 1)]] += -Cv * c2 * pv
                if c1 != 0 and c2 != 0:
                    M[row, 4 * idxV[(1, 0)] + idxV[(1, 0)]] += Dv * c1 * c2
                    M[row, 4 * idxV[(0, 1)] + idxV[(1, 0)]] += -Dv * c1 * c2 * pv
                    M[row, 4 * idxV[(1, 0)] + idxV[(0, 1)]] += -Dv * c1 * c2 * pv
                    M[row, 4 * idxV[(0, 1)] + idxV[(0, 1)]] += Dv * c1 * c2 * (pv**2)
        return M

    checked_q: list[str] = []
    all_q5_match = True
    all_divg_match = True
    all_4p_match = True
    all_5d_hess_match = True

    for qv in (sp.Integer(2), sp.Rational(1, 2), sp.Integer(3), sp.Integer(4)):
        pv = sp.Integer(1) / qv
        q2v = qv + pv
        hv = qv - pv
        Hv = hv**2
        q3v = Hv + 3
        mq = build_mid(qv, qv)
        mp_m = build_mid(pv, qv)
        m0 = build_mid(sp.Integer(0), qv)

        def tau_v(Av, Bv, Cv, Dv):
            return mq * build_pairs(Av, Bv, Cv, Dv, qv) * mp_m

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
        lift = tau_v(0, -1 / q2v, -1 / q2v, -2 / (q2v**2))

        cap_f = sp.zeros(1, 16)
        cap_f[0, 4 * idxV[(1, 0)] + idxV[(1, 0)]] = 1
        cap_f[0, 4 * idxV[(0, 1)] + idxV[(1, 0)]] = -pv
        cap_f[0, 4 * idxV[(1, 0)] + idxV[(0, 1)]] = -pv
        cap_f[0, 4 * idxV[(0, 1)] + idxV[(0, 1)]] = pv**2
        g_row = cap_f * mp_m
        cc_vec = sp.Matrix([cup(x1, qv) * cup(x2, qv) for x1 in V_elems for x2 in V_elems])
        ginv_col = mq * cc_vec
        P_orth = sp.Matrix.hstack(
            thv, sp.Matrix([0, 1, pv, 0]), sp.Matrix([1, 0, 0, 0]), sp.Matrix([0, 0, 0, 1])
        )
        P_orth_inv = P_orth.inv()
        Kdiag = [qv**2, sp.Integer(1), sp.Integer(1), pv**2]
        scale = (qv**2) * q2v / Hv

        # Full 5-parameter bicovariant left connection nab5(A, B, C, D, Z)
        S4 = tau_v(A, B, C, D)
        nab4 = thL - S4 * thR
        nab5 = nab4 + (Z * pv) * thN
        I_x_nab5 = sp.kronecker_product(I4, nab5)
        R_lift5 = sp.kronecker_product(lift, I4) * (
            (sp.kronecker_product(dpre, I4) - I_x_nab5) * nab5
        )
        Ric5 = sp.Matrix(
            4,
            4,
            lambda b, c: sp.expand(sum(Kdiag[a] * R_lift5[16 * a + 4 * b + c, a] for a in range(4))),
        )
        Rq5_op = sp.expand(
            scale * (g_row * sp.Matrix([Ric5[i, j] for i in range(4) for j in range(4)]))[0]
        )
        Q5_op = sp.expand(-Hv * Rq5_op / q3v)

        Q4_lean = (
            2 * (A**2 + B**2 + C**2 + D**2)
            + 2 * (q2v**2) * (A * D + B * C)
            - 3 * q2v * (A + D) * (B + C)
        )
        Q5_lean = sp.expand(
            Q4_lean + Z * (2 * (qv**2) * q2v * A - (3 * (qv**2) - 1) * (B + C) + 2 * hv * D - 2 * Z)
        )
        if sp.expand(Q5_op - Q5_lean) != 0:
            all_q5_match = False

        H5_det = sp.hessian(Q5_op, (A, B, C, D, Z)).det()
        if sp.expand(H5_det - (-64 * Hv * (Hv + 2) ** 3)) != 0:
            all_5d_hess_match = False

        # Full 4-parameter bimodule div_1(g^-1)(A, B, C, D)
        I_x_nab4 = sp.kronecker_product(I4, nab4)
        nab_VV4 = sp.kronecker_product(nab4, I4) + sp.kronecker_product(S4, I4) * I_x_nab4
        div_vec = P_orth_inv * (sp.kronecker_product(g_row, I4) * nab_VV4 * ginv_col)
        div_lean = 1 - (
            (q2v**2) * (A**2 + D**2)
            + (q2v**4 + 1) * A * D
            + (q2v**2) * ((B + C) ** 2)
            - q2v * (q2v**2 + 1) * (A + D) * (B + C)
        )
        if sp.expand(div_vec[0] - div_lean) != 0 or any(sp.expand(div_vec[k]) != 0 for k in (1, 2, 3)):
            all_divg_match = False

        # 4-parameter affine trace-torsion slice (u, w, t, Z)
        pal2_lean = (
            -(Hv**2) * u * w
            + (Hv**2) * w
            + Hv * (u**2)
            - 5 * Hv * u * w
            - Hv * u
            - Hv * (w**2)
            + 8 * Hv * w
            - Hv
            + 2 * (u**2)
            - 4 * u * w
            - 4 * u
            - 4 * (w**2)
            + 16 * w
            - 4
        )
        pal3_lean = pal2_lean + q2v * Z * (
            Z * q2v - (qv**4 - qv**2 + 2) * u - (qv**2 - pv**2) * w + (qv**2 + 1) ** 2
        )
        pal4p_lean = sp.expand(pal3_lean + (Hv + 2) * (t**2))
        Q5_on_4p = sp.expand(
            (q2v**2) * Q5_op.subs({A: u - 1, B: (u + t) / q2v, C: (u - t) / q2v, D: w})
        )
        if sp.expand(Q5_on_4p + 2 * pal4p_lean) != 0:
            all_4p_match = False

        checked_q.append(str(qv))

    return {
        "checked_q_values": checked_q,
        "all_q5_operator_match": all_q5_match,
        "all_5d_hessian_det_match": all_5d_hess_match,
        "all_4d_divg_operator_match": all_divg_match,
        "all_4p_affine_decoupling_match": all_4p_match,
        "all_operator_checks_passed": (
            all_q5_match and all_5d_hess_match and all_divg_match and all_4p_match
        ),
    }


def run_sympy_stage_t2_checks() -> dict[str, Any]:
    """Exact SymPy symbolic verification of every Stage-T2 identity in
    QOU.Gravity.N28PalatiniBicovariantUniquenessBridge."""
    q, p, q2, H, A, B, C, D, Z, u, w, t, gam = sp.symbols("q p q2 H A B C D Z u w t gam")
    N, dN, a, da, dda, P, Keff, Lam = sp.symbols("N dN a da dda P Keff Lam")

    defects: dict[str, str] = {}

    # 1. Q4 orthogonal diagonalization & gradient decouplings
    H_q2 = q2**2 - 4
    Q4 = 2 * (A**2 + B**2 + C**2 + D**2) + 2 * (q2**2) * (A * D + B * C) - 3 * q2 * (A + D) * (B + C)
    Q4_diag = (
        (q2 - 1) * (q2 - 2) * ((A + D) + (B + C)) ** 2
        + (q2 + 1) * (q2 + 2) * ((A + D) - (B + C)) ** 2
        - 2 * (H_q2 + 2) * ((A - D) ** 2)
        - 2 * (H_q2 + 2) * ((B - C) ** 2)
    )
    defects["q4_orthogonal_diagonalization"] = str(sp.expand(4 * Q4 - Q4_diag))
    defects["q4_hessian_det"] = str(
        sp.expand(sp.hessian(Q4, (A, B, C, D)).det() - 16 * H_q2 * ((H_q2 + 2) ** 2) * (H_q2 + 3))
    )

    # 2. Universal 5D automatic bimodule & torsion-symmetry eliminations (mod p*q = 1)
    q2_qp = q + p
    H_qp = (q - p) ** 2
    Q5 = Q4.subs(q2, q2_qp) + Z * (
        2 * (q**2) * q2_qp * A - (3 * (q**2) - 1) * (B + C) + 2 * (q - p) * D - 2 * Z
    )
    gA, gB, gC, gD, gZ = [sp.expand(Q5.diff(v)) for v in (A, B, C, D, Z)]
    _, rem_Z = sp.div(
        sp.expand(q2_qp * gA + gB + gC - (q**3) * gD + (H_qp + 3) * gZ + 4 * (H_qp + 2) * Z),
        p * q - 1,
        p,
    )
    _, rem_BC = sp.div(sp.expand(gB - gC + 2 * (H_qp + 2) * (B - C)), p * q - 1, p)
    defects["universal_5d_bimodule_elimination"] = str(rem_Z)
    defects["universal_5d_torsion_symmetry_elimination"] = str(rem_BC)
    H5_sub = sp.hessian(Q5, (A, B, C, D, Z)).subs(p, 1 / q)
    defects["q5_hessian_det"] = str(
        sp.simplify(H5_sub.det() - (-64 * ((q - 1 / q) ** 2) * (((q - 1 / q) ** 2 + 2) ** 3)))
    )

    # 3. 4P affine decoupling & Sylvester leading principal minors
    pal2 = (
        -(H_qp**2) * u * w
        + (H_qp**2) * w
        + H_qp * (u**2)
        - 5 * H_qp * u * w
        - H_qp * u
        - H_qp * (w**2)
        + 8 * H_qp * w
        - H_qp
        + 2 * (u**2)
        - 4 * u * w
        - 4 * u
        - 4 * (w**2)
        + 16 * w
        - 4
    )
    pal3 = pal2 + q2_qp * Z * (
        Z * q2_qp - (q**4 - q**2 + 2) * u - (q**2 - p**2) * w + (q**2 + 1) ** 2
    )
    pal4p = pal3 + (H_qp + 2) * (t**2)
    H4p = sp.hessian(pal4p, (u, w, Z, t)).subs(p, 1 / q)
    Hv = (q - 1 / q) ** 2
    palDen_v = Hv**2 + 3 * Hv + 4
    defects["minor4p_1"] = str(sp.simplify(H4p[:1, :1].det() - 2 * (Hv + 2)))
    defects["minor4p_2"] = str(sp.simplify(H4p[:2, :2].det() + (Hv + 3) * (Hv + 4) * palDen_v))
    defects["minor4p_3"] = str(
        sp.simplify(H4p[:3, :3].det() + 2 * (Hv + 2) * ((Hv + 4) ** 2) * palDen_v)
    )
    defects["minor4p_4"] = str(
        sp.simplify(H4p.det() + 4 * ((Hv + 2) ** 2) * ((Hv + 4) ** 2) * palDen_v)
    )

    # 4. 4D metric divergence invariance & teleparallel exclusion
    divG = 1 - (
        (q2**2) * (A**2 + D**2)
        + (q2**4 + 1) * A * D
        + (q2**2) * ((B + C) ** 2)
        - q2 * (q2**2 + 1) * (A + D) * (B + C)
    )
    defects["divg_teleparallel_equals_one"] = str(sp.expand(divG.subs({A: 0, B: 0, C: 0, D: 0}) - 1))
    defects["divg_woronowicz_sigma_vanishes"] = str(
        sp.expand(divG.subs({q2: q + p, A: 1, B: p, C: q, D: 1}))
    )

    # 5. Barbero-Immirzi Holst sum-of-squares Hessian, classical invariance, & N32 deck break
    pal2_H = pal2.subs(H_qp, H)
    S_bi = pal2_H + gam * (w - 1) * (u - w - 1)
    D_bi = sp.expand(-sp.hessian(S_bi, (u, w)).det())
    u_num = H**4 + 13 * H**3 - H**2 * gam + 62 * H**2 - 4 * H * gam + 128 * H + 2 * gam**2 + 96
    w_num = H**3 - H**2 * gam + 11 * H**2 - 4 * H * gam + 40 * H + gam**2 + 48
    defects["bi_sos_hessian"] = str(
        sp.expand(D_bi - ((gam - H * (H + 3)) ** 2 + 4 * ((H + 2) ** 2) * (H + 3)))
    )
    defects["bi_classical_u_invariant"] = str(sp.expand((u_num - 2 * D_bi).subs(H, 0)))
    defects["bi_classical_w_invariant"] = str(sp.expand((w_num - D_bi).subs(H, 0)))
    defects["bi_n32_deck_break"] = str(
        sp.expand(
            u_num * D_bi.subs(gam, -gam)
            - u_num.subs(gam, -gam) * D_bi
            - 2
            * H
            * gam
            * (H**5 + 18 * H**4 + 125 * H**3 + 416 * H**2 + 656 * H + 384 + (3 * H + 8) * (gam**2))
        )
    )

    # 6. Coupled 4D Lorentzian Palatini-Einstein & 4D contracted Bianchi
    e00 = 3 * (da**2) + 3 * Keff * (N**2) - Lam * (N**2) * (a**2)
    eij = 2 * N * a * dda - 2 * a * dN * da + N * (da**2) + Keff * (N**3) - Lam * (N**3) * (a**2)
    dA3 = (
        3 * N * (da**3)
        + 6 * N * a * da * dda
        - 6 * a * (da**2) * dN
        + 3 * (N**3) * da * Keff
        - 3 * Lam * (N**3) * (a**2) * da
    )
    defects["coupled_4d_bianchi"] = str(sp.expand(dA3 - 3 * da * eij))
    defects["coupled_4d_e00_trace_split"] = str(
        sp.expand(N * e00 - 3 * eij + 6 * a * (N * dda - dN * da) - 2 * Lam * (N**3) * (a**2))
    )

    return {
        "defects": defects,
        "all_zero_defects": all(v == "0" for v in defects.values()),
    }


def eval_n28_mp(q: mp.mpf) -> dict[str, mp.mpf]:
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    four = mp.mpf(4)
    p = one / q
    q2 = q + p
    h = q - p
    H = h * h
    q3 = H + three
    palDen = H * H + three * H + four

    # Q4 orthogonal eigenvalues (4*Q4 diagonal form)
    eig_sp = (q2 - one) * (q2 - two)
    eig_sm = (q2 + one) * (q2 + two)
    eig_ad = -two * (H + two)
    eig_bc = -two * (H + two)

    hess_q4 = mp.mpf(16) * H * ((H + two) ** 2) * q3
    hess_q5 = -mp.mpf(64) * H * ((H + two) ** 3)

    # 4P Palatini saddle (u_Pal, w_Pal, t=0, Z=0) & Lorentzian (3,1) minors
    u_pal = (H + two) * (H + four) / palDen
    w_pal = (H + four) / palDen
    m1 = two * (H + two)
    m2 = -(H + three) * (H + four) * palDen
    m3 = -two * (H + two) * ((H + four) ** 2) * palDen
    m4 = -four * ((H + two) ** 2) * ((H + four) ** 2) * palDen

    # Woronowicz-Palatini spatial curvature & metricity trade-off
    k_piv_pal = two * (H + three) * ((H + two) ** 3) / (three * (palDen**2))
    divg_pal = two * H * (H**3 + mp.mpf(6) * H**2 + mp.mpf(11) * H + four) / (palDen**2)

    # Barbero-Immirzi Holst saddle at gam = +1 vs gam = -1 (N32 deck-parity break)
    gam_pos = one
    gam_neg = -one

    def bi_eval(g: mp.mpf) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
        d_v = (g - H * (H + three)) ** 2 + four * ((H + two) ** 2) * (H + three)
        u_n = (
            H**4
            + mp.mpf(13) * H**3
            - H**2 * g
            + mp.mpf(62) * H**2
            - four * H * g
            + mp.mpf(128) * H
            + two * (g**2)
            + mp.mpf(96)
        )
        w_n = (
            H**3
            - H**2 * g
            + mp.mpf(11) * H**2
            - four * H * g
            + mp.mpf(40) * H
            + g**2
            + mp.mpf(48)
        )
        return d_v, u_n / d_v, w_n / d_v

    d_bi_p, u_bi_p, w_bi_p = bi_eval(gam_pos)
    d_bi_m, u_bi_m, w_bi_m = bi_eval(gam_neg)
    u_bi_deck_split = u_bi_p - u_bi_m

    return {
        "q0": q,
        "p0": p,
        "q2_0": q2,
        "H0": H,
        "q3_0": q3,
        "palDen0": palDen,
        "eig_Q4_s_plus": eig_sp,
        "eig_Q4_s_minus": eig_sm,
        "eig_Q4_d_AD": eig_ad,
        "eig_Q4_d_BC": eig_bc,
        "hess_Q4_det": hess_q4,
        "hess_Q5_det": hess_q5,
        "u_Pal": u_pal,
        "w_Pal": w_pal,
        "minor4P_1": m1,
        "minor4P_2": m2,
        "minor4P_3": m3,
        "minor4P_4": m4,
        "K_piv_Pal": k_piv_pal,
        "div1_g_Pal": divg_pal,
        "bi_den_gam1": d_bi_p,
        "u_BI_gam_plus1": u_bi_p,
        "u_BI_gam_minus1": u_bi_m,
        "w_BI_gam_plus1": w_bi_p,
        "u_BI_deck_split_gam1": u_bi_deck_split,
        "woronowicz_sigma_torsion_B_minus_C": p - q,
    }


def eval_n28_arb(q: flint.arb) -> dict[str, flint.arb]:
    one = flint.arb(1)
    two = flint.arb(2)
    three = flint.arb(3)
    four = flint.arb(4)
    p = one / q
    q2 = q + p
    h = q - p
    H = h * h
    q3 = H + three
    palDen = H * H + three * H + four

    eig_sp = (q2 - one) * (q2 - two)
    eig_sm = (q2 + one) * (q2 + two)
    eig_ad = -two * (H + two)
    eig_bc = -two * (H + two)

    hess_q4 = flint.arb(16) * H * ((H + two) ** 2) * q3
    hess_q5 = -flint.arb(64) * H * ((H + two) ** 3)

    u_pal = (H + two) * (H + four) / palDen
    w_pal = (H + four) / palDen
    m1 = two * (H + two)
    m2 = -(H + three) * (H + four) * palDen
    m3 = -two * (H + two) * ((H + four) ** 2) * palDen
    m4 = -four * ((H + two) ** 2) * ((H + four) ** 2) * palDen

    k_piv_pal = two * (H + three) * ((H + two) ** 3) / (three * (palDen**2))
    divg_pal = two * H * (H**3 + flint.arb(6) * H**2 + flint.arb(11) * H + four) / (palDen**2)

    def bi_eval(g: flint.arb) -> tuple[flint.arb, flint.arb, flint.arb]:
        d_v = (g - H * (H + three)) ** 2 + four * ((H + two) ** 2) * (H + three)
        u_n = (
            H**4
            + flint.arb(13) * H**3
            - H**2 * g
            + flint.arb(62) * H**2
            - four * H * g
            + flint.arb(128) * H
            + two * (g**2)
            + flint.arb(96)
        )
        w_n = (
            H**3
            - H**2 * g
            + flint.arb(11) * H**2
            - four * H * g
            + flint.arb(40) * H
            + g**2
            + flint.arb(48)
        )
        return d_v, u_n / d_v, w_n / d_v

    d_bi_p, u_bi_p, w_bi_p = bi_eval(one)
    d_bi_m, u_bi_m, w_bi_m = bi_eval(-one)
    u_bi_deck_split = u_bi_p - u_bi_m

    return {
        "q0": q,
        "p0": p,
        "q2_0": q2,
        "H0": H,
        "q3_0": q3,
        "palDen0": palDen,
        "eig_Q4_s_plus": eig_sp,
        "eig_Q4_s_minus": eig_sm,
        "eig_Q4_d_AD": eig_ad,
        "eig_Q4_d_BC": eig_bc,
        "hess_Q4_det": hess_q4,
        "hess_Q5_det": hess_q5,
        "u_Pal": u_pal,
        "w_Pal": w_pal,
        "minor4P_1": m1,
        "minor4P_2": m2,
        "minor4P_3": m3,
        "minor4P_4": m4,
        "K_piv_Pal": k_piv_pal,
        "div1_g_Pal": divg_pal,
        "bi_den_gam1": d_bi_p,
        "u_BI_gam_plus1": u_bi_p,
        "u_BI_gam_minus1": u_bi_m,
        "w_BI_gam_plus1": w_bi_p,
        "u_BI_deck_split_gam1": u_bi_deck_split,
        "woronowicz_sigma_torsion_B_minus_C": p - q,
    }


def run_probe() -> dict[str, Any]:
    t0 = time.monotonic()
    flint.ctx.prec = FLINT_PREC_BITS

    op_res = verify_woronowicz_operator_5d_bicovariant()
    sym_res = run_sympy_stage_t2_checks()

    with mp.workdps(WORK_DPS):
        q0 = q_at(WORK_DPS)
        q0_arb = to_arb(q0)

        vals_mp = eval_n28_mp(q0)
        vals_arb = eval_n28_arb(q0_arb)

        flint_diffs = {k: rel_diff_arb_mp(vals_arb[k], vals_mp[k]) for k in vals_mp}
        max_flint_diff = max(flint_diffs.values())

        # Verify pure algebraic invariants & signatures at q_0 (zero measurement gates)
        ok_q4_sig = (
            vals_mp["eig_Q4_s_plus"] > 0
            and vals_mp["eig_Q4_s_minus"] > 0
            and vals_mp["eig_Q4_d_AD"] < 0
            and vals_mp["eig_Q4_d_BC"] < 0
            and vals_mp["hess_Q4_det"] > 0
        )
        ok_q5_det = vals_mp["hess_Q5_det"] < 0
        ok_4p_inertia = (
            vals_mp["minor4P_1"] > 0
            and vals_mp["minor4P_2"] < 0
            and vals_mp["minor4P_3"] < 0
            and vals_mp["minor4P_4"] < 0
        )
        ok_bi_deck = vals_mp["bi_den_gam1"] > 0 and vals_mp["u_BI_deck_split_gam1"] > 0
        ok_kpiv_pos = vals_mp["K_piv_Pal"] > 0 and vals_mp["div1_g_Pal"] > 0

        # Check deck-evenness q0 <-> 1/q0 of every H-invariant quantity
        vals_dual_mp = eval_n28_mp(vals_mp["p0"])
        deck_even_keys = (
            "H0",
            "eig_Q4_s_plus",
            "eig_Q4_s_minus",
            "eig_Q4_d_AD",
            "hess_Q4_det",
            "hess_Q5_det",
            "u_Pal",
            "w_Pal",
            "minor4P_4",
            "K_piv_Pal",
            "div1_g_Pal",
        )
        max_deck_diff = max(abs(vals_mp[k] - vals_dual_mp[k]) for k in deck_even_keys)

        wb = WitnessBuilder(
            "n28-palatini-bicovariant-uniqueness",
            engine="python-flint",
            output_dir=_HERE,
        )
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("workDps", str(WORK_DPS))
        wb.add_parameter("outDps", str(OUT_DPS))
        wb.add_parameter("flintPrecBits", str(FLINT_PREC_BITS))
        wb.add_parameter("q0_proton_85dps", fmt(q0, OUT_DPS))
        wb.add_parameter("fitted_parameters", "0")
        wb.add_parameter("selected", "none")
        wb.add_parameter("fake_retirements", "0")
        wb.add_parameter("measurement_pass_fail_gates", "0")

        wb.add_assertion(
            name="woronowicz_16x16_64x64_5d_operator_matches_stage_t2_polynomials",
            computed="1" if op_res["all_operator_checks_passed"] else "0",
            expected="1",
            tolerance="0",
            source="Direct Gamma_+(SU_q(2)) construction at q in {2, 1/2, 3, 4}",
        )
        wb.add_assertion(
            name="sympy_all_stage_t2_identities_zero_defects",
            computed="0" if sym_res["all_zero_defects"] else "1",
            expected="0",
            tolerance="0",
            source="QOU.Gravity.N28PalatiniBicovariantUniquenessBridge",
        )
        wb.add_assertion(
            name="flint_vs_mpmath_agreement_sub_1e_105",
            computed=fmt_short(max_flint_diff, 8),
            expected="0",
            tolerance="1e-105",
            source="python-flint 400-bit arb vs 115-dps mpmath",
        )
        wb.add_assertion(
            name="q4_4d_bimodule_split_signature_2_2_and_projective_lifting",
            computed="1" if ok_q4_sig else "0",
            expected="1",
            tolerance="0",
            source="N28PalatiniBicovariantUniquenessBridge.palatini_4d_bimodule_unconstrained_classification",
        )
        wb.add_assertion(
            name="q5_5d_full_left_connection_hessian_strictly_negative",
            computed="1" if ok_q5_det else "0",
            expected="1",
            tolerance="0",
            source="N28PalatiniBicovariantUniquenessBridge.palatini_5d_full_left_connection_exhaustion",
        )
        wb.add_assertion(
            name="pal4p_lorentzian_sylvester_inertia_3_1_certified",
            computed="1" if ok_4p_inertia else "0",
            expected="1",
            tolerance="0",
            source="N28PalatiniBicovariantUniquenessBridge.palatini_4p_simultaneous_torsion_and_bimodule_selection",
        )
        wb.add_assertion(
            name="barbero_immirzi_holst_all_gamma_nondegenerate_and_n32_deck_broken",
            computed="1" if ok_bi_deck else "0",
            expected="1",
            tolerance="0",
            source="N28PalatiniBicovariantUniquenessBridge.barbero_immirzi_classical_invariance_and_n32_deck_selection",
        )
        wb.add_assertion(
            name="woronowicz_palatini_positive_spatial_curvature_and_metricity_tradeoff",
            computed="1" if ok_kpiv_pos else "0",
            expected="1",
            tolerance="0",
            source="N28PalatiniBicovariantUniquenessBridge.coupled_4d_lorentzian_palatini_einstein_uniqueness",
        )
        wb.add_assertion(
            name="n32_deck_involution_exact_evenness_sub_1e_105",
            computed=fmt_short(max_deck_diff, 8),
            expected="0",
            tolerance="1e-105",
            source="Exact q0 <-> 1/q0 deck-involution invariance of H-polynomials",
        )

        wb.add_data("woronowicz_operator_5d_verification", op_res)
        wb.add_data("sympy_stage_t2_verification", sym_res)
        wb.add_data(
            "q0_certified_invariants_85dps",
            {k: fmt(v, OUT_DPS) for k, v in vals_mp.items()},
        )
        wb.add_data(
            "dual_precision_flint_vs_mpmath_audit",
            {
                "max_rel_diff": fmt_short(max_flint_diff, 10),
                "max_n32_deck_diff": fmt_short(max_deck_diff, 10),
                "per_quantity_rel_diffs": {k: fmt_short(v, 8) for k, v in flint_diffs.items()},
            },
        )
        wb.add_data("comparison_boundary_experimental", COMPARISON_BOUNDARY_EXPERIMENTAL)
        wb.add_data(
            "brutal_honesty_contract",
            {
                "fake_retirements": "0",
                "fitted_parameters": "0",
                "selected": "none",
                "measurement_pass_fail_gates": "0",
                "lean_module": "QOU.Gravity.N28PalatiniBicovariantUniquenessBridge",
                "n28_status": "NARROWED_HONEST_OPEN_PREMISE",
                "proved_closure": (
                    "Complete 5-parameter SU_q(2)-bicovariant left-connection exhaustion (colin_iff) "
                    "and 4-parameter bimodule exhaustion (conn_iff): universal 5D automatic bimodule "
                    "(Z=0) and torsion-symmetry (B=C) elimination; quantum lifting of the classical "
                    "projective zero mode into unique flat teleparallel collapse (0,0,0,0,0) when "
                    "unconstrained (excluded by div_1(g^-1)(0)=+1 != 0); simultaneous locking of "
                    "(t=0, Z=0, u_Pal, w_Pal) with exact Lorentzian (3,1) Sylvester inertia on the "
                    "4-parameter affine trace-torsion slice; exact N32 deck-parity elimination of the "
                    "Barbero-Immirzi Holst 4-form (locking pure Palatini epsilon in span{epsilon, delta}); "
                    "and coupled 4D Lorentzian R_t x SU_q(2) Palatini-Einstein uniqueness."
                ),
                "remaining_irreducible_premise": (
                    "Explicitly isolated in zero-instance N28FourDPalatiniBicovariantPremise: "
                    "(1) affine trace-torsion / projective gauge exclusion of teleparallel (0,0,0,0,0), "
                    "(2) inhomogeneous 4D coframe soldering beyond homogeneous R_t x SU_q(2), and "
                    "(3) IR continuum coarse-graining of the O(H) Palatini metricity (+H/2) and "
                    "timelike contracted Bianchi (+3/2 H) trade-offs."
                ),
            },
        )
        wb.add_data("elapsed_seconds", fmt_short(mp.mpf(str(round(time.monotonic() - t0, 3))), 6))

        out_path = wb.save(
            {
                "q0Anchor": "proton",
                "q0Value": fmt(q0, OUT_DPS),
                "comparison_boundary_experimental": COMPARISON_BOUNDARY_EXPERIMENTAL,
            }
        )
        return {
            "witness_path": str(out_path),
            "all_passed": all(a.passed for a in wb.assertions),
            "assertion_count": len(wb.assertions),
            "max_flint_diff": fmt_short(max_flint_diff, 8),
            "max_deck_diff": fmt_short(max_deck_diff, 8),
            "u_Pal": fmt_short(vals_mp["u_Pal"], 12),
            "w_Pal": fmt_short(vals_mp["w_Pal"], 12),
            "K_piv_Pal": fmt_short(vals_mp["K_piv_Pal"], 12),
        }


def main() -> None:
    parser = argparse.ArgumentParser(
        description="N28 Full 4D Woronowicz Palatini-Einstein & 5-Parameter Bicovariant Exhaustion Probe"
    )
    parser.parse_args()
    res = run_probe()
    print(json.dumps(res, indent=2, default=_mpf_strict_json_default))
    if not res["all_passed"]:
        sys.exit(1)


if __name__ == "__main__":
    main()
