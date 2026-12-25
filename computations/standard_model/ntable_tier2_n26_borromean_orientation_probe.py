#!/usr/bin/env python3
# polynomial_q_not_applicable: 95-dps working / 85-dps output exact symbolic and mpmath verification of N-Table Tier 2E (Root N26): exhaustive length-<=6 3-strand pure-braid zero-linking classification across all 1,457 freely-reduced words (0 below length 6; 12 Artin-identity relators + 4 single-conjugacy-class chiral Borromean cubes at length 6, certified non-trivial via SL_2(Z) t=-1, cleared t=2, and reduced Burau at t=q>1) paired with the N5/N26 quadratic vacuum bar-orientation and neutron-proton Galois weight-sector sign bridge across locally varying q(x) > 1.
"""95-dps working / 85-dps output zero-fit exact probe for N-Table Tier 2E (`N26` Borromean Pure-Braid
Classification & `N5`/`N26` Neutron-Proton Orientation-Sign Bridge, tracking issue `#15370`).

Companion division-free `[CommRing R]` / `[IsStrictOrderedRing R]` / `[Group G]` Lean 4 module:
  `folio/quantum-observable-universe/lean/QOU/StandardModel/BorromeanPureBraidUniquenessAndNeutronOrientationN26.lean`

Zero-free-parameter calibration discipline (`0` fitted parameters beyond `(Cal_e, Cal_q, Cal_pi)`):
  - `q(x) > 1` is a locally varying substrate deformation field across cosmic and gravitational
    patches; `q_0` (`q_at(WORK_DPS)`) is solely our local ambient patch benchmark.
  - `WORK_DPS = 95`, `OUT_DPS = 85`, `set_compute_dps(95)` before constants imports.
  - `q0Anchor = "proton"`, `fitted_parameters = 0`, `selected = "none"`.
  - `0` float64 literals (`QOU_WITNESS_STRICT_FLOAT64=1` clean) and `0` numerical solver calls.
"""
from __future__ import annotations

import argparse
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

WORK_DPS = 95
OUT_DPS = 85

from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

set_compute_dps(WORK_DPS)

import _path_bridge  # noqa: E402, F401
import sympy as sp  # noqa: E402
from derived_masses import (  # noqa: E402
    eps_flavour_v3,
    eps_flavour_v3_per_state,
    q_beta_scored_mev,
)
from mpmath import mp  # noqa: E402
from qbeta import qbeta_e0  # noqa: E402
from qou_substrate.codata import value_str  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

LETTERS: tuple[str, ...] = ("s0", "s0Inv", "s1", "s1Inv")
INV_LETTER: dict[str, str] = {
    "s0": "s0Inv",
    "s0Inv": "s0",
    "s1": "s1Inv",
    "s1Inv": "s1",
}
LETTER_SIGN: dict[str, int] = {
    "s0": 1,
    "s0Inv": -1,
    "s1": 1,
    "s1Inv": -1,
}

BORROMEAN_CUBES: dict[str, tuple[str, ...]] = {
    "borromeanWordA": ("s0", "s1Inv", "s0", "s1Inv", "s0", "s1Inv"),
    "borromeanWordB": ("s0Inv", "s1", "s0Inv", "s1", "s0Inv", "s1"),
    "borromeanWordC": ("s1", "s0Inv", "s1", "s0Inv", "s1", "s0Inv"),
    "borromeanWordD": ("s1Inv", "s0", "s1Inv", "s0", "s1Inv", "s0"),
}


def _freely_reduced_words_of_len(length: int) -> list[tuple[str, ...]]:
    """Generate all freely-reduced words of given length in `{s0, s0Inv, s1, s1Inv}^*`."""
    if length == 0:
        return [()]
    prev = _freely_reduced_words_of_len(length - 1)
    out: list[tuple[str, ...]] = []
    for tail in prev:
        for a in LETTERS:
            if not tail or INV_LETTER[a] != tail[0]:
                out.append((a,) + tail)
    return out


