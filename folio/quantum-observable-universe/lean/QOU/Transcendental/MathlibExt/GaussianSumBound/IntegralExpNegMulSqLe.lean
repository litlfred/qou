import QOU.Transcendental.MathlibExt.GaussianSumBound
import Mathlib.Analysis.SumIntegralComparisons
import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# `GaussianSumBound`, step 2 of 4: `integral_exp_neg_mul_sq_le`

Split from `QOU.Transcendental.MathlibExt.GaussianSumBound` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_exp_neg_mul_sq_le
-/


namespace MathlibExt

open Real MeasureTheory


/-- `∫_0^M e^{−a x²} ≤ ½√(π/a)` — the half-line Gaussian dominates any
initial segment of it. -/
theorem integral_exp_neg_mul_sq_le {a M : ℝ} (ha : 0 < a) (hM : 0 ≤ M) :
    ∫ x in (0:ℝ)..M, Real.exp (-a * x ^ 2) ≤ Real.sqrt (π / a) / 2 := by
  have h1 : ∫ x in (0:ℝ)..M, Real.exp (-a * x ^ 2)
      ≤ ∫ x in Set.Ioi (0:ℝ), Real.exp (-a * x ^ 2) := by
    rw [intervalIntegral.integral_of_le hM]
    apply MeasureTheory.setIntegral_mono_set
    · exact (integrable_exp_neg_mul_sq ha).integrableOn
    · filter_upwards with x using (Real.exp_pos _).le
    · exact Filter.Eventually.of_forall (fun x hx => Set.mem_Ioi.mpr hx.1)
  rwa [integral_gaussian_Ioi] at h1


end MathlibExt
