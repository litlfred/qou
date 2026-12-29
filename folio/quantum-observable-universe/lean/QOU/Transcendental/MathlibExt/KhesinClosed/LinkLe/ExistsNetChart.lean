import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss

/-!
# A bound for the linking numbers of all loops of bounded speed: `exists_net_chart`

One step towards `link_le`; see `LinkLe.lean`.

Archimedean step: T1 a compact space has finite nets
-/

set_option autoImplicit false
universe u
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The swing of the curve `a` around the point `p`, if `p` is in the ball of the chart. -/
def swingAt {M : Type*} [TopologicalSpace M] (κ : OpenPartialHomeomorph M R3) (r : ℝ) (a : ℝ → M)
    (p : M) : ℝ≥0∞ := (chartCBall κ r).indicator (fun p => swing κ r a (κ p)) p

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]

/-- Small balls lie in balls of small charts inside the charts of the atlas. -/
theorem exists_net_chart (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    {ε : ℝ} (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ (k : OpenPartialHomeomorph M R3) (ρ : ℝ),
      SmoothChart I k ∧ (∃ x₀, InChart I k x₀) ∧ Metric.ball x δ ⊆ chartCBall k ρ ∧
        k.source ⊆ Metric.ball x ε := by
  have h1 := fun x : M => exists_inChart (hI x) (Metric.ball_mem_nhds x (half_pos hε))
  choose k hk hx hs hi using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := M))
    (fun x => (k x).open_source) fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  refine ⟨δ / 2, half_pos hδ, fun x => ?_⟩
  obtain ⟨y, hy⟩ := h2 x (mem_univ x)
  have h3 : Metric.closedBall x (δ / 2) ⊆ (k y).source :=
    (Metric.closedBall_subset_ball (half_lt_self hδ)).trans hy
  obtain ⟨ρ, hρ⟩ := (Metric.isClosed_closedBall.isCompact (s := Metric.closedBall x
    (δ / 2))).exists_bound_of_continuousOn (f := fun z => nrm (k y z))
      (continuous_nrm.comp_continuousOn ((k y).continuousOn.mono h3))
  refine ⟨k y, ρ, hk y, ⟨y, hi y⟩, fun z hz => ⟨h3 (Metric.ball_subset_closedBall hz),
    (le_abs_self _).trans (hρ z (Metric.ball_subset_closedBall hz))⟩,
      (hs y).trans (Metric.ball_subset_ball' ?_)⟩
  have h4 := Metric.mem_ball.1 (hs y (hy (Metric.mem_ball_self hδ)))
  rw [dist_comm] at h4
  linarith

end

end MathlibExt.KhesinClosed
