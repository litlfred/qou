import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.EventuallyDiscPos

/-!
# `FiveTwoRootLabelling`, step 25 of 37: `hasDerivAt_pairDisc`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_pairDisc
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem hasDerivAt_pairDisc (φ : ℝ) : HasDerivAt pairDisc (-pairNegDisc' φ) φ := by
  have hfun : pairDisc = -pairNegDisc := by
    funext u
    simp only [Pi.neg_apply, pairNegDisc_eq_neg, neg_neg]
  rw [hfun]
  exact (hasDerivAt_pairNegDisc φ).neg

end QOU.QBeta.FiveTwoDeformedSaddle
