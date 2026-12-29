import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.Symbol
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# `LiWangRegulatorPeriods`, Proposition 3.2 on the surface: `continuousAt_of_inChart`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 continuousAt_of_inChart
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Set

/-- a function continuous in the chart at `y` is continuous at `y` -/
theorem continuousAt_of_inChart {M : Type*} [TopologicalSpace M] [ChartedSpace ℂ M] {F : M → ℂ} {y : M}
    (h : ContinuousAt (inChart y F) (chartPoint y)) : ContinuousAt F y := by
  have hc : ContinuousAt (inChart y F ∘ chartAt ℂ y) y :=
    ContinuousAt.comp (f := chartAt ℂ y) h ((chartAt ℂ y).continuousAt (mem_chart_source ℂ y))
  refine hc.congr ?_
  filter_upwards [(chartAt ℂ y).open_source.mem_nhds (mem_chart_source ℂ y)] with z hz
  simp only [Function.comp_apply, inChart]; rw [(chartAt ℂ y).left_inv hz]

end QOU.MassTheory.LiWangRegulatorPeriods
