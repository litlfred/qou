import QOU.Transcendental.MathlibExt.KhesinClosed.OrbitNull.VolumeLipschitzImage

/-!
# An orbit almost never meets a given curve: `chart_null`

One step towards `orbit_meets_null`; see `OrbitNull.lean`.

Archimedean step: T2 chart_null
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [MeasurableSpace M] [BorelSpace M]
  {μ : ThreeForm I M} {ν : Measure M}

/-- A set that is null in a chart is null. -/
lemma chart_null (hν : IsVolumeMeasure μ ν) (x₀ : M) {C : Set E3} (hC : volume C = 0) :
    ν ((extChartAt I x₀).source ∩ extChartAt I x₀ ⁻¹' C) = 0 := by
  have ho : IsOpen (extChartAt I x₀).source := isOpen_extChartAt_source x₀
  have hm : AEMeasurable (extChartAt I x₀) (ν.restrict (extChartAt I x₀).source) :=
    (continuousOn_extChartAt x₀).aemeasurable ho.measurableSet
  have h1 : (ν.restrict (extChartAt I x₀).source).map (extChartAt I x₀) C = 0 := by
    rw [hν x₀]
    refine ((withDensity_absolutelyContinuous _ _).trans Measure.absolutelyContinuous_restrict) hC
  have h2 := le_antisymm ((Measure.le_map_apply hm C).trans h1.le) (zero_le _)
  rwa [Measure.restrict_apply' ho.measurableSet, inter_comm] at h2

end

end MathlibExt.KhesinClosed
