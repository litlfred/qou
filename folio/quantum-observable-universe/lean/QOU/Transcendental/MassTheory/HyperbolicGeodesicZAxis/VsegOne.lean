import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.VsegZero

/-!
# `HyperbolicGeodesicZAxis`, step 10 of 25: `vseg_one`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 vseg_one
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

@[simp] theorem vseg_one {a b : ℝ} (hb : 0 < b) : vseg a b 1 = zpt b := by
  simp [vseg, zpt, heightProfile_one hb]

end QOU.Archimedean
