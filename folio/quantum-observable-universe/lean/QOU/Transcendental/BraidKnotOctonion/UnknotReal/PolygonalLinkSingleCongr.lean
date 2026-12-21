import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkEqSingle
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 4 of 13: `PolygonalLink.single_congr`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.single_congr
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

lemma PolygonalLink.single_congr {P Q : Polygon ℝ E} (h : P = Q) (hP : P.IsSimple)
    (hQ : Q.IsSimple) : PolygonalLink.single P hP = PolygonalLink.single Q hQ := by
  subst h; rfl
end general
end QOU.MathlibExt.PL
