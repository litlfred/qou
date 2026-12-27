#!/usr/bin/env python3
"""85-dps proton-pinned zero-fit probe: Named-Choices Wave-4 root reductions for
N26 pure-braid constituent strand rule, chiral photon connector L = sigma_0 sigma_1^{-1},
zero-Matrix SL(2, Z) cat-map traces, and exhaustive minimal length-6 Borromean pure
zero-linking uniqueness (qou-nr26); N46 Bichon fibre polynomial growth, one-level
rank tau(V_k) < 2^k equivalence, and Kesten co-amenability Catalan sandwich (qou-nr46);
and N67 uniform Kuhn simplex Cheeger-Mueller-Schrader fatness under homothetic refinement
contrasted with division-free geometric-product q^Z x q^Z fatness collapse (qou-nr67,
Milestone qou-nt00, Epic qou-4iop).

Companion Lean 4 module (Stage T2 over [CommRing R] / [IsStrictOrderedRing R], 0 sorry,
0 custom axioms, 0 Matrix, 0 ModuleCat, 0 [Field], 0 field_simp, 0 classical, 0 R/C):
  - folio/quantum-observable-universe/lean/QOU/StandardModel/ConstituentStrandFibreGrowthAndFatComplex.lean

Strict precision and anti-fit invariants (NO FITTING, EXCEPT CAL-1/2/3):
  - Working precision: WORK_DPS = 95 (>= 85 dps) via set_compute_dps(WORK_DPS), serialized at OUT_DPS = 85.
  - Local ambient patch benchmark: proton pin q_0 = q_at(95) (q0Anchor = "proton"), while q(x) > 1
    varies locally across spacetime patches.
  - Zero float64 entry points (QOU_WITNESS_STRICT_FLOAT64=1 clean).
  - Zero numeric root finders, quadratures, grid scans, fits, or inline float literals
    (nonexact-compute-audit.py clean); multi-arm comparisons record selected = "none".
"""

from __future__ import annotations

import sys
from pathlib import Path
from typing import Any

_HERE = Path(__file__).resolve()
_ROOT = _HERE.parents[2]
for _p in (
    _ROOT / "tools" / "qou-substrate" / "python",
    _ROOT / "schemas" / "witness-schema" / "python",
    _ROOT / "computations",
):
    if str(_p) not in sys.path:
        sys.path.insert(0, str(_p))

from mpmath import mp  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

WORK_DPS = 95
OUT_DPS = 85

GENS_3: tuple[str, ...] = ("s0+", "s0-", "s1+", "s1-")
INV_GEN_3: dict[str, str] = {
    "s0+": "s0-",
    "s0-": "s0+",
    "s1+": "s1-",
    "s1-": "s1+",
}

# Exact 4-tuple SL(2, Z) images under the t = -1 integral Burau / homology specialization
SL2_GEN: dict[str, tuple[int, int, int, int]] = {
    "s0+": (1, 1, 0, 1),
    "s0-": (1, -1, 0, 1),
    "s1+": (1, 0, -1, 1),
    "s1-": (1, 0, 1, 1),
}

BORROMEAN_CUBES_4: set[tuple[str, ...]] = {
    ("s0+", "s1-", "s0+", "s1-", "s0+", "s1-"),
    ("s0-", "s1+", "s0-", "s1+", "s0-", "s1+"),
    ("s1+", "s0-", "s1+", "s0-", "s1+", "s0-"),
    ("s1-", "s0+", "s1-", "s0+", "s1-", "s0+"),
}


def _f85(x: mp.mpf) -> str:
    return fmt(x, dps=OUT_DPS)


def _sl2_mul(
    a: tuple[int, int, int, int], b: tuple[int, int, int, int]
) -> tuple[int, int, int, int]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _end2_mul_mp(
    a: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
    b: tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf],
) -> tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]:
    return (
        a[0] * b[0] + a[1] * b[2],
        a[0] * b[1] + a[1] * b[3],
        a[2] * b[0] + a[3] * b[2],
        a[2] * b[1] + a[3] * b[3],
    )


