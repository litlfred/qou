#!/usr/bin/env python3
"""chirality_braid_average.py — v3 #3 (chirality ⟨c⟩_β concrete)

Per `2026-05-09-refocused-1ppb-workplan-v3.md` §3 item #3:

  "Chirality ⟨c⟩_β concrete computation: tracker gives canonical T_w
   for 4_1 and B_3; Hoefsmit χ^λ at these → Wedderburn-weighted
   character average. Type-B folded crystal cancellation
   (`PartitionWithCells.content_sum_plus_transpose_content_sum_eq_zero`)
   reduces the sum to the Demazure imbalance."

Concrete formula:

  ⟨c⟩_β  :=  Σ_λ  w_λ(q_0) · χ_λ(β; q_0)  /  Σ_λ  w_λ(q_0) · dim_q(λ)

evaluated in 85-dps mpmath on the canonical T_w for the four hyperbolic
3-braid knots already tracked on main: 4_1 (figure-eight), 6_2 (deuteron),
8_11 (tritium), L6a4 (Borromean). Per the Type-B folding theorem,
self-conjugate partitions contribute 0 to the imbalance; only λ ≠ λ' pairs
survive.

For H_3, partitions are:
  (3)       — symmetric, conjugate of (1,1,1)
  (2, 1)    — self-conjugate (cancels in Type-B fold)
  (1, 1, 1) — antisymmetric, conjugate of (3)

So ⟨c⟩_β reduces to a difference between the (3) and (1,1,1) channels
weighted by their Wedderburn weights — the Demazure imbalance.

Outputs the chirality average for the four tracked hyperbolic 3-braid
knots (4_1, 6_2, 8_11, L6a4), with both:
- raw Wedderburn-weighted full sum
- Type-B folded version (only λ ≠ λ' contributions)
"""
from __future__ import annotations

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
from hecke_characters import (  # noqa: E402
    build_seminormal_matrices_mp,
    dim_q,
    partitions_of,
    qfac,
)
from q_parameter import q_at  # noqa: E402
from qou_substrate.constants import q_at as q_proton_at  # noqa: E402 — anchor-independent proton pin (qou-6p3b Tranche C)
from witness_base import WitnessBuilder  # noqa: E402

DPS = 85

# ── Canonical T_w for hyperbolic 3-braid knots (already in tracker) ──
# 4_1 (figure-eight): (σ_1 σ_2^{-1})^2 in H_3
# 6_2 (deuteron):     σ_1^{-1} σ_2 σ_1^{-1} σ_2^2 in H_3
# 8_11 (tritium):     σ_1^{-1} σ_2 σ_1^{-2} σ_2^3 in H_3
# Borromean B_3 = L6a4 has volume 8G; in H_3 the canonical word is
# the commutator squared.
KNOT_BRAIDS = [
    ("4_1 (figure-eight)", 3, [1, -2, 1, -2]),
    ("6_2 (deuteron)",     3, [-1, 2, -1, 2, 2]),
    ("8_11 (tritium)",     3, [-1, 2, -1, -1, 2, 2, 2]),
    ("L6a4 (Borromean)",   3, [1, -2, 1, -2, 1, -2]),
]


def conjugate_partition(shape: tuple[int, ...]) -> tuple[int, ...]:
    """Conjugate (transpose) of a partition."""
    if not shape:
        return ()
    cols = max(shape)
    return tuple(sum(1 for p in shape if p > i) for i in range(cols))


def is_self_conjugate(shape: tuple[int, ...]) -> bool:
    return tuple(shape) == conjugate_partition(shape)


def chi_lambda_braid_word(
    shape: tuple[int, ...],
    word: list[int],
    q_val: mp.mpf | str | float,
) -> mp.mpf:
    """Evaluate χ_λ(β) at q = q_val via exact mpmath Hoefsmit seminormal matrices.

    Per Gemini review on #588: T_i^{-1} = T_i − (q − q^{-1}) is the
    Hecke quadratic relation, avoiding matrix inversion.
    """
    with mp.workdps(max(50, mp.mp.dps)):
        q_mp = q_val if isinstance(q_val, mp.mpf) else mp.mpf(str(q_val))
        sigmas, dim, _ = build_seminormal_matrices_mp(shape, q_mp)
        if dim == 0:
            return mp.mpf(0)
        h = q_mp - mp.mpf(1) / q_mp
        I = mp.eye(dim)
        M = mp.eye(dim)
        for i in word:
            gen = abs(i)
            S = sigmas[gen - 1]
            if i > 0:
                M = M * S
            else:
                M = M * (S - h * I)
        return mp.fsum(M[k, k] for k in range(dim))


