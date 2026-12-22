import QOU.Transcendental.MassTheory.RingMassLinkingNumber.UAtOneEven
import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `RingMassLinkingNumber`, step 6 of 8: `uAtOne_odd`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingNumber` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uAtOne_odd
-/


namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber


/-- **Knots `T(2, 2k+1)`: `U(1) = 0`.** -/
theorem uAtOne_odd (k : ℕ) : uAtOne (2 * k + 1) = 0 := by
  rw [uAtOne_eq, pow_succ, pow_mul]
  norm_num


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
