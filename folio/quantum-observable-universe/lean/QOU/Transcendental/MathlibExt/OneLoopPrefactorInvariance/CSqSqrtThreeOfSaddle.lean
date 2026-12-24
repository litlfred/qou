import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance.SaddleForcesCot
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic

/-!
# `OneLoopPrefactorInvariance`, step 6 of 9: `c_sq_sqrt_three_of_saddle`

Split from `QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c_sq_sqrt_three_of_saddle
-/

namespace OneLoopPrefactorInvariance
open Real

/-- `c_σ² · √3 = 1`, from the saddle. -/
theorem c_sq_sqrt_three_of_saddle {θ c : ℝ} (hθ : θ ∈ Set.Ioo (π / 2) π)
    (hsad : 2 * Real.sin θ = 1)
    (hc : c ^ 2 * |Real.cos θ / Real.sin θ| = (2 * Real.sin θ) ^ 2) :
    c ^ 2 * Real.sqrt 3 = 1 := by
  rw [saddle_forces_cot hθ hsad, abs_neg, abs_of_nonneg (Real.sqrt_nonneg 3),
      hsad] at hc
  linarith [hc]
end OneLoopPrefactorInvariance
