import QOU.Transcendental.Nuclear.LadderCoeffNormalisation.HasDerivAtLadderModel
import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 4 of 8: `hasDerivAt_ladderModel'`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_ladderModel'
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- Second derivative of the model. -/
theorem hasDerivAt_ladderModel' (A c x : ℝ) :
    HasDerivAt (fun t : ℝ => Real.sin (A - t / 2) / 2 * (1 + c * t ^ 2)
        + Real.cos (A - t / 2) * (c * (2 * t)))
      ((-(Real.cos (A - x / 2)) / 4) * (1 + c * x ^ 2)
        + Real.sin (A - x / 2) / 2 * (c * (2 * x))
        + ((Real.sin (A - x / 2) / 2) * (c * (2 * x))
           + Real.cos (A - x / 2) * (c * 2))) x := by
  have h2 : HasDerivAt (fun t : ℝ => 1 + c * t ^ 2) (c * (2 * x)) x := by
    simpa using ((hasDerivAt_pow 2 x).const_mul c).const_add 1
  have h3 : HasDerivAt (fun t : ℝ => c * (2 * t)) (c * 2) x := by
    simpa using ((hasDerivAt_id x).const_mul 2).const_mul c
  exact ((hasDerivAt_cosFactor' A x).mul h2).add ((hasDerivAt_cosFactor A x).mul h3)

end QOU.QBeta
