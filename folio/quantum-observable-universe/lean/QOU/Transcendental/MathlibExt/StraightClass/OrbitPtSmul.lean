import QOU.Transcendental.MathlibExt.StraightClass.ActPtMul

/-!
# The class of an invariant form given by straight simplices, step 9 of 11: `orbitPt_smul`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.orbitPt_smul`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The orbit map is equivariant. -/
theorem orbitPt_smul (f : Γ →* Aˣ) (g γ : Γ) : orbitPt f (g • γ) = actPt (f g) (orbitPt f γ) := by
  rw [orbitPt, smul_eq_mul, map_mul, actPt_mul]
  rfl

end MathlibExt.HermitianSquares
