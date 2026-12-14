import QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis.ZptMem

/-!
# `HyperbolicGeodesicZAxis`, step 4 of 25: `heightProfile_pos`

Split from `QOU.Transcendental.MassTheory.HyperbolicGeodesicZAxis` so that each module carries one archimedean step
(issue #12834). The file's overview is in `HyperbolicGeodesicZAxis.lean`.

Archimedean step: T3 heightProfile_pos
-/

namespace QOU.Archimedean
open QOU.Archimedean.HyperbolicMetric
open MeasureTheory Set
open scoped ENNReal

/-- The **log-interpolation exponent** `log a + t·(log b − log a)`. -/
noncomputable def logInterp (a b t : ℝ) : ℝ := Real.log a + t * (Real.log b - Real.log a)

/-- The **height profile** `f(t) = exp(log a + t·(log b − log a)) = a·(b/a)^t`. -/
noncomputable def heightProfile (a b t : ℝ) : ℝ := Real.exp (logInterp a b t)

theorem heightProfile_pos (a b t : ℝ) : 0 < heightProfile a b t := Real.exp_pos _

end QOU.Archimedean
