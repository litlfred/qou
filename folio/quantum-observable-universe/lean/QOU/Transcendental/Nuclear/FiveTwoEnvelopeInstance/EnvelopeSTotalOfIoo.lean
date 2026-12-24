import QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance.TotalOfDerivOnIoo

/-!
# `FiveTwoEnvelopeInstance`, step 42 of 61: `envelopeS_total_of_ioo`

Split from `QOU.Transcendental.Nuclear.FiveTwoEnvelopeInstance` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoEnvelopeInstance.lean`.

Archimedean step: T3 envelopeS_total_of_ioo
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-- **The transport, with the endpoint hypothesis removed.** Same conclusion as
`envelopeS_total`, with `Ico` weakened to `Ioo`. -/
theorem envelopeS_total_of_ioo {Y₁ Y₂ Y₃ : ℝ → ℂ} {c : ℝ} (hc0 : 0 < c) (hcπ : c < π)
    (hcont : ContinuousOn (envelopeS Y₁ Y₂ Y₃) (Set.Icc 0 π))
    (hderiv : ∀ φ ∈ Set.Ioo (0 : ℝ) π, φ ≠ c →
      HasDerivAt (envelopeS Y₁ Y₂ Y₃) (2 * φ) φ) :
    envelopeS Y₁ Y₂ Y₃ π = envelopeS Y₁ Y₂ Y₃ 0 + π ^ 2 :=
  total_of_deriv_on_ioo hc0 hcπ hcont hderiv

end QOU.QBeta.FiveTwoDeformedSaddle
