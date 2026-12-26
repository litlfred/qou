/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryWave.ExistsWaveLe

set_option autoImplicit false

/-!
# The integrand of the Airy integral: `norm_ray_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_ray_le {b a : ℂ} {Z v : ℝ} (ha : ‖a‖ ≤ Z) (hv : 0 ≤ v) : ‖a + b * v‖ ≤ (Z + ‖b‖) * Real.exp v := by
  have e := Real.add_one_le_exp v
  have : 0 ≤ Z := (norm_nonneg a).trans ha
  calc ‖a + b * v‖ ≤ ‖a‖ + ‖b‖ * v := (norm_add_le _ _).trans (by rw [norm_mul, norm_real, Real.norm_of_nonneg hv])
    _ ≤ Z * Real.exp v + ‖b‖ * Real.exp v := by
        have := norm_nonneg b
        refine add_le_add (ha.trans (by nlinarith)) (mul_le_mul_of_nonneg_left (by linarith) this)
    _ = _ := by ring

end

end QOU.TaylorWoodward.AiryIntegral
