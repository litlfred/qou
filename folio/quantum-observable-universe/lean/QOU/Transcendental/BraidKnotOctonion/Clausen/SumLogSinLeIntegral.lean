import QOU.Transcendental.BraidKnotOctonion.Clausen.IntegralLeSumLogSin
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
# `Clausen`, step 23 of 50: `sum_log_sin_le_integral`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_log_sin_le_integral
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4c, rising-half upper bound (sorry-free).** `π/N` times the
    left-endpoint log-sine sum `Σ_{j=1}^{k}` is dominated by the integral over
    the widened window `[π/N, (k+1)π/N]` — library
    `MonotoneOn.sum_le_integral_Ico`, same transport. (bean qou-x5mg) -/
theorem sum_log_sin_le_integral {N k : ℕ} (hN : 1 ≤ N) (hk : 1 ≤ k)
    (hhalf : ((k : ℝ) + 1) * (π / N) ≤ π / 2) :
    (π / N) * ∑ i ∈ Finset.Ico 1 (k + 1),
        Real.log (2 * Real.sin ((i : ℝ) * (π / N)))
      ≤ ∫ u in ((π : ℝ) / N)..(((k : ℝ) + 1) * (π / N)),
          Real.log (2 * Real.sin u) := by
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hN
  have hh : (0 : ℝ) < π / N := by positivity
  have hmono : MonotoneOn (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N))))
      (Set.Icc ((1 : ℕ) : ℝ) (((k + 1 : ℕ)) : ℝ)) := by
    have := monotoneOn_log_two_sin_mul hh (c := (k : ℝ) + 1) hhalf
    have hcast : (((k + 1 : ℕ)) : ℝ) = (k : ℝ) + 1 := by push_cast; ring
    simpa [hcast] using this
  have hlib := MonotoneOn.sum_le_integral_Ico (a := 1) (b := k + 1)
    (by omega) hmono
  have hcov : (∫ v in ((1 : ℕ) : ℝ)..(((k + 1 : ℕ)) : ℝ),
        Real.log (2 * Real.sin (v * (π / N))))
      = (π / N)⁻¹ * ∫ u in ((π : ℝ) / N)..(((k : ℝ) + 1) * (π / N)),
          Real.log (2 * Real.sin u) := by
    rw [intervalIntegral.integral_comp_mul_right
      (f := fun u => Real.log (2 * Real.sin u)) (ne_of_gt hh)]
    push_cast
    norm_num
  have hsum : (∑ x ∈ Finset.Ico 1 (k + 1),
        (fun v : ℝ => Real.log (2 * Real.sin (v * (π / N)))) ((x : ℕ) : ℝ))
      = ∑ i ∈ Finset.Ico 1 (k + 1),
          Real.log (2 * Real.sin ((i : ℝ) * (π / N))) := by
    refine Finset.sum_congr rfl (fun i _ => rfl)
  rw [hcov, hsum] at hlib
  calc (π / N) * ∑ i ∈ Finset.Ico 1 (k + 1),
        Real.log (2 * Real.sin ((i : ℝ) * (π / N)))
      ≤ (π / N) * ((π / N)⁻¹ * ∫ u in ((π : ℝ) / N)..(((k : ℝ) + 1) * (π / N)),
          Real.log (2 * Real.sin u)) :=
        mul_le_mul_of_nonneg_left hlib (le_of_lt hh)
    _ = ∫ u in ((π : ℝ) / N)..(((k : ℝ) + 1) * (π / N)),
          Real.log (2 * Real.sin u) := by
        field_simp


end QOU.Knot
