import QOU.Transcendental.BraidKnotOctonion.PLPush.ContinuousPush
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 10 of 23: `continuous_push_family`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_push_family
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


lemma continuous_push_family (v : E) : Continuous fun p : ℝ × E => push S (p.1 • v) p.2 :=
  continuous_snd.add (((continuous_const.max (continuous_const.sub
    (continuous_gauge hc h0))).comp continuous_snd).smul (continuous_fst.smul continuous_const))


end Body2
end QOU.MathlibExt.PL
