import QOU.Observations.ElectronWeightAdditivity
import QOU.Transcendental.Nuclear.SpectatorEnergyMap
import QOU.Transcendental.Nuclear.SpectatorEnergyMap.Qd2IsPartition
import QOU.Transcendental.Core.QBetaEnergyDictionaryReal
import QOU.Transcendental.Core.QBetaEnergyDictionaryReal.PartitionSumEqReal

/-!
# `ElectronCategoricalEnergy`, step 1 of 12: `additive_eq_log`

Split from `QOU.Transcendental.MassTheory.ElectronCategoricalEnergy` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ElectronCategoricalEnergy.lean`.

Archimedean step: T3 additive_eq_log
-/

set_option autoImplicit false
namespace QOU.Transcendental.MassTheory.ElectronCategoricalEnergy

open QOU.Observations.ElectronWeightAdditivity QOU.QBeta.SpectatorEnergyMap
open Filter Topology

/-- Energy additive over non-interacting parts, on positive trace values. -/
def AdditiveOnTraces (Φ : ℝ → ℝ) : Prop :=
  ∀ x y : ℝ, 0 < x → 0 < y → Φ (x * y) = Φ x + Φ y

/-- **Additivity and continuity force `Φ = c·log`, with no constant.** -/
theorem additive_eq_log (Φ : ℝ → ℝ) (hA : AdditiveOnTraces Φ) (hc : ContinuousOn Φ (Set.Ioi 0)) :
    ∃ c : ℝ, ∀ x : ℝ, 0 < x → Φ x = c * Real.log x := by
  obtain ⟨c, d, h⟩ := eq_log_of_spectatorInvariant Φ (spectator_of_additive Φ hA) hc
  have h1 : Φ 1 = 0 := by
    have := hA 1 1 one_pos one_pos
    rw [mul_one] at this
    linarith
  have hd : d = 0 := by
    have := h 1 one_pos
    rw [Real.log_one, mul_zero, zero_add] at this
    linarith
  exact ⟨c, fun x hx => by rw [h x hx, hd, add_zero]⟩

end QOU.Transcendental.MassTheory.ElectronCategoricalEnergy
