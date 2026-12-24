import QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm
import QOU.Nuclear.FiveTwoSumRuleIntegrand

/-!
# `FiveTwoSumRuleIntegrandReal`, step 2 of 4: `intervalIntegrable_log_recipCubic_div`

Split from `QOU.Transcendental.Nuclear.FiveTwoSumRuleIntegrandReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 intervalIntegrable_log_recipCubic_div
-/


namespace FiveTwo

open Complex


/-- **Route 5's integral converges.**

`|log P(z)/z| ≤ 4` on `(0,1]`, immediately from `abs_log_recipCubic_le`, so the
integrand is a bounded measurable function on a set of finite measure. This is
what makes `−∫₀¹ log(1 − 2z + 3z² − z³)/z dz` a well-defined real number, and
hence what makes Route 5 a statement rather than a formal expression.

Contrast the series side: `Σₙ pₙ/n²` **diverges** (`|y₁| = 1.52 > 1`). The
restatement's whole value is that it moves the identity to a place where
convergence is elementary. -/
theorem intervalIntegrable_log_recipCubic_div :
    IntervalIntegrable (fun z : ℝ => Real.log (1 - 2 * z + 3 * z ^ 2 - z ^ 3) / z)
      MeasureTheory.volume 0 1 := by
  rw [intervalIntegrable_iff, Set.uIoc_of_le (by norm_num : (0 : ℝ) ≤ 1)]
  refine MeasureTheory.Measure.integrableOn_of_bounded (M := 4) (by simp) ?_ ?_
  · exact ((Real.measurable_log.comp (by fun_prop)).div measurable_id).aestronglyMeasurable
  · refine (MeasureTheory.ae_restrict_iff' measurableSet_Ioc).2
      (Filter.Eventually.of_forall fun z hz => ?_)
    have h0 : 0 < z := hz.1
    have h1 : z ≤ 1 := hz.2
    rw [Real.norm_eq_abs, abs_div, abs_of_pos h0, div_le_iff₀ h0]
    have hb := abs_log_recipCubic_le h0.le h1
    linarith


end FiveTwo
