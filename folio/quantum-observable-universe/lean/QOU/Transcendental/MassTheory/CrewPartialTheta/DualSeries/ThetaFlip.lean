import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.ExpInvFlip

/-!
# Resurgence of partial theta series: the partial theta series and its dual: `theta_flip`

A step of `DualSeries`.

Archimedean step: T2 theta_flip
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem theta_flip (h : EvenPeriodic N g) (ζ : ℂ) (h0 : 0 < ζ.im) (h1 : ζ.im < π) :
    theta g (exp ζ) * exp ((((-3 / 2 : ℝ) : ℂ) + 2) * ζ) = exp (π / 4 * I) / (Real.sqrt 2 * N) *
      theta (four N g) (exp (invFlip (Real.log (4 * N ^ 2)) ζ)) := by
  have ht : 0 < (exp ζ).im := by
    rw [exp_im]; exact mul_pos (Real.exp_pos _) (Real.sin_pos_of_pos_of_lt_pi h0 h1)
  rw [exp_invFlip h.pos, h.theta_dual ht, ← half_pow h.pos h0 h1, flipPoint]; ring

end MathlibExt.PartialTheta
