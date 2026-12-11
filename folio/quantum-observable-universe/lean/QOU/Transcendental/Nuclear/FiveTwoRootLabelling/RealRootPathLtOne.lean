import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.RealRootPathPos

/-!
# `FiveTwoRootLabelling`, step 6 of 37: `realRootPath_lt_one`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 realRootPath_lt_one
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem realRootPath_lt_one (φ : ℝ) : realRootPath φ < 1 := realRoot_lt_one _

end QOU.QBeta.FiveTwoDeformedSaddle
