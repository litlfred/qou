import QOU.Transcendental.Zeta.GammaMultiplication.NormOneSubExpTwoMul
import QOU.Transcendental.Zeta.GammaMultiplication
import MathlibExt.RootsOfUnityProduct
import QOU.Core.GammaMultiplicationAlgebra
import Mathlib.Analysis.SpecialFunctions.Gamma.Beta
import Mathlib.RingTheory.RootsOfUnity.Complex

/-!
# `GammaMultiplication`, step 3 of 10: `prod_sin_pi_div`

Split from `QOU.Transcendental.Zeta.GammaMultiplication` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GammaMultiplication.lean`, which holds step 1.

Archimedean step: T1 prod_sin_pi_div
-/

namespace QOU.Transcendental.Zeta.GammaMultiplication
open Complex Finset RootsOfUnityProduct
open scoped Real Topology
noncomputable section

/-- `2^{n−1} ∏_{k=1}^{n−1} sin(πk/n) = n`: absolute values of `∏ (1 − ζ^k) = n`. -/
theorem prod_sin_pi_div (n : ℕ) (hn : 0 < n) :
    2 ^ (n - 1) * ∏ k ∈ range (n - 1), Real.sin (π * ((1 + k) / n)) = n := by
  have hζ := isPrimitiveRoot_exp n hn.ne'
  have h := prod_one_sub_pow_eq hn hζ
  rw [prod_Ico_eq_prod_range] at h
  have h2 := congrArg norm h
  rw [norm_prod, norm_natCast] at h2
  rw [show (2 : ℝ) ^ (n - 1) = ∏ _k ∈ range (n - 1), (2 : ℝ) by simp, ← prod_mul_distrib]
  refine Eq.trans (prod_congr rfl fun k hk => ?_) h2
  have hk' : (k : ℝ) + 1 < n := by
    have := mem_range.mp hk; exact_mod_cast (by omega : k + 1 < n)
  have hnR : (0 : ℝ) < n := by exact_mod_cast hn
  have hθ : 0 < π * ((1 + k) / n) := by positivity
  have hθ' : π * ((1 + k) / n) < π := by
    rw [mul_lt_iff_lt_one_right Real.pi_pos, div_lt_one hnR]; linarith
  rw [← exp_nat_mul, show ((1 + k : ℕ) : ℂ) * (2 * π * I / n) =
      2 * ((π * ((1 + k) / n) : ℝ) : ℂ) * I by push_cast; ring,
    norm_one_sub_exp_two_mul, abs_of_pos (Real.sin_pos_of_pos_of_lt_pi hθ hθ')]

end
end QOU.Transcendental.Zeta.GammaMultiplication
