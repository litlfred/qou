import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedUnitNeg

/-!
# `ElectronCategoricalEnergy`, step 9 of 12: `derived_cell_pos`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_cell_pos
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **The derived chart puts the neutron above the proton** (n–p log cell, any word, trace and
normalisation). -/
theorem derived_cell_pos (q m t D : ℝ) (hm : 0 < m) (h1 : 1 < q) (h2 : q ≤ 6 / 5)
    (ht : 0 < t) (hD : 0 < D) :
    0 < derivedMap (tauE q) m (epsN q t D) - derivedMap (tauE q) m (epsP q t D) := by
  have key := (log_cell_pos_iff (m / Real.log (tauE q)) 0 q t D h1 ht hD).mpr
    (derived_unit_neg q m hm h1 h2)
  unfold derivedMap
  have e : ∀ x, m * Real.log x / Real.log (tauE q) = m / Real.log (tauE q) * Real.log x + 0 := by
    intro x; ring
  rw [e, e]
  exact key

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
