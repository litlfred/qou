import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.VSideYpairSnd

/-!
# `FiveTwoEnvelopeInstance`, step 4 of 61: `logSumA_concrete`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 logSumA_concrete
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### 1b. `hA` and `hB` at the concrete labelling

`logSumA_eq_log` / `logSumB_eq_neg_log` take eleven hypotheses each. Every one is
now available: Vieta from `vieta_hv1/hv2/e3` (commutative-ring statements, applied at
`Ypair_vieta`), the four signs from `im_mul_Ypair_*` / `im_div_Ypair_*`, the `≠ 0`s
from `VSide` (below), and the arc facts from `arcX_*`. This is the assembly. -/

/-- **`hA` at the concrete labelling — and it needs NO off-collision hypothesis.**

Lean flagged `pairDisc φ < 0` as unused here, and that is a real asymmetry rather
than a slip. `logSumA`'s signs are `Im(x·y)` facts, which `im_mul_otherRoots_*`
prove straight from the root structure. `logSumB`'s come *via conjugacy*
(`im_div_eq_neg_im_mul_conj`), and the pair is only conjugate where
`pairDisc φ < 0` — past the discriminant flip they are two distinct reals, each
its own conjugate but not each other's. So `hA` survives the collision and `hB`
does not. -/
theorem logSumA_concrete {φ : ℝ} (hsin : 0 < Real.sin φ)
    (hφ0 : 0 ≤ φ) (hφπ : φ < π) :
    Complex.log (1 - arcX φ * Yreal φ) + Complex.log (1 - arcX φ * (Ypair φ).1)
      + Complex.log (1 - arcX φ * (Ypair φ).2) = Complex.log (arcX φ) := by
  have hxim : 0 < (arcX φ).im := by rw [arcX_im]; exact hsin
  have hxre : (arcX φ).re = Real.cos φ := arcX_re φ
  have hsne : Real.sin φ ≠ 0 := ne_of_gt hsin
  have hcx : 2 * ((Real.cos φ : ℝ) : ℂ) * arcX φ = arcX φ ^ 2 + 1 := by
    rw [← hxre]; exact unitCircle_quadratic (arcX_normSq φ)
  have hv := Ypair_vieta φ
  exact logSumA_eq_log (arcX_ne_zero φ)
    (one_sub_ne_zero_of_mem_notCut (vSide_Yreal hsne).hc₂)
    (one_sub_ne_zero_of_mem_notCut (vSide_Ypair_fst hsne).hc₂)
    (one_sub_ne_zero_of_mem_notCut (vSide_Ypair_snd hsne).hc₂)
    (vieta_hv1 hcx hv.1) (vieta_hv2 hcx hv.1 hv.2.1) (vieta_e3 hv.2.1 hv.2.2)
    hxim (arcX_normSq φ) (realRootPath_pos φ) (realRootPath_lt_one φ)
    (im_mul_Ypair_snd_neg hxre hxim (arcX_normSq φ)).le
    (fun hb => (im_mul_Ypair_fst_neg
      (Real.cos_neg_of_pi_div_two_lt_of_lt hb (by linarith [Real.pi_pos])) hxre hxim
      (arcX_normSq φ)).le)
    hφ0 hφπ (arcX_arg (by linarith [Real.pi_pos]) (le_of_lt hφπ))

end QOU.QBeta.FiveTwoDeformedSaddle
