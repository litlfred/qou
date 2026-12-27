import QOU.Transcendental.MathlibExt.KhesinClosed.LinkLe.ExistsNetChart
import QOU.Transcendental.MathlibExt.KhesinClosed.EdgePieces.ExistsChartRadius
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorOpen

/-!
# Chart radii on a compact set of interior points

The versions of `exists_chart_radius`, `exists_chart_ball` and `exists_net_chart` for balls
centred in a compact set `K` of interior points of a manifold with boundary (`_on`). The closed
versions need every point of a compact manifold to be interior. The proofs are the same, with the
Lebesgue number lemma applied to `K` instead of the whole manifold.

Archimedean step: T0 Lebesgue number of a cover
-/

set_option autoImplicit false
open Set Filter Topology
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  {K : Set M}

omit [IsManifold I ∞ M] in
/-- A closed ball of radius at most `r`, centred in `K`, is compact when the `r`-thickening is. -/
lemma isCompact_closedBall_of_le {r : ℝ} (hr : IsCompact (Metric.cthickening r K)) {x : M}
    (hx : x ∈ K) {d : ℝ} (hd : d ≤ r) : IsCompact (Metric.closedBall x d) :=
  hr.of_isClosed_subset Metric.isClosed_closedBall
    ((Metric.closedBall_subset_cthickening hx d).trans (Metric.cthickening_mono hd K))

/-- Small balls centred in `K` lie in small charts. -/
theorem exists_chart_radius_on (hK : IsCompact K) (hKi : K ⊆ interiorPoints I M) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ K, ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧
      Metric.ball x δ ⊆ k.source ∧ k.source ⊆ Metric.ball x ε := by
  have h1 : ∀ x : K, ∃ k : OpenPartialHomeomorph M R3, SmoothChart I k ∧ (x : M) ∈ k.source ∧
      k.source ⊆ Metric.ball (x : M) (ε / 2) := fun x =>
    exists_smoothChart (hKi x.2) (Metric.ball_mem_nhds _ (by linarith))
  choose k hk hx hs using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric hK
    (fun x => (k x).open_source) fun x hx' => mem_iUnion.2 ⟨⟨x, hx'⟩, hx ⟨x, hx'⟩⟩
  refine ⟨δ, hδ, fun x hx' => ?_⟩
  obtain ⟨y, hy⟩ := h2 x hx'
  refine ⟨k y, hk y, hy, fun z hz => ?_⟩
  have h3 := hs y hz
  have h4 := hs y (hy (Metric.mem_ball_self hδ))
  rw [Metric.mem_ball] at h3 h4 ⊢
  rw [dist_comm] at h4
  linarith [dist_triangle z (y : M) x]

/-- Small balls centred in `K` lie in balls of small charts. -/
theorem exists_chart_ball_on (hK : IsCompact K) (hKi : K ⊆ interiorPoints I M) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ K, ∃ (k : OpenPartialHomeomorph M R3) (ρ : ℝ),
      SmoothChart I k ∧ (∀ y ∈ Metric.ball x δ, y ∈ k.source ∧ nrm (k y) ≤ ρ) ∧
        k.source ⊆ Metric.ball x ε := by
  haveI := Manifold.locallyCompact_of_finiteDimensional (M := M) I
  obtain ⟨r, hr, hrc⟩ := hK.exists_isCompact_cthickening
  obtain ⟨δ₀, hδ₀, h⟩ := exists_chart_radius_on hK hKi hε
  set δ := min δ₀ r
  have hδ : 0 < δ := lt_min hδ₀ hr
  refine ⟨δ / 2, half_pos hδ, fun x hx => ?_⟩
  obtain ⟨k, hk, h1, h2⟩ := h x hx
  have h3 : Metric.closedBall x (δ / 2) ⊆ k.source :=
    (Metric.closedBall_subset_ball ((half_lt_self hδ).trans_le (min_le_left _ _))).trans h1
  obtain ⟨ρ, hρ⟩ := (isCompact_closedBall_of_le hrc hx (d := δ / 2)
    ((half_le_self hδ.le).trans (min_le_right _ _))).exists_bound_of_continuousOn
      (f := fun y => nrm (k y))
      (continuous_nrm.comp_continuousOn (k.continuousOn.mono h3))
  refine ⟨k, ρ, hk, fun y hy => ⟨h3 (Metric.ball_subset_closedBall hy), ?_⟩, h2⟩
  exact (le_abs_self _).trans (hρ y (Metric.ball_subset_closedBall hy))

/-- Small balls centred in `K` lie in balls of small charts inside the charts of the atlas. -/
theorem exists_net_chart_on (hK : IsCompact K) (hKi : K ⊆ interiorPoints I M) {ε : ℝ}
    (hε : 0 < ε) : ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ K, ∃ (k : OpenPartialHomeomorph M R3) (ρ : ℝ),
      SmoothChart I k ∧ (∃ x₀, InChart I k x₀) ∧ Metric.ball x δ ⊆ chartCBall k ρ ∧
        k.source ⊆ Metric.ball x ε := by
  haveI := Manifold.locallyCompact_of_finiteDimensional (M := M) I
  obtain ⟨r, hr, hrc⟩ := hK.exists_isCompact_cthickening
  have h1 := fun x : K => exists_inChart (hKi x.2) (Metric.ball_mem_nhds (x : M) (half_pos hε))
  choose k hk hx hs hi using h1
  obtain ⟨δ₀, hδ₀, h2⟩ := lebesgue_number_lemma_of_metric hK
    (fun x => (k x).open_source) fun x hx' => mem_iUnion.2 ⟨⟨x, hx'⟩, hx ⟨x, hx'⟩⟩
  set δ := min δ₀ r
  have hδ : 0 < δ := lt_min hδ₀ hr
  refine ⟨δ / 2, half_pos hδ, fun x hx' => ?_⟩
  obtain ⟨y, hy⟩ := h2 x hx'
  have h3 : Metric.closedBall x (δ / 2) ⊆ (k y).source :=
    (Metric.closedBall_subset_ball ((half_lt_self hδ).trans_le (min_le_left _ _))).trans hy
  obtain ⟨ρ, hρ⟩ := (isCompact_closedBall_of_le hrc hx' (d := δ / 2)
    ((half_le_self hδ.le).trans (min_le_right _ _))).exists_bound_of_continuousOn
      (f := fun z => nrm (k y z))
      (continuous_nrm.comp_continuousOn ((k y).continuousOn.mono h3))
  refine ⟨k y, ρ, hk y, ⟨y, hi y⟩, fun z hz => ⟨h3 (Metric.ball_subset_closedBall hz),
    (le_abs_self _).trans (hρ z (Metric.ball_subset_closedBall hz))⟩,
      (hs y).trans (Metric.ball_subset_ball' ?_)⟩
  have h4 := Metric.mem_ball.1 (hs y (hy (Metric.mem_ball_self hδ₀)))
  rw [dist_comm] at h4
  linarith [min_le_left δ₀ r]

end MathlibExt.KhesinClosed
