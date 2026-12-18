import QOU.Core.QBetaEnergyDictionary
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# QOU.Thermo — Archimedean `Real.exp` / `Real.log` Instantiation of `β = ln q`

Real-analytic instantiation of `QOU.Core.QBetaEnergyDictionary` (`prop:beta-eq-ln-q-dictionary`).
-/

set_option autoImplicit false

namespace QOU.Thermo

open scoped BigOperators

/-- Boltzmann weight `e^{-β E}` at inverse temperature `β`. -/
noncomputable def boltzmann (β E : ℝ) : ℝ := Real.exp (-β * E)

/-- Energy read off from a positive weight: `E = -ln y / β`. -/
noncomputable def energyOf (β y : ℝ) : ℝ := -Real.log y / β

theorem energyOf_eq_energyOfWith (β y : ℝ) : energyOf β y = energyOfWith Real.log β y :=
  (energyOfWith_eq_div Real.log β y).symm

/-- For the substrate regime `q > 1`, the inverse temperature `β = ln q` is positive. -/
theorem logPos_of_one_lt {q : ℝ} (hq : 1 < q) : 0 < Real.log q :=
  Real.log_pos hq

/-- Real-analytic specialization of `boltzmann_energyOf`. -/
theorem boltzmann_energyOf_real {β y : ℝ} (hβ : β ≠ 0) (hy : 0 < y) :
    boltzmann β (energyOf β y) = y := by
  rw [energyOf_eq_energyOfWith]
  exact boltzmann_energyOf hβ.isUnit (Real.exp_log hy)

/-- Real-analytic specialization of `energyOf_unique`. -/
theorem energyOf_unique_real {β y E : ℝ} (hβ : β ≠ 0) (_hy : 0 < y)
    (h : boltzmann β E = y) : E = energyOf β y := by
  rw [energyOf_eq_energyOfWith]
  exact energyOf_unique hβ.isUnit Real.log_exp h

/-- Real-analytic specialization of `energyOf_le_iff`. -/
theorem energyOf_le_iff_real {β y₁ y₂ : ℝ} (hβ : 0 < β) (h1 : 0 < y₁) (h2 : 0 < y₂) :
    energyOf β y₁ ≤ energyOf β y₂ ↔ y₂ ≤ y₁ := by
  rw [energyOf_eq_energyOfWith, energyOf_eq_energyOfWith]
  exact energyOf_le_iff hβ (Real.log_le_log_iff h2 h1)

/-- Real-analytic specialization of `partition_sum_eq`. -/
theorem partition_sum_eq_real {ι : Type*} (s : Finset ι) (β : ℝ) (hβ : β ≠ 0)
    (d y : ι → ℝ) (hy : ∀ i ∈ s, 0 < y i) :
    ∑ i ∈ s, d i * boltzmann β (energyOf β (y i)) = ∑ i ∈ s, d i * y i := by
  simp only [energyOf_eq_energyOfWith]
  exact partition_sum_eq s β hβ.isUnit d y (fun i hi => Real.exp_log (hy i hi))

end QOU.Thermo
