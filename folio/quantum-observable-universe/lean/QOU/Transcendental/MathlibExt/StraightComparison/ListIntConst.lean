import QOU.Transcendental.MathlibExt.StraightComparison.ListIntCompOp

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 9 of 12: `listInt_const`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.listInt_const`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms CategoryTheory groupCohomology

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) (σ : Γ →* (ℝ →L[ℝ] ℝ))

/-- The value of a constant function. -/
theorem listInt_const (hU : Convex ℝ (U : Set E)) (p : U) (y : ℝ) :
    (listInt hU 0 [p] : (A.formsComplex σ).X 0 →ₗ[ℝ] ℝ) ((A.constHom σ).hom y) = y := by
  have h : listInt hU 0 [p] (const U y) = y := by
    rw [listInt_apply]
    unfold listIntegral
    refine (dif_pos (by simp)).trans ?_
    change (const U y).1 p ![] = y
    rw [const_apply _ p.2, ContinuousAlternatingMap.constOfIsEmpty_apply]
  exact h

end MathlibExt.SmoothForms
