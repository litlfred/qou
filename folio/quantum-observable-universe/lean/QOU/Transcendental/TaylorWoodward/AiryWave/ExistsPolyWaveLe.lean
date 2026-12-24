/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryWave.NormRayLe

set_option autoImplicit false

/-!
# The integrand of the Airy integral: `exists_poly_wave_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- the integrands with polynomial factors of degree at most two -/
theorem exists_poly_wave_le {b : ℂ} (hb : (I * b ^ 3).re < 0) (Z : ℝ) : ∃ K, ∀ z : ℝ, |z| ≤ Z → ∀ a : ℂ, ‖a‖ ≤ Z → ∀ v : ℝ, 0 ≤ v →
    ∀ k ≤ 2, ‖(a + b * v) ^ k * wave z (a + b * v)‖ ≤ K * Real.exp (-1 * v) := by
  obtain ⟨K, hK⟩ := exists_wave_le hb Z
  refine ⟨(1 + (Z + ‖b‖)) ^ 2 * Real.exp K, fun z hz a ha v hv k hk => ?_⟩
  have Z0 : 0 ≤ Z := (abs_nonneg z).trans hz
  have e1 := Real.one_le_exp hv
  have q : ‖a + b * v‖ ≤ (1 + (Z + ‖b‖)) * Real.exp v := (norm_ray_le ha hv).trans (mul_le_mul_of_nonneg_right (by linarith) (Real.exp_pos v).le)
  have q1 : 1 ≤ (1 + (Z + ‖b‖)) * Real.exp v := by have := norm_nonneg b; nlinarith [mul_nonneg (add_nonneg Z0 this) (Real.exp_pos v).le]
  rw [norm_mul, norm_pow]
  calc _ ≤ ((1 + (Z + ‖b‖)) * Real.exp v) ^ 2 * Real.exp (K - 3 * v) := by
        refine mul_le_mul ((pow_le_pow_left₀ (norm_nonneg _) q k).trans (pow_le_pow_right₀ q1 hk)) (hK z hz a ha v hv) (norm_nonneg _) (by positivity)
    _ = _ := by
        rw [mul_pow, ← Real.exp_nat_mul, mul_assoc, mul_assoc, ← Real.exp_add, ← Real.exp_add]
        congr 2; push_cast; ring

end

end QOU.TaylorWoodward.AiryIntegral
