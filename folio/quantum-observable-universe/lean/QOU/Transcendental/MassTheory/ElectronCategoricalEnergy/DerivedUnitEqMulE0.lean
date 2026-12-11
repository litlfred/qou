import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.DerivedCellEq

/-!
# `ElectronCategoricalEnergy`, step 11 of 12: `derived_unit_eq_mul_e0`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 derived_unit_eq_mul_e0
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **The derived per-nat unit as a multiple of `E₀`:** `1/(−ln τ_e) = E₀ · q(q−1)/(−ln τ_e)`. -/
theorem derived_unit_eq_mul_e0 (q : ℝ) (hq : 1 < q) :
    1 / (-Real.log (tauE q)) = e0 q * (q * (q - 1) / (-Real.log (tauE q))) := by
  have h0 : q ≠ 0 := by linarith
  have h1 : q - 1 ≠ 0 := by linarith
  unfold e0
  by_cases hl : Real.log (tauE q) = 0
  · simp [hl]
  · field_simp

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
