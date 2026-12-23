import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartChartPoint
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TendstoInChart

/-!
# `LiWangRegulatorPeriods`, step 15 of 51: `inChart_continuousAt`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 inChart_continuousAt
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Continuity, read in the chart. -/
theorem inChart_continuousAt {f : X → ℂ} {y : X} (h : ContinuousAt f y) : ContinuousAt (inChart y f)
    (chartPoint y) := by
  unfold ContinuousAt; rw [inChart_chartPoint]; exact h.tendsto.comp (tendsto_inChart y)

end QOU.MassTheory.LiWangRegulatorPeriods
