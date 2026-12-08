import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ReArcXMulAddDiv

/-!
# `FiveTwoEnvelopeInstance`, step 17 of 61: `im_div_Ypair_fst_pos'`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 im_div_Ypair_fst_pos'
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- The divisor sign fact, extended to the closed left endpoint. -/
theorem im_div_Ypair_fst_pos' {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) : 0 < ((Ypair φ).1 / arcX φ).im := by
  have hs : 0 ≤ Real.sin φ :=
    Real.sin_nonneg_of_nonneg_of_le_pi hlo hhi.le
  rcases eq_or_lt_of_le hs with hs0 | hs0
  · -- `sin φ = 0` on `[0, π)` forces `φ = 0`, where `x = 1`
    have hφ : φ = 0 :=
      (Real.sin_eq_zero_iff_of_lt_of_lt (by linarith [Real.pi_pos]) hhi).1 hs0.symm
    subst hφ
    rw [im_arcX_div]
    simpa using im_Ypair_fst_pos h
  · exact im_div_Ypair_fst_pos (Ypair_conj h) (arcX_normSq φ)
      (im_mul_Ypair_snd_neg (arcX_re φ) (by rw [arcX_im]; exact hs0) (arcX_normSq φ))

end QOU.QBeta.FiveTwoDeformedSaddle
