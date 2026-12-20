import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.MoveAmbientIsotopic

/-!
# `PLDeltaMove`, step 12 of 12: `DeltaEquiv.ambientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 DeltaEquiv.ambientIsotopic
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-- **Δ-equivalent links are ambient isotopic.** -/
theorem DeltaEquiv.ambientIsotopic {L L' : PolygonalLink ℝ E} (h : DeltaEquiv L L') :
    AmbientIsotopic L L' := by
  induction h with
  | rel _ _ h => exact h.ambientIsotopic
  | refl L => exact AmbientIsotopic.refl L
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

end QOU.MathlibExt.PL
