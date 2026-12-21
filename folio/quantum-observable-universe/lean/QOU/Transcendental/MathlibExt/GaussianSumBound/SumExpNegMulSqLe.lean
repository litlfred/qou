import QOU.Transcendental.MathlibExt.GaussianSumBound.IntegralExpNegMulSqLe
import Mathlib.Analysis.SumIntegralComparisons
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `GaussianSumBound`, step 3 of 4: `sum_exp_neg_mul_sq_le`

Split from `QOU.Transcendental.MathlibExt.GaussianSumBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_exp_neg_mul_sq_le
-/


namespace MathlibExt

open Real MeasureTheory


/-- **The discrete Gaussian sum, bounded uniformly in the number of terms.**
`∑_{d < m} e^{−a d²} ≤ 1 + ½√(π/a)`.  The `1` is the `d = 0` term, which the
integral comparison cannot see. -/
theorem sum_exp_neg_mul_sq_le {a : ℝ} (ha : 0 < a) (m : ℕ) :
    ∑ d ∈ Finset.range m, Real.exp (-a * (d : ℝ) ^ 2)
      ≤ 1 + Real.sqrt (π / a) / 2 := by
  have hsq : (0 : ℝ) ≤ Real.sqrt (π / a) / 2 := by positivity
  cases m with
  | zero => simpa using by linarith
  | succ n =>
      rw [Finset.sum_range_succ']
      have h0 : Real.exp (-a * ((0 : ℕ) : ℝ) ^ 2) = 1 := by norm_num
      rw [h0]
      have hsum : ∑ i ∈ Finset.range n, Real.exp (-a * ((i + 1 : ℕ) : ℝ) ^ 2)
          ≤ ∫ x in (0:ℝ)..(n : ℝ), Real.exp (-a * x ^ 2) := by
        have h := (antitoneOn_exp_neg_mul_sq_Icc (a := a) (M := (0 : ℝ) + (n : ℝ))
          ha).sum_le_integral
        simpa using h
      have hint := integral_exp_neg_mul_sq_le (a := a) (M := (n : ℝ)) ha
        (Nat.cast_nonneg n)
      linarith


end MathlibExt
