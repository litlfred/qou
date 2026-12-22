/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevIntegral.Defs

/-!
# `e^{at} ≠ 1` below the first zero above the real axis

Archimedean step: T3 `exp_mul_ne_one`
-/

set_option autoImplicit false

open MeasureTheory Set Filter Topology Metric

namespace Complex.Faddeev

variable {a : ℂ}

/-- `e^{at} ≠ 1` below the first zero above the real axis. -/
theorem exp_mul_ne_one {a t : ℂ} (ha : 0 < a.re) (h0 : 0 < t.im) (h : t.im * normSq a < 2 * Real.pi * a.re) :
    exp (a * t) ≠ 1 := by
  intro h1
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 h1
  have h2 : (normSq a : ℂ) * t = n * (2 * Real.pi * I) * (starRingEnd ℂ) a := by
    rw [normSq_eq_conj_mul_self, mul_assoc, hn]; ring
  have h3 : normSq a * t.im = n * (2 * Real.pi * a.re) := by
    have := congrArg im h2
    simp at this
    linarith
  have hpos : 0 < normSq a := normSq_pos.2 (by rintro rfl; simp at ha)
  have hp : 0 < 2 * Real.pi * a.re := by positivity
  have h4 : (0:ℝ) < n := by
    by_contra hc
    push_neg at hc
    nlinarith [mul_pos hpos h0]
  have h5 : (1:ℝ) ≤ n := by exact_mod_cast (Int.cast_pos.1 h4 : (0:ℤ) < n)
  nlinarith

end Complex.Faddeev
