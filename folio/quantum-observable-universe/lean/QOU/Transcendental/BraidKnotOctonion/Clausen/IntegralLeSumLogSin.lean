import QOU.Transcendental.BraidKnotOctonion.Clausen.MonotoneOnLogTwoSinMul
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
# `Clausen`, step 22 of 50: `integral_le_sum_log_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_le_sum_log_sin
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4c, rising-half lower bound (sorry-free).** On the shifted
    window `[π/N, kπ/N]` inside the rising half, the integral is dominated by
    `π/N` times the right-endpoint log-sine sum — library
    `MonotoneOn.integral_le_sum_Ico` on the unit grid, transported by the
    change of variables `u = v·π/N`. (bean qou-x5mg) -/
theorem integral_le_sum_log_sin {N k : ℕ} (hN : 1 ≤ N) (hk : 1 ≤ k)
    (hhalf : (k : ℝ) * (π / N) ≤ π / 2) :
    (∫ u in ((π : ℝ) / N)..((k : ℝ) * (π / N)), Real.log (2 * Real.sin u))
      ≤ (π / N) * ∑ i ∈ Finset.Ico 1 k,
          Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N))) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hh : (0 : ℝ) < π / N := by positivity
  have hmono : MonotoneOn (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N))))
      (Set.Icc ((1 : ℕ) : ℝ) ((k : ℕ) : ℝ)) := by
    simpa using monotoneOn_log_two_sin_mul hh (c := (k : ℝ)) hhalf
  have hlib := MonotoneOn.integral_le_sum_Ico (a := 1) (b := k) hk hmono
  have hcov : (∫ v in ((1 : ℕ) : ℝ)..((k : ℕ) : ℝ),
        Real.log (2 * Real.sin (v * (π / N))))
      = (π / N)⁻¹ * ∫ u in ((π : ℝ) / N)..((k : ℝ) * (π / N)),
          Real.log (2 * Real.sin u) := by
    rw [intervalIntegral.integral_comp_mul_right
      (f := fun u => Real.log (2 * Real.sin u)) (ne_of_gt hh)]
    norm_num
  have hsum : (∑ i ∈ Finset.Ico 1 k,
        (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N)))) ((i + 1 : ℕ) : ℝ))
      = ∑ i ∈ Finset.Ico 1 k,
          Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N))) := by
    refine Finset.sum_congr rfl (fun i _ => ?_)
    push_cast
    ring_nf
  rw [hcov, hsum] at hlib
  calc (∫ u in ((π : ℝ) / N)..((k : ℝ) * (π / N)), Real.log (2 * Real.sin u))
      = (π / N) * ((π / N)⁻¹ * ∫ u in ((π : ℝ) / N)..((k : ℝ) * (π / N)),
          Real.log (2 * Real.sin u)) := by
        field_simp
    _ ≤ (π / N) * ∑ i ∈ Finset.Ico 1 k,
          Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N))) :=
        mul_le_mul_of_nonneg_left hlib (le_of_lt hh)


end QOU.Knot
