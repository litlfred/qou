import QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge.ZeroCasoratianBracketNeg

/-!
# `C1ConnectionAnalyticDischarge`, step 23 of 33: `infCasoratianBracket_zero`

Split from `QOU.Transcendental.Nuclear.C1ConnectionAnalyticDischarge` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 infCasoratianBracket_zero
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open QOU.QBeta.C1Poles
open QOU.QBeta.C1Series
open QOU.QBeta.C1ConnectionAlgebra
open MultiplicativeEllipticLiouville

namespace QOU.QBeta.C1Analytic

/-- Entire `∞`-side Casoratian bracket
`C_∞(u) = H_T(u) H_{-T}(u / P²) + H_{-T}(u) H_T(u / P²)`. -/
noncomputable def infCasoratianBracket (P : ℝ) (T u : ℂ) : ℂ :=
  let p : ℂ := ((P ^ 2 : ℝ) : ℂ)
  infSideSeries p T u * infSideSeries p (-T) (u * p⁻¹) +
    infSideSeries p (-T) u * infSideSeries p T (u * p⁻¹)

/-- Normalization `C_∞(0) = 2` at `z = ∞`. -/
@[simp] theorem infCasoratianBracket_zero (P : ℝ) (T : ℂ) :
    infCasoratianBracket P T 0 = 2 := by
  simp [infCasoratianBracket]; norm_num

end QOU.QBeta.C1Analytic
