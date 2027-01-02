/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.Confinement.SilverRatioBetaDecayNullReal.TendstoVolTermAtTop
import QOU.Confinement.silver_ratio_beta_decay_null
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecificLimits.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Archimedean `Real.sqrt 2` & `q → ∞` Volume-Term Companion for `SilverRatioBetaDecayNull`

Specializes the algebraic silver-ratio theorems of `QOU.Confinement.silver_ratio_beta_decay_null`
to `Real.sqrt 2` and proves the `q → ∞` limit `volTerm V q → V` (`epic qou-dk7p`).

-- Ref: [leitner2026] prop:neutron-qvalue-symbolic
-- Ref: [wenzl1988] doi:10.1007/BF01404457
-- Ref: [hoefsmit1974]

This file is split into a chain under `SilverRatioBetaDecayNullReal/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; it is the chain end.
Names and namespaces are unchanged.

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
