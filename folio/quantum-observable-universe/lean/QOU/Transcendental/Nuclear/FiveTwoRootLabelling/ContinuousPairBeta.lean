import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtPairGamma

/-!
# `FiveTwoRootLabelling`, step 14 of 37: `continuous_pairBeta`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T1 continuous_pairBeta
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- The pair's discriminant along the arc. Its sign flips exactly at the
collision `φ₀` (Route 36 G5), so both branches of `otherRoots` are live. -/
noncomputable def pairDisc (φ : ℝ) : ℝ := pairBeta φ ^ 2 - 4 * pairGamma φ

theorem continuous_pairBeta : Continuous pairBeta :=
  continuous_iff_continuousAt.mpr fun φ => (hasDerivAt_pairBeta φ).continuousAt

end QOU.QBeta.FiveTwoDeformedSaddle
