/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Nuclear.HadronChargeLineCoulomb
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# `Real.log` Coulomb Pair-Energy Specialization of `HadronChargeLineCoulomb` (`ℝ` Companion)

Evaluates `emEnergy t nA nB = Real.log (monodromy t (chargeOf nA) (chargeOf nB))` and proves
`log_monodromy`, `em_coulombOnNucleons`, `total_pp_sub_nn`, and `split_ne_zero_iff`
(`epic qou-dk7p`).

Archimedean step: T3 `log_monodromy`. The remaining 3 statement(s) of this file are one per module in the `HadronChargeLineCoulombReal/` chain; import `QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal.SplitNeZeroIff` for all of them.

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


end QOU.QBeta.HadronChargeLineCoulomb
