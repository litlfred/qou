import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.LogThreeLtTwoLogTwo
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 4 of 9: `one_loop_4_1_gt`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 one_loop_4_1_gt
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- **One-loop dominance.** For `N ≥ 2` the 4₁ one-loop piece exceeds `log 2`. -/
theorem one_loop_4_1_gt {N : ℝ} (hN : 2 ≤ N) :
    Real.log 2 < 3 / 2 * Real.log N + c0_4_1 := by
  unfold c0_4_1
  have hlogN : Real.log 2 ≤ Real.log N := Real.log_le_log (by norm_num) hN
  have h3 := log_three_lt_two_log_two
  have h2pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  linarith

end QOU.BraidKnot.MuonKashaev
