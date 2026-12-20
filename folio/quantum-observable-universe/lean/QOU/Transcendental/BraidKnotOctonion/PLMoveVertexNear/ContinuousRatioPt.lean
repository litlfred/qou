import QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear.CornerNotSameRay
import BraidKnotOctonion.PLMoveVertex
import QOU.Transcendental.BraidKnotOctonion.PLStability
import QOU.Core.PL.VertexFunction

/-!
# `PLMoveVertexNear`, step 10 of 12: `continuous_ratioPt`

Split from `QOU.Transcendental.BraidKnotOctonion.PLMoveVertexNear` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuous_ratioPt
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set Filter Topology
section Near
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {X : Type*} [TopologicalSpace X] {x₀ : X}

lemma continuous_ratioPt (r : ℝ) {f g : X → E} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun x => ratioPt r (f x) (g x) := by
  simp only [ratioPt]; fun_prop

/-- The edges `[V k, V (k+1)]`, `k ≤ N`, of the path from `b = V 0` to `a = V (N + 1)`. -/
def coreSet {N : ℕ} (V : Fin (N + 3) → E) : Set E :=
  ⋃ k : Fin (N + 1), segment ℝ (V k.castSucc.castSucc) (V k.succ.castSucc)

end Near
end QOU.MathlibExt.PL
