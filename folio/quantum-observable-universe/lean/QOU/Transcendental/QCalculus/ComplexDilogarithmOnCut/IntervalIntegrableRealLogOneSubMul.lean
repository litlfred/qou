import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ArgOneSubMulOfReal

/-!
# `ComplexDilogarithmOnCut`, step 5 of 26: `intervalIntegrable_real_log_one_sub_mul`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 intervalIntegrable_real_log_one_sub_mul
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **`t ↦ Real.log (1 − x·t)` is interval-integrable on ANY interval**, the
logarithmic singularity at `t = 1/x` included.

Via `intervalIntegrable_log_norm_meromorphicOn`: `1 − x·t` is affine, hence
analytic, hence meromorphic, and `Real.log` is even so `‖·‖` costs nothing. -/
theorem intervalIntegrable_real_log_one_sub_mul (x a b : ℝ) :
    IntervalIntegrable (fun t : ℝ => Real.log (1 - x * t))
      MeasureTheory.volume a b := by
  have hmero : MeromorphicOn (fun t : ℝ => (1 - x * t : ℝ)) (Set.uIcc a b) := by
    intro t _
    exact (analyticAt_const.sub (analyticAt_const.mul analyticAt_id)).meromorphicAt
  have h := intervalIntegrable_log_norm_meromorphicOn hmero
  simpa [Real.norm_eq_abs, Real.log_abs] using h

end QOU.MathlibExt
