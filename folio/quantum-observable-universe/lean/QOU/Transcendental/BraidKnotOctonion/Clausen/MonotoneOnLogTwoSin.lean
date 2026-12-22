import QOU.Transcendental.BraidKnotOctonion.Clausen.IntegralLogTwoSin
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
# `Clausen`, step 19 of 50: `monotoneOn_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 monotoneOn_log_two_sin
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4b, rising half (sorry-free).** `log(2 sin)` is monotone on
    `(0, π/2]` (strict monotonicity of `sin` + monotonicity of `log` on
    positives). The point `0` is excluded: `log(2 sin 0) = log 0 = 0` exceeds
    nearby negative values under Mathlib's `log 0 = 0` convention. -/
theorem monotoneOn_log_two_sin :
    MonotoneOn (fun u => Real.log (2 * Real.sin u)) (Set.Ioc 0 (π / 2)) := by
  have hpi := Real.pi_pos
  intro u hu v hv huv
  have hsu : 0 < Real.sin u :=
    Real.sin_pos_of_pos_of_lt_pi hu.1 (by linarith [hu.2])
  have hsv : Real.sin u ≤ Real.sin v := by
    rcases eq_or_lt_of_le huv with h | h
    · rw [h]
    · exact le_of_lt (Real.strictMonoOn_sin
        (Set.mem_Icc.mpr ⟨by linarith [hu.1], hu.2⟩)
        (Set.mem_Icc.mpr ⟨by linarith [hv.1], hv.2⟩) h)
  exact Real.log_le_log (by linarith) (by linarith)


end QOU.Knot
