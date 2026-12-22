import QOU.Transcendental.BraidKnotOctonion.Clausen.AntitoneOnLogTwoSinMul
import Mathlib.Analysis.SpecialFunctions.Integrability.LogMeromorphic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.PSeries
import Mathlib.Analysis.Calculus.SmoothSeries
import Mathlib.Analysis.SpecialFunctions.Integrals.LogTrigonometric
import Mathlib.Analysis.Complex.AbelLimit
import Mathlib.Analysis.SpecialFunctions.Complex.LogBounds
import Mathlib.Analysis.SumIntegralComparisons
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.PolylogArgumentAlgebra

/-!
# `Clausen`, step 25 of 50: `sum_log_sin_le_integral_falling`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_log_sin_le_integral_falling
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4c, falling-half lower bound (sorry-free).** On a window
    `[k₁π/N, k₂π/N] ⊆ [π/2, π)`, the right-endpoint log-sine sum is dominated
    by the integral — library `AntitoneOn.sum_le_integral_Ico`, transported by
    `u = v·π/N`. (bean qou-x5mg) -/
theorem sum_log_sin_le_integral_falling {N k₁ k₂ : ℕ} (hN : 1 ≤ N) (h12 : k₁ ≤ k₂)
    (hlo : π / 2 ≤ (k₁ : ℝ) * (π / N)) (hhi : (k₂ : ℝ) * (π / N) < π) :
    (π / N) * ∑ i ∈ Finset.Ico k₁ k₂,
        Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N)))
      ≤ ∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)),
          Real.log (2 * Real.sin u) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hh : (0 : ℝ) < π / N := by positivity
  have hanti : AntitoneOn (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N))))
      (Set.Icc ((k₁ : ℕ) : ℝ) ((k₂ : ℕ) : ℝ)) := by
    simpa using antitoneOn_log_two_sin_mul hh (c₁ := (k₁ : ℝ)) (c₂ := (k₂ : ℝ)) hlo hhi
  have hlib := AntitoneOn.sum_le_integral_Ico (a := k₁) (b := k₂) h12 hanti
  have hcov : (∫ v in ((k₁ : ℕ) : ℝ)..((k₂ : ℕ) : ℝ),
        Real.log (2 * Real.sin (v * (π / N))))
      = (π / N)⁻¹ * ∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)),
          Real.log (2 * Real.sin u) := by
    rw [intervalIntegral.integral_comp_mul_right
      (f := fun u => Real.log (2 * Real.sin u)) (ne_of_gt hh)]
    norm_num
  have hsum : (∑ i ∈ Finset.Ico k₁ k₂,
        (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N)))) ((i + 1 : ℕ) : ℝ))
      = ∑ i ∈ Finset.Ico k₁ k₂,
          Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N))) := by
    refine Finset.sum_congr rfl (fun i _ => ?_)
    push_cast
    ring_nf
  rw [hcov, hsum] at hlib
  calc (π / N) * ∑ i ∈ Finset.Ico k₁ k₂,
        Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N)))
      ≤ (π / N) * ((π / N)⁻¹ * ∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)),
          Real.log (2 * Real.sin u)) :=
        mul_le_mul_of_nonneg_left hlib (le_of_lt hh)
    _ = ∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)),
          Real.log (2 * Real.sin u) := by
        field_simp


end QOU.Knot
