import QOU.Transcendental.MathlibExt.HermitianSquares.SandwichOne

/-!
# The open set of Hermitian squares of units, step 5 of 18: `sandwich_mul`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.sandwich_mul`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

theorem sandwich_mul (g h : A) (a : Herm A) :
    sandwich (g * h) (star (g * h)) a = sandwich g (star g) (sandwich h (star h) a) := by
  refine Subtype.ext ?_
  rw [coe_sandwich, coe_sandwich, coe_sandwich, star_mul]
  simp only [mul_assoc]

end MathlibExt.HermitianSquares
