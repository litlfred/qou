import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TurnsSpec

/-!
# `LiWangRegulatorPeriods`, step 24 of 51: `log_mul_defect`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 log_mul_defect
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The logarithm of a product, up to a multiple of `2πi`. -/
theorem log_mul_defect {y : X} {l : HoloUnits X → ℂ} (h : IsLog y l) (g g' : HoloUnits X) :
    l (g * g') - l g - l g' = turns (l (g * g') - l g - l g') * (2 * Real.pi * I) := by
  refine turns_spec ?_
  have h1 := (g.1 y).ne_zero; have h2 := (g'.1 y).ne_zero
  rw [exp_sub, exp_sub, h, h, h]
  change ((g.1 y : ℂ) * (g'.1 y : ℂ)) / _ / _ = 1
  field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
