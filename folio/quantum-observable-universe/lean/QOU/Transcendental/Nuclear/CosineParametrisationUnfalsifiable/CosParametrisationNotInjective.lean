import QOU.Transcendental.Nuclear.CosineParametrisationUnfalsifiable.CkResidualDominatesCosDeparture
import Mathlib.Analysis.Complex.Trigonometric

/-!
# `CosineParametrisationUnfalsifiable`, step 3 of 3: `cos_parametrisation_not_injective`

Split from `QOU.Transcendental.Nuclear.CosineParametrisationUnfalsifiable` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_parametrisation_not_injective
-/

set_option autoImplicit false


namespace QOU.QBeta

open Real


/-- **The cosine parametrisation is 2-to-1.** Because `cos` is even, the two
Markov parameters `z₁ ≠ z₂` symmetric about `1 + u/h` give the *same* N=1
correction. The exact correction is affine in `z` (`traceDelta_cross_mul`) hence
injective, so passing to the cosine discards a distinction the underlying object
makes — the algebraic form of the branch ambiguity the corpus met as a
"square-root branch point 0.062 % above q₀". -/
theorem cos_parametrisation_not_injective {h u θ₀ : ℝ} (hh : h ≠ 0) (hθ : θ₀ ≠ 0) :
    (1 + 2 * (u / 2 + θ₀) / h) ≠ (1 + 2 * (u / 2 - θ₀) / h) ∧
      Real.cos ((1 + 2 * (u / 2 + θ₀) / h - 1) * h / 2 - u / 2)
        = Real.cos ((1 + 2 * (u / 2 - θ₀) / h - 1) * h / 2 - u / 2) := by
  constructor
  · intro hEq
    have : 2 * (u / 2 + θ₀) / h = 2 * (u / 2 - θ₀) / h := by linarith [hEq]
    have h4 : 2 * (u / 2 + θ₀) = 2 * (u / 2 - θ₀) := by
      field_simp at this; linarith
    exact hθ (by linarith)
  · have e₁ : (1 + 2 * (u / 2 + θ₀) / h - 1) * h / 2 - u / 2 = θ₀ := by
      field_simp; ring
    have e₂ : (1 + 2 * (u / 2 - θ₀) / h - 1) * h / 2 - u / 2 = -θ₀ := by
      field_simp; ring
    rw [e₁, e₂, Real.cos_neg]


end QOU.QBeta
