import QOU.Transcendental.MathlibExt.StraightDegree.Euclidean.HullSubset
import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import Mathlib.MeasureTheory.Measure.Haar.OfBasis

/-!
# Affine simplices have finite volume

Archimedean step: T3 finHull

The hull of finitely many points is bounded, so its Haar measure is finite.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree.Euclidean

open Set Filter Topology MeasureTheory Module MathlibExt.OrderedConeCocycle

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  (hr : finrank ℝ E = d) (ω : (ℝ × E) [⋀^Fin (d + 1)]→ₗ[ℝ] ℝ) (hω : ω ≠ 0)
  [MeasurableSpace E] (ν : Measure E) [ν.IsAddHaarMeasure]

/-- Affine simplices have finite volume. -/
theorem finHull : (geom hr ω hω).FinHull ν := fun v =>
  ((measure_mono (hull_subset hr ω hω v)).trans_lt
    ((finite_range v).isCompact_convexHull (𝕜 := ℝ)).measure_lt_top).ne

end MathlibExt.StraightDegree.Euclidean
