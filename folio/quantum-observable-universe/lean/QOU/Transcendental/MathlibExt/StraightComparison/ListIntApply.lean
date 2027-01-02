import QOU.Transcendental.MathlibExt.StraightComparison.ListIntegralDegenerate

/-!
# Integrals over straight simplices and invariant forms in group cohomology, step 6 of 12: `listInt_apply`

The overview is in `QOU.Transcendental.MathlibExt.StraightComparison`.

Archimedean step: T3 `MathlibExt.SmoothForms.listInt_apply`
-/

set_option autoImplicit false

namespace MathlibExt.SmoothForms

open TopologicalSpace OrderedClique Set ManifoldForms CategoryTheory groupCohomology

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] {U : Opens E}
  (A : SmoothAction Γ U) (σ : Γ →* (ℝ →L[ℝ] ℝ))

/-- The cone operators with a fixed vertex are a contraction of the de Rham complex. -/
noncomputable def formsContraction (hU : Convex ℝ (U : Set E)) (p : U) : Contraction (A.formsComplex σ) where
  op i := (coneOp hU p : smoothForms ℝ U (i + 1) →ₗ[ℝ] smoothForms ℝ U i)
  d_op i z hz := by
    rw [A.formsComplex_d] at hz ⊢
    have h := d_coneOp_add hU p (show smoothForms ℝ U (i + 1) from z)
    have hz' : d (show smoothForms ℝ U (i + 1) from z) = 0 := hz
    rw [hz', map_zero, add_zero] at h
    exact h
  op_op i z := coneOp_coneOp hU p (show smoothForms ℝ U (i + 2) from z)

/-- The integral over a straight simplex as a linear form. -/
noncomputable def listInt (hU : Convex ℝ (U : Set E)) (q : ℕ) (l : List U) : smoothForms ℝ U q →ₗ[ℝ] ℝ :=
  if h : l.length = q + 1 then simplexIntegral hU q (fun i => l.get (i.cast h.symm)) else 0

/-- The integral as a linear map. -/
theorem listInt_apply (hU : Convex ℝ (U : Set E)) (q : ℕ) (l : List U) (η : smoothForms ℝ U q) :
    listInt hU q l η = listIntegral hU q η l := by
  unfold listInt listIntegral
  split_ifs <;> rfl

end MathlibExt.SmoothForms
