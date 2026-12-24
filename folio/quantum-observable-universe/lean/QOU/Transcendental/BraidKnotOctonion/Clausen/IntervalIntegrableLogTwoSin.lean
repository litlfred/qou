import QOU.Transcendental.BraidKnotOctonion.Clausen.IntegralLeSumLogSinFalling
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
# `Clausen`, step 27 of 50: `intervalIntegrable_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 intervalIntegrable_log_two_sin
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- The unhalved log-sine integrand is interval-integrable (transport of the
    halved version through `t = 2u`). -/
theorem intervalIntegrable_log_two_sin (a b : ℝ) :
    IntervalIntegrable (fun u => Real.log (2 * Real.sin u)) volume a b := by
  have h := (intervalIntegrable_log_two_sin_half (2 * a) (2 * b)).comp_mul_left (c := 2)
  have hfun : (fun x : ℝ => Real.log (2 * Real.sin (2 * x / 2)))
      = fun u : ℝ => Real.log (2 * Real.sin u) := by
    funext x; norm_num
  rw [hfun] at h
  simpa using h


end QOU.Knot
