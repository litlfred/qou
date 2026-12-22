import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue.ReachesMoveAt
import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.EventuallyMoveConds

/-!
# `PLMoveVertexGlue`, step 10 of 11: `continuous_hybrid`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexGlue` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_hybrid
-/

set_option autoImplicit false


namespace QOU.MathlibExt.PL

open Set Fin.CommRing Topology
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {N : ℕ}

namespace PolygonalLink


section Hybrid

variable {X : Type*} [TopologicalSpace X] {x₀ : X}

omit [NormedSpace ℝ E] in
lemma continuous_hybrid {V : X → Fin (N + 3) → E} (hV : Continuous V) (k : ℕ) :
    Continuous (hybrid V x₀ k) := by
  refine continuous_pi fun i => ?_
  simp only [hybrid]
  split_ifs
  · exact (continuous_apply i).comp hV
  · exact continuous_const


end Hybrid
end PolygonalLink
end QOU.MathlibExt.PL
