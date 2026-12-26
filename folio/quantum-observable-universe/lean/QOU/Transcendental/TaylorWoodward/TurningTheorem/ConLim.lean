/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningTheorem.ProfPow

set_option autoImplicit false

/-!
# The value at a turning point: `con_lim`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology AiryIntegral

noncomputable section

theorem con_lim : Tendsto (fun s : ℝ => con₁ osc osc' (s ^ 4)) atTop (𝓝 (√Real.pi * rayDir)) ∧ Tendsto (fun s : ℝ => con₂ osc osc' (s ^ 4)) atTop (𝓝 0) := by
  have hi : Tendsto (fun s : ℝ => ((s : ℂ)⁻¹) ^ 6) atTop (𝓝 0) := by
    have := ((continuous_ofReal.tendsto _).comp tendsto_inv_atTop_zero).pow 6
    simpa [Function.comp_def] using this
  have h1 := tendsto_sol
  have h2 := tendsto_solDeriv
  have bdd : ∀ (f : ℝ → ℂ) (g : ℝ → ℂ), (∀ s, ‖g s‖ = 1) → Tendsto f atTop (𝓝 0) → Tendsto (fun s => g s * f s) atTop (𝓝 0) := fun f g hg hf => by
    rw [tendsto_zero_iff_norm_tendsto_zero] at hf ⊢
    refine hf.congr fun s => ?_
    rw [norm_mul, hg, one_mul]
  have nE : ∀ s : ℝ, ‖exp (-(I * (2 / 3 * s ^ 6 : ℝ)))‖ = 1 := fun s => by
    rw [show -(I * ((2 / 3 * s ^ 6 : ℝ) : ℂ)) = ((-(2 / 3 * s ^ 6) : ℝ) : ℂ) * I by push_cast; ring, norm_exp_ofReal_mul_I]
  -- the bounded main terms
  have b1 : Tendsto (fun s : ℝ => ((s : ℂ)⁻¹) ^ 6 * (s * sol (-s ^ 4))) atTop (𝓝 0) := by
    have k : Tendsto (fun s : ℝ => ((s : ℂ)⁻¹) ^ 6 * (√Real.pi * (rayDir * exp (-(I * (2 / 3 * s ^ 6 : ℝ)))))) atTop (𝓝 0) := by
      have := (bdd _ (fun s => rayDir * exp (-(I * (2 / 3 * s ^ 6 : ℝ)))) (fun s => norm_dir_exp _) hi).const_mul (√Real.pi : ℂ)
      rw [mul_zero] at this
      refine this.congr fun s => ?_
      ring
    have := (hi.mul h1).add k
    rw [mul_zero, add_zero] at this
    refine this.congr fun s => ?_
    ring
  have m1 := ((b1.const_mul (-(1 / 4))).add (h1.const_mul I)).add h2
  have m2 := ((b1.const_mul (-(1 / 4))).sub (h1.const_mul I)).add h2
  simp only [mul_zero, add_zero, sub_zero] at m1 m2
  constructor
  · have := ((bdd _ (fun s => conj (exp (-(I * (2 / 3 * s ^ 6 : ℝ))))) (fun s => by rw [RCLike.norm_conj, nE]) m1).div_const (2 * I)).add_const (√Real.pi * rayDir)
    rw [zero_div, zero_add] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with s hs
    obtain ⟨p1, p2⟩ := prof_pow hs
    have s0 : (s : ℂ) ≠ 0 := ofReal_ne_zero.2 hs.ne'
    have I0 : (2 * I : ℂ) ≠ 0 := by simp
    have EE := exp_mul_conj (2 / 3 * s ^ 6)
    rw [con₁, p1, p2, osc, osc']
    simp only [map_mul, map_sub, map_inv₀, map_neg, map_div₀, map_one, map_pow, conj_ofReal, conj_I, map_ofNat]
    set E := exp (-(I * (2 / 3 * s ^ 6 : ℝ)))
    rw [div_add' _ _ _ I0]
    congr 1
    field_simp
    linear_combination -(8 * (s : ℂ) ^ 5 * I * √Real.pi * rayDir) * EE
  · have := (bdd _ (fun s => exp (-(I * (2 / 3 * s ^ 6 : ℝ)))) nE m2).div_const (2 * I)
    rw [zero_div] at this
    refine this.congr' ?_
    filter_upwards [eventually_gt_atTop 0] with s hs
    obtain ⟨p1, p2⟩ := prof_pow hs
    have s0 : (s : ℂ) ≠ 0 := ofReal_ne_zero.2 hs.ne'
    rw [con₂, p1, p2, osc, osc']
    set E := exp (-(I * (2 / 3 * s ^ 6 : ℝ)))
    congr 1
    field_simp
    ring

end

end QOU.TaylorWoodward.TurningPoint
