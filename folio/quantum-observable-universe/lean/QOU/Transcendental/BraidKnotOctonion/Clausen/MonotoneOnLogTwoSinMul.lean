import QOU.Transcendental.BraidKnotOctonion.Clausen.AntitoneOnLogTwoSin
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
# `Clausen`, step 21 of 50: `monotoneOn_log_two_sin_mul`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 monotoneOn_log_two_sin_mul
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **E4c helper (sorry-free).** On the unit grid `[1, c]`, the rescaled
    `v ↦ log(2 sin(v·h))` inherits E4b's monotonicity when `c·h ≤ π/2`. -/
theorem monotoneOn_log_two_sin_mul {h : ℝ} (hh : 0 < h) {c : ℝ}
    (hc : c * h ≤ π / 2) :
    MonotoneOn (fun v : ℝ => Real.log (2 * Real.sin (v * h))) (Set.Icc 1 c) := by
  intro u hu v hv huv
  have h1 : u * h ∈ Set.Ioc 0 (π / 2) :=
    ⟨by nlinarith [hu.1], by nlinarith [hu.2]⟩
  have h2 : v * h ∈ Set.Ioc 0 (π / 2) :=
    ⟨by nlinarith [hv.1], by nlinarith [hv.2]⟩
  exact monotoneOn_log_two_sin h1 h2 (by nlinarith)


end QOU.Knot
