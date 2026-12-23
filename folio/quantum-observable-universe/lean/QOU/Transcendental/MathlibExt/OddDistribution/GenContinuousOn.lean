import QOU.Transcendental.MathlibExt.OddDistribution.HasDerivAtGen

/-!
# Continuity of the generating function

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 gen_continuousOn
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- The generating function is continuous on `[0, ∞)`. -/
theorem gen_continuousOn (h0 : ψ 0 = 0) : ContinuousOn (gen ψ) (Set.Ici 0) := by
  refine continuousOn_finset_sum _ fun j _ => ?_
  by_cases hj : j = 0
  · simp only [hj, h0, zero_mul]; exact continuousOn_const
  refine continuousOn_const.mul (ContinuousOn.div (by fun_prop) (by fun_prop) fun t ht => ?_)
  exact slitPlane_ne_zero (one_sub_mem_slitPlane (norm_std j) (std_ne_one hj) (Real.exp_pos _).le
    (Real.exp_le_one_iff.mpr (by simpa using ht)))

end OddDistribution
