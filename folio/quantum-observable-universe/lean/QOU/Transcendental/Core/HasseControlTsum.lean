import QOU.Core.NewtonDifference
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Complex.Basic
import QOU.Transcendental.Core.HasseControlDef

/-!
# Uniform bound: the sum has norm at most `C`
-/

set_option autoImplicit false

namespace QOU.Transcendental.Core.HasseControl

open QOU.Core.NewtonDifference Finset

/-- Uniform bound: the sum has norm at most `C`. -/
theorem PolyGrowth.norm_tsum_le {f : ℕ → ℂ} {C : ℝ} (h : PolyGrowth f C 0) :
    ‖∑' n : ℕ, (1 / 2 : ℂ) ^ (n + 1) * fwdDiff n f‖ ≤ C := by
  have hs : HasSum (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * C) C := by
    have := (hasSum_geometric_two.mul_left (1 / 2)).mul_right C
    convert this using 1
    · ext n; rw [pow_succ]; ring
    · ring
  refine tsum_of_norm_bounded hs fun n => ?_
  rw [norm_mul, norm_pow, show ‖(1 / 2 : ℂ)‖ = 1 / 2 by norm_num]
  have := h n
  simp only [pow_zero, mul_one] at this
  exact mul_le_mul_of_nonneg_left this (by positivity)


end QOU.Transcendental.Core.HasseControl