def wedderburn_weight(
    shape: tuple[int, ...],
    q_proton: mp.mpf | None = None,
) -> mp.mpf:
    """w_λ(q) = dim_q(λ)² / [n]_q! at the anchor-independent proton pin in mpmath."""
    q_p = q_proton if q_proton is not None else q_proton_at(max(50, mp.mp.dps))
    n = sum(shape)
    d = dim_q(shape, q_p)
    qfac_n = qfac(n, q_p)
    return (d * d) / qfac_n


def main() -> int:
    set_compute_dps(DPS)
    q0 = q_at(DPS)
    q_proton = q_proton_at(DPS)

    print("Chirality ⟨c⟩_β  =  Σ_λ w_λ · χ_λ(β)  /  Σ_λ w_λ · dim_q(λ)\n")
    print(f"  q_0 = {mp.nstr(q0, 20)}\n")
    h3_partitions = list(partitions_of(3))
    print(f"  H_3 partitions: {[tuple(p) for p in h3_partitions]}")
    print(f"  self-conjugate: {[tuple(p) for p in h3_partitions if is_self_conjugate(p)]}")
    print()

    rows = []
    denom_folds_mp: list[mp.mpf] = []
    c_fulls_mp: list[mp.mpf] = []
    print(f"  {'knot':<20} {'⟨c⟩_full':>14} {'⟨c⟩_typeBfold':>16}")
    print("  " + "-" * 55)
    for name, n, word in KNOT_BRAIDS:
        num_full = mp.mpf(0)
        denom_full = mp.mpf(0)
        num_fold = mp.mpf(0)
        denom_fold = mp.mpf(0)
        per_lam = []
        for shape in h3_partitions:
            shape_t = tuple(shape)
            chi = chi_lambda_braid_word(shape_t, word, q0)
            w_lam = wedderburn_weight(shape_t, q_proton)
            d_lam = dim_q(shape_t, q_proton)
            num_full += w_lam * chi
            denom_full += w_lam * d_lam
            if not is_self_conjugate(shape_t):
                num_fold += w_lam * chi
                denom_fold += w_lam * d_lam
            per_lam.append({
                "lambda": list(shape_t),
                "self_conjugate": is_self_conjugate(shape_t),
                "chi_lambda": fmt(chi),
                "w_lambda": fmt(w_lam),
                "dim_q_lambda": fmt(d_lam),
            })
        c_full = num_full / denom_full if denom_full != 0 else mp.mpf(0)
        c_fold = num_fold / denom_fold if denom_fold != 0 else mp.mpf(0)
        denom_folds_mp.append(denom_fold)
        c_fulls_mp.append(c_full)
        rows.append({
            "knot": name,
            "n_strands": n,
            "word": word,
            "c_full": fmt(c_full),
            "c_typeB_folded": fmt(c_fold),
            "denom_fold": fmt(denom_fold),
            "denom_full": fmt(denom_full),
            "per_partition": per_lam,
        })
        print(f"  {name:<20} {float(c_full):>14.10f} {float(c_fold):>16.10f}")

    print()
    print("  Type-B fold drops the self-conjugate (2,1) channel;")
    print("  remaining (3) and (1,1,1) channels are conjugate pairs.")

    denom_ok = all(abs(df) > mp.mpf("1e-30") for df in denom_folds_mp)

    out = (
        WitnessBuilder("chirality-braid-average", engine="mpmath")
        .set_audit_only("docs/audits/2026-05-09-refocused-1ppb-workplan-v3.md")
        .set_description(
            "v3 #3 chirality ⟨c⟩_β concrete computation (85-dps mpmath): "
            "Wedderburn-weighted character average on canonical "
            "T_w for the four hyperbolic 3-braid knots already on "
            "main (4_1, 6_2, 8_11, L6a4). Both the full sum and "
            "the Type-B folded version (self-conjugate partitions "
            "dropped — they cancel under Demazure imbalance) are "
            "emitted."
        )
        .add_data("narrative_block", "prop:chirality-braid-average")
        .add_data("conditional_on", [
            "conj:crystal-graph-realization",
            "prop:type-b-folded-crystal-combinatorics",
        ])
        .add_data("q_0", fmt(q0))
        .add_data("h3_partitions", [list(p) for p in h3_partitions])
        .add_data("self_conjugate_h3", [
            list(p) for p in h3_partitions if is_self_conjugate(p)
        ])
        .add_data("knots", rows)
        .add_assertion(
            "type_b_fold_denominator_nonzero",
            computed=1 if denom_ok else 0,
            expected=1,
            tolerance=0,
            source="non-degenerate folded denominator",
        )
        .add_assertion(
            "amphicheiral_4_1_full_average_small",
            computed=fmt(abs(c_fulls_mp[0])),
            expected=fmt(mp.mpf(0)),
            tolerance=fmt(mp.mpf("0.5")),
            source="4_1 amphichirality (full average channel)",
        )
        .save()
    )
    print(f"\n  Witness: {out}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
