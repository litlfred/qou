import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.ExpHalfPi

/-!
# `EvenPeriodic.ray_sub_ray`

A step of `DualSeries`.

Archimedean step: T2 EvenPeriodic.ray_sub_ray
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- The difference of the two rays is the partial theta series of the transform. -/
theorem EvenPeriodic.ray_sub_ray (h : EvenPeriodic N g) {w : ℂ} (hw : 0 < w.im) {b₁ b₂ : ℝ}
    (h1 : 0 < b₁) (h2 : b₁ < w.arg) (h3 : w.arg < b₂) (h4 : b₂ < π) :
    2 * N * exp (3 / 2 * log w) * (ray (theta g) (-1 / 2) (-3 / 2) b₁ w -
      ray (theta g) (-1 / 2) (-3 / 2) b₂ w) =
    exp (π / 4 * I) / (Real.sqrt 2 * N) * (medConst (-3 / 2) *
      partialTheta (PartialTheta.four N g) (flipPoint N w)) := by
  have hw0 : w ≠ 0 := fun h => by simp [h] at hw
  have k1 := ray_flip (theta_flip h) hw h1 (by linarith) (Or.inl ⟨rfl, h2⟩)
  have k2 := ray_flip (theta_flip h) hw (by linarith) h4 (Or.inr ⟨rfl, h3⟩)
  rw [flip_factor h.pos, exp_half_pi _ (Or.inl rfl)] at k1
  rw [flip_factor h.pos, exp_half_pi _ (Or.inr rfl)] at k2
  rw [exp_invFlip h.pos, exp_log hw0, show (-3 / 2 + 1 : ℝ) = -1 / 2 by norm_num] at k1 k2
  have him : 0 < (flipPoint N w).im := by
    rw [flipPoint, dual_im h.pos]
    have : 0 < ‖w‖ := norm_pos_iff.2 hw0
    have : (0 : ℝ) < N := by exact_mod_cast h.pos
    positivity
  have harg : (flipPoint N w).arg = π - w.arg := by
    have hlog : (invFlip (Real.log (4 * N ^ 2)) (log w)).im = π - w.arg := by
      simp [invFlip, log_im]; ring
    rw [← exp_log hw0, ← exp_invFlip h.pos, ← log_im, log_exp, hlog, exp_log hw0]
    · rw [hlog]; linarith
    · rw [hlog]; linarith
  rw [h.four.partialTheta_eq_rays him (b₁ := π - b₂) (b₂ := π - b₁) (by linarith)
    (by rw [harg]; linarith) (by rw [harg]; linarith) (by linarith),
    mul_inv_cancel_left₀ medConst_ne', mul_add, k1, k2]
  push_cast
  linear_combination (2 * N * exp (3 / 2 * log w) * (ray (theta g) (-1 / 2) (-3 / 2) b₁ w -
      ray (theta g) (-1 / 2) (-3 / 2) b₂ w)) * I_sq

end MathlibExt.PartialTheta
