import QOU.Transcendental.MathlibExt.HermitianSquares.OneMemSquares

/-!
# The open set of Hermitian squares of units, step 4 of 18: `sandwich_one`

The overview is in `QOU.Transcendental.MathlibExt.HermitianSquares`.

Archimedean step: T3 `HermitianSquares.sandwich_one`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms
open scoped Topology ContDiff

variable (A : Type) [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A]

variable {A}

theorem sandwich_one (g : A) : (sandwich g (star g) (1 : Herm A) : A) = g * star g := by
  rw [coe_sandwich, coe_one, mul_one]

end MathlibExt.HermitianSquares
