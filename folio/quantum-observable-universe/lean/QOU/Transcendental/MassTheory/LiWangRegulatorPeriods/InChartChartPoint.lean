import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 13 of 51: `inChart_chartPoint`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 inChart_chartPoint
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The value at the centre of the chart. -/
theorem inChart_chartPoint {E : Type*} (y : X) (f : X → E) : inChart y f (chartPoint y) = f y := by
  unfold inChart chartPoint; rw [(chartAt ℂ y).left_inv (mem_chart_source ℂ y)]

end QOU.MassTheory.LiWangRegulatorPeriods
