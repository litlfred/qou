import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtEnvelopeSConcreteReal

/-!
# `FiveTwoEnvelopeInstance`, step 40 of 61: `hasDerivAt_envelopeS_concrete_of_ne`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_envelopeS_concrete_of_ne
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`S′ = 2φ` on all of `Ioo 0 π` except the collision.**

The two regimes joined. `pairDisc φ ≠ 0` is exactly "not at the collision", and
it is the *only* hypothesis left besides being in the open interval — the
labelling, the branch routing, the envelope condition and both log sums are all
discharged. -/
theorem hasDerivAt_envelopeS_concrete_of_ne {φ : ℝ} (hd : pairDisc φ ≠ 0)
    (hlo : 0 < φ) (hhi : φ < π) :
    HasDerivAt (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2))
      (2 * φ) φ := by
  rcases hd.lt_or_gt with h | h
  · exact hasDerivAt_envelopeS_concrete h hlo hhi
  · exact hasDerivAt_envelopeS_concrete_real h hlo hhi

end QOU.QBeta.FiveTwoDeformedSaddle
