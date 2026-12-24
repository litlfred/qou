import QOU.Transcendental.MathlibExt.FiveTwoRogersReflection
import QOU.Transcendental.MathlibExt.DilogReflection.LiTwoSumSubTwoLiTwoHalf

/-!
# `FiveTwoRogersReflection`, step 2 of 4: `rogersL_one_sub`

Split from `QOU.Transcendental.MathlibExt.FiveTwoRogersReflection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 rogersL_one_sub
-/


namespace FiveTwoRogersReflection

open _root_.QPochhammer _root_.DilogReflection
open _root_.DilogReflection


/-- The form the ladder file consumes: `L (1 − x) = L1 − L x` with `L1 = π²/6`. -/
theorem rogersL_one_sub {x : ℝ} (hx0 : 0 < x) (hx1 : x < 1) :
    rogersL (1 - x) = Real.pi ^ 2 / 6 - rogersL x := by
  have h := rogersL_reflection hx0 hx1
  linarith


end FiveTwoRogersReflection
