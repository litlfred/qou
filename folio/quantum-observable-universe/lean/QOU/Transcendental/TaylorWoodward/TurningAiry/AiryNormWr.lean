/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningAiry.AiryFirst

set_option autoImplicit false

/-!
# Comparison in the Airy window: `Airy.norm_wr`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate

noncomputable section

variable {C c e K M R δ w t : ℝ} {a : ℝ → ℝ}

variable {S S' : ℝ → ℂ} {ω : ℂ}

theorem Airy.norm_wr (A : Airy S S' ω) (M0 : 0 ≤ M) (R1 : 1 ≤ R) (bd : ∀ x, |x| ≤ R → ‖S x‖ ≤ M ∧ ‖S' x‖ ≤ M)
    {x : ℝ} (δ0 : 0 < δ) (hx : |x| + δ ≤ R) (hδ : 8 * M ^ 2 * R * δ ≤ ‖ω‖) :
    δ * ‖ω‖ / 2 ≤ ‖wr (conj (S x)) (conj (S (x + δ))) (S x) (S (x + δ))‖ := by
  have f := A.first M0 R1 bd δ0 hx
  have b := (bd x (by linarith)).1
  set r := S (x + δ) - S x - δ * S' x with hr
  have e : δ * ω = -wr (conj (S x)) (conj (S (x + δ))) (S x) (S (x + δ)) - (r * conj (S x) - conj r * S x) := by
    rw [← A.w x, hr]; simp only [wr, MathlibExt.discreteWronskian, map_sub, map_mul, conj_ofReal]; ring
  have n := congrArg norm e
  rw [norm_mul, norm_real, Real.norm_eq_abs, abs_of_pos δ0] at n
  have t1 := norm_sub_le (-wr (conj (S x)) (conj (S (x + δ))) (S x) (S (x + δ))) (r * conj (S x) - conj r * S x)
  have t2 := norm_sub_le (r * conj (S x)) (conj r * S x)
  rw [norm_mul, norm_mul, RCLike.norm_conj, RCLike.norm_conj] at t2
  rw [norm_neg] at t1
  have t3 := mul_le_mul f b (norm_nonneg _) (by positivity)
  have t4 := mul_le_mul_of_nonneg_left hδ δ0.le
  nlinarith

end

end QOU.TaylorWoodward.TurningPoint
