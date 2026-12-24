import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableRealLogOneSubMul

/-!
# `ComplexDilogarithmOnCut`, step 6 of 26: `intervalIntegrable_arg_step`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 intervalIntegrable_arg_step
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- The bounded `arg` half: a two-valued step function is interval-integrable. -/
theorem intervalIntegrable_arg_step (x a b : ℝ) :
    IntervalIntegrable (fun t : ℝ => if 1 - x * t < 0 then Real.pi else 0)
      MeasureTheory.volume a b := by
  have hmeas : Measurable (fun t : ℝ => if 1 - x * t < 0 then Real.pi else 0) := by
    refine Measurable.ite ?_ measurable_const measurable_const
    exact measurableSet_lt (by fun_prop) measurable_const
  refine ⟨?_, ?_⟩ <;>
  · refine MeasureTheory.Measure.integrableOn_of_bounded (M := Real.pi) ?_
      hmeas.aestronglyMeasurable ?_
    · exact (measure_Ioc_lt_top).ne
    · filter_upwards with t
      by_cases h : 1 - x * t < 0 <;> simp [h, Real.pi_nonneg, abs_of_nonneg]

end QOU.MathlibExt
