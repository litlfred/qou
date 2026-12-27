import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.FlipFactor

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `exp_half_pi`

A step of `DualSeries`.

Archimedean step: T2 exp_half_pi
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem exp_half_pi (s : ℝ) (hs : s = 1 ∨ s = -1) : exp (-(3 / 2 * s) * (π * I)) = s * I := by
  have h2 : exp (3 / 2 * (π * I)) = -I := by
    rw [show 3 / 2 * (π * I) = π * I + π / 2 * I by ring, exp_add, exp_pi_mul_I,
      exp_pi_div_two_mul_I]; ring
  rcases hs with rfl | rfl
  · rw [show -(3 / 2 * ((1 : ℝ) : ℂ)) * (π * I) = -(3 / 2 * (π * I)) by push_cast; ring, exp_neg,
        h2]
    simp
  · rw [show -(3 / 2 * ((-1 : ℝ) : ℂ)) * (π * I) = 3 / 2 * (π * I) by push_cast; ring, h2]
    simp

end MathlibExt.PartialTheta
