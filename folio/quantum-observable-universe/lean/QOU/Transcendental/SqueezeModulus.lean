import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Core.SqueezeModulus

/-!
# The squeeze theorem as an error estimate, and where it needs Archimedes: the archimedean step

The algebraic part of this module lives in `QOU.Core.SqueezeModulus` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `abs_log_sub_log_le_log_of_le_mul`; `abs_scaled_log_sub_le` is its
scaled form. Where the Archimedean property itself enters is an algebraic question about ordered
rings, answered in Core.

Archimedean step: T3 abs_log_sub_log_le_log_of_le_mul
-/

namespace QOU.MathlibExt.SqueezeModulus

/-- **Max-term squeeze, log form.** If `0 < T ≤ S ≤ N·T`, then
`|log S − log T| ≤ log N`. This is the step that turns "the sum of a positive
Kashaev state sum lies between its largest term and `N` times it" into the
error `log N` (and, after scaling by `2π/N`, into `2π·log N / N`). -/
theorem abs_log_sub_log_le_log_of_le_mul {T S N : ℝ} (hT : 0 < T) (hTS : T ≤ S)
    (hSN : S ≤ N * T) : |Real.log S - Real.log T| ≤ Real.log N := by
  have hS : 0 < S := lt_of_lt_of_le hT hTS
  have hN : 0 < N := by
    by_contra h
    push_neg at h
    have : N * T ≤ 0 := mul_nonpos_of_nonpos_of_nonneg h hT.le
    linarith
  have hlow : Real.log T ≤ Real.log S := Real.log_le_log hT hTS
  have hup : Real.log S ≤ Real.log N + Real.log T := by
    rw [← Real.log_mul hN.ne' hT.ne']
    exact Real.log_le_log hS hSN
  rw [abs_le]
  constructor <;> linarith

/-- Scaled form: with the Kashaev normalisation `c / N` (`c = 2π` in the volume
conjecture), the scaled logs of the sum and of the largest term differ by at most
`c · log N / N`. -/
theorem abs_scaled_log_sub_le {T S N c : ℝ} (hT : 0 < T) (hTS : T ≤ S)
    (hSN : S ≤ N * T) (hN : 0 < N) (hc : 0 ≤ c) :
    |c / N * Real.log S - c / N * Real.log T| ≤ c / N * Real.log N := by
  rw [← mul_sub, abs_mul, abs_of_nonneg (div_nonneg hc hN.le)]
  exact mul_le_mul_of_nonneg_left (abs_log_sub_log_le_log_of_le_mul hT hTS hSN)
    (div_nonneg hc hN.le)

end QOU.MathlibExt.SqueezeModulus