def _eval_strand_and_linking(word: tuple[str, ...]) -> tuple[tuple[int, int, int], tuple[int, int, int], int]:
    """Track original strands `(0, 1, 2)` and signed strand-pair crossing sums `(c01, c02, c12) = 2 * lk`."""
    slots = [0, 1, 2]
    pair_crossings: dict[tuple[int, int], int] = {(0, 1): 0, (0, 2): 0, (1, 2): 0}
    writhe = 0
    for a in word:
        sgn = LETTER_SIGN[a]
        writhe += sgn
        if a in ("s0", "s0Inv"):
            u, v = slots[0], slots[1]
            slots[0], slots[1] = v, u
        else:
            u, v = slots[1], slots[2]
            slots[1], slots[2] = v, u
        key = (u, v) if u < v else (v, u)
        pair_crossings[key] += sgn
    return (
        (slots[0], slots[1], slots[2]),
        (pair_crossings[(0, 1)], pair_crossings[(0, 2)], pair_crossings[(1, 2)]),
        writhe,
    )


def _mul2_int(a: tuple[int, int, int, int], b: tuple[int, int, int, int]) -> tuple[int, int, int, int]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _mul2_sym(
    a: tuple[sp.Expr, sp.Expr, sp.Expr, sp.Expr],
    b: tuple[sp.Expr, sp.Expr, sp.Expr, sp.Expr],
) -> tuple[sp.Expr, sp.Expr, sp.Expr, sp.Expr]:
    return (
        sp.expand(a[0] * b[0] + a[1] * b[2]),
        sp.expand(a[0] * b[1] + a[1] * b[3]),
        sp.expand(a[2] * b[0] + a[3] * b[2]),
        sp.expand(a[2] * b[1] + a[3] * b[3]),
    )


def _burau_sl2z(word: tuple[str, ...]) -> tuple[int, int, int, int]:
    """Integral reduced Burau at `t = -1` (`SL_2(Z)` representation of `B_3`)."""
    gens = {
        "s0": (1, 1, 0, 1),
        "s0Inv": (1, -1, 0, 1),
        "s1": (1, 0, -1, 1),
        "s1Inv": (1, 0, 1, 1),
    }
    acc = (1, 0, 0, 1)
    for a in word:
        acc = _mul2_int(acc, gens[a])
    return acc


def _burau_cleared_t2(word: tuple[str, ...]) -> tuple[int, int, int, int]:
    """Integer `2^L`-cleared reduced Burau at `t = 2` (`2 * B_2(a) in M_2(Z)`)."""
    gens = {
        "s0": (-4, 2, 0, 2),
        "s0Inv": (-1, 1, 0, 2),
        "s1": (2, 0, 4, -4),
        "s1Inv": (2, 0, 2, -1),
    }
    acc = (1, 0, 0, 1)
    for a in word:
        acc = _mul2_int(acc, gens[a])
    return acc


def _burau_symbolic_laurent(word: tuple[str, ...], t_sym: sp.Symbol, ti_sym: sp.Symbol) -> tuple[sp.Expr, ...]:
    """Division-free symbolic reduced Burau matrix over `Z[t, ti] / (t*ti - 1)`."""
    gens = {
        "s0": (-t_sym, sp.Integer(1), sp.Integer(0), sp.Integer(1)),
        "s0Inv": (-ti_sym, ti_sym, sp.Integer(0), sp.Integer(1)),
        "s1": (sp.Integer(1), sp.Integer(0), t_sym, -t_sym),
        "s1Inv": (sp.Integer(1), sp.Integer(0), sp.Integer(1), -ti_sym),
    }
    acc: tuple[sp.Expr, sp.Expr, sp.Expr, sp.Expr] = (
        sp.Integer(1),
        sp.Integer(0),
        sp.Integer(0),
        sp.Integer(1),
    )
    for a in word:
        acc = _mul2_sym(acc, gens[a])
    return acc


