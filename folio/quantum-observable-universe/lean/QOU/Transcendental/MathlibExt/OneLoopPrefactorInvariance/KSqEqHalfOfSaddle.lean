import QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance.CPowFourEqThird
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.Complex.Basic

/-!
# `OneLoopPrefactorInvariance`, step 8 of 9: `k_sq_eq_half_of_saddle`

Split from `QOU.Transcendental.MathlibExt.OneLoopPrefactorInvariance` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 k_sq_eq_half_of_saddle
-/

namespace OneLoopPrefactorInvariance
open Real

/-- **`k = 2^{−1/2}` is forced by the saddle condition alone.**

`c_σ = 2 sin θ*·|cot θ*|^{−1/2}` and `|τ| = |cot θ*|/2`, so in `k := c_σ·√|τ|`
the Hessian cancels *before it is evaluated*.  No `θ ∈ (π/2, π)`, no `cot θ* =
−√3`, no trace field, no manifold — only `2 sin θ* = 1`.

This is why the `4₁` calibration was never carrying information. -/
theorem k_sq_eq_half_of_saddle {θ c k : ℝ} (hsad : 2 * Real.sin θ = 1)
    (hc : c ^ 2 * |Real.cos θ / Real.sin θ| = (2 * Real.sin θ) ^ 2)
    (hk : k = c * Real.sqrt (|Real.cos θ / Real.sin θ| / 2)) :
    k ^ 2 = 1 / 2 := by
  have hnn : (0:ℝ) ≤ |Real.cos θ / Real.sin θ| / 2 := by positivity
  rw [hk, mul_pow, Real.sq_sqrt hnn]
  have hsplit : c ^ 2 * (|Real.cos θ / Real.sin θ| / 2)
      = c ^ 2 * |Real.cos θ / Real.sin θ| / 2 := by ring
  rw [hsplit, hc, hsad]
  norm_num

end OneLoopPrefactorInvariance
