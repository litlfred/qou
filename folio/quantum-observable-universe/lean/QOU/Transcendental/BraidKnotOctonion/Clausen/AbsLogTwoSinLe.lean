import QOU.Transcendental.BraidKnotOctonion.Clausen.AbsIntegralLogSinCellLe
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
# `Clausen`, step 41 of 50: `abs_log_two_sin_le`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_log_two_sin_le
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **E5c-2 — pointwise integrand bound (sorry-free).** On the mirror window
    `[h, π−h]`, `|log(2 sin u)| ≤ |log(2 sin h)| + log 2` — ceiling + floor
    combined. (bean qou-n8d0) -/
theorem abs_log_two_sin_le {h u : ℝ} (hh : 0 < h) (hhalf : h ≤ π / 2)
    (hu1 : h ≤ u) (hu2 : u ≤ π - h) :
    |Real.log (2 * Real.sin u)| ≤ |Real.log (2 * Real.sin h)| + Real.log 2 := by
  have hpi := Real.pi_pos
  have hceil : Real.log (2 * Real.sin u) ≤ Real.log 2 :=
    log_two_sin_le_log_two (by linarith) (by linarith)
  have hfloor : Real.log (2 * Real.sin h) ≤ Real.log (2 * Real.sin u) :=
    log_two_sin_ge_boundary hh hhalf hu1 hu2
  rw [abs_le]
  constructor
  · have := neg_abs_le (Real.log (2 * Real.sin h))
    nlinarith [Real.log_nonneg (by norm_num : (1:ℝ) ≤ 2)]
  · nlinarith [abs_nonneg (Real.log (2 * Real.sin h))]


end QOU.Knot
