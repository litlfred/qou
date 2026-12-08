import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtYreal

/-!
# `FiveTwoRootLabelling`, step 9 of 37: `unitCubic_realRootPath`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 unitCubic_realRootPath
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- `Yreal` solves the cubic — the reason it is a *root* path and not just a
smooth curve. -/
theorem unitCubic_realRootPath (φ : ℝ) :
    unitCubic (Real.cos φ) (realRootPath φ) = 0 := unitCubic_realRoot _

end QOU.QBeta.FiveTwoDeformedSaddle
