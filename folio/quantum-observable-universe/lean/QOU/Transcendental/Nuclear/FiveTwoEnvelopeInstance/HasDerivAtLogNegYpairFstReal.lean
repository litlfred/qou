import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NegYpairMemSlitPlaneOfDiscPos

/-!
# `FiveTwoEnvelopeInstance`, step 37 of 61: `hasDerivAt_log_neg_Ypair_fst_real`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_log_neg_Ypair_fst_real
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem hasDerivAt_log_neg_Ypair_fst_real {φ : ℝ} (hd : 0 < pairDisc φ)
    (hs : Real.sin φ ≠ 0) :
    HasDerivAt (fun u => Complex.log (-(Ypair u).1))
      ((((-(realRootPath' φ + 2 * Real.sin φ)
          + -pairNegDisc' φ / (2 * Real.sqrt (pairDisc φ))) / 2 : ℝ) : ℂ)
        / (Ypair φ).1) φ :=
  hasDerivAt_log_neg_of_slitPlane (hasDerivAt_Ypair_fst_real hd)
    (vSide_Ypair_fst hs).hy0 (neg_Ypair_mem_slitPlane_of_disc_pos hd).1

end QOU.QBeta.FiveTwoDeformedSaddle
