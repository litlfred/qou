import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtLogNegYpairSndReal

/-!
# `FiveTwoEnvelopeInstance`, step 39 of 61: `hasDerivAt_envelopeS_concrete_real`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_envelopeS_concrete_real
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`S′ = 2φ` on the real-pair regime `Ioo φ₀ π`.** The mirror of
`hasDerivAt_envelopeS_concrete`, with `pairDisc φ < 0` replaced by `0 < pairDisc φ`
throughout. Together the two cover `Ioo 0 π` minus the collision, which is
exactly what `envelopeS_total_of_ioo` consumes. -/
theorem hasDerivAt_envelopeS_concrete_real {φ : ℝ} (hd : 0 < pairDisc φ)
    (hlo : 0 < φ) (hhi : φ < π) :
    HasDerivAt (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2))
      (2 * φ) φ := by
  have hsin : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi hlo hhi
  have hsn : Real.sin φ ≠ 0 := ne_of_gt hsin
  exact hasDerivAt_envelopeS (by linarith [Real.pi_pos]) hhi.le
    (hasDerivAt_Yreal' φ) (hasDerivAt_Ypair_fst_real hd) (hasDerivAt_Ypair_snd_real hd)
    (vSide_Yreal hsn) (vSide_Ypair_fst hsn) (vSide_Ypair_snd hsn)
    (hasDerivAt_log_neg_Yreal φ) (hasDerivAt_log_neg_Ypair_fst_real hd hsn)
    (hasDerivAt_log_neg_Ypair_snd_real hd hsn)
    (he_Yreal hsn) (he_Ypair_real hd hsin _).1 (he_Ypair_real hd hsin _).2
    (logSumA_concrete hsin hlo.le hhi) (logSumB_concrete_real hsin hd hlo.le hhi)

end QOU.QBeta.FiveTwoDeformedSaddle
