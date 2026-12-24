import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ContinuousPairBeta

/-!
# `FiveTwoRootLabelling`, step 15 of 37: `continuous_pairGamma`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 continuous_pairGamma
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem continuous_pairGamma : Continuous pairGamma :=
  continuous_iff_continuousAt.mpr fun φ => (hasDerivAt_pairGamma φ).continuousAt

end QOU.QBeta.FiveTwoDeformedSaddle
