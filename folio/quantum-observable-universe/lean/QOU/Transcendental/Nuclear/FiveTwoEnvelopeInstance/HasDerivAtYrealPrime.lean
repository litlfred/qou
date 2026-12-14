import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.LogSumBConcreteReal

/-!
# `FiveTwoEnvelopeInstance`, step 33 of 61: `hasDerivAt_Yreal'`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_Yreal'
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ## The assembly — `hasDerivAt_envelopeS` at the concrete labelling

Every hypothesis of `hasDerivAt_envelopeS` is now a theorem about `Yreal` and
`Ypair`, so the transport's derivative follows with no hypothesis about the
labelling left for a caller to supply. -/

/-- `Yreal`'s derivative in the form the transport consumes — the same statement
as `hasDerivAt_Yreal`, with the value written as `realRootPath'` rather than
expanded, so it matches `hasDerivAt_log_neg_Yreal`'s numerator on the nose. -/
theorem hasDerivAt_Yreal' (φ : ℝ) :
    HasDerivAt Yreal (((realRootPath' φ : ℝ) : ℂ)) φ :=
  (hasDerivAt_realRootPath' φ).ofReal_comp

end QOU.QBeta.FiveTwoDeformedSaddle
