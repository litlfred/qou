/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.NormInvExpSubOneLe

/-!
# Exponential decay of the integrand away from `Re (a t) = 0`

Archimedean step: T3 `norm_integrand_le_tail`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a w : ℂ}

/-- Exponential decay of the integrand away from `Re (a t) = 0`. -/
theorem norm_integrand_le_tail {M ε : ℝ} (hε0 : ε ≤ w.re) (hε1 : w.re + ε ≤ a.re) {t : ℂ}
    (ht : |t.im| ≤ M) (hu : 1 ≤ |(a * t).re|) :
    ‖exp (w * t) * expInv a t‖ ≤ 2 * Real.exp (|w.im| * M + |a.im| * M) * Real.exp (-(ε * |t.re|)) := by
  obtain ⟨h9, h10⟩ := norm_inv_exp_sub_one_le hu
  have haim : |a.im * t.im| ≤ |a.im| * M := by rw [abs_mul]; gcongr
  have hwim : |w.im * t.im| ≤ |w.im| * M := by rw [abs_mul]; gcongr
  have l1 := abs_le.1 haim
  have l2 := abs_le.1 hwim
  have hn : 0 ≤ |a.im| * M := (abs_nonneg _).trans haim
  unfold expInv
  rw [norm_mul, norm_exp, mul_re]
  rw [mul_re] at h10
  rw [mul_assoc, ← Real.exp_add]
  rcases le_total 0 t.re with h11 | h11
  · calc _ ≤ Real.exp (w.re * t.re - w.im * t.im) * (2 * Real.exp (-(a.re * t.re - a.im * t.im))) := by gcongr
      _ = 2 * Real.exp ((w.re * t.re - w.im * t.im) + -(a.re * t.re - a.im * t.im)) := by
        rw [Real.exp_add]; ring
      _ ≤ _ := by
        refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.2 ?_) (by norm_num)
        rw [abs_of_nonneg h11]
        nlinarith [mul_le_mul_of_nonneg_right hε1 h11]
  · calc _ ≤ Real.exp (w.re * t.re - w.im * t.im) * 2 := by gcongr
      _ ≤ Real.exp (|w.im| * M + |a.im| * M + -(ε * |t.re|)) * 2 := by
        refine mul_le_mul_of_nonneg_right (Real.exp_le_exp.2 ?_) (by norm_num)
        rw [abs_of_nonpos h11]
        nlinarith [mul_le_mul_of_nonpos_right hε0 h11]
      _ = _ := mul_comm _ _

end Complex.Faddeev
