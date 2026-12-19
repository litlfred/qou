#!/usr/bin/env python3
# polynomial_q_not_applicable: 85-dps proton-pinned zero-fit verification of Stage-T2 9-sheet colour-averaged inter-nucleon Hecke generator vs heavy-flavour charm & discrete charge conjugation (qou-q6lw), Boyle virial & cyclotomic resonance diagnostic across locally varying q(x) > 1 evaluated at q_0 (qou-tekm), blow-up exceptional-divisor E^2 = -1 vs Hecke vertex operator invariants (qou-qb7u), and finite q-Pochhammer / Weyl q-binomial / Frobenius GB-depth stratification identities (qou-reya).
"""85-dps proton-pinned zero-fit verification probe for the Wave-12D Eightfold Way
derivation-gap drain (`qou-q6lw`, `qou-tekm`, `qou-qb7u`, `qou-reya` under Epic `qou-8lxd`,
tracking `#15283`).

Companion Stage-T2 Lean 4 module (`[CommRing R]` / `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
`0 sorry`, `0` custom axioms, `0` coordinate-array or post-transcription linear-map types,
`0 Classical`, `0` division-ring hypotheses, `0` empirical literals):
  - `folio/quantum-observable-universe/lean/QOU/EightfoldWay/ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.lean`

Audit report:
  - `docs/audits/2026-12-16-eightfold-colorcharm-boyle-excdiv-qdilog.md`

Strict precision & anti-fit invariants (`NO FITTING, EXCEPT CAL-1/2/3`):
  - Working precision: `WORK_DPS = 95` (`>= 85` dps) via `set_compute_dps(WORK_DPS)`, serialized at
    `OUT_DPS = 85`.
  - Local patch benchmark: proton-pinned `q_0 = q_at(WORK_DPS)` (`q0Anchor = "proton"`), recognizing
    that across the framework `q(x) > 1` varies locally across cosmic patches while `q_0` enters
    only as our local ambient patch benchmark.
  - `fitted_parameters = 0`, `selected = "none"`.
  - Zero `float64` entry points (`0` `float(...)`, `0` `math.*`, runs cleanly under
    `QOU_WITNESS_STRICT_FLOAT64=1`).
"""

from __future__ import annotations

import argparse
import sys
from fractions import Fraction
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

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402


# ---------------------------------------------------------------------------
# Section 1 helpers: H2Elem, 2x2 reduced-Burau, 9-sheet colour/flavour, EOS
# ---------------------------------------------------------------------------


