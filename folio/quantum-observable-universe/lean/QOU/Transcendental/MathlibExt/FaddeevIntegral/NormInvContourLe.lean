/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# On the contour `|1/t| ≤ 1/c`

Archimedean step: T3 `norm_inv_contour_le`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {c : ℝ}

/-- On the contour `|1/t| ≤ 1/c`. -/
theorem norm_inv_contour_le {c : ℝ} (hc : 0 < c) (x : ℝ) : ‖(contour c x)⁻¹‖ ≤ c⁻¹ := by
  rw [norm_inv]
  refine inv_anti₀ hc ?_
  have := abs_im_le_norm (contour c x); rw [contour_im, abs_of_pos hc] at this; exact this

end Complex.Faddeev
