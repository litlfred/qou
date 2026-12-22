import QOU.Transcendental.Core.QBetaEnergyDictionaryReal.BoltzmannEnergyOfReal
import QOU.Core.QBetaEnergyDictionary
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QBetaEnergyDictionaryReal`, step 3 of 5: `energyOf_unique_real`

Split from `QOU.Transcendental.Core.QBetaEnergyDictionaryReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 energyOf_unique_real
-/

set_option autoImplicit false


namespace QOU.Thermo

open scoped BigOperators


/-- Real-analytic specialization of `energyOf_unique`. -/
theorem energyOf_unique_real {β y E : ℝ} (hβ : β ≠ 0) (_hy : 0 < y)
    (h : boltzmann β E = y) : E = energyOf β y := by
  simpa only [energyOf, energyOfWith_eq_div] using energyOf_unique hβ.isUnit Real.log_exp h


end QOU.Thermo
