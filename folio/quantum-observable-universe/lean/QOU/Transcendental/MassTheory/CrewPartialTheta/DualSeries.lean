import QOU.Transcendental.MassTheory.CrewPartialTheta.DualSeries.PowLeft

/-!
# Resurgence of partial theta series: the partial theta series and its dual

A step of `Theorem12`.

Archimedean step: T2 EvenPeriodic.partialTheta_dual
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

/-- **The partial theta series through one ray and the transformed series.** -/
theorem EvenPeriodic.partialTheta_dual (h : EvenPeriodic N g) {w : ℂ} (hw : 0 < w.im)
    (hr : w.re ≠ 0) : partialTheta g w =
    2 / medConst (-3 / 2) * ray (theta g) (-1 / 2) (-3 / 2) (π / 2) w -
      1 / (2 * Real.sqrt 2 * N ^ 2) * (1 / (I * w)) ^ (3 / 2 : ℂ) *
        partialTheta (PartialTheta.four N g) (flipPoint N w) := by
  have hw0 : w ≠ 0 := fun h => by simp [h] at hw
  have hπ := Real.pi_pos
  have hN : (N : ℂ) ≠ 0 := by exact_mod_cast h.pos.ne'
  have h20 : (Real.sqrt 2 : ℂ) ≠ 0 := by
    have : (0 : ℝ) < Real.sqrt 2 := by positivity
    exact_mod_cast this.ne'
  have ha0 : 0 < w.arg := by
    refine lt_of_le_of_ne (arg_nonneg_iff.2 hw.le) fun h => ?_
    have := (arg_eq_zero_iff.1 h.symm).2; linarith
  have ha1 : w.arg < π := by
    refine lt_of_le_of_ne (arg_le_pi w) fun h => ?_
    have := (arg_eq_pi_iff.1 h).2; linarith
  have hm := medConst_ne'
  have he := exp_ne_zero (3 / 2 * log w)
  rcases lt_or_gt_of_ne hr with h1 | h1
  · have h2 : π / 2 < w.arg := by
      by_contra h2
      have := abs_arg_le_pi_div_two_iff.1 (abs_le.2 ⟨by linarith, not_lt.1 h2⟩)
      linarith
    have k1 := h.ray_sub_ray hw (b₁ := π / 2) (b₂ := (w.arg + π) / 2) (by linarith) h2 (by linarith)
      (by linarith)
    rw [h.partialTheta_eq_rays hw (b₁ := π / 2) (b₂ := (w.arg + π) / 2) (by linarith) h2
        (by linarith)
      (by linarith), pow_left h2, exp_neg]
    generalize partialTheta (PartialTheta.four N g) (flipPoint N w) = T at *
    generalize medConst (-3 / 2) = m at *
    generalize exp (3 / 2 * log w) = W at *
    generalize ray (theta g) (-1 / 2) (-3 / 2) ((w.arg + π) / 2) w = B at *
    generalize ray (theta g) (-1 / 2) (-3 / 2) (π / 2) w = A at *
    field_simp at k1 ⊢
    linear_combination (-1) * k1
  · have h2 : w.arg < π / 2 := by
      have := abs_arg_lt_pi_div_two_iff.2 (Or.inl h1)
      exact (abs_lt.1 this).2
    have k1 := h.ray_sub_ray hw (b₁ := w.arg / 2) (b₂ := π / 2) (by linarith) (by linarith) h2
      (by linarith)
    rw [h.partialTheta_eq_rays hw (b₁ := w.arg / 2) (b₂ := π / 2) (by linarith) (by linarith) h2
      (by linarith), pow_right ha0 h2, exp_neg]
    generalize partialTheta (PartialTheta.four N g) (flipPoint N w) = T at *
    generalize medConst (-3 / 2) = m at *
    generalize exp (3 / 2 * log w) = W at *
    generalize ray (theta g) (-1 / 2) (-3 / 2) (w.arg / 2) w = B at *
    generalize ray (theta g) (-1 / 2) (-3 / 2) (π / 2) w = A at *
    field_simp at k1 ⊢
    linear_combination k1

end MathlibExt.PartialTheta
