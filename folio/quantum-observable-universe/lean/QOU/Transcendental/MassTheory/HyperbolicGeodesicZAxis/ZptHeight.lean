import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.Single2CLMApply

/-!
# `HyperbolicGeodesicZAxis`, step 2 of 25: `zpt_height`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 zpt_height
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- A **z-axis point** `(0,0,a)`. -/
noncomputable def zpt (a : ℝ) : E := EuclideanSpace.single 2 a

@[simp] theorem zpt_height (a : ℝ) : (zpt a) 2 = a := by
  simp [zpt, EuclideanSpace.single_apply]

end QOU.Archimedean
