import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.IntegralBZero

/-!
# `WhiteheadSaddleClausen`, step 6 of 28: `integral_A`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 integral_A
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- The shifted `log(2 sin(π(u+¼)))` piece: `∫_0^{1/2} = clausen(π/2)/π`
    (shift to `[¼,¾]`, split, `integral_log_two_sin_pi` at `¾,¼`, antisymmetry). -/
theorem integral_A :
    (∫ u in (0:ℝ)..(1/2:ℝ), Real.log (2 * Real.sin (π * (u + 1/4))))
      = QOU.Knot.clausen (π / 2) / π := by
  have hπ : (π : ℝ) ≠ 0 := ne_of_gt Real.pi_pos
  rw [intervalIntegral.integral_comp_add_right
        (fun v => Real.log (2 * Real.sin (π * v))) (1/4),
      show (0:ℝ) + 1/4 = 1/4 by norm_num, show (1/2:ℝ) + 1/4 = 3/4 by norm_num]
  have hadj := intervalIntegral.integral_add_adjacent_intervals
    (intervalIntegrable_log_two_sin_pi 0 (1/4))
    (intervalIntegrable_log_two_sin_pi (1/4) (3/4))
  have hsplit : (∫ v in (1/4:ℝ)..(3/4:ℝ), Real.log (2 * Real.sin (π * v)))
      = (∫ v in (0:ℝ)..(3/4:ℝ), Real.log (2 * Real.sin (π * v)))
        - (∫ v in (0:ℝ)..(1/4:ℝ), Real.log (2 * Real.sin (π * v))) := by linarith
  rw [hsplit, integral_log_two_sin_pi (3/4), integral_log_two_sin_pi (1/4),
      show 2 * (π * (3/4:ℝ)) = 3 * π / 2 by ring,
      show 2 * (π * (1/4:ℝ)) = π / 2 by ring, clausen_three_pi_div_two]
  field_simp
  ring

end QOU.Knot.WhiteheadSaddle
