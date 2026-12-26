import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartChartPoint

/-!
# `LiWangRegulatorPeriods`, step 16 of 51: `dlog_mul`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 dlog_mul
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- `dlog` is additive. -/
theorem dlog_mul (y : X) (f g : HoloUnits X) : dlog y (f * g) = dlog y f + dlog y g := by
  unfold dlog
  have h : deriv (inChart y fun x => ((f * g).1 x : ℂ)) (chartPoint y) = _ := ((f.2 y).hasDerivAt.mul
      (g.2 y).hasDerivAt).deriv
  rw [h, inChart_chartPoint, inChart_chartPoint]
  have h1 := (f.1 y).ne_zero; have h2 := (g.1 y).ne_zero
  change _ / ((f.1 y : ℂ) * (g.1 y : ℂ)) = _
  field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
