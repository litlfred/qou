import QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly.PlAmbientIsotopicOfDelta
import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.PushDataOfPolyBody

/-!
# `PLDeltaPoly`, step 5 of 6: `Move.plAmbientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaPoly` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Move.plAmbientIsotopic
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric Module
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
section Body
variable [FiniteDimensional ℝ E]

/-- **Every move is a PL ambient isotopy.** -/
theorem Move.plAmbientIsotopic {L L' : PolygonalLink ℝ E} (h : Move L L') :
    PLAmbientIsotopic L L' := by
  cases h with
  | relabel e r h =>
    refine ⟨AmbientIsotopy.ofRelabel e r h, ?_⟩
    have : (AmbientIsotopy.ofRelabel e r h).track = Prod.snd := funext fun _ => rfl
    rw [this]
    exact IsPL.snd ℝ
  | delta e m c hother hm htri => exact plAmbientIsotopic_of_delta L L' e m c hother hm htri
end Body
end QOU.MathlibExt.PL
