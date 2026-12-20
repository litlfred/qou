import QOU.Transcendental.Nuclear.LadderCoeffNormalisation.HasDerivAtLadderModelX
import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 5 of 8: `deriv_ladderModel`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_ladderModel
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- `deriv` of the model, as a function — needed to iterate. -/
theorem deriv_ladderModel (A c : ℝ) :
    deriv (ladderModel A c)
      = fun x => Real.sin (A - x / 2) / 2 * (1 + c * x ^ 2)
          + Real.cos (A - x / 2) * (c * (2 * x)) :=
  funext fun x => (hasDerivAt_ladderModel A c x).deriv

end QOU.QBeta
