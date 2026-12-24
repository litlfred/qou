import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.ElectronEnergySplit

/-!
# `ElectronCategoricalEnergy`, step 8 of 12: `derived_unit_neg`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_unit_neg
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **The derived per-nat unit is negative on `1 < q ≤ 6/5`.** -/
theorem derived_unit_neg (q m : ℝ) (hm : 0 < m) (h1 : 1 < q) (h2 : q ≤ 6 / 5) :
    m / Real.log (tauE q) < 0 := by
  have hτ := tauE_pos q (by linarith)
  have hτ1 := tauE_lt_one q h1.le h2
  exact div_neg_of_pos_of_neg hm (Real.log_neg hτ hτ1)

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
