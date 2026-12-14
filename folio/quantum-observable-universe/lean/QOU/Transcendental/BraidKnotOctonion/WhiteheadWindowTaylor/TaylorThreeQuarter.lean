import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.TaylorQuarter

/-!
# `WhiteheadWindowTaylor`, step 12 of 16: `taylor_three_quarter`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 taylor_three_quarter
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem taylor_three_quarter {N : ℕ} {t : ℝ} (ht1 : π / 6 ≤ t * (π / N))
    (ht2 : t * (π / N) ≤ 5 * π / 6) :
    |lg N t - Real.log (2 * Real.sin (π / 4)) + (t * (π / N) - 3 * π / 4)|
      ≤ 4 * (t * (π / N) - 3 * π / 4) ^ 2 := by
  have hpi := Real.pi_pos
  have h := lg_taylor (N := N) (t := t) (c := 3 * π / 4) (by linarith) (by linarith) ht1 ht2
  rw [cot_three_pi_div_four, sin_three_pi_div_four] at h
  have he : lg N t - Real.log (2 * Real.sin (π / 4)) - -1 * (t * (π / N) - 3 * π / 4)
      = lg N t - Real.log (2 * Real.sin (π / 4)) + (t * (π / N) - 3 * π / 4) := by ring
  rwa [he] at h

end QOU.Knot.WhiteheadInner
