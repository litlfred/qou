import QOU.Transcendental.BraidKnotOctonion.PLPush.ContinuousPullFamily
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 12 of 23: `pullTime_push`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 pullTime_push
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


lemma pullTime_push {w : E} (hw : gauge S w < 1) (x : E) :
    pullTime S w (push S w x) = pushCoef S x :=
  (eq_pullTime hc h0 hw (by simp [push])).symm


end Body2
end QOU.MathlibExt.PL
