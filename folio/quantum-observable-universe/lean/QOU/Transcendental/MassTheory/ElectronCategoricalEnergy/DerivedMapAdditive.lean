import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.Cal1Unique

/-!
# `ElectronCategoricalEnergy`, step 3 of 12: `derived_map_additive`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_map_additive
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- The derived map. -/
noncomputable def derivedMap (τ m : ℝ) (x : ℝ) : ℝ := m * Real.log x / Real.log τ

theorem derived_map_additive (τ m : ℝ) : AdditiveOnTraces (derivedMap τ m) := by
  intro x y hx hy
  unfold derivedMap
  rw [Real.log_mul hx.ne' hy.ne']
  ring

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
