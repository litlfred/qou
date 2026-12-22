/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Imaginary part of the period

Archimedean step: T3 `expPeriod_im`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- Imaginary part of the period. -/
theorem expPeriod_im (a : ℂ) : (expPeriod a).im = 2 * Real.pi * a.re / normSq a := by
  unfold expPeriod; rw [div_im]; simp

end Complex.Faddeev
