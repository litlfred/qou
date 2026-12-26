import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.SectionDefs

/-!
# `LiWangRegulatorPeriods`, step 20 of 51: `connForm_symb`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 connForm_symb
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The connection form of one symbol. -/
theorem connForm_symb (y : X) (l : HoloUnits X → ℂ) (f g : HoloUnits X) : connForm y l (symb f g) =
    l g * dlog y f / (2 * Real.pi * I) :=
  FreeAbelianGroup.lift_apply_of _ _

end QOU.MassTheory.LiWangRegulatorPeriods
