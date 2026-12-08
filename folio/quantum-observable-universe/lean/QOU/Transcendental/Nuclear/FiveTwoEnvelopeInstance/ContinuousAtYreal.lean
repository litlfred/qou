import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.PairDiscZeroNeg

/-!
# `FiveTwoEnvelopeInstance`, step 53 of 61: `continuousAt_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 continuousAt_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem continuousAt_Yreal (φ : ℝ) : ContinuousAt Yreal φ :=
  (hasDerivAt_Yreal' φ).continuousAt

end QOU.QBeta.FiveTwoDeformedSaddle
