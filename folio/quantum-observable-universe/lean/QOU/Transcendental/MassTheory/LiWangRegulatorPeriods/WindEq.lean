import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.TwoPiINe

/-!
# `LiWangRegulatorPeriods`, step 5 of 51: `wind_eq`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 wind_eq
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open QOU.MathlibExt

/-- The winding, from an equation. -/
theorem wind_eq {z b : ℂ} {n : ℤ} (h : b = log (1 - z) + n * (2 * Real.pi * I)) : wind z b = n := by
  rw [wind, h, add_sub_cancel_left, mul_div_cancel_right₀ _ two_pi_I_ne, intCast_re, round_intCast]

end QOU.MassTheory.LiWangRegulatorPeriods
