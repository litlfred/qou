import QOU.Transcendental.MathlibExt.InvariantClass.MemInvariantsComap

/-!
# The class of an invariant form in group cohomology, step 2 of 6: `invariantFormsComplex_d`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClass`.

Archimedean step: T3 `SmoothForms.SmoothAction.invariantFormsComplex_d`
-/

namespace MathlibExt.SmoothForms.SmoothAction

open Set TopologicalSpace CategoryTheory HomologicalComplex

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

theorem invariantFormsComplex_d (η : (A.formsρ σ n).invariants) :
    (((A.invariantFormsComplex σ).d n (n + 1)).hom η).1 = d η.1 := by
  change ((A.formsComplex σ).d n (n + 1)).hom.toLinearMap η.1 = _
  rw [A.formsComplex_d]
  rfl

end MathlibExt.SmoothForms.SmoothAction
