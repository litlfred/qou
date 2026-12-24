import QOU.Transcendental.BraidKnotOctonion.Clausen.IntegralLeSumLogSinIcc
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
# `Clausen`, step 36 of 50: `sum_log_sin_le_integral_falling_Icc`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_log_sin_le_integral_falling_Icc
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4e-ii, upper (sorry-free).** Falling-half Kashaev-indexed
    upper bound: on `[mπ/N, kπ/N] ⊆ [π/2, π)`,
    `(π/N)·Σ_{j∈Icc (m+1) k} log(2sin(jπ/N)) ≤ ∫_{mπ/N}^{kπ/N}` — the falling
    sums are right-endpoint sums of an antitone integrand. (bean qou-x5mg) -/
theorem sum_log_sin_le_integral_falling_Icc {N m k : ℕ} (hN : 1 ≤ N) (hmk : m ≤ k)
    (hlo : π / 2 ≤ (m : ℝ) * (π / N)) (hhi : (k : ℝ) * (π / N) < π) :
    (π / N) * ∑ j ∈ Finset.Icc (m + 1) k,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
      ≤ ∫ u in ((m : ℝ) * (π / N))..((k : ℝ) * (π / N)),
          Real.log (2 * Real.sin u) := by
  have h := sum_log_sin_le_integral_falling hN hmk hlo hhi
  have hre := sum_Icc_succ_eq_sum_Ico
    (fun j => Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) m k
  have hcast : (∑ i ∈ Finset.Ico m k,
        (fun j : ℕ => Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) (i + 1))
      = ∑ i ∈ Finset.Ico m k,
          Real.log (2 * Real.sin (((i : ℝ) + 1) * (π / N))) := by
    refine Finset.sum_congr rfl (fun i _ => ?_)
    push_cast
    ring_nf
  rw [hre, hcast]
  exact h


end QOU.Knot
