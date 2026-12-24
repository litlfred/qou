import QOU.Transcendental.MassTheory.LobachevskyDerivativeAnalytic.AnalyticAtRealSin

/-!
# `LobachevskyDerivativeAnalytic`, step 2 of 4: `analyticAt_real_cos`

Split from `QOU.Transcendental.MassTheory.LobachevskyDerivativeAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyDerivativeAnalytic.lean`.

Archimedean step: T1 analyticAt_real_cos
-/

namespace QOU.Archimedean

open Real Set

/-- **`Real.cos` is real-analytic at every point.**  Same route through the
entire complex `cos`. -/
theorem analyticAt_real_cos (x : ℝ) : AnalyticAt ℝ Real.cos x := by
  have h : AnalyticAt ℂ Complex.cos (x : ℂ) := Complex.analyticAt_cos
  simpa [Complex.cos_ofReal_re] using h.re_ofReal

end QOU.Archimedean
