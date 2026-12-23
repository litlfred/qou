import Mathlib.Analysis.Convex.Join
import QOU.Transcendental.MathlibExt.AveragedDescent
import QOU.Transcendental.MathlibExt.ConeIntegralBound

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 1 of 8: `exists_compact_convex_union`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.exists_compact_convex_union`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology ENNReal NNReal

/-- The convex hull of the union of two compact convex sets is contained in a compact convex set. -/
theorem exists_compact_convex_union {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    {A B U : Set E} (hU : Convex ℝ U) (hA : IsCompact A) (hB : IsCompact B) (hAc : Convex ℝ A)
    (hBc : Convex ℝ B) (hAU : A ⊆ U) (hBU : B ⊆ U) :
    ∃ C, IsCompact C ∧ Convex ℝ C ∧ A ∪ B ⊆ C ∧ C ⊆ U := by
  rcases A.eq_empty_or_nonempty with rfl | hA₀
  · exact ⟨B, hB, hBc, by rw [empty_union], hBU⟩
  rcases B.eq_empty_or_nonempty with rfl | hB₀
  · exact ⟨A, hA, hAc, by rw [union_empty], hAU⟩
  refine ⟨convexHull ℝ (A ∪ B), ?_, convex_convexHull ℝ _, subset_convexHull ℝ _,
    convexHull_min (union_subset hAU hBU) hU⟩
  have h : convexHull ℝ (A ∪ B) =
      (fun z : (E × E) × ℝ => (1 - z.2) • z.1.1 + z.2 • z.1.2) '' ((A ×ˢ B) ×ˢ Icc 0 1) := by
    rw [hAc.convexHull_union hBc hA₀ hB₀]
    ext x
    rw [mem_convexJoin]
    constructor
    · rintro ⟨a, ha, b, hb, hx⟩
      rw [segment_eq_image] at hx
      obtain ⟨t, ht, rfl⟩ := hx
      exact ⟨((a, b), t), ⟨⟨ha, hb⟩, ht⟩, rfl⟩
    · rintro ⟨⟨⟨a, b⟩, t⟩, ⟨⟨ha, hb⟩, ht⟩, rfl⟩
      refine ⟨a, ha, b, hb, ?_⟩
      rw [segment_eq_image]
      exact ⟨t, ht, rfl⟩
  rw [h]
  exact ((hA.prod hB).prod isCompact_Icc).image (by fun_prop)

end MathlibExt.SmoothForms
