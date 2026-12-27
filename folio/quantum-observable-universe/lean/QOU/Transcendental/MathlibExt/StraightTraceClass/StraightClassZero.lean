import QOU.Transcendental.MathlibExt.StraightTraceClass.StraightClassAdd

/-!
# The straight classes of the standard trace forms, step 3 of 9: `straightClass_zero`

The overview is in `QOU.Transcendental.MathlibExt.StraightTraceClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.straightClass_zero`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The class of the zero form is zero. -/
theorem straightClass_zero (hA : Convex ℝ (squares A)) (f : Γ →* Aˣ) (p : ℕ) (z) :
    straightClass hA f (0 : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) z = 0 := by
  have h := straightClass_add hA f (0 : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) 0 z
  rw [add_zero] at h
  exact left_eq_add.1 h

end MathlibExt.HermitianSquares
