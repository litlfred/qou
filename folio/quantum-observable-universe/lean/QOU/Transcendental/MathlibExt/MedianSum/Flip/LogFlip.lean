import QOU.Transcendental.MathlibExt.MedianSum.Ray

/-!
# The substitution `t ↦ -1/(c²t)` in the ray integral: `log_flip`

A step of `Flip`.

Archimedean step: T2 log_flip
-/

set_option autoImplicit false

open Complex MeasureTheory Set Filter Topology

namespace MathlibExt.MedianSum

/-- The coordinate `log(-1/(c²t))`, `L = log c²`. -/
noncomputable def invFlip (L : ℝ) (ζ : ℂ) : ℂ := -ζ + Real.pi * I - L

/-- The logarithm of `1 - t/w` in terms of that of `1 - w/t`. -/
theorem log_flip {W ζ : ℂ} {s : ℝ} (hs : s = 1 ∧ ζ.im < W.im ∨ s = -1 ∧ W.im < ζ.im)
    (h : |W.im - ζ.im| < Real.pi) :
    1 - exp (ζ - W) ≠ 0 ∧ 1 - exp (W - ζ) ≠ 0 ∧
    log (1 - exp (ζ - W)) = ζ - W + s * Real.pi * I + log (1 - exp (W - ζ)) := by
  obtain ⟨g1, g2⟩ := abs_lt.1 h
  have him : (1 - exp (W - ζ)).im = -(Real.exp (W - ζ).re * Real.sin (W.im - ζ.im)) := by
    rw [sub_im, one_im, exp_im, sub_im]; ring
  have he : exp (s * Real.pi * I) = -1 := by
    rcases hs with ⟨rfl, -⟩ | ⟨rfl, -⟩
    · simp
    · rw [show ((-1 : ℝ) : ℂ) * Real.pi * I = -(Real.pi * I) by push_cast; ring, exp_neg,
          exp_pi_mul_I]
      norm_num
  have hy : 1 - exp (W - ζ) ≠ 0 := fun h0 => by
    have h1 : (1 - exp (W - ζ)).im = 0 := by rw [h0]; rfl
    rw [him, neg_eq_zero, mul_eq_zero] at h1
    rcases h1 with h1 | h1
    · exact (Real.exp_pos _).ne' h1
    · rcases hs with ⟨-, hs⟩ | ⟨-, hs⟩
      · exact (Real.sin_pos_of_pos_of_lt_pi (sub_pos.2 hs) g2).ne' h1
      · exact (Real.sin_neg_of_neg_of_neg_pi_lt (sub_neg.2 hs) g1).ne h1
  have hexp : exp (ζ - W + s * Real.pi * I + log (1 - exp (W - ζ))) = 1 - exp (ζ - W) := by
    rw [exp_add, exp_add, exp_log hy, he, show W - ζ = -(ζ - W) by ring, exp_neg]
    have := exp_ne_zero (ζ - W)
    field_simp; ring
  have hx : 1 - exp (ζ - W) ≠ 0 := by rw [← hexp]; exact exp_ne_zero _
  refine ⟨hx, hy, ?_⟩
  rw [← hexp, log_exp]
  all_goals
    simp only [add_im, sub_im, mul_im, ofReal_re, ofReal_im, I_re, I_im, mul_zero, mul_one,
        zero_mul,
      add_zero, zero_add, mul_re, sub_zero, log_im]
    rcases hs with ⟨rfl, hs⟩ | ⟨rfl, hs⟩
  · have h2 : -Real.pi < (1 - exp (W - ζ)).arg := neg_pi_lt_arg _
    linarith
  · have h2 : 0 ≤ (1 - exp (W - ζ)).arg := arg_nonneg_iff.2 (by
      rw [him]
      have := Real.sin_neg_of_neg_of_neg_pi_lt (sub_neg.2 hs) g1
      nlinarith [Real.exp_pos (W - ζ).re])
    linarith
  · have h2 : (1 - exp (W - ζ)).arg < 0 := arg_neg_iff.2 (by
      rw [him]
      have := Real.sin_pos_of_pos_of_lt_pi (sub_pos.2 hs) g2
      nlinarith [Real.exp_pos (W - ζ).re, mul_pos (Real.exp_pos (W - ζ).re) this])
    linarith
  · have h2 := arg_le_pi (1 - exp (W - ζ))
    linarith

end MathlibExt.MedianSum
