import QOU.Transcendental.MathlibExt.StraightComparison.PathListInt

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 8 of 12: `listInt_comp_op`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.listInt_comp_op`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms CategoryTheory groupCohomology

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) (σ : Γ →* (ℝ →L[ℝ] ℝ))

/-- The value at the base point after the cone operator is zero. -/
theorem listInt_comp_op (hU : Convex ℝ (U : Set E)) (p : U) :
    (listInt hU 0 [p] : (A.formsComplex σ).X 0 →ₗ[ℝ] ℝ) ∘ₗ (formsContraction A σ hU p).op 0 = 0 := by
  refine LinearMap.ext fun η => ?_
  have h : listInt hU 0 [p] (coneOp hU p (show smoothForms ℝ U 1 from η)) = 0 := by
    rw [listInt_apply, ← listIntegral_cons]
    exact listIntegral_degenerate hU [] p [] 1 _
  exact h

end MathlibExt.SmoothForms
