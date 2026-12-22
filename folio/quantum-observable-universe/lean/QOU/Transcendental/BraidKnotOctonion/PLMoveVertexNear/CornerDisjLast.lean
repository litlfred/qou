import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerDisjIA
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 6 of 12: `corner_disj_last`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_disj_last
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

lemma corner_disj_last (hP : (polyOf V).IsSimple) {k : Fin (N + 1)} (hk : k ≠ 0) :
    Disjoint (segment ℝ (V k.castSucc.castSucc) (V k.succ.castSucc))
      (segment ℝ (V (Fin.last (N + 2))) (V 0)) := by
  rw [← polyOf_edge_core, ← polyOf_edge_last]
  refine hP.disj (core_ne_last k) ?_ ?_
  · rw [polyOf_next_core]; simp [Fin.ext_iff]; omega
  · rw [polyOf_next_last]
    intro h; exact hk (Fin.ext (by have := congrArg Fin.val h; simpa using this))

end Corner
end QOU.MathlibExt.PL
