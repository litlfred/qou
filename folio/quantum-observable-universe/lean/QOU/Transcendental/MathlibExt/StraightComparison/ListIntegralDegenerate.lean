import QOU.Transcendental.MathlibExt.StraightComparison.ListIntegralZeroForm

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 5 of 12: `listIntegral_degenerate`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.listIntegral_degenerate`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}

/-- The integral over a straight simplex with two equal neighbouring vertices is zero. -/
theorem listIntegral_degenerate (hU : Convex ℝ (U : Set E)) : ∀ (l₁ : List U) (a : U) (l₂ : List U) (q : ℕ)
    (η : smoothForms ℝ U q), listIntegral hU q η (l₁ ++ a :: a :: l₂) = 0
  | [], a, l₂, 0, η => dif_neg (by simp)
  | [], a, l₂, 1, η => by
    rw [List.nil_append, listIntegral_cons]
    unfold listIntegral
    split_ifs
    · change (coneOp hU a η).1 a _ = 0
      rw [coneOp_self]
      rfl
    · rfl
  | [], a, l₂, q + 2, η => by
    rw [List.nil_append, listIntegral_cons, listIntegral_cons, coneOp_coneOp, listIntegral_zero_form]
  | b :: l₁, a, l₂, 0, η => dif_neg (by simp)
  | b :: l₁, a, l₂, q + 1, η => by
    rw [List.cons_append, listIntegral_cons, listIntegral_degenerate hU l₁ a l₂ q]

end MathlibExt.SmoothForms
