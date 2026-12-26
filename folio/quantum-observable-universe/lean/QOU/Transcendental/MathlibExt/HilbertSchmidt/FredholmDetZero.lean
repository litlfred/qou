/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.MathlibExt.HilbertSchmidt.FredholmMinor

/-!
# The Fredholm determinant of the identity

`fredholmDet b 0 = 1` (`fredholmDet_zero`): every principal minor of `0` on a nonempty set has a
zero column, so only the empty minor, which is `1`, survives in the series. With
`norm_fredholmDet_sub_le` this gives `‖det (1 + X) - 1‖ ≤ ν e^ν` for `ν = ∑ⱼ ‖X bⱼ‖`.

Archimedean step: T3 fredholmDet_zero

No `sorry`, no axiom, no empirical input.
-/

open scoped InnerProductSpace

namespace MathlibExt

variable {𝕜 E ι : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [InnerProductSpace 𝕜 E]
  [DecidableEq ι]

theorem fredholmDet_zero (b : HilbertBasis ι 𝕜 E) : fredholmDet b 0 = 1 := by
  have hmin : ∀ S : Finset ι, S ≠ ∅ → fredholmMinor b 0 S = 0 := by
    intro S hS
    obtain ⟨j, hj⟩ := Finset.nonempty_iff_ne_empty.mpr hS
    unfold fredholmMinor
    refine AlternatingMap.map_coord_zero _ (⟨j, hj⟩ : S) ?_
    ext i
    simp
  rw [fredholmDet, tsum_eq_single ∅ hmin]
  simp [fredholmMinor]

end MathlibExt
