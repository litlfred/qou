import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 21 of 51: `transition_symb`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 transition_symb
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The transition of one symbol. -/
theorem transition_symb (y : X) (l l' : HoloUnits X → ℂ) (f g : HoloUnits X) :
    (transition y l l' (symb f g)).toMul = f.1 y ^ turns (l' g - l g) := by
  unfold transition; rw [FreeAbelianGroup.lift_apply_of]; rfl

end QOU.MassTheory.LiWangRegulatorPeriods
