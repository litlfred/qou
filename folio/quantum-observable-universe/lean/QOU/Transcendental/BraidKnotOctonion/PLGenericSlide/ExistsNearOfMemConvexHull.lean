import QOU.Transcendental.BraidKnotOctonion.PLGenericSlide.SegmentSubsetConvexHullTriple
import BraidKnotOctonion.PLVertexSlide
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Analysis.Normed.Module.Basic
import QOU.Core.PL.LinkPositions

/-!
# `PLGenericSlide`, step 3 of 6: `exists_near_of_mem_convexHull`

Split from `QOU.Transcendental.BraidKnotOctonion.PLGenericSlide` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 exists_near_of_mem_convexHull
-/

set_option autoImplicit false
namespace QOU.MathlibExt.PL
open Set
namespace Shape
variable {σ : Shape}
section Geometry
variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- A point of the triangle `{p, q, c}` is within `dist c q` of the side `[p, q]`. -/
lemma exists_near_of_mem_convexHull {p q c x : E} (hx : x ∈ convexHull ℝ {p, q, c}) :
    ∃ y ∈ segment ℝ p q, dist x y ≤ dist c q := by
  obtain ⟨α, β, γ, hα, hβ, hγ, hs, rfl⟩ := mem_convexHull_triple hx
  refine ⟨α • p + (β + γ) • q, ⟨α, β + γ, hα, by positivity, by linarith, rfl⟩, ?_⟩
  have e : α • p + β • q + γ • c - (α • p + (β + γ) • q) = γ • (c - q) := by
    simp only [smul_sub, add_smul]; abel
  rw [dist_eq_norm, e, norm_smul, Real.norm_of_nonneg hγ, ← dist_eq_norm]
  have hγ1 : γ ≤ 1 := by linarith
  calc γ * dist c q ≤ 1 * dist c q := mul_le_mul_of_nonneg_right hγ1 dist_nonneg
    _ = dist c q := one_mul _
end Geometry
end Shape
end QOU.MathlibExt.PL
