/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.HadronChargeLineCoulomb
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# `Real.log` Coulomb Pair-Energy Specialization of `HadronChargeLineCoulomb` (`ℝ` Companion)

Evaluates `emEnergy t nA nB = Real.log (monodromy t (chargeOf nA) (chargeOf nB))` and proves
`log_monodromy`, `em_coulombOnNucleons`, `total_pp_sub_nn`, and `split_ne_zero_iff`
(`epic qou-dk7p`).
-/

set_option autoImplicit false
set_option linter.dupNamespace false

namespace QOU.QBeta.HadronChargeLineCoulomb

open QOU.QBeta.GaudinPair

/-- The em pair energy (log of the monodromy) in the sector with `nA`, `nB` up-strands. -/
noncomputable def emEnergy (t : ℝ) (nA nB : ℕ) : ℝ :=
  Real.log (monodromy t (chargeOf nA) (chargeOf nB))

theorem log_monodromy (t : ℝ) (ht : 0 < t) (nA nB : ℕ) :
    emEnergy t nA nB = (2 * Real.log t) * ((chargeOf nA : ℝ) * (chargeOf nB : ℝ)) := by
  unfold emEnergy
  rw [monodromy_eq t ht.ne', Real.log_zpow]
  push_cast; ring

/-- The em term is exactly the Coulomb shape on nucleons, with `c = 0`, `κ = 2 log t`. -/
theorem em_coulombOnNucleons (t : ℝ) (ht : 0 < t) :
    CoulombOnNucleons (emEnergy t) 0 (2 * Real.log t) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> rw [log_monodromy t ht] <;> simp [chargeOf]

/-- Flavour (isospin) readout plus the hadron-line em term: the pp − nn split is `κ = 2 log t`. -/
theorem total_pp_sub_nn (Ef : ℕ → ℕ → ℝ) (hiso : Ef 2 2 = Ef 1 1) (t : ℝ) (ht : 0 < t) :
    (Ef 2 2 + emEnergy t 2 2) - (Ef 1 1 + emEnergy t 1 1) = 2 * Real.log t := by
  rw [log_monodromy t ht, log_monodromy t ht, hiso]; simp [chargeOf]

/-- The split vanishes iff the coupling is trivial. -/
theorem split_ne_zero_iff (t : ℝ) (ht : 0 < t) : 2 * Real.log t ≠ 0 ↔ t ≠ 1 := by
  constructor
  · intro h h1; exact h (by rw [h1, Real.log_one, mul_zero])
  · intro h h0
    have : Real.log t = 0 := by linarith
    rcases Real.log_eq_zero.mp this with h' | h' | h'
    · linarith
    · exact h h'
    · linarith

end QOU.QBeta.HadronChargeLineCoulomb
