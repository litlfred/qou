#!/usr/bin/env python3
"""chirality_avg_content_atomic.py

Extends the chiral closure of GAP-A-2 from the H_3(R, q) sample
braids of `chirality_avg_content_chiral.py` to the **actual atomic
nucleon and nuclear braids** at $H_n(R, q_0)$ for $n \\in \\{6, 9,
12\\}$:

  D    (²H,  A=2): word [1, 2, -1, 4, -5, 4]                — 6 strands
  T    (³H,  A=3): word [1, 2, -1, 4, -5, 4, 7, -8, 7]      — 9 strands
  ³He  (³He, A=3): word [1, 2, -1, 4, 5, -4, 7, -8, 7]      — 9 strands
  ⁴He  (⁴He, A=4): word [1, 2, -1, 4, 5, -4, 7, -8, 7, 10, -11, 10]
                                                             — 12 strands

(Words extracted from `term7-alpha5-crystal-derivation.witness.json`.)

This is the **chiral residual of GAP-A-2** at the audited atomic
braids — the open piece that the H_3 sample-braid closure
(`chirality_avg_content_chiral.py`) demarcated but did not address.

Computes, in the weights of `prop:chirality-writhe-ribbon-derivation`,

        ⟨c⟩_β = Σ_λ y_λ·χ^λ(β)·κ_λ / Σ_λ y_λ·χ^λ(β)
        a_K^fr(β) = tr_M(β·Δ_n^{2w}) / tr_M(β)
                  = Σ_λ y_λ·q^{2wκ_λ}·χ^λ(β) / Σ_λ y_λ·χ^λ(β)

  where κ_λ is the total content and y_λ is the weight of the Markov trace
  tr_M = Σ_λ y_λ χ^λ at z = q³/(q²+1), normalised by Σ_λ y_λ f^λ = 1. These
  weights vanish on every shape with three or more rows, so only shapes with
  at most two rows enter, and their characters are computed in mpmath
  throughout (no float64 kernel).

  Until 2026-12-24 the script used dim_q(λ)²/[n]_q!, which do not sum to 1 and
  are not the weights of a trace (owner card of that date, bean qou-gl58). It
  also ran a pairwise form that needs w_λ = w_{λ^T}; y_λ is not symmetric under
  λ ↦ λ^T, so that form does not apply and is gone.

Checks: Σ_λ y_λ f^λ = 1; the denominator equals the closed form of tr_M(β)
from the Markov property on each three-strand factor; and the exact identity
        a_K^fr − 1 = h·Σ_λ y_λ χ^λ q^{wκ}[wκ]_q / Σ_λ y_λ χ^λ.

Output: `chirality-avg-content-atomic.witness.json`.
"""
import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import sys
from pathlib import Path

HERE = Path(__file__).parent
sys.path.insert(0, str(HERE))


from _precision import set_compute_dps, fmt  # noqa: E402
from mpmath import mp, mpf

from hecke_characters import (  # noqa: E402
    build_seminormal_matrices_mp,
    partitions_of,
    specht_dim,
)
from q_parameter import Q_50_DIGIT_STR, Q_MP  # noqa: E402
from witness_base import WitnessBuilder  # noqa: E402
from y_lambda_su_n import y_lambda_su_n  # noqa: E402

set_compute_dps()
Q0 = Q_MP


H = Q0 - 1 / Q0
Z_MARKOV = Q0 ** 3 / (Q0 ** 2 + 1)


def character(shape, word):
    """χ^λ(β) in the seminormal form, in mpmath; word is [(sign, generator)]."""
    sig, dim, _ = build_seminormal_matrices_mp(tuple(shape), Q0)
    one = mp.eye(dim)
    m = one
    for sign, g in word:
        s = sig[g - 1]
        m = m * (s if sign > 0 else s - H * one)  # σ⁻¹ = σ − (q − q⁻¹)
    return mp.fsum(m[i, i] for i in range(dim))


def content_sum(shape):
    s = 0
    for i, row_len in enumerate(shape, start=1):
        for j in range(1, row_len + 1):
            s += (j - i)
    return s


def writhe(word):
    """Net writhe = sum of crossing signs of the braid word.

    LEVEL OF DEFINITION (framing note; no number here changes). The writhe is a
    property of the BRAID WORD, not of its closure: Markov-I (conjugation)
    invariant, but Markov-II stabilisation β ∈ B_n ↦ βσ_n^{±1} ∈ B_{n+1} shifts
    it by ±1 while presenting the same link. The `ATOMS` rows carry their level
    explicitly in `n_strands`, and they are not all the same:

        D  n = 6  w = +2      T  n = 9  w = +3      ³He n = 9  w = +3

    (⁴He would sit at n = 12; it is deferred here for performance.) n = 3(Z+N) is
    the braid index of the atom (`atom-word.md`) — the lowest level of the
    substrate tower. Under the owner ruling (states are Gröbner–Shirshov normal
    forms; the observable is the trace at the lowest level) these canonical words
    ARE the states, so comparing w, ⟨c⟩_β or a_K across the rows compares distinct
    states rather than two presentations of one state: the table stands as
    written. The a_K values are properties of these canonical words, not of the
    closures. Ref: docs/audits/2026-08-10-writhe-level-of-definition.md §5d.
    """
    return sum(s for s, _ in word)


