import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenZero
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
# `Clausen`, step 30 of 50: `clausen_eqOn_Icc`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausen_eqOn_Icc
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- The series↔integral bridge extends to the CLOSED interval `[0, 2π]` by
    continuity of both sides (`Set.EqOn.closure`). -/
theorem clausen_eqOn_Icc :
    Set.EqOn clausen ClausenFunctionMathlibFiller.Cl_2 (Set.Icc (0:ℝ) (2 * π)) := by
  have hpi := Real.pi_pos
  have h := clausen_eqOn_Cl_2.closure continuous_clausen continuous_Cl_2
  rwa [closure_Ioo (by linarith : (0:ℝ) ≠ 2 * π)] at h


end QOU.Knot
