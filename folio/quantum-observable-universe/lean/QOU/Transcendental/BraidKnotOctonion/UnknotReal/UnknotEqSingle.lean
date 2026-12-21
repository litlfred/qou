import QOU.Transcendental.BraidKnotOctonion.UnknotReal.SingleDeltaEquivOfPath
import BraidKnotOctonion.Topology.PL.Unknot
import BraidKnotOctonion.Topology.PL.PieceInjective
import BraidKnotOctonion.PLCollinear
import BraidKnotOctonion.PLDropVertex
import QOU.Transcendental.BraidKnotOctonion.PLPerturb
import QOU.Transcendental.BraidKnotOctonion.PLPerturb.DeltaEquivOfPreconnected

/-!
# `UnknotReal`, step 11 of 13: `unknot_eq_single`

Split from `QOU.Transcendental.BraidKnotOctonion.UnknotReal` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 unknot_eq_single
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set

lemma unknot_eq_single : unknot = PolygonalLink.single (stdTriangle 0) (stdTriangle_isSimple 0) :=
  rfl
end QOU.MathlibExt.PL
