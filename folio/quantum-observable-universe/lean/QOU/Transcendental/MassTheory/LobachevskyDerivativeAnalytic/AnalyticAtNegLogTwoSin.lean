import QOU.Transcendental.MassTheory.LobachevskyDerivativeAnalytic.AnalyticAtRealCos

/-!
# `LobachevskyDerivativeAnalytic`, step 3 of 4: `analyticAt_neg_log_two_sin`

Split from `QOU.Transcendental.MassTheory.LobachevskyDerivativeAnalytic` so that each module carries one archimedean step
(issue #12834). The file's overview is in `LobachevskyDerivativeAnalytic.lean`.

Archimedean step: T3 analyticAt_neg_log_two_sin
-/

namespace QOU.Archimedean

open Real Set

/-- **`Λ'(t) = −log(2 sin t)` is real-analytic on `(0, π)`.**  On `(0, π)`,
`sin t > 0`, so `2 sin t > 0` and `Real.log` is analytic there
(`AnalyticAt.log`); precompose with the analytic `Real.sin` and negate.

This is the analytic input the obtuse ideal-tetrahedron volume identity's
analytic-continuation route consumes for its derivative; it does not by itself
make `Λ` analytic (see the file header). -/
theorem analyticAt_neg_log_two_sin {t : ℝ} (h0 : 0 < t) (hπ : t < π) :
    AnalyticAt ℝ (fun s => -Real.log (2 * Real.sin s)) t := by
  have hpos : 0 < 2 * Real.sin t := by
    have : 0 < Real.sin t := Real.sin_pos_of_pos_of_lt_pi h0 hπ
    linarith
  have h2 : AnalyticAt ℝ (fun s => 2 * Real.sin s) t :=
    analyticAt_const.mul (analyticAt_real_sin t)
  exact (h2.log hpos).neg

end QOU.Archimedean
