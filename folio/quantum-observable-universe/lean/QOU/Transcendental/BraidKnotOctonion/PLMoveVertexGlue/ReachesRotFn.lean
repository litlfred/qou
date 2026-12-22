import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.ReachesPolyOfUpdate
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 8 of 11: `reaches_rotFn`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reaches_rotFn
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}

namespace PolygonalLink


/-- Re-indexing a component, vertex-function form. -/
theorem reaches_rotFn (L : PolygonalLink ℝ E) (m : Fin L.k) (V : Fin (N + 3) → E)
    (hm : L.comp m = polyOf V) (c : Fin (N + 3)) : L.Reaches m (polyOf (rotFn V c)) := by
  have hm' : L.comp m = Polygon.ofList (List.ofFn V) (by simp) := by rw [hm, polyOf_eq_ofList]
  rw [polyOf_eq_ofList]
  exact (reaches_rotate L m _ _ hm' c.val).congr (ofFn_rotFn V c).symm


end PolygonalLink
end QOU.MathlibExt.PL
