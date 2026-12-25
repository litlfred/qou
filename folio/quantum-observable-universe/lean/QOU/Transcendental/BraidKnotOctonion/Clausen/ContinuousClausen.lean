import QOU.Transcendental.BraidKnotOctonion.Clausen.IntervalIntegrableLogTwoSin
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
# `Clausen`, step 28 of 50: `continuous_clausen`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_clausen
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **`clausen` is continuous (E4d support, sorry-free).** The primitive of an
    everywhere interval-integrable function is continuous
    (`intervalIntegral.continuous_primitive`). -/
theorem continuous_clausen : Continuous clausen := by
  unfold clausen
  exact intervalIntegral.continuous_primitive
    (fun a b => (intervalIntegrable_log_two_sin_half a b).neg) 0


end QOU.Knot
