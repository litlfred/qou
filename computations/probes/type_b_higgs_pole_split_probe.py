#!/usr/bin/env python3
"""85-dps proton-pinned probe: Type-B Hecke boundary pole split P_1 = (V^3 - 1)(D_1 - 1) in
H_3^B(q) <= H_4(q), O(h^4) commutator suppression, strong n-p isospin split Delta m_np^strong,
and proton-muon pin Type-B counterterm on Lambda_q = 8 G m_e (with explicit keV-vs-MeV factor-1000
unit audit).

Companion Lean 4 module (pure [CommRing R], 0 sorry, 0 custom axioms, 0 R, outside boundary: 0):
  - folio/quantum-observable-universe/lean/QOU/Nuclear/TypeBHiggsPoleSplit.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: mpmath WORK_DPS = 95 (>= 85 dps), serialized at OUT_DPS = 85.
  - Anchor: proton pin q_0 = q_at(95) (q0Anchor = "proton").
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean; probe-float64-guard.py clean).
  - Calibration inputs limited strictly to m_e, m_p/m_e <-> q_0, and m_{pi+-}.
  - Experimental comparison values (CODATA 2022 m_mu, m_mu/m_e, Delta m_np; Borsanyi et al. 2015
    BMW lattice QCD+QED Delta m_np^QCD = +2.52 +- 0.17(stat) +- 0.24(syst) MeV) enter exclusively
    at the comparison boundary and never in any upstream algebraic formula.
"""

from __future__ import annotations

import argparse
import sys
import time
from fractions import Fraction as Fr
from pathlib import Path
from typing import Any, Callable, TypeVar

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

import sympy as sp  # noqa: E402
from mpmath import mp  # noqa: E402
import json as _json  # noqa: E402

# The muon residual the gap-6 check compares against is read from its producer's
# witness, not typed here (witness-value copy ratchet).
# Kept as the witness string here; parsed to mpf only after set_compute_dps (import-time dps ratchet).
_MUON_N5_BARE_PPB_STR = str(_json.loads((_ROOT / "computations" / "probes" / "muon-n5-connector-and-frechet-probe.witness.json").read_text())["data"]["counterterm_11p99955_and_type_b_consistency"]["bare_rel_ppb_vs_ratio"])
from qou_substrate.codata import codata  # noqa: E402
from qou_substrate.constants import q_at, vol_4_1_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85
M_PI_CHARGED_STR = "139.57039"
M_PI_CHARGED_SIG_STR = "0.00018"

T = TypeVar("T")

# 24 reduced words of S_4 in the subscript normal-form basis of HeckeH4StabilizationRung /
# HeckeH4AlgebraLaws (first letter applied innermost):
H4_BASIS_WORDS: tuple[tuple[int, ...], ...] = (
    (),
    (0,),
    (1,),
    (1, 0),
    (0, 1),
    (0, 1, 0),
    (2,),
    (1, 2),
    (2, 0),
    (2, 1),
    (0, 1, 2),
    (1, 0, 2),
    (1, 2, 1),
    (2, 0, 1),
    (2, 1, 0),
    (0, 1, 0, 2),
    (0, 1, 2, 1),
    (1, 0, 2, 1),
    (1, 2, 1, 0),
    (2, 0, 1, 0),
    (0, 1, 0, 2, 1),
    (0, 1, 2, 1, 0),
    (1, 0, 2, 1, 0),
    (0, 1, 0, 2, 1, 0),
)


def _codata_mpf(name: str) -> tuple[mp.mpf, mp.mpf]:
    entry = codata(name)
    unc = entry.uncertainty_str if entry.has_uncertainty else "0"
    return mp.mpf(entry.value_str), mp.mpf(unc)


def _mul_s0(h: Any, v: list[Any]) -> list[Any]:
    return [
        v[1], v[0] + h * v[1], v[3], v[2] + h * v[3],
        v[5], v[4] + h * v[5], v[8], v[11],
        v[6] + h * v[8], v[14], v[15], v[7] + h * v[11],
        v[18], v[19], v[9] + h * v[14], v[10] + h * v[15],
        v[21], v[22], v[12] + h * v[18], v[13] + h * v[19],
        v[23], v[16] + h * v[21], v[17] + h * v[22], v[20] + h * v[23],
    ]


def _mul_s1(h: Any, v: list[Any]) -> list[Any]:
    return [
        v[2], v[4], v[0] + h * v[2], v[5],
        v[1] + h * v[4], v[3] + h * v[5], v[9], v[12],
        v[13], v[6] + h * v[9], v[16], v[17],
        v[7] + h * v[12], v[8] + h * v[13], v[19], v[20],
        v[10] + h * v[16], v[11] + h * v[17], v[22], v[14] + h * v[19],
        v[15] + h * v[20], v[23], v[18] + h * v[22], v[21] + h * v[23],
    ]


def _mul_s2(h: Any, v: list[Any]) -> list[Any]:
    return [
        v[6], v[8], v[7], v[11],
        v[10], v[15], v[0] + h * v[6], v[2] + h * v[7],
        v[1] + h * v[8], v[12], v[4] + h * v[10], v[3] + h * v[11],
        v[9] + h * v[12], v[16], v[18], v[5] + h * v[15],
        v[13] + h * v[16], v[20], v[14] + h * v[18], v[21],
        v[17] + h * v[20], v[19] + h * v[21], v[23], v[22] + h * v[23],
    ]


def _word_action(h: Any, u: list[Any], word: tuple[int, ...]) -> list[Any]:
    cur = list(u)
    steps = (_mul_s0, _mul_s1, _mul_s2)
    for letter in word:
        cur = steps[letter](h, cur)
    return cur


def _mul_nf4(h: Any, u: list[Any], v: list[Any], zero: Any) -> list[Any]:
    out = [zero for _ in range(24)]
    for j, w in enumerate(H4_BASIS_WORDS):
        vj = v[j]
        if vj == zero:
            continue
        act = _word_action(h, u, w)
        for i in range(24):
            out[i] = out[i] + vj * act[i]
    return out


def _e4(idx: int, zero: Any, one: Any) -> list[Any]:
    v = [zero for _ in range(24)]
    v[idx] = one
    return v


def _add_v(u: list[Any], v: list[Any]) -> list[Any]:
    return [u[i] + v[i] for i in range(24)]


def _sub_v(u: list[Any], v: list[Any]) -> list[Any]:
    return [u[i] - v[i] for i in range(24)]


def _smul_v(c: Any, u: list[Any]) -> list[Any]:
    return [c * u[i] for i in range(24)]


def _trm4_weights(z: Any, h: Any, one: Any) -> list[Any]:
    two = one + one
    return [
        one, z, z, z**2,
        z**2, h * (z**2) + z, z, z**2,
        z**2, z**2, z**3, z**3,
        h * (z**2) + z, z**3, z**3, h * (z**3) + z**2,
        h * (z**3) + z**2, h * (z**3) + z**2, h * (z**3) + z**2, h * (z**3) + z**2,
        (h**2) * (z**3) + h * (z**2) + z**3, (h**2) * (z**3) + two * h * (z**2) + z,
        (h**2) * (z**3) + h * (z**2) + z**3,
        (h**3) * (z**3) + (h**2) * (z**2) + two * h * (z**3) + z**2,
    ]


