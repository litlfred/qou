import QOU.Transcendental.BraidKnotOctonion.Clausen.LogTwoSinGeBoundary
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
# `Clausen`, step 40 of 50: `abs_integral_log_sin_cell_le`

Split from `QOU.Transcendental.BraidKnotOctonion.Clausen` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_integral_log_sin_cell_le
-/

set_option autoImplicit false


namespace QOU.Knot

export QOU.Core.PolylogArgumentAlgebra (sum_Icc_succ_eq_sum_Ico sum_Ico_eq_add_sum_Icc_sub)
open Real intervalIntegral MeasureTheory Filter Topology

/-- **E5b crude cell bound (sorry-free).** For any window `[a, b] ⊆ [h, π−h]`,
    the log-sine integral is at most `(b−a)·(|f(h)| + log 2)` in absolute value —
    the boundary-cell control the E5 stitch charges to the master error term.
    (bean qou-sho7) -/
theorem abs_integral_log_sin_cell_le {h a b : ℝ} (hh : 0 < h) (hhalf : h ≤ π / 2)
    (hab : a ≤ b) (ha : h ≤ a) (hb : b ≤ π - h) :
    |∫ u in a..b, Real.log (2 * Real.sin u)|
      ≤ (b - a) * (|Real.log (2 * Real.sin h)| + Real.log 2) := by
  have hpi := Real.pi_pos
  have hbound : ∀ x ∈ Set.uIoc a b,
      ‖Real.log (2 * Real.sin x)‖ ≤ |Real.log (2 * Real.sin h)| + Real.log 2 := by
    intro x hx
    rw [Set.uIoc_of_le hab] at hx
    have hx1 : h ≤ x := le_trans ha (le_of_lt hx.1)
    have hx2 : x ≤ π - h := le_trans hx.2 hb
    have hceil : Real.log (2 * Real.sin x) ≤ Real.log 2 :=
      log_two_sin_le_log_two (by linarith) (by linarith)
    have hfloor : Real.log (2 * Real.sin h) ≤ Real.log (2 * Real.sin x) :=
      log_two_sin_ge_boundary hh hhalf hx1 hx2
    rw [Real.norm_eq_abs, abs_le]
    constructor
    · have : -|Real.log (2 * Real.sin h)| ≤ Real.log (2 * Real.sin h) :=
        neg_abs_le _
      nlinarith [Real.log_nonneg (by norm_num : (1:ℝ) ≤ 2)]
    · nlinarith [abs_nonneg (Real.log (2 * Real.sin h))]
  have := intervalIntegral.norm_integral_le_of_norm_le_const hbound
  rw [Real.norm_eq_abs, abs_of_nonneg (by linarith : (0:ℝ) ≤ b - a)] at this
  calc |∫ u in a..b, Real.log (2 * Real.sin u)|
      ≤ (|Real.log (2 * Real.sin h)| + Real.log 2) * (b - a) := this
    _ = (b - a) * (|Real.log (2 * Real.sin h)| + Real.log 2) := by ring


end QOU.Knot
