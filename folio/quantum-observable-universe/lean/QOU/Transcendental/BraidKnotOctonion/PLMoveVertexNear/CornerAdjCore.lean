import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerAdjZero
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 4 of 12: `corner_adj_core`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_adj_core
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

/-- The last core edge meets `[a, v]` only at `a`. -/
lemma corner_adj_core (hP : (polyOf V).IsSimple) :
    segment ℝ (V (Fin.last N).castSucc.castSucc) (V (iA N)) ∩
      segment ℝ (V (iA N)) (V (Fin.last (N + 2))) = {V (iA N)} := by
  have := hP.adj (Fin.last N).castSucc.castSucc
  have e : (Fin.last N).succ.castSucc = iA N := by simp [iA]
  rwa [polyOf_next_core, polyOf_edge_core, e, polyOf_edge_iA] at this

end Corner
end QOU.MathlibExt.PL
