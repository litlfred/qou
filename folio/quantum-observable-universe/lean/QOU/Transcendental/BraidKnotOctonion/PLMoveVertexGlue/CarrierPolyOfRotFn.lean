import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.IsSimplePolyOfRotFn
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 6 of 11: `carrier_polyOf_rotFn`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 carrier_polyOf_rotFn
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}


lemma carrier_polyOf_rotFn (V : Fin (N + 3) → E) (c : Fin (N + 3)) :
    (polyOf (rotFn V c)).carrier = (polyOf V).carrier := by
  rw [polyOf_rotFn, Polygon.carrier_rotateBy]

namespace PolygonalLink


end PolygonalLink
end QOU.MathlibExt.PL
