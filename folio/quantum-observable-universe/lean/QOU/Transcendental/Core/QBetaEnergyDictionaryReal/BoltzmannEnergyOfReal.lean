import QOU.Transcendental.Core.QBetaEnergyDictionaryReal
import QOU.Core.QBetaEnergyDictionary
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# `QBetaEnergyDictionaryReal`, step 2 of 5: `boltzmann_energyOf_real`

Split from `QOU.Transcendental.Core.QBetaEnergyDictionaryReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 boltzmann_energyOf_real
-/

set_option autoImplicit false


namespace QOU.Thermo

open scoped BigOperators


/-- Real-analytic specialization of `boltzmann_energyOf`. -/
theorem boltzmann_energyOf_real {β y : ℝ} (hβ : β ≠ 0) (hy : 0 < y) :
    boltzmann β (energyOf β y) = y := by
  simpa only [energyOf, energyOfWith_eq_div, boltzmann, boltzmannWith] using
    boltzmann_energyOf (expMap := Real.exp) hβ.isUnit (Real.exp_log hy)


end QOU.Thermo
