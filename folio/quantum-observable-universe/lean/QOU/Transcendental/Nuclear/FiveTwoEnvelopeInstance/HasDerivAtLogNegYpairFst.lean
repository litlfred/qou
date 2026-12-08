import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NegYpairMemSlitPlane

/-!
# `FiveTwoEnvelopeInstance`, step 9 of 61: `hasDerivAt_log_neg_Ypair_fst`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_log_neg_Ypair_fst
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`Y₂` takes route 1.** -/
theorem hasDerivAt_log_neg_Ypair_fst {φ : ℝ} (hd : pairDisc φ < 0) (hs : Real.sin φ ≠ 0) :
    HasDerivAt (fun u => Complex.log (-(Ypair u).1))
      ((((-(realRootPath' φ + 2 * Real.sin φ) / 2 : ℝ) : ℂ)
        + ((pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2 : ℝ) : ℂ) * Complex.I)
        / (Ypair φ).1) φ :=
  hasDerivAt_log_neg_of_slitPlane (hasDerivAt_Ypair_fst hd)
    (vSide_Ypair_fst hs).hy0 (neg_Ypair_mem_slitPlane hd).1

end QOU.QBeta.FiveTwoDeformedSaddle
