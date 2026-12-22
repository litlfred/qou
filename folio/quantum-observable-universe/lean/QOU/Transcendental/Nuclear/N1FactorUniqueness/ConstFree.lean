import QOU.Transcendental.Nuclear.N1FactorUniqueness

/-!
# `N1FactorUniqueness`, step 2 of 8: `const_free`

Split from `QOU.Transcendental.Nuclear.N1FactorUniqueness` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 const_free
-/

namespace QOU.QBeta.N1FactorUniqueness

open Real

/-- **The constant is FREE.**  For *every* `K`, re-centring by `δ/2` gives a
bar-invariant factor.  So conditions (i)–(iii) leave `K` unconstrained — a
proved negative, not an unfound constraint. -/
theorem const_free (δ K : ℝ) : BarInvariant δ (δ / 2) K := by
  intro a
  unfold candidate barPhase
  have : δ - a - δ / 2 = -(a - δ / 2) := by ring
  rw [this, Real.cos_neg]

end QOU.QBeta.N1FactorUniqueness
