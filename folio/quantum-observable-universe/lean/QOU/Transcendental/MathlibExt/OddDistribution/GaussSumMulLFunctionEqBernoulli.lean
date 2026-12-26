import QOU.Transcendental.MathlibExt.OddDistribution.GaussSumMulLFunction
import QOU.Transcendental.MathlibExt.OddDistribution.LogSubLog

/-!
# `L(1, χ)` for odd `χ` through the first Bernoulli number

Archimedean step: T3 gaussSum_mul_LFunction_eq_bernoulli
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

/-- **`G(ψ) L(ψ⁻¹, 1) = -πi Σ_j ψ(j) B₁(j/f)`** for a primitive odd character `ψ` of level `f`. -/
theorem gaussSum_mul_LFunction_eq_bernoulli (hψ : ψ.IsPrimitive) (ho : ψ.Odd) :
    gaussSum ψ ZMod.stdAddChar * DirichletCharacter.LFunction ψ⁻¹ 1
      = -(Real.pi * I) * ∑ j, ψ j * ((bernoulliOne j : ℚ) : ℂ) := by
  have h1 : ψ ≠ 1 := fun h1 => by
    have h2 : ψ (-1) = -1 := ho
    rw [h1, MulChar.one_apply (IsUnit.neg isUnit_one)] at h2
    norm_num at h2
  have h3 : ∑ j, ψ j * log (1 - ZMod.stdAddChar (-j)) = -∑ j, ψ j * log (1 - ZMod.stdAddChar j) := by
    rw [← Equiv.sum_comp (Equiv.neg (ZMod f)), ← sum_neg_distrib]
    refine sum_congr rfl fun j _ => ?_
    rw [Equiv.neg_apply, neg_neg, ho.eval_neg, neg_mul]
  have h4 : ∑ j, ψ j * (log (1 - ZMod.stdAddChar j) - log (1 - ZMod.stdAddChar (-j)))
      = 2 * Real.pi * I * ∑ j, ψ j * ((bernoulliOne j : ℚ) : ℂ) := by
    simp only [log_sub_log]
    rw [mul_sum]; exact sum_congr rfl fun j _ => by ring
  simp only [mul_sub, sum_sub_distrib, h3] at h4
  rw [gaussSum_mul_LFunction hψ h1]
  linear_combination -h4 / 2

end OddDistribution
