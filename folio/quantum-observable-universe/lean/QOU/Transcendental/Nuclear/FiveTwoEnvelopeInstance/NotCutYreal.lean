import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.NotCutYpairSnd

/-!
# `FiveTwoEnvelopeInstance`, step 50 of 61: `notCut_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 notCut_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

theorem notCut_Yreal {φ : ℝ} (hlo : 0 ≤ φ) (hhi : φ < π) :
    Yreal φ ∈ notCut ∧ arcX φ * Yreal φ ∈ notCut ∧ Yreal φ / arcX φ ∈ notCut := by
  have hy : Yreal φ ∈ notCut := Or.inr (by
    simpa [Yreal] using realRootPath_lt_one φ)
  rcases eq_or_lt_of_le (Real.sin_nonneg_of_nonneg_of_le_pi hlo hhi.le) with hs0 | hs0
  · have hφ : φ = 0 := eq_zero_of_sin_eq_zero hlo hhi hs0.symm
    subst hφ
    refine ⟨hy, ?_, ?_⟩ <;> simpa [arcX_zero] using hy
  · have hv := vSide_Yreal (φ := φ) (ne_of_gt hs0)
    exact ⟨hv.hc₁, hv.hc₂, hv.hc₃⟩

end QOU.QBeta.FiveTwoDeformedSaddle
