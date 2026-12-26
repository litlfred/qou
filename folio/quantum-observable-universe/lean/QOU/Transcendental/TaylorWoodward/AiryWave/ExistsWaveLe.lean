/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryWave.HasDerivAtWave

set_option autoImplicit false

/-!
# The integrand of the Airy integral: `exists_wave_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integrand decays along a ray, uniformly for bounded base points and parameters -/
theorem exists_wave_le {b : ℂ} (hb : (I * b ^ 3).re < 0) (Z : ℝ) : ∃ K, ∀ z : ℝ, |z| ≤ Z → ∀ a : ℂ, ‖a‖ ≤ Z → ∀ v : ℝ, 0 ≤ v →
    ‖wave z (a + b * v)‖ ≤ Real.exp (K - 3 * v) := by
  rcases lt_or_ge Z 0 with hZ | hZ
  · exact ⟨0, fun z hz => absurd ((abs_nonneg z).trans hz) hZ.not_ge⟩
  set B := ‖b‖
  have B0 : 0 ≤ B := norm_nonneg b
  obtain ⟨K, hK⟩ := MathlibExt.exists_cubic_le (β := -(I * b ^ 3).re / 3) (β' := (-(I * b ^ 3).re / 3)⁻¹) (by linarith) (mul_inv_cancel₀ (by linarith)) (Z * B ^ 2 + (Z ^ 2 * B + Z * B) + (Z ^ 3 / 3 + Z * Z))
  refine ⟨K, fun z hz a ha v hv => ?_⟩
  rw [wave, norm_exp]
  refine Real.exp_le_exp.2 (le_trans ?_ (hK v hv))
  have e : (I * ((a + b * v) ^ 3 / 3 + z * (a + b * v))).re = (I * b ^ 3).re / 3 * v ^ 3 + (I * (a * b ^ 2)).re * v ^ 2 +
      (I * (a ^ 2 * b + z * b)).re * v + (I * (a ^ 3 / 3 + z * a)).re := by
    have : I * ((a + b * v) ^ 3 / 3 + z * (a + b * v)) = ((v ^ 3 / 3 : ℝ) : ℂ) * (I * b ^ 3) + ((v ^ 2 : ℝ) : ℂ) * (I * (a * b ^ 2)) +
      (v : ℂ) * (I * (a ^ 2 * b + z * b)) + I * (a ^ 3 / 3 + z * a) := by push_cast; ring
    rw [this]; simp only [add_re, re_ofReal_mul]; ring
  have nz : ‖(z : ℂ)‖ ≤ Z := by rwa [norm_real, Real.norm_eq_abs]
  have r : ∀ w : ℂ, (I * w).re ≤ ‖w‖ := fun w => (re_le_norm _).trans (by rw [norm_mul, norm_I, one_mul])
  have c2 : (I * (a * b ^ 2)).re ≤ Z * B ^ 2 := (r _).trans (by rw [norm_mul, norm_pow]; exact mul_le_mul_of_nonneg_right ha (by positivity))
  have c1 : (I * (a ^ 2 * b + z * b)).re ≤ Z ^ 2 * B + Z * B := by
    refine (r _).trans ((norm_add_le _ _).trans ?_)
    rw [norm_mul, norm_mul, norm_pow]
    gcongr
  have c0 : (I * (a ^ 3 / 3 + z * a)).re ≤ Z ^ 3 / 3 + Z * Z := by
    refine (r _).trans ((norm_add_le _ _).trans ?_)
    rw [norm_mul, norm_div, norm_pow, show ‖(3 : ℂ)‖ = 3 by simp]
    gcongr
  have p1 : 0 ≤ Z * B ^ 2 := by positivity
  have p2 : 0 ≤ Z ^ 2 * B + Z * B := by positivity
  have p3 : 0 ≤ Z ^ 3 / 3 + Z * Z := by positivity
  have v2 := sq_nonneg v
  rw [e]
  nlinarith [mul_le_mul_of_nonneg_right c2 v2, mul_le_mul_of_nonneg_right c1 hv, mul_nonneg p1 hv, mul_nonneg p2 v2, mul_nonneg p3 hv, mul_nonneg p3 v2]

end

end QOU.TaylorWoodward.AiryIntegral
