import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 2 of 9: `kashaevTrunc_sub_leading_ge`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevTrunc_sub_leading_ge
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- Every truncation with non-negative rungs sits at least the one-loop piece
above the leading term. -/
theorem kashaevTrunc_sub_leading_ge (V c0 : ℝ) (κ : ℕ → ℝ) (m : ℕ) {N : ℝ}
    (hN : 1 ≤ N) (hκ : ∀ n ∈ Icc 1 m, 0 ≤ κ n) :
    3 / 2 * Real.log N + c0 ≤ kashaevTrunc V c0 κ m N - N * V / (2 * π) := by
  unfold kashaevTrunc
  have hN0 : 0 < N := by linarith
  have hsum : 0 ≤ ∑ n ∈ Icc 1 m, κ n / N ^ n :=
    sum_nonneg fun n hn => div_nonneg (hκ n hn) (pow_nonneg hN0.le n)
  linarith

end QOU.BraidKnot.MuonKashaev
