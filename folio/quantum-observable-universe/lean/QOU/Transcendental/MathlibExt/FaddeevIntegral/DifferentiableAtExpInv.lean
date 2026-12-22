/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.LineBelowNe

/-!
# `1/(e^{at}-1)` is holomorphic in `a`

Archimedean step: T3 `differentiableAt_expInv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {a : ℂ}

/-- `1/(e^{at}-1)` is holomorphic in `a`. -/
theorem differentiableAt_expInv {c : ℝ} {a : ℂ} (h : LineBelow c a) (x : ℝ) : DifferentiableAt ℂ (fun a => expInv a (contour c x)) a := by
  unfold expInv
  exact DifferentiableAt.inv (by fun_prop) (h.ne x)

end Complex.Faddeev
