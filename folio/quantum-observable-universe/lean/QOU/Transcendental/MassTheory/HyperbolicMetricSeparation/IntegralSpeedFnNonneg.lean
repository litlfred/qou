import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.SpeedFnIntegrableOn

/-!
# `HyperbolicMetricSeparation`, step 4 of 10: `integral_speedFn_nonneg`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 integral_speedFn_nonneg
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- `∫_{Ioc 0 1} g ≥ 0`. -/
theorem integral_speedFn_nonneg {γ : ℝ → E} {x y : E} (hγ : AdmissiblePath γ x y) :
    0 ≤ ∫ t in Set.Ioc (0:ℝ) 1, speedFn γ t :=
  setIntegral_nonneg measurableSet_Ioc
    (fun _t ht => speedFn_nonneg hγ (Set.Ioc_subset_Icc_self ht))

end QOU.Archimedean.HyperbolicMetric
