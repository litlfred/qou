import QOU.Transcendental.MathlibExt.GaussianSumBound.SumExpNegMulSqLe
import Mathlib.Analysis.SumIntegralComparisons
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `GaussianSumBound`, step 4 of 4: `sum_exp_neg_mul_mul_pred_le`

Split from `QOU.Transcendental.MathlibExt.GaussianSumBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_exp_neg_mul_mul_pred_le
-/


namespace MathlibExt

open Real MeasureTheory


/-- The form a per-step tail bound produces: the penalty accumulated over `d`
steps is `1 + 2 + … + (d−1) = d(d−1)/2`, so the exponent carries `d(d−1)`, not
`d²`.  Costs one extra unit because `d(d−1) ≥ (d−1)²` fails at `d = 0`. -/
theorem sum_exp_neg_mul_mul_pred_le {a : ℝ} (ha : 0 < a) (m : ℕ) :
    ∑ d ∈ Finset.range m, Real.exp (-(a * (d : ℝ) * ((d : ℝ) - 1)))
      ≤ 2 + Real.sqrt (π / a) / 2 := by
  have hsq : (0 : ℝ) ≤ Real.sqrt (π / a) / 2 := by positivity
  cases m with
  | zero => simpa using by linarith
  | succ n =>
      rw [Finset.sum_range_succ']
      have h0 : Real.exp (-(a * ((0 : ℕ) : ℝ) * (((0 : ℕ) : ℝ) - 1))) = 1 := by
        norm_num
      rw [h0]
      have hstep : ∀ i ∈ Finset.range n,
          Real.exp (-(a * ((i + 1 : ℕ) : ℝ) * (((i + 1 : ℕ) : ℝ) - 1)))
            ≤ Real.exp (-a * (i : ℝ) ^ 2) := by
        intro i _
        refine Real.exp_le_exp.mpr ?_
        push_cast
        nlinarith [Nat.cast_nonneg (α := ℝ) i]
      have hle := Finset.sum_le_sum hstep
      have hbound := sum_exp_neg_mul_sq_le (a := a) ha n
      linarith


end MathlibExt
