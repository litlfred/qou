import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.IntegralA

/-!
# `WhiteheadSaddleClausen`, step 7 of 28: `saddle_integral`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 saddle_integral
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- **Saddle VALUE identity (sorry-free).**  The (log2-reduced) saddle integrand
    integrates to `2·clausen(π/2)/π`, so `2π ×` it `= 4·clausen(π/2) = 4G` — the
    value half of `hsaddle`. -/
theorem saddle_integral :
    (∫ u in (0:ℝ)..(1/2:ℝ),
        (2 * Real.log (2 * Real.sin (π * (u + 1/4)))
          - Real.log (2 * Real.sin (π * u))))
      = 2 * QOU.Knot.clausen (π / 2) / π := by
  have hIntA : IntervalIntegrable
      (fun u => Real.log (2 * Real.sin (π * (u + 1/4)))) MeasureTheory.volume 0 (1/2) := by
    have h := (intervalIntegrable_log_two_sin_pi (1/4) (3/4)).comp_add_right (1/4)
    rw [show (1/4:ℝ) - 1/4 = 0 by norm_num, show (3/4:ℝ) - 1/4 = 1/2 by norm_num] at h
    exact h
  rw [intervalIntegral.integral_sub (hIntA.const_mul 2) (intervalIntegrable_log_two_sin_pi 0 (1/2)),
      intervalIntegral.integral_const_mul, integral_A, integral_B_zero]
  ring

end QOU.Knot.WhiteheadSaddle
