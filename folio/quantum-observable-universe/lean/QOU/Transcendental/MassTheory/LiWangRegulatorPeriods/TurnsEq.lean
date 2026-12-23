import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TwoPiINe

/-!
# `LiWangRegulatorPeriods`, step 17 of 51: `turns_eq`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 turns_eq
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The integer `a/2πi`, from an equation. -/
theorem turns_eq {a : ℂ} {n : ℤ} (h : a = n * (2 * Real.pi * I)) : turns a = n := by
  rw [turns, h, mul_div_cancel_right₀ _ two_pi_I_ne, intCast_re, round_intCast]

end QOU.MassTheory.LiWangRegulatorPeriods
