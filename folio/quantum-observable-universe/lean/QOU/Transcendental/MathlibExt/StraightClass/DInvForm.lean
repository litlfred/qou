import QOU.Transcendental.MathlibExt.StraightClass.ValueBdryListListIntegral

/-!
# The class of an invariant form given by straight simplices, step 5 of 11: `d_invForm`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.d_invForm`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The invariant form with a given value at `1`. -/
noncomputable def invForm {p : ℕ} (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) :
    smoothForms ℝ (cone A) p := ((invariantForms p).symm β).1

/-- An invariant form on the symmetric space is closed. -/
theorem d_invForm {p : ℕ} (β : (action A).isotropyInvariants (1 : Aˣ →* (ℝ →L[ℝ] ℝ)) p 1) : d (invForm β) = 0 :=
  d_eq_zero_of_invariant ((invariantForms p).symm β).2

end MathlibExt.HermitianSquares
