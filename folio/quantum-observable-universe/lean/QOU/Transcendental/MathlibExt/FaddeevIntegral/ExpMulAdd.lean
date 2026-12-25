/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# Addition formula for `e^{2πi w b}`

Archimedean step: T3 `expMul_add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- Addition formula for `e^{2πi w b}`. -/
theorem expMul_add (b w v : ℂ) : expMul b (w + v) = expMul b w * exp (2 * Real.pi * I * (v * b)) := by
  unfold expMul; rw [← exp_add]; congr 1; ring

end Complex.Faddeev
