/-
Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license.
-/
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Tactic.NormNum

/-!
# The Unit-Crossing-Energy Point Lies Off the Unit Circle

Algebraic companion to the `QOU.Confinement.silver_ratio_beta_decay_null` (`MathlibContrib`) shim:
moves `crossing_energy_one_not_on_unit_circle` out of
`QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal` (strangler ratchet
`transcendental-per-theorem`) without modifying the `MathlibContrib` shim.
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.ParticleInteractions.SilverRatioBetaDecayNull

/-- **The unit-crossing-energy point is not on the unit circle.** -/
theorem crossing_energy_one_not_on_unit_circle (q : ℝ) (hq : 0 < q)
    (h : crossingEnergy q = 1) : |q| ≠ 1 := by
  rw [abs_of_pos hq]
  rintro rfl
  unfold crossingEnergy heckeSkein at h
  norm_num at h

end QOU.ParticleInteractions.SilverRatioBetaDecayNull
