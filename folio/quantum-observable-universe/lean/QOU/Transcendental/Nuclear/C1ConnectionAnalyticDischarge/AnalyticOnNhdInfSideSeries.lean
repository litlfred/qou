import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.DifferentiableInfSideSeries

/-!
# `C1ConnectionAnalyticDischarge`, step 9 of 33: `analyticOnNhd_infSideSeries`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 analyticOnNhd_infSideSeries
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Analyticity of `infSideSeries` on `Set.univ`. -/
theorem analyticOnNhd_infSideSeries (p T : ℂ) (hp : 1 < ‖p‖) (hp2 : p ^ 2 ≠ 1) :
    AnalyticOnNhd ℂ (infSideSeries p T) Set.univ :=
  (differentiable_infSideSeries p T hp hp2).differentiableOn.analyticOnNhd isOpen_univ

end QOU.QBeta.C1Analytic
