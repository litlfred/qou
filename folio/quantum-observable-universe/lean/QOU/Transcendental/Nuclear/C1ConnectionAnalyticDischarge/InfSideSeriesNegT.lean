import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ZeroSideSeriesNeg

/-!
# `C1ConnectionAnalyticDischarge`, step 4 of 33: `infSideSeries_neg_T`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infSideSeries_neg_T
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Simultaneous sign flip `H_{-T}(-u) = H_T(u)` under the ramified deck involution. -/
theorem infSideSeries_neg_T (p T u : ℂ) :
    infSideSeries p (-T) (-u) = infSideSeries p T u := by
  unfold infSideSeries
  congr 1
  ext k
  rw [infSideCoeff_neg_T, neg_eq_neg_one_mul u, mul_pow]
  have h1 : (-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * u ^ k) = u ^ k := by
    rw [← mul_assoc, ← mul_pow]; norm_num
  calc (-1 : ℂ) ^ k * infSideCoeff p T k * ((-1 : ℂ) ^ k * u ^ k)
      = infSideCoeff p T k * ((-1 : ℂ) ^ k * ((-1 : ℂ) ^ k * u ^ k)) := by ring
    _ = infSideCoeff p T k * u ^ k := by rw [h1]

end QOU.QBeta.C1Analytic
