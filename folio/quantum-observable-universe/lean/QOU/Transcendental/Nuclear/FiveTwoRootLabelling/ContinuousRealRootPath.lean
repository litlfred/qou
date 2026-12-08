import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.UnitCubicRealRootPath

/-!
# `FiveTwoRootLabelling`, step 10 of 37: `continuous_realRootPath`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 continuous_realRootPath
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem continuous_realRootPath : Continuous realRootPath :=
  continuous_iff_continuousAt.mpr fun φ => (hasDerivAt_realRootPath φ).continuousAt

end QOU.QBeta.FiveTwoDeformedSaddle
