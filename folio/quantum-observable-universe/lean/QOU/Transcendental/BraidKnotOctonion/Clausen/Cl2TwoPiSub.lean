import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenEqSeries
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
# `Clausen`, step 15 of 50: `Cl_2_two_pi_sub`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 Cl_2_two_pi_sub
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Antisymmetry of `Cl_2` about `π` (saddle brick E2, sorry-free).**
    `Cl_2(2π − θ) = −Cl_2(θ)`: termwise `sin((k+1)(2π−θ)) = −sin((k+1)θ)` by
    `2π`-periodicity (`Real.sin_int_mul_two_pi_sub`). Locates the minimum of
    `Cl_2` on `(0,2π)` at `θ = 5π/3` with value `−Cl_2(π/3)` — the value the
    Kashaev saddle max `−2Cl_2(2πx)` attains at `x = 5/6`, feeding the
    existence/value program for `VolumeConjecture41` (bean qou-yrog). -/
theorem Cl_2_two_pi_sub (θ : ℝ) :
    ClausenFunctionMathlibFiller.Cl_2 (2 * π - θ) = -ClausenFunctionMathlibFiller.Cl_2 θ := by
  unfold ClausenFunctionMathlibFiller.Cl_2
  rw [← tsum_neg]
  congr 1
  funext k
  have h : ((k : ℝ) + 1) * (2 * π - θ)
      = ((k + 1 : ℤ) : ℝ) * (2 * π) - ((k : ℝ) + 1) * θ := by push_cast; ring
  rw [h, Real.sin_int_mul_two_pi_sub, neg_div]


end QOU.Knot
