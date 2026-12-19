/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.HbarCarrier.GibbsHelmholtz.EnergyNormLog
import QOU.MassTheory.GibbsHelmholtzEnergyRing

/-!
# `GibbsHelmholtz`, step 3 of 4: `thermoEnergy_normLog_ne_carrier`

Split from `QOU.Transcendental.MassTheory.HbarCarrier.GibbsHelmholtz` so that each module carries
one archimedean step. The file's overview is in `GibbsHelmholtz.lean`. The cancellation is the
ring lemma `QOU.MassTheory.GibbsHelmholtzEnergyRing.eq_zero_of_neg_mul_eq_two`; the only real
step here is clearing the denominators `ħᵢ²`.

Archimedean step: T3 thermoEnergy_normLog_ne_carrier
-/

namespace QOU.Transcendental.MassTheory.HbarCarrier

/-- **The energy readout does not give `V/ħ²`.** If `U = V/ħ²` holds at two nonzero `ħ₁`, `ħ₂`
with `ħ₁² ≠ ħ₂²`, then `V = 0`. -/
theorem thermoEnergy_normLog_ne_carrier (V c : ℝ) {h₁ h₂ : ℝ} (h₁0 : h₁ ≠ 0) (h₂0 : h₂ ≠ 0)
    (hsq : h₁ ^ 2 ≠ h₂ ^ 2)
    (e₁ : thermoEnergy (normLog V c) h₁ = V / h₁ ^ 2)
    (e₂ : thermoEnergy (normLog V c) h₂ = V / h₂ ^ 2) : V = 0 := by
  rw [thermoEnergy_normLog V c h₁0] at e₁
  rw [thermoEnergy_normLog V c h₂0] at e₂
  have p1 : h₁ ^ 2 ≠ 0 := pow_ne_zero 2 h₁0
  have p2 : h₂ ^ 2 ≠ 0 := pow_ne_zero 2 h₂0
  have c₁ : -V * h₁ ^ 2 = V := by rw [e₁]; field_simp
  have c₂ : -V * h₂ ^ 2 = V := by rw [e₂]; field_simp
  exact QOU.MassTheory.GibbsHelmholtzEnergyRing.eq_zero_of_neg_mul_eq_two V _ _ hsq c₁ c₂

end QOU.Transcendental.MassTheory.HbarCarrier