# Atomic braid words from term7-alpha5-crystal-derivation.witness.json.
# Flat-int format → [(sign, gen)] format expected by chi_lambda_braid.
ATOMS = [
    {
        "atom": "D",
        "n_strands": 6,
        "flat_word": [1, 2, -1, 4, -5, 4],
        "Z": 1, "N": 1,
        # nucleon factors: σ1σ2σ1⁻¹ has trace z; σ1σ2⁻¹σ1 has (hz + 1)(z − h)
        "trace_factors": ("conj", "mixed"),
    },
    {
        "atom": "T",
        "n_strands": 9,
        "flat_word": [1, 2, -1, 4, -5, 4, 7, -8, 7],
        "Z": 1, "N": 2,
        "trace_factors": ("conj", "mixed", "mixed"),
    },
    {
        "atom": "³He",
        "n_strands": 9,
        "flat_word": [1, 2, -1, 4, 5, -4, 7, -8, 7],
        "Z": 2, "N": 1,
        "trace_factors": ("conj", "conj", "mixed"),
    },
    # ⁴He at H_12 is not computed here.
]


def flat_to_pairs(flat):
    return [(1 if x > 0 else -1, abs(x)) for x in flat]


def closed_trace(factors):
    """tr_M(β) from the Markov property, one factor per three-strand block."""
    value = {"conj": Z_MARKOV, "mixed": (H * Z_MARKOV + 1) * (Z_MARKOV - H)}
    return mp.fprod(value[f] for f in factors)


def main():
    # Construct WitnessBuilder up front so durationMs covers the full
    # computation.
    builder = (
        WitnessBuilder(name="chirality-avg-content-atomic", engine="mpmath")
        .set_description(
            "Average content ⟨c⟩_β and ribbon-framed chirality factor "
            "a_K^fr(β) of prop:chirality-writhe-ribbon-derivation for the "
            "atomic braids D (H_6), T (H_9), ³He (H_9) at q_0, with the Markov "
            "weights y_λ at z = q³/(q²+1). ⁴He (H_12) is not computed. The "
            "braid words are those of "
            "term7-alpha5-crystal-derivation.witness.json."
        )
        .set_audit_only(
            "folio/quantum-observable-universe/braids-and-knots/"
            "derivation-audit-report.md (GAP-A-2 chiral residual at "
            "atomic level)"
        )
        .add_parameter("q_0", fmt(Q0))
        .add_parameter("q_0_str", Q_50_DIGIT_STR)
        .add_parameter("markov_convention", "D: z = q^3/(q^2+1)")
        .add_parameter("weights", "y_lambda of the Markov trace, sum y_lambda f^lambda = 1")
    )
    print(f"q_0 = {mp.nstr(Q0, 20)}, z = {mp.nstr(Z_MARKOV, 15)}")

    out_atoms = []
    for atom_data in ATOMS:
        atom = atom_data["atom"]
        n = atom_data["n_strands"]
        word = flat_to_pairs(atom_data["flat_word"])
        w = writhe(word)
        parts = [tuple(p) for p in partitions_of(n)]
        y = y_lambda_su_n(n, Q0, 2)
        # The weight vanishes on every shape with three or more rows.
        live = [s for s in parts if y.get(s, mpf(0)) != 0]
        chi = {s: character(s, word) for s in live}
        kappa = {s: content_sum(s) for s in live}

        den = mp.fsum(y[s] * chi[s] for s in live)
        num = mp.fsum(y[s] * chi[s] * kappa[s] for s in live)
        avg = num / den
        a_first = 1 + w * avg * H
        a_exact = mp.fsum(y[s] * chi[s] * Q0 ** (2 * w * kappa[s]) for s in live) / den
        # q^{wκ}[wκ]_q
        a_identity = 1 + H * mp.fsum(
            y[s] * chi[s] * Q0 ** (w * kappa[s])
            * (Q0 ** (w * kappa[s]) - Q0 ** (-w * kappa[s])) / H for s in live) / den

        builder.add_assertion(
            f"{atom}: sum of y_lambda f^lambda = 1",
            computed=fmt(mp.fsum(y[s] * specht_dim(s) for s in live)), expected="1",
            tolerance="1e-55", unit="dimensionless")
        builder.add_assertion(
            f"{atom}: tr_M(beta) = closed form from the Markov property",
            computed=fmt(den), expected=fmt(closed_trace(atom_data["trace_factors"])),
            tolerance="1e-50", unit="dimensionless")
        builder.add_assertion(
            f"{atom}: exact identity for a_K^fr - 1",
            computed=fmt(a_exact / a_identity), expected="1",
            tolerance="1e-50", unit="dimensionless")

        print(f"{atom:4s} n={n} w={w:+d}  tr_M={mp.nstr(den, 12)}  <c>={mp.nstr(avg, 12)}  "
              f"first order={mp.nstr(a_first, 10)}  a_K^fr={mp.nstr(a_exact, 10)}")
        out_atoms.append({
            "atom": atom,
            "Z": atom_data["Z"], "N": atom_data["N"],
            "n_strands": n,
            "braid_word_flat": atom_data["flat_word"],
            "writhe": w,
            "n_partitions": len(parts),
            "n_partitions_with_nonzero_weight": len(live),
            "per_partition": [{
                "shape": list(s),
                "content_kappa_lambda": kappa[s],
                "markov_weight_y_lambda": fmt(y[s]),
                "chi_lambda_beta": fmt(chi[s]),
            } for s in live],
            "tr_M_beta": fmt(den),
            "avg_content_c_beta": fmt(avg),
            "a_K_first_order": fmt(a_first),
            "a_K_exact_ribbon_twist": fmt(a_exact),
        })

    builder.add_data("atoms", out_atoms)
    print(f"witness: {builder.save()}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
