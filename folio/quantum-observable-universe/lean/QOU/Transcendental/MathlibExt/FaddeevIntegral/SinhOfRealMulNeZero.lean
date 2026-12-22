/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.AxisDefs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpMulNeOne

/-!
# Faddeev's integral on the axis

Archimedean step: T3 `sinh_ofReal_mul_ne_zero`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

/-- `sinh (bs) sinh (s/b)` has no zero in the strip except `0` -/
theorem sinh_ofReal_mul_ne_zero {a : ℝ} (ha : 0 < a) {s : ℂ} (hs : s ≠ 0) (h0 : 0 ≤ s.im) (h1 : s.im * a < Real.pi) :
    sinh (a * s) ≠ 0 := by
  intro h
  have h2 : exp ((2 * a : ℝ) * s) = 1 := by
    have h3 : exp (a * s) = exp (-(a * s)) := by
      have : sinh (a * s) = (exp (a * s) - exp (-(a * s))) / 2 := rfl
      rw [this] at h; linear_combination 2 * h
    rw [show ((2 * a : ℝ) : ℂ) * s = a * s + a * s by push_cast; ring, exp_add]
    nth_rw 2 [h3]; rw [← exp_add, add_neg_cancel, exp_zero]
  rcases h0.eq_or_lt with h0 | h0
  · have hsr : s = (s.re : ℂ) := by apply Complex.ext <;> simp [← h0]
    rw [hsr, ← ofReal_mul, ← ofReal_exp] at h2
    have h3 : Real.exp (2 * a * s.re) = 1 := by exact_mod_cast h2
    rw [Real.exp_eq_one_iff] at h3
    have : s.re = 0 := by
      rcases mul_eq_zero.1 h3 with h4 | h4
      · linarith
      · exact h4
    exact hs (by rw [hsr, this]; simp)
  · refine exp_mul_ne_one (a := ((2 * a : ℝ) : ℂ)) (by rw [ofReal_re]; positivity) h0 ?_ h2
    rw [normSq_ofReal, ofReal_re]; nlinarith [Real.pi_pos]

end Complex.Faddeev
