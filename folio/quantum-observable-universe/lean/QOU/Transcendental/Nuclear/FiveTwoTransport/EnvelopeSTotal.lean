import QOU.Transcendental.Nuclear.FiveTwoTransport.HasDerivAtEnvelopeS

/-!
# `FiveTwoTransport`, step 10 of 11: `envelopeS_total`

Split from `QOU.Transcendental.Nuclear.FiveTwoTransport` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoTransport.lean`.

Archimedean step: T3 envelopeS_total
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Real Complex Set QOU.MathlibExt

/-! ### 4. `S(π) − S(0) = π²` -/

/-- **The transport's total.** `envelope_integrate` applied to `S`, tolerating
one exceptional point — which is `φ₀`, where the discriminant vanishes and no
differentiable root labelling exists (`exists_unit_circle_disc_zero`). -/
theorem envelopeS_total {Y₁ Y₂ Y₃ : ℝ → ℂ} {c : ℝ}
    (hcont : ContinuousOn (envelopeS Y₁ Y₂ Y₃) (Icc 0 π))
    (hderiv : ∀ φ ∈ Ico (0 : ℝ) π, φ ≠ c → HasDerivAt (envelopeS Y₁ Y₂ Y₃) (2 * φ) φ) :
    envelopeS Y₁ Y₂ Y₃ π = envelopeS Y₁ Y₂ Y₃ 0 + π ^ 2 :=
  envelope_integrate hcont (fun φ hφ hne => (hderiv φ hφ hne).hasDerivWithinAt) π
    ⟨Real.pi_pos.le, le_rfl⟩

end QOU.QBeta.FiveTwoDeformedSaddle
