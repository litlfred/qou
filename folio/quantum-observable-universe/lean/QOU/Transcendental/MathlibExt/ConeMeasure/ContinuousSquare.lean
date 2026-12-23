import QOU.Transcendental.MathlibExt.ConeMeasure.ContinuousSandwich

/-!
# Integrals over the cone of Hermitian squares and integrals over the group of units, step 3 of 11: `continuous_square`

The overview is in `QOU.Transcendental.MathlibExt.ConeMeasure`.

Archimedean step: T3 `HermitianSquares.continuous_square`
-/

namespace MathlibExt.HermitianSquares

open Set TopologicalSpace SmoothForms MeasureTheory Filter
open scoped Topology ContDiff ENNReal NNReal Pointwise

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [StarRing A] [StarModule ℝ A]
  [ContinuousStar A] [CompleteSpace A]

omit [CompleteSpace A] in
theorem continuous_square : Continuous (square (A := A)) :=
  continuous_induced_rng.2 ((Units.continuous_val.mul Units.continuous_val.star).congr fun g =>
    (sandwich_one (g : A)).symm)

end MathlibExt.HermitianSquares
