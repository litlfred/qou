import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.OneLoop41Gt
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 5 of 9: `two_thirds_lt_one_loop_4_1`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 two_thirds_lt_one_loop_4_1
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- Numerical floor: the 4₁ one-loop piece exceeds `2/3` for every `N ≥ 2`. -/
theorem two_thirds_lt_one_loop_4_1 {N : ℝ} (hN : 2 ≤ N) :
    (2 : ℝ) / 3 < 3 / 2 * Real.log N + c0_4_1 := by
  have h := one_loop_4_1_gt hN
  have hl := Real.log_two_gt_d9
  linarith

end QOU.BraidKnot.MuonKashaev
