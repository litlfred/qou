import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.CotThreePiDivFour

/-!
# `WhiteheadWindowTaylor`, step 9 of 16: `lg_taylor`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadWindowTaylor.lean`.

Archimedean step: T3 lg_taylor
-/

namespace QOU.Knot.WhiteheadInner
open Real
open QOU.Knot.FigureEightVolume

theorem lg_taylor {N : ℕ} {t c : ℝ} (hc1 : π / 6 ≤ c) (hc2 : c ≤ 5 * π / 6)
    (ht1 : π / 6 ≤ t * (π / N)) (ht2 : t * (π / N) ≤ 5 * π / 6) :
    |lg N t - Real.log (2 * Real.sin c) - Real.cos c / Real.sin c * (t * (π / N) - c)|
      ≤ 4 * (t * (π / N) - c) ^ 2 :=
  log_two_sin_taylor hc1 hc2 ht1 ht2

end QOU.Knot.WhiteheadInner
