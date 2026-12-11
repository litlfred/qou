import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralExpNegMulSqLeHalf
import QOU.Transcendental.MathlibExt.GaussianSumBounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons

/-!
# `GaussianSumBounds`, step 3 of 5: `sum_exp_neg_mul_succ_sq_le`

Split from `QOU.Transcendental.MathlibExt.GaussianSumBounds` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GaussianSumBounds.lean`, which holds step 1.

Archimedean step: T2 sum_exp_neg_mul_succ_sq_le
-/

namespace MathlibExt
open Real MeasureTheory Set

/-- **Gaussian sum, above.**  `Σ_{i<n} e^{−a (i+1)²} ≤ ½√(π/a)`. -/
theorem sum_exp_neg_mul_succ_sq_le {a : ℝ} (ha : 0 < a) (n : ℕ) :
    ∑ i ∈ Finset.range n, Real.exp (-a * ((i : ℝ) + 1) ^ 2) ≤ √(π / a) / 2 := by
  have hanti := antitoneOn_exp_neg_mul_sq ha.le (Icc (0:ℝ) (0 + n))
    (fun x hx => hx.1)
  have h := AntitoneOn.sum_le_integral hanti
  have hI := integral_exp_neg_mul_sq_le_half ha (by positivity : (0:ℝ) ≤ 0 + n)
  calc ∑ i ∈ Finset.range n, Real.exp (-a * ((i : ℝ) + 1) ^ 2)
      = ∑ i ∈ Finset.range n, Real.exp (-a * ((0:ℝ) + ((i + 1 : ℕ) : ℝ)) ^ 2) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        push_cast; ring_nf
    _ ≤ ∫ x in (0:ℝ)..0 + n, Real.exp (-a * x ^ 2) := h
    _ ≤ √(π / a) / 2 := hI

end MathlibExt
