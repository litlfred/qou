import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.CentreProfileDecay

/-!
# `WhiteheadTailDecay`, step 11 of 17: `functional2_decay`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 functional2_decay
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- **Global quadratic decay of the van der Veen functional** (vdV Lemma 2b). -/
theorem functional2_decay {u v : ℝ} (hu0 : 0 ≤ u) (hv0 : 0 ≤ v) (huv : u + v ≤ 2 * π) :
    whiteheadFunctional2 u v + (u - π) ^ 2 / (4 * π)
        + Real.sin (u / 2) / π * (v - (π - u / 2)) ^ 2 ≤ 4 * clausen (π / 2) := by
  have h1 := functional2_v_decay hu0 (by linarith) hv0 huv
  have h2 := centre_profile_decay hu0 (by linarith)
  linarith

end QOU.Knot.WhiteheadInner
