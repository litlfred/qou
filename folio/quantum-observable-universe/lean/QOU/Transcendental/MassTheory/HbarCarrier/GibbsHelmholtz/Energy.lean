/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MassTheory.HbarCarrier.HasDerivNormLog

/-!
# `GibbsHelmholtz`, step 1 of 4: `hbarReading_eq_neg_thermoEnergy_div`

Split from `QOU.Transcendental.MassTheory.HbarCarrier.GibbsHelmholtz` so that each module carries
one archimedean step. The file's overview is in `GibbsHelmholtz.lean`.

Archimedean step: T3 hbarReading_eq_neg_thermoEnergy_div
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

end QOU.Transcendental.MassTheory.HbarCarrier
