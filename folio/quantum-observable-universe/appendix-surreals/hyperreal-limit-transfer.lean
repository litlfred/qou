/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.HyperrealLimitTransfer

/-!
# Content-Block Formalisation: `thm:hyperreal-limit-transfer`

Bundles the three claims of the block from `QOU.Transcendental.HyperrealLimitTransfer`
(`st_ofSeq_of_tendstoReal`, `ofSeq_le_ofSeq_of_eventuallyLE`,
`tendstoReal_le_of_eventuallyLE'`): Mathlib's hyperreals and hyperfilter, no surreal field
class, `0 sorry`.
-/

set_option autoImplicit false

namespace QOU.AppendixSurreals.HyperrealTransfer

open QOU.AppendixSurreals

/-- **`thm:hyperreal-limit-transfer`, bundled.**  For real sequences: a convergent
sequence's ω-evaluation has its limit as standard part; eventual domination transfers
to the hyperreal order; and the limit comparison `L ≤ M` follows through that single
hyperreal inequality. -/
theorem hyperreal_limit_transfer :
    (∀ {a : ℕ → ℝ} {L : ℝ}, TendstoReal a L →
      ArchimedeanClass.stdPart (Hyperreal.ofSeq a) = L) ∧
    (∀ {a b : ℕ → ℝ}, EventuallyLE a b →
      Hyperreal.ofSeq a ≤ Hyperreal.ofSeq b) ∧
    (∀ {a b : ℕ → ℝ} {L M : ℝ}, TendstoReal a L → TendstoReal b M →
      EventuallyLE a b → L ≤ M) :=
  ⟨st_ofSeq_of_tendstoReal, ofSeq_le_ofSeq_of_eventuallyLE,
    tendstoReal_le_of_eventuallyLE'⟩

end QOU.AppendixSurreals.HyperrealTransfer
