import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.McrossConst

/-!
# Pieces of a curve and their crossings: `exists_chart_radius`

One step towards `exists_edges`; see `EdgePieces.lean`.

Archimedean step: T2 exists_chart_radius
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section edges

variable {M : Type*} [MetricSpace M] [CompactSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- Small balls lie in small charts. -/
theorem exists_chart_radius (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧
      Metric.ball x δ ⊆ k.source ∧ k.source ⊆ Metric.ball x ε := by
  have h1 : ∀ x : M, ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧ x ∈ k.source ∧
      k.source ⊆ Metric.ball x (ε / 2) := fun x =>
    exists_smoothChart (hI x) (Metric.ball_mem_nhds x (by linarith))
  choose k hk hx hs using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := M))
    (fun x => (k x).open_source) fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨y, hy⟩ := h2 x (mem_univ x)
  refine ⟨k y, hk y, hy, fun z hz => ?_⟩
  have h3 := hs y hz
  have h4 := hs y (hy (Metric.mem_ball_self hδ))
  rw [Metric.mem_ball] at h3 h4 ⊢
  rw [dist_comm] at h4
  linarith [dist_triangle z y x]

end edges

end MathlibExt.KhesinClosed
