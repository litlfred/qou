import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkSingleK
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 2 of 13: `PolygonalLink.single_comp`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.single_comp
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

@[simp] lemma PolygonalLink.single_comp (P : Polygon ℝ E) (hP : P.IsSimple) (i : Fin 1) :
    (PolygonalLink.single P hP).comp i = P := rfl
end general
end QOU.MathlibExt.PL
