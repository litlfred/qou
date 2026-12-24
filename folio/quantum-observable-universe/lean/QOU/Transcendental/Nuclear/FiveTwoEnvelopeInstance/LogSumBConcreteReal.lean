import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HeYpairReal

/-!
# `FiveTwoEnvelopeInstance`, step 32 of 61: `logSumB_concrete_real`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 logSumB_concrete_real
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `hB` on the real branch — identical to `logSumB_concrete` except that the two
`Im(y/x)` sign facts come from `re_Ypair_neg_of_disc_pos` rather than from the
conjugacy, which does not hold here. -/
theorem logSumB_concrete_real {φ : ℝ} (hsin : 0 < Real.sin φ) (hd : 0 < pairDisc φ)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π) :
    Complex.log (1 - Yreal φ / arcX φ) + Complex.log (1 - (Ypair φ).1 / arcX φ)
      + Complex.log (1 - (Ypair φ).2 / arcX φ) = -Complex.log (arcX φ) := by
  have hxim : 0 < (arcX φ).im := by rw [arcX_im]; exact hsin
  have hxre : (arcX φ).re = Real.cos φ := arcX_re φ
  have hsne : Real.sin φ ≠ 0 := ne_of_gt hsin
  obtain ⟨hp1, hp2⟩ := im_div_Ypair_pos_of_disc_pos hd hsin
  have hcx : 2 * ((Real.cos φ : ℝ) : ℂ) * arcX φ = arcX φ ^ 2 + 1 := by
    rw [← hxre]; exact unitCircle_quadratic (arcX_normSq φ)
  have hv := Ypair_vieta φ
  exact logSumB_eq_neg_log (arcX_ne_zero φ)
    (one_sub_ne_zero_of_mem_notCut (vSide_Yreal hsne).hc₃)
    (one_sub_ne_zero_of_mem_notCut (vSide_Ypair_fst hsne).hc₃)
    (one_sub_ne_zero_of_mem_notCut (vSide_Ypair_snd hsne).hc₃)
    (vieta_hv1 hcx hv.1) (vieta_hv2 hcx hv.1 hv.2.1) (vieta_e3 hv.2.1 hv.2.2)
    hxim (arcX_normSq φ) (realRootPath_pos φ) (realRootPath_lt_one φ)
    hp1 (fun _ => hp2)
    hφ0 hφπ (arcX_arg (by linarith [Real.pi_pos]) (le_of_lt hφπ))

end QOU.QBeta.FiveTwoDeformedSaddle
