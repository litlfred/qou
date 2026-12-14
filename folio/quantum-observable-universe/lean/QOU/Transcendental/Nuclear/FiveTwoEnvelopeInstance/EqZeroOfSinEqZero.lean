import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.ArcXZero

/-!
# `FiveTwoEnvelopeInstance`, step 20 of 61: `eq_zero_of_sin_eq_zero`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 eq_zero_of_sin_eq_zero
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- `sin φ = 0` on `[0, π)` pins `φ = 0` — the one place the `Ico` endpoint has
to be argued rather than inherited. -/
theorem eq_zero_of_sin_eq_zero {φ : ℝ} (hlo : 0 ≤ φ) (hhi : φ < Real.pi)
    (hs : Real.sin φ = 0) : φ = 0 :=
  (Real.sin_eq_zero_iff_of_lt_of_lt (by linarith [Real.pi_pos]) hhi).1 hs

end QOU.QBeta.FiveTwoDeformedSaddle
