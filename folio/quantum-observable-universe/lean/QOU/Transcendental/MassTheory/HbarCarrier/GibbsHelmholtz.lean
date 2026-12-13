/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.HbarCarrier.HasDerivNormLog

/-!
# The ħ-derivative readout is the Gibbs–Helmholtz quantity `U/ħ²`

With ħ in the role of temperature (Euclidean path integral), a log-amplitude `L(ħ) = −F/ħ` has the
thermodynamic energy `U = ħ² · L'(ħ)` (Gibbs–Helmholtz, `∂_T (F/T) = −U/T²`). The corpus readout
`hbarReading L ħ = −L'(ħ)` is therefore `−U/ħ²`, not `U`.

On the stripped amplitude `normLog V c = V/ħ + c` the energy is `U = −V` at every `ħ`. So the
energy readout cannot give `V/ħ²` at two different `ħ` unless `V = 0`, and the muon relation
`m_μ/m_e = Vol(4₁)/ħ_q²` (`QOU.MassTheory.MuonRelation.MuonLeptonRelation`) needs the readout
`U/ħ²`, which is a choice, not a consequence of the volume.

-- Ref: [leitner2026] docs/preregistrations/2026-12-13-muon-relation-readout-gibbs-helmholtz.md
-/

namespace QOU.Transcendental.MassTheory.HbarCarrier

/-- The Gibbs–Helmholtz energy of a log-amplitude `L` at temperature `ħ`: `U = ħ² L'(ħ)`. -/
noncomputable def thermoEnergy (L : ℝ → ℝ) (h : ℝ) : ℝ := h ^ 2 * deriv L h

/-- **Gibbs–Helmholtz.** The ħ-derivative readout is `−U/ħ²`. -/
theorem hbarReading_eq_neg_thermoEnergy_div (L : ℝ → ℝ) {h : ℝ} (hh : h ≠ 0) :
    hbarReading L h = -(thermoEnergy L h) / h ^ 2 := by
  unfold hbarReading thermoEnergy
  have h2 : h ^ 2 ≠ 0 := pow_ne_zero 2 hh
  field_simp

/-- On the stripped amplitude the energy is `−V`, at every `ħ ≠ 0`. -/
theorem thermoEnergy_normLog (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    thermoEnergy (normLog V c) h = -V := by
  unfold thermoEnergy
  rw [(hasDerivAt_normLog V c hh).deriv]
  have h2 : h ^ 2 ≠ 0 := pow_ne_zero 2 hh
  field_simp

/-- **The energy readout does not give `V/ħ²`.** If `U = V/ħ²` holds at two nonzero `ħ₁`, `ħ₂`
with `ħ₁² ≠ ħ₂²`, then `V = 0`. -/
theorem thermoEnergy_normLog_ne_carrier (V c : ℝ) {h₁ h₂ : ℝ} (h₁0 : h₁ ≠ 0) (h₂0 : h₂ ≠ 0)
    (hsq : h₁ ^ 2 ≠ h₂ ^ 2)
    (e₁ : thermoEnergy (normLog V c) h₁ = V / h₁ ^ 2)
    (e₂ : thermoEnergy (normLog V c) h₂ = V / h₂ ^ 2) : V = 0 := by
  rw [thermoEnergy_normLog V c h₁0] at e₁
  rw [thermoEnergy_normLog V c h₂0] at e₂
  have a : V / h₁ ^ 2 = V / h₂ ^ 2 := by rw [← e₁, ← e₂]
  have p1 : h₁ ^ 2 ≠ 0 := pow_ne_zero 2 h₁0
  have p2 : h₂ ^ 2 ≠ 0 := pow_ne_zero 2 h₂0
  field_simp at a
  have : V * (h₂ ^ 2 - h₁ ^ 2) = 0 := by linear_combination a
  rcases mul_eq_zero.mp this with h | h
  · exact h
  · exact absurd (sub_eq_zero.mp h).symm hsq

/-- The corpus readout on the stripped amplitude is `V/ħ²`, equivalently `−U/ħ²` with `U = −V`. -/
theorem hbarReading_normLog_eq_neg_thermo (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    hbarReading (normLog V c) h = V / h ^ 2 := by
  rw [hbarReading_eq_neg_thermoEnergy_div _ hh, thermoEnergy_normLog V c hh, neg_neg]

end QOU.Transcendental.MassTheory.HbarCarrier
