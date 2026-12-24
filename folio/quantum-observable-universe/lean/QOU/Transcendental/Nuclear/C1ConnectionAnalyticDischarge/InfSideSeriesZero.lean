import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ZeroSideSeriesZero

/-!
# `C1ConnectionAnalyticDischarge`, step 2 of 33: `infSideSeries_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infSideSeries_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Normalization `H_T(0) = 1` at `u = z⁻¹ = 0` (`z = ∞`). -/
@[simp] theorem infSideSeries_zero (p T : ℂ) : infSideSeries p T 0 = 1 := by
  rw [infSideSeries, tsum_eq_single 0]
  · simp [infSideCoeff]
  · intro k hk; simp [zero_pow hk]

end QOU.QBeta.C1Analytic
