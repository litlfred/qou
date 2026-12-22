import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.KashaevTruncSubLeadingGe
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 3 of 9: `log_three_lt_two_log_two`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 log_three_lt_two_log_two
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- `log 3 < 2·log 2` (since `3 < 4`). -/
theorem log_three_lt_two_log_two : Real.log 3 < 2 * Real.log 2 := by
  have h4 : Real.log 4 = 2 * Real.log 2 := by
    rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.log_pow]; norm_num
  rw [← h4]
  exact Real.log_lt_log (by norm_num) (by norm_num)

end QOU.BraidKnot.MuonKashaev
