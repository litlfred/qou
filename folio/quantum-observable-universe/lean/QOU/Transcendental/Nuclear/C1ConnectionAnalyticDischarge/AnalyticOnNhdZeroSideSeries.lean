import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.DifferentiableOnZeroSideSeries

/-!
# `C1ConnectionAnalyticDischarge`, step 7 of 33: `analyticOnNhd_zeroSideSeries`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 analyticOnNhd_zeroSideSeries
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Analyticity of `zeroSideSeries` on `Metric.ball 0 1`. -/
theorem analyticOnNhd_zeroSideSeries (p q t : ℂ) (ht : t ≠ 0) (hp : 1 < ‖p‖) :
    AnalyticOnNhd ℂ (zeroSideSeries p q t) (Metric.ball (0 : ℂ) 1) :=
  (differentiableOn_zeroSideSeries p q t ht hp).analyticOnNhd isOpen_ball

end QOU.QBeta.C1Analytic
