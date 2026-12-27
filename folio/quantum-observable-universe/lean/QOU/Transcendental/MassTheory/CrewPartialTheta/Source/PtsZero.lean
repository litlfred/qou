import QOU.Transcendental.MassTheory.CrewPartialTheta.Source.PtsOne

/-!
# Resurgence of partial theta series: the functions of the source: `pts_zero`

A step of `Source`.

Archimedean step: T2 pts_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

theorem pts_zero (b : ℕ) (g : ℤ → ℂ) (z : ℂ) : pts 0 0 b g z = theta g (z / b) := by
  rw [pts, theta]; simp

end QOU.MassTheory.CrewPartialTheta
