import QOU.Transcendental.MathlibExt.StraightClass.IsCocycleStraight

/-!
# The class of an invariant form given by straight simplices, step 8 of 11: `actPt_mul`

The overview is in `QOU.Transcendental.MathlibExt.StraightClass`.

Archimedean step: T3 `MathlibExt.HermitianSquares.actPt_mul`
-/

set_option autoImplicit false

namespace MathlibExt.HermitianSquares

open OrderedClique SmoothForms StandardForm Set

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [CStarRing A] [FiniteDimensional ℝ A] [CompleteSpace A]
  {A' : Type} [NormedRing A'] [NormedAlgebra ℝ A'] [StarRing A'] [StarModule ℝ A']
  [CStarRing A'] [FiniteDimensional ℝ A'] [CompleteSpace A']
  {Γ Γ' : Type} [Group Γ] [Group Γ']

/-- The point `f(γ) f(γ)*`. -/
noncomputable def orbitPt (f : Γ →* Aˣ) (γ : Γ) : cone A := actPt (f γ) ⟨1, one_mem_squares⟩

/-- The units act on the positive cone. -/
theorem actPt_mul (g h : Aˣ) (x : cone A) : actPt (g * h) x = actPt g (actPt h x) :=
  Subtype.ext ((action A).mul_act g h x x.2)

end MathlibExt.HermitianSquares
