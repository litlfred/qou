import QOU.Transcendental.MathlibExt.StraightComparison.ConeOpSelf

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 4 of 12: `listIntegral_zero_form`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.listIntegral_zero_form`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}

/-- The integral of the zero form. -/
theorem listIntegral_zero_form (hU : Convex ℝ (U : Set E)) (q : ℕ) (l : List U) :
    listIntegral hU q (0 : smoothForms ℝ U q) l = 0 := by
  unfold listIntegral
  split_ifs
  · exact map_zero _
  · rfl

end MathlibExt.SmoothForms
