import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ContinuousPairGamma

/-!
# `FiveTwoRootLabelling`, step 16 of 37: `continuous_pairDisc`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 continuous_pairDisc
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem continuous_pairDisc : Continuous pairDisc :=
  (continuous_pairBeta.pow 2).sub (continuous_const.mul continuous_pairGamma)

end QOU.QBeta.FiveTwoDeformedSaddle
