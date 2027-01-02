import Mathlib.Analysis.SpecialFunctions.Complex.Log
import MathlibExt.ModularLaw

/-!
# The logarithms along the relation `(ST)³ = 1`

Archimedean step: T3 log_relation
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

/-- The logarithms along the relation `(ST)³ = 1`: they differ by a quarter turn. -/
theorem log_relation {τ : ℂ} (h : 0 < τ.im) :
    log (-I * (τ / (τ + 1))) + log (-I * (τ + 1)) = log (-I * τ) - Real.pi / 2 * I := by
  have h1 : 0 < (τ + 1).im := by simpa using h
  have n0 : τ ≠ 0 := by rintro rfl; simp at h
  have n1 : τ + 1 ≠ 0 := by intro e; rw [e] at h1; simp at h1
  have h2 : 0 < (τ / (τ + 1)).im := by
    have : τ / (τ + 1) = -1 / (τ + 1) + 1 := by field_simp; ring
    rw [this, add_im, one_im, add_zero]; exact S_im_pos h1
  have re (w : ℂ) : (-I * w).re = w.im := by simp
  have ar (w : ℂ) (hw : 0 < w.im) : |(log (-I * w)).im| < Real.pi / 2 := by
    rw [log_im, abs_arg_lt_pi_div_two_iff]; left; rwa [re]
  have nz (w : ℂ) (hw : w ≠ 0) : -I * w ≠ 0 := mul_ne_zero (neg_ne_zero.mpr I_ne_zero) hw
  have he : exp (log (-I * (τ / (τ + 1))) + log (-I * (τ + 1)))
      = exp (log (-I * τ) - Real.pi / 2 * I) := by
    rw [exp_add, exp_sub, exp_log (nz _ (div_ne_zero n0 n1)), exp_log (nz _ n1), exp_log (nz _ n0),
      exp_pi_div_two_mul_I]
    field_simp
    exact I_sq
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp he
  have him := congrArg im hn
  have b1 := abs_lt.mp (ar _ h2)
  have b2 := abs_lt.mp (ar _ h1)
  have b3 := abs_lt.mp (ar _ h)
  have e1 : (log (-I * τ) - Real.pi / 2 * I + n * (2 * Real.pi * I)).im
      = (log (-I * τ)).im - Real.pi / 2 + n * (2 * Real.pi) := by
    rw [show (Real.pi : ℂ) / 2 = ((Real.pi / 2 : ℝ) : ℂ) by push_cast; ring,
      show (n : ℂ) * (2 * Real.pi * I) = ((n * (2 * Real.pi) : ℝ) : ℂ) * I by push_cast; ring]
    simp only [add_im, sub_im, im_ofReal_mul, I_im, mul_one]
  rw [e1, add_im] at him
  have hp := Real.pi_pos
  have l1 : (n : ℝ) < 1 := by nlinarith
  have l2 : (-1 : ℝ) < n := by nlinarith
  have : n = 0 := by
    have a1 : n < 1 := by exact_mod_cast l1
    have a2 : -1 < n := by exact_mod_cast l2
    omega
  rw [hn, this]; simp

end QOU.Transcendental.QCalculus.ModularLaw
