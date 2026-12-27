import QOU.Transcendental.MassTheory.CrewPartialTheta.Source.HasSumPts

/-!
# Resurgence of partial theta series: the functions of the source: `pts_one`

A step of `Source`.

Archimedean step: T2 pts_one
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

theorem pts_one (b : ℕ) (g : ℤ → ℂ) (z : ℂ) : pts 1 0 b g z = partialTheta g (z / b) := by
  rw [pts, partialTheta, Nat.cast_one, show (-(1 / 2) : ℝ) = -1 / 2 by ring]; simp

end QOU.MassTheory.CrewPartialTheta
