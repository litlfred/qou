import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.AbsArgSumYpairSnd

/-!
# `FiveTwoEnvelopeInstance`, step 26 of 61: `dVdy_Ypair_snd_eq_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 dVdy_Ypair_snd_eq_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem dVdy_Ypair_snd_eq_zero {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) : dVdy (arcX φ) ((Ypair φ).2) = 0 := by
  obtain ⟨h1, h2, h3⟩ := one_sub_ne_zero_Ypair_fst h hlo hhi
  have hconj : ∀ w : ℂ, w ≠ 0 → (starRingEnd ℂ) w ≠ 0 := by
    intro w hw hz
    exact hw (by simpa using congrArg (starRingEnd ℂ) hz)
  have hy2 : ((Ypair φ).2).im < 0 := by
    rw [← Ypair_conj h]
    simpa using im_Ypair_fst_pos h
  refine dVdy_eq_zero_of_argSum_bound (arcX_ne_zero φ) ?_ ?_ ?_ ?_
    ((curve_Ypair (arcX_normSq φ) (arcX_re φ)).2) (abs_argSum_Ypair_snd h hlo hhi)
  · intro hz
    rw [hz] at hy2
    simp at hy2
  · exact one_sub_ne_zero_of_mem_notCut (Or.inr (re_Ypair_lt_one
      (Real.cos_le_one φ) (realRootPath_pos φ) (Ypair_conj h) (Ypair_vieta φ).1).2)
  · rw [← Ypair_conj h, one_sub_mul_conj (arcX_normSq φ)]
    exact hconj _ h3
  · rw [← Ypair_conj h, one_sub_div_conj (arcX_normSq φ)]
    exact hconj _ h2

end QOU.QBeta.FiveTwoDeformedSaddle
