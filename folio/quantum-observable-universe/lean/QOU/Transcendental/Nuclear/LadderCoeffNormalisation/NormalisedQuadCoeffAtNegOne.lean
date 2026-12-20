import QOU.Transcendental.Nuclear.LadderCoeffNormalisation.NormalisedQuadCoeffEq
import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 8 of 8: `normalisedQuadCoeff_at_neg_one`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 normalisedQuadCoeff_at_neg_one
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- **At the committed `c₂ = −1`, the normalised coefficient is `−9/8`.**

The two numbers the collision was reported as a discrepancy between. They are
the same model, read at two normalisations. -/
theorem normalisedQuadCoeff_at_neg_one (A : ℝ) (hA : Real.cos A ≠ 0) :
    normalisedQuadCoeff A (-1) = -(9 / 8) := by
  rw [normalisedQuadCoeff_eq A (-1) hA]
  norm_num

end QOU.QBeta
