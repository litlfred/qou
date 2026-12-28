import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.PoleEq

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `step_pos`

A step of `BorelKernel`.

Archimedean step: T2 step_pos
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem step_pos {N b : ℕ} (hN : 0 < N) (hb : 0 < b) : 0 < step N b := by
  have : (0 : ℝ) < N := by exact_mod_cast hN
  have : (0 : ℝ) < b := by exact_mod_cast hb
  have := Real.pi_pos
  unfold step; positivity

end MathlibExt.PartialTheta
