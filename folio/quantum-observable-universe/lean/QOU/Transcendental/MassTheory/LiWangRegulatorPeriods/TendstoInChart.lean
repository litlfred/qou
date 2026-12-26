import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 14 of 51: `tendsto_inChart`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 tendsto_inChart
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The inverse chart tends to `y`. -/
theorem tendsto_inChart (y : X) : Tendsto (fun w => (chartAt ℂ y).symm w) (𝓝 (chartPoint y)) (𝓝 y) := by
  have := (chartAt ℂ y).continuousAt_symm (mem_chart_target ℂ y)
  unfold ContinuousAt at this
  rwa [(chartAt ℂ y).left_inv (mem_chart_source ℂ y)] at this

end QOU.MassTheory.LiWangRegulatorPeriods
