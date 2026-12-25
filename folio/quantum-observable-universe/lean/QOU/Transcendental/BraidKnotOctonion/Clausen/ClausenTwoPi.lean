import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenEqOnIcc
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
# `Clausen`, step 31 of 50: `clausen_two_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 clausen_two_pi
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- `clausen(2π) = 0` — the right endpoint, by the closed-interval bridge and
    `Cl₂(2π) = 0`. Equivalently `∫₀^π log(2 sin u) du = 0`. -/
@[simp] theorem clausen_two_pi : clausen (2 * π) = 0 := by
  have hpi := Real.pi_pos
  rw [clausen_eqOn_Icc ⟨by linarith, le_refl _⟩, ClausenFunctionMathlibFiller.Cl_2_two_pi]


end QOU.Knot
