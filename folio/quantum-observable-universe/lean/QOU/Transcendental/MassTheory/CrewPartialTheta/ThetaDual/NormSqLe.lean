import QOU.Transcendental.MassTheory.CrewPartialTheta.CosineTransform

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `norm_sq_le`

A step of `ThetaDual`.

Archimedean step: T2 norm_sq_le
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem norm_sq_le {C : ℝ} (hC : 0 ≤ C) (h : ∀ n, ‖g n‖ ≤ C) (n : ℕ) : ‖sq g n‖ ≤ C := by
  rw [sq]; split_ifs
  · exact h _
  · simpa using hC

end MathlibExt.PartialTheta
