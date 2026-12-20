/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.PLPrismPush.Definitions
import QOU.Transcendental.BraidKnotOctonion.PLPolyPush
import QOU.Transcendental.BraidKnotOctonion.PLDeltaMove.DeltaEquivAmbientIsotopic

/-!

This file is split into a chain under `PLPrismPush/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import the chain end for the whole file.
Names and namespaces are unchanged.

-/

set_option autoImplicit false

/-!
# The prism push: a PL isotopy across a polyhedral body (issue #8902, stage 2, part 10)
-/

namespace QOU.MathlibExt.PL

open Set

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The clamp of `ℝ` onto `[0, 1]`, as a real function, is PL. -/
lemma IsPL.clamp01 : IsPL ℝ (fun t : ℝ => ((clamp01 t : unitInterval) : ℝ)) := by
  have h := (IsPL.const ℝ (E := ℝ) (0 : ℝ)).max ((IsPL.const ℝ 1).min (IsPL.id ℝ))
  convert h using 1
variable {ι : Type} [Fintype ι] {φ : ι → E →ₗ[ℝ] ℝ} {r : ι → ℝ}

omit [Fintype ι] in
lemma prismr_pos (hr : ∀ i, 0 < r i) (j : Bool ⊕ ι) : 0 < prismr r j := by
  cases j with
  | inl b => exact one_pos
  | inr i => exact hr i
end QOU.MathlibExt.PL
