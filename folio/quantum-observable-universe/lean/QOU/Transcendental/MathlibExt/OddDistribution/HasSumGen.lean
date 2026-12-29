import QOU.Transcendental.MathlibExt.OddDistribution.HasDerivAtGen
import Mathlib.NumberTheory.DirichletCharacter.GaussSum

/-!
# The generating function as an exponential series

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 hasSum_gen
-/

set_option autoImplicit false
open Finset Complex Filter Topology

namespace OddDistribution
variable {f : ℕ} [NeZero f] {ψ : DirichletCharacter ℂ f}

set_option maxHeartbeats 2000000 in
/-- `gen ψ t = G(ψ) Σ_n ψ⁻¹(n) e^{-nt}` for a primitive character. -/
theorem hasSum_gen (hψ : ψ.IsPrimitive) (h0 : ψ 0 = 0) (hs : ∑ j, ψ j = 0) {t : ℝ} (ht : 0 < t) :
    HasSum (fun n : ℕ => gaussSum ψ ZMod.stdAddChar * ψ⁻¹ (n : ZMod f) * Real.exp (-(n : ℝ) * t))
      (gen ψ t) := by
  have hx : ‖((Real.exp (-t) : ℝ) : ℂ)‖ < 1 := by
    rw [norm_real, Real.norm_eq_abs, abs_of_pos (Real.exp_pos _)]
    rw [← Real.exp_zero]; exact Real.exp_lt_exp.mpr (by linarith)
  have h1 : ∀ j : ZMod f, HasSum (fun n : ℕ => ψ j * (ZMod.stdAddChar j * (Real.exp (-t) : ℝ)) ^ n)
      (ψ j * (1 - ZMod.stdAddChar j * (Real.exp (-t) : ℝ))⁻¹) := fun j => by
    have hn : ‖(ZMod.stdAddChar j : ℂ) * ((Real.exp (-t) : ℝ) : ℂ)‖ < 1 := by
      rw [norm_mul, norm_std, one_mul]; exact hx
    exact HasSum.mul_left (ψ j) (hasSum_geometric_of_norm_lt_one hn)
  have h2 := hasSum_sum fun j (_ : j ∈ univ) => h1 j
  convert h2 using 1
  · ext n
    have h3 := gaussSum_mulShift_of_isPrimitive (e := ZMod.stdAddChar) hψ (n : ZMod f)
    rw [mul_comm (gaussSum _ _), ← h3, gaussSum, sum_mul]
    refine sum_congr rfl fun j _ => ?_
    rw [mul_pow, ← ofReal_pow, ← Real.exp_nat_mul, AddChar.mulShift_apply, ← nsmul_eq_mul,
      AddChar.map_nsmul_eq_pow, mul_assoc, neg_mul, mul_neg]
  · rw [gen, ← sub_eq_zero, ← sum_sub_distrib, ← neg_eq_zero, ← sum_neg_distrib, ← hs]
    refine sum_congr rfl fun j _ => ?_
    by_cases hj : j = 0
    · simp [hj, h0]
    have := slitPlane_ne_zero (one_sub_mem_slitPlane (norm_std j) (std_ne_one hj)
      (Real.exp_pos (-t)).le (Real.exp_le_one_iff.mpr (by linarith)))
    field_simp
    ring

end OddDistribution
