import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.ReachesRotFn
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 9 of 11: `reaches_moveAt`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 reaches_moveAt
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}

namespace PolygonalLink


/-- **Moving vertex `k` of a component.** Re-index so that `k` is last, move it, re-index back.
The conditions are those of `reaches_polyOf_update` for the re-indexed vertex function. -/
theorem reaches_moveAt (L : PolygonalLink ℝ E) (m : Fin L.k) (V : Fin (N + 3) → E)
    (hm : L.comp m = polyOf V) (k : Fin (N + 3)) {w p q : E}
    (hc : MoveConds (coreSet (rotFn V (k + 1)) ∪ L.rest m) (rotFn V (k + 1) (iA N))
      (rotFn V (k + 1) 0) (rotFn V (k + 1) (Fin.last (N + 2))) w p q) :
    L.Reaches m (polyOf (Function.update V k w)) := by
  refine (reaches_rotFn L m V hm (k + 1)).trans' fun L1 m1 h1 r1 => ?_
  refine (reaches_polyOf_update L1 m1 _ h1 (r1 ▸ hc)).trans' fun L2 m2 h2 _ => ?_
  rw [update_rotFn] at h2
  have := reaches_rotFn L2 m2 _ h2 (-(k + 1))
  rwa [rotFn_rotFn_neg] at this


end PolygonalLink
end QOU.MathlibExt.PL
