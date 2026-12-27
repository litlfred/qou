import QOU.Transcendental.MathlibExt.KhesinClosed.CellMean
import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral
import QOU.Transcendental.MathlibExt.KhesinClosed.ErrorMean

/-!
# The mean linking number of the unit loops is the helicity: `exists_inChart_ball`

One step towards `mean_eq_helicity`; see `MeanHelicity.lean`.

Archimedean step: T2 exists_inChart_ball
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [CompactSpace M]

/-- Small balls lie in small charts inside the charts of the atlas. -/
theorem exists_inChart_ball (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x : M, ∃ (k : OpenPartialHomeomorph M R3) (x₀ : M), SmoothChart I k ∧
      InChart I k x₀ ∧ Metric.ball x δ ⊆ k.source := by
  have h1 := fun x : M => exists_inChart (hI x) (univ_mem (α := M))
  choose k hk hx _ hi using h1
  obtain ⟨δ, hδ, h2⟩ := lebesgue_number_lemma_of_metric (isCompact_univ (X := M))
    (fun x => (k x).open_source) fun x _ => mem_iUnion.2 ⟨x, hx x⟩
  refine ⟨δ, hδ, fun x => ?_⟩
  obtain ⟨y, hy⟩ := h2 x (mem_univ x)
  exact ⟨k y, y, hk y, hi y, hy⟩

end

end MathlibExt.KhesinClosed
