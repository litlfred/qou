import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ImMulYpairSndNeg

/-!
# `FiveTwoRootLabelling`, step 34 of 37: `im_mul_Ypair_fst_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 im_mul_Ypair_fst_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem im_mul_Ypair_fst_neg {φ : ℝ} (hcneg : Real.cos φ < 0) {x : ℂ}
    (hre : x.re = Real.cos φ) (hxim : 0 < x.im)
    (hxnorm : x.re ^ 2 + x.im ^ 2 = 1) : (x * (Ypair φ).1).im < 0 :=
  im_mul_otherRoots_fst_neg (Real.cos_le_one φ) hcneg (realRootPath_pos φ)
    (realRootPath_lt_one φ) (unitCubic_realRootPath φ) hre hxim hxnorm

end QOU.QBeta.FiveTwoDeformedSaddle
