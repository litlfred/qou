import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Tactic.Linarith

/-!
# `1 - c x` avoids the branch cut

Step of the evaluation of `L(1, χ)` for odd `χ`, `GaussSumMulLFunctionEqBernoulli`.

Archimedean step: T3 one_sub_mem_slitPlane
-/

set_option autoImplicit false
open Complex

namespace OddDistribution

/-- `1 - c x` lies in the slit plane for `|c| = 1`, `c ≠ 1`, `0 ≤ x ≤ 1`. -/
theorem one_sub_mem_slitPlane {c : ℂ} (hc : ‖c‖ = 1) (hc1 : c ≠ 1) {x : ℝ} (h0 : 0 ≤ x)
    (h1 : x ≤ 1) : 1 - c * x ∈ slitPlane := by
  have hre : c.re < 1 := by
    have h2 : normSq c = 1 := by rw [normSq_eq_norm_sq, hc]; norm_num
    rw [normSq_apply] at h2
    refine lt_of_le_of_ne (by nlinarith [mul_self_nonneg c.im]) fun h => hc1 ?_
    rw [h] at h2
    exact Complex.ext h (by simpa using (by nlinarith : c.im * c.im = 0))
  refine Or.inl ?_
  simp only [sub_re, one_re, mul_re, ofReal_re, ofReal_im, mul_zero, sub_zero]
  rcases h1.lt_or_eq with h | h
  · nlinarith [abs_re_le_norm c, hc, le_abs_self c.re, neg_abs_le c.re]
  · rw [h]; linarith

end OddDistribution
