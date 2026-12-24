import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HasDerivAtVseg

/-!
# `HyperbolicGeodesicZAxis`, step 14 of 25: `differentiableAt_vseg`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T1 differentiableAt_vseg
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

theorem differentiableAt_vseg (a b t : ℝ) : DifferentiableAt ℝ (vseg a b) t :=
  (hasDerivAt_vseg a b t).differentiableAt

end QOU.Archimedean
