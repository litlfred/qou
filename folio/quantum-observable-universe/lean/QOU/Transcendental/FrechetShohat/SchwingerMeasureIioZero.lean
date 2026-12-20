import QOU.Transcendental.FrechetShohat.SchwingerDensityEq
import QOU.Transcendental.FrechetShohat.SchwingerDensityMeasurable
import Mathlib.MeasureTheory.Measure.ProbabilityMeasure
import Mathlib.MeasureTheory.Measure.FiniteMeasureExt
import Mathlib.MeasureTheory.Integral.ExpDecay
import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
import Mathlib.Tactic

/-!
# `FrechetShohat`, step 3 of 9: `schwingerMeasure_Iio_zero`

Split from `QOU.Transcendental.FrechetShohat` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 schwingerMeasure_Iio_zero
-/

namespace QOU.MathlibExt.FrechetShohat
open MeasureTheory Filter Topology
open scoped NNReal ENNReal

/-- The Schwinger measure carries no mass left of the origin. -/
theorem schwingerMeasure_Iio_zero : schwingerMeasure (Set.Iio 0) = 0 := by
  rw [schwingerMeasure, withDensity_apply _ measurableSet_Iio,
    Measure.restrict_restrict measurableSet_Iio, Set.Iio_inter_Ioi,
    Set.Ioo_self, Measure.restrict_empty, lintegral_zero_measure]
end QOU.MathlibExt.FrechetShohat
