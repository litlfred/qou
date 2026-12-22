import QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum
import QOU.Nuclear.FiveTwoDeformedSaddle
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# `FiveTwoEnvelopeSum`, step 2 of 2: `envelope_value`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 envelope_value
-/


namespace QOU.QBeta.FiveTwoDeformedSaddle

open Complex


/-- **On the unit circle, against `dx/dφ = i·x`, that is `2φ`.**

`Σⱼ ∂V/∂x · (i·x) = −2·log x · i`, and with `log(e^{iφ}) = iφ` this is
`−2·iφ·i = 2φ` — real, which is why `S` is real and its derivative is `2φ`. -/
theorem envelope_value {x : ℂ} (φ : ℝ) (hx : x ≠ 0) (hlog : Complex.log x = φ * I) :
    (-2 * Complex.log x / x) * (I * x) = (2 * φ : ℝ) := by
  have h : (-2 * ((φ : ℂ) * I) / x) * (I * x) = -2 * (φ : ℂ) * I ^ 2 := by
    field_simp
  rw [hlog, h, Complex.I_sq]
  push_cast
  ring


end QOU.QBeta.FiveTwoDeformedSaddle
