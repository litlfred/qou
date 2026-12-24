/-
# The sum is at least its first term `1`

Archimedean step: T3 `one_le_kashaevSum`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs
import QOU.Transcendental.MassTheory.KashaevCarrier.FactorNonneg
import QOU.Core.NonnegSumProd

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

/-- For `N ≥ 1` the sum is at least its first term `1`: it is positive. -/
theorem one_le_kashaevSum {N : ℕ} (hN : 1 ≤ N) : 1 ≤ kashaevSum N :=
  QOU.Core.one_le_sum_range_of_term_zero (kashaevTerm N) (by simp [kashaevTerm])
    (fun k => QOU.Core.prod_Icc_nonneg _ (kashaevFactor_nonneg N) k) hN

end QOU.Transcendental.MassTheory.KashaevCarrier
