import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance.CSqSqrtThreeOfSaddle
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic

/-!
# `OneLoopPrefactorInvariance`, step 7 of 9: `c_pow_four_eq_third`

Split from `QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 c_pow_four_eq_third
-/

namespace OneLoopPrefactorInvariance
open Real

/-- **`c_σ = 3^{−1/4}`, with no freedom.**  Stated as `c_σ⁴ = 1/3` to stay
inside `npow`. -/
theorem c_pow_four_eq_third {θ c : ℝ} (hθ : θ ∈ Set.Ioo (π / 2) π)
    (hsad : 2 * Real.sin θ = 1)
    (hc : c ^ 2 * |Real.cos θ / Real.sin θ| = (2 * Real.sin θ) ^ 2) :
    c ^ 4 = 1 / 3 := by
  have h := c_sq_sqrt_three_of_saddle hθ hsad hc
  have h3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  nlinarith [h, h3]
end OneLoopPrefactorInvariance
