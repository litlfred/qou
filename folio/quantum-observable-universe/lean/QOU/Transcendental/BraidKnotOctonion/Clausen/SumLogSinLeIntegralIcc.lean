import QOU.Transcendental.BraidKnotOctonion.Clausen.TendstoFirstTerm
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
# `Clausen`, step 34 of 50: `sum_log_sin_le_integral_Icc`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_log_sin_le_integral_Icc
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4e-i, upper (sorry-free).** The Kashaev-indexed rising-half
    upper bound: `(π/N)·Σ_{j∈Icc 1 k} log(2sin(jπ/N)) ≤ ∫_{π/N}^{(k+1)π/N}` —
    E4c-upper with the grid `Ico 1 (k+1)` rewritten to the Kashaev index set
    `Icc 1 k`. (bean qou-x5mg) -/
theorem sum_log_sin_le_integral_Icc {N k : ℕ} (hN : 1 ≤ N) (hk : 1 ≤ k)
    (hhalf : ((k : ℝ) + 1) * (π / N) ≤ π / 2) :
    (π / N) * ∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
      ≤ ∫ u in ((π : ℝ) / N)..(((k : ℝ) + 1) * (π / N)),
          Real.log (2 * Real.sin u) := by
  have h := sum_log_sin_le_integral hN hk hhalf
  rwa [Nat.Ico_succ_right] at h


end QOU.Knot
