import QOU.Transcendental.MathlibExt.KhesinClosed.ManifoldFlow.IsChartFlowEventuallyEq

/-!
# The flow of a field near a point of a 3-manifold: `IsFieldOn.exists_chartFlow`

One step towards `exists_flow_box`; see `ManifoldFlow.lean`.

Archimedean step: T2 IsFieldOn.exists_chartFlow
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]

/-- The standing assumptions: a volume form, a field with a potential, no boundary points. -/
structure IsFieldOn (I : ModelWithCorners ℝ E3 H) {M : Type*} [TopologicalSpace M]
    [ChartedSpace H M] (μ : ThreeForm I M) (ξ : Field I M) : Prop where
  volume : IsVolumeForm μ
  smooth : SmoothField ∞ ξ
  potential : ∃ α, IsPotential μ ξ α
  interior : ∀ x : M, extChartAt I x x ∈ interior (range I)

variable {μ : ThreeForm I M} {ξ : Field I M}

lemma IsFieldOn.exists_chartFlow (h : IsFieldOn I μ ξ) (x₀ : M) :
    ∃ r Y K Ξ G w, IsChartFlow μ ξ x₀ r Y K Ξ G w := by
  obtain ⟨α, hα⟩ := h.potential
  obtain ⟨r, Y, K, Ξ, G, w, h1, h2, h3⟩ := exists_chart_flow h.volume h.smooth hα (h.interior x₀)
  exact ⟨r, Y, K, Ξ, G, w, h1, h2, h3⟩

end

end MathlibExt.KhesinClosed
