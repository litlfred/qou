import QOU.Transcendental.MassTheory.RingMassLinkingNumber.HasDerivAtMassFnOne
import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `RingMassLinkingNumber`, step 4 of 8: `uAtOne_eq`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingNumber` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 uAtOne_eq
-/


namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber


theorem uAtOne_eq (n : ℕ) : uAtOne n = 3 * n * (1 + (-1) ^ n) / (3 + (-1) ^ n) := by
  unfold uAtOne
  rw [(hasDerivAt_massFn_one n).deriv, massFn_one, neg_neg]


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