def _trm4(z: Any, h: Any, v: list[Any], zero: Any, one: Any) -> Any:
    w = _trm4_weights(z, h, one)
    acc = zero
    for i in range(24):
        acc = acc + v[i] * w[i]
    return acc


def _chi_nf4(root: Any, v: list[Any]) -> Any:
    return (
        v[0]
        + root * (v[1] + v[2] + v[6])
        + (root**2) * (v[3] + v[4] + v[7] + v[8] + v[9])
        + (root**3) * (v[5] + v[10] + v[11] + v[12] + v[13] + v[14])
        + (root**4) * (v[15] + v[16] + v[17] + v[18] + v[19])
        + (root**5) * (v[20] + v[21] + v[22])
        + (root**6) * v[23]
    )


def _chi31(qv: Any, qi: Any, v: list[Any]) -> Any:
    return (
        3 * v[0]
        + (2 * qv - qi) * (v[1] + v[2] + v[6])
        + (qv**2 - 1) * (v[3] + v[4] + v[7] + v[9])
        + (qv**2 - 2) * v[8]
        + (qv**3) * (v[5] + v[12] + v[21])
        - qv * (v[10] + v[11] + v[13] + v[14] + v[20] + v[22])
        - v[17]
        - (qv**2) * v[23]
    )


def _chi22(h: Any, v: list[Any]) -> Any:
    return (
        2 * (v[0] + v[23])
        + h * (v[1] + v[2] + v[6] - v[20] - v[21] - v[22])
        - (v[3] + v[4] + v[7] + v[9] + v[15] + v[16] + v[18] + v[19])
        + (h**2 + 2) * (v[8] + v[17])
    )


def _chi211(qv: Any, qi: Any, v: list[Any]) -> Any:
    return (
        3 * v[0]
        + (qv - 2 * qi) * (v[1] + v[2] + v[6])
        + (qi**2 - 1) * (v[3] + v[4] + v[7] + v[9])
        + (qi**2 - 2) * v[8]
        - (qi**3) * (v[5] + v[12] + v[21])
        + qi * (v[10] + v[11] + v[13] + v[14] + v[20] + v[22])
        - v[17]
        - (qi**2) * v[23]
    )


def _mat_mul(a: list[list[Any]], b: list[list[Any]], zero: Any) -> list[list[Any]]:
    n = len(a)
    out = [[zero for _ in range(n)] for _ in range(n)]
    for i in range(n):
        for k in range(n):
            aik = a[i][k]
            if aik == zero:
                continue
            for j in range(n):
                out[i][j] = out[i][j] + aik * b[k][j]
    return out


