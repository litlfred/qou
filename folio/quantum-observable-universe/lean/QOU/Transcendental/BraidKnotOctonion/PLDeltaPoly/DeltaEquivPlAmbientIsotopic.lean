import QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly.MovePlAmbientIsotopic
import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PushDataOfPolyBody

/-!
# `PLDeltaPoly`, step 6 of 6: `DeltaEquiv.plAmbientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 DeltaEquiv.plAmbientIsotopic
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric Module
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section Body
variable [FiniteDimensional ℝ E]

/-- **Δ-equivalent polygonal links are PL ambient isotopic** (finite dimension). -/
theorem DeltaEquiv.plAmbientIsotopic {L L' : PolygonalLink ℝ E} (h : DeltaEquiv L L') :
    PLAmbientIsotopic L L' := by
  induction h with
  | rel _ _ h => exact h.plAmbientIsotopic
  | refl L => exact PLAmbientIsotopic.refl L
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

end Body

end QOU.MathlibExt.PL
