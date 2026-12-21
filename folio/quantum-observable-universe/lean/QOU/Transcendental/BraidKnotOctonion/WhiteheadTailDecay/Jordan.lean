import QOU.Transcendental.BraidKnotOctonion.WhiteheadMajorantRate
import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor
import QOU.Transcendental.BraidKnotOctonion.WhiteheadWindowTaylor.DwWindow

/-!
# `WhiteheadTailDecay`, step 1 of 17: `jordan`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 jordan
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

/-- Jordan, in the form used here: `(2/π) t ≤ sin t` on `[0, π/2]`. -/
theorem jordan {t : ℝ} (h0 : 0 ≤ t) (h1 : t ≤ π / 2) : 2 / π * t ≤ Real.sin t :=
  Real.mul_le_sin h0 h1

end QOU.Knot.WhiteheadInner
