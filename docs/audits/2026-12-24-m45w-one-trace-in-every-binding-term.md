# One word and one trace in every binding term

**Date:** 2026-12-24. **Bean:** `qou-m45w`. **Decision:** owner card, 2026-12-24
01:25:34Z, option "Interleaved everywhere". The arms were preregistered on
2026-11-28 in `computations/probes/m45w_t2_t3_convention_d/PREREGISTRATION.md`;
this change puts arm D2a into `binding_block_multiplicative.py` and arm D2b into
`binding_via_interface_knot.py`.

## What was wrong

T1 read the convention-D Markov trace of the interleaved word. T2 and T3 read
per-generator values under normalized Plancherel weights, on a word regrouped by
generator. Plancherel weights do not give a Markov trace, and regrouping changes
the element of the Hecke algebra.

## How the trace is shared

Let `W` be the atom word: `A` nucleon blocks joined by `A - 1` bond letters. By
`QOU.Mass.AtomTraceFactorisation.tr_atomWord` (no sorry, any commutative ring),

    tr(W) = ∏_bonds (z + d_e) · tr(w_p)^Z · tr(w_n)^N.

The trace therefore factors over blocks and bonds. Inside a block it does not
factor further in a determined way:

1. **It is not a product of functions of the letters on each generator.** The words
   `(σ₀σ₁⁻¹)³` and `σ₀³σ₁⁻³` have the same letters on σ₀ and the same letters on σ₁,
   and their traces differ by `-(2h²+1)(z²-hz-1)`
   (`tr_borromean_core_interleaved_sub_grouped`), which is nonzero at
   `z = q³/(q²+1)` for real `q > 0`.
2. **The trace of the letters on σ₀ is not a function of the block element.**
   `σ₀σ₁σ₀ = σ₁σ₀σ₁`, and the letters on σ₀ are `σ₀²` on one side and `σ₀` on the
   other, with traces `1 + hz` and `z`.
3. **A split is a choice.** For a block trace `v` and any `t`, the pair
   `(v^t, v^(1-t))` has product `v`. The pair of a block factor with a bond then
   contributes `Li(v^t) + Li(v^(1-t)) - Li(v^t f) - Li(v^(1-t) f)` to T3, which
   depends on `t`. The square-root split used in
   `load_interleaved_convention_d_factors` is `t = 1/2`.

So the units are the blocks, each with factor `tr(w_p)` or `tr(w_n)`, and the
bonds, each with factor `z + d_e` (1 in the free word).

**What this does not derive.** The tower itself (the functional `Li_2^q` applied to
each unit and to each pair, and the pair weight `z²`) is the model stated in
`ident:mass-endomorphism-tower`.

## Before and after (MeV)

`binding_block_multiplicative.py`, `B_MeV_with_T3`. The measured column is for
comparison; nothing is fitted to it.

| Nuclide | Before | After | Measured |
|---|---|---|---|
| D | 3.047 | 1.093 | 2.225 |
| T | 7.561 | 2.779 | 8.482 |
| 3He | 7.552 | 2.485 | 7.718 |
| 4He | 14.046 | 4.758 | 28.296 |
| 6Li | 32.895 | 10.791 | 31.994 |
| 7Li | 45.304 | 14.926 | 39.245 |
| 9Be | 75.825 | 24.566 | 58.165 |
| 10B | 93.883 | 29.992 | 64.751 |
| 12C | 135.990 | 43.136 | 92.162 |
| 14N | 185.834 | 58.637 | 104.660 |
| 16O | 243.415 | 76.494 | 127.619 |
| 20Ne | 381.788 | 119.280 | 160.645 |
| 24Mg | 551.106 | 171.493 | 198.257 |
| 28Si | 751.371 | 233.132 | 236.537 |
| 40Ca | 1537.842 | 474.610 | 342.052 |
| 56Fe | 3022.320 | 933.088 | 492.254 |

The light nuclei move away from the measured values and the heavy ones move
closer. T3 still grows like A².

`binding_via_interface_knot.py`, `B_MeV_with_t3`: D 1.804 → 0.536, T 4.125 → 1.343,
3He 4.037 → 1.138.

## Found on the way, not changed

The two scripts evaluate different functionals on the same units.
`ident:mass-endomorphism-tower` states the tower with `-Li_2^q(-V)`, which
`binding_via_interface_knot.py` evaluates. `binding_block_multiplicative.py`
evaluates `+Li_2^q(+V)`. That is why the deuteron is 0.536 in one and 1.093 in the
other.

## Literature

The disjoint-block and single-bond laws are the defining property of the Ocneanu
trace: V. F. R. Jones, *Hecke algebra representations of braid groups and link
polynomials*, Ann. of Math. 126 (1987), 335–388,
https://doi.org/10.2307/1971403.
