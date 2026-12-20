import QOU.Transcendental.BraidKnotOctonion.Clausen.MonotoneOnLogTwoSin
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
# `Clausen`, step 20 of 50: `antitoneOn_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 antitoneOn_log_two_sin
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4b, falling half (sorry-free).** `log(2 sin)` is antitone on
    `[π/2, π)` — by the reflection `sin u = sin(π − u)` and the rising half. -/
theorem antitoneOn_log_two_sin :
    AntitoneOn (fun u => Real.log (2 * Real.sin u)) (Set.Ico (π / 2) π) := by
  have hpi := Real.pi_pos
  intro u hu v hv huv
  have hsv : 0 < Real.sin v :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [hv.1]) hv.2
  have hsvu : Real.sin v ≤ Real.sin u := by
    rw [← Real.sin_pi_sub u, ← Real.sin_pi_sub v]
    rcases eq_or_lt_of_le huv with h | h
    · rw [h]
    · exact le_of_lt (Real.strictMonoOn_sin
        (Set.mem_Icc.mpr ⟨by linarith [hv.2], by linarith [hv.1]⟩)
        (Set.mem_Icc.mpr ⟨by linarith [hu.2], by linarith [hu.1]⟩)
        (by linarith))
  exact Real.log_le_log (by linarith) (by linarith)


end QOU.Knot
