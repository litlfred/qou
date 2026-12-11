import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedMapContinuousOn

/-!
# `ElectronCategoricalEnergy`, step 5 of 12: `derived_map_cal1`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_map_cal1
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

theorem derived_map_cal1 (τ m : ℝ) (hτ : 0 < τ) (hτ1 : τ ≠ 1) : derivedMap τ m τ = m := by
  have hl : Real.log τ ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hτ hτ1
  unfold derivedMap
  field_simp

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
