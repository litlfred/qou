import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtPairBeta

/-!
# `FiveTwoRootLabelling`, step 13 of 37: `hasDerivAt_pairGamma`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_pairGamma
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem hasDerivAt_pairGamma (φ : ℝ) :
    HasDerivAt pairGamma
      (2 * realRootPath φ * realRootPath' φ
        - (2 * (-Real.sin φ) * realRootPath φ + 2 * Real.cos φ * realRootPath' φ)
        + 2 * (-Real.sin φ)) φ := by
  have h := ((((hasDerivAt_realRootPath' φ).pow 2).sub
      (((Real.hasDerivAt_cos φ).const_mul (2 : ℝ)).mul (hasDerivAt_realRootPath' φ))).add
      ((Real.hasDerivAt_cos φ).const_mul (2 : ℝ))).add_const 1
  unfold pairGamma
  convert h using 1
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
