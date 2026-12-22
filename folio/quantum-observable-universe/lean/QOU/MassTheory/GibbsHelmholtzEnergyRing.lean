/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination

/-!
# Gibbs–Helmholtz energy readout: the ring step

Ring-first core of `QOU.Transcendental.MassTheory.HbarCarrier.thermoEnergy_normLog_ne_carrier`.
With the denominators cleared, the statement "the energy `−V` equals `V/ħ²` at two different
`ħ²`" reads `−V·s₁ = V`, `−V·s₂ = V` with `s₁ ≠ s₂` (`sᵢ = ħᵢ²`), and over any commutative ring
without zero divisors this forces `V = 0`. No analysis enters; the archimedean step (the
derivative of `V/ħ + c`) stays in `QOU/Transcendental/`.
-/

namespace QOU.MassTheory.GibbsHelmholtzEnergyRing

variable {R : Type*} [CommRing R] [NoZeroDivisors R]

/-- If `−V·s₁ = V` and `−V·s₂ = V` with `s₁ ≠ s₂`, then `V = 0`. -/
theorem eq_zero_of_neg_mul_eq_two (V s₁ s₂ : R) (hs : s₁ ≠ s₂)
    (e₁ : -V * s₁ = V) (e₂ : -V * s₂ = V) : V = 0 := by
  have h : V * (s₂ - s₁) = 0 := by linear_combination e₁ - e₂
  rcases mul_eq_zero.mp h with h | h
  · exact h
  · exact absurd (sub_eq_zero.mp h).symm hs

end QOU.MassTheory.GibbsHelmholtzEnergyRing
