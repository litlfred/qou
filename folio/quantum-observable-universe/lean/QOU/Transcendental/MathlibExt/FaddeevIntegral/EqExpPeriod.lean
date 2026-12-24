/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs
import QOU.Transcendental.MathlibExt.FaddeevIntegral.ExpPeriodIm
import QOU.Transcendental.MathlibExt.FaddeevIntegral.MulExpPeriod

/-!
# The period is the only zero of `e^{at}-1` at height between `0` and twice its own

Archimedean step: T3 `eq_expPeriod`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- The period is the only zero of `e^{at}-1` at height between `0` and twice its own. -/
theorem eq_expPeriod (ha : 0 < a.re) {t : ℂ} (h0 : 0 < t.im) (h1 : t.im < 2 * (expPeriod a).im) (h : exp (a * t) = 1) :
    t = expPeriod a := by
  have ha0 : a ≠ 0 := by rintro rfl; simp at ha
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 h
  have ht : t = n * expPeriod a := by
    apply mul_left_cancel₀ ha0
    rw [hn, ← mul_expPeriod ha0]; ring
  have hP : 0 < (expPeriod a).im := by rw [expPeriod_im]; have := normSq_pos.2 ha0; positivity
  have h2 : t.im = n * (expPeriod a).im := by rw [ht]; simp
  rw [h2] at h0 h1
  have h3 : (0:ℝ) < n := by by_contra hc; push_neg at hc; nlinarith
  have h4 : (n:ℝ) < 2 := by by_contra hc; push_neg at hc; nlinarith
  have h5 : n = 1 := by
    have : (0:ℤ) < n := by exact_mod_cast h3
    have : n < (2:ℤ) := by exact_mod_cast h4
    omega
  rw [ht, h5]; simp

end Complex.Faddeev
