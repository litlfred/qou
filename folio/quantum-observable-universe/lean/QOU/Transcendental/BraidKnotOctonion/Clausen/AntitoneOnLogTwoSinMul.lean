import QOU.Transcendental.BraidKnotOctonion.Clausen.SumLogSinLeIntegral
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
# `Clausen`, step 24 of 50: `antitoneOn_log_two_sin_mul`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 antitoneOn_log_two_sin_mul
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **E4c helper, falling half (sorry-free).** On the unit grid `[c₁, c₂]`, the
    rescaled `v ↦ log(2 sin(v·h))` inherits E4b's antitonicity when
    `π/2 ≤ c₁·h` and `c₂·h < π`. -/
theorem antitoneOn_log_two_sin_mul {h : ℝ} (hh : 0 < h) {c₁ c₂ : ℝ}
    (hc1 : π / 2 ≤ c₁ * h) (hc2 : c₂ * h < π) :
    AntitoneOn (fun v : ℝ => Real.log (2 * Real.sin (v * h))) (Set.Icc c₁ c₂) := by
  intro u hu v hv huv
  have h1 : u * h ∈ Set.Ico (π / 2) π :=
    ⟨by nlinarith [hu.1], by nlinarith [hu.2]⟩
  have h2 : v * h ∈ Set.Ico (π / 2) π :=
    ⟨by nlinarith [hv.1], by nlinarith [hv.2]⟩
  exact antitoneOn_log_two_sin h1 h2 (by nlinarith)


end QOU.Knot
