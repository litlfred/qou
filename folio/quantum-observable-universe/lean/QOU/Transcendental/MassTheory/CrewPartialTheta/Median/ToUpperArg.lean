import QOU.Transcendental.MassTheory.CrewPartialTheta.Median.ToUpperImPos

/-!
# Resurgence of partial theta series: the median sum is the partial theta series: `toUpper_arg`

A step of `Median`.

Archimedean step: T2 toUpper_arg
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem toUpper_arg {b : ℕ} (hb : 0 < b) {x : ℂ} (hx : 0 < x.re) :
    (toUpper b x).arg = π / 2 - x.arg := by
  have h0 : x ≠ 0 := fun h => by simp [h] at hx
  have hb' : (0 : ℝ) < b := by exact_mod_cast hb
  have h1 := abs_lt.1 (abs_arg_lt_pi_div_two_iff.2 (Or.inl hx))
  have h3 : toUpper b x = (((2 * π * b)⁻¹ * ‖x‖⁻¹ : ℝ) : ℂ) *
      (Real.cos (π / 2 - x.arg) + Real.sin (π / 2 - x.arg) * I) := by
    have h4 := exp_rot h0 (ε := 0) (β := π / 2 - x.arg) (by ring)
    have h5 : exp ((π / 2 - x.arg : ℝ) * I) = ‖x‖ / x * I := by
      rw [← neg_neg (((π / 2 - x.arg : ℝ) : ℂ) * I), exp_neg, h4]
      have : (‖x‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 h0).ne'
      simp only [ofReal_zero, zero_mul, exp_zero, mul_one]
      field_simp; simp
    rw [ofReal_cos, ofReal_sin, ← exp_mul_I, h5, toUpper_eq]
    have : (‖x‖ : ℂ) ≠ 0 := by exact_mod_cast (norm_pos_iff.2 h0).ne'
    push_cast; field_simp
  rw [h3, ofReal_cos, ofReal_sin, arg_mul_cos_add_sin_mul_I]
  · have : 0 < ‖x‖ := norm_pos_iff.2 h0
    have := Real.pi_pos
    positivity
  · constructor <;> linarith [Real.pi_pos]

end MathlibExt.PartialTheta
