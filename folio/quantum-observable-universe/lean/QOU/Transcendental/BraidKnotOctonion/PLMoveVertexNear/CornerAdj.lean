import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 2 of 12: `corner_adj`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_adj
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

/-- The two edges at the moving vertex meet only there. -/
lemma corner_adj (hP : (polyOf V).IsSimple) :
    segment ℝ (V (iA N)) (V (Fin.last (N + 2))) ∩ segment ℝ (V (Fin.last (N + 2))) (V 0) =
      {V (Fin.last (N + 2))} := by
  have := hP.adj (iA N)
  rwa [polyOf_next_iA, polyOf_edge_iA, polyOf_edge_last] at this

end Corner
end QOU.MathlibExt.PL
