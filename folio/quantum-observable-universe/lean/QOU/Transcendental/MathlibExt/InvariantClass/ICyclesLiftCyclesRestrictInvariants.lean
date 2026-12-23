import QOU.Transcendental.MathlibExt.InvariantClass.RestrictInvariantsD

/-!
# The class of an invariant form in group cohomology, step 4 of 6: `iCycles_liftCycles_restrictInvariants`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClass`.

Archimedean step: T3 `SmoothForms.SmoothAction.iCycles_liftCycles_restrictInvariants`
-/

namespace MathlibExt.SmoothForms.SmoothAction

open Set TopologicalSpace CategoryTheory HomologicalComplex

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

variable (hcl : ∀ η ∈ (A.formsρ σ n).invariants, d η = 0)

/-- The class of a closed `G`-invariant form in the cohomology of the `Γ`-invariant forms. -/
noncomputable def invariantClass : (A.formsρ σ n).invariants →ₗ[ℝ]
    (A.restrictedComplex σ f).homology n :=
  ((A.restrictedComplex σ f).liftCycles (A.restrictInvariants σ f n) (n + 1) (by simp)
    (A.restrictInvariants_d σ f hcl) ≫ (A.restrictedComplex σ f).homologyπ n).hom

theorem iCycles_liftCycles_restrictInvariants (η : (A.formsρ σ n).invariants) :
    (A.restrictedComplex σ f).iCycles n ((A.restrictedComplex σ f).liftCycles (A.restrictInvariants σ f n) (n + 1) (by simp)
      (A.restrictInvariants_d σ f hcl) η) = A.restrictInvariants σ f n η :=
  LinearMap.congr_fun (congrArg ModuleCat.Hom.hom
    ((A.restrictedComplex σ f).liftCycles_i (A.restrictInvariants σ f n) (n + 1) (by simp)
      (A.restrictInvariants_d σ f hcl))) η

end MathlibExt.SmoothForms.SmoothAction
