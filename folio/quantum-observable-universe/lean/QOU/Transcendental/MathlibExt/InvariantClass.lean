import QOU.Transcendental.MathlibExt.InvariantClass.InvariantClassEqZeroIff

/-!
# The class of an invariant form in group cohomology

Let `G` act by smooth maps on an open set `U`, let `f : Γ → G` be a homomorphism, and suppose
that the `G`-invariant forms on `U` are closed.  A `G`-invariant form is `Γ`-invariant, so it has
a class in the cohomology of the complex of `Γ`-invariant forms.  When `Γ` acts properly
discontinuously and `U` is star-shaped, this is a class in `H^n(Γ; F)`.

* `SmoothForms.SmoothAction.invariantClass`: the class of an invariant form.
* `SmoothForms.SmoothAction.invariantClass_eq_zero_iff`: the class of `η` vanishes if and only if
  `η = dζ` for a `Γ`-invariant form `ζ`.
* `SmoothForms.SmoothAction.exists_closed_form`: each class is the class of a closed
  `Γ`-invariant form.

Archimedean step: T3 `SmoothForms.SmoothAction.exists_closed_form`
-/

namespace MathlibExt.SmoothForms.SmoothAction

open Set TopologicalSpace CategoryTheory HomologicalComplex

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

variable (hcl : ∀ η ∈ (A.formsρ σ n).invariants, d η = 0)

/-- The class of a closed invariant form. -/
noncomputable def closedClass (ω : smoothForms F U n) (hω : ω ∈ (A.formsρ σ n).invariants)
    (h : d ω = 0) : (A.invariantFormsComplex σ).homology n :=
  (A.invariantFormsComplex σ).homologyπ n ((A.invariantFormsComplex σ).cyclesMk ⟨ω, hω⟩ (n + 1) (by simp)
    (Subtype.ext ((A.invariantFormsComplex_d σ _).trans h)))

/-- Each cohomology class of the complex of invariant forms is the class of a closed form. -/
theorem exists_closed_form (c : (A.invariantFormsComplex σ).homology n) :
    ∃ ω hω h, A.closedClass σ ω hω h = c := by
  obtain ⟨z, rfl⟩ := homologyπ_surjective (A.invariantFormsComplex σ) n c
  let x := (A.invariantFormsComplex σ).iCycles n z
  have h₁ : d x.1 = 0 := (A.invariantFormsComplex_d σ x).symm.trans
    (congrArg Subtype.val (d_iCycles (A.invariantFormsComplex σ) n (n + 1) z))
  refine ⟨x.1, x.2, h₁, congrArg ((A.invariantFormsComplex σ).homologyπ n) ?_⟩
  exact iCycles_injective (A.invariantFormsComplex σ) n
    ((A.invariantFormsComplex σ).i_cyclesMk _ _ _ _)

end MathlibExt.SmoothForms.SmoothAction
