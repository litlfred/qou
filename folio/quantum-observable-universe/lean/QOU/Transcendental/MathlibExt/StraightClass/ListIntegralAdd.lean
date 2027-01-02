import QOU.Transcendental.MathlibExt.StraightClass.ListIntegralOfFn

/-!
# The class of an invariant form given by straight simplices, step 2 of 11: `listIntegral_add`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.SmoothForms.listIntegral_add`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open OrderedClique Set TopologicalSpace

open scoped ContDiff

variable {E E' : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] {V : Opens E'}

/-- The integral over a straight simplex is additive in the form. -/
theorem listIntegral_add (hU : Convex ℝ (U : Set E)) (q : ℕ) (η ζ : smoothForms ℝ U q) (l : List U) :
    listIntegral hU q (η + ζ) l = listIntegral hU q η l + listIntegral hU q ζ l := by
  unfold listIntegral
  split_ifs
  · exact map_add _ _ _
  · exact (add_zero 0).symm

end MathlibExt.SmoothForms
