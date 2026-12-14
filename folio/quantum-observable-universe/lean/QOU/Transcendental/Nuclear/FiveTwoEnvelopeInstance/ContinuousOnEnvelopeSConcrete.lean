import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ContinuousAtEnvelopeSConcrete

/-!
# `FiveTwoEnvelopeInstance`, step 56 of 61: `continuousOn_envelopeS_concrete`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 continuousOn_envelopeS_concrete
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`hcont`** — the last hypothesis of `envelopeS_total_concrete`. -/
theorem continuousOn_envelopeS_concrete :
    ContinuousOn (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2))
      (Set.Icc 0 π) := fun _ hφ =>
  (continuousAt_envelopeS_concrete hφ.1 hφ.2).continuousWithinAt

end QOU.QBeta.FiveTwoDeformedSaddle
