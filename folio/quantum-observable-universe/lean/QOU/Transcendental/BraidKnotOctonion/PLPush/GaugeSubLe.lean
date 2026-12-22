import QOU.Transcendental.BraidKnotOctonion.PLPush.PushCoefOfOneLeGauge
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 3 of 23: `gauge_sub_le`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gauge_sub_le
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}


section Body

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0

lemma gauge_sub_le (x y : E) : gauge S x ≤ gauge S y + gauge S (x - y) := by
  have := gauge_add_le hc (absorbent_nhds_zero h0) y (x - y)
  simpa using this


end Body
end QOU.MathlibExt.PL
