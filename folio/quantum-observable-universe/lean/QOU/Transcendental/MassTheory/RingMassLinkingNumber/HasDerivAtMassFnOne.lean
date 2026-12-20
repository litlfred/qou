import QOU.Transcendental.MassTheory.RingMassLinkingNumber.HasDerivAtQInt3One
import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `RingMassLinkingNumber`, step 3 of 8: `hasDerivAt_massFn_one`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingNumber` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_massFn_one
-/


namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber


/-- **`m_n′(1) = −3n(1 + (−1)ⁿ)`.** -/
theorem hasDerivAt_massFn_one (n : ℕ) :
    HasDerivAt (massFn n) (-(3 * n * (1 + (-1) ^ n))) 1 := by
  have h := (hasDerivAt_qInt3_one.mul (hasDerivAt_inv_pow_one n)).add
    ((hasDerivAt_inv_pow_one (3 * n)).const_mul ((-1 : ℝ) ^ n))
  unfold massFn
  convert h using 1
  unfold qInt3
  push_cast
  ring


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
