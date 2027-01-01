import QOU.Transcendental.MathlibExt.EisensteinHalf.Frullani.Frullani

/-!
# Frullani's integral along a ray: `hasSum_cot`

A step of `Frullani`.

Archimedean step: T2 hasSum_cot
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

open MathlibExt.MedianSum (integral_pow_mul_exp integrable_pow_mul_exp integral_pow_mul_exp_real)

/-- `Σ_{n ≥ 1} 2v / ((2πn)² - v²)`. -/
theorem hasSum_cot {v : ℂ} (hv : v.im < 0) :
    HasSum (fun n : ℕ => 2 * v / ((2 * Real.pi * (n + 1)) ^ 2 - v ^ 2))
      (1 / v - I * (1 / 2 + 1 / (exp (I * v) - 1))) := by
  have hpi : (Real.pi : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hv0 : v ≠ 0 := fun h => by simp [h] at hv
  have hy : 0 < (I * v / (2 * Real.pi)).re := by
    have : (I * v / (2 * Real.pi)).re = -v.im / (2 * Real.pi) := by
      rw [show (2 * Real.pi : ℂ) = ((2 * Real.pi : ℝ) : ℂ) by push_cast; rfl, div_ofReal_re]; simp
    rw [this]; have := Real.pi_pos; exact div_pos (by linarith) (by positivity)
  have h1 := (hasSum_coth hy).mul_left (1 / (2 * Real.pi * I))
  have e1 : 2 * Real.pi * (I * v / (2 * Real.pi)) = I * v := by field_simp
  rw [e1] at h1
  have e2 : 1 / (2 * Real.pi * I) * (Real.pi + 2 * Real.pi / (exp (I * v) - 1) -
      1 / (I * v / (2 * Real.pi))) = 1 / v - I * (1 / 2 + 1 / (exp (I * v) - 1)) := by
    have : (1 : ℂ) / I = -I := by rw [one_div, inv_I]
    have e3 : 1 / (2 * Real.pi * I) = -I / (2 * Real.pi) := by rw [← this]; field_simp
    have e4 : 1 / (I * v / (2 * Real.pi)) = -I * (2 * Real.pi) / v := by rw [← this]; field_simp
    rw [e3, e4]
    have e5 : 2 * (Real.pi : ℂ) ≠ 0 := by simp [hpi]
    field_simp
    linear_combination (-2) * I_sq
  rw [e2] at h1
  refine h1.congr_fun fun n => ?_
  have e3 : (I * v / (2 * Real.pi)) ^ 2 + ((n : ℂ) + 1) ^ 2 =
      ((2 * Real.pi * (n + 1)) ^ 2 - v ^ 2) / (2 * Real.pi) ^ 2 := by
    field_simp; linear_combination v ^ 2 * I_sq
  rw [e3]
  field_simp

end MathlibExt.EisensteinHalf
