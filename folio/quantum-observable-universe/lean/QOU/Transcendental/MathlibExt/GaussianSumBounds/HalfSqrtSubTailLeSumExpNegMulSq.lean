import QOU.Transcendental.MathlibExt.GaussianSumBounds.IntegralIoiExpNegMulSqLe
import QOU.Transcendental.MathlibExt.GaussianSumBounds
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SumIntegralComparisons

/-!
# `GaussianSumBounds`, step 5 of 5: `half_sqrt_sub_tail_le_sum_exp_neg_mul_sq`

Split from `QOU.Transcendental.MathlibExt.GaussianSumBounds` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `GaussianSumBounds.lean`, which holds step 1.

Archimedean step: T2 half_sqrt_sub_tail_le_sum_exp_neg_mul_sq
-/

namespace MathlibExt
open Real MeasureTheory Set

/-- **Gaussian sum, below.**
`Σ_{m<n+1} e^{−a m²} ≥ ½√(π/a) − e^{−a (n+1)²}/(a (n+1))`. -/
theorem half_sqrt_sub_tail_le_sum_exp_neg_mul_sq {a : ℝ} (ha : 0 < a) (n : ℕ) :
    √(π / a) / 2 - Real.exp (-a * ((n : ℝ) + 1) ^ 2) / (a * ((n : ℝ) + 1))
      ≤ ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
  set T : ℝ := (n : ℝ) + 1 with hTdef
  clear_value T
  have hT : 0 < T := by rw [hTdef]; positivity
  -- left Riemann sum dominates the integral over `[0, T]`
  have hanti := antitoneOn_exp_neg_mul_sq ha.le (Icc (0:ℝ) (0 + ((n + 1 : ℕ) : ℝ)))
    (fun x hx => hx.1)
  have hsum := AntitoneOn.integral_le_sum hanti
  have hsum' : ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)
      ≤ ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
    have e1 : (0:ℝ) + ((n + 1 : ℕ) : ℝ) = T := by rw [hTdef]; push_cast; ring
    rw [e1] at hsum
    calc ∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)
        ≤ ∑ i ∈ Finset.range (n + 1), Real.exp (-a * ((0:ℝ) + i) ^ 2) := hsum
      _ = ∑ m ∈ Finset.range (n + 1), Real.exp (-a * (m : ℝ) ^ 2) := by
          refine Finset.sum_congr rfl fun i _ => ?_
          rw [zero_add]
  -- the half-line integral splits at `T`
  have hsplit : √(π / a) / 2
      = (∫ x in (0:ℝ)..T, Real.exp (-a * x ^ 2)) + ∫ x in Ioi T, Real.exp (-a * x ^ 2) := by
    rw [← integral_gaussian_Ioi a, intervalIntegral.integral_of_le hT.le,
      ← Ioc_union_Ioi_eq_Ioi hT.le]
    have hdisj : Disjoint (Ioc (0:ℝ) T) (Ioi T) :=
      Set.disjoint_left.mpr fun x hx1 hx2 => absurd hx1.2 (not_le.mpr hx2)
    rw [setIntegral_union hdisj measurableSet_Ioi
      (integrable_exp_neg_mul_sq ha).integrableOn (integrable_exp_neg_mul_sq ha).integrableOn]
  have htail := integral_Ioi_exp_neg_mul_sq_le ha hT
  rw [hsplit]
  linarith

end MathlibExt
