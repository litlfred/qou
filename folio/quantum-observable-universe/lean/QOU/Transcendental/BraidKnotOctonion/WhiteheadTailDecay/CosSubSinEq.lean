import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.Functional2VDecay

/-!
# `WhiteheadTailDecay`, step 5 of 17: `cos_sub_sin_eq`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T1 cos_sub_sin_eq
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

theorem cos_sub_sin_eq (t : ℝ) :
    Real.cos t - Real.sin t = -(2 * Real.sin (π / 4)) * Real.sin (t - π / 4) := by
  rw [← Real.cos_pi_div_two_sub t, Real.cos_sub_cos]
  rw [show (t + (π / 2 - t)) / 2 = π / 4 by ring, show (t - (π / 2 - t)) / 2 = t - π / 4 by ring]
  ring

end QOU.Knot.WhiteheadInner
