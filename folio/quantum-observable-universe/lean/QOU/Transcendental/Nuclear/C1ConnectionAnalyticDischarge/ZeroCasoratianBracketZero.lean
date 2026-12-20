import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.AnalyticOnNhdZeroCasoratianBracket

/-!
# `C1ConnectionAnalyticDischarge`, step 21 of 33: `zeroCasoratianBracket_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeroCasoratianBracket_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Initial value `B₀(0) = t₂ - t₁` of the `0`-side Casoratian bracket. -/
@[simp] theorem zeroCasoratianBracket_zero (P : ℝ) (t₁ t₂ : ℂ) :
    zeroCasoratianBracket P t₁ t₂ 0 = t₂ - t₁ := by
  simp [zeroCasoratianBracket]

end QOU.QBeta.C1Analytic
