import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.HeightProfileOne

/-!
# `HyperbolicGeodesicZAxis`, step 7 of 25: `hasDerivAt_logInterp`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 hasDerivAt_logInterp
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- The derivative of the log-interpolation exponent is the constant slope
`log b − log a`. -/
theorem hasDerivAt_logInterp (a b t : ℝ) :
    HasDerivAt (logInterp a b) (Real.log b - Real.log a) t := by
  unfold logInterp
  have h : HasDerivAt (fun t : ℝ => t * (Real.log b - Real.log a))
      (Real.log b - Real.log a) t := by
    simpa using (hasDerivAt_id t).mul_const (Real.log b - Real.log a)
  simpa using h.const_add (Real.log a)

end QOU.Archimedean
