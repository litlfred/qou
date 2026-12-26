import QOU.Transcendental.BraidKnotOctonion.UnknotReal.PolygonalLinkDeltaEquivSingleDropCollinear
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 8 of 13: `PolygonalLink.deltaEquiv_single_rotateBy`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 PolygonalLink.deltaEquiv_single_rotateBy
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
section general
variable {E : Type*} [AddCommGroup E] [Module ℝ E]

theorem PolygonalLink.deltaEquiv_single_rotateBy (P : Polygon ℝ E) (hP : P.IsSimple) (r : ℕ) :
    DeltaEquiv (PolygonalLink.single P hP)
      (PolygonalLink.single (P.rotateBy r) (P.isSimple_rotateBy hP r)) :=
  Relation.EqvGen.rel _ _ (Move.relabel _ _ (Equiv.refl _) (fun _ => r) fun _ => rfl)
end general
end QOU.MathlibExt.PL
