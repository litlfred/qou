import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.Linarith

/-!
# Distance from `1` along a radius

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 half_norm_le
-/

set_option autoImplicit false
open Complex

namespace OddDistribution

/-- On the segment `[0, 1]·c`, `|c| = 1`, the distance to `1` is at least half that of `c`. -/
theorem half_norm_le {c : ℂ} (hc : ‖c‖ = 1) {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    ‖1 - c‖ / 2 ≤ ‖1 - c * x‖ := by
  have h2 : ‖1 - c‖ ≤ ‖1 - c * x‖ + (1 - x) := by
    calc ‖1 - c‖ = ‖(1 - c * x) + c * (x - 1)‖ := by ring_nf
      _ ≤ ‖1 - c * x‖ + ‖c * (x - 1)‖ := norm_add_le _ _
      _ = _ := by
        rw [norm_mul, hc, one_mul, ← ofReal_one, ← ofReal_sub, norm_real, Real.norm_eq_abs,
          abs_sub_comm, abs_of_nonneg (by linarith)]
  have h3 : 1 - x ≤ ‖1 - c * x‖ := by
    have := norm_sub_norm_le (1 : ℂ) (c * x)
    rwa [norm_one, norm_mul, hc, one_mul, norm_real, Real.norm_eq_abs, abs_of_nonneg h0] at this
  linarith

end OddDistribution
