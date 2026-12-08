import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HeightProfileZero

/-!
# `HyperbolicGeodesicZAxis`, step 6 of 25: `heightProfile_one`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 heightProfile_one
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

@[simp] theorem heightProfile_one {a b : ℝ} (hb : 0 < b) : heightProfile a b 1 = b := by
  simp only [heightProfile, logInterp, one_mul]
  rw [add_sub_cancel]; exact Real.exp_log hb

end QOU.Archimedean
