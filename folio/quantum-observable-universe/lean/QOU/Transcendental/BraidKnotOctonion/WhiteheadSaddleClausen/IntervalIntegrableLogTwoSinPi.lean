import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.LogFactorReduce

/-!
# `WhiteheadSaddleClausen`, step 3 of 28: `intervalIntegrable_log_two_sin_pi`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T1 intervalIntegrable_log_two_sin_pi
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- `log(2 sin(π·))` is interval-integrable (scale `QOU.Knot.intervalIntegrable_log_two_sin`). -/
theorem intervalIntegrable_log_two_sin_pi (a b : ℝ) :
    IntervalIntegrable (fun u => Real.log (2 * Real.sin (π * u))) MeasureTheory.volume a b := by
  have hπ : (π : ℝ) ≠ 0 := ne_of_gt Real.pi_pos
  have h := (QOU.Knot.intervalIntegrable_log_two_sin (π * a) (π * b)).comp_mul_left (c := π)
  rwa [mul_div_cancel_left₀ a hπ, mul_div_cancel_left₀ b hπ] at h

end QOU.Knot.WhiteheadSaddle
