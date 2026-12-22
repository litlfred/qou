import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerAdjCore
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 5 of 12: `corner_disj_iA`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_disj_iA
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

lemma corner_disj_iA (hP : (polyOf V).IsSimple) {k : Fin (N + 1)} (hk : k ≠ Fin.last N) :
    Disjoint (segment ℝ (V k.castSucc.castSucc) (V k.succ.castSucc))
      (segment ℝ (V (iA N)) (V (Fin.last (N + 2)))) := by
  rw [← polyOf_edge_core, ← polyOf_edge_iA]
  refine hP.disj (core_ne_iA k) ?_ ?_
  · rw [polyOf_next_core]
    simp [iA, Fin.ext_iff]
    intro h; exact hk (Fin.ext (by simp; omega))
  · rw [polyOf_next_iA]; exact core_ne_last k

end Corner
end QOU.MathlibExt.PL
