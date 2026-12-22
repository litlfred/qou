import QOU.Transcendental.BraidKnotOctonion.PLPush
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 2 of 23: `pushCoef_of_one_le_gauge`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pushCoef_of_one_le_gauge
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}


lemma pushCoef_of_one_le_gauge {x : E} (h : 1 ≤ gauge S x) : pushCoef S x = 0 :=
  max_eq_left (by linarith)


end QOU.MathlibExt.PL
