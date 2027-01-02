import QOU.Transcendental.Core.QBetaEnergyDictionaryReal.EnergyOfLeIffReal
import QOU.Core.QBetaEnergyDictionary
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QBetaEnergyDictionaryReal`, step 5 of 5: `partition_sum_eq_real`

Split from `QOU.Transcendental.Core.QBetaEnergyDictionaryReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 partition_sum_eq_real
-/

set_option autoImplicit false


namespace QOU.Thermo

open scoped BigOperators


/-- Real-analytic specialization of `partition_sum_eq`. -/
theorem partition_sum_eq_real {ι : Type*} (s : Finset ι) (β : ℝ) (hβ : β ≠ 0)
    (d y : ι → ℝ) (hy : ∀ i ∈ s, 0 < y i) :
    ∑ i ∈ s, d i * boltzmann β (energyOf β (y i)) = ∑ i ∈ s, d i * y i := by
  have h := partition_sum_eq (expMap := Real.exp) s β hβ.isUnit d y (fun i hi => Real.exp_log (hy i hi))
  simp only [energyOf, energyOfWith_eq_div] at h ⊢
  exact h


end QOU.Thermo
