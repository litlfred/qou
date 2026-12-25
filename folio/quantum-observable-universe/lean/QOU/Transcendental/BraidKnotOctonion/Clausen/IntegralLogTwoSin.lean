import QOU.Transcendental.BraidKnotOctonion.Clausen.Cl2PiDivThreePos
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
# `Clausen`, step 18 of 50: `integral_log_two_sin`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 integral_log_two_sin
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **Saddle brick E4a (sorry-free).** The log-sine integral is the Clausen
    primitive under `t = 2u`: `∫₀^a log(2 sin u) du = −clausen(2a)/2` — the
    continuum limit the Kashaev Riemann sums converge to (bean qou-x5mg). -/
theorem integral_log_two_sin (a : ℝ) :
    ∫ u in (0:ℝ)..a, Real.log (2 * Real.sin u) = -clausen (2 * a) / 2 := by
  have h := intervalIntegral.integral_comp_div
    (f := fun u => Real.log (2 * Real.sin u)) (a := (0:ℝ)) (b := 2 * a)
    (c := 2) two_ne_zero
  simp only [zero_div, smul_eq_mul] at h
  rw [show (2 * a) / 2 = a by ring] at h
  have hcl : clausen (2 * a)
      = -∫ t in (0:ℝ)..(2 * a), Real.log (2 * Real.sin (t / 2)) := by
    unfold clausen
    rw [intervalIntegral.integral_neg]
  rw [hcl, h]
  ring


end QOU.Knot
