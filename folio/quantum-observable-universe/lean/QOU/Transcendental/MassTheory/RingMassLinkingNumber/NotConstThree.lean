import QOU.Transcendental.MassTheory.RingMassLinkingNumber.UAtOneHopf
import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `RingMassLinkingNumber`, step 8 of 8: `not_const_three`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingNumber` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 not_const_three
-/


namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber


/-- **No constant matches the family**: `U(1)` takes the values `3` (Hopf) and `6` (`T(2,4)`),
so the `3` is not `N² − 1`. -/
theorem not_const_three : ¬ ∀ k : ℕ, 1 ≤ k → uAtOne (2 * k) = 3 := by
  intro h
  have := h 2 (by norm_num)
  rw [uAtOne_even] at this
  norm_num at this


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
