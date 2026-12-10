import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.RealRootPathLtOne

/-!
# `FiveTwoRootLabelling`, step 7 of 37: `hasDerivAt_realRootPath`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_realRootPath
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **`realRootPath` is differentiable at every `φ`** — no exceptional point.

`cos φ ≤ 1 < 3/2` unconditionally, so `hasDerivAt_realRoot` applies everywhere on
the arc and the chain rule does the rest. This is where the widened bound of §1b
pays: with `c < 1` this statement would have had to exclude `φ = 0`. -/
theorem hasDerivAt_realRootPath (φ : ℝ) :
    HasDerivAt realRootPath
      ((-(-2 * realRoot (Real.cos φ) ^ 2 + 2 * realRoot (Real.cos φ))
        / (3 * realRoot (Real.cos φ) ^ 2 - 4 * Real.cos φ * realRoot (Real.cos φ)
            + 2 * Real.cos φ + 1)) * (-Real.sin φ)) φ := by
  have hc : Real.cos φ < 3 / 2 := by
    have := Real.cos_le_one φ; linarith
  exact (hasDerivAt_realRoot hc).comp φ (Real.hasDerivAt_cos φ)

end QOU.QBeta.FiveTwoDeformedSaddle
