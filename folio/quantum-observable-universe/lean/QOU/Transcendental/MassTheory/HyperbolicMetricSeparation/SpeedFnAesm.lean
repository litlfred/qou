import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.SpeedFnNonneg

/-!
# `HyperbolicMetricSeparation`, step 2 of 10: `speedFn_aesm`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T1 speedFn_aesm
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- The speed integrand is a.e.-strongly-measurable on `Icc 0 1`. -/
theorem speedFn_aesm {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) :
    AEStronglyMeasurable (speedFn γ) (volume.restrict (Set.Icc (0:ℝ) 1)) := by
  have hγc : ContinuousOn γ (Set.Icc (0:ℝ) 1) :=
    fun t ht => (hγ.diff t ht).continuousAt.continuousWithinAt
  have hheightC : ContinuousOn (fun t => (γ t) 2) (Set.Icc (0:ℝ) 1) :=
    (coordCLM 2).continuous.comp_continuousOn hγc
  have hnumNorm : AEStronglyMeasurable (fun t => ‖deriv γ t‖)
      (volume.restrict (Set.Icc (0:ℝ) 1)) := ((measurable_deriv γ).norm).aestronglyMeasurable
  have hden : AEStronglyMeasurable (fun t => (γ t) 2)
      (volume.restrict (Set.Icc (0:ℝ) 1)) := hheightC.aestronglyMeasurable measurableSet_Icc
  exact (hnumNorm.aemeasurable.div hden.aemeasurable).aestronglyMeasurable

end QOU.Archimedean.HyperbolicMetric
