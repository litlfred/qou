import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedMapCal1

/-!
# `ElectronCategoricalEnergy`, step 6 of 12: `derived_dictionary_form`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_dictionary_form
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **Dictionary form: `Φ y = m_e·𝔈(y)/𝔈_e`, the `ln q` cancels.** -/
theorem derived_dictionary_form (q τ m y : ℝ) (hq : 1 < q) :
    derivedMap τ m y = m * QOU.Thermo.energyOf (Real.log q) y /
      QOU.Thermo.energyOf (Real.log q) τ := by
  have hl : Real.log q ≠ 0 := (Real.log_pos hq).ne'
  unfold derivedMap QOU.Thermo.energyOf
  by_cases hτ : Real.log τ = 0
  · simp [hτ]
  · field_simp

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
