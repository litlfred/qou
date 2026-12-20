import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.AmbientIsotopicOfDelta
import QOU.Transcendental.BraidKnotOctonion.PLDeltaIsotopy
import QOU.Core.PL.PolygonIndex
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `PLDeltaMove`, step 5 of 6: `Move.ambientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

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
