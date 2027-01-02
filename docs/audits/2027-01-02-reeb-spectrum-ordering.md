# An ordering of the Reeb spectrum for the infinite explicit formula (definition proposal, 2027-01-02)

Context: #22931 leaves the ordered infinite form of conj:explicit-formula (`QExplicitFormulaSeqQ`)
open, for lack of an ordering of the Reeb spectrum. The coordinator asked for a proposal, on a branch
only. The Riemann hypothesis stays open.

## Literature first

- Function fields (Weil 1948; Rosen 2002, ch. 5): the zeros of ζ_C(s) = Z(Q^{-s}) come in vertical
  lattices ρ_i + 2πik/log Q. The explicit formula in s is summed symmetrically in k. With the
  classical weights 1/ρ these sums converge to the sawtooth that produces the jumps of the counting
  function. The weights decay like 1/|k|.
- cor:spectral-half-line on main: α_i = q^{ρ_i} (the Reeb identification hypothesis) fixes ρ_i
  only modulo 2πi/log q.

## Proposal

Spec(ξ_q) := { ρ_i + 2πik/log q : i = 1..2g, k ∈ ℤ }, ordered by symmetric truncation
|k| ≤ K. The identification α = q^ρ is compatible with this lattice but does not force it: the finite
reading with one logarithm per eigenvalue (cor:spectral-half-line) is the other choice. In the
classical case the lattice is forced because Z(Q^{-s}) is periodic in s. Symmetric truncation is the
order the classical function-field formula uses.

## What it does to the q-form (Lean `QOU/Audit/ReebSpectrumOrdering.lean`, standard axioms)

- `cpow_shift`, `qInt_shift`: q^{ρ + 2πik/log q} = q^ρ, so [ρ]_q is the same on every point of a
  lattice. The q-weight does not decay in k.
- `xpow_shift`, `layer_eq`: the terms of level k are A(X)·e^{2πikt}, with t = log X / log q and
  A(X) = Σ_i X^{ρ_i}/[ρ_i]_q.
- `not_tendsto_layers`: at every X > 1 with A(X) ≠ 0 the symmetric partial sums diverge. The
  increments are 2A cos(2πKt), and cos(nθ) never tends to 0 (`not_tendsto_cos_zero`).
- `norm_term_shift`, `not_tendsto_any_order` (suggested by the second reader): every lattice point
  of ρ gives a term of the same size. So for any enumeration ℕ → spectrum that meets the lattice of
  one ρ with X^ρ/[ρ]_q ≠ 0 infinitely often, and any constant C, the partial sums
  C − Σ_{n<N} X^{spec n}/[spec n]_q diverge. This is the shape of `partialSideQ` in
  `QExplicitFormulaSeqQ`, with C = X − ln_q(2πΩ_q). The link is by reading the definition, not a
  Lean theorem, because the block's Lean sibling is not a built module. Trivial zeros interleaved
  in the enumeration converge absolutely, but the theorem as stated needs all terms in one sum; the
  argument goes through because the terms still do not tend to 0.

## Verdict

If the spectrum is the lattice of all logarithms, the ordered infinite q-form (weights 1/[ρ]_q)
diverges in every ordering, because its terms do not tend to 0. This needs only one ρ with
X^ρ/[ρ]_q ≠ 0. `not_tendsto_layers` is the grouped version. Another ordering is therefore no way out.
What remains is either the finite spectrum, with one logarithm per eigenvalue (and then the finite
forms fail by #22931), or the classical weights 1/ρ, which is Weil's theorem. This branch carries a
definition proposal and theorems about it, and no page changes. No measured values.
