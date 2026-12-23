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
  MathlibExt.AffineCoordinates

variable {d : ℕ} {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] (b : Basis (Fin d) ℝ E)
  [FiniteDimensional ℝ E] [MeasurableSpace E] (ν : Measure E) [ν.IsAddHaarMeasure]

/-- Affine simplices have finite volume. -/
theorem finHull : (geom b).FinHull ν := fun v =>
  ((measure_mono (hull_subset b v)).trans_lt
    (finite_range v).isCompact_convexHull.measure_lt_top).ne

end MathlibExt.StraightDegree.Euclidean
