import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.EqZeroOfSinEqZero

/-!
# `FiveTwoEnvelopeInstance`, step 21 of 61: `one_sub_ne_zero_Ypair_fst`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 one_sub_ne_zero_Ypair_fst
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- The three non-vanishing side conditions `dVdy_eq_zero_of_argSum_bound` needs,
on the **closed** left endpoint. Off `φ = 0` they come from `VSide`; at `φ = 0`
all three collapse to `1 − y ≠ 0`, because `arcX 0 = 1`. -/
theorem one_sub_ne_zero_Ypair_fst {φ : ℝ} (h : pairDisc φ < 0) (hlo : 0 ≤ φ)
    (hhi : φ < Real.pi) :
    (1 : ℂ) - (Ypair φ).1 ≠ 0 ∧ (1 : ℂ) - arcX φ * (Ypair φ).1 ≠ 0
      ∧ (1 : ℂ) - (Ypair φ).1 / arcX φ ≠ 0 := by
  have hy : (1 : ℂ) - (Ypair φ).1 ≠ 0 :=
    Complex.slitPlane_ne_zero (one_sub_Ypair_mem_slitPlane
        (Real.cos_le_one φ) (realRootPath_pos φ) (Ypair_conj h) (Ypair_vieta φ).1).1
  rcases eq_or_lt_of_le (Real.sin_nonneg_of_nonneg_of_le_pi hlo hhi.le) with hs0 | hs0
  · have hφ : φ = 0 := eq_zero_of_sin_eq_zero hlo hhi hs0.symm
    subst hφ
    refine ⟨hy, ?_, ?_⟩ <;> simpa [arcX_zero] using hy
  · have hv := vSide_Ypair_fst (φ := φ) (ne_of_gt hs0)
    exact ⟨hy, one_sub_ne_zero_of_mem_notCut hv.hc₂,
      one_sub_ne_zero_of_mem_notCut hv.hc₃⟩

end QOU.QBeta.FiveTwoDeformedSaddle
