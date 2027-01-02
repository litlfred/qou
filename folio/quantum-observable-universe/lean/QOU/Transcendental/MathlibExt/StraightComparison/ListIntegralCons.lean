import MathlibExt.BaseChangeCycles
import MathlibExt.ConfigurationBar
import MathlibExt.ResolutionCocycle
import QOU.Transcendental.MathlibExt.BlochWignerRegulator

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 1 of 12: `listIntegral_cons`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.listIntegral_cons`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}

/-- The integral over a simplex is the integral of the cone operator over the opposite face. -/
theorem listIntegral_cons (hU : Convex ℝ (U : Set E)) (q : ℕ) (η : smoothForms ℝ U (q + 1)) (a : U) (l : List U) :
    listIntegral hU (q + 1) η (a :: l) = listIntegral hU q (coneOp hU a η) l := by
  unfold listIntegral
  by_cases h : l.length = q + 1
  · rw [dif_pos h, dif_pos (by rw [List.length_cons, h])]
    rfl
  · rw [dif_neg h, dif_neg (by rw [List.length_cons]; omega)]

end MathlibExt.SmoothForms
