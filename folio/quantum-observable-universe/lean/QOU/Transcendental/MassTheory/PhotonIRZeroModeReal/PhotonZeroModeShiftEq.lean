import QOU.Transcendental.MassTheory.PhotonIRZeroModeReal.AreaEqNegTwoPiChi

/-!
# `PhotonIRZeroModeReal`, step 2 of 7: `photonZeroModeShift_eq`

Split from `QOU.Transcendental.MassTheory.PhotonIRZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhotonIRZeroModeReal.lean`.

Archimedean step: T1 photonZeroModeShift_eq
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- **From-the-Lagrangian core.** The photon IR zero-mode shift on the
    genus-`g` surface is `2g/(4π(g-1))`. -/
theorem photonZeroModeShift_eq (g : ℕ) :
    photonZeroModeShift g = 2 * (g : ℝ) / (4 * Real.pi * ((g : ℝ) - 1)) := by
  unfold photonZeroModeShift betti1 area
  push_cast
  ring

end QOU.Archimedean.PhotonIRZeroMode
