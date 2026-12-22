import QOU.Transcendental.Nuclear.LadderCoeffNormalisation.HasDerivAtCosFactor
import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 3 of 8: `hasDerivAt_ladderModel`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_ladderModel
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- Product rule for the model. -/
theorem hasDerivAt_ladderModel (A c x : ℝ) :
    HasDerivAt (ladderModel A c)
      (Real.sin (A - x / 2) / 2 * (1 + c * x ^ 2)
        + Real.cos (A - x / 2) * (c * (2 * x))) x := by
  have h2 : HasDerivAt (fun t : ℝ => 1 + c * t ^ 2) (c * (2 * x)) x := by
    simpa using ((hasDerivAt_pow 2 x).const_mul c).const_add 1
  exact (hasDerivAt_cosFactor A x).mul h2

end QOU.QBeta