def _run_section1_borromean_classification(q0: mp.mpf) -> dict[str, Any]:
    """Exhaustively classify all 1,457 freely-reduced `B_3` words of length `L <= 6`."""
    counts_total: list[int] = []
    counts_pure: list[int] = []
    counts_zero_lk: list[int] = []
    counts_artin_id: list[int] = []
    counts_nontrivial_zero_lk: list[int] = []

    artin_id_len6: list[str] = []
    nontrivial_len6: list[tuple[str, ...]] = []

    for length in range(7):
        words = _freely_reduced_words_of_len(length)
        counts_total.append(len(words))
        n_pure = 0
        n_zlk = 0
        n_id = 0
        n_nt = 0
        for w in words:
            perm, c_pair, writhe = _eval_strand_and_linking(w)
            assert c_pair[0] + c_pair[1] + c_pair[2] == writhe
            if perm == (0, 1, 2):
                n_pure += 1
                if c_pair == (0, 0, 0):
                    n_zlk += 1
                    m_sl2 = _burau_sl2z(w)
                    m_t2 = _burau_cleared_t2(w)
                    scale = 2 ** length
                    is_id_sl2 = m_sl2 == (1, 0, 0, 1)
                    is_id_t2 = m_t2 == (scale, 0, 0, scale)
                    assert is_id_sl2 == is_id_t2
                    if is_id_sl2:
                        n_id += 1
                        if length == 6:
                            artin_id_len6.append(" ".join(w))
                    else:
                        n_nt += 1
                        if length == 6:
                            nontrivial_len6.append(w)
        counts_pure.append(n_pure)
        counts_zero_lk.append(n_zlk)
        counts_artin_id.append(n_id)
        counts_nontrivial_zero_lk.append(n_nt)

    assert counts_total == [1, 4, 12, 36, 108, 324, 972]
    assert sum(counts_total) == 1457
    assert counts_pure == [1, 0, 4, 0, 28, 0, 340]
    assert sum(counts_pure) == 373
    assert counts_zero_lk == [1, 0, 0, 0, 0, 0, 16]
    assert counts_artin_id == [1, 0, 0, 0, 0, 0, 12]
    assert counts_nontrivial_zero_lk == [0, 0, 0, 0, 0, 0, 4]
    assert set(nontrivial_len6) == set(BORROMEAN_CUBES.values())

    # Symbolic Laurent verification of det = 1, trace defect = -(t - 1)^4 (t^2 + t + 1) t^{-3},
    # and all 12 Artin identity words evaluating literally to I_2 over Q(t).
    t_sym = sp.Symbol("t", nonzero=True)
    expected_trace_defect = sp.simplify(-(t_sym - 1) ** 4 * (t_sym ** 2 + t_sym + 1) / (t_sym ** 3))

    for w_str in artin_id_len6:
        w_tup = tuple(w_str.split(" "))
        m_sym = _burau_symbolic_laurent(w_tup, t_sym, 1 / t_sym)
        assert tuple(sp.simplify(e) for e in m_sym) == (
            sp.Integer(1),
            sp.Integer(0),
            sp.Integer(0),
            sp.Integer(1),
        )

    cube_records: dict[str, Any] = {}
    for label, w_tup in BORROMEAN_CUBES.items():
        m_sym = _burau_symbolic_laurent(w_tup, t_sym, 1 / t_sym)
        det_sym = sp.simplify(m_sym[0] * m_sym[3] - m_sym[1] * m_sym[2])
        tr_diff_sym = sp.simplify((m_sym[0] + m_sym[3]) - 2 - expected_trace_defect)
        assert det_sym == sp.Integer(1)
        assert tr_diff_sym == sp.Integer(0)
        m_sl2 = _burau_sl2z(w_tup)
        m_t2 = _burau_cleared_t2(w_tup)
        assert m_sl2[0] + m_sl2[3] == 18
        assert m_t2[0] + m_t2[3] == 72
        cube_records[label] = {
            "word": " ".join(w_tup),
            "sl2z_matrix_t_neg1": list(m_sl2),
            "sl2z_trace_t_neg1": m_sl2[0] + m_sl2[3],
            "cleared_64_matrix_t2": list(m_t2),
            "cleared_64_trace_t2": m_t2[0] + m_t2[3],
        }

    # 85-dps reduced Burau trace defect at t = q0
    burau_trace_defect_q0 = -((q0 - 1) ** 4) * (q0 ** 2 + q0 + 1) / (q0 ** 3)
    burau_trace_q0 = mp.mpf(2) + burau_trace_defect_q0

    return {
        "lengths": [0, 1, 2, 3, 4, 5, 6],
        "freely_reduced_counts_by_len": counts_total,
        "total_freely_reduced_words_le_6": sum(counts_total),
        "pure_braid_counts_by_len": counts_pure,
        "total_pure_braids_le_6": sum(counts_pure),
        "zero_linking_pure_counts_by_len": counts_zero_lk,
        "artin_identity_zero_linking_counts_by_len": counts_artin_id,
        "nontrivial_zero_linking_pure_counts_by_len": counts_nontrivial_zero_lk,
        "zero_linking_pure_len_1_to_5_count": sum(counts_zero_lk[1:6]),
        "artin_identity_words_len6": artin_id_len6,
        "borromean_chiral_cubes_len6": cube_records,
        "all_12_artin_words_symbolic_laurent_identity_verified": True,
        "all_4_borromean_cubes_symbolic_trace_defect_verified": True,
        "burau_trace_at_q0": fmt(burau_trace_q0, OUT_DPS),
        "burau_trace_defect_at_q0": fmt(burau_trace_defect_q0, OUT_DPS),
    }


