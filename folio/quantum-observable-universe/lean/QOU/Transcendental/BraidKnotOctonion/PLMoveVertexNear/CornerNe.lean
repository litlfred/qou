import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerVNotMemCore
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 8 of 12: `corner_ne`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 corner_ne
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Corner
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ} (V : Fin (N + 3) → E)
variable {V}

lemma corner_ne (hP : (polyOf V).IsSimple) {i j : Fin (N + 3)} (h : i ≠ j) : V i ≠ V j :=
  fun e => h (hP.1 e)

end Corner
end QOU.MathlibExt.PL
