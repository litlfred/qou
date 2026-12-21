import QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal.TotalPpSubNn
import QOU.Nuclear.HadronChargeLineCoulomb
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.Linarith

/-!
# `HadronChargeLineCoulombReal`, step 4 of 4: `split_ne_zero_iff`

Split from `QOU.Transcendental.Nuclear.HadronChargeLineCoulombReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 split_ne_zero_iff
-/

set_option autoImplicit false
set_option linter.dupNamespace false


namespace QOU.QBeta.HadronChargeLineCoulomb

open QOU.QBeta.GaudinPair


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
