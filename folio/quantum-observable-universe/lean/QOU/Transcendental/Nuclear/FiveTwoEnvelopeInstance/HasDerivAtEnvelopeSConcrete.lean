import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HeYreal

/-!
# `FiveTwoEnvelopeInstance`, step 35 of 61: `hasDerivAt_envelopeS_concrete`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 hasDerivAt_envelopeS_concrete
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`S′ = 2φ` at the concrete labelling.**

`hasDerivAt_envelopeS` took fourteen hypotheses about an arbitrary labelling;
all fourteen are now theorems about `Yreal` / `Ypair`, and this is what closes
Gap A's construction half.

⚠ **`Ioo 0 π`, and the two ends fail for different reasons.** At `φ = π` `VSide`
is FALSE (`x·y = 2.2469796` on Li₂'s cut, Route 36 G7) and so is `heⱼ`
(`argSum = 2π`, Route 38 G15) — that end is genuinely out of reach and
`envelopeS_total` is built not to need it. At `φ = 0` the *statement* is fine —
`arcX 0 = 1`, so `hA` and `hB` reduce to `∏(1−yⱼ) = 1` and the conjugate pair's
arguments cancel — but three inputs (`vSide_*`, `logSumA_concrete`,
`logSumB_concrete`) carry `sin φ ≠ 0` and do not reach it. That is a gap in the
*route*, not in the mathematics, and it is the one thing between this and
`envelopeS_total`. -/
theorem hasDerivAt_envelopeS_concrete {φ : ℝ} (hd : pairDisc φ < 0)
    (hlo : 0 < φ) (hhi : φ < π) :
    HasDerivAt (envelopeS Yreal (fun u => (Ypair u).1) (fun u => (Ypair u).2))
      (2 * φ) φ := by
  have hsin : 0 < Real.sin φ := Real.sin_pos_of_pos_of_lt_pi hlo hhi
  have hsn : Real.sin φ ≠ 0 := ne_of_gt hsin
  exact hasDerivAt_envelopeS (by linarith [Real.pi_pos]) hhi.le
    (hasDerivAt_Yreal' φ) (hasDerivAt_Ypair_fst hd) (hasDerivAt_Ypair_snd hd)
    (vSide_Yreal hsn) (vSide_Ypair_fst hsn) (vSide_Ypair_snd hsn)
    (hasDerivAt_log_neg_Yreal φ) (hasDerivAt_log_neg_Ypair_fst hd hsn)
    (hasDerivAt_log_neg_Ypair_snd hd hsn)
    (he_Yreal hsn) (he_Ypair hd hlo.le hhi _).1 (he_Ypair hd hlo.le hhi _).2
    (logSumA_concrete hsin hlo.le hhi) (logSumB_concrete hsin hd hlo.le hhi)

end QOU.QBeta.FiveTwoDeformedSaddle
