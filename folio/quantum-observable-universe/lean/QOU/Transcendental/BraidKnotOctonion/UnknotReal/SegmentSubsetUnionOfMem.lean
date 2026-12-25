import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkSingleCongr
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 5 of 13: `segment_subset_union_of_mem`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 segment_subset_union_of_mem
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

theorem segment_subset_union_of_mem {a b c : E} (hc : c ∈ segment ℝ a b) :
    segment ℝ a b ⊆ segment ℝ a c ∪ segment ℝ c b :=
  segment_subset_union_of_mem_field hc
end general
end QOU.MathlibExt.PL
