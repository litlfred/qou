import QOU.Transcendental.BraidKnotOctonion.PLPush.PushPull
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 14 of 23: `pushHomeomorph_apply`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pushHomeomorph_apply
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


lemma pushHomeomorph_apply {w : E} (hw : gauge S w < 1) (x : E) :
    pushHomeomorph hc h0 hw x = push S w x := rfl


end Body2
end QOU.MathlibExt.PL
