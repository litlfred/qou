import QOU.Transcendental.MassTheory.RingMassLinkingNumber.UAtOneEq
import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `RingMassLinkingNumber`, step 5 of 8: `uAtOne_even`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingNumber` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uAtOne_even
-/


namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber


/-- **`T(2, 2k)`, `lk = k`: `U(1) = 3k = 3·lk`.** -/
theorem uAtOne_even (k : ℕ) : uAtOne (2 * k) = 3 * k := by
  rw [uAtOne_eq, pow_mul]
  norm_num
  ring


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