def _mat_add(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    n = len(a)
    return [[a[i][j] + b[i][j] for j in range(n)] for i in range(n)]


def _mat_sub(a: list[list[Any]], b: list[list[Any]]) -> list[list[Any]]:
    n = len(a)
    return [[a[i][j] - b[i][j] for j in range(n)] for i in range(n)]


def _mat_smul(c: Any, a: list[list[Any]]) -> list[list[Any]]:
    n = len(a)
    return [[c * a[i][j] for j in range(n)] for i in range(n)]


def _mat_eye(n: int, zero: Any, one: Any) -> list[list[Any]]:
    return [[one if i == j else zero for j in range(n)] for i in range(n)]


def _verify_symbolic_and_rational_algebra() -> dict[str, Any]:
    """Verify all [CommRing R] identities of TypeBHiggsPoleSplit.lean symbolically over Q[q, q^-1]
    and over exact Fraction at the non-vacuous point q = 2 (z = 8/5)."""
    q_sym = sp.Symbol("q", nonzero=True)
    qi_sym = 1 / q_sym
    h_sym = q_sym - qi_sym
    z_sym = sp.Symbol("z")
    s_zero = sp.Integer(0)
    s_one = sp.Integer(1)

    u1 = _e4(0, s_zero, s_one)
    g0 = _e4(1, s_zero, s_one)
    g1 = _e4(2, s_zero, s_one)
    g2 = _e4(6, s_zero, s_one)
    g2_inv = _sub_v(g2, _smul_v(h_sym, u1))

    # 1. Type-B subalgebra laws
    d1 = _mul_nf4(h_sym, g0, g0, s_zero)
    d1_expected = _add_v(u1, _smul_v(h_sym, g0))
    d1_quad_lhs = _mul_nf4(
        h_sym,
        _sub_v(d1, _smul_v(q_sym**2, u1)),
        _sub_v(d1, _smul_v(qi_sym**2, u1)),
        s_zero,
    )
    four_braid_lhs = _mul_nf4(h_sym, _mul_nf4(h_sym, _mul_nf4(h_sym, d1, g1, s_zero), d1, s_zero), g1, s_zero)
    four_braid_rhs = _mul_nf4(h_sym, _mul_nf4(h_sym, _mul_nf4(h_sym, g1, d1, s_zero), g1, s_zero), d1, s_zero)
    comm_g2_lhs = _mul_nf4(h_sym, d1, g2, s_zero)
    comm_g2_rhs = _mul_nf4(h_sym, g2, d1, s_zero)

    type_b_laws_ok = all(
        sp.simplify(d1[i] - d1_expected[i]) == 0
        and sp.simplify(d1_quad_lhs[i]) == 0
        and sp.simplify(four_braid_lhs[i] - four_braid_rhs[i]) == 0
        and sp.simplify(comm_g2_lhs[i] - comm_g2_rhs[i]) == 0
        for i in range(24)
    )

    # 2. Exact 24-element T_w expansion of P_1 = (V^3 - 1)(D_1 - 1)
    v_step = _mul_nf4(h_sym, g1, g2_inv, s_zero)
    v2 = _mul_nf4(h_sym, v_step, v_step, s_zero)
    v3 = _mul_nf4(h_sym, v2, v_step, s_zero)
    p1 = _mul_nf4(h_sym, _sub_v(v3, u1), _sub_v(d1, u1), s_zero)

    ts0 = _e4(1, s_zero, s_one)
    ts1s0 = _e4(3, s_zero, s_one)
    ts2s0 = _e4(8, s_zero, s_one)
    ts1s2s0 = _e4(11, s_zero, s_one)
    ts2s1s0 = _e4(14, s_zero, s_one)

    p1_formula = _sub_v(
        _add_v(
            _add_v(
                _smul_v(h_sym**3, _sub_v(ts1s2s0, ts2s1s0)),
                _smul_v(h_sym**4, _sub_v(ts2s0, ts1s0)),
            ),
            _smul_v(h_sym**5, _sub_v(ts1s2s0, ts0)),
        ),
        _smul_v(h_sym**6, ts1s0),
    )
    tw_expansion_ok = all(sp.simplify(p1[i] - p1_formula[i]) == 0 for i in range(24))
    active_indices = [i for i in range(24) if sp.simplify(p1[i]) != 0]

    # Verify O(1), O(h^1), O(h^2) vanishing in polynomial variable h directly
    h_ind = sp.Symbol("h_ind")
    u1_h = _e4(0, s_zero, s_one)
    g0_h = _e4(1, s_zero, s_one)
    g1_h = _e4(2, s_zero, s_one)
    g2_h = _e4(6, s_zero, s_one)
    g2_inv_h = _sub_v(g2_h, _smul_v(h_ind, u1_h))
    v_h = _mul_nf4(h_ind, g1_h, g2_inv_h, s_zero)
    v3_h = _mul_nf4(h_ind, _mul_nf4(h_ind, v_h, v_h, s_zero), v_h, s_zero)
    d1_h = _mul_nf4(h_ind, g0_h, g0_h, s_zero)
    p1_h = _mul_nf4(h_ind, _sub_v(v3_h, u1_h), _sub_v(d1_h, u1_h), s_zero)
    vanishing_o0_o1_o2_ok = True
    for i in range(24):
        poly_i = sp.Poly(sp.expand(p1_h[i]), h_ind)
        if any(poly_i.nth(deg) != 0 for deg in (0, 1, 2)):
            vanishing_o0_o1_o2_ok = False

    # 3. O(h^3) commutator [T_{s1 s0}, sigma_2]
    comm_rhs = _sub_v(
        _mul_nf4(h_ind, _e4(3, s_zero, s_one), g2_h, s_zero),
        _mul_nf4(h_ind, g2_h, _e4(3, s_zero, s_one), s_zero),
    )
    comm_lhs = _sub_v(_e4(11, s_zero, s_one), _e4(14, s_zero, s_one))
    commutator_h3_ok = all(sp.simplify(comm_lhs[i] - comm_rhs[i]) == 0 for i in range(24))

    # 4. Five irreducible characters of P_1
    c4 = sp.simplify(_chi_nf4(q_sym, p1))
    c1111 = sp.simplify(_chi_nf4(-qi_sym, p1))
    c31 = sp.simplify(_chi31(q_sym, qi_sym, p1))
    c22 = sp.simplify(_chi22(h_sym, p1))
    c211 = sp.simplify(_chi211(q_sym, qi_sym, p1))
    chars_ok = (
        c4 == 0
        and c1111 == 0
        and sp.simplify(c31 + (q_sym**4) * (h_sym**4)) == 0
        and sp.simplify(c31 + (q_sym**2 - 1) ** 4) == 0
        and sp.simplify(c22 - (qi_sym**2) * (h_sym**4) * (q_sym**4 + q_sym**2 + 1)) == 0
        and sp.simplify(c211 + (qi_sym**4) * (h_sym**4)) == 0
        and sp.simplify((c211 - c31) - (q_sym**4 - qi_sym**4) * (h_sym**4)) == 0
    )

    # 5. Flagpole-projected tensor representation on (R^2)^{\otimes 4}
    t0_31 = [
        [q_sym, s_zero, s_zero, s_zero],
        [s_zero, q_sym, s_zero, s_zero],
        [s_zero, s_zero, h_sym, s_one],
        [s_zero, s_zero, s_one, s_zero],
    ]
    t1_31 = [
        [q_sym, s_zero, s_zero, s_zero],
        [s_zero, h_sym, s_one, s_zero],
        [s_zero, s_one, s_zero, s_zero],
        [s_zero, s_zero, s_zero, q_sym],
    ]
    t2_31 = [
        [h_sym, s_one, s_zero, s_zero],
        [s_one, s_zero, s_zero, s_zero],
        [s_zero, s_zero, q_sym, s_zero],
        [s_zero, s_zero, s_zero, q_sym],
    ]
    t0_22 = [
        [q_sym, s_zero, s_zero, s_zero, s_zero, s_zero],
        [s_zero, h_sym, s_zero, s_one, s_zero, s_zero],
        [s_zero, s_zero, h_sym, s_zero, s_one, s_zero],
        [s_zero, s_one, s_zero, s_zero, s_zero, s_zero],
        [s_zero, s_zero, s_one, s_zero, s_zero, s_zero],
        [s_zero, s_zero, s_zero, s_zero, s_zero, q_sym],
    ]
    t1_22 = [
        [h_sym, s_one, s_zero, s_zero, s_zero, s_zero],
        [s_one, s_zero, s_zero, s_zero, s_zero, s_zero],
        [s_zero, s_zero, q_sym, s_zero, s_zero, s_zero],
        [s_zero, s_zero, s_zero, q_sym, s_zero, s_zero],
        [s_zero, s_zero, s_zero, s_zero, h_sym, s_one],
        [s_zero, s_zero, s_zero, s_zero, s_one, s_zero],
    ]
    t2_22 = [
        [q_sym, s_zero, s_zero, s_zero, s_zero, s_zero],
        [s_zero, h_sym, s_one, s_zero, s_zero, s_zero],
        [s_zero, s_one, s_zero, s_zero, s_zero, s_zero],
        [s_zero, s_zero, s_zero, h_sym, s_one, s_zero],
        [s_zero, s_zero, s_zero, s_one, s_zero, s_zero],
        [s_zero, s_zero, s_zero, s_zero, s_zero, q_sym],
    ]

    def _flagpole_op(s0: list[list[Any]], s1: list[list[Any]], s2: list[list[Any]]) -> list[list[Any]]:
        n = len(s0)
        eye = _mat_eye(n, s_zero, s_one)
        v3_sub = _mat_sub(
            _mat_add(
                _mat_sub(
                    _mat_smul(-(h_sym**4), eye),
                    _mat_smul((h_sym**3) * (h_sym**2 + 1), s1),
                ),
                _mat_add(
                    _mat_smul(h_sym**3, s2),
                    _mat_smul((h_sym**2) * (h_sym**2 + 1), _mat_mul(s1, s2, s_zero)),
                ),
            ),
            _mat_smul(h_sym**2, _mat_mul(s2, s1, s_zero)),
        )
        d1_tilde_sub = _mat_sub(_mat_smul(qi_sym**2, _mat_mul(s0, s0, s_zero)), eye)
        return _mat_mul(v3_sub, d1_tilde_sub, s_zero)

    mp_mat = _flagpole_op(t0_31, t1_31, t2_31)
    mn_mat = _flagpole_op(t0_22, t1_22, t2_22)
    tr_p_up = sp.simplify(mp_mat[0][0] + mp_mat[1][1] + mp_mat[2][2])
    tr_n_up = sp.simplify(mn_mat[0][0] + mn_mat[1][1] + mn_mat[2][2])
    flagpole_ok = (
        sp.simplify(tr_p_up + (qi_sym**4) * (h_sym**4)) == 0
        and sp.simplify(tr_n_up - h_sym**4) == 0
        and sp.simplify((tr_n_up - tr_p_up) - (1 + qi_sym**4) * (h_sym**4)) == 0
    )

    # 6. Generic and canonical Markov trace
    trm_generic = sp.simplify(_trm4(z_sym, h_ind, p1_h, s_zero, s_one))
    trm_generic_ok = sp.simplify(trm_generic - (h_ind**5) * z_sym * (z_sym**2 - h_ind * z_sym - 1)) == 0
    z_canon = (q_sym**3) / (q_sym**2 + 1)
    trm_canon = sp.simplify(_trm4(z_canon, h_sym, p1, s_zero, s_one))
    trm_canon_cleared = sp.simplify((q_sym**2) * ((q_sym**2 + 1) ** 3) * trm_canon)
    trm_canon_ok = sp.simplify(trm_canon_cleared + ((q_sym**2 - 1) ** 5) * (q_sym**4 + q_sym**2 + 1)) == 0

    # 7. Exact rational witness model at q = 2 (matching typeBHiggsPoleSplitClass_consistent)
    q_fr = Fr(2, 1)
    qi_fr = Fr(1, 2)
    h_fr = q_fr - qi_fr  # 3/2
    z_fr = Fr(8, 5)
    p1_fr = [Fr(0, 1) for _ in range(24)]
    p1_fr[1] = -(h_fr**5)
    p1_fr[3] = -(h_fr**4 * (h_fr**2 + 1))
    p1_fr[8] = h_fr**4
    p1_fr[11] = h_fr**3 * (h_fr**2 + 1)
    p1_fr[14] = -(h_fr**3)
    trm_fr = _trm4(z_fr, h_fr, p1_fr, Fr(0, 1), Fr(1, 1))
    trm_fr_expected = -((q_fr**2 - 1) ** 5 * (q_fr**4 + q_fr**2 + 1)) / ((q_fr**2) * ((q_fr**2 + 1) ** 3))
    c31_fr = _chi31(q_fr, qi_fr, p1_fr)
    rational_q2_ok = (trm_fr == trm_fr_expected) and (c31_fr == -((q_fr**4) * (h_fr**4)))

    return {
        "type_b_subalgebra_laws_exact": bool(type_b_laws_ok),
        "tw_24_element_expansion_exact": bool(tw_expansion_ok),
        "active_basis_indices": active_indices,
        "vanishing_O1_Oh1_Oh2_exact": bool(vanishing_o0_o1_o2_ok),
        "commutator_Oh3_in_derived_subalgebra_exact": bool(commutator_h3_ok),
        "five_irreducible_h4_characters_exact": bool(chars_ok),
        "flagpole_tensor_traces_exact": bool(flagpole_ok),
        "markov_trace_generic_and_canonical_exact": bool(trm_generic_ok and trm_canon_ok),
        "rational_q2_nonvacuity_model_exact": bool(rational_q2_ok),
        "rational_q2_trM_P1": f"{trm_fr.numerator}/{trm_fr.denominator}",
        "rational_q2_chi31_P1": f"{c31_fr.numerator}/{c31_fr.denominator}",
    }


def _f_bor_at(qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    hv = qv - one / qv
    tr_bor = (mp.mpf(4) + hv**2 - mp.mpf(3) * (hv**4) - hv**6) / (hv**2 + mp.mpf(4))
    q2 = qv + one / qv
    q3 = qv**2 + one + one / (qv**2)
    return tr_bor * q2 * q3 / (qv**3)


def _trm_p1_canonical_at(qv: mp.mpf) -> mp.mpf:
    one = mp.mpf(1)
    return -(((qv**2 - one) ** 5) * (qv**4 + qv**2 + one)) / ((qv**2) * ((qv**2 + one) ** 3))


def _solve_q_with_type_b_pole(vol41: mp.mpf, r_pe: mp.mpf, lambda_bor_dimless: mp.mpf, q_init: mp.mpf) -> mp.mpf:
    """Newton-solve 2*(Vol(4_1)/hbar_q^2)*F_Bor(q) - (12 - delta_k(q)) = r_pe at full working dps."""
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    twelve = mp.mpf(12)
    eps = mp.mpf(10) ** (-42)

    def f_res(qv: mp.mpf) -> mp.mpf:
        hb = one - one / qv
        dk = -(one / three) * _trm_p1_canonical_at(qv) * lambda_bor_dimless
        return two * (vol41 / (hb**2)) * _f_bor_at(qv) - (twelve - dk) - r_pe

    cur = q_init
    for _ in range(30):
        fv = f_res(cur)
        if abs(fv) < mp.mpf(10) ** (-(mp.dps - 5)):
            break
        dfv = (f_res(cur + eps) - f_res(cur - eps)) / (two * eps)
        cur = cur - fv / dfv
    return cur


def _frechet_sigma_from_inputs(
    fn: Callable[[mp.mpf, mp.mpf], mp.mpf],
    m_e: mp.mpf,
    m_e_sig: mp.mpf,
    r_pe: mp.mpf,
    r_pe_sig: mp.mpf,
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    """Propagate (m_e +- sigma_me, r_pe +- sigma_rpe) uncertainty into fn(m_e, r_pe) at working dps."""
    two = mp.mpf(2)
    eps_me = m_e * (mp.mpf(10) ** (-35))
    eps_rp = r_pe * (mp.mpf(10) ** (-35))
    dfdme = (fn(m_e + eps_me, r_pe) - fn(m_e - eps_me, r_pe)) / (two * eps_me)
    dfdrp = (fn(m_e, r_pe + eps_rp) - fn(m_e, r_pe - eps_rp)) / (two * eps_rp)
    sig = mp.sqrt((dfdme * m_e_sig) ** 2 + (dfdrp * r_pe_sig) ** 2)
    return sig, dfdme, dfdrp


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    set_compute_dps(WORK_DPS)
    with mp.workdps(WORK_DPS):
        one = mp.mpf(1)
        two = mp.mpf(2)
        three = mp.mpf(3)
        twelve = mp.mpf(12)
        hundred = mp.mpf(100)
        ten_3 = mp.mpf("1e3")
        ten_9 = mp.mpf("1e9")
        tol_strict = mp.mpf("1e-80")

        # ── 1. Canonical substrate & CODATA-2022 calibration anchors ──────────
        q0 = q_at(WORK_DPS)
        LN_Q = mp.log(q0)

        def log_q(x: mp.mpf) -> mp.mpf:
            return mp.log(x) / LN_Q

        h0 = q0 - one / q0
        hbar0 = one - one / q0
        z0 = (q0**3) / (q0**2 + one)
        vol41 = vol_4_1_at(WORK_DPS)

        m_e_mev, m_e_sig = _codata_mpf("electron mass energy equivalent in MeV")
        r_pe, r_pe_sig = _codata_mpf("proton-electron mass ratio")
        m_p_mev = m_e_mev * r_pe
        m_p_exp_direct, m_p_sig_direct = _codata_mpf("proton mass energy equivalent in MeV")
        m_mu_exp_mev, m_mu_sig_mev = _codata_mpf("muon mass energy equivalent in MeV")
        r_mu_exp, r_mu_sig = _codata_mpf("muon-electron mass ratio")
        m_mu_exp_from_ratio = m_e_mev * r_mu_exp
        dnp_exp_mev, dnp_sig_mev = _codata_mpf("neutron-proton mass difference energy equivalent in MeV")
        m_pi_mev = mp.mpf(M_PI_CHARGED_STR)
        m_pi_sig = mp.mpf(M_PI_CHARGED_SIG_STR)

        # Verify log_q(q0^4) == 4 exactly at 85+ dps
        log_q_q4_err = abs(log_q(q0**4) - mp.mpf(4))

        # ── 2. Numerical 85-dps cross-check of H_4(q_0) P_1 expansion ─────────
        u1 = _e4(0, mp.mpf(0), one)
        g0 = _e4(1, mp.mpf(0), one)
        g1 = _e4(2, mp.mpf(0), one)
        g2 = _e4(6, mp.mpf(0), one)
        g2_inv = _sub_v(g2, _smul_v(h0, u1))
        v_step = _mul_nf4(h0, g1, g2_inv, mp.mpf(0))
        v3 = _mul_nf4(h0, _mul_nf4(h0, v_step, v_step, mp.mpf(0)), v_step, mp.mpf(0))
        d1 = _mul_nf4(h0, g0, g0, mp.mpf(0))
        p1_vec = _mul_nf4(h0, _sub_v(v3, u1), _sub_v(d1, u1), mp.mpf(0))

        chi4_val = _chi_nf4(q0, p1_vec)
        chi1111_val = _chi_nf4(-one / q0, p1_vec)
        chi31_val = _chi31(q0, one / q0, p1_vec)
        chi22_val = _chi22(h0, p1_vec)
        chi211_val = _chi211(q0, one / q0, p1_vec)
        trm_val = _trm4(z0, h0, p1_vec, mp.mpf(0), one)
        trm_closed = _trm_p1_canonical_at(q0)

        abs_chi31 = -chi31_val
        abs_chi31_closed = (q0**4) * (h0**4)
        chi_conj_diff = chi211_val - chi31_val
        chi_conj_closed = (q0**4 - q0 ** (-4)) * (h0**4)
        flagpole_diff_closed = (one + q0 ** (-4)) * (h0**4)

        h4_num_err = max(
            abs(chi4_val),
            abs(chi1111_val),
            abs(abs_chi31 - abs_chi31_closed),
            abs(abs_chi31 - (q0**2 - one) ** 4),
            abs(chi22_val - (q0 ** (-2)) * (h0**4) * (q0**4 + q0**2 + one)),
            abs(chi211_val + (q0 ** (-4)) * (h0**4)),
            abs(chi_conj_diff - chi_conj_closed),
            abs(trm_val - trm_closed),
            log_q_q4_err,
        )

        # ── 3. Gap 4: Strong n-p Isospin Split Delta m_np^strong ──────────────
        # Primary Type-B (3,1) cyclic character magnitude: |chi_{(3,1)}(P_1)| * m_p = q_0^4 h_0^4 m_p
        dm_np_strong_mev = abs_chi31_closed * m_p_mev

        def _dm_strong_of_inputs(me_in: mp.mpf, rpe_in: mp.mpf) -> mp.mpf:
            # Solve bare proton pin 2*(Vol(4_1)/hbar^2)*F_Bor(q) - 12 = rpe_in
            qv = _solve_q_with_type_b_pole(vol41, rpe_in, mp.mpf(0), q0)
            return ((qv**2 - one) ** 4) * (me_in * rpe_in)

        dm_np_strong_sig_pred, _, _ = _frechet_sigma_from_inputs(
            _dm_strong_of_inputs, m_e_mev, m_e_sig, r_pe, r_pe_sig
        )

        # BMW lattice QCD+QED benchmark (Borsanyi et al. 2015, Science 347, 1452):
        # Delta m_np^QCD = +2.52 +- 0.17 (stat) +- 0.24 (syst) MeV
        bmw_qcd_mev = mp.mpf("2.52")
        bmw_qcd_stat_mev = mp.mpf("0.17")
        bmw_qcd_syst_mev = mp.mpf("0.24")
        bmw_qcd_comb_mev = mp.sqrt(bmw_qcd_stat_mev**2 + bmw_qcd_syst_mev**2)
        bmw_qed_mev = mp.mpf("-1.00")
        bmw_qed_comb_mev = mp.sqrt(mp.mpf("0.07") ** 2 + mp.mpf("0.14") ** 2)

        dm_strong_rel_vs_bmw = (dm_np_strong_mev - bmw_qcd_mev) / bmw_qcd_mev
        dm_strong_pull_stat = (dm_np_strong_mev - bmw_qcd_mev) / bmw_qcd_stat_mev
        dm_strong_pull_comb = (dm_np_strong_mev - bmw_qcd_mev) / bmw_qcd_comb_mev

        # Companion two-channel (2,1,1) - (3,1) conjugate split + derived D_3 intra-nucleon Coulomb
        dm_conj_split_mev = chi_conj_closed * m_p_mev
        dm_flagpole_split_mev = flagpole_diff_closed * m_p_mev

        # Derived Form-B alpha_q and D_3 uniform-ball / q-Hankel EM shift for transparent two-channel audit
        q9 = (q0**9 - q0 ** (-9)) / h0
        q10 = (q0**10 - q0 ** (-10)) / h0
        q2_int = q0 + one / q0
        t0_em = q0 * q9 * q10 + two / (three * mp.pi)
        hab_norm = q2_int / (mp.mpf(8) * mp.pi)
        a_inv = t0_em
        for _ in range(40):
            fv = a_inv**3 - t0_em * (a_inv**2) - hab_norm * a_inv + (h0**2) * hab_norm
            dfv = three * (a_inv**2) - two * t0_em * a_inv - hab_norm
            a_inv = a_inv - fv / dfv
        alpha_q = one / a_inv
        c_fcc = ((three / (mp.mpf(4) * mp.pi * mp.sqrt(two))) ** (one / three)) * (three / two)
        f_ball = mp.mpf(3) / mp.mpf(5)
        de_em_fcc_ball_mev = -(one / three) * f_ball * alpha_q * m_pi_mev / c_fcc
        dm_total_conj_plus_fcc_ball_mev = dm_conj_split_mev + de_em_fcc_ball_mev

        # ── 4. Gap 6: Proton-Muon Pin Type-B Counterterm & Unit Audit ─────────
        # Borromean hyperbolic scale Lambda_q = Lambda_Bor = 8 G m_e
        lambda_bor_dimless = mp.mpf(8) * mp.catalan
        lambda_q_mev = lambda_bor_dimless * m_e_mev

        # Dimensionless counterterm delta_k in 2*(m_mu/m_e)*F_Bor - (12 - delta_k) = m_p/m_e:
        delta_k_at_q0 = -(one / three) * trm_closed * lambda_bor_dimless
        twelve_minus_delta_k_q0 = twelve - delta_k_at_q0

        # Dimensional energy shift on Lambda_q = 8 G m_e:
        delta_e_pole_mev = delta_k_at_q0 * m_e_mev
        delta_e_pole_kev = delta_e_pole_mev * ten_3

        # Bare proton-pinned muon prediction (baseline before Type-B boundary pole)
        r_mu_bare = vol41 / (hbar0**2)
        m_mu_bare_mev = m_e_mev * r_mu_bare
        bare_rel_ppb_vs_ratio_mev = (m_mu_bare_mev / m_mu_exp_from_ratio - one) * ten_9
        bare_pull_vs_ratio_mev = (m_mu_bare_mev - m_mu_exp_from_ratio) / m_mu_sig_mev
        bare_rel_ppb_vs_direct_mev = (m_mu_bare_mev / m_mu_exp_mev - one) * ten_9
        bare_pull_vs_direct_mev = (m_mu_bare_mev - m_mu_exp_mev) / m_mu_sig_mev

        # Exact re-solved q_0^TypeB under 2*(Vol(4_1)/hbar_q^2)*F_Bor(q) - (12 - delta_k(q)) = m_p/m_e
        q0_type_b = _solve_q_with_type_b_pole(vol41, r_pe, lambda_bor_dimless, q0)
        hbar_type_b = one - one / q0_type_b
        trm_type_b = _trm_p1_canonical_at(q0_type_b)
        delta_k_type_b = -(one / three) * trm_type_b * lambda_bor_dimless
        pin_residual_type_b = (
            two * (vol41 / (hbar_type_b**2)) * _f_bor_at(q0_type_b)
            - (twelve - delta_k_type_b)
            - r_pe
        )
        dq_over_q0_ppb = (q0_type_b / q0 - one) * ten_9

        r_mu_type_b = vol41 / (hbar_type_b**2)
        m_mu_type_b_mev = m_e_mev * r_mu_type_b

        def _mmu_type_b_of_inputs(me_in: mp.mpf, rpe_in: mp.mpf) -> mp.mpf:
            qv = _solve_q_with_type_b_pole(vol41, rpe_in, lambda_bor_dimless, q0_type_b)
            hb = one - one / qv
            return me_in * (vol41 / (hb**2))

        m_mu_type_b_sig_pred, _, _ = _frechet_sigma_from_inputs(
            _mmu_type_b_of_inputs, m_e_mev, m_e_sig, r_pe, r_pe_sig
        )

        # Comparison against CODATA-2022 direct m_mu (105.6583755 +- 0.0000023 MeV)
        type_b_rel_ppb_vs_direct_mev = (m_mu_type_b_mev / m_mu_exp_mev - one) * ten_9
        type_b_pull_vs_direct_mev = (m_mu_type_b_mev - m_mu_exp_mev) / m_mu_sig_mev

        # Comparison against CODATA-2022 ratio-derived m_e * (m_mu/m_e) (master-atlas convention)
        type_b_rel_ppb_vs_ratio_mev = (m_mu_type_b_mev / m_mu_exp_from_ratio - one) * ten_9
        type_b_pull_vs_ratio_mev = (m_mu_type_b_mev - m_mu_exp_from_ratio) / m_mu_sig_mev
        type_b_pull_vs_ratio_unc = (r_mu_type_b - r_mu_exp) / r_mu_sig

        # Explicit keV-vs-MeV factor-1000 unit audit:
        #   - delta_E_pole = +0.2298731628... keV = +0.0002298731628... MeV acts on the PROTON
        #     side of m_p = 2 m_mu F_Bor - (12 - delta_k) m_e (where 2 F_Bor(q_0) = 8.938277...).
        #   - Induced shift on m_mu itself is m_mu^TypeB - m_mu^bare = -0.02241964... keV
        #     (-2.241964e-5 MeV = -212.190 ppb), NOT +0.229873 MeV (which would confuse keV with
        #     MeV by a factor of 1000 and miss m_mu by ~2.12e5 ppb).
        induced_mmu_shift_mev = m_mu_type_b_mev - m_mu_bare_mev
        induced_mmu_shift_kev = induced_mmu_shift_mev * ten_3
        unit_factor_kev_per_mev = delta_e_pole_kev / delta_e_pole_mev
        wrong_1000x_mev_error_ppb = (delta_e_pole_kev / (two * _f_bor_at(q0) * m_mu_exp_mev)) * ten_9

        sym_res = _verify_symbolic_and_rational_algebra()

        assertions = [
            {
                "name": "type_b_subalgebra_and_24_element_tw_expansion_exact",
                "passed": bool(
                    sym_res["type_b_subalgebra_laws_exact"]
                    and sym_res["tw_24_element_expansion_exact"]
                    and sym_res["vanishing_O1_Oh1_Oh2_exact"]
                    and sym_res["commutator_Oh3_in_derived_subalgebra_exact"]
                ),
                "computed": "1",
                "expected": "1",
                "tolerance": "0",
                "source": "TypeBHiggsPoleSplit.{poleD1_four_braid_gen1, poleSplitP1_tw_expansion, poleSplitP1_eq_h_cube_smul, ts1s2s0_sub_ts2s1s0_eq_commutator}",
            },
            {
                "name": "h4_five_characters_flagpole_and_markov_trace_exact",
                "passed": bool(
                    sym_res["five_irreducible_h4_characters_exact"]
                    and sym_res["flagpole_tensor_traces_exact"]
                    and sym_res["markov_trace_generic_and_canonical_exact"]
                    and sym_res["rational_q2_nonvacuity_model_exact"]
                    and h4_num_err < tol_strict
                ),
                "computed": fmt(h4_num_err, 25),
                "expected": "0",
                "tolerance": "1e-80",
                "source": "TypeBHiggsPoleSplit.{chi31_poleSplitP1, chi22_poleSplitP1, chi211_poleSplitP1, trNeutronFlagUp_sub_trProtonFlagUp, trM4_poleSplitP1_canonical_cleared}",
            },
            {
                "name": "gap4_strong_np_isospin_split_2p72065_MeV_within_bmw_lattice",
                "passed": bool(
                    abs(dm_np_strong_mev - mp.mpf("2.7206549225072479269")) < mp.mpf("1e-16")
                    and abs(dm_strong_pull_comb) <= one
                    and abs(dm_strong_pull_stat) <= two
                ),
                "computed": fmt(dm_np_strong_mev, 20),
                "expected": "2.52",
                "tolerance": "0.34",
                "source": "TypeBHiggsPoleSplit.chi31_poleSplitP1 vs Borsanyi et al. 2015 BMW lattice QCD (+2.52 +- 0.17 +- 0.24 MeV)",
            },
            {
                "name": "gap6_proton_pin_type_b_pole_shift_0p229873_keV_unit_audit",
                "passed": bool(
                    abs(delta_e_pole_kev - mp.mpf("0.22987316284847097994")) < mp.mpf("1e-16")
                    and abs(unit_factor_kev_per_mev - ten_3) < tol_strict
                    and abs(pin_residual_type_b) < tol_strict
                ),
                "computed": fmt(delta_e_pole_kev, 20),
                "expected": "0.22987316284847097994",
                "tolerance": "1e-16",
                "source": "TypeBHiggsPoleSplit.{proton_pin_typeB_counterterm_balance, typeBHiggsPoleSplitClass_consequences}",
            },
            {
                "name": "gap6_muon_mass_residual_minus_1p025_ppb_within_0p05_sigma",
                "passed": bool(
                    abs(bare_rel_ppb_vs_ratio_mev - mp.mpf(_MUON_N5_BARE_PPB_STR)) < mp.mpf("1e-9")
                    and abs(type_b_rel_ppb_vs_direct_mev - mp.mpf("-1.025007733")) < mp.mpf("1e-6")
                    and abs(type_b_pull_vs_direct_mev) < mp.mpf("0.05")
                    and abs(type_b_pull_vs_ratio_mev) < mp.mpf("0.05")
                ),
                "computed": fmt(type_b_rel_ppb_vs_direct_mev, 15),
                "expected": "0",
                "tolerance": "21.8",
                "source": "CODATA 2022 m_mu = 105.6583755(23) MeV (1-sigma = 21.77 ppb; Type-B residual = -1.025 ppb, -0.047 sigma)",
            },
        ]

        data: dict[str, Any] = {
            "work_dps": WORK_DPS,
            "out_dps": OUT_DPS,
            "q0_anchor": "proton",
            "lean_module": "folio/quantum-observable-universe/lean/QOU/Nuclear/TypeBHiggsPoleSplit.lean",
            "conditional_class": "QOU.Nuclear.TypeBHiggsPoleSplit.TypeBHiggsPoleSplitClass",
            "calibration_inputs": {
                "q0_proton_85dps": fmt(q0, OUT_DPS),
                "h0_85dps": fmt(h0, OUT_DPS),
                "hbar_q0_85dps": fmt(hbar0, OUT_DPS),
                "ln_q0_85dps": fmt(LN_Q, OUT_DPS),
                "markov_z_q0_85dps": fmt(z0, OUT_DPS),
                "vol_4_1_85dps": fmt(vol41, OUT_DPS),
                "F_Bor_q0_85dps": fmt(_f_bor_at(q0), OUT_DPS),
                "m_e_MeV": fmt(m_e_mev, OUT_DPS),
                "m_e_sigma_MeV": fmt(m_e_sig, 25),
                "mass_ratio_p_e": fmt(r_pe, OUT_DPS),
                "mass_ratio_p_e_sigma": fmt(r_pe_sig, 25),
                "m_p_from_ratio_MeV": fmt(m_p_mev, OUT_DPS),
                "m_p_direct_CODATA_MeV": fmt(m_p_exp_direct, 25),
                "m_p_direct_sigma_MeV": fmt(m_p_sig_direct, 25),
                "m_pi_charged_MeV": fmt(m_pi_mev, 25),
                "m_pi_charged_sigma_MeV": fmt(m_pi_sig, 25),
            },
            "symbolic_and_rational_verification": sym_res,
            "h4_pole_split_at_q0": {
                "chi_4_P1": "0",
                "chi_1111_P1": "0",
                "chi_31_P1": fmt(chi31_val, OUT_DPS),
                "abs_chi_31_P1_q4_h4": fmt(abs_chi31_closed, OUT_DPS),
                "chi_22_P1": fmt(chi22_val, OUT_DPS),
                "chi_211_P1": fmt(chi211_val, OUT_DPS),
                "chi_211_minus_chi_31_P1": fmt(chi_conj_closed, OUT_DPS),
                "flagpole_up_n_minus_p": fmt(flagpole_diff_closed, OUT_DPS),
                "trM4_canonical_P1": fmt(trm_closed, OUT_DPS),
            },
            "gap4_strong_np_isospin_split": {
                "formula": "|chi_{(3,1)}((V^3 - 1)(D_1 - 1))| * m_p = q_0^4 * (q_0 - q_0^-1)^4 * m_p = (q_0^2 - 1)^4 * m_p",
                "pred_MeV": fmt(dm_np_strong_mev, OUT_DPS),
                "sigma_pred_MeV": fmt(dm_np_strong_sig_pred, 30),
                "exp_bmw2015_qcd_MeV": fmt(bmw_qcd_mev, 10),
                "sigma_exp_bmw2015_stat_MeV": fmt(bmw_qcd_stat_mev, 10),
                "sigma_exp_bmw2015_syst_MeV": fmt(bmw_qcd_syst_mev, 10),
                "sigma_exp_bmw2015_comb_MeV": fmt(bmw_qcd_comb_mev, 25),
                "rel_err_vs_bmw2015": fmt(dm_strong_rel_vs_bmw, 30),
                "rel_err_vs_bmw2015_pct": fmt(dm_strong_rel_vs_bmw * hundred, 20),
                "pull_vs_bmw2015_stat_sigma": fmt(dm_strong_pull_stat, 20),
                "pull_vs_bmw2015_comb_sigma": fmt(dm_strong_pull_comb, 20),
                "companion_channels_transparent_audit": {
                    "conjugate_211_minus_31_strong_MeV": fmt(dm_conj_split_mev, OUT_DPS),
                    "derived_D3_uniform_ball_EM_MeV": fmt(de_em_fcc_ball_mev, OUT_DPS),
                    "conjugate_plus_D3_ball_total_Delta_m_np_MeV": fmt(dm_total_conj_plus_fcc_ball_mev, OUT_DPS),
                    "codata2022_total_Delta_m_np_MeV": fmt(dnp_exp_mev, 20),
                    "codata2022_total_Delta_m_np_sigma_MeV": fmt(dnp_sig_mev, 20),
                    "conjugate_plus_D3_ball_rel_err_pct_vs_codata": fmt(
                        (dm_total_conj_plus_fcc_ball_mev / dnp_exp_mev - one) * hundred, 20
                    ),
                    "flagpole_up_strong_MeV": fmt(dm_flagpole_split_mev, OUT_DPS),
                    "strong_31_plus_bmw_qed_MeV": fmt(dm_np_strong_mev + bmw_qed_mev, 25),
                    "bmw_qed_comb_sigma_MeV": fmt(bmw_qed_comb_mev, 25),
                },
            },
            "gap6_proton_muon_type_b_counterterm": {
                "formula_pin": "2 * (Vol(4_1) / hbar_q^2) * F_Bor(q) - (12 - delta_k(q)) = m_p / m_e",
                "formula_delta_k": "delta_k(q) = -(1/3) * tr_M((V^3 - 1)(D_1 - 1)) * (8 * G)",
                "lambda_bor_dimless_8G": fmt(lambda_bor_dimless, OUT_DPS),
                "lambda_q_bor_MeV": fmt(lambda_q_mev, OUT_DPS),
                "delta_k_at_bare_q0_dimless": fmt(delta_k_at_q0, OUT_DPS),
                "twelve_minus_delta_k_at_bare_q0": fmt(twelve_minus_delta_k_q0, OUT_DPS),
                "delta_E_pole_on_proton_pin_MeV": fmt(delta_e_pole_mev, OUT_DPS),
                "delta_E_pole_on_proton_pin_keV": fmt(delta_e_pole_kev, OUT_DPS),
                "q0_type_b_85dps": fmt(q0_type_b, OUT_DPS),
                "dq_type_b_minus_bare_ppb": fmt(dq_over_q0_ppb, 25),
                "pin_inversion_residual": fmt(abs(pin_residual_type_b), 25),
                "m_mu_bare_proton_pin_MeV": fmt(m_mu_bare_mev, OUT_DPS),
                "m_mu_type_b_pred_MeV": fmt(m_mu_type_b_mev, OUT_DPS),
                "m_mu_type_b_sigma_pred_MeV": fmt(m_mu_type_b_sig_pred, 30),
                "m_mu_ratio_type_b_pred": fmt(r_mu_type_b, OUT_DPS),
                "exp_codata2022_direct_MeV": fmt(m_mu_exp_mev, 25),
                "sigma_exp_codata2022_direct_MeV": fmt(m_mu_sig_mev, 25),
                "exp_codata2022_from_ratio_MeV": fmt(m_mu_exp_from_ratio, OUT_DPS),
                "exp_codata2022_ratio_mu_e": fmt(r_mu_exp, 25),
                "sigma_exp_codata2022_ratio_mu_e": fmt(r_mu_sig, 25),
                "bare_rel_ppb_vs_ratio_MeV": fmt(bare_rel_ppb_vs_ratio_mev, 25),
                "bare_pull_sigma_vs_ratio_MeV": fmt(bare_pull_vs_ratio_mev, 20),
                "bare_rel_ppb_vs_direct_MeV": fmt(bare_rel_ppb_vs_direct_mev, 25),
                "bare_pull_sigma_vs_direct_MeV": fmt(bare_pull_vs_direct_mev, 20),
                "type_b_rel_ppb_vs_direct_MeV": fmt(type_b_rel_ppb_vs_direct_mev, 25),
                "type_b_pull_sigma_vs_direct_MeV": fmt(type_b_pull_vs_direct_mev, 20),
                "type_b_rel_ppb_vs_ratio_MeV": fmt(type_b_rel_ppb_vs_ratio_mev, 25),
                "type_b_pull_sigma_vs_ratio_MeV": fmt(type_b_pull_vs_ratio_mev, 20),
                "type_b_pull_sigma_vs_ratio_unc": fmt(type_b_pull_vs_ratio_unc, 20),
                "unit_audit_keV_vs_MeV_factor_1000": {
                    "delta_E_pole_MeV": fmt(delta_e_pole_mev, 30),
                    "delta_E_pole_keV": fmt(delta_e_pole_kev, 30),
                    "exact_ratio_keV_over_MeV": fmt(unit_factor_kev_per_mev, 20),
                    "two_F_Bor_leverage_factor": fmt(two * _f_bor_at(q0), 25),
                    "induced_m_mu_shift_MeV": fmt(induced_mmu_shift_mev, 30),
                    "induced_m_mu_shift_keV": fmt(induced_mmu_shift_kev, 30),
                    "audit_note": (
                        "delta_E_pole = -(1/3) tr_M(P_1) (8 G m_e) = +0.2298731628 keV = +2.298731628e-4 MeV "
                        "acts on the proton mass-identity RHS (dividing by ~2 F_Bor = 8.938277 into m_mu to "
                        "produce dm_mu = -0.022420 keV = -212.190 ppb, moving +211.206 ppb -> -1.025 ppb vs "
                        "direct CODATA m_mu, -0.984 ppb vs m_e*(m_mu/m_e)). Confusing 0.229873 keV with "
                        "0.229873 MeV (a 1000x unit error) would shift m_mu by ~"
                        + fmt(wrong_1000x_mev_error_ppb, 8)
                        + " ppb and is explicitly excluded."
                    ),
                },
            },
        }
        return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--write-witness", action="store_true", help="Write witness JSON (default behavior)")
    parser.add_argument("--no-write-witness", action="store_true", help="Skip writing witness JSON")
    args = parser.parse_args()

    t0_ns = time.monotonic_ns()
    data, assertions = run_probe()
    dur_ms = (time.monotonic_ns() - t0_ns) // 1_000_000

    all_passed = all(bool(a["passed"]) for a in assertions)
    if not all_passed:
        raise RuntimeError(f"Probe assertions failed: {assertions}")

    g4 = data["gap4_strong_np_isospin_split"]
    g6 = data["gap6_proton_muon_type_b_counterterm"]
    print(f"q0 (bare proton, 85 dps) : {data['calibration_inputs']['q0_proton_85dps'][:36]}...")
    print(f"q0 (Type-B pole, 85 dps) : {g6['q0_type_b_85dps'][:36]}... (dq = +{g6['dq_type_b_minus_bare_ppb'][:10]} ppb)")
    print(
        f"Gap 4 Delta m_np^strong  : +{g4['pred_MeV'][:10]} MeV vs BMW +2.52 +- 0.17(stat) +- 0.24(syst) MeV "
        f"(+{g4['rel_err_vs_bmw2015_pct'][:6]}%, +{g4['pull_vs_bmw2015_stat_sigma'][:5]}sigma stat / +{g4['pull_vs_bmw2015_comb_sigma'][:5]}sigma comb)"
    )
    print(
        f"Gap 6 proton-pin shift   : +{g6['delta_E_pole_on_proton_pin_keV'][:10]} keV "
        f"(+{g6['delta_E_pole_on_proton_pin_MeV'][:12]} MeV; 12 - delta_k = {g6['twelve_minus_delta_k_at_bare_q0'][:12]})"
    )
    print(
        f"Gap 6 m_mu residual      : +{g6['bare_rel_ppb_vs_ratio_MeV'][:7]} ppb -> "
        f"{g6['type_b_rel_ppb_vs_direct_MeV'][:7]} ppb ({g6['type_b_pull_sigma_vs_direct_MeV'][:6]}sigma vs CODATA m_mu; "
        f"{g6['type_b_rel_ppb_vs_ratio_MeV'][:7]} ppb vs m_e*(m_mu/m_e))"
    )
    print(f"All {len(assertions)}/{len(assertions)} assertions passed in {dur_ms} ms.")

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "type-b-higgs-pole-split-probe",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "probes",
        )
        wb.set_description(
            "85-dps proton-pinned zero-fit probe for the Type-B Hecke boundary pole split "
            "P_1 = (V^3 - 1)(D_1 - 1) in H_3^B(q) <= H_4(q), O(h^4) commutator suppression, "
            "strong n-p isospin split Delta m_np^strong = +2.72065 MeV (vs BMW lattice +2.52 +- 0.17 MeV), "
            "and proton-muon pin Type-B counterterm +0.229873 keV on Lambda_q = 8 G m_e "
            "(+211.206 ppb -> -1.025 ppb, -0.047 sigma, with keV-vs-MeV factor-1000 unit audit)."
        )
        wb.set_content_block("prop:type-b-higgs-pole-split")
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        with mp.workdps(WORK_DPS):
            q0_50_str = fmt(mp.mpf(data["calibration_inputs"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        for a in assertions:
            wb.add_assertion(
                a["name"],
                computed=a["computed"],
                expected=a["expected"],
                tolerance=a["tolerance"],
                source=a["source"],
            )
        for k, v in data.items():
            wb.add_data(k, v)
        out_path = wb.save({"q0Anchor": "proton", "q0Value": q0_50_str})
        print(f"Wrote witness: {Path(out_path).relative_to(_ROOT)}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
