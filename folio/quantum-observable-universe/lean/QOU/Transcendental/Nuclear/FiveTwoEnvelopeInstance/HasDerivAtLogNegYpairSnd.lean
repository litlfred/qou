import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtLogNegYpairFst

/-!
# `FiveTwoEnvelopeInstance`, step 10 of 61: `hasDerivAt_log_neg_Ypair_snd`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_log_neg_Ypair_snd
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`Y₃` takes route 1.** -/
theorem hasDerivAt_log_neg_Ypair_snd {φ : ℝ} (hd : pairDisc φ < 0) (hs : Real.sin φ ≠ 0) :
    HasDerivAt (fun u => Complex.log (-(Ypair u).2))
      ((((-(realRootPath' φ + 2 * Real.sin φ) / 2 : ℝ) : ℂ)
        - ((pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2 : ℝ) : ℂ) * Complex.I)
        / (Ypair φ).2) φ :=
  hasDerivAt_log_neg_of_slitPlane (hasDerivAt_Ypair_snd hd)
    (vSide_Ypair_snd hs).hy0 (neg_Ypair_mem_slitPlane hd).2

end QOU.QBeta.FiveTwoDeformedSaddle
