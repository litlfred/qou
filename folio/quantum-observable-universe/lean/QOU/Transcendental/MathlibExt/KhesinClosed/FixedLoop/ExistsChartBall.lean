import QOU.Transcendental.MathlibExt.KhesinClosed.FixedLoop.ExistsChartSpeed

/-!
# The mean linking number of a family of loops with a fixed loop: `exists_chart_ball`

One step towards `link_fixed`; see `FixedLoop.lean`.

Archimedean step: T2 exists_chart_ball
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- Small balls lie in balls of small charts. -/
theorem exists_chart_ball [CompactSpace M] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {ε : ℝ} (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ (k : OpenPartialHomeomorph M R3) (ρ : ℝ),
      SmoothChart I k ∧ (∀ y ∈ Metric.ball x δ, y ∈ k.source ∧ nrm (k y) ≤ ρ) ∧
        k.source ⊆ Metric.ball x ε := by
  obtain ⟨δ, hδ, h⟩ := exists_chart_radius (I := I) (M := M) hI hε
  refine ⟨δ / 2, half_pos hδ, fun x => ?_⟩
  obtain ⟨k, hk, h1, h2⟩ := h x
  have h3 : Metric.closedBall x (δ / 2) ⊆ k.source :=
    (Metric.closedBall_subset_ball (half_lt_self hδ)).trans h1
  obtain ⟨ρ, hρ⟩ := (Metric.isClosed_closedBall.isCompact (s := Metric.closedBall x
    (δ / 2))).exists_bound_of_continuousOn (f := fun y => nrm (k y))
      (continuous_nrm.comp_continuousOn (k.continuousOn.mono h3))
  refine ⟨k, ρ, hk, fun y hy => ⟨h3 (Metric.ball_subset_closedBall hy), ?_⟩, h2⟩
  exact (le_abs_self _).trans (hρ y (Metric.ball_subset_closedBall hy))

end

end MathlibExt.KhesinClosed