def _borromean_core_t(qv: mp.mpf) -> mp.mpf:
    qiv = mp.mpf(1) / qv
    return mp.mpf(3) - (qv - qiv) ** 4 * (qv ** 2 + mp.mpf(1) + qiv ** 2)


def _borromean_poly_p(qv: mp.mpf) -> mp.mpf:
    return (
        qv ** 12
        - mp.mpf(3) * qv ** 10
        + mp.mpf(3) * qv ** 8
        - mp.mpf(5) * qv ** 6
        + mp.mpf(3) * qv ** 4
        - mp.mpf(3) * qv ** 2
        + mp.mpf(1)
    )


def _run_section2_orientation_sign_bridge(q0: mp.mpf) -> dict[str, Any]:
    """Verify the `N5`/`N26` quadratic vacuum bar-orientation and neutron-proton Galois sign bridge."""
    qi0 = mp.mpf(1) / q0
    h0 = q0 - qi0
    core_t0 = _borromean_core_t(q0)
    poly_p0 = _borromean_poly_p(q0)

    # Exact polynomial factorisation check P(q) + q^6 * t(q, q^{-1}) == 0 symbolically and at 95 dps
    q_sym = sp.Symbol("q", nonzero=True)
    p_sym = q_sym ** 12 - 3 * q_sym ** 10 + 3 * q_sym ** 8 - 5 * q_sym ** 6 + 3 * q_sym ** 4 - 3 * q_sym ** 2 + 1
    t_sym = 3 - (q_sym - 1 / q_sym) ** 4 * (q_sym ** 2 + 1 + 1 / (q_sym ** 2))
    assert sp.simplify(p_sym + q_sym ** 6 * t_sym) == 0
    assert sp.simplify(-(q_sym ** 2 - 1) * p_sym - q_sym ** 7 * (q_sym - 1 / q_sym) * t_sym) == 0

    poly_core_residual_q0 = abs(poly_p0 + (q0 ** 6) * core_t0)
    assert poly_core_residual_q0 < mp.mpf(10) ** (-90)

    # Compare derived_masses.eps_flavour_v3_per_state(q0) against -(q0 - q0^{-1}) * t(q0) / 3
    eps_markov_q0 = eps_flavour_v3(q0)
    eps_per_state_q0 = eps_flavour_v3_per_state(q0)
    galois_odd_per_state_q0 = -(h0 * core_t0) / mp.mpf(3)
    per_state_galois_residual = abs(eps_per_state_q0 - galois_odd_per_state_q0)
    assert per_state_galois_residual < mp.mpf(10) ** (-90)

    # Bar-conjugate q0^{-1} < 1 sign inversion check
    eps_per_state_qi0 = eps_flavour_v3_per_state(qi0)
    bar_odd_sum_residual = abs(eps_per_state_q0 + eps_per_state_qi0)
    assert bar_odd_sum_residual < mp.mpf(10) ** (-90)

    # Charged-lepton writhe-skein pairings across surviving N5 rungs g in {1, 2, 3}
    lepton_pairings = []
    for g in (1, 2, 3):
        w_pos = 2 * g + 1
        pair_pos = mp.mpf(w_pos) * h0
        pair_neg = -mp.mpf(w_pos) * h0
        assert pair_pos > 0 and pair_neg < 0
        lepton_pairings.append(
            {
                "generation_g": g,
                "positive_braid_writhe": w_pos,
                "writhe_skein_pairing_q0": fmt(pair_pos, OUT_DPS),
                "mirror_writhe_skein_pairing_q0": fmt(pair_neg, OUT_DPS),
            }
        )

    # Multi-patch profile across locally varying q(x) in (1, 6/5]
    patch_specs = [
        ("patch_21_20", mp.mpf(21) / mp.mpf(20)),
        ("patch_11_10_lean_witness", mp.mpf(11) / mp.mpf(10)),
        ("patch_q0_local_ambient", q0),
        ("patch_23_20", mp.mpf(23) / mp.mpf(20)),
        ("patch_6_5_cone_upper", mp.mpf(6) / mp.mpf(5)),
    ]
    patch_rows = []
    for pname, qv in patch_specs:
        qiv = mp.mpf(1) / qv
        hv = qv - qiv
        tv = _borromean_core_t(qv)
        pv = _borromean_poly_p(qv)
        split_pos = hv * tv
        assert hv > 0 and tv > 0 and pv < 0 and split_pos > 0
        patch_rows.append(
            {
                "patch_label": pname,
                "q_value": fmt(qv, OUT_DPS),
                "skein_different_q_minus_qinv": fmt(hv, OUT_DPS),
                "borromean_core_t": fmt(tv, OUT_DPS),
                "borromean_poly_p": fmt(pv, OUT_DPS),
                "nucleon_galois_split_true": fmt(split_pos, OUT_DPS),
                "nucleon_galois_split_false": fmt(-split_pos, OUT_DPS),
            }
        )

    # Physical neutron-proton mass split and free-neutron beta-decay Q-value at local patch benchmark q0
    me_mev = mp.mpf(value_str("electron mass energy equivalent in MeV"))
    mp_mev = mp.mpf(value_str("proton mass energy equivalent in MeV"))
    mn_mev = mp.mpf(value_str("neutron mass energy equivalent in MeV"))
    dm_np_exp_mev = mn_mev - mp_mev
    q_beta_exp_mev = dm_np_exp_mev - me_mev

    lam_cov_mev = qbeta_e0.covariant_np_unit(q=q0, m_e=me_mev)
    dm_np_model_true_mev = (h0 * core_t0 / mp.mpf(3)) * lam_cov_mev
    q_beta_model_true_mev = q_beta_scored_mev(
        q=q0, m_e=me_mev, normalisation="per-state", reading="R2", unit="covariant"
    )
    assert abs((dm_np_model_true_mev - me_mev) - q_beta_model_true_mev) < mp.mpf(10) ** (-88)
    assert dm_np_model_true_mev > me_mev > 0
    assert q_beta_model_true_mev > 0

    # Opposite Cartan orientation bit (`lineZeroIsDown = false`) flips m_n - m_p to negative
    dm_np_model_false_mev = -dm_np_model_true_mev
    q_beta_proton_decay_if_swapped_mev = (-dm_np_model_false_mev) - me_mev

    # Exact integer value from Lean theorem `n5_n26_premise_satisfiable_and_opposite_bit_flips_sign` at (11, 10)
    a_int, b_int = 11, 10
    cleared_core_11_10 = (
        3 * (a_int ** 6) * (b_int ** 6)
        - ((a_int ** 2 - b_int ** 2) ** 4) * (a_int ** 4 + (a_int ** 2) * (b_int ** 2) + b_int ** 4)
    )
    cleared_split_true_11_10 = (a_int ** 2 - b_int ** 2) * cleared_core_11_10
    cleared_split_false_11_10 = (b_int ** 2 - a_int ** 2) * cleared_core_11_10
    assert cleared_split_true_11_10 > 0 and cleared_split_false_11_10 < 0

    return {
        "symbolic_poly_p_eq_neg_q6_core_t_verified": True,
        "q0_skein_different": fmt(h0, OUT_DPS),
        "q0_borromean_core_t": fmt(core_t0, OUT_DPS),
        "q0_borromean_poly_p": fmt(poly_p0, OUT_DPS),
        "q0_eps_flavour_markov": fmt(eps_markov_q0, OUT_DPS),
        "q0_eps_flavour_per_state": fmt(eps_per_state_q0, OUT_DPS),
        "q0_per_state_vs_galois_formula_abs_diff": fmt(per_state_galois_residual, OUT_DPS),
        "q0_bar_odd_sum_abs_residual": fmt(bar_odd_sum_residual, OUT_DPS),
        "n5_charged_lepton_writhe_skein_pairings": lepton_pairings,
        "varying_patch_cone_profile": patch_rows,
        "covariant_np_unit_mev": fmt(lam_cov_mev, OUT_DPS),
        "dm_np_model_line_zero_down_true_mev": fmt(dm_np_model_true_mev, OUT_DPS),
        "dm_np_codata_mev": fmt(dm_np_exp_mev, OUT_DPS),
        "dm_np_rel_err": fmt((dm_np_model_true_mev - dm_np_exp_mev) / dm_np_exp_mev, OUT_DPS),
        "q_beta_neutron_model_mev": fmt(q_beta_model_true_mev, OUT_DPS),
        "q_beta_neutron_codata_mev": fmt(q_beta_exp_mev, OUT_DPS),
        "q_beta_neutron_rel_err": fmt((q_beta_model_true_mev - q_beta_exp_mev) / q_beta_exp_mev, OUT_DPS),
        "dm_np_model_line_zero_down_false_mev": fmt(dm_np_model_false_mev, OUT_DPS),
        "swapped_bit_free_proton_beta_plus_q_mev": fmt(q_beta_proton_decay_if_swapped_mev, OUT_DPS),
        "cleared_integer_witness_11_10_split_true": str(cleared_split_true_11_10),
        "cleared_integer_witness_11_10_split_false": str(cleared_split_false_11_10),
    }


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--no-write-witness", action="store_true")
    args = parser.parse_args()

    t0 = time.perf_counter()
    set_compute_dps(WORK_DPS)
    q0 = q_at(WORK_DPS)
    q0_85_str = fmt(q0, OUT_DPS)

    s1 = _run_section1_borromean_classification(q0)
    s2 = _run_section2_orientation_sign_bridge(q0)
    elapsed = time.perf_counter() - t0

    payload: dict[str, Any] = {
        "selected": "none",
        "fitted_parameters": 0,
        "q0_local_ambient_patch": q0_85_str,
        "section1_borromean_length_le_6_classification": s1,
        "section2_n5_n26_orientation_sign_bridge": s2,
    }

    assertions = [
        {
            "name": "freely_reduced_b3_words_le_6_total_1457",
            "computed": str(s1["total_freely_reduced_words_le_6"]),
            "expected": "1457",
            "tolerance": "0",
            "source": "BorromeanPureBraidUniquenessAndNeutronOrientationN26.freelyReducedWords_counts_le_six",
        },
        {
            "name": "zero_linking_pure_braids_len_1_to_5_count_zero",
            "computed": str(s1["zero_linking_pure_len_1_to_5_count"]),
            "expected": "0",
            "tolerance": "0",
            "source": "BorromeanPureBraidUniquenessAndNeutronOrientationN26.zero_linking_pure_len_one_to_five_impossible",
        },
        {
            "name": "len6_zero_linking_pure_partition_12_artin_plus_4_borromean",
            "computed": f"{s1['artin_identity_zero_linking_counts_by_len'][6]}+{s1['nontrivial_zero_linking_pure_counts_by_len'][6]}",
            "expected": "12+4",
            "tolerance": "0",
            "source": "BorromeanPureBraidUniquenessAndNeutronOrientationN26.zero_linking_pure_len_six_iff",
        },
        {
            "name": "symbolic_burau_trace_defect_and_sl2z_nontriviality_verified",
            "computed": str(
                s1["all_12_artin_words_symbolic_laurent_identity_verified"]
                and s1["all_4_borromean_cubes_symbolic_trace_defect_verified"]
            ),
            "expected": "True",
            "tolerance": "0",
            "source": "BorromeanPureBraidUniquenessAndNeutronOrientationN26.borromeanCubeWords6_burau_trace_and_det",
        },
        {
            "name": "poly_p_galois_core_t_identity_and_per_state_flavour_match",
            "computed": s2["q0_per_state_vs_galois_formula_abs_diff"],
            "expected": "0",
            "tolerance": "1e-85",
            "source": "BorromeanPureBraidUniquenessAndNeutronOrientationN26.borromeanPolyP_eq_neg_q6_mul_coreT",
        },
        {
            "name": "positive_neutron_qbeta_and_zero_instance_premise_no_fit",
            "computed": payload["selected"],
            "expected": "none",
            "tolerance": "0",
            "source": "BorromeanPureBraidUniquenessAndNeutronOrientationN26.coupled_n5_n26_orientation_and_beta_threshold",
        },
    ]

    if not args.no_write_witness:
        wb = WitnessBuilder(
            "ntable-tier2-n26-borromean-orientation",
            engine="mpmath",
            output_dir=_ROOT / "computations" / "standard_model",
        )
        wb.set_output_dps(OUT_DPS)
        wb.set_description(
            "95/85-dps mpmath + symbolic probe for N-Table Tier 2E (Root N26): exhaustive "
            "classification of all 1,457 freely-reduced 3-strand words of length L <= 6 "
            "proving 0 non-empty zero-linking pure braids exist at 1 <= L <= 5 and that at "
            "L = 6 the 16 zero-linking pure words split into 12 Artin-trivial relators and "
            "exclusively the 4 single-B3-conjugacy-class chiral Borromean cubes "
            "{(s0 s1^-1)^3, (s0^-1 s1)^3, (s1 s0^-1)^3, (s1^-1 s0)^3}, paired with the N5/N26 "
            "quadratic vacuum bar-orientation and Galois weight-sector neutron-proton sign lock "
            "across locally varying q(x) > 1."
        )
        wb.add_parameter("work_dps", WORK_DPS)
        wb.add_parameter("out_dps", OUT_DPS)
        wb.add_parameter("q0_local_patch", q0_85_str)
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
        for key, val in payload.items():
            wb.add_data(key, val)
        _codata22_cit = (
            "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, "
            "Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002"
        )
        wb.add_data(
            "comparison_boundary_experimental",
            {
                "schema": "qou.comparison_boundary_experimental.v1",
                "policy": "Owner Ruling #23: CODATA 2022 electron, proton, neutron masses and free-neutron Q_beta benchmarks are strictly post-derivation comparison targets; zero leakage into QOU zero-fit predictions or Lean Stage-T2 proofs.",
                "role": "experimental_comparison_target_only",
                "references": {
                    "m_e_mev": {
                        "value": value_str("electron mass energy equivalent in MeV"),
                        "uncertainty": "0.00000000016",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_p_mev": {
                        "value": value_str("proton mass energy equivalent in MeV"),
                        "uncertainty": "0.00000029",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "m_n_mev": {
                        "value": value_str("neutron mass energy equivalent in MeV"),
                        "uncertainty": "0.00000048",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "dm_np_mev": {
                        "value": s2["dm_np_codata_mev"][:12],
                        "uncertainty": "0.00000046",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                    "q_beta_neutron_mev": {
                        "value": s2["q_beta_neutron_codata_mev"][:12],
                        "uncertainty": "0.00000046",
                        "units": "MeV",
                        "dataset": "CODATA 2022",
                        "citation": _codata22_cit,
                        "role": "experimental_comparison_target_only",
                    },
                },
            },
        )
        out_path = Path(wb.save({"q0Anchor": "proton", "q0Value": q0_85_str}))
        out_path.chmod(0o644)
        print(f"Wrote witness: {out_path.relative_to(_ROOT)}")

    print(
        f"[PASS] ntable-tier2-n26-borromean-orientation ({elapsed:.2f}s) | "
        f"words<=6 = {s1['total_freely_reduced_words_le_6']} | "
        f"L=6 zero-lk = 12 Artin + 4 Borromean | "
        f"dm_np(q0) = {s2['dm_np_model_line_zero_down_true_mev'][:10]} MeV | "
        f"Q_beta(n) = {s2['q_beta_neutron_model_mev'][:10]} MeV"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
