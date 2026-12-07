import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedCellPos

/-!
# `ElectronCategoricalEnergy`, step 10 of 12: `derived_cell_eq`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_cell_eq
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- The n–p cell in the derived chart: `2·m_e·ln q/(−ln τ_e)`. -/
theorem derived_cell_eq (q m t D : ℝ) (hq : 1 < q) (ht : 0 < t) (hD : 0 < D) :
    derivedMap (tauE q) m (epsN q t D) - derivedMap (tauE q) m (epsP q t D) =
      2 * m * Real.log q / (-Real.log (tauE q)) := by
  have key := log_cell (m / Real.log (tauE q)) 0 q t D (by linarith) ht hD
  unfold derivedMap
  have e : ∀ x, m * Real.log x / Real.log (tauE q) = m / Real.log (tauE q) * Real.log x + 0 := by
    intro x; ring
  rw [e, e, key]
  by_cases hl : Real.log (tauE q) = 0
  · simp [hl]
  · field_simp

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
