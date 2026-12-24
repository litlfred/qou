import QOU.Transcendental.BraidKnotOctonion.Clausen.AbsLogTwoSinLe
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
# `Clausen`, step 42 of 50: `integral_log_sin_window`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_log_sin_window
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **E5 F-bridge (sorry-free).** The log-sine integral over any window as a
    Clausen-primitive difference: `∫_a^b = F(b) − F(a)` with
    `F(x) = −clausen(2x)/2`. -/
theorem integral_log_sin_window (a b : ℝ) :
    (∫ u in a..b, Real.log (2 * Real.sin u))
      = (-clausen (2 * b) / 2) - (-clausen (2 * a) / 2) := by
  have hadd := intervalIntegral.integral_add_adjacent_intervals
    (intervalIntegrable_log_two_sin 0 a) (intervalIntegrable_log_two_sin a b)
  have h1 := integral_log_two_sin a
  have h2 := integral_log_two_sin b
  linarith


end QOU.Knot
