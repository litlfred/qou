import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedDictionaryForm

/-!
# `ElectronCategoricalEnergy`, step 7 of 12: `electron_energy_split`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 electron_energy_split
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **The electron's categorical energy is the writhe plus the one-row block:**
`𝔈_e = −3 + 𝔈(y₍₃₎)`. -/
theorem electron_energy_split (q : ℝ) (hq : 1 < q) :
    QOU.Thermo.energyOf (Real.log q) (tauE q) =
      -3 + QOU.Thermo.energyOf (Real.log q) (QOU.QBeta.WeightSpaceMarkov.y3 q) := by
  have hq0 : 0 < q := by linarith
  have hl : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  have hy : 0 < QOU.QBeta.WeightSpaceMarkov.y3 q := by
    have h := tauE_pos q hq0
    rw [tauE_eq_framing_mul_y3 q hq0.ne' (by positivity)] at h
    exact pos_of_mul_pos_right h (by positivity)
  rw [tauE_eq_framing_mul_y3 q hq0.ne' (by positivity)]
  unfold QOU.Thermo.energyOf
  rw [Real.log_mul (by positivity) hy.ne', Real.log_pow]
  field_simp
  push_cast
  ring

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
