import QOU.Transcendental.BraidKnotOctonion.PLGenericSlide.ExistsNearOfMemConvexHull
import BraidKnotOctonion.PLVertexSlide
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Basic
import QOU.Core.PL.LinkPositions

/-!
# `PLGenericSlide`, step 4 of 6: `sub_mem_of_mem_segment`

Split from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 sub_mem_of_mem_segment
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
namespace Shape
variable {σ : Shape}
section Geometry
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A point of a segment, seen from a base point `o`, is in any submodule containing both
endpoints seen from `o`. -/
lemma sub_mem_of_mem_segment {S : Submodule ℝ E} {p q x o : E} (hx : x ∈ segment ℝ p q)
    (hp : p - o ∈ S) (hq : q - o ∈ S) : x - o ∈ S := by
  obtain ⟨a, b, -, -, hab, rfl⟩ := hx
  have : a • p + b • q - o = a • (p - o) + b • (q - o) := by
    have : a = 1 - b := by linarith
    subst this
    simp only [smul_sub, sub_smul, one_smul]; abel
  rw [this]
  exact S.add_mem (S.smul_mem _ hp) (S.smul_mem _ hq)
end Geometry
end Shape
end QOU.MathlibExt.PL
