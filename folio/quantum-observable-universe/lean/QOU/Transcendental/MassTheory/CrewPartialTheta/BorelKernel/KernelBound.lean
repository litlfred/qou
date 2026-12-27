import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.SummableKerCoeff

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `kernel_bound`

A step of `BorelKernel`.

Archimedean step: T2 kernel_bound
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem kernel_bound (q : ℝ) (hq : 0 ≤ q) (x : ℂ) (hx : ‖x‖ ≤ 1 / 2) :
    ‖(1 - x) ^ ((-q : ℝ) : ℂ)‖ ≤ (1 / 2 : ℝ) ^ (-q) * ‖x‖ ^ 0 := by
  rw [pow_zero, mul_one]
  refine norm_cpow_neg_le (by norm_num) ?_ hq
  have := norm_sub_norm_le (1 : ℂ) x
  rw [norm_one] at this; linarith

end MathlibExt.PartialTheta
