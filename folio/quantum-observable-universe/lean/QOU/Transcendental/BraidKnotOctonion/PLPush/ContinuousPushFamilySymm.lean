import QOU.Transcendental.BraidKnotOctonion.PLPush.ContinuousPushFamilyAlt
import Mathlib.Analysis.Convex.Gauge
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Order.IntermediateValue

/-!
# `PLPush`, step 20 of 23: `continuous_pushFamily_symm`

Split from `QOU.Transcendental.BraidKnotOctonion.PLPush` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_pushFamily_symm
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Metric
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {S : Set E}

section Body2

variable (hc : Convex ℝ S) (h0 : S ∈ nhds (0 : E))
include hc h0


lemma continuous_pushFamily_symm {v : E} (hv : gauge S v < 1) :
    Continuous fun p : unitInterval × E => (pushFamily hc h0 hv p.1).symm p.2 :=
  continuous_snd.sub ((continuous_pull_family hc h0 hv).smul
    ((continuous_subtype_val.comp continuous_fst).smul continuous_const))

end Body2


end QOU.MathlibExt.PL
