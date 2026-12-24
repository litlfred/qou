import QOU.Transcendental.Core.QBetaEnergyDictionaryReal.EnergyOfUniqueReal
import QOU.Core.QBetaEnergyDictionary
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QBetaEnergyDictionaryReal`, step 4 of 5: `energyOf_le_iff_real`

Split from `QOU.Transcendental.Core.QBetaEnergyDictionaryReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energyOf_le_iff_real
-/

set_option autoImplicit false


namespace QOU.Thermo

open scoped BigOperators


/-- Real-analytic specialization of `energyOf_le_iff`. -/
theorem energyOf_le_iff_real {β y₁ y₂ : ℝ} (hβ : 0 < β) (h1 : 0 < y₁) (h2 : 0 < y₂) :
    energyOf β y₁ ≤ energyOf β y₂ ↔ y₂ ≤ y₁ := by
  simpa only [energyOf, energyOfWith_eq_div] using energyOf_le_iff hβ hβ.ne'.isUnit (Real.log_le_log_iff h2 h1)


end QOU.Thermo
