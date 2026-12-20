import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.AmbientIsotopic
import QOU.Transcendental.BraidKnotOctonion.PLDeltaIsotopy
import QOU.Core.PL.PolygonIndex
import Mathlib.Topology.Algebra.Order.Floor

/-!
# `PLDeltaMove`, step 6 of 6: `DeltaEquiv.ambientIsotopic`

Split from `QOU.Transcendental.BraidKnotOctonion.PLDeltaMove` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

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


