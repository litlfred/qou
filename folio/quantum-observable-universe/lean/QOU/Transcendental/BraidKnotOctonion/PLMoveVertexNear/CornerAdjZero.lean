import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerAdj
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 3 of 12: `corner_adj_zero`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_adj_zero
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

/-- The closing edge meets the first core edge only at `V 0`. -/
lemma corner_adj_zero (hP : (polyOf V).IsSimple) :
    segment ℝ (V (Fin.last (N + 2))) (V 0) ∩ segment ℝ (V 0) (V 1) = {V 0} := by
  have := hP.adj (Fin.last (N + 2))
  rw [polyOf_next_last, polyOf_edge_last] at this
  have h0 := polyOf_edge_core V 0
  simp only [Fin.castSucc_zero, Fin.succ_zero_eq_one, Fin.castSucc_one] at h0
  rwa [h0] at this

end Corner
end QOU.MathlibExt.PL
