import QOU.Transcendental.MathlibExt.HermitianTranslates.HasFDerivAtSandwich

/-!
# Forms on the cone of Hermitian squares as functions on the group of units, step 5 of 7: `sandwich_one_eq`

The overview is in `QOU.Transcendental.MathlibExt.HermitianTranslates`.

Archimedean step: T3 `HermitianSquares.sandwich_one_eq`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms InvariantDerivative
open scoped Topology ContDiff

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {n : ℕ}

theorem sandwich_one_eq : sandwich (1 : A) (star 1) = 1 := ContinuousLinearMap.ext sandwich_one_one

end MathlibExt.HermitianSquares
