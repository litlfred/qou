import QOU.Transcendental.MathlibExt.InvariantClass.ICyclesLiftCyclesRestrictInvariants

/-!
# The class of an invariant form in group cohomology, step 5 of 6: `invariantClass_eq_zero_iff`

The overview is in `QOU.Transcendental.MathlibExt.InvariantClass`.

Archimedean step: T3 `SmoothForms.SmoothAction.invariantClass_eq_zero_iff`
-/

namespace MathlibExt.SmoothForms.SmoothAction

open Set TopologicalSpace CategoryTheory HomologicalComplex

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

variable (hcl : ∀ η ∈ (A.formsρ σ n).invariants, d η = 0)

/-- The class of a `G`-invariant form of positive degree vanishes if and only if the form is the
derivative of a `Γ`-invariant form. -/
theorem invariantClass_eq_zero_iff
    (hcl : ∀ η ∈ (A.formsρ σ (n + 1)).invariants, d η = 0) (η : (A.formsρ σ (n + 1)).invariants) :
    A.invariantClass σ f hcl η = 0 ↔
      ∃ ζ ∈ ((A.comap f).formsρ (σ.comp f) n).invariants, d ζ = η.1 := by
  constructor
  · intro h
    obtain ⟨ζ, hζ⟩ := HomologicalComplex.exists_d_eq (A.restrictedComplex σ f) n (n + 1) (by simp) _ h
    have hζ := hζ.trans (A.iCycles_liftCycles_restrictInvariants σ f hcl η)
    exact ⟨ζ.1, ζ.2, ((A.comap f).invariantFormsComplex_d (σ.comp f) ζ).symm.trans
      (congrArg Subtype.val hζ)⟩
  · rintro ⟨ζ, hζ, h⟩
    refine (congrArg ((A.restrictedComplex σ f).homologyπ (n + 1))
      (iCycles_injective (A.restrictedComplex σ f) (n + 1) ?_)).trans
      (homologyπ_toCycles (A.restrictedComplex σ f) n (n + 1) ⟨ζ, hζ⟩)
    refine (A.iCycles_liftCycles_restrictInvariants σ f hcl η).trans
      (Eq.trans ?_ (iCycles_toCycles (A.restrictedComplex σ f) n (n + 1) _).symm)
    exact Subtype.ext (h.symm.trans ((A.comap f).invariantFormsComplex_d (σ.comp f) ⟨ζ, hζ⟩).symm)

end MathlibExt.SmoothForms.SmoothAction
