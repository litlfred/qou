/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulAddInv

/-!
# `e^{2πi w/b}` has period `b`

Archimedean step: T3 `expMul_inv_add`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {b w : ℂ}

/-- `e^{2πi w/b}` has period `b`. -/
theorem expMul_inv_add (hb0 : b ≠ 0) (w : ℂ) : expMul b⁻¹ (w + b) = expMul b⁻¹ w := by
  have := expMul_add_inv (inv_ne_zero hb0) w
  rwa [inv_inv] at this

end Complex.Faddeev
