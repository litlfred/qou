import QOU.Transcendental.MathlibExt.SmoothVectorsDense.BorelSpaceUnits

/-!
# The smooth vectors of a representation are dense, step 2 of 8: `measurableEmbedding_val`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.measurableEmbedding_val`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

omit [NormedAlgebra ℝ A] in
theorem measurableEmbedding_val : MeasurableEmbedding ((↑) : Aˣ → A) := by
  have := borelSpace_units (A := A)
  exact (Units.isOpenEmbedding_val (R := A)).measurableEmbedding

end MathlibExt.SmoothVectors
