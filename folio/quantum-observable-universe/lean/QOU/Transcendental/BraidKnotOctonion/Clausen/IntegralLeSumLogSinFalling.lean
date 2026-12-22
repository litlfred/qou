import QOU.Transcendental.BraidKnotOctonion.Clausen.SumLogSinLeIntegralFalling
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
# `Clausen`, step 26 of 50: `integral_le_sum_log_sin_falling`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_le_sum_log_sin_falling
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4c, falling-half upper bound (sorry-free).** On a window
    `[k₁π/N, k₂π/N] ⊆ [π/2, π)`, the integral is dominated by `π/N` times the
    left-endpoint log-sine sum — library `AntitoneOn.integral_le_sum_Ico`,
    same transport. (bean qou-x5mg) -/
theorem integral_le_sum_log_sin_falling {N k₁ k₂ : ℕ} (hN : 1 ≤ N) (h12 : k₁ ≤ k₂)
    (hlo : π / 2 ≤ (k₁ : ℝ) * (π / N)) (hhi : (k₂ : ℝ) * (π / N) < π) :
    (∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)), Real.log (2 * Real.sin u))
      ≤ (π / N) * ∑ i ∈ Finset.Ico k₁ k₂,
          Real.log (2 * Real.sin ((i : ℝ) * (π / N))) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hh : (0 : ℝ) < π / N := by positivity
  have hanti : AntitoneOn (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N))))
      (Set.Icc ((k₁ : ℕ) : ℝ) ((k₂ : ℕ) : ℝ)) := by
    simpa using antitoneOn_log_two_sin_mul hh (c₁ := (k₁ : ℝ)) (c₂ := (k₂ : ℝ)) hlo hhi
  have hlib := AntitoneOn.integral_le_sum_Ico (a := k₁) (b := k₂) h12 hanti
  have hcov : (∫ v in ((k₁ : ℕ) : ℝ)..((k₂ : ℕ) : ℝ),
        Real.log (2 * Real.sin (v * (π / N))))
      = (π / N)⁻¹ * ∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)),
          Real.log (2 * Real.sin u) := by
    rw [intervalIntegral.integral_comp_mul_right
      (f := fun u => Real.log (2 * Real.sin u)) (ne_of_gt hh)]
    norm_num
  have hsum : (∑ x ∈ Finset.Ico k₁ k₂,
        (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N)))) ((x : ℕ) : ℝ))
      = ∑ i ∈ Finset.Ico k₁ k₂,
          Real.log (2 * Real.sin ((i : ℝ) * (π / N))) :=
    Finset.sum_congr rfl (fun i _ => rfl)
  rw [hcov, hsum] at hlib
  calc (∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)), Real.log (2 * Real.sin u))
      = (π / N) * ((π / N)⁻¹ * ∫ u in ((k₁ : ℝ) * (π / N))..((k₂ : ℝ) * (π / N)),
          Real.log (2 * Real.sin u)) := by
        field_simp
    _ ≤ (π / N) * ∑ i ∈ Finset.Ico k₁ k₂,
          Real.log (2 * Real.sin ((i : ℝ) * (π / N))) :=
        mul_le_mul_of_nonneg_left hlib (le_of_lt hh)


end QOU.Knot
