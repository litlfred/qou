import QOU.Transcendental.MassTheory.ElectronCategoricalEnergy.AdditiveEqLog

/-!
# `ElectronCategoricalEnergy`, step 2 of 12: `cal1_unique`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 cal1_unique
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- **CAL-1 fixes the map uniquely.** -/
theorem cal1_unique (Φ : ℝ → ℝ) (hA : AdditiveOnTraces Φ) (hc : ContinuousOn Φ (Set.Ioi 0))
    (τ m : ℝ) (hτ : 0 < τ) (hτ1 : τ ≠ 1) (hcal : Φ τ = m) :
    ∀ x : ℝ, 0 < x → Φ x = m * Real.log x / Real.log τ := by
  obtain ⟨c, h⟩ := additive_eq_log Φ hA hc
  have hl : Real.log τ ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one hτ hτ1
  have hcm : c = m / Real.log τ := by
    rw [h τ hτ] at hcal
    field_simp
    linarith
  intro x hx
  rw [h x hx, hcm]
  ring

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
