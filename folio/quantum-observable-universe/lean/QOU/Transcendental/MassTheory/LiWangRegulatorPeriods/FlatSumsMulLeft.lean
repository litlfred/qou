import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.DlogMul
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatSums
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.ConnFormSymb
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TransitionSymb

/-!
# `LiWangRegulatorPeriods`, step 23 of 51: `flatSums_mul_left`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T3 flatSums_mul_left
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Additivity in the first entry. -/
theorem flatSums_mul_left (f f' g : HoloUnits X) : symb (f * f') g - symb f g - symb f' g ∈ flatSums X := by
  refine ⟨fun _ _ => 1, fun y l l' _ _ => ?_, fun y L _ _ => ?_⟩
  · rw [(transition y l l').map_sub, toMul_sub, (transition y l l').map_sub, toMul_sub, transition_symb,
      transition_symb, transition_symb]
    change _ = _ * ((f.1 y * f'.1 y) ^ _ / _ / _)
    rw [mul_zpow, mul_div_cancel_left, div_self', mul_one]
  · refine (hasDerivAt_const (chartPoint y) ((1 : ℂˣ) : ℂ)).congr_deriv ?_
    rw [map_sub, map_sub, connForm_symb, connForm_symb, connForm_symb, dlog_mul]; ring

end QOU.MassTheory.LiWangRegulatorPeriods
