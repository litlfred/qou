/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.MulExpPeriod

/-!
# `e^{at}` in the rotated coordinate, centred at the pole

Archimedean step: T3 `exp_mul_rotated`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- `e^{at}` in the rotated coordinate, centred at the pole. -/
theorem exp_mul_rotated (ha : a ≠ 0) (s : ℂ) :
    exp (a * rotated (expPeriod a) s) = exp (a * I * (s - (expPeriod a).im)) := by
  have : a * rotated (expPeriod a) s = a * I * (s - (expPeriod a).im) + 2 * Real.pi * I := by
    unfold rotated; linear_combination a * re_add_im (expPeriod a) + mul_expPeriod ha
  rw [this, exp_add, exp_two_pi_mul_I, mul_one]

end Complex.Faddeev
