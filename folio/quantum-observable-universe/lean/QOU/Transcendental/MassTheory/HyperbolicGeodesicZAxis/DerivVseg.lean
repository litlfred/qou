import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.DifferentiableAtVseg

/-!
# `HyperbolicGeodesicZAxis`, step 15 of 25: `deriv_vseg`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 deriv_vseg
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

@[simp] theorem deriv_vseg (a b t : ℝ) :
    deriv (vseg a b) t
      = EuclideanSpace.single 2 ((Real.log b - Real.log a) * heightProfile a b t) :=
  (hasDerivAt_vseg a b t).deriv

end QOU.Archimedean
