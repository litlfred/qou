import QOU.Transcendental.MathlibExt.BasicInvariants.ClosedClassEqInvariantClass

/-!
# The comparison theorem in terms of group cohomology, step 2 of 3: `invariantForms_symm_apply_one`

The overview is in `QOU.Transcendental.MathlibExt.BasicInvariants`.

Archimedean step: T3 `HermitianSquares.invariantForms_symm_apply_one`
-/

namespace MathlibExt

open Set TopologicalSpace CategoryTheory HomologicalComplex

namespace HermitianSquares

open SmoothForms SquareIntegrableForms

variable {Γ A : Type} [Group Γ] [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]

variable (A F) in
/-- The alternating forms fixed by the unitary group without a component along the homotheties. -/
def basicInvariants (q : ℕ) :
    Submodule ℝ ((action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) (q + 1) 1) where
  carrier := {α | ∀ w, α.1 (Fin.cons 1 w) = 0}
  zero_mem' _ := rfl
  add_mem' h h' w := (congrArg₂ (· + ·) (h w) (h' w)).trans (add_zero _)
  smul_mem' c _ h w := (congrArg (c • ·) (h w)).trans (smul_zero _)

omit [FiniteDimensional ℝ A] in
theorem invariantForms_symm_apply_one {n : ℕ}
    (α : (action A).isotropyInvariants (1 : Aˣ →* (F →L[ℝ] F)) n 1) :
    ((invariantForms n).symm α).1.1 1 = α.1 :=
  congrArg Subtype.val ((invariantForms n).apply_symm_apply α)

end HermitianSquares

end MathlibExt
