import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.StepPos

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `pole_pos`

A step of `BorelKernel`.

Archimedean step: T2 pole_pos
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem pole_pos {N b l : ℕ} (hN : 0 < N) (hb : 0 < b) (hl : 0 < l) : 0 < pole N b l := by
  rw [pole_eq]
  have : (0 : ℝ) < (l * l : ℕ) := by exact_mod_cast Nat.mul_pos hl hl
  exact mul_pos (step_pos hN hb) this

end MathlibExt.PartialTheta
