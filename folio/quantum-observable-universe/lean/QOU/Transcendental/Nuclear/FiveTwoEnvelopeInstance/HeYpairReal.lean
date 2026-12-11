import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ImMulYpairNegOfDiscPos

/-!
# `FiveTwoEnvelopeInstance`, step 31 of 61: `he_Ypair_real`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 he_Ypair_real
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`heⱼ` on the real branch** — regime 4 of `FiveTwoPairSaddle`, where
`arg(1−y)` and `arg(−y)` are both `0` outright and the whole quantity collapses
to `arg(1−xy) + arg(1−y/x) ∈ (−π, π)`. -/
theorem he_Ypair_real {φ : ℝ} (h : 0 < pairDisc φ) (hsin : 0 < Real.sin φ)
    (Y' : ℂ) :
    (dVdy (arcX φ) ((Ypair φ).1) * Y').re = 0
      ∧ (dVdy (arcX φ) ((Ypair φ).2) * Y').re = 0 := by
  obtain ⟨hp1, hp2, hi1, hi2⟩ := re_Ypair_neg_of_disc_pos h.le
  obtain ⟨hd1, hd2⟩ := im_div_Ypair_pos_of_disc_pos h hsin
  obtain ⟨hm1, hm2⟩ := im_mul_Ypair_neg_of_disc_pos h hsin
  have hv := vSide_Ypair_fst (φ := φ) (ne_of_gt hsin)
  have hw := vSide_Ypair_snd (φ := φ) (ne_of_gt hsin)
  have hz1 : dVdy (arcX φ) ((Ypair φ).1) = 0 :=
    dVdy_eq_zero_of_argSum_bound (arcX_ne_zero φ) hv.hy0
      (one_sub_ne_zero_of_mem_notCut hv.hc₁) (one_sub_ne_zero_of_mem_notCut hv.hc₂)
      (one_sub_ne_zero_of_mem_notCut hv.hc₃)
      ((curve_Ypair (arcX_normSq φ) (arcX_re φ)).1)
      (QOU.QuantumGroup.CayleyBranchCuts.argSumθ_bound_real_neg QOU.QuantumGroup.CayleyBranchCuts.arg_argLike hi1 hp1 hm1 hd1)
  have hz2 : dVdy (arcX φ) ((Ypair φ).2) = 0 :=
    dVdy_eq_zero_of_argSum_bound (arcX_ne_zero φ) hw.hy0
      (one_sub_ne_zero_of_mem_notCut hw.hc₁) (one_sub_ne_zero_of_mem_notCut hw.hc₂)
      (one_sub_ne_zero_of_mem_notCut hw.hc₃)
      ((curve_Ypair (arcX_normSq φ) (arcX_re φ)).2)
      (QOU.QuantumGroup.CayleyBranchCuts.argSumθ_bound_real_neg QOU.QuantumGroup.CayleyBranchCuts.arg_argLike hi2 hp2 hm2 hd2)
  exact ⟨by rw [hz1, zero_mul, Complex.zero_re],
    by rw [hz2, zero_mul, Complex.zero_re]⟩

end QOU.QBeta.FiveTwoDeformedSaddle
