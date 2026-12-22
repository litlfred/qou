/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.HbarCarrier.GibbsHelmholtz.NeCarrier

/-!
# The ħ-derivative readout is the Gibbs–Helmholtz quantity `U/ħ²`

With ħ in the role of temperature (Euclidean path integral), a log-amplitude `L(ħ) = −F/ħ` has the
thermodynamic energy `U = ħ² · L'(ħ)` (Gibbs–Helmholtz, `∂_T (F/T) = −U/T²`). The corpus readout
`hbarReading L ħ = −L'(ħ)` is therefore `−U/ħ²`, not `U`.

On the stripped amplitude `normLog V c = V/ħ + c` the energy is `U = −V` at every `ħ`. So the
energy readout cannot give `V/ħ²` at two different `ħ` unless `V = 0`, and the muon relation
`m_μ/m_e = Vol(4₁)/ħ_q²` (`QOU.MassTheory.MuonRelation.MuonLeptonRelation`) needs the readout
`U/ħ²`, which is a choice, not a consequence of the volume.

The statements are split one archimedean step per module (`GibbsHelmholtz/Energy`,
`GibbsHelmholtz/EnergyNormLog`, `GibbsHelmholtz/NeCarrier`, this file); the cancellation behind
`thermoEnergy_normLog_ne_carrier` is the ring lemma
`QOU.MassTheory.GibbsHelmholtzEnergyRing.eq_zero_of_neg_mul_eq_two`.

Archimedean step: T3 hbarReading_normLog_eq_neg_thermo

-- Ref: [leitner2026] docs/preregistrations/2026-12-13-muon-relation-readout-gibbs-helmholtz.md
-/

namespace QOU.Transcendental.MassTheory.HbarCarrier

/-- The corpus readout on the stripped amplitude is `V/ħ²`, equivalently `−U/ħ²` with `U = −V`. -/
theorem hbarReading_normLog_eq_neg_thermo (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    hbarReading (normLog V c) h = V / h ^ 2 := by
  rw [hbarReading_eq_neg_thermoEnergy_div _ hh, thermoEnergy_normLog V c hh, neg_neg]

end QOU.Transcendental.MassTheory.HbarCarrier
