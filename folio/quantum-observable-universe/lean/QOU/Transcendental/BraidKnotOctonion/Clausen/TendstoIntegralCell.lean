import QOU.Transcendental.BraidKnotOctonion.Clausen.ClausenTwoPi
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
# `Clausen`, step 32 of 50: `tendsto_integral_cell`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 tendsto_integral_cell
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4d-1 (sorry-free).** The cell integral `∫₀^{C·π/N}` of the
    log-sine vanishes as `N → ∞` — the singular first cell contributes nothing
    in the limit. Via E4a + continuity of `clausen` at `0`. (bean qou-x5mg) -/
theorem tendsto_integral_cell (C : ℝ) :
    Filter.Tendsto (fun N : ℕ => ∫ u in (0:ℝ)..(C * (π / N)), Real.log (2 * Real.sin u))
      Filter.atTop (nhds 0) := by
  have hrw : ∀ N : ℕ, (∫ u in (0:ℝ)..(C * (π / N)), Real.log (2 * Real.sin u))
      = -clausen (2 * (C * (π / N))) / 2 := fun N => integral_log_two_sin _
  simp only [hrw]
  have h1 : Filter.Tendsto (fun N : ℕ => 2 * C * π / N) Filter.atTop (nhds 0) :=
    tendsto_const_div_atTop_nhds_zero_nat (2 * C * π)
  have h2 : Filter.Tendsto (fun N : ℕ => clausen (2 * (C * (π / N))))
      Filter.atTop (nhds 0) := by
    have hcomp := (continuous_clausen.tendsto 0).comp
      (by simpa [mul_div_assoc, mul_assoc] using h1)
    simpa [clausen_zero, Function.comp_def, mul_div_assoc, mul_assoc] using hcomp
  simpa using (h2.neg).div_const 2


end QOU.Knot
