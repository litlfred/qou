import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.GaussianSumBounds.AntitoneOnExpNegMulSq
import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralExpNegMulSqLeHalf

/-!
# `sum_exp_neg_mul_succ_sq_le`

One link of `QOU.Transcendental.MathlibExt.GaussianSumBounds`:
GaussianSumBounds.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
