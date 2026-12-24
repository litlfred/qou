import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousAtYreal

/-!
# `FiveTwoEnvelopeInstance`, step 54 of 61: `continuousAt_arcX`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 continuousAt_arcX
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem continuousAt_arcX (φ : ℝ) : ContinuousAt arcX φ := (hasDerivAt_arcX φ).continuousAt

end QOU.QBeta.FiveTwoDeformedSaddle
