import QOU.Transcendental.MathlibExt.SiegelComparison.ContinuousPt

/-!
# The comparison theorem for a group with Siegel sets, step 3 of 7: `weight_mul_le`

The overview is in `QOU.Transcendental.MathlibExt.SiegelComparison`.

Archimedean step: T3 `GramCoordinates.weight_mul_le`
-/

namespace MathlibExt.GramCoordinates

open Set Filter MeasureTheory SmoothForms HermitianSquares UnitModulus SquareIntegrableForms
  EquivariantDecomposition
open scoped ContDiff Topology ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A]

omit [FiniteDimensional ℝ A] [CompleteSpace A] [StarRing A] [StarModule ℝ A] [NormedStarGroup A]
  [NormOneClass A] [NormedAlgebra ℝ A] in
theorem weight_mul_le (g h : Aˣ) : weight (g * h) ≤ weight g * weight h := by
  rw [weight, weight, weight, mul_inv_rev, Units.val_mul, Units.val_mul]
  refine (mul_le_mul (norm_mul_le _ _) (norm_mul_le _ _) (norm_nonneg _)
    (by positivity)).trans_eq ?_
  ring

end MathlibExt.GramCoordinates
