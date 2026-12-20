import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvSingletonFour
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 10 of 11: `mzv_singleton_mul`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_singleton_mul
-/

namespace MZV

open Finset Filter Topology Real

/-- The depth-one stuffle relation `ζ(a) ζ(b) = ζ(a, b) + ζ(b, a) + ζ(a + b)`. -/
theorem mzv_singleton_mul {a b : ℕ} (ha : 2 ≤ a) (hb : 2 ≤ b) :
    mzv [a] * mzv [b] = mzv [a, b] + mzv [b, a] + mzv [a + b] := by
  rw [mzv_mul (admissible_singleton ha) (admissible_singleton hb)]
  simp [stuffle_cons_cons]
  ring

end MZV
