import QOU.Transcendental.Nuclear.LadderCoeffNormalisation.DerivDerivLadderModelZero
import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 7 of 8: `normalisedQuadCoeff_eq`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 normalisedQuadCoeff_eq
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- **`c̃₂ = c₂ − 1/8`** — the exact offset between the two readings.

Independent of `A`: the phase cancels in the normalisation, so the offset is a
clean rational rather than an anchor-dependent quantity. This is what makes
`c₂` and `c̃₂` two names for one model rather than a contradiction. -/
theorem normalisedQuadCoeff_eq (A c : ℝ) (hA : Real.cos A ≠ 0) :
    normalisedQuadCoeff A c = c - 1 / 8 := by
  unfold normalisedQuadCoeff
  rw [deriv_deriv_ladderModel_zero]
  unfold ladderModel cosFactor
  norm_num
  field_simp
  ring

end QOU.QBeta
