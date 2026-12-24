import QOU.Transcendental.Nuclear.LadderCoeffNormalisation.DerivLadderModel
import QOU.Transcendental.Nuclear.LadderCoeffNormalisation

/-!
# `LadderCoeffNormalisation`, step 6 of 8: `deriv_deriv_ladderModel_zero`

Split from `QOU.Transcendental.Nuclear.LadderCoeffNormalisation` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 deriv_deriv_ladderModel_zero
-/

set_option autoImplicit false

namespace QOU.QBeta

open Real

/-- **The model's second derivative at `0` is `cos A · (2c − 1/4)`.**

The `−1/4` is the cosine factor's own contribution and the `2c` is the
explicit factor's; they are separate terms, which is exactly why reading the
same model at two normalisations gives two different "quadratic
coefficients". -/
theorem deriv_deriv_ladderModel_zero (A c : ℝ) :
    deriv (deriv (ladderModel A c)) 0 = Real.cos A * (2 * c - 1 / 4) := by
  rw [deriv_ladderModel]
  rw [(hasDerivAt_ladderModel' A c 0).deriv]
  norm_num
  ring

end QOU.QBeta
