import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtPairNegDisc

/-!
# `FiveTwoRootLabelling`, step 19 of 37: `hasDerivAt_pairIm`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_pairIm
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- The imaginary half-width of the complex pair. -/
noncomputable def pairIm (φ : ℝ) : ℝ := Real.sqrt (pairNegDisc φ) / 2

/-- Differentiable exactly where the pair has not collided — `√` is the only
thing in the way, and `pairNegDisc φ > 0` is what clears it. -/
theorem hasDerivAt_pairIm {φ : ℝ} (h : 0 < pairNegDisc φ) :
    HasDerivAt pairIm
      (pairNegDisc' φ / (2 * Real.sqrt (pairNegDisc φ)) / 2) φ :=
  ((hasDerivAt_pairNegDisc φ).sqrt (ne_of_gt h)).div_const 2

end QOU.QBeta.FiveTwoDeformedSaddle
