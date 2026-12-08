import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtLogNegYreal

/-!
# `FiveTwoEnvelopeInstance`, step 7 of 61: `pair_im_ne_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 pair_im_ne_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- The pair is genuinely non-real off the collision — which is what puts `−Y₂`
and `−Y₃` in `slitPlane` and so selects route 1. -/
theorem pair_im_ne_zero {φ : ℝ} (h : pairDisc φ < 0) :
    ((Ypair φ).1).im ≠ 0 ∧ ((Ypair φ).2).im ≠ 0 := by
  have hneg : 0 < pairNegDisc φ := by rw [pairNegDisc_eq_neg]; linarith
  have hpos : 0 < pairIm φ := by
    unfold pairIm
    exact div_pos (Real.sqrt_pos.mpr hneg) (by norm_num)
  rw [Ypair_of_disc_neg h]
  constructor
  · simpa using hpos.ne'
  · simpa using hpos.ne'

end QOU.QBeta.FiveTwoDeformedSaddle
