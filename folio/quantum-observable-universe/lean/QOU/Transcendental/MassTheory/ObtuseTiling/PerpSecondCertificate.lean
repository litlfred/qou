import QOU.Transcendental.MassTheory.ObtuseTiling.PerpStartCertificate

/-!
# `ObtuseTiling`, step 4 of 20: `perp_second_certificate`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T1 perp_second_certificate
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-- **Certificate for the second edge functional**, the mirror at
`V₂ = R·u_{t+2γ}`, against the `γ`-chord `V₁V₂` and the `α`-chord `V₂V₃`.

Same elimination in the frame at `s = t + 2γ`, where the two chords sit at
`s − γ` and `s + α`; it yields `perp_s·sin(γ+α) = F cos α − H cos γ` with
`H := R cos α − ⟨w,u_{s+α}⟩`, and `sin(γ+α) = sin β`. -/
theorem perp_second_certificate {R t α β γ : ℝ} (hsum : α + β + γ = π) (w : ℝ × ℝ) :
    (-(w.1 * Real.sin (t + 2 * γ)) + w.2 * Real.cos (t + 2 * γ)) * Real.sin β
      = Real.cos α * (R * Real.cos γ
            - (w.1 * Real.cos (t + γ) + w.2 * Real.sin (t + γ)))
        - Real.cos γ * (R * Real.cos α
            - (w.1 * Real.cos (t + 2 * γ + α) + w.2 * Real.sin (t + 2 * γ + α))) := by
  rw [show β = π - (γ + α) by linarith, Real.sin_pi_sub,
    -- both chords must be read in the frame at `s = t + 2γ`, at `s − γ` and
    -- `s + α`; left as `t + γ` the two sides expand around different centres
    show t + γ = t + 2 * γ - γ by ring]
  simp only [Real.sin_add, Real.cos_add, Real.sin_sub, Real.cos_sub]
  ring

end QOU.Archimedean.HyperbolicVolume
