/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.TendstoSol

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `tendsto_solDeriv`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

/-- **The derivative.** -/
theorem tendsto_solDeriv : Tendsto (fun l : ℝ => (l : ℂ)⁻¹ * solDeriv (-l ^ 4) - √Real.pi * I * (rayDir * exp (-(I * (2 / 3 * l ^ 6 : ℝ))))) atTop (𝓝 0) := by
  have a := (tendsto_integral_bump le_rfl).sub_const ((√Real.pi : ℝ) : ℂ)
  rw [sub_self] at a
  have b : Tendsto (fun l : ℝ => I * (rayDir * exp (-(I * (2 / 3 * l ^ 6 : ℝ))) * ((∫ w : ℝ, bump 1 l w) - (√Real.pi : ℝ)))) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero] at a ⊢
    refine a.congr fun l => ?_
    rw [norm_mul I, norm_I, one_mul, norm_mul _ (_ - _), norm_dir_exp, one_mul]
  have i : Tendsto (fun l : ℝ => (((l ^ 2)⁻¹ : ℝ) : ℂ)) atTop (𝓝 0) := by
    rw [← ofReal_zero]; exact (continuous_ofReal.tendsto 0).comp (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop two_ne_zero))
  have c := b.sub (i.mul (norm_tail_mul_le le_rfl))
  rw [mul_zero, sub_zero] at c
  refine c.congr' ?_
  filter_upwards [eventually_gt_atTop 0] with l hl
  have l0 : (l : ℂ) ≠ 0 := by exact_mod_cast hl.ne'
  rw [solDeriv_eq (-l ^ 4) (l ^ 2), rayInt_bump 1 hl]
  push_cast
  field_simp
  linear_combination -rayInt (-I) 1 (-(I * l ^ 2)) (-l ^ 4) * I_sq

end

end QOU.TaylorWoodward.AiryIntegral
