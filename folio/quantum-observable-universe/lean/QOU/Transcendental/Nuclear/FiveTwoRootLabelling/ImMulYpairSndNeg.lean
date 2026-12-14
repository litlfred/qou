import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.YpairConj

/-!
# `FiveTwoRootLabelling`, step 33 of 37: `im_mul_Ypair_snd_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 im_mul_Ypair_snd_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem im_mul_Ypair_snd_neg {φ : ℝ} {x : ℂ} (hre : x.re = Real.cos φ) (hxim : 0 < x.im)
    (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) : (x * (Ypair φ).2).im < 0 :=
  im_mul_otherRoots_snd_neg (Real.cos_le_one φ) (realRootPath_pos φ)
    (realRootPath_lt_one φ) (unitCubic_realRootPath φ) hre hxim hxnorm

end QOU.QBeta.FiveTwoDeformedSaddle
