import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.TwoThirdsLtOneLoop41
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 6 of 9: `kappa_4_1_nonneg`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kappa_4_1_nonneg
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

theorem kappa_4_1_nonneg (n : ℕ) : 0 ≤ kappa_4_1 n := by
  have hs : 0 ≤ Real.sqrt 3 := Real.sqrt_nonneg 3
  have hp : 0 ≤ π := Real.pi_pos.le
  match n with
  | 0 => simp [kappa_4_1]
  | 1 => simp only [kappa_4_1]; positivity
  | 2 => simp only [kappa_4_1]; positivity
  | 3 => simp only [kappa_4_1]; positivity
  | 4 => simp only [kappa_4_1]; positivity
  | 5 => simp only [kappa_4_1]; positivity
  | n + 6 => simp [kappa_4_1]

end QOU.BraidKnot.MuonKashaev