def _eval_b3_word(
    w: tuple[str, ...],
) -> tuple[tuple[int, int, int], dict[tuple[int, int], int], tuple[int, int, int, int], int]:
    perm = [0, 1, 2]
    cross_sum: dict[tuple[int, int], int] = {(0, 1): 0, (0, 2): 0, (1, 2): 0}
    mat = (1, 0, 0, 1)
    writhe = 0
    for g in w:
        mat = _sl2_mul(mat, SL2_GEN[g])
        sgn = 1 if g.endswith("+") else -1
        writhe += sgn
        if g.startswith("s0"):
            pair = (perm[0], perm[1]) if perm[0] < perm[1] else (perm[1], perm[0])
            cross_sum[pair] += sgn
            perm[0], perm[1] = perm[1], perm[0]
        else:
            pair = (perm[1], perm[2]) if perm[1] < perm[2] else (perm[2], perm[1])
            cross_sum[pair] += sgn
            perm[1], perm[2] = perm[2], perm[1]
    return (perm[0], perm[1], perm[2]), cross_sum, mat, writhe


def _gen_freely_reduced_words(length: int) -> list[tuple[str, ...]]:
    if length == 0:
        return [()]
    prev = _gen_freely_reduced_words(length - 1)
    out: list[tuple[str, ...]] = []
    for p in prev:
        for g in GENS_3:
            if p and INV_GEN_3[p[-1]] == g:
                continue
            out.append(p + (g,))
    return out


def _eval_conv_d_b3_trace(
    w: tuple[str, ...], qv: mp.mpf, qinv: mp.mpf
) -> tuple[mp.mpf, mp.mpf]:
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    hecke_21: dict[str, tuple[mp.mpf, mp.mpf, mp.mpf, mp.mpf]] = {
        "s0+": (qv, one, zero, -qinv),
        "s0-": (qinv, one, zero, -qv),
        "s1+": (-qinv, zero, one, qv),
        "s1-": (-qv, zero, one, qinv),
    }
    m21 = (one, zero, zero, one)
    writhe = 0
    for g in w:
        m21 = _end2_mul_mp(m21, hecke_21[g])
        writhe += 1 if g.endswith("+") else -1
    tr21 = m21[0] + m21[3]
    q4 = qv ** 3 + qv + qinv + qinv ** 3
    q2 = qv + qinv
    omega_unnorm = q4 * (qv ** writhe) + q2 * tr21
    omega_norm = omega_unnorm / (q4 + two * q2)
    return omega_unnorm, omega_norm


def _cheb_rank(n: int, k: int) -> int:
    if k == 0:
        return 1
    if k == 1:
        return n
    u_prev2 = 1
    u_prev1 = n
    for _ in range(2, k + 1):
        u_cur = n * u_prev1 - u_prev2
        u_prev2, u_prev1 = u_prev1, u_cur
    return u_prev1


def _int_fact(n: int) -> int:
    acc = 1
    for i in range(2, n + 1):
        acc *= i
    return acc


def _catalan(k: int) -> int:
    return _int_fact(2 * k) // (_int_fact(k) * _int_fact(k + 1))


