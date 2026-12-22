import QOU.Transcendental.BraidsAndKnots.FuchsianParam.DifferentiableOnHpar

/-!
# `FuchsianParam`, step 13 of 18: `analyticAt_hpar`

Split from `QOU.Transcendental.BraidsAndKnots.FuchsianParam` so that each module carries one archimedean step.
The file's overview is in `FuchsianParam.lean`. Statement and proof unchanged.

Archimedean step: T3 analyticAt_hpar
-/

namespace QOU.KZ.FuchsianParam
open Finset QOU.KZ.FuchsianFormal QOU.KZ.FuchsianConvergence QOU.KZ.FuchsianAnalytic
  QOU.KZ.KZComplex
variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]
section Epsilon
variable (E : R) (hE : NonResonant E) (M : ℕ → ℂ → R) {U : Set ℂ} {C ρ r : ℝ}

theorem analyticAt_hpar (hC : 0 ≤ C) (hρ : 0 ≤ ρ) (hr : 0 < r) (hθ : r * ρ < 1)
    (hMb : ∀ j, 0 < j → ∀ s ∈ U, ‖M j s‖ ≤ C * ρ ^ j) {s : ℂ} (hs : s ∈ U) :
    AnalyticAt ℂ (hpar E hE M s) 0 :=
  (differentiableOn_hpar E hE M hC hρ hr hθ hMb hs).analyticAt (Metric.ball_mem_nhds 0 hr)

end Epsilon
end QOU.KZ.FuchsianParam
