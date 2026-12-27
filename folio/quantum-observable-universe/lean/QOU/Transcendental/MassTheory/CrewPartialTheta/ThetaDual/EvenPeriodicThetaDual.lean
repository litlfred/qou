import QOU.Transcendental.MassTheory.CrewPartialTheta.ThetaDual.DualIm

/-!
# Resurgence of partial theta series: decay of the theta series on rays: `EvenPeriodic.theta_dual`

A step of `ThetaDual`.

Archimedean step: T2 EvenPeriodic.theta_dual
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem EvenPeriodic.theta_dual (h : EvenPeriodic N g) {t : ℂ} (ht : 0 < t.im) :
    theta g t = 1 / (-I * (2 * N ^ 2 * t)) ^ (1 / 2 : ℂ) *
      theta (four N g) (-1 / (4 * N ^ 2 * t)) := by
  have hN : (0 : ℝ) < N := by exact_mod_cast h.pos
  have him : 0 < (-1 / (4 * N ^ 2 * t) : ℂ).im := by
    rw [dual_im h.pos]
    have : 0 < ‖t‖ := norm_pos_iff.2 fun h => by simp [h] at ht
    positivity
  refine (hasSum_theta_nat h.qCoeff ht).unique (h.hasSum_theta ht ?_)
  refine (hasSum_theta_nat h.qCoeff_four him).congr_fun fun l => ?_
  have hN' : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  have ht0 : t ≠ 0 := fun h => by simp [h] at ht
  congr 2; field_simp; ring

end MathlibExt.PartialTheta
