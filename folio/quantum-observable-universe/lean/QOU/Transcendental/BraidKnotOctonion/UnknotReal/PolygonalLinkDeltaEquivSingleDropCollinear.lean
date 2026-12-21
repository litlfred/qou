import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkDeltaEquivSingleDropLast
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 7 of 13: `PolygonalLink.deltaEquiv_single_dropCollinear`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.deltaEquiv_single_dropCollinear
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

theorem PolygonalLink.deltaEquiv_single_dropCollinear (M : Polygon ℝ E) (c : E)
    (hQ : (M.subdivideLast c).IsSimple) (hc : c ∈ segment ℝ (M.v (Fin.last M.n)) (M.v 0)) :
    ∃ hM : M.IsSimple, DeltaEquiv (PolygonalLink.single _ hQ) (PolygonalLink.single M hM) := by
  refine PolygonalLink.deltaEquiv_single_dropLast M c hQ ?_
  rw [convexHull_triple_of_mem_segment hc]
  exact fun z hz => segment_subset_union_of_mem hc hz.1
end general
end QOU.MathlibExt.PL
