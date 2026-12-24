import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HypSpeedVsegEq

/-!
# `HyperbolicGeodesicZAxis`, step 18 of 25: `admissiblePath_vseg`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 admissiblePath_vseg
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- **The vertical segment is an admissible path** from `(0,0,a)` to `(0,0,b)`. -/
theorem admissiblePath_vseg {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    AdmissiblePath (vseg a b) (zpt a) (zpt b) where
  source := vseg_zero ha
  target := vseg_one hb
  mem := fun t _ => vseg_mem a b t
  diff := fun t _ => differentiableAt_vseg a b t

end QOU.Archimedean
