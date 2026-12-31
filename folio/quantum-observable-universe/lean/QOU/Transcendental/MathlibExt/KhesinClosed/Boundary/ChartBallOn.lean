import QOU.Transcendental.MathlibExt.KhesinClosed.ChartSign.ExistsInChart
import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorOpen

/-!
# A uniform chart radius on a compact set of interior points

`exists_inChart_ball_on`: for a compact set `K` of interior points of a manifold with boundary,
there is one radius `δ` such that every ball of radius `δ` centred in `K` lies in a full chart.
This replaces `exists_inChart_ball`, which needs every point of a compact manifold to be interior,
for orbits that stay inside `K`.

Archimedean step: T0 Lebesgue number of a cover
-/

set_option autoImplicit false
open Set Filter Topology
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- **One chart radius for a compact set of interior points.** -/
theorem exists_inChart_ball_on {K : Set M} (hK : IsCompact K)
    (hKi : K ⊆ interiorPoints I M) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ K, ∃ (k : OpenPartialHomeomorph M R3) (x₀ : M), SmoothChart I k ∧
      InChart I k x₀ ∧ Metric.ball x δ ⊆ k.source := by
  have h1 := fun x : K => exists_inChart (I := I) (hKi x.2) (univ_mem (α := M))
  choose k hk hx _ hi using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric hK
    (fun x => (k x).open_source) fun x hx' => mem_iUnion.2 ⟨⟨x, hx'⟩, hx ⟨x, hx'⟩⟩
  refine ⟨δ, hδ, fun x hx' => ?_⟩
  obtain ⟨y, hy⟩ := h2 x hx'
  exact ⟨k y, y, hk y, hi y, hy⟩

end MathlibExt.KhesinClosed
