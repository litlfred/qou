import QOU.Transcendental.MathlibExt.FaddeevStateShift.Defs

/-!
# `FaddeevStateShift`, step 1 of 5: `dslope_ne_zero`

One archimedean step per module; the overview is in `FaddeevStateShift.lean`.

Archimedean step: T2 dslope_ne_zero
-/

set_option autoImplicit false

namespace Complex.Faddeev

open Set Filter Topology MeasureTheory Metric

/-- `(1 − e^{2πi b w})/w` has no zero for `|Re w| < Re b⁻¹`. -/
theorem dslope_ne_zero {b w : ℂ} (hb : 0 < b.re) (hw : |w.re| < b⁻¹.re) :
    dslope exp 0 (2 * Real.pi * I * b * w) ≠ 0 := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  rcases eq_or_ne w 0 with rfl | hw0
  · rw [mul_zero, dslope_same, Complex.deriv_exp]; exact exp_ne_zero _
  have hu : 2 * Real.pi * I * b * w ≠ 0 := mul_ne_zero (mul_ne_zero two_pi_I_ne_zero hb0) hw0
  rw [dslope_of_ne _ hu, slope_def_field, sub_zero, exp_zero]
  refine div_ne_zero (fun h => ?_) hu
  obtain ⟨n, hn⟩ := exp_eq_one_iff.1 (sub_eq_zero.1 h)
  have h3 : w = n * b⁻¹ := by
    have h2 : b * w = n := mul_left_cancel₀ two_pi_I_ne_zero (by linear_combination hn)
    rw [← h2]; field_simp
  have h4 : w.re = n * b⁻¹.re := by rw [h3]; simp
  have hn0 : n ≠ 0 := by rintro rfl; exact hw0 (by simpa using h3)
  have : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn0
  have hp : 0 < b⁻¹.re := (abs_nonneg _).trans_lt hw
  rw [h4, abs_mul, abs_of_pos hp] at hw
  nlinarith

end Complex.Faddeev
