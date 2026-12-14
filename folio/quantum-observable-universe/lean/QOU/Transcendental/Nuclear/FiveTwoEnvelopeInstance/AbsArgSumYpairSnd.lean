import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ArgNegYpairFstNePi

/-!
# `FiveTwoEnvelopeInstance`, step 25 of 61: `abs_argSum_Ypair_snd`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 abs_argSum_Ypair_snd
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem abs_argSum_Ypair_snd {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) :
    |argSum (arcX φ) ((Ypair φ).2)| < 2 * Real.pi := by
  obtain ⟨hc1, hc2, hc3⟩ := notCut_Ypair_fst h hlo hhi
  rw [← Ypair_conj h]
  exact abs_argSum_conj (arcX_normSq φ) (arg_one_sub_ne_pi hc1) (arg_one_sub_ne_pi hc2)
    (arg_one_sub_ne_pi hc3) (arg_neg_Ypair_fst_ne_pi h) (abs_argSum_Ypair_fst h hlo hhi)

end QOU.QBeta.FiveTwoDeformedSaddle