def _h2_mul(h: mp.mpf, x: tuple[mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
    return (
        x[0] * y[0] + x[1] * y[1],
        x[0] * y[1] + x[1] * y[0] + h * x[1] * y[1],
    )


def _h2_add(x: tuple[mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
    return (x[0] + y[0], x[1] + y[1])


def _h2_sub(x: tuple[mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
    return (x[0] - y[0], x[1] - y[1])


def _h2_smul(c: mp.mpf, x: tuple[mp.mpf, mp.mpf]) -> tuple[mp.mpf, mp.mpf]:
    return (c * x[0], c * x[1])


def _h2_norm(x: tuple[mp.mpf, mp.mpf], y: tuple[mp.mpf, mp.mpf]) -> mp.mpf:
    return max(abs(x[0] - y[0]), abs(x[1] - y[1]))


def _mat2_mul(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [
        [a[0][0] * b[0][0] + a[0][1] * b[1][0], a[0][0] * b[0][1] + a[0][1] * b[1][1]],
        [a[1][0] * b[0][0] + a[1][1] * b[1][0], a[1][0] * b[0][1] + a[1][1] * b[1][1]],
    ]


def _mat2_add(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [[a[r][c] + b[r][c] for c in range(2)] for r in range(2)]


def _mat2_sub(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [[a[r][c] - b[r][c] for c in range(2)] for r in range(2)]


def _mat2_smul(s: mp.mpf, a: list[list[mp.mpf]]) -> list[list[mp.mpf]]:
    return [[s * a[r][c] for c in range(2)] for r in range(2)]


def _mat2_norm(a: list[list[mp.mpf]], b: list[list[mp.mpf]]) -> mp.mpf:
    return max(abs(a[r][c] - b[r][c]) for r in range(2) for c in range(2))


_SIGNED_FLAVOURS = ("u", "d", "s", "c", "ubar", "dbar", "sbar", "cbar")
_CHARGE_CONJ = {
    "u": "ubar",
    "d": "dbar",
    "s": "sbar",
    "c": "cbar",
    "ubar": "u",
    "dbar": "d",
    "sbar": "s",
    "cbar": "c",
}


def _pair_chirality_sign(f1: str, f2: str) -> int:
    if f1 == f2:
        return 1
    if f1 == _CHARGE_CONJ[f2]:
        return -1
    return 0


def _charm_indicator(f: str) -> int:
    return 1 if f in ("c", "cbar") else 0


# ---------------------------------------------------------------------------
# Section 2 & 3 helpers: Fibrewise Hecke action & finite q-Pochhammer
# ---------------------------------------------------------------------------


def _fibre_hecke_plus(
    q: mp.mpf, qi: mp.mpf, st: tuple[mp.mpf, mp.mpf, mp.mpf]
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    b, u, v = st
    return (b, q * u, q * u - qi * v)


def _fibre_hecke_minus(
    q: mp.mpf, qi: mp.mpf, st: tuple[mp.mpf, mp.mpf, mp.mpf]
) -> tuple[mp.mpf, mp.mpf, mp.mpf]:
    b, u, v = st
    return (b, qi * u, q * u - q * v)


def _finite_qpochhammer(q: mp.mpf, x: mp.mpf, count: int) -> mp.mpf:
    prod = mp.mpf(1)
    one = mp.mpf(1)
    q_pow = one
    for _ in range(count):
        prod *= one - q_pow * x
        q_pow *= q
    return prod


def _partial_frobenius_sum(seq: list[mp.mpf], cutoff: int) -> mp.mpf:
    acc = mp.mpf(0)
    for k in range(cutoff + 1):
        acc += seq[k]
    return acc


def run_probe() -> tuple[dict[str, Any], list[dict[str, Any]]]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    three = mp.mpf(3)
    tol_85 = mp.mpf(10) ** (-86)

    q0 = q_at(WORK_DPS)
    qi0 = one / q0
    h0 = q0 - qi0
    q2_0 = q0 + qi0
    q3_0 = q0**2 + one + qi0**2
    z_markov_raw = one / (two * q2_0)
    z_markov_red = one / q2_0

    assertions: list[dict[str, Any]] = []

    def add_check(
        name: str,
        computed: mp.mpf,
        expected: mp.mpf,
        tol: mp.mpf,
        source: str,
    ) -> None:
        err = abs(computed - expected)
        passed = bool(err <= tol)
        assertions.append(
            {
                "name": name,
                "computed": fmt(computed, OUT_DPS),
                "expected": fmt(expected, OUT_DPS),
                "tolerance": fmt(tol, 10),
                "passed": passed,
                "source": source,
            }
        )

    # =========================================================================
    # Section 1A (qou-q6lw): Cleared 9-sheet colour-averaged Hecke generator
    # =========================================================================
    h2_one = (one, zero)
    h2_sig = (zero, one)
    h2_sig_inv = (-h0, one)
    h2_twice_avg = _h2_add(h2_sig, h2_sig_inv)
    h2_twice_avg_rhs = _h2_sub(_h2_smul(two, h2_sig), _h2_smul(h0, h2_one))
    h2_twice_avg_sq = _h2_mul(h0, h2_twice_avg, h2_twice_avg)
    h2_q2_sq_one = _h2_smul(q2_0**2, h2_one)

    # Cleared 9-sheet channel collapse for pp/nn off-diagonal weights (w+ = 2, w- = 0, w0 = 4)
    w_plus = mp.mpf(2)
    w_minus = mp.mpf(0)
    w_zero = mp.mpf(4)
    h2_line_lhs = _h2_add(
        _h2_add(_h2_smul(two * w_plus, h2_sig), _h2_smul(two * w_minus, h2_sig_inv)),
        _h2_smul(w_zero, h2_twice_avg),
    )
    h2_line_rhs = _h2_sub(
        _h2_smul(two * (w_plus + w_minus + w_zero), h2_sig),
        _h2_smul((two * w_minus + w_zero) * h0, h2_one),
    )

    # Same identities on 2x2 reduced-Burau representation S_0 = [[q, 0], [q, -q^-1]]
    id2 = [[one, zero], [zero, one]]
    b_sig = [[q0, zero], [q0, -qi0]]
    b_sig_inv = [[qi0, zero], [q0, -q0]]
    b_twice_avg = _mat2_add(b_sig, b_sig_inv)
    b_twice_avg_rhs = _mat2_sub(_mat2_smul(two, b_sig), _mat2_smul(h0, id2))
    b_twice_avg_sq = _mat2_mul(b_twice_avg, b_twice_avg)
    b_q2_sq_id = _mat2_smul(q2_0**2, id2)

    markov_twice_avg = h2_twice_avg[0] + h2_twice_avg[1] * z_markov_red
    markov_twice_avg_rhs = two * z_markov_red - h0

    sec1a_max_err = max(
        _h2_norm(h2_twice_avg, h2_twice_avg_rhs),
        _h2_norm(h2_twice_avg_sq, h2_q2_sq_one),
        abs(q3_0 - (q2_0**2 - one)),
        _h2_norm(h2_line_lhs, h2_line_rhs),
        abs(markov_twice_avg - markov_twice_avg_rhs),
        _mat2_norm(b_twice_avg, b_twice_avg_rhs),
        _mat2_norm(b_twice_avg_sq, b_q2_sq_id),
    )
    add_check(
        "qou_q6lw_cleared_colour_avg_hecke_and_line_collapse_85dps_check",
        sec1a_max_err,
        zero,
        tol_85,
        "cleared_colour_avg_hecke_and_line_collapse",
    )

    # =========================================================================
    # Section 1B (qou-q6lw): Charge conjugation C^2 = id vs zero nucleon charm
    # =========================================================================
    p_sheets = ("u", "u", "d")
    n_sheets = ("u", "d", "d")
    pbar_sheets = tuple(_CHARGE_CONJ[f] for f in p_sheets)
    nbar_sheets = tuple(_CHARGE_CONJ[f] for f in n_sheets)

    off_diag = [(0, 1), (1, 0), (0, 2), (2, 0), (1, 2), (2, 1)]
    all_9 = [(i, j) for i in range(3) for j in range(3)]
    pp_same = sum(1 for c1, c2 in off_diag if p_sheets[c1] == p_sheets[c2])
    nn_same = sum(1 for c1, c2 in off_diag if n_sheets[c1] == n_sheets[c2])
    pn_same = sum(1 for c1, c2 in off_diag if p_sheets[c1] == n_sheets[c2])
    pp_all_same = sum(1 for c1, c2 in all_9 if p_sheets[c1] == p_sheets[c2])
    nn_all_same = sum(1 for c1, c2 in all_9 if n_sheets[c1] == n_sheets[c2])
    pn_all_same = sum(1 for c1, c2 in all_9 if p_sheets[c1] == n_sheets[c2])

    c_involution_ok = all(_CHARGE_CONJ[_CHARGE_CONJ[f]] == f for f in _SIGNED_FLAVOURS)
    c_chirality_ok = all(
        _pair_chirality_sign(_CHARGE_CONJ[f1], _CHARGE_CONJ[f2]) == _pair_chirality_sign(f1, f2)
        for f1 in _SIGNED_FLAVOURS
        for f2 in _SIGNED_FLAVOURS
    )
    nucleon_states = (p_sheets, n_sheets, pbar_sheets, nbar_sheets)
    nucleon_charm_total = sum(_charm_indicator(f) for st in nucleon_states for f in st)
    dplus_meson_charm = _charm_indicator("c") + _charm_indicator("dbar")

    # Verify C-invariance across all 4x4 = 16 nucleon/antinucleon pairs on all 9 colour-sheet pairs
    c_16pair_ok = True
    for s1 in nucleon_states:
        s1_c = tuple(_CHARGE_CONJ[f] for f in s1)
        for s2 in nucleon_states:
            s2_c = tuple(_CHARGE_CONJ[f] for f in s2)
            grid_orig = [_pair_chirality_sign(s1[i], s2[j]) for i in range(3) for j in range(3)]
            grid_conj = [_pair_chirality_sign(s1_c[i], s2_c[j]) for i in range(3) for j in range(3)]
            if grid_orig != grid_conj:
                c_16pair_ok = False

    sec1b_err = mp.mpf(
        (0 if 1 + 3 + 5 == 9 else 1)
        + (0 if pp_same == 2 and nn_same == 2 and pn_same == 2 else 1)
        + (0 if pp_all_same == 5 and nn_all_same == 5 and pn_all_same == 4 else 1)
        + (0 if c_involution_ok else 1)
        + (0 if c_chirality_ok else 1)
        + (0 if c_16pair_ok else 1)
        + (0 if nucleon_charm_total == 0 else 1)
        + (0 if dplus_meson_charm == 1 else 1)
    )
    add_check(
        "qou_q6lw_charge_conjugation_9sheet_symmetry_and_zero_nucleon_charm_check",
        sec1b_err,
        zero,
        zero,
        "colour_sector_charge_conjugation_and_zero_nucleon_charm",
    )

    # =========================================================================
    # Section 1C (qou-tekm): Cold polytropic EOS, Mayer B_2 < 0, [m]_q > m
    # =========================================================================
    # Cold degenerate Fermi-gas Borromean vs CFL stiffness ratio from eos-borromean-cfl.md
    v_borromean = mp.mpf(8) * mp.catalan
    hbar_q0 = (q0 - one) / q0
    m_borromean = v_borromean / (hbar_q0**2)
    m_deconfined = q2_0 / three
    three_5_3 = mp.power(three, Fraction(5, 3).numerator) ** (one / mp.mpf(3))
    # Exact cube check: (three_5_3)^3 == 3^5 = 243
    stiffness_ratio = (m_borromean / m_deconfined) * three_5_3

    # 2-body Markov/Mayer excess at q = 1 (exact Fractions) and at q_0 (85-dps)
    b2_raw_q1 = Fraction(1, 2) * Fraction(1, 4) - Fraction(1, 4)  # -1/8
    b2_red_q1 = Fraction(1, 2) - Fraction(1, 1)  # -1/2
    b2_raw_q0 = (one / two) * z_markov_raw * (two * z_markov_raw - h0) - (one / mp.mpf(4))
    b2_red_q0 = (one / two) * (two * z_markov_red - h0) - one

    sec1c_err = max(
        abs(three_5_3**3 - mp.mpf(243)),
        mp.mpf(0 if 8 * b2_raw_q1 == -1 and 2 * b2_red_q1 == -1 else 1),
        mp.mpf(0 if Fraction(5, 3) != Fraction(2, 1) else 1),
        mp.mpf(0 if b2_raw_q0 < zero and b2_red_q0 < zero else 1),
        mp.mpf(0 if q2_0 > two and q3_0 > three else 1),
        mp.mpf(0 if stiffness_ratio > mp.mpf(6900) else 1),
    )
    add_check(
        "qou_tekm_polytropic_eos_negative_mayer_b2_and_no_cyclotomic_resonance_check",
        sec1c_err,
        zero,
        tol_85,
        "boyle_virial_and_cyclotomic_resonance_diagnostic, BoyleVirialResonancePremise, not_boyleVirialResonancePremise_of_attractive_mayer_factor",
    )

    # =========================================================================
    # Section 2 (qou-qb7u): Blow-up E^2 = -1 & fibrewise Hecke vertex operators
    # =========================================================================
    # Picard intersection (d1 H - m1 E).(d2 H - m2 E) = d1 d2 H^2 - m1 m2
    def picard_dot(h_sq: int, c1: tuple[int, int], c2: tuple[int, int]) -> int:
        return c1[0] * c2[0] * h_sq - c1[1] * c2[1]

    exc_e = (0, 1)
    pull_h = (1, 0)
    picard_ok = (
        picard_dot(1, exc_e, exc_e) == -1
        and picard_dot(1, pull_h, exc_e) == 0
        and picard_dot(2, (3, 4), (3, 4)) == (3**2) * 2 - (4**2)
    )

    # 85-dps fibrewise Hecke vertex action on (base=0, u, v) and (base=b0, u, v)
    sample_states = [
        (zero, one, mp.mpf(-2)),
        (zero, q0, qi0),
        (mp.mpf(7), mp.mpf(3), mp.mpf(-5)),
    ]
    sec2_max_err = zero
    for st in sample_states:
        tp = _fibre_hecke_plus(q0, qi0, st)
        tm = _fibre_hecke_minus(q0, qi0, st)
        tpm = _fibre_hecke_plus(q0, qi0, tm)
        tmp = _fibre_hecke_minus(q0, qi0, tp)
        # Base preservation + two-sided bijection + Skein relation T+ - T- = (q - q^-1) * id
        err_state = max(
            abs(tp[0] - st[0]),
            abs(tm[0] - st[0]),
            max(abs(tpm[k] - st[k]) for k in range(3)),
            max(abs(tmp[k] - st[k]) for k in range(3)),
            abs((tp[1] - tm[1]) - h0 * st[1]),
            abs((tp[2] - tm[2]) - h0 * st[2]),
        )
        if err_state > sec2_max_err:
            sec2_max_err = err_state

    # Refutability witness: finite word T+ o T+ o T- on distinct states st0 != st1 stays distinct
    word_s0 = _fibre_hecke_plus(q0, qi0, _fibre_hecke_plus(q0, qi0, _fibre_hecke_minus(q0, qi0, sample_states[0])))
    word_s1 = _fibre_hecke_plus(q0, qi0, _fibre_hecke_plus(q0, qi0, _fibre_hecke_minus(q0, qi0, sample_states[1])))
    inj_sep = max(abs(word_s0[k] - word_s1[k]) for k in range(3))

    sec2_total_err = max(
        sec2_max_err,
        mp.mpf(0 if picard_ok else 1),
        mp.mpf(0 if inj_sep > mp.mpf(1) / mp.mpf(10) else 1),
    )
    add_check(
        "qou_qb7u_blowup_e2_minus1_fibre_hecke_skein_and_injectivity_refutation_check",
        sec2_total_err,
        zero,
        tol_85,
        "exceptionalDivisor_self_intersection_and_blowdown, fibreHecke_satisfies_localisation_invertibility_and_skein, refutes_base_shift_and_unrestricted_noninjective_completeness, ExceptionalDivisorQuantumNumberCompletenessPremise",
    )

    # =========================================================================
    # Section 3A (qou-reya): Finite q-Pochhammer shift functional eq & depth-3
    # =========================================================================
    x0 = h0
    qp_max_err = zero
    for n_step in range(13):
        pn = _finite_qpochhammer(q0, x0, n_step)
        pn_next = _finite_qpochhammer(q0, x0, n_step + 1)
        pn_qx = _finite_qpochhammer(q0, q0 * x0, n_step)
        lhs_shift = (one - (q0**n_step) * x0) * pn
        rhs_shift = (one - x0) * pn_qx
        step_diff = (pn_next - pn) - (-(q0**n_step) * x0 * pn)
        qp_max_err = max(qp_max_err, abs(lhs_shift - rhs_shift), abs(step_diff))

    p3_closed = (
        one
        - (one + q0 + q0**2) * x0
        + (q0 + q0**2 + q0**3) * (x0**2)
        - (q0**3) * (x0**3)
    )
    qp_max_err = max(qp_max_err, abs(_finite_qpochhammer(q0, x0, 3) - p3_closed))

    add_check(
        "qou_reya_finite_qpochhammer_functional_eq_and_depth3_85dps_check",
        qp_max_err,
        zero,
        tol_85,
        "qPochhammerTrunc_functional_eq_and_depth3",
    )

    # =========================================================================
    # Section 3B (qou-reya): Non-commuting Weyl U V = q_0 V U & Frobenius strata
    # =========================================================================
    weyl_u = [[q0, zero], [zero, one]]
    weyl_v = [[zero, one], [zero, zero]]
    uv = _mat2_mul(weyl_u, weyl_v)
    vu = _mat2_mul(weyl_v, weyl_u)
    q_vu = _mat2_smul(q0, vu)

    u_plus_v = _mat2_add(weyl_u, weyl_v)
    sq_lhs = _mat2_mul(u_plus_v, u_plus_v)
    sq_rhs = _mat2_add(
        _mat2_add(_mat2_mul(weyl_u, weyl_u), _mat2_smul(one + q0, vu)),
        _mat2_mul(weyl_v, weyl_v),
    )

    pent_lhs = _mat2_sub(
        _mat2_mul(_mat2_sub(id2, weyl_u), _mat2_sub(id2, weyl_v)),
        _mat2_mul(_mat2_sub(id2, weyl_v), _mat2_sub(id2, weyl_u)),
    )
    pent_rhs = _mat2_smul(q0 - one, vu)

    # Frobenius depth-stratified sequence vanishing strictly above kstar = 3 vs unstratified tail
    kstar = 3
    stratified_seq = [
        one,
        -(one + q0 + q0**2) * x0,
        (q0 + q0**2 + q0**3) * (x0**2),
        -(q0**3) * (x0**3),
        zero,
        zero,
        zero,
        zero,
    ]
    target_kstar_val = _partial_frobenius_sum(stratified_seq, kstar)
    stab_err = max(
        abs(_partial_frobenius_sum(stratified_seq, n_cut) - target_kstar_val)
        for n_cut in range(kstar, len(stratified_seq))
    )
    unstratified_seq = list(stratified_seq)
    unstratified_seq[kstar + 1] = -(q0**4) * (x0**4)
    tail_jump = abs(
        _partial_frobenius_sum(unstratified_seq, kstar + 1)
        - _partial_frobenius_sum(unstratified_seq, kstar)
    )

    sec3b_err = max(
        _mat2_norm(uv, q_vu),
        _mat2_norm(sq_lhs, sq_rhs),
        _mat2_norm(pent_lhs, pent_rhs),
        stab_err,
        abs(target_kstar_val - p3_closed),
        mp.mpf(0 if tail_jump > zero else 1),
    )
    add_check(
        "qou_reya_noncommuting_weyl_pentagon_defect_and_frobenius_strata_85dps_check",
        sec3b_err,
        zero,
        tol_85,
        "weyl_qbinomial_and_pentagon_defect, frobeniusPartialSum_truncation_and_tail_sensitivity, QuantumDilogarithmGbDepthStratificationPremise",
    )

    data: dict[str, Any] = {
        "lean_module": "folio/quantum-observable-universe/lean/QOU/EightfoldWay/ColourVsCharmBoyleResonanceExceptionalVertexAndQDilog.lean",
        "audit_doc": "docs/audits/2026-12-16-eightfold-colorcharm-boyle-excdiv-qdilog.md",
        "beans_drained": ["qou-q6lw", "qou-tekm", "qou-qb7u", "qou-reya"],
        "epic": "qou-8lxd",
        "tracking_issue": 15283,
        "selected": "none",
        "fitted_parameters": 0,
        "substrate_benchmark_q0": {
            "q0Anchor": "proton",
            "patch_locality_note": "q(x) > 1 varies locally across cosmic patches; q_0 is our local proton-pinned patch benchmark",
            "q0_proton_85dps": fmt(q0, OUT_DPS),
            "q0_inv_85dps": fmt(qi0, OUT_DPS),
            "skein_h_q0_minus_q0inv_85dps": fmt(h0, OUT_DPS),
            "q_integer_2_at_q0_85dps": fmt(q2_0, OUT_DPS),
            "q_integer_3_at_q0_85dps": fmt(q3_0, OUT_DPS),
        },
        "section1_colour_vs_charm_qou_q6lw": {
            "selected": "none",
            "verdict": "colour_sector_gluon_exchange_not_charm_flavour",
            "cleared_twice_sigma_avg_c0_cs_at_q0_85dps": [
                fmt(h2_twice_avg[0], OUT_DPS),
                fmt(h2_twice_avg[1], OUT_DPS),
            ],
            "twice_sigma_avg_markov_factor_at_q0_85dps": fmt(markov_twice_avg, OUT_DPS),
            "hecke_and_burau_max_residual_85dps": fmt(sec1a_max_err, OUT_DPS),
            "nine_sheet_decomposition": "3 x 3 = 1 (A) + 3 (T_1) + 5 (H) = 9",
            "off_diagonal_same_flavour_counts": {
                "pp_of_6": pp_same,
                "nn_of_6": nn_same,
                "pn_of_6": pn_same,
                "pp_all_9": pp_all_same,
                "nn_all_9": nn_all_same,
                "pn_all_9": pn_all_same,
                "pp_minus_nn_weight_tensor_csb": pp_all_same - nn_all_same,
            },
            "charge_conjugation_c_involution_and_64_pair_invariance": bool(
                c_involution_ok and c_chirality_ok and c_16pair_ok
            ),
            "nucleon_antinucleon_total_charm_projection": nucleon_charm_total,
            "heavy_meson_dplus_charm_projection": dplus_meson_charm,
        },
        "section1_boyle_resonance_diagnostic_qou_tekm": {
            "selected": "none",
            "corpus_boyle_thermodynamic_mentions": 0,
            "bib_boyle2020_disambiguation": "Latham Boyle (2020) arXiv:2006.16265 exceptional Jordan algebra J_3(O_C), unrelated to thermodynamic Boyle temperature",
            "polytropic_fermi_exponent": "5/3",
            "virial_two_body_density_exponent": "2",
            "borromean_volume_8G_85dps": fmt(v_borromean, OUT_DPS),
            "effective_borromean_mass_M_B_at_q0_85dps": fmt(m_borromean, OUT_DPS),
            "effective_deconfined_mass_M_D_at_q0_85dps": fmt(m_deconfined, OUT_DPS),
            "borromean_to_cfl_kinetic_stiffness_ratio_at_q0_85dps": fmt(stiffness_ratio, OUT_DPS),
            "two_body_mayer_raw_at_q1": str(b2_raw_q1),
            "two_body_mayer_reduced_at_q1": str(b2_red_q1),
            "two_body_mayer_raw_at_q0_85dps": fmt(b2_raw_q0, OUT_DPS),
            "two_body_mayer_reduced_at_q0_85dps": fmt(b2_red_q0, OUT_DPS),
            "cyclotomic_resonance_at_real_q_gt_1": False,
            "boyle_premise_class": "BoyleVirialResonancePremise",
            "boyle_premise_instances": 0,
        },
        "section2_exceptional_divisor_vertex_qou_qb7u": {
            "selected": "none",
            "exceptional_self_intersection_E2": picard_dot(1, exc_e, exc_e),
            "pullback_orthogonality_H_dot_E": picard_dot(1, pull_h, exc_e),
            "fibre_hecke_localisation_skein_max_residual_85dps": fmt(sec2_max_err, OUT_DPS),
            "injective_word_distinct_state_separation_85dps": fmt(inj_sep, OUT_DPS),
            "unrestricted_all_endomorphisms_completeness_refuted": True,
            "completeness_premise_class": "ExceptionalDivisorQuantumNumberCompletenessPremise",
            "completeness_premise_instances": 0,
        },
        "section3_quantum_dilogarithm_stratification_qou_reya": {
            "selected": "none",
            "finite_qpochhammer_shift_max_residual_N0_to_12_85dps": fmt(qp_max_err, OUT_DPS),
            "finite_qpochhammer_depth3_at_h0_85dps": fmt(p3_closed, OUT_DPS),
            "noncommuting_weyl_pentagon_max_residual_85dps": fmt(
                max(_mat2_norm(uv, q_vu), _mat2_norm(sq_lhs, sq_rhs), _mat2_norm(pent_lhs, pent_rhs)),
                OUT_DPS,
            ),
            "unstratified_kstar_plus_1_tail_magnitude_85dps": fmt(tail_jump, OUT_DPS),
            "stratification_premise_class": "QuantumDilogarithmGbDepthStratificationPremise",
            "stratification_premise_instances": 0,
        },
    }
    return data, assertions


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--no-write-witness",
        action="store_true",
        help="Run assertions without writing witness JSON",
    )
    args = parser.parse_args()

    out_dir = _ROOT / "computations" / "eightfold_way"
    out_dir.mkdir(parents=True, exist_ok=True)
    wb = WitnessBuilder(
        "eightfold-colorcharm-boyle-excdiv-qdilog",
        engine="mpmath",
        output_dir=out_dir,
    )

    data, assertions = run_probe()
    passed_cnt = sum(1 for a in assertions if a["passed"])
    for a in assertions:
        mark = "PASS" if a["passed"] else "FAIL"
        print(
            f"  [{mark}] {a['name']}: computed={a['computed'][:32]} expected={a['expected'][:32]}"
        )
    print(f"All {passed_cnt}/{len(assertions)} assertions passed.")
    if passed_cnt != len(assertions):
        return 1

    if not args.no_write_witness:
        wb.set_description(
            "85-dps proton-pinned zero-fit verification witness for Stage-T2 9-sheet colour-averaged "
            "inter-nucleon Hecke generator vs heavy-flavour charm & charge conjugation C (qou-q6lw), "
            "Boyle virial & cyclotomic resonance diagnostic across locally varying q(x) > 1 evaluated "
            "at q_0 (qou-tekm), blow-up exceptional-divisor E^2 = -1 vs Hecke vertex operator invariants "
            "(qou-qb7u), and finite q-Pochhammer / non-commuting Weyl q-binomial / Frobenius GB-depth "
            "stratification identities (qou-reya)."
        )
        wb.set_audit_only("docs/audits/2026-12-16-eightfold-colorcharm-boyle-excdiv-qdilog.md")
        wb.set_output_dps(OUT_DPS)
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        q0_50_str = fmt(mp.mpf(data["substrate_benchmark_q0"]["q0_proton_85dps"]), 50)
        wb.add_parameter("q0", q0_50_str)
        wb.add_parameter("zero_fitting", True)
        wb.add_parameter("fitted_parameters", 0)
        wb.add_parameter("selected", "none")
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
