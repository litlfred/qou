import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate.ClausenPairLe

/-!
# `WhiteheadMajorantRate`, step 4 of 14: `log_two_sin_half_split`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadMajorantRate.lean`.

Archimedean step: T3 log_two_sin_half_split
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- Double-angle log split: `log(2 sin(x/2)) = log(2 sin(x/4)) + log(2 cos(x/4))`
    for `0 < x < 2π` (both factors positive). -/
theorem log_two_sin_half_split {x : ℝ} (h0 : 0 < x) (h2 : x < 2 * π) :
    Real.log (2 * Real.sin (x / 2))
      = Real.log (2 * Real.sin (x / 4)) + Real.log (2 * Real.cos (x / 4)) := by
  have hpi := Real.pi_pos
  have hs : 0 < Real.sin (x / 4) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hc : 0 < Real.cos (x / 4) :=
    Real.cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
  have hsplit : 2 * Real.sin (x / 2)
      = (2 * Real.sin (x / 4)) * (2 * Real.cos (x / 4)) := by
    rw [show x / 2 = 2 * (x / 4) by ring, Real.sin_two_mul]
    ring
  rw [hsplit, Real.log_mul (by positivity) (by positivity)]

end QOU.Knot.FigureEightVolume
