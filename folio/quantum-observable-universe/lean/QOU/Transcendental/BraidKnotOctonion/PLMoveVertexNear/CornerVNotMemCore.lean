import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerDisjLast
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 7 of 12: `corner_v_notMem_core`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_v_notMem_core
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

lemma corner_v_notMem_core (hP : (polyOf V).IsSimple) (k : Fin (N + 1)) :
    V (Fin.last (N + 2)) ∉ segment ℝ (V k.castSucc.castSucc) (V k.succ.castSucc) := by
  rw [← polyOf_edge_core]
  intro h
  rcases hP.eq_or_next_eq_of_v_mem_edge (P := polyOf V) h with h | h
  · exact core_ne_last k h
  · rw [polyOf_next_core] at h; simp [Fin.ext_iff] at h; omega

end Corner
end QOU.MathlibExt.PL
