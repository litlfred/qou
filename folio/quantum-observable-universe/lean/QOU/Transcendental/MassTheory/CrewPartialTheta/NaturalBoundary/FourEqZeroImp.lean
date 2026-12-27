import QOU.Transcendental.MassTheory.CrewPartialTheta.LimitFormula
import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.Asymptotic
import Mathlib.Analysis.Normed.Group.Tannery

/-!
# Resurgence of partial theta series: the natural boundary: `four_eq_zero_imp`

A step of `NaturalBoundary`.

Archimedean step: T2 four_eq_zero_imp
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum Asymptotics
open QOU.MassTheory.McSpiritRolenModularResurgence (IsAsymptoticAt isAsymptoticAt_of_large
  ray_asymptotic)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem four_eq_zero_imp (h : EvenPeriodic N g) (h0 : ∀ l : ℕ, four N g l = 0) (n : ℕ) :
    g n = 0 := by
  have h1 : ∀ t : ℂ, 0 < t.im → theta g t = 0 := fun t ht => by
    have hN : (0 : ℝ) < N := by exact_mod_cast h.pos
    have him : 0 < (-1 / (4 * N ^ 2 * t) : ℂ).im := by
      rw [dual_im h.pos]
      have : 0 < ‖t‖ := norm_pos_iff.2 fun h => by simp [h] at ht
      positivity
    have h2 := (hasSum_theta_nat h.qCoeff_four him).unique
      (hasSum_zero.congr_fun fun l => by simp [h0 l])
    rw [h.theta_dual ht, h2, mul_zero]
  have h2 := norm_coeff_le h.qCoeff (fun z hz => hasSum_theta_sq h.qCoeff hz) one_pos (M := 0)
    (fun z hz => by rw [h1 z (by rw [hz]; exact one_pos), norm_zero]) (n * n)
  rw [zero_mul, sq_sq] at h2
  exact norm_le_zero_iff.1 h2

end MathlibExt.PartialTheta
