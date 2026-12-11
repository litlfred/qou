import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.YpairSum

/-!
# `FiveTwoRootLabelling`, step 30 of 37: `Ypair_prod`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 Ypair_prod
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem Ypair_prod (φ : ℝ) : (Ypair φ).1 * (Ypair φ).2 = ((pairGamma φ : ℝ) : ℂ) :=
  otherRoots_prod _ _

end QOU.QBeta.FiveTwoDeformedSaddle
