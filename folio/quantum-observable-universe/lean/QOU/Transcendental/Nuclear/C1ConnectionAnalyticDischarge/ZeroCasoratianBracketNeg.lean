import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ZeroCasoratianBracketZero

/-!
# `C1ConnectionAnalyticDischarge`, step 22 of 33: `zeroCasoratianBracket_neg`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 zeroCasoratianBracket_neg
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Deck evenness `B₀(-z) = B₀(z)` of the `0`-side Casoratian bracket. -/
theorem zeroCasoratianBracket_neg (P : ℝ) (t₁ t₂ z : ℂ) :
    zeroCasoratianBracket P t₁ t₂ (-z) = zeroCasoratianBracket P t₁ t₂ z := by
  unfold zeroCasoratianBracket
  dsimp only
  rw [mul_neg, zeroSideSeries_neg, zeroSideSeries_neg, zeroSideSeries_neg, zeroSideSeries_neg]

end QOU.QBeta.C1Analytic
