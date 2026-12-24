import QOU.Transcendental.MassTheory.HyperbolicMetricSeparation.HorizDisplacementLe

/-!
# `HyperbolicMetricSeparation`, step 8 of 10: `majorant_le`

Split from `QOU.Transcendental.MassTheory.HyperbolicMetricSeparation` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicMetricSeparation.lean`.

Archimedean step: T3 majorant_le
-/

namespace QOU.Archimedean.HyperbolicMetric

open MeasureTheory Set
open scoped ENNReal

/-- For `r ∈ [0,1]` and `A > 0`: `A · e^r · r ≤ A · e · r`.  (Monotone majorant used
in the limit.) -/
theorem majorant_le {A r : ℝ} (hA : 0 ≤ A) (hr0 : 0 ≤ r) (hr1 : r ≤ 1) :
    A * Real.exp r * r ≤ A * Real.exp 1 * r := by
  have hle : Real.exp r ≤ Real.exp 1 := Real.exp_le_exp.mpr hr1
  have h1 : A * Real.exp r ≤ A * Real.exp 1 := mul_le_mul_of_nonneg_left hle hA
  exact mul_le_mul_of_nonneg_right h1 hr0

end QOU.Archimedean.HyperbolicMetric
