import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsSpec

/-!
# `LiWangRegulatorPeriods`, step 22 of 51: `turns_diff`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 turns_diff
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- Two logarithms of one unit differ by a multiple of `2πi`. -/
theorem turns_diff {y : X} {l l' : HoloUnits X → ℂ} (h : IsLog y l) (h' : IsLog y l') (g : HoloUnits X) :
    l' g - l g = turns (l' g - l g) * (2 * Real.pi * I) := by
  refine turns_spec ?_
  rw [exp_sub, h' g, h g, div_self (g.1 y).ne_zero]

end QOU.MassTheory.LiWangRegulatorPeriods
