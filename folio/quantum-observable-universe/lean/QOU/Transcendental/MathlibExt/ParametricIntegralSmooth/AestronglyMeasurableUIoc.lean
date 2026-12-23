import QOU.Transcendental.MathlibExt.ParametricIntegralSmooth.ExistsBallBound

/-!
# Smoothness of integrals over a compact interval that depend on a parameter, step 2 of 8: `aestronglyMeasurable_uIoc`

The overview is in `QOU.Transcendental.MathlibExt.ParametricIntegralSmooth`.

Archimedean step: T3 `aestronglyMeasurable_uIoc`
-/

namespace MathlibExt

open MeasureTheory Set Metric Filter
open scoped Topology ContDiff Interval

universe u v

theorem aestronglyMeasurable_uIoc {V : Type*} [NormedAddCommGroup V] {g : ℝ → V}
    (hg : ContinuousOn g (Icc 0 1)) :
    AEStronglyMeasurable g (volume.restrict (Ι (0 : ℝ) 1)) :=
  (hg.aestronglyMeasurable_of_isCompact isCompact_Icc measurableSet_Icc).mono_measure
    (Measure.restrict_mono (uIoc_subset_Icc_of_le zero_le_one) le_rfl)

end MathlibExt
