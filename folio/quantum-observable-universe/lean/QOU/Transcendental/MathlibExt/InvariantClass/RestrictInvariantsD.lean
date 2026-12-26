import QOU.Transcendental.MathlibExt.InvariantClass.InvariantFormsComplexD

/-!
# The class of an invariant form in group cohomology, step 3 of 6: `restrictInvariants_d`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClass`.

Archimedean step: T3 `SmoothForms.SmoothAction.restrictInvariants_d`
-/

namespace MathlibExt.SmoothForms.SmoothAction

open Set TopologicalSpace CategoryTheory HomologicalComplex

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

variable (hcl : ∀ η ∈ (A.formsρ σ n).invariants, d η = 0)

/-- The complex of forms invariant under `Γ`, for the action through `f : Γ → G`. -/
noncomputable abbrev restrictedComplex : CochainComplex (ModuleCat ℝ) ℕ :=
  (A.comap f).invariantFormsComplex (σ.comp f)

/-- The inclusion of the `G`-invariant forms into the `Γ`-invariant forms. -/
noncomputable def restrictInvariants (n : ℕ) :
    ModuleCat.of ℝ (A.formsρ σ n).invariants ⟶
      (A.restrictedComplex σ f).X n :=
  ModuleCat.ofHom (LinearMap.codRestrict ((A.comap f).formsρ (σ.comp f) n).invariants
    (A.formsρ σ n).invariants.subtype fun η => A.mem_invariants_comap σ f η.2)

include hcl in
theorem restrictInvariants_d :
    A.restrictInvariants σ f n ≫ (A.restrictedComplex σ f).d n (n + 1) = 0 :=
  ModuleCat.hom_ext (LinearMap.ext fun η => Subtype.ext
    (((A.comap f).invariantFormsComplex_d (σ.comp f) _).trans (hcl η.1 η.2)))

end MathlibExt.SmoothForms.SmoothAction
