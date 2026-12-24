import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.EventuallyDiscNeg

/-!
# `FiveTwoRootLabelling`, step 22 of 37: `pairNegDisc_eq_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 pairNegDisc_eq_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem pairNegDisc_eq_neg (φ : ℝ) : pairNegDisc φ = -pairDisc φ := by
  unfold pairNegDisc pairDisc; ring

end QOU.QBeta.FiveTwoDeformedSaddle
