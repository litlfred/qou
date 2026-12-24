import QOU.Transcendental.BraidKnotOctonion.Clausen.LogTwoSinLeLogTwo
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
# `Clausen`, step 39 of 50: `log_two_sin_ge_boundary`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_two_sin_ge_boundary
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **E5b floor (sorry-free).** On the mirror-symmetric window `[h, π−h]`
    (with `0 < h ≤ π/2`), the unimodal log-sine integrand is at least its
    common boundary value `f(h)`: by monotonicity up to `π/2` and the
    reflection `sin(π−u) = sin u` beyond. -/
theorem log_two_sin_ge_boundary {h u : ℝ} (hh : 0 < h) (hhalf : h ≤ π / 2)
    (hu1 : h ≤ u) (hu2 : u ≤ π - h) :
    Real.log (2 * Real.sin h) ≤ Real.log (2 * Real.sin u) := by
  have hpi := Real.pi_pos
  rcases le_or_gt u (π / 2) with hcase | hcase
  · exact monotoneOn_log_two_sin ⟨hh, hhalf⟩ ⟨lt_of_lt_of_le hh hu1, hcase⟩ hu1
  · have hmirror : Real.log (2 * Real.sin u) = Real.log (2 * Real.sin (π - u)) := by
      rw [Real.sin_pi_sub]
    have hmirror' : Real.log (2 * Real.sin h) = Real.log (2 * Real.sin h) := rfl
    rw [hmirror]
    exact monotoneOn_log_two_sin ⟨hh, hhalf⟩
      ⟨by linarith, by linarith⟩ (by linarith)


end QOU.Knot
