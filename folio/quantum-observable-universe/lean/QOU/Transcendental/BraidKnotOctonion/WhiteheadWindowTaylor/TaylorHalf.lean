import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.TaylorThreeQuarter

/-!
# `WhiteheadWindowTaylor`, step 13 of 16: `taylor_half`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 taylor_half
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem taylor_half {N : ℕ} {t : ℝ} (ht1 : π / 6 ≤ t * (π / N)) (ht2 : t * (π / N) ≤ 5 * π / 6) :
    |lg N t - Real.log (2 * Real.sin (π / 2))| ≤ 4 * (t * (π / N) - π / 2) ^ 2 := by
  have hpi := Real.pi_pos
  have h := lg_taylor (N := N) (t := t) (c := π / 2) (by linarith) (by linarith) ht1 ht2
  rwa [Real.cos_pi_div_two, zero_div, zero_mul, sub_zero] at h

end QOU.Knot.WhiteheadInner
