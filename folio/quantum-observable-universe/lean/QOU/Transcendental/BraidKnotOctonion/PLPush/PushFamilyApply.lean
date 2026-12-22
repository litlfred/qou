import QOU.Transcendental.BraidKnotOctonion.PLPush.GaugeSmulUnitLt
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 17 of 23: `pushFamily_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pushFamily_apply
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


lemma pushFamily_apply {v : E} (hv : gauge S v < 1) (s : unitInterval) (x : E) :
    pushFamily hc h0 hv s x = push S ((s : ℝ) • v) x := rfl


end Body2
end QOU.MathlibExt.PL
