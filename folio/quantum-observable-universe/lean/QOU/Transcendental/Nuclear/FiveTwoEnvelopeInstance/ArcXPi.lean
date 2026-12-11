import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.YpairPiBracket

/-!
# `FiveTwoEnvelopeInstance`, step 48 of 61: `arcX_pi`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 arcX_pi
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### `hcont`, assembled -/

theorem arcX_pi : arcX π = -1 := by
  simp [arcX]

end QOU.QBeta.FiveTwoDeformedSaddle
