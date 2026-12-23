import QOU.Transcendental.MathlibExt.OddDistribution.HasDerivAtGen
import QOU.Transcendental.MathlibExt.OddDistribution.HalfNormLe

/-!
# Decay of the generating function

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 gen_bound
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- The generating function decays exponentially. -/
theorem gen_bound (h0 : ψ 0 = 0) : ∃ C : ℝ, ∀ t : ℝ, 0 ≤ t → ‖gen ψ t‖ ≤ C * Real.exp (-1 * t) := by
  refine ⟨∑ j, ‖ψ j‖ * (2 / ‖1 - (ZMod.stdAddChar j : ℂ)‖), fun t ht => ?_⟩
  rw [sum_mul]
  refine (norm_sum_le _ _).trans (sum_le_sum fun j _ => ?_)
  by_cases hj : j = 0
  · simp [hj, h0]
  have h1 := half_norm_le (norm_std j) (Real.exp_pos (-t)).le (Real.exp_le_one_iff.mpr (by linarith))
  have h2 : 0 < ‖1 - (ZMod.stdAddChar j : ℂ)‖ := norm_pos_iff.mpr (sub_ne_zero.mpr (std_ne_one hj).symm)
  rw [norm_mul, norm_div, norm_mul, norm_std, one_mul, norm_real, Real.norm_eq_abs,
    abs_of_pos (Real.exp_pos _), neg_one_mul, mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
  rw [div_le_iff₀ (by linarith), div_mul_eq_mul_div, div_mul_eq_mul_div, le_div_iff₀ h2]
  nlinarith [Real.exp_pos (-t)]

end OddDistribution
