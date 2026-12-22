/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Faddeev's integral: the least number of steps to the left

Archimedean step: T3 `leftSteps_le_iff`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- `leftSteps b w` is the least `m` with `0 < Re (w + m b)`. -/
theorem leftSteps_le_iff {b w : ℂ} (hb : 0 < b.re) (m : ℕ) : leftSteps b w ≤ m ↔ 0 < (w + m * b).re := by
  rw [leftSteps, Int.toNat_le, Int.add_one_le_iff, Int.floor_lt, div_lt_iff₀ hb]
  simp only [add_re, mul_re, natCast_re, natCast_im, zero_mul, sub_zero, Int.cast_natCast]
  constructor <;> intro h <;> linarith

end Complex.Faddeev
