import QOU.Transcendental.MassTheory.RingMassLinkingNumber
import QOU.Observations.RingMassLinkingNumber
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic

/-!
# `RingMassLinkingNumber`, step 2 of 8: `hasDerivAt_qInt3_one`

Split from `QOU.Transcendental.MassTheory.RingMassLinkingNumber` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_qInt3_one
-/


namespace QOU.Transcendental.MassTheory.RingMassLinkingNumber

open QOU.Observations.RingMassLinkingNumber


theorem hasDerivAt_qInt3_one : HasDerivAt (fun x : ℝ => qInt3 x) 0 1 := by
  have h1 : HasDerivAt (fun x : ℝ => x ^ 2) 2 1 := by simpa using hasDerivAt_pow 2 (1 : ℝ)
  have h3 := hasDerivAt_inv_pow_one 2
  have := (h1.add_const 1).add h3
  unfold qInt3
  convert this using 1
  norm_num


end QOU.Transcendental.MassTheory.RingMassLinkingNumber
