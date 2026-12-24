import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.YpairOfDiscNeg

/-!
# `FiveTwoRootLabelling`, step 21 of 37: `eventually_disc_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 eventually_disc_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- `pairDisc < 0` on a whole neighbourhood — needed because `HasDerivAt` is a
statement about the function *near* `φ`, not at it. -/
theorem eventually_disc_neg {φ : ℝ} (h : pairDisc φ < 0) :
    ∀ᶠ u in 𝓝 φ, pairDisc u < 0 :=
  continuous_pairDisc.continuousAt (Iio_mem_nhds h)

end QOU.QBeta.FiveTwoDeformedSaddle
