import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.LogSumAConcrete

/-!
# `FiveTwoEnvelopeInstance`, step 5 of 61: `logSumB_concrete`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 logSumB_concrete
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`hB` at the concrete labelling.** -/
theorem logSumB_concrete {φ : ℝ} (hsin : 0 < Real.sin φ) (hd : pairDisc φ < 0)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π) :
    Complex.log (1 - Yreal φ / arcX φ) + Complex.log (1 - (Ypair φ).1 / arcX φ)
      + Complex.log (1 - (Ypair φ).2 / arcX φ) = -Complex.log (arcX φ) := by
  have hxim : 0 < (arcX φ).im := by rw [arcX_im]; exact hsin
  have hxre : (arcX φ).re = Real.cos φ := arcX_re φ
  have hsne : Real.sin φ ≠ 0 := ne_of_gt hsin
  have hcx : 2 * ((Real.cos φ : ℝ) : ℂ) * arcX φ = arcX φ ^ 2 + 1 := by
    rw [← hxre]; exact unitCircle_quadratic (arcX_normSq φ)
  have hv := Ypair_vieta φ
  exact logSumB_eq_neg_log (arcX_ne_zero φ)
    (one_sub_ne_zero_of_mem_notCut (vSide_Yreal hsne).hc₃)
    (one_sub_ne_zero_of_mem_notCut (vSide_Ypair_fst hsne).hc₃)
    (one_sub_ne_zero_of_mem_notCut (vSide_Ypair_snd hsne).hc₃)
    (vieta_hv1 hcx hv.1) (vieta_hv2 hcx hv.1 hv.2.1) (vieta_e3 hv.2.1 hv.2.2)
    hxim (arcX_normSq φ) (realRootPath_pos φ) (realRootPath_lt_one φ)
    (im_div_Ypair_fst_pos (Ypair_conj hd) (arcX_normSq φ)
      (im_mul_Ypair_snd_neg hxre hxim (arcX_normSq φ)))
    (fun hb => im_div_Ypair_snd_pos (Ypair_conj hd) (arcX_normSq φ)
      (im_mul_Ypair_fst_neg
        (Real.cos_neg_of_pi_div_two_lt_of_lt hb (by linarith [Real.pi_pos])) hxre hxim
        (arcX_normSq φ)))
    hφ0 hφπ (arcX_arg (by linarith [Real.pi_pos]) (le_of_lt hφπ))

end QOU.QBeta.FiveTwoDeformedSaddle
