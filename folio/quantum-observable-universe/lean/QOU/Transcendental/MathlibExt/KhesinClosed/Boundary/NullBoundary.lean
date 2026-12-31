import QOU.Transcendental.MathlibExt.KhesinClosed.Boundary.InteriorChart
import Mathlib.Analysis.Convex.Measure

/-!
# The boundary of a compact manifold has measure zero

Let `ν` be the measure of a volume form. A chart sends a boundary point into the frontier of the
model's range (`isInteriorPoint_of_chart`), the range is convex, and the frontier of a convex set
is Lebesgue-null. So the boundary meets every chart in a null set, and finitely many charts cover
a compact manifold (`measure_boundary_eq_zero`).

Archimedean step: T2 Lebesgue measure of a convex frontier
-/

set_option autoImplicit false
open Set Filter Topology MeasureTheory
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I 1 M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}

/-- A chart sends the boundary points of its source into the frontier of the range. -/
lemma chart_mem_frontier {x₀ y : M} (hy : y ∈ (extChartAt I x₀).source)
    (hb : extChartAt I y y ∉ interior (range I)) : extChartAt I x₀ y ∈ frontier (range I) :=
  ⟨subset_closure (extChartAt_target_subset_range x₀ ((extChartAt I x₀).map_source hy)),
    fun h => hb (isInteriorPoint_of_chart hy h)⟩

/-- The boundary meets each chart in a null set. -/
lemma measure_chart_boundary (hν : IsVolumeMeasure μ ν) (x₀ : M) :
    ν ((extChartAt I x₀).source ∩ {y | extChartAt I y y ∉ interior (range I)}) = 0 := by
  set e := extChartAt I x₀
  have hS : MeasurableSet e.source := (isOpen_extChartAt_source x₀).measurableSet
  have hF : MeasurableSet (frontier (range I)) := isClosed_frontier.measurableSet
  have hem : AEMeasurable e (ν.restrict e.source) :=
    (continuousOn_extChartAt x₀).aemeasurable hS
  refine measure_mono_null (t := e.source ∩ e ⁻¹' frontier (range I))
    (fun y hy => ⟨hy.1, chart_mem_frontier hy.1 hy.2⟩) ?_
  have h1 : ν (e.source ∩ e ⁻¹' frontier (range I)) =
      ((ν.restrict e.source).map e) (frontier (range I)) := by
    rw [Measure.map_apply_of_aemeasurable hem hF, Measure.restrict_apply' hS, inter_comm]
  rw [h1, hν x₀, withDensity_apply _ hF]
  refine setLIntegral_measure_zero _ _ ?_
  rw [Measure.restrict_apply hF]
  exact measure_mono_null inter_subset_left (I.convex_range.addHaar_frontier volume)

/-- **The boundary of a compact manifold has measure zero.** -/
theorem measure_boundary_eq_zero [CompactSpace M] (hν : IsVolumeMeasure μ ν) :
    ν {y : M | extChartAt I y y ∉ interior (range I)} = 0 := by
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun x : M => (extChartAt I x).source)
    (fun x => isOpen_extChartAt_source x) (fun y _ => mem_iUnion.2 ⟨y, mem_extChartAt_source y⟩)
  refine measure_mono_null (t := ⋃ x ∈ s, (extChartAt I x).source ∩
    {y | extChartAt I y y ∉ interior (range I)}) (fun y hy => ?_) ?_
  · obtain ⟨x, hx, hyx⟩ := mem_iUnion₂.1 (hs (mem_univ y))
    exact mem_iUnion₂.2 ⟨x, hx, hyx, hy⟩
  · exact (measure_biUnion_null_iff s.countable_toSet).2 fun x _ => measure_chart_boundary hν x

end MathlibExt.KhesinClosed
