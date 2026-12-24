import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ContinuousYpair

/-!
# `FiveTwoRootLabelling`, step 18 of 37: `hasDerivAt_pairNegDisc`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_pairNegDisc
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 5b. Differentiating the pair, off the collision

`otherRoots` splits on the sign of `β² − 4γ`, and Route 36 G5 shows that sign
genuinely flips on the arc — at `φ₀`, where the discriminant vanishes. So each
branch has to be differentiated separately, under a hypothesis pinning which one
is active. The hypothesis is not decoration: at `φ₀` the pair is *not*
differentiable, which is precisely the exceptional point `envelopeS_total` allows.

This section does the branch where the pair is genuinely complex (`β² < 4γ`),
which Route 36 G5 measures as 153 of the 199 arc points. -/

/-- `4γ − β²`, positive exactly where the pair is genuinely complex. -/
noncomputable def pairNegDisc (φ : ℝ) : ℝ := 4 * pairGamma φ - pairBeta φ ^ 2

/-- `d/dφ` of the above, named to keep the statements readable. -/
noncomputable def pairNegDisc' (φ : ℝ) : ℝ :=
  4 * (2 * realRootPath φ * realRootPath' φ
      - (2 * (-Real.sin φ) * realRootPath φ + 2 * Real.cos φ * realRootPath' φ)
      + 2 * (-Real.sin φ))
    - 2 * pairBeta φ * (realRootPath' φ + 2 * Real.sin φ)

theorem hasDerivAt_pairNegDisc (φ : ℝ) :
    HasDerivAt pairNegDisc (pairNegDisc' φ) φ := by
  have h := ((hasDerivAt_pairGamma φ).const_mul (4 : ℝ)).sub ((hasDerivAt_pairBeta φ).pow 2)
  unfold pairNegDisc pairNegDisc'
  convert h using 1
  ring

end QOU.QBeta.FiveTwoDeformedSaddle
