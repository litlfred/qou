import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtRealRootPathPrime

/-!
# `FiveTwoRootLabelling`, step 12 of 37: `hasDerivAt_pairBeta`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_pairBeta
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- The quadratic cofactor's coefficients along the arc: `Y² + βY + γ`. -/
noncomputable def pairBeta (φ : ℝ) : ℝ := realRootPath φ - 2 * Real.cos φ

noncomputable def pairGamma (φ : ℝ) : ℝ :=
  realRootPath φ ^ 2 - 2 * Real.cos φ * realRootPath φ + 2 * Real.cos φ + 1

theorem hasDerivAt_pairBeta (φ : ℝ) :
    HasDerivAt pairBeta (realRootPath' φ + 2 * Real.sin φ) φ := by
  have h := (hasDerivAt_realRootPath' φ).sub
    ((Real.hasDerivAt_cos φ).const_mul (2 : ℝ))
  unfold pairBeta
  convert h using 1
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
