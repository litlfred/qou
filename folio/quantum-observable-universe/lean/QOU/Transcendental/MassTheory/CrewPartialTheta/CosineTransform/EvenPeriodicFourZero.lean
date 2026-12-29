import MathlibExt.PartialTheta
import QOU.Transcendental.MathlibExt.MedianSum.QSeries
import QOU.Transcendental.MathlibExt.MedianSum.BorelRay
import QOU.Transcendental.MathlibExt.MedianSum.CuspDecay
import QOU.Transcendental.MathlibExt.MedianSum.CoeffBound
import Mathlib.NumberTheory.ModularForms.JacobiTheta.TwoVariable

/-!
# `EvenPeriodic.four_zero`

A step of `CosineTransform`.

Archimedean step: T2 EvenPeriodic.four_zero
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

/-- The finite cosine transform of `g`. -/
noncomputable def four (N : ℕ) (g : ℤ → ℂ) (l : ℤ) : ℂ :=
  ∑ m ∈ Finset.range N, g m * cos (2 * π * m * l / N)

end MathlibExt.PartialTheta

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.four_zero (h : EvenPeriodic N g) : four N g 0 = 0 := by
  simp [four, h.mean]

end MathlibExt.PartialTheta
