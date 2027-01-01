/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.TendstoWaveRay

set_option autoImplicit false

/-!
# The Airy integral along a ray: `rayInt_two`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

/-- the boundary term -/
theorem rayInt_two (hb : (I * b ^ 3).re < 0) (a : ℂ) (z : ℝ) : b * I * (rayInt b 2 a z + z * rayInt b 0 a z) = -wave z a := by
  have d : ∀ v : ℝ, HasDerivAt (fun v : ℝ => wave z (a + b * (v : ℂ))) (b * I * (rayFn b 2 a z v + z * rayFn b 0 a z v)) v := fun v => by
    have q : HasDerivAt (fun v : ℝ => a + b * (v : ℂ)) b v := by
      simpa using (((hasDerivAt_id v).ofReal_comp.const_mul b).const_add a)
    refine ((hasDerivAt_wave z _).comp v q).congr_deriv ?_
    rw [rayFn_def, rayFn_def]; ring
  have i2 := integrableOn_ray hb le_rfl a z
  have i0 := integrableOn_ray hb (by norm_num : (0:ℕ) ≤ 2) a z
  have f := integral_Ioi_of_hasDerivAt_of_tendsto' (a := 0) (fun v _ => d v) ((i2.add (i0.const_mul (z : ℂ))).const_mul (b * I)) (tendsto_wave_ray hb a z)
  rw [integral_const_mul, integral_add i2 (i0.const_mul (z : ℂ)), integral_const_mul] at f
  simpa [rayInt] using f

end

end QOU.TaylorWoodward.AiryIntegral
