import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Convolution
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.MeasureTheory.Measure.Haar.Basic
import QOU.Transcendental.MathlibExt.SmoothVectors

/-!
# The smooth vectors of a representation are dense, step 1 of 8: `borelSpace_units`

The overview is in `QOU.Transcendental.MathlibExt.SmoothVectorsDense`.

Archimedean step: T3 `SmoothVectors.borelSpace_units`
-/

namespace MathlibExt.SmoothVectors

open Set Function MeasureTheory
open scoped ContDiff Topology Convolution

variable {A H : Type*} [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A] [NormedAddCommGroup H]
  [NormedSpace ℝ H] {π : Aˣ →* (H →L[ℝ] H)} [MeasurableSpace A] [BorelSpace A]

omit [NormedAlgebra ℝ A] in
/-- The group of units has the Borel sets of its topology. -/
theorem borelSpace_units : BorelSpace Aˣ where
  measurable_eq := by
    rw [(Units.isOpenEmbedding_val (R := A)).isInducing.eq_induced, borel_comap,
      ← BorelSpace.measurable_eq (α := A)]
    rfl

end MathlibExt.SmoothVectors
