import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtRealRootPath

/-!
# `FiveTwoRootLabelling`, step 8 of 37: `hasDerivAt_Yreal`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 hasDerivAt_Yreal
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **`Y₁`, the labelling's real branch.**

Written as `((· : ℝ) : ℂ)` of a *real* function on purpose, not as a `ℂ`-valued
function that happens to take real values. `hasDerivAt_log_neg_ofReal` — route 2
of `log_neg_route`, the only route available at the positive real root — is
stated for exactly this shape, and no pointwise fact about roots can supply it.
Route 36 G8/G9: the positive real root is where route 1 is *impossible*, and this
is the root that carries it. -/
noncomputable def Yreal (φ : ℝ) : ℂ := ((realRootPath φ : ℝ) : ℂ)

theorem hasDerivAt_Yreal (φ : ℝ) :
    HasDerivAt Yreal
      ((((-(-2 * realRoot (Real.cos φ) ^ 2 + 2 * realRoot (Real.cos φ))
        / (3 * realRoot (Real.cos φ) ^ 2 - 4 * Real.cos φ * realRoot (Real.cos φ)
            + 2 * Real.cos φ + 1)) * (-Real.sin φ) : ℝ)) : ℂ) φ :=
  (Complex.ofRealCLM.hasFDerivAt.comp_hasDerivAt φ (hasDerivAt_realRootPath φ))

end QOU.QBeta.FiveTwoDeformedSaddle
