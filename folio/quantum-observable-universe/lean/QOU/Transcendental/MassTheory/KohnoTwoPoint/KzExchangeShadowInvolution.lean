import QOU.Transcendental.MassTheory.KohnoTwoPoint.KzExchangeZero

/-!
# `KohnoTwoPoint`, step 5 of 5: `kzExchange_shadow_involution`

Split from `QOU.Transcendental.MassTheory.KohnoTwoPoint` so that each module carries one archimedean step.
The file's overview is in `KohnoTwoPoint.lean`. Statement and proof unchanged.

Archimedean step: T3 kzExchange_shadow_involution
-/

open Set
namespace QOU.Mass.KohnoTwoPoint
section Analysis

/-- The shadow involution of `QOU.Mass.HeckeMonodromy` for the two-point KZ exchange:
at `q = 1` the exchange squares to the identity. -/
theorem kzExchange_shadow_involution : kzExchange 0 * kzExchange 0 = 1 := by
  rw [kzExchange_zero, flip_mul_flip]

end Analysis
end QOU.Mass.KohnoTwoPoint
