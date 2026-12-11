import QOU.BringsSurface.AtomWordCutTrace

/-!
# The trace-built chart factorises over chain cuts

Pure algebra; no measured value. Owner, 2026-12-07: locality is built into the categorical
structure. This file makes that precise for the chart of the colour–fidelity tower.

On any braided Markov tower (`MarkovTrace` with `BraidedTower`: far commutativity, the braid
relation and the Markov property, i.e. the partial trace given by rigidity), the cut laws
`chain_tr` and `chain_paired_tr` (`QOU/BringsSurface/AtomWordCutTrace.lean`) say that the trace
and the paired trace of a chain `x = a₀ ⋯ a_{n−1}`, cut at increasing generator levels, are the
products of the piece traces. So the paired-to-squared ratio

  `R(x) = tr(x′x) / tr(x)²`

is the product of the piece ratios (`chart_chain`), stated division-free: if
`r_k · tr(a_k)² = tr(a′_k a_k)` for each piece, then `(∏ r_k) · tr(x)² = tr(x′x)`.

With the strand normalisation `R̂ = cᴺ · R` (`c = [k+1]` for colour `k`, `N` the strand count),
pieces glued along one shared strand per interface have `Σ N_k = N + (n − 1)`, so
`∏ R̂_k = c^{n−1} · R̂(x)`: one factor `c` per interface (`chart_chain_normalised`).

This replaces the named hypothesis "the chain closes to a connected sum" of
`ChainChartRecursion.lean` for any trace-built chart on a braided Markov tower. For colour 1 the
Hecke colimit trace is such a tower (`HeckeColimitFamilyTrace.disjointBlock_ocneanuMarkovTraceAt`).
For colour `k ≥ 2` it needs the `k`-cabled trace to be a braided Markov tower, which is not
proved here. The centre-averaged chart `E_Z` is not a trace of the word, which is why it is only
sub-multiplicative (ledger M5).
-/

namespace QOU.MassTheory.MTower.ChainChartFactorisation

open QOU.Brings.AtomWordCut QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace QOU.MathlibExt.HeckeSandwichReduces Finset

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A) [BraidedTower T]

/-- **The chart of a chain is the product of the piece charts** (division-free form). -/
theorem chart_chain (c : ℕ → ℕ) (hc : Monotone c) (a a' : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) (hhigh : ∀ k, a k ∈ shifted T (c k))
    (hlow' : ∀ k, a' k ∈ T.H (c (k + 1))) (hhigh' : ∀ k, a' k ∈ shifted T (c k))
    (r : ℕ → R) (hr : ∀ k, r k * T.tr (a k) ^ 2 = T.tr (a' k * a k)) (n : ℕ) :
    (∏ k ∈ range n, r k) * T.tr (chain a n) ^ 2 = T.tr (rchain a' n * chain a n) := by
  rw [chain_tr T c hc a hlow hhigh n, chain_paired_tr T c hc a a' hlow hhigh hlow' hhigh' n,
    ← prod_pow, ← prod_mul_distrib]
  exact prod_congr rfl fun k _ => hr k

/-- **One factor `c` per interface.** With piece charts `R̂_k = c^{N_k} r_k` and
`Σ N_k = N + (n − 1)`, the product of the normalised piece charts is `c^{n−1}` times the
normalised chart `cᴺ · tr(x′x)/tr(x)²` of the chain (division-free form). -/
theorem chart_chain_normalised (c : ℕ → ℕ) (hc : Monotone c) (a a' : ℕ → A)
    (hlow : ∀ k, a k ∈ T.H (c (k + 1))) (hhigh : ∀ k, a k ∈ shifted T (c k))
    (hlow' : ∀ k, a' k ∈ T.H (c (k + 1))) (hhigh' : ∀ k, a' k ∈ shifted T (c k))
    (r : ℕ → R) (hr : ∀ k, r k * T.tr (a k) ^ 2 = T.tr (a' k * a k))
    (κ : R) (m : ℕ → ℕ) (n N : ℕ) (hN : ∑ k ∈ range n, m k = N + (n - 1)) :
    (∏ k ∈ range n, (κ ^ m k * r k)) * T.tr (chain a n) ^ 2 =
      κ ^ (n - 1) * (κ ^ N * T.tr (rchain a' n * chain a n)) := by
  rw [prod_mul_distrib, prod_pow_eq_pow_sum, hN, mul_assoc,
    chart_chain T c hc a a' hlow hhigh hlow' hhigh' r hr n]
  ring

end QOU.MassTheory.MTower.ChainChartFactorisation
