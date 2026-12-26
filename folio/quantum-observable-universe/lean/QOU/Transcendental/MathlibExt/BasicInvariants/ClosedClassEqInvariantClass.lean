import QOU.Transcendental.MathlibExt.ConeCohomology
import QOU.Transcendental.MathlibExt.InvariantClassNaturality
import QOU.Transcendental.MathlibExt.ReductionComparison

/-!
# The comparison theorem in terms of group cohomology, step 1 of 3: `closedClass_eq_invariantClass`

The overview is in `QOU.Transcendental.MathlibExt.BasicInvariants`.

Archimedean step: T3 `SmoothForms.SmoothAction.closedClass_eq_invariantClass`
-/

namespace MathlibExt

open Set TopologicalSpace CategoryTheory HomologicalComplex

namespace SmoothForms.SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) (f : Γ →* G) {n : ℕ}

/-- Forms that differ by the derivative of an invariant form have the same class. -/
theorem closedClass_eq_invariantClass (hcl : ∀ η ∈ (A.formsρ σ (n + 1)).invariants, d η = 0)
    {ω : smoothForms F U (n + 1)} (hω : ω ∈ ((A.comap f).formsρ (σ.comp f) (n + 1)).invariants)
    (h : d ω = 0) (τ : (A.formsρ σ (n + 1)).invariants)
    (ζ : ((A.comap f).formsρ (σ.comp f) n).invariants) (hζ : ω = τ.1 + d ζ.1) :
    (A.comap f).closedClass (σ.comp f) ω hω h = A.invariantClass σ f hcl τ := by
  let C := A.restrictedComplex σ f
  let ω' : C.X (n + 1) := (⟨ω, hω⟩ : ((A.comap f).formsρ (σ.comp f) (n + 1)).invariants)
  let z := C.liftCycles (A.restrictInvariants σ f (n + 1)) (n + 1 + 1) (by simp)
    (A.restrictInvariants_d σ f hcl) τ
  have h₁ : C.cyclesMk ω' (n + 1 + 1) (by simp)
      (Subtype.ext (((A.comap f).invariantFormsComplex_d (σ.comp f) _).trans h)) =
        z + C.toCycles n (n + 1) ζ := by
    refine iCycles_injective C (n + 1) ?_
    refine (C.i_cyclesMk ω' _ _ _).trans (Eq.trans ?_
      (map_add (C.iCycles (n + 1)).hom _ _).symm)
    refine Subtype.ext (hζ.trans (congrArg₂ (· + ·) ?_ ?_))
    · exact (congrArg Subtype.val (A.iCycles_liftCycles_restrictInvariants σ f hcl τ)).symm
    · exact ((congrArg Subtype.val (C.iCycles_toCycles n (n + 1) ζ)).trans
        ((A.comap f).invariantFormsComplex_d (σ.comp f) ζ)).symm
  refine (congrArg (C.homologyπ (n + 1)) h₁).trans ((map_add _ _ _).trans ?_)
  exact (congrArg (C.homologyπ (n + 1) z + ·) (C.homologyπ_toCycles n (n + 1) ζ)).trans
    (add_zero _)

end SmoothForms.SmoothAction

end MathlibExt
