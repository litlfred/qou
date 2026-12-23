import QOU.Transcendental.MathlibExt.AveragedIntegralBound.ExistsCompactConvexUnion

/-!
# The integrals over averaged simplices are continuous for local convergence in mean, step 2 of 8: `exists_compact_convex_between`

The overview is in `QOU.Transcendental.MathlibExt.AveragedIntegralBound`.

Archimedean step: T3 `SmoothForms.exists_compact_convex_between`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory Filter
open scoped ContDiff Topology ENNReal NNReal

/-- A compact subset of a convex open set is contained in a compact convex subset. -/
theorem exists_compact_convex_between {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [ProperSpace E] {K U : Set E} (hK : IsCompact K) (hU : Convex ℝ U) (hUo : IsOpen U)
    (hKU : K ⊆ U) : ∃ C, IsCompact C ∧ Convex ℝ C ∧ K ⊆ C ∧ C ⊆ U := by
  refine hK.induction_on (p := fun s => ∃ C, IsCompact C ∧ Convex ℝ C ∧ s ⊆ C ∧ C ⊆ U)
    ⟨∅, isCompact_empty, convex_empty, Subset.rfl, empty_subset _⟩
    (fun s t h ⟨C, h₁, h₂, h₃, h₄⟩ => ⟨C, h₁, h₂, h.trans h₃, h₄⟩)
    (fun s t ⟨A, h₁, h₂, h₃, h₄⟩ ⟨B, k₁, k₂, k₃, k₄⟩ => ?_) fun x hx => ?_
  · obtain ⟨C, hC, hCc, h, hCU⟩ := exists_compact_convex_union hU h₁ k₁ h₂ k₂ h₄ k₄
    exact ⟨C, hC, hCc, (union_subset_union h₃ k₃).trans h, hCU⟩
  · obtain ⟨r, hr, h⟩ := Metric.nhds_basis_closedBall.mem_iff.1 (hUo.mem_nhds (hKU hx))
    exact ⟨_, mem_nhdsWithin_of_mem_nhds (Metric.closedBall_mem_nhds x hr), _,
      isCompact_closedBall x r, convex_closedBall x r, Subset.rfl, h⟩

end MathlibExt.SmoothForms
