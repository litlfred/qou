/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulNeOne

/-!
# The denominator has no zero on an admissible line

Archimedean step: T3 `LineBelow.ne`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- The denominator has no zero on an admissible line. -/
theorem LineBelow.ne {c : ℝ} {a : ℂ} (h : LineBelow c a) (x : ℝ) : exp (a * contour c x) - 1 ≠ 0 :=
  sub_ne_zero.2 (exp_mul_ne_one h.2.1 (by rw [contour_im]; exact h.1) (by rw [contour_im]; exact h.2.2))

end Complex.Faddeev
