import QOU.Transcendental.BraidKnotOctonion.PLPush.ContinuousPushFamilySymm
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 21 of 23: `push_of_one_le_gauge`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 push_of_one_le_gauge
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}


lemma push_of_one_le_gauge (w : E) {x : E} (h : 1 ≤ gauge S x) : push S w x = x := by
  simp [push, pushCoef_of_one_le_gauge h]


end QOU.MathlibExt.PL
