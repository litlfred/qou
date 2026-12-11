import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.ContinuousRealRootPath

/-!
# `FiveTwoRootLabelling`, step 11 of 37: `hasDerivAt_realRootPath'`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_realRootPath'
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-! ### 5. The other two branches

`Y₂` and `Y₃` are the roots of the quadratic cofactor, whose coefficients are the
*symmetric* functions `β = t − 2c` and `γ = t² − 2ct + 2c + 1`. Those are smooth
in `φ` wherever `t` is — with **no exceptional point** — which is the whole reason
Gap A is tractable: only the *splitting* of the pair degenerates at `φ₀`, not the
pair itself. -/

/-- `d/dφ realRootPath` — named so the statements below stay readable. -/
noncomputable def realRootPath' (φ : ℝ) : ℝ :=
  (-(-2 * realRoot (Real.cos φ) ^ 2 + 2 * realRoot (Real.cos φ))
    / (3 * realRoot (Real.cos φ) ^ 2 - 4 * Real.cos φ * realRoot (Real.cos φ)
        + 2 * Real.cos φ + 1)) * (-Real.sin φ)

theorem hasDerivAt_realRootPath' (φ : ℝ) :
    HasDerivAt realRootPath (realRootPath' φ) φ := hasDerivAt_realRootPath φ

end QOU.QBeta.FiveTwoDeformedSaddle
