import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.VsegOne

/-!
# `HyperbolicGeodesicZAxis`, step 11 of 25: `vseg_height`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 vseg_height
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

@[simp] theorem vseg_height (a b t : ℝ) : (vseg a b t) 2 = heightProfile a b t := by
  simp [vseg, EuclideanSpace.single_apply]

end QOU.Archimedean
