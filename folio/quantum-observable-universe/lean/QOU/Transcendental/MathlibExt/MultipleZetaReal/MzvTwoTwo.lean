import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvSingletonMul
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 11 of 11: `mzv_two_two`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 mzv_two_two
-/

namespace MZV

open Finset Filter Topology Real

/-- `ζ(2, 2) = π⁴/120`, from `ζ(2)² = 2 ζ(2, 2) + ζ(4)`. -/
theorem mzv_two_two : mzv [2, 2] = π ^ 4 / 120 := by
  have h := mzv_singleton_mul (a := 2) (b := 2) le_rfl le_rfl
  rw [mzv_singleton_two, show (2 : ℕ) + 2 = 4 from rfl, mzv_singleton_four] at h
  linarith

end MZV
