import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.PathCarrierPath
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 3 of 11: `polyOf_eq_ofList`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 polyOf_eq_ofList
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}


lemma polyOf_eq_ofList (V : Fin (N + 3) → E) :
    polyOf V = Polygon.ofList (List.ofFn V) (by simp) :=
  (Polygon.ofList_ofFn (polyOf V)).symm


end QOU.MathlibExt.PL
