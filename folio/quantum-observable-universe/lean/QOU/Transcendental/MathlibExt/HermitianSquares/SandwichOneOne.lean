import QOU.Transcendental.MathlibExt.HermitianSquares.SandwichMemSquares

/-!
# The open set of Hermitian squares of units, step 7 of 18: `sandwich_one_one`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.sandwich_one_one`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

theorem sandwich_one_one (a : Herm A) : sandwich (1 : A) (star 1) a = a :=
  Subtype.ext (by rw [coe_sandwich, star_one, one_mul, mul_one])

end MathlibExt.HermitianSquares
