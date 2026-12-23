/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Faddeev's integral: shift equations of the extension

Archimedean step: T3 `expMul_eq_one_of_mul_eq_int`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- `e(wb) = 1` when `wb` is an integer. -/
theorem expMul_eq_one_of_mul_eq_int {k : ℤ} (h : w * b = k) : expMul b w = 1 := by
  unfold expMul
  rw [show w * (2 * Real.pi * I * b) = k * (2 * Real.pi * I) by rw [← h]; ring]
  exact exp_int_mul_two_pi_mul_I k

end Complex.Faddeev
