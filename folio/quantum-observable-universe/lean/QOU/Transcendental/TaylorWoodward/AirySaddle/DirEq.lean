/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AirySaddle.DirSq

set_option autoImplicit false

/-!
# The Airy integral at the saddle point: `dir_eq`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem dir_eq : rayDir * √2 = 1 + I := by
  apply Complex.ext
  · rw [mul_comm, re_ofReal_mul, rayDir, exp_I_mul_re, Real.cos_pi_div_four]
    simp only [add_re, one_re, I_re, add_zero]
    rw [← mul_div_assoc, Real.mul_self_sqrt (by norm_num)]; norm_num
  · rw [mul_comm, im_ofReal_mul, rayDir, mul_comm I, exp_ofReal_mul_I_im, Real.sin_pi_div_four]
    simp only [add_im, one_im, I_im, zero_add]
    rw [← mul_div_assoc, Real.mul_self_sqrt (by norm_num)]; norm_num

end

end QOU.TaylorWoodward.AiryIntegral
