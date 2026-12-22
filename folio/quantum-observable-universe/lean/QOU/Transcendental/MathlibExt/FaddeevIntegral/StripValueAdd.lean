/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpNegIntegralAdd
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExistsLineBelow
import QOU.Transcendental.MathlibExt.FaddeevIntegral.StripValueEq

/-!
# The first shift equation for the strip function

Archimedean step: T3 `stripValue_add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- The first shift equation for the strip function. -/
theorem stripValue_add (hb : 0 < b.re) (h0 : 0 < w.re) (h1 : w.re < b⁻¹.re) :
    stripValue b (w + b) = (1 - expMul b w) * stripValue b w := by
  obtain ⟨c, h2, h3⟩ := exists_lineBelow hb
  rw [stripValue_eq h2 h3 (by rw [add_re]; linarith) (by rw [add_re]; linarith), stripValue_eq h2 h3 h0 (by linarith),
    expNegIntegral_add h2 h3 h0 h1]; rfl

end Complex.Faddeev
