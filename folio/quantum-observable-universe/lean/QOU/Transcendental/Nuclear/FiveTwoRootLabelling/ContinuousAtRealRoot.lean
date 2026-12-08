import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtRealRoot

/-!
# `FiveTwoRootLabelling`, step 4 of 37: `continuousAt_realRoot`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 continuousAt_realRoot
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- `realRoot` is continuous wherever it is differentiable. -/
theorem continuousAt_realRoot {c : ℝ} (hc : c < 3 / 2) : ContinuousAt realRoot c :=
  (hasDerivAt_realRoot hc).continuousAt

end QOU.QBeta.FiveTwoDeformedSaddle
