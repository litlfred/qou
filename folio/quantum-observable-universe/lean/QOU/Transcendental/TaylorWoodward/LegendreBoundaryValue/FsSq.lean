/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.LegendreBoundaryValue.SummableTerm

set_option autoImplicit false

/-!
# The value of `∑ g k w ^ k` on the unit circle: `fs_sq`
-/

namespace MathlibExt.LegendreSum

open Finset Filter Topology

noncomputable section

variable {x : ℂ}

theorem fs_sq {f : ℂ → ℂ} (hf : ∀ x, f x = ∑' k, ((gc k : ℝ) : ℂ) * x ^ k) (hx : ‖x‖ < 1) : f x ^ 2 * (1 - x) = 1 := by
  have h := tsum_mul_tsum_eq_tsum_sum_antidiagonal_of_summable_norm (summable_term hx) (summable_term hx)
  have e : ∀ n, ∑ p ∈ antidiagonal n, ((gc p.1 : ℝ) : ℂ) * x ^ p.1 * (((gc p.2 : ℝ) : ℂ) * x ^ p.2) = x ^ n := by
    intro n
    have c := congrArg (fun y : ℝ => (y : ℂ)) (conv_one (R := ℝ) n)
    push_cast at c
    rw [← one_mul (x ^ n), ← c, sum_mul]
    refine sum_congr rfl fun p hp => ?_
    rw [← mem_antidiagonal.1 hp, pow_add]; ring
  simp only [e] at h
  rw [tsum_geometric_of_norm_lt_one hx] at h
  rw [hf, sq, h]
  exact inv_mul_cancel₀ (sub_ne_zero.2 fun q => by rw [← q] at hx; simp at hx)

end

end MathlibExt.LegendreSum
