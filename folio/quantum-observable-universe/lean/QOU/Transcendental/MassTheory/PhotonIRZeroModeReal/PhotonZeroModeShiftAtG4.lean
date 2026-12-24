import QOU.Transcendental.MassTheory.PhotonIRZeroModeReal.PhotonZeroModeShiftEq

/-!
# `PhotonIRZeroModeReal`, step 3 of 7: `photonZeroModeShift_at_g4`

Split from `QOU.Transcendental.MassTheory.PhotonIRZeroModeReal` so that each module carries one archimedean step
(issue #12834). The file's overview is in `PhotonIRZeroModeReal.lean`.

Archimedean step: T1 photonZeroModeShift_at_g4
-/

namespace QOU.Archimedean.PhotonIRZeroMode

/-- At `g = 4` (Bring's surface, `χ = -6`) the shift is `2/(3π)`. -/
theorem photonZeroModeShift_at_g4 :
    photonZeroModeShift 4 = 2 / (3 * Real.pi) := by
  rw [photonZeroModeShift_eq]
  have hπ : Real.pi ≠ 0 := Real.pi_ne_zero
  push_cast
  field_simp
  ring

end QOU.Archimedean.PhotonIRZeroMode
