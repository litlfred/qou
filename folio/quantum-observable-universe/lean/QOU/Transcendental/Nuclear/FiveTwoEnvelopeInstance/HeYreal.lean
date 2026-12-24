import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.HasDerivAtYrealPrime

/-!
# `FiveTwoEnvelopeInstance`, step 34 of 61: `he_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T1 he_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **`heⱼ` at the real branch.** No `k`-pinning is needed here and that is not an
accident: `arg y ≡ 0` along a real branch, so the `2πi·k` leak is annihilated by
`Y′` being real whatever `k` is. It is the pair, where `arg y` moves, that forced
`k = 0`. -/
theorem he_Yreal {φ : ℝ} (hs : Real.sin φ ≠ 0) :
    (dVdy (arcX φ) (Yreal φ) * ((realRootPath' φ : ℝ) : ℂ)).re = 0 := by
  have hv := vSide_Yreal hs
  exact re_dVdy_mul_eq_zero_of_real (arcX_ne_zero φ) (ne_of_gt (realRootPath_pos φ))
    (one_sub_ne_zero_of_mem_notCut hv.hc₁) (one_sub_ne_zero_of_mem_notCut hv.hc₂)
    (one_sub_ne_zero_of_mem_notCut hv.hc₃) (curve_Yreal (arcX_normSq φ) (arcX_re φ))

end QOU.QBeta.FiveTwoDeformedSaddle
