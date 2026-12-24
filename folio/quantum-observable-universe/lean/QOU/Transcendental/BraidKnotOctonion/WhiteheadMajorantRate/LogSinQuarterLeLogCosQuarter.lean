import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.LogTwoSinHalfSplit

/-!
# `WhiteheadMajorantRate`, step 5 of 14: `log_sin_quarter_le_log_cos_quarter`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 log_sin_quarter_le_log_cos_quarter
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The shared derivative sign: `log(2 cos(x/4)) ≥ log(2 sin(x/4))` for
    `0 < x ≤ π` (i.e. `x/4 ≤ π/4`, where sine is below cosine). -/
theorem log_sin_quarter_le_log_cos_quarter {x : ℝ} (h0 : 0 < x) (h2 : x ≤ π) :
    Real.log (2 * Real.sin (x / 4)) ≤ Real.log (2 * Real.cos (x / 4)) := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin (x / 4) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hcmp : Real.sin (x / 4) ≤ Real.cos (x / 4) := by
    rw [← Real.sin_pi_div_two_sub]
    apply Real.strictMonoOn_sin.monotoneOn
    · constructor <;> linarith
    · constructor <;> linarith
    · linarith
  exact Real.log_le_log (by linarith) (by linarith)

end QOU.Knot.FigureEightVolume
