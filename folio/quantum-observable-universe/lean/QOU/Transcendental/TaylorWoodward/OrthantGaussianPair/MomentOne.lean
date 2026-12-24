/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.OrthantGaussianPair.MassEmpty

set_option autoImplicit false

/-!
# The derivative of the Gaussian integral over the orthant, and its value in dimension two: `moment_one`
-/

namespace MathlibExt.OrthantGaussian

open MeasureTheory Set Filter Topology

noncomputable section

variable {n : ℕ}

/-- the first moment on the half-line -/
theorem moment_one {C : Fin 1 → Fin 1 → ℝ} (h : Unital C) : 2 * moment C 0 = 1 := by
  have := parts_mass h 0
  rw [mass_empty] at this
  simpa [h.diag] using this

end

end MathlibExt.OrthantGaussian
