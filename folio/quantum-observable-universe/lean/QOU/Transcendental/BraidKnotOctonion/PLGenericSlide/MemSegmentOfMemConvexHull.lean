import QOU.Transcendental.BraidKnotOctonion.PLGenericSlide.SubMemOfMemSegment
import BraidKnotOctonion.PLVertexSlide
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Basic
import QOU.Core.PL.LinkPositions

/-!
# `PLGenericSlide`, step 5 of 6: `mem_segment_of_mem_convexHull`

Split from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mem_segment_of_mem_convexHull
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
namespace Shape
variable {σ : Shape}
section Geometry
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **The algebraic clearance step.** If `x` is in the triangle `{p, q, c}`, `x - p` and
`q - p` lie in a submodule `S`, and `c - p` does not, then `x` is on the side `[p, q]`. -/
lemma mem_segment_of_mem_convexHull {S : Submodule ℝ E} {p q c x : E}
    (hx : x ∈ convexHull ℝ {p, q, c}) (hxs : x - p ∈ S) (hq : q - p ∈ S) (hc : c - p ∉ S) :
    x ∈ segment ℝ p q := by
  obtain ⟨α, β, γ, hα, hβ, hγ, hs, rfl⟩ := mem_convexHull_triple hx
  have e : γ • (c - p) = (α • p + β • q + γ • c - p) - β • (q - p) := by
    have : α = 1 - β - γ := by linarith
    subst this
    simp only [smul_sub, sub_smul, one_smul]; abel
  have hγ0 : γ = 0 := eq_zero_of_smul_mem hc (by rw [e]; exact S.sub_mem hxs (S.smul_mem _ hq))
  subst hγ0
  exact ⟨α, β, hα, hβ, by linarith, by simp⟩
end Geometry
end Shape
end QOU.MathlibExt.PL
