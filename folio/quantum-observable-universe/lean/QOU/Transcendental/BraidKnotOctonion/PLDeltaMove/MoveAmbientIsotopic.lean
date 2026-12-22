import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.AmbientIsotopicOfDelta

/-!
# `PLDeltaMove`, step 11 of 12: `Move.ambientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 Move.ambientIsotopic
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {a b c : E} {ρ : ℝ}

/-- **Every move is an ambient isotopy.** -/
theorem Move.ambientIsotopic {L L' : PolygonalLink ℝ E} (h : Move L L') : AmbientIsotopic L L' := by
  cases h with
  | relabel e r h => exact AmbientIsotopic.of_relabel e r h
  | delta e m c hother hm htri => exact ambientIsotopic_of_delta L L' e m c hother hm htri
end QOU.MathlibExt.PL
