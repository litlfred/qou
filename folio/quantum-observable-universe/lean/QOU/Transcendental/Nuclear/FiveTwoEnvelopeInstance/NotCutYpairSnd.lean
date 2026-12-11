import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ArcXPi

/-!
# `FiveTwoEnvelopeInstance`, step 49 of 61: `notCut_Ypair_snd`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 notCut_Ypair_snd
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- The `snd` analogue of `notCut_Ypair_fst`, and the same for the real branch —
both on the **closed** left endpoint, where `VSide` is unavailable. -/
theorem notCut_Ypair_snd {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < π) :
    (Ypair φ).2 ∈ notCut ∧ arcX φ * (Ypair φ).2 ∈ notCut
      ∧ (Ypair φ).2 / arcX φ ∈ notCut := by
  have hy : (Ypair φ).2 ∈ notCut := Or.inr (re_Ypair_lt_one
      (Real.cos_le_one φ) (realRootPath_pos φ) (Ypair_conj h) (Ypair_vieta φ).1).2
  rcases eq_or_lt_of_le (Real.sin_nonneg_of_nonneg_of_le_pi hlo hhi.le) with hs0 | hs0
  · have hφ : φ = 0 := eq_zero_of_sin_eq_zero hlo hhi hs0.symm
    subst hφ
    refine ⟨hy, ?_, ?_⟩ <;> simpa [arcX_zero] using hy
  · have hv := vSide_Ypair_snd (φ := φ) (ne_of_gt hs0)
    exact ⟨hv.hc₁, hv.hc₂, hv.hc₃⟩

end QOU.QBeta.FiveTwoDeformedSaddle
