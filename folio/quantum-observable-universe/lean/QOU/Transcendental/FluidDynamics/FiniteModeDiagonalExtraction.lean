import QOU.Transcendental.FluidDynamics.FiniteModeDiagonalExtraction.Pointwise
import QOU.Transcendental.FluidDynamics.FiniteModeDiagonalExtraction.Uniform

/-!
# Finite-mode diagonal extraction

This module proves the **finite-mode (truncated)** compactness step used in Steps 3–4 of the
`q`-Aubin–Lions conjecture (`conj:q-aubin-lions`): for each fixed truncation level `N` the
truncated solutions form a precompact family, and one diagonal subsequence makes every
truncation converge at once.

It is **not** the conjecture. The conjecture asks for compactness of the untruncated
solutions, with bounds that do not depend on `N`; that stays open. Here every bound may depend
on `N`, and nothing is said about the limit `N → ∞`.

* `finite_mode_diagonal_extraction`: a sequence `u k N` in proper metric spaces `E N`, bounded
  for each fixed `N`, has one strictly increasing `φ` such that `k ↦ u (φ k) N` converges for
  every `N`. Proof: the product over `N` of the closed balls is compact (Tychonoff) and first
  countable (countable product of metric spaces), so it is sequentially compact.
* `finite_mode_diagonal_extraction_uniform`: the same with each `u k N` a function of time on
  `[0, T]`, uniformly bounded and equi-Lipschitz for each fixed `N` (with constants depending
  on `N`). Then one `φ` gives uniform convergence on `[0, T]` for every `N`. Proof: for each
  `N` the family is precompact in the bounded continuous functions on `[0, T]` by
  Arzelà–Ascoli; the countable product of these compact closures is compact and first
  countable.

The examples in each file show that the hypotheses are satisfied by a sequence that does not
converge, `(-1)^k`, so the extraction is not vacuous.
-/
