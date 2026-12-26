/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.TurningLocal.SqrtClose

set_option autoImplicit false

/-!
# The Airy scale: `angle_sq_close`
-/

namespace QOU.TaylorWoodward.TurningPoint

open Set Complex ComplexConjugate Filter Topology

noncomputable section

variable {C c ρ T e t : ℝ} {a a₁ a₂ a₃ Ψ : ℝ → ℝ}

theorem angle_sq_close {θ b : ℝ} (θ0 : 0 ≤ θ) (θπ : θ ≤ Real.pi) (cθ : Real.cos θ = 1 - b) (hb : 5 * b ≤ 1) : |θ ^ 2 - 2 * b| ≤ 25 * b ^ 2 := by
  have c1 : θ ^ 2 ≤ 5 * b := by
    have := Real.cos_le_one_sub_mul_cos_sq (x := θ) (by rwa [abs_of_nonneg θ0])
    rw [cθ] at this
    have pi2 : Real.pi ^ 2 ≤ 10 := by nlinarith [Real.pi_lt_d2, Real.pi_pos]
    have k : 2 / Real.pi ^ 2 * θ ^ 2 ≤ b := by linarith
    have k2 : 1 / 5 ≤ 2 / Real.pi ^ 2 := by rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith
    have := mul_le_mul_of_nonneg_right k2 (sq_nonneg θ)
    linarith
  have θ1 : |θ| ≤ 1 := by
    rw [← sq_le_one_iff_abs_le_one]
    linarith
  have c2 := Real.cos_bound θ1
  rw [cθ] at c2
  have k : |θ ^ 2 - 2 * b| = 2 * |1 - b - (1 - θ ^ 2 / 2)| := by rw [← abs_two, ← abs_mul, abs_two]; congr 1; ring
  have k2 : |θ| ^ 4 ≤ (5 * b) ^ 2 := by
    rw [show |θ| ^ 4 = (|θ| ^ 2) ^ 2 by ring, sq_abs]; exact pow_le_pow_left₀ (sq_nonneg _) c1 2
  rw [k]
  nlinarith [sq_nonneg b]

end

end QOU.TaylorWoodward.TurningPoint
