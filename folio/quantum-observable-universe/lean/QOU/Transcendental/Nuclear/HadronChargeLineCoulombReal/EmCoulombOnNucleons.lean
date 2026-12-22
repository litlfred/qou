import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal
import QOU.Nuclear.HadronChargeLineCoulomb
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# `HadronChargeLineCoulombReal`, step 2 of 4: `em_coulombOnNucleons`

Split from `QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 em_coulombOnNucleons
-/

set_option autoImplicit false
set_option linter.dupNamespace false


namespace QOU.QBeta.HadronChargeLineCoulomb

open QOU.QBeta.GaudinPair


/-- The em term is exactly the Coulomb shape on nucleons, with `c = 0`, `κ = 2 log t`. -/
theorem em_coulombOnNucleons (t : ℝ) (ht : 0 < t) :
    CoulombOnNucleons (emEnergy t) 0 (2 * Real.log t) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [log_monodromy t ht] <;> simp [chargeOf]


end QOU.QBeta.HadronChargeLineCoulomb
