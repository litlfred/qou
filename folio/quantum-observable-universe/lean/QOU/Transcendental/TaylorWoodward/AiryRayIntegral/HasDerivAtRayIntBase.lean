/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryRayIntegral.HasDerivAtRayFnBase

set_option autoImplicit false

/-!
# The Airy integral along a ray: `hasDerivAt_rayInt_base`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

variable {b : ℂ}

/-- moving the base point -/
theorem hasDerivAt_rayInt_base (hb : (I * b ^ 3).re < 0) (z s : ℝ) :
    HasDerivAt (fun s : ℝ => b * rayInt b 0 (-(I * s)) z) (I * wave z (-(I * s))) s := by
  obtain ⟨K, hK⟩ := exists_rayFn_le hb (max |z| (|s| + 1))
  have ns : ∀ x : ℝ, ‖-(I * (x : ℂ))‖ = |x| := fun x => by rw [norm_neg, norm_mul, norm_I, one_mul, norm_real, Real.norm_eq_abs]
  have h := hasDerivAt_integral_of_dominated_loc_of_deriv_le (μ := volume.restrict (Ioi (0 : ℝ))) (𝕜 := ℝ) (x₀ := s)
    (F := fun x (v : ℝ) => rayFn b 0 (-(I * x)) z v)
    (F' := fun x (v : ℝ) => rayFn b 2 (-(I * x)) z v + z * rayFn b 0 (-(I * x)) z v)
    (bound := fun v => (1 + |z|) * K * Real.exp (-1 * v)) (Metric.ball_mem_nhds s one_pos)
    (Eventually.of_forall fun x => (continuous_rayFn b 0 _ z).aestronglyMeasurable) (integrableOn_ray hb (by omega) _ z)
    ((continuous_rayFn b 2 _ z).add (continuous_const.mul (continuous_rayFn b 0 _ z))).aestronglyMeasurable ?_ (integrable_expDecay _)
    (Eventually.of_forall fun v x _ => hasDerivAt_rayFn_base b z x v)
  · refine (h.2.const_mul b).congr_deriv ?_
    have r := rayInt_two hb (-(I * s)) z
    have i2 := integrableOn_ray hb le_rfl (-(I * s)) z
    have i0 := integrableOn_ray hb zero_le_two (-(I * s)) z
    rw [integral_add i2 (i0.const_mul (z : ℂ)), integral_const_mul]
    change b * (rayInt b 2 (-(I * s)) z + z * rayInt b 0 (-(I * s)) z) = _
    linear_combination -I * r + b * (rayInt b 2 (-(I * s)) z + z * rayInt b 0 (-(I * s)) z) * I_sq
  · refine (ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun v hv x hx => ?_)
    have nx : ‖-(I * (x : ℂ))‖ ≤ max |z| (|s| + 1) := by
      rw [ns]
      rw [Metric.mem_ball, Real.dist_eq] at hx
      have := abs_sub_abs_le_abs_sub x s
      exact le_max_of_le_right (by linarith)
    have k2 := hK z (le_max_left _ _) _ nx v (le_of_lt hv) 2 le_rfl
    have k0 := hK z (le_max_left _ _) _ nx v (le_of_lt hv) 0 (zero_le 2)
    refine (norm_add_le _ _).trans ?_
    rw [norm_mul (z : ℂ), norm_real, Real.norm_eq_abs]
    nlinarith [mul_le_mul_of_nonneg_left k0 (abs_nonneg z)]

end

end QOU.TaylorWoodward.AiryIntegral
