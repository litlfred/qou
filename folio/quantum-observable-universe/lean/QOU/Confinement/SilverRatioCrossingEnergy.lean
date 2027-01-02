/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import QOU.Confinement.silver_ratio_beta_decay_null

/-!
# The unit crossing energy is off the unit circle

`crossing_energy_one_not_on_unit_circle`: `E_×(q) = 1` with `q > 0` forces `|q| ≠ 1`. With
`q > 0`, `|q| = 1` means `q = 1`, and `E_×(1) = (1 − 1)/2 = 0 ≠ 1`. No square root of `2` and
no limit enters, so the statement is algebraic; it is moved out of
`QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` (strangler ratchet
`transcendental-per-theorem`), beside `crossingEnergy` of
`QOU.Confinement.silver_ratio_beta_decay_null`, in the same namespace.

-- Ref: [leitner2026] prop:neutron-qvalue-symbolic
-/

set_option autoImplicit false

namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- **The unit-crossing-energy point is not on the unit circle.** -/
theorem crossing_energy_one_not_on_unit_circle (q : ℝ) (hq : 0 < q)
    (h : crossingEnergy q = 1) : |q| ≠ 1 := by
  rw [abs_of_pos hq]
  rintro rfl
  unfold crossingEnergy heckeSkein at h
  norm_num at h

end QOU.ParticleInteractions.SilverRatioBetaDecayNull
