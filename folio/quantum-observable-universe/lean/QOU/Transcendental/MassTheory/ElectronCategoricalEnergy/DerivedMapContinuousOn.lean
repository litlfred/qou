import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedMapAdditive

/-!
# `ElectronCategoricalEnergy`, step 4 of 12: `derived_map_continuousOn`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_map_continuousOn
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

theorem derived_map_continuousOn (τ m : ℝ) : ContinuousOn (derivedMap τ m) (Set.Ioi 0) := by
  unfold derivedMap
  refine ContinuousOn.div_const (ContinuousOn.mul continuousOn_const ?_) _
  exact Real.continuousOn_log.mono (fun x hx => (ne_of_gt (Set.mem_Ioi.mp hx)))

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
