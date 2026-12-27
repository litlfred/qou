import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.EvenPeriodicThetaDual

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `EvenPeriodic.dualExp`

A step of `ThetaDual`.

Archimedean step: T2 EvenPeriodic.dualExp
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.dualExp (h : EvenPeriodic N g) :
    DualExp (theta g) (-3 / 2 : ℝ) (rate N) (dualCoeff N g) where
  lam_pos := by
    have : (0 : ℝ) < N := by exact_mod_cast h.pos
    have := Real.pi_pos
    unfold rate; positivity
  zero := by simp [dualCoeff, h.qCoeff_four.zero]
  hasSum ζ h0 h1 := by
    have ht : 0 < (exp ζ).im := by
      rw [exp_im]; exact mul_pos (Real.exp_pos _) (Real.sin_pos_of_pos_of_lt_pi h0 h1)
    have hN : (0 : ℝ) < N := by exact_mod_cast h.pos
    have him : 0 < (-1 / (4 * N ^ 2 * exp ζ) : ℂ).im := by
      rw [dual_im h.pos]
      have : 0 < ‖exp ζ‖ := norm_pos_iff.2 (exp_ne_zero _)
      positivity
    have h2 := (hasSum_theta_sq h.qCoeff_four him).mul_left (exp (π / 4 * I) / (Real.sqrt 2 * N))
    convert h2 using 1
    · funext m
      rw [exp_neg ζ, dual_exp_eq, dualCoeff]; ring
    · rw [h.theta_dual ht, ← half_pow h.pos h0 h1]; ring

end MathlibExt.PartialTheta