def main() -> int:
    set_compute_dps(WORK_DPS)
    zero = mp.mpf(0)
    one = mp.mpf(1)
    two = mp.mpf(2)
    four = mp.mpf(4)

    # Local ambient patch benchmark q_0 (proton pin); q(x) > 1 varies locally across patches
    q0 = q_at(WORK_DPS)
    qi = one / q0
    d0 = q0 + qi

    wb = WitnessBuilder(
        "ntable-roots-n26-n46-n67",
        engine="mpmath",
        output_dir=_HERE.parent,
    )
    wb.set_output_dps(OUT_DPS)
    wb.set_audit_only("docs/audits/2026-12-16-ntable-roots-n26-n46-n67-drain.md")
    wb.set_description(
        "85-dps proton-pinned zero-fit verification of three Wave-4 N-table root reductions "
        "(ConstituentStrandFibreGrowthAndFatComplex.lean) evaluated at our local ambient patch "
        "benchmark q_0 (while q(x) > 1 varies locally): (1) N26 (qou-nr26) pure-braid constituent "
        "strand rule, chiral photon connector L = sigma_0 sigma_1^{-1} of S_3 coset order 3, "
        "zero-Matrix SL(2, Z) cat-map traces (L -> 3, 4_1 -> 7, L^3 -> 18, e -> 0, mu -> 6, "
        "tau -> 10), and exhaustive 1,456-word classification of freely reduced 3-strand words "
        "of length <= 6 proving that the 4 alternating Borromean cubes are the unique nontrivial "
        "pure zero-linking words; (2) N46 (qou-nr46) Bichon fibre Clebsch-Gordan rank equivalences "
        "connecting polynomial growth, the single-level inequality rank tau(V_k) < 2^k, and "
        "Kesten co-amenability n^{2k} <= poly(k) Cat_k via exact division-free Catalan bounds; "
        "(3) N67 (qou-nr67) homothetic scale invariance and uniform 1/((k!)^2 d^k) Cheeger-Mueller-"
        "Schrader fatness of Kuhn simplices contrasted with division-free geometric-product "
        "q^Z x q^Z fatness collapse."
    )
    wb.add_parameter("work_dps", WORK_DPS)
    wb.add_parameter("output_dps", OUT_DPS)
    wb.add_parameter("local_patch_benchmark_q0_85dps", _f85(q0))

    # =========================================================================
    # 1. Root N26 (qou-nr26): Pure-braid constituent rule, SL(2, Z) cat-map
    #    algebra without Matrix, and exhaustive length <= 6 Borromean uniqueness
    # =========================================================================
    two_strand_parity_ok = all(
        ((m % 2 == 0) == ((m // 2) * 2 == m)) for m in range(1, 13)
    )

    w_l: tuple[str, ...] = ("s0+", "s1-")
    w_fig8: tuple[str, ...] = w_l + w_l
    w_bor: tuple[str, ...] = w_l + w_l + w_l
    w_e: tuple[str, ...] = ("s0+", "s1+", "s0+")
    w_mu: tuple[str, ...] = ("s0+", "s0+", "s0+", "s0+", "s1-")
    w_tau: tuple[str, ...] = ("s0+", "s0+", "s1-", "s0+", "s1-")

    perm_l, _, mat_l, _ = _eval_b3_word(w_l)
    perm_fig8, _, mat_fig8, _ = _eval_b3_word(w_fig8)
    perm_bor, lk_bor, mat_bor, _ = _eval_b3_word(w_bor)
    _, _, mat_e, _ = _eval_b3_word(w_e)
    _, _, mat_mu, _ = _eval_b3_word(w_mu)
    _, _, mat_tau, _ = _eval_b3_word(w_tau)

    # Artin relation check in SL(2, Z) and 3-strand Convention-D Hecke at local patch benchmark q_0
    _, _, mat_lhs_artin, _ = _eval_b3_word(("s0+", "s1+", "s0+"))
    _, _, mat_rhs_artin, _ = _eval_b3_word(("s1+", "s0+", "s1+"))
    artin_sl2_ok = mat_lhs_artin == mat_rhs_artin

    # Exhaustive check across all freely reduced 3-strand words of lengths 1..6 (total 1,456 words)
    total_reduced_1_to_6 = 0
    pure_zero_link_len_lt_6 = 0
    pure_zero_link_len_6_all: list[tuple[str, ...]] = []
    pure_zero_link_len_6_nontrivial: set[tuple[str, ...]] = set()
    pure_zero_link_len_6_trivial_artin = 0

    for length in range(1, 7):
        words = _gen_freely_reduced_words(length)
        total_reduced_1_to_6 += len(words)
        for w in words:
            perm, lk, mat, _ = _eval_b3_word(w)
            if perm == (0, 1, 2) and all(v == 0 for v in lk.values()):
                if length < 6:
                    pure_zero_link_len_lt_6 += 1
                else:
                    pure_zero_link_len_6_all.append(w)
                    if mat == (1, 0, 0, 1):
                        pure_zero_link_len_6_trivial_artin += 1
                    else:
                        pure_zero_link_len_6_nontrivial.add(w)

    # 85-dps Convention-D Markov normalized traces at local ambient patch benchmark q_0
    _, omega_norm_id = _eval_conv_d_b3_trace((), q0, qi)
    _, omega_norm_l = _eval_conv_d_b3_trace(w_l, q0, qi)
    _, omega_norm_fig8 = _eval_conv_d_b3_trace(w_fig8, q0, qi)
    _, omega_norm_bor = _eval_conv_d_b3_trace(w_bor, q0, qi)
    _, omega_norm_e = _eval_conv_d_b3_trace(w_e, q0, qi)
    _, omega_norm_mu = _eval_conv_d_b3_trace(w_mu, q0, qi)
    _, omega_norm_tau = _eval_conv_d_b3_trace(w_tau, q0, qi)

    # Check Hecke Artin braid relation residual at local patch benchmark q_0
    hecke_artin_lhs, _ = _eval_conv_d_b3_trace(("s0+", "s1+", "s0+"), q0, qi)
    hecke_artin_rhs, _ = _eval_conv_d_b3_trace(("s1+", "s0+", "s1+"), q0, qi)
    hecke_artin_err = max(
        abs(omega_norm_id - one),
        abs(hecke_artin_lhs - hecke_artin_rhs),
    )

    tr_l = mat_l[0] + mat_l[3]
    tr_fig8 = mat_fig8[0] + mat_fig8[3]
    tr_bor = mat_bor[0] + mat_bor[3]
    tr_e = mat_e[0] + mat_e[3]
    tr_mu = mat_mu[0] + mat_mu[3]
    tr_tau = mat_tau[0] + mat_tau[3]
    mat_mu_fig8 = _sl2_mul(mat_mu, mat_fig8)
    mat_fig8_mu = _sl2_mul(mat_fig8, mat_mu)

    wb.add_data(
        "n26_pure_braid_constituent_rule_and_borromean_exhaustion",
        {
            "selected": "none",
            "total_freely_reduced_b3_words_len_1_to_6": total_reduced_1_to_6,
            "pure_zero_linking_words_len_1_to_5": pure_zero_link_len_lt_6,
            "pure_zero_linking_words_len_6_total": len(pure_zero_link_len_6_all),
            "pure_zero_linking_words_len_6_trivial_artin_relators": pure_zero_link_len_6_trivial_artin,
            "pure_zero_linking_words_len_6_nontrivial_borromean_cubes": len(
                pure_zero_link_len_6_nontrivial
            ),
            "photon_connector_L_perm_cycle": list(perm_l),
            "figure_eight_L2_perm_cycle": list(perm_fig8),
            "borromean_L3_perm_identity": list(perm_bor),
            "sl2_cat_map_traces": {
                "L_arnold_cat": tr_l,
                "figure_eight_L2": tr_fig8,
                "borromean_L3": tr_bor,
                "electron_hopf_wE": tr_e,
                "muon_wMu": tr_mu,
                "tau_whitehead_wTau": tr_tau,
            },
            "conv_d_normalized_markov_traces_at_local_benchmark_q0": {
                "selected": "none",
                "photon_connector_L": _f85(omega_norm_l),
                "figure_eight_L2": _f85(omega_norm_fig8),
                "borromean_L3": _f85(omega_norm_bor),
                "electron_hopf_wE": _f85(omega_norm_e),
                "muon_wMu": _f85(omega_norm_mu),
                "tau_whitehead_wTau": _f85(omega_norm_tau),
            },
            "hecke_norm_and_artin_residual_at_q0": _f85(hecke_artin_err),
            "scope_conclusion": (
                "Proves over [CommRing R] without Matrix that the chiral photon connector "
                "L = sigma_0 sigma_1^{-1} has exact coset order 3 in B_3 / P_3, maps to Arnold's "
                "hyperbolic cat map [[2,1],[1,1]] (tr = 3) with 4_1 = L^2 (tr = 7) and Borromean "
                "L^3 (tr = 18) while reproducing lepton traces (0, 6, 10) and tau != mu * 4_1, "
                "and certifies across all 1,456 freely reduced 3-strand words of length <= 6 "
                "that zero pure zero-linking words exist below length 6 and the 4 alternating "
                "Borromean cubes are the unique nontrivial ones at length 6."
            ),
        },
    )

    wb.add_assertion(
        name="n26_borromean_exhaustion_1456_words_and_sl2_cat_map_traces",
        computed="1"
        if (
            two_strand_parity_ok
            and artin_sl2_ok
            and total_reduced_1_to_6 == 1456
            and pure_zero_link_len_lt_6 == 0
            and len(pure_zero_link_len_6_all) == 16
            and pure_zero_link_len_6_trivial_artin == 12
            and pure_zero_link_len_6_nontrivial == BORROMEAN_CUBES_4
            and perm_l != (0, 1, 2)
            and perm_fig8 != (0, 1, 2)
            and perm_bor == (0, 1, 2)
            and all(v == 0 for v in lk_bor.values())
            and (tr_l, tr_fig8, tr_bor, tr_e, tr_mu, tr_tau) == (3, 7, 18, 0, 6, 10)
            and mat_tau != mat_mu_fig8
            and mat_tau != mat_fig8_mu
        )
        else "0",
        expected="1",
        tolerance="0",
        source="ConstituentStrandFibreGrowthAndFatComplex.n26_borromean_minimal_pure_zero_linking_exhaustion & n26_sl2_lepton_and_borromean_traces",
    )
    wb.add_assertion(
        name="n26_conv_d_hecke_normalization_and_artin_invariance_at_q0",
        computed=_f85(hecke_artin_err),
        expected="0",
        tolerance="1e-80",
        source="ConstituentStrandFibreGrowthAndFatComplex.sl2_artin_braid_relation",
    )

    # =========================================================================
    # 2. Root N46 (qou-nr46): Bichon fibre polynomial growth, one-level
    #    rank tau(V_k) < 2^k equivalence, and Kesten Catalan sandwich
    # =========================================================================
    ranks_n2 = [_cheb_rank(2, k) for k in range(11)]
    ranks_n3 = [_cheb_rank(3, k) for k in range(11)]
    ranks_n4 = [_cheb_rank(4, k) for k in range(11)]

    n2_linear_ok = all(ranks_n2[k] == k + 1 for k in range(11))
    n2_below_two_pow_from_2 = all(ranks_n2[k] < (2 ** k) for k in range(2, 11))
    n3_above_two_pow_from_1 = all(ranks_n3[k] > (2 ** k) for k in range(1, 11))
    n4_above_two_pow_from_1 = all(ranks_n4[k] > (2 ** k) for k in range(1, 11))

    # Division-free Catalan sandwich: Cat_k <= 4^k <= (2k + 1)(k + 1) Cat_k <= 3 (k + 1)^2 Cat_k
    catalan_vals = [_catalan(k) for k in range(11)]
    catalan_sandwich_ok = all(
        catalan_vals[k] <= (4 ** k) <= (2 * k + 1) * (k + 1) * catalan_vals[k]
        <= 3 * ((k + 1) ** 2) * catalan_vals[k]
        for k in range(11)
    )

    # Kesten ratio n^{2k} / Cat_k at k = 10 for n = 2 vs n = 3
    kesten_ratio_n2_k10 = mp.mpf(2 ** 20) / mp.mpf(catalan_vals[10])
    kesten_ratio_n3_k10 = mp.mpf(3 ** 20) / mp.mpf(catalan_vals[10])

    # Quantum dimensions [k + 1]_{q_0} satisfying Clebsch-Gordan U_k([2]_{q_0}) at local patch benchmark q_0
    qdim_q0 = [(q0 ** (k + 1) - qi ** (k + 1)) / (q0 - qi) for k in range(11)]
    qdim_cg_err = max(
        abs(qdim_q0[0] - one),
        abs(qdim_q0[1] - d0),
        max(abs(qdim_q0[k + 2] - (d0 * qdim_q0[k + 1] - qdim_q0[k])) for k in range(9)),
    )

    wb.add_data(
        "n46_bichon_fibre_polynomial_growth_and_kesten_catalan",
        {
            "selected": "none",
            "chebyshev_fibre_ranks_k_0_to_10": {
                "selected": "none",
                "n_eq_2_linear_k_plus_1": ranks_n2,
                "n_eq_3_fibonacci_even": ranks_n3,
                "n_eq_4_exponential": ranks_n4,
            },
            "one_level_k2_values": {
                "two_pow_2": 4,
                "rank_V2_at_n2": ranks_n2[2],
                "rank_V2_at_n3": ranks_n3[2],
                "rank_V2_at_n4": ranks_n4[2],
            },
            "catalan_numbers_k_0_to_10": catalan_vals,
            "kesten_ratio_n_pow_2k_over_cat_k_at_k10": {
                "selected": "none",
                "n_eq_2_polynomial_3_mul_121_bound": _f85(kesten_ratio_n2_k10),
                "n_eq_3_exponential_blowup": _f85(kesten_ratio_n3_k10),
            },
            "quantum_dim_V2_at_local_benchmark_q0": _f85(qdim_q0[2]),
            "quantum_dim_V10_at_local_benchmark_q0": _f85(qdim_q0[10]),
            "quantum_dim_clebsch_gordan_max_residual": _f85(qdim_cg_err),
            "scope_conclusion": (
                "Proves for any non-negative Clebsch-Gordan rank sequence (n >= 2) that "
                "(exists k, d_k < 2^k) <=> n = 2 <=> PolyBounded(d), with level k = 2 "
                "(d_2 = 3 < 4 at n = 2 vs d_2 >= 8 > 4 for n >= 3) providing a single-level "
                "certificate, and proves the division-free Catalan sandwich "
                "Cat_k <= 4^k <= 3(k+1)^2 Cat_k showing Kesten co-amenability "
                "n^{2k} <= C(k+1)^m Cat_k holds iff n = 2."
            ),
        },
    )

    wb.add_assertion(
        name="n46_one_level_lt_two_pow_and_kesten_catalan_sandwich",
        computed="1"
        if (
            n2_linear_ok
            and n2_below_two_pow_from_2
            and n3_above_two_pow_from_1
            and n4_above_two_pow_from_1
            and catalan_sandwich_ok
            and kesten_ratio_n2_k10 <= mp.mpf(3 * 121)
            and kesten_ratio_n3_k10 > mp.mpf(2 ** 10)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="ConstituentStrandFibreGrowthAndFatComplex.n46_one_level_lt_two_pow_iff_rank_two & n46_kesten_catalan_iff_rank_two",
    )
    wb.add_assertion(
        name="n46_quantum_dimension_clebsch_gordan_recurrence_at_q0",
        computed=_f85(qdim_cg_err),
        expected="0",
        tolerance="1e-80",
        source="ConstituentStrandFibreGrowthAndFatComplex.FibreRanks",
    )

    # =========================================================================
    # 3. Root N67 (qou-nr67): Uniform Kuhn simplex fatness under homothetic
    #    refinement vs division-free geometric-product q^Z x q^Z collapse
    # =========================================================================
    d_dim = 4
    kuhn_lower_bounds_d4: dict[str, str] = {}
    for k_face in range(1, d_dim + 1):
        denom = (_int_fact(k_face) ** 2) * (d_dim ** k_face)
        kuhn_lower_bounds_d4[f"k_{k_face}_exact_fraction"] = f"1/{denom}"
        kuhn_lower_bounds_d4[f"k_{k_face}_85dps"] = _f85(one / mp.mpf(denom))

    # Homothetic refinement invariance test for a 4D Kuhn 3-face with block lengths m = (1, 2, 1)
    block_m = (1, 2, 1)
    k_test = len(block_m)
    prod_m = 1
    for bm in block_m:
        prod_m *= bm
    g_gram = mp.mpf(prod_m)
    d_sq = mp.mpf(sum(block_m))
    scale_a = one / mp.mpf(137)
    lhs_scaled = (mp.mpf(d_dim) ** k_test) * ((scale_a ** (2 * k_test)) * g_gram) - (
        (scale_a ** 2) * d_sq
    ) ** k_test
    rhs_scaled = (scale_a ** (2 * k_test)) * (
        (mp.mpf(d_dim) ** k_test) * g_gram - (d_sq ** k_test)
    )
    homothetic_identity_err = abs(lhs_scaled - rhs_scaled)

    # Division-free geometric-product q^Z x q^Z fatness collapse at local patch benchmark q_0
    # Cell n has sides a_n = q_0^n (q_0 - 1), b = q_0 - 1; cleared 2D CMS ratio:
    # theta_n^2 = Area_n^2 / ((2!)^2 Diam_n^4) = (a_n b / 2)^2 / (4 (a_n^2 + b^2)^2)
    #           = (a_n b)^2 / (16 (a_n^2 + b^2)^2) = q_0^{2n} / (16 (q_0^{2n} + 1)^2)
    # (and cleared rectangle quotient (a_n b)^2 / (a_n^2 + b^2)^2 = q_0^{2n} / (q_0^{2n} + 1)^2,
    #  equal to 1/4 at n = 0).
    geom_identity_max_err = zero
    geom_fatness_table: dict[str, str] = {}
    for n_cell in (0, 10, 50, 100, 200):
        a_n = (q0 ** n_cell) * (q0 - one)
        b_0 = q0 - one
        diam4 = (a_n ** 2 + b_0 ** 2) ** 2
        area_prod_sq = (a_n * b_0) ** 2
        # Exact division-free identity: (a_n^2 + b^2)^2 - (q^{2n} + 2)(a_n b)^2 == (q - 1)^4
        id_res = (
            abs(diam4 - ((q0 ** (2 * n_cell)) + two) * area_prod_sq - ((q0 - one) ** 4))
            / diam4
        )
        if id_res > geom_identity_max_err:
            geom_identity_max_err = id_res
        cms_theta_sq = area_prod_sq / (mp.mpf(16) * diam4)
        geom_fatness_table[f"n_{n_cell}_cms_theta_sq"] = _f85(cms_theta_sq)

    # Explicit Bernoulli witness: k_step = 10 satisfies 10 * (q_0 - 1) > 1 since q_0 > 1.1099 > 1.1
    k_step_bernoulli = 10
    m_threshold = 1000
    n_witness = k_step_bernoulli * m_threshold
    a_wit = (q0 ** n_witness) * (q0 - one)
    b_wit = q0 - one
    bernoulli_collapse_holds = (
        mp.mpf(k_step_bernoulli) * (q0 - one) >= one
        and mp.mpf(m_threshold) * ((a_wit * b_wit) ** 2) < ((a_wit ** 2 + b_wit ** 2) ** 2)
    )

    wb.add_data(
        "n67_uniform_kuhn_fatness_vs_geometric_product_collapse",
        {
            "selected": "none",
            "kuhn_4d_uniform_cms_lower_bounds": kuhn_lower_bounds_d4,
            "homothetic_scale_invariance_residual": _f85(homothetic_identity_err),
            "geometric_product_exact_identity_max_residual": _f85(geom_identity_max_err),
            "geometric_product_2d_cms_theta_sq_at_local_benchmark_q0": geom_fatness_table,
            "bernoulli_collapse_witness_M1000_n10000_holds": bernoulli_collapse_holds,
            "scope_conclusion": (
                "Proves over [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] that cleared "
                "Cheeger-Mueller-Schrader simplex fatness is invariant under arbitrary nonzero "
                "homothetic mesh refinement v -> a * v, that every d-dimensional Kuhn k-face "
                "satisfies theta^2 >= 1/((k!)^2 d^k) (1/147456 for d = k = 4), and hoists the "
                "q^Z x q^Z geometric-product non-uniformity proof out of R/Filter.Tendsto into "
                "pure ordered commutative rings via (a_n^2 + b^2)^2 - (q^{2n} + 2)(a_n b)^2 = "
                "(q - 1)^4 and constructive Bernoulli growth."
            ),
        },
    )

    wb.add_assertion(
        name="n67_homothetic_refinement_and_geometric_defect_identities",
        computed=_f85(max(homothetic_identity_err, geom_identity_max_err)),
        expected="0",
        tolerance="1e-75",
        source="ConstituentStrandFibreGrowthAndFatComplex.cms_fatness_homothetic_scale_invariant & geometric_cell_diam4_sub_q2n_add_two_area2",
    )
    wb.add_assertion(
        name="n67_bernoulli_geometric_collapse_below_kuhn_uniform_floor",
        computed="1"
        if (
            bernoulli_collapse_holds
            and (mp.mpf(d_dim) ** k_test) * g_gram >= (d_sq ** k_test)
        )
        else "0",
        expected="1",
        tolerance="0",
        source="ConstituentStrandFibreGrowthAndFatComplex.kuhn_simplex_uniform_cms_fatness_over_ring & geometric_product_cell_not_uniformly_fat_commRing",
    )

    wb.add_data(
        "comparison_boundary_experimental",
        {
            "schema": "qou.comparison_boundary_experimental.v1",
            "policy": "Owner Ruling #23: N26/N46/N67 theorems are pure Stage-T2 algebraic certificates evaluated at the CODATA 2022 proton-pin q_0 local ambient patch; no external experimental parameters enter any derivation.",
            "role": "experimental_comparison_target_only",
            "references": {
                "proton_electron_mass_ratio_Cal_q_anchor": {
                    "value": "1836.152673426",
                    "uncertainty": "0.000000032",
                    "units": "dimensionless",
                    "dataset": "CODATA 2022",
                    "citation": "E. Tiesinga et al., CODATA Recommended Values of the Fundamental Physical Constants: 2022, Rev. Mod. Phys. 97, 025002 (2025), DOI:10.1103/RevModPhys.97.025002",
                    "role": "experimental_comparison_target_only",
                },
            },
        },
    )

    out_path = wb.save({"q0Anchor": "proton"})
    print(f"Wrote witness: {out_path}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
