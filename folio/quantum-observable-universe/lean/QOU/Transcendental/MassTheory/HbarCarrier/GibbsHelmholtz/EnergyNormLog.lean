/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.HbarCarrier.GibbsHelmholtz.Energy

/-!
# `GibbsHelmholtz`, step 2 of 4: `thermoEnergy_normLog`

Split from `QOU.Transcendental.MassTheory.HbarCarrier.GibbsHelmholtz` so that each module carries
one archimedean step. The file's overview is in `GibbsHelmholtz.lean`.

Archimedean step: T3 thermoEnergy_normLog
-/

namespace QOU.Transcendental.MassTheory.HbarCarrier

/-- On the stripped amplitude the energy is `−V`, at every `ħ ≠ 0`. -/
theorem thermoEnergy_normLog (V c : ℝ) {h : ℝ} (hh : h ≠ 0) :
    thermoEnergy (normLog V c) h = -V := by
  unfold thermoEnergy
  rw [(hasDerivAt_normLog V c hh).deriv]
  have h2 : h ^ 2 ≠ 0 := pow_ne_zero 2 hh
  field_simp

end QOU.Transcendental.MassTheory.HbarCarrier
