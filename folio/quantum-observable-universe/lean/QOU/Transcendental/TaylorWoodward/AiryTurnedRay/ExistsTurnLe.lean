/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryTurnedRay.NormTurn

set_option autoImplicit false

/-!
# Turning the ray at the parameter zero: `exists_turn_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem exists_turn_le : ∃ K, ∀ θ : ℝ, |θ| ≤ Real.pi / 3 → ∀ v : ℝ, 0 ≤ v → ‖(1 - exp (I * θ) * v ^ 3) * turn θ v‖ ≤ K * Real.exp (-1 * v) ∧
    ‖turn θ v‖ ≤ K * Real.exp (-1 * v) ∧ ‖(v : ℂ) * turn θ v‖ ≤ K * Real.exp (-1 * v) := by
  obtain ⟨K, hK⟩ := MathlibExt.exists_cubic_le (β := (1 / 6 : ℝ)) (β' := 6) (by norm_num) (by norm_num) 0
  refine ⟨28 * Real.exp K, fun θ hθ v hv => ?_⟩
  have c : 1 / 2 ≤ Real.cos θ := by
    rw [← Real.cos_pi_div_three, ← Real.cos_abs θ]
    exact Real.cos_le_cos_of_nonneg_of_le_pi (abs_nonneg _) (by linarith [Real.pi_pos]) hθ
  have v3 := pow_nonneg hv 3
  have n : ‖turn θ v‖ ≤ Real.exp (K - 3 * v) := by
    rw [norm_turn]
    refine Real.exp_le_exp.2 (le_trans ?_ (hK v hv))
    nlinarith [mul_le_mul_of_nonneg_right c v3]
  have e0 := Real.one_le_exp hv
  have p : v ^ 3 ≤ 27 * Real.exp v := by
    have q := Real.add_one_le_exp (v / 3)
    have := pow_le_pow_left₀ (by positivity : 0 ≤ v / 3) (by linarith : v / 3 ≤ Real.exp (v / 3)) 3
    rw [← Real.exp_nat_mul, show ((3 : ℕ) : ℝ) * (v / 3) = v by push_cast; ring] at this
    nlinarith
  have key : ∀ (w : ℂ), ‖w‖ ≤ 28 * Real.exp v → ‖w * turn θ v‖ ≤ 28 * Real.exp K * Real.exp (-1 * v) := fun w hw => by
    rw [norm_mul]
    calc _ ≤ 28 * Real.exp v * Real.exp (K - 3 * v) := mul_le_mul hw n (norm_nonneg _) (by positivity)
      _ = 28 * Real.exp (K - 2 * v) := by rw [mul_assoc, ← Real.exp_add]; congr 2; ring
      _ ≤ 28 * Real.exp (K - v) := by gcongr; linarith
      _ = _ := by rw [mul_assoc, ← Real.exp_add]; congr 2; ring
  refine ⟨key _ ?_, by simpa using key 1 (by rw [norm_one]; linarith), key _ ?_⟩
  · refine (norm_sub_le _ _).trans ?_
    rw [norm_one, norm_mul, mul_comm I, norm_exp_ofReal_mul_I, one_mul, norm_pow, norm_real, Real.norm_of_nonneg hv]; linarith
  · rw [norm_real, Real.norm_of_nonneg hv]; linarith [Real.add_one_le_exp v]

end

end QOU.TaylorWoodward.AiryIntegral
