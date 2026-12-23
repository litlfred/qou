import QOU.Transcendental.MathlibExt.SiegelComparison.PtScalarUnitMul

/-!
# The comparison theorem for a group with Siegel sets, step 2 of 7: `continuous_pt`

The overview is in `QOU.Transcendental.MathlibExt.SiegelComparison`.

Archimedean step: T3 `GramCoordinates.continuous_pt`
-/

namespace MathlibExt.GramCoordinates

open Set Filter MeasureTheory SmoothForms HermitianSquares UnitModulus SquareIntegrableForms
  EquivariantDecomposition
open scoped ContDiff Topology ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [StarRing A] [StarModule ℝ A] [NormedStarGroup A] [NormOneClass A]

omit [NormOneClass A] [FiniteDimensional ℝ A] in
theorem continuous_pt : Continuous (pt : Aˣ → Herm A) := by
  refine continuous_induced_rng.2 ?_
  exact (Units.continuous_val.mul Units.continuous_val.star).congr fun g => (coe_pt g).symm

end MathlibExt.GramCoordinates
