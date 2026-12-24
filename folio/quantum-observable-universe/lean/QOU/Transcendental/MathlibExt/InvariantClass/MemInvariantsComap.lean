import QOU.Transcendental.MathlibExt.CutoffExistence
import QOU.Transcendental.MathlibExt.HomogeneousForms

/-!
# The class of an invariant form in group cohomology, step 1 of 6: `mem_invariants_comap`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClass`.

Archimedean step: T3 `SmoothForms.SmoothAction.mem_invariants_comap`
-/

namespace MathlibExt.SmoothForms.SmoothAction

open Set TopologicalSpace CategoryTheory HomologicalComplex

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

/-- The complex of forms invariant under the group, whose cohomology is that of the group. -/
noncomputable abbrev invariantFormsComplex : CochainComplex (ModuleCat ℝ) ℕ :=
  groupCohomology.invariantsComplex (A.formsComplex σ)

theorem mem_invariants_comap {η : smoothForms F U n} (hη : η ∈ (A.formsρ σ n).invariants) :
    η ∈ ((A.comap f).formsρ (σ.comp f) n).invariants := fun g =>
  (A.formsρ_comap σ f g η).trans (hη (f g))

end MathlibExt.SmoothForms.SmoothAction
