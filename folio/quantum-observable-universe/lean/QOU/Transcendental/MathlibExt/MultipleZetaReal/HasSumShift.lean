import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvSingletonEqOfHasSum
import QOU.Transcendental.MathlibExt.MultipleZetaReal

/-!
# `MultipleZetaReal`, step 7 of 11: `hasSum_shift`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaReal` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasSum_shift
-/

namespace MZV

open Finset Filter Topology Real

theorem hasSum_shift {s : ℕ} (hs : s ≠ 0) {a : ℝ}
    (h : HasSum (fun n : ℕ => 1 / (n : ℝ) ^ s) a) :
    HasSum (fun n : ℕ => 1 / ((n : ℝ) + 1) ^ s) a := by
  have h' := (hasSum_nat_add_iff (f := fun n : ℕ => (1 : ℝ) / (n : ℝ) ^ s) 1).mpr
    (by simpa [hs] using h)
  simpa [Nat.cast_add, Nat.cast_one] using h'

end MZV
