import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HeightProfilePos

/-!
# `HyperbolicGeodesicZAxis`, step 5 of 25: `heightProfile_zero`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 heightProfile_zero
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

@[simp] theorem heightProfile_zero {a b : ℝ} (ha : 0 < a) : heightProfile a b 0 = a := by
  simp only [heightProfile, logInterp, zero_mul, add_zero]; exact Real.exp_log ha

end QOU.Archimedean
