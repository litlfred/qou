import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.PolyOfEqOfList
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 4 of 11: `polyOf_rotFn`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 polyOf_rotFn
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}


lemma polyOf_rotFn (V : Fin (N + 3) → E) (c : Fin (N + 3)) :
    polyOf (rotFn V c) = (polyOf V).rotateBy c.val := by
  rw [polyOf_eq_ofList, polyOf_eq_ofList, Polygon.ofList_rotateBy]
  exact Polygon.ofList_congr _ (ofFn_rotFn V c)


end QOU.MathlibExt.PL
