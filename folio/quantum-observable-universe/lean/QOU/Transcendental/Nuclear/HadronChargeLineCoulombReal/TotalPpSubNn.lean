import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal.EmCoulombOnNucleons
import QOU.Nuclear.HadronChargeLineCoulomb
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# `HadronChargeLineCoulombReal`, step 3 of 4: `total_pp_sub_nn`

Split from `QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 total_pp_sub_nn
-/

set_option autoImplicit false
set_option linter.dupNamespace false


namespace QOU.QBeta.HadronChargeLineCoulomb

open QOU.QBeta.GaudinPair


/-- Flavour (isospin) readout plus the hadron-line em term: the pp − nn split is `κ = 2 log t`. -/
theorem total_pp_sub_nn (Ef : ℕ → ℕ → ℝ) (hiso : Ef 2 2 = Ef 1 1) (t : ℝ) (ht : 0 < t) :
    (Ef 2 2 + emEnergy t 2 2) - (Ef 1 1 + emEnergy t 1 1) = 2 * Real.log t := by
  rw [log_monodromy t ht, log_monodromy t ht, hiso]; simp [chargeOf]


end QOU.QBeta.HadronChargeLineCoulomb
