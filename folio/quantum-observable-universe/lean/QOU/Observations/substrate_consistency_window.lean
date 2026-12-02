import Mathlib.Algebra.Order.Ring.Defs

/-!
# QOU.Observations.substrate_consistency_window

**Canonical declaration** for content block
[`prop:aether-consistency-window`](../../../quantum-observable-universe/observations/substrate-consistency-window.md): *Overdetermination of the substrate parameter*.

Stated over any ordered commutative ring `[CommRing R] [PartialOrder R] [IsOrderedAddMonoid R]`
(`0` `ℝ` imports).
-/

namespace QOU.Observations

variable {R : Type*} [CommRing R] [PartialOrder R] [IsOrderedAddMonoid R]

/-- Abstract context for the `aether_consistency_window` claim over an ordered commutative ring `R`. -/
class SubstrateConsistencyWindowContext (R : Type*) [CommRing R] [PartialOrder R]
    [IsOrderedAddMonoid R] where
  /-- The categorical object / monoidal structure. -/
  CategoricalObj : Type
  /-- Number of independent measurement classes. -/
  n_classes : ℕ
  /-- Per-class lower bound `q_lo k` on `q`. -/
  q_lo : ℕ → R
  /-- Per-class upper bound `q_hi k` on `q`. -/
  q_hi : ℕ → R
  /-- The unique substrate parameter `q*`. -/
  q_star : R
  /-- Half-width of the measurement window for class `k`. -/
  epsilon : ℕ → R

/-- The hypotheses carried by the Substrate Consistency Window Conjecture. -/
class SubstrateConsistencyWindowConjecture (ctx : SubstrateConsistencyWindowContext R) : Prop where
  /-- Half-width is non-negative. -/
  epsilon_nonneg : ∀ k : ℕ, 0 ≤ ctx.epsilon k
  /-- The lower bound is `q* - epsilon k`. -/
  q_lo_def : ∀ k : ℕ, ctx.q_lo k = ctx.q_star - ctx.epsilon k
  /-- The upper bound is `q* + epsilon k`. -/
  q_hi_def : ∀ k : ℕ, ctx.q_hi k = ctx.q_star + ctx.epsilon k

/-- **Content statement** (from manuscript):

The QOU framework has **one free parameter**: the substrate
parameter $q$.  Every observable quantity --- masses, couplings,
decay rates, causal structure --- is a function of $q$ alone.
The parameter is **overdetermined**: independent classes of
measurements each fix $q$ to a narrow range, and these ranges
overlap.

The Lean encoding below derives the bracket inequalities from the hypothesis class. -/
-- Ref: [leitner2026] quantum-observable-universe/observations/substrate-consistency-window.ts
theorem aether_consistency_window (ctx : SubstrateConsistencyWindowContext R)
    [hc : SubstrateConsistencyWindowConjecture ctx] :
    ∀ k : ℕ, k < ctx.n_classes →
      ctx.q_lo k ≤ ctx.q_star ∧ ctx.q_star ≤ ctx.q_hi k := by
  intro k _hk
  rw [hc.q_lo_def k, hc.q_hi_def k]
  exact ⟨sub_le_self ctx.q_star (hc.epsilon_nonneg k),
    le_add_of_nonneg_right (hc.epsilon_nonneg k)⟩

@[deprecated (since := "2026-11-27")] alias substrate_consistency_window := aether_consistency_window

end QOU.Observations
