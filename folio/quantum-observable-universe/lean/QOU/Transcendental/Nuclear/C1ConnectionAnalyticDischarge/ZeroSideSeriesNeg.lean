import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.InfSideSeriesZero

/-!
# `C1ConnectionAnalyticDischarge`, step 3 of 33: `zeroSideSeries_neg`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeroSideSeries_neg
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Deck evenness `G_t(-z) = G_t(z)` of the `0`-side series. -/
theorem zeroSideSeries_neg (p q t z : ℂ) :
    zeroSideSeries p q t (-z) = zeroSideSeries p q t z := by
  unfold zeroSideSeries
  congr 1
  ext k
  rcases Nat.even_or_odd' k with ⟨m, rfl | rfl⟩
  · rw [pow_mul, neg_sq, ← pow_mul]
  · rw [zeroSideCoeff_two_mul_add_one, zero_mul, zero_mul]

end QOU.QBeta.C1Analytic
