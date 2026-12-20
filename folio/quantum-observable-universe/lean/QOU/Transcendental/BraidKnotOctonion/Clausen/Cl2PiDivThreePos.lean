import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenPiDivThreePos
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
# `Clausen`, step 17 of 50: `Cl_2_pi_div_three_pos`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Cl_2_pi_div_three_pos
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **`Cl₂(π/3) > 0` (saddle brick E3b, sorry-free).** Transported from the
    integral side through the machine-proved bridge `clausen_eq_series`. This is
    the strict positivity that makes the Kashaev saddle value
    `2 Cl₂(π/3) = Vol(4₁)` a genuine maximum (the `θ = 5π/3` minimum of `Cl₂`
    equals `−Cl₂(π/3) < 0 <` the endpoint values `0`; bean qou-yzs2). -/
theorem Cl_2_pi_div_three_pos : 0 < ClausenFunctionMathlibFiller.Cl_2 (π / 3) := by
  have hpi := Real.pi_pos
  have h := clausen_eq_series (θ := π / 3) ⟨by linarith, by linarith⟩
  rw [← h]
  exact clausen_pi_div_three_pos


end QOU.Knot
