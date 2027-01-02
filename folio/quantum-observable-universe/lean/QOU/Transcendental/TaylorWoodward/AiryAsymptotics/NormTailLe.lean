/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.AiryAsymptotics.SolDerivEq

set_option autoImplicit false

/-!
# Asymptotics of the Airy solution: `norm_tail_le`
-/

namespace QOU.TaylorWoodward.AiryIntegral

open Complex MeasureTheory Set Filter Topology

noncomputable section

theorem norm_tail_le {k : ℕ} (hk : k ≤ 1) {l : ℝ} (hl : 2 ≤ l) : ‖rayInt (-I) k (-(I * (l ^ 2 : ℝ))) (-l ^ 4)‖ ≤ Real.exp (-l) := by
  have b : ∀ v : ℝ, 0 < v → ‖rayFn (-I) k (-(I * (l ^ 2 : ℝ))) (-l ^ 4) v‖ ≤ Real.exp (-l) * Real.exp (-v) := by
    intro v hv
    have t : -(I * ((l ^ 2 : ℝ) : ℂ)) + -I * (v : ℂ) = -(I * ((l ^ 2 + v : ℝ) : ℂ)) := by push_cast; ring
    rw [rayFn_def, t, wave_neg_I, norm_mul, norm_pow, norm_neg, norm_mul, norm_I, one_mul, norm_real, norm_real, Real.norm_of_nonneg (Real.exp_pos _).le,
      Real.norm_of_nonneg (by positivity)]
    set x := l ^ 2 + v
    have x4 : 4 ≤ x := by simp only [x]; nlinarith
    have xk : x ^ k ≤ Real.exp x := by
      calc _ ≤ x ^ 1 := pow_le_pow_right₀ (by linarith) hk
        _ ≤ _ := by rw [pow_one]; linarith [Real.add_one_le_exp x]
    have l4 : 16 ≤ l ^ 4 := by
      calc (16 : ℝ) = 2 ^ 4 := by norm_num
        _ ≤ _ := pow_le_pow_left₀ (by norm_num) hl 4
    rw [← Real.exp_add]
    calc _ ≤ Real.exp x * Real.exp (-l ^ 4 * x - x ^ 3 / 3) := mul_le_mul_of_nonneg_right xk (Real.exp_pos _).le
      _ = Real.exp (x + (-l ^ 4 * x - x ^ 3 / 3)) := (Real.exp_add _ _).symm
      _ ≤ _ := by
        refine Real.exp_le_exp.2 ?_
        have : 0 ≤ x ^ 3 / 3 := by positivity
        have a : 16 * x ≤ l ^ 4 * x := mul_le_mul_of_nonneg_right l4 (by linarith)
        have : l + v ≤ x := by simp only [x]; nlinarith
        linarith
  have i : IntegrableOn (fun v : ℝ => Real.exp (-l) * Real.exp (-v)) (Ioi 0) := by
    exact (by simpa only [neg_one_mul] using (exp_neg_integrableOn_Ioi 0 one_pos).const_mul (Real.exp (-l)) :
      Integrable (fun v : ℝ => Real.exp (-l) * Real.exp (-v)) (volume.restrict (Ioi 0)))
  refine (norm_integral_le_of_norm_le i ((ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall b))).trans ?_
  rw [integral_const_mul, integral_exp_neg_Ioi_zero, mul_one]

end

end QOU.TaylorWoodward.AiryIntegral
