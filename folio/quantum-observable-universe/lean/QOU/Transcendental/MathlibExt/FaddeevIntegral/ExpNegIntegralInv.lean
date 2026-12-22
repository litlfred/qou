/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# The integral is symmetric under `b ↦ 1/b`

Archimedean step: T3 `expNegIntegral_inv`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ} {b w : ℂ}

/-- The integral is symmetric under `b ↦ 1/b`. -/
theorem expNegIntegral_inv (c : ℝ) (b w : ℂ) : expNegIntegral c b⁻¹ w = expNegIntegral c b w := by unfold expNegIntegral faddeevIntegral; rw [inv_inv]; congr 3; ext x; ring

end Complex.Faddeev
