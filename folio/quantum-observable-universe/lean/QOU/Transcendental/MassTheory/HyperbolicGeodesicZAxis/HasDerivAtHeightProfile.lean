import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HasDerivAtLogInterp

/-!
# `HyperbolicGeodesicZAxis`, step 8 of 25: `hasDerivAt_heightProfile`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 hasDerivAt_heightProfile
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- The derivative of the height profile: `f'(t) = (log b − log a)·f(t)`. -/
theorem hasDerivAt_heightProfile (a b t : ℝ) :
    HasDerivAt (heightProfile a b)
      ((Real.log b - Real.log a) * heightProfile a b t) t := by
  have h := (hasDerivAt_logInterp a b t).exp
  unfold heightProfile
  rw [mul_comm]
  exact h

end QOU.Archimedean
