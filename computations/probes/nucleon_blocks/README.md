# Nucleon blocks: split a bond or nucleus word into exact blocks

Bean `qou-brng`, follow-up to PR #11467. `nucleon_blocks.py` is the library and `nucleon_blocks_bench.py` runs the self-test, writes the exact cache and measures the speedup.

## The two levels of blocks

1. **Two-row λ.** A word in H_N (N = 3A) acts on each two-row Specht module S^λ. Under convention D only two-row λ carry weight. The matrices are taken in Young's *rational* seminormal (GT) form, with entries in Q(q) and no square roots. This form is a diagonal conjugate of the corpus orthogonal form. Every diagonal entry, block trace, reading-3 level character and characteristic polynomial is therefore the same as in the corpus (checks C1–C3).
2. **Nucleon types.** The GT chain passes H_3, H_6, …, so S^λ splits over milestone shapes G = (λ^(3), λ^(6), …). Inside one G it is a tensor product of A local skew modules of the nucleons' H_3, each of dimension at most 3. Every local module is multiplicity-free: **p3** (1-dim, spin 3/2) and/or **p21** (2-dim, spin 1/2). The type **p111 never occurs**, because a two-row λ has no vertical 3-strip. The exact local intertwiners P (66 skew modules cover A ≤ 5) give the nucleon-adapted basis labelled (G, μ, t).

## Duality (Hecke ↔ U_q(sl2))

λ ↔ spin j = (λ₁ − λ₂)/2, p3 ↔ 3/2, p21 ↔ 1/2. The multiplicity m(λ; μ) of a nucleon block μ = (μ₁, …, μ_A) is the number of Clebsch–Gordan coupling paths 0 → j₁ → … → j_A = j. This is the U_q side, and it equals the Hecke milestone count for every λ and μ with A ≤ 5 (check S3). The block itself, the Kronecker product X_μ = ⊗ ρ_{μ_a}(x_a), lives on the Hecke side and has size ≤ 2^A. So for any nucleus word x:

    charpoly_λ(x) = ∏_μ charpoly(X_μ)^{m(λ;μ)},   p_k(X_μ) = ∏_a p_k(ρ_{μ_a}(x_a)).

This is exact in Q(q) (check X1). For the γγ nucleon word, tr ρ_{p21}(V^k) = C_k(−1 − h²) (Chebyshev, check X2). This agrees with Lean PR #11622.

The local projectors are polynomials in one separating central element, the full twist Δ² of H_3. This matches `interpolation_idempotent` and the charpoly factorisation in `QOU/Nuclear/BlockSimilarityInvariants.lean` (PR #11644). That PR also has the closed-form separating eigenvalues in `TwoRowSpinDuality.lean`.

Bond words are not block diagonal in μ. `bond_diagonal_blocks` returns their diagonal blocks K_{μμ}, which are all that a trace of xK sees: tr_λ(xK) = Σ_μ tr(X_μ K_{μμ}) (check C3; `QOU/Nuclear/ConfinementBlockDecomposition.lean`).

## Picking blocks for compute

| You want | Call |
|---|---|
| Matrix of any word on S^λ, exact or at q₀ | `sparse_word_gt(F, lam, letters(F, word))` |
| The nucleon prefix x on S^λ (GT columns), from cached local blocks | `prefix_columns_from_blocks(F, lam, A, per_nucleon_words)` |
| Nucleon blocks of a nucleus word: μ, multiplicity, block matrix, charpoly, trace, det, power traces | `nucleus_invariants(F, per_nucleon_words, lams, want_matrix=True)` |
| λ-level charpoly from the blocks | `lambda_charpoly_from_blocks(F, blocks)` |
| Diagonal nucleon blocks of a bond word | `bond_diagonal_blocks(F, TwoRowBlock(F, lam, A), K_cols)` |
| Invariants of any block | `invariants(F, M)` |

`F = field("exact")` gives Q(q) and `F = field("q0")` gives the proton pin, read from `computations/y-lambda-at-q0.witness.json`, at 40 dps.

`nucleon-block-cache.json` holds the exact data: nucleon irreps of σ₀, σ₁ and of V(0)³ with their charpolys, every local skew module (rows, generators, P, P⁻¹), the multiplicity table for A ≤ 5, and the exact block charpolys of the γγ prefix for A = 3, 4, 5.

Nothing is fitted, AME is not read, and no selection is made.

## Spectral coordinates and cluster fusion (PR #11673)

- `spectral_variety.py`: the block-trace formula tr_λ(x^k) = Σ_S M(j,|S|) ∏ P_k(c_a, d_a) ∏ u_a^k, its ⌊A/2⌋ linear relations per k, and the relation ideal. The coordinate ring is Q(q)[e_1..e_A]. The Lean file is `QOU/Nuclear/NucleonSpectralVariety.lean`, where `trace_jet_relation` proves the relations for every A.
- `cluster_fusion.py`: the two-row characters of a bonded nucleus at any A. The bonded cluster (a few nucleons) is computed once on the sparse GT word and then fused by Clebsch–Gordan with the closed-form characters of the free remainder. This matches the full GT characters at A = 3 and 4 and runs A = 56 in 0.06 s; the largest two-row λ there has a 49-digit dimension. The Markov ratio of a local bond does not depend on the spectator nucleons, because the Markov trace is multiplicative; the individual characters do depend on them.
- QA: `relation_residuals(chars, A)` checks the linear relations that every producer of nucleus-word λ-traces must satisfy. A bond across a junction breaks them.

## Fixed-point word engine (reading 3 at q0)

`sparse_word_gt_fixed(F, lam, word, B=256)` runs the sparse GT word product on Python integers scaled by
2^B instead of mpmath numbers, and returns an a-priori error bound with the result.
`prefix_word_diagonal_fixed(F, lam, P, word)` gives the diagonal of x·K (what reading 3 needs) together with
its bound. `fixed_point_bench.py` checks it against the mpf engine on every two-row λ (witness
`fixed-point-bench.witness.json`):

| A | mpf | fixed | speedup | max diff | error bound |
|---|-----|-------|---------|----------|-------------|
| 4 | 0.83 s | 0.19 s | 4.4× | 2e-41 | 2e-73 |
| 5 | 24.5 s | 3.5 s | 7.1× | 4e-41 | 2e-72 |

The difference sits at the mpf engine's own 40-digit rounding. The fixed-point result is the more accurate
of the two, so it is a precision increase as well as a speedup.

At A = 6 (N = 18, ten two-row λ, largest dimension 13 260), one word costs about 65 s of fixed-point
work over all λ. The prefix costs about 19 s, built once. Peak memory is 2 GB, and every error bound is below
4e-72. The batched call `prefix_word_diagonals_fixed_many` shares prefixes on top of that. Measured
2026-12-05 with the word V1V4V2V5V5V7V8V10V11V13V14V7.

Lean: `cluster_fusion.py`'s fusion rule is the theorem `charB_mul_charB` in `QOU/Nuclear/NucleonSpectralVariety.lean`.
It says the product of two character expansions has the Clebsch–Gordan fusion multiplicities as coefficients.
The rule for single characters is `U_mul_U`.
