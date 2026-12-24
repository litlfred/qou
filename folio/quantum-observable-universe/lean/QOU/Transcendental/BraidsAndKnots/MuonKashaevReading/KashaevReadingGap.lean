import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.Kappa41Nonneg
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 7 of 9: `kashaev_reading_gap`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_reading_gap
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- **The gap.** At `N = 2π/ℏ_q²` (with `N ≥ 2`), every finite truncation of
the 4₁ series with non-negative rungs exceeds the CAL-2 carrier `V/ℏ_q²` by more
than `2/3`. -/
theorem kashaev_reading_gap (V hq : ℝ) (κ : ℕ → ℝ) (m : ℕ) (hq0 : hq ≠ 0)
    (hN : 2 ≤ 2 * π / hq ^ 2) (hκ : ∀ n ∈ Icc 1 m, 0 ≤ κ n) :
    V / hq ^ 2 + 2 / 3 < kashaevTrunc V c0_4_1 κ m (2 * π / hq ^ 2) := by
  have hlead := leading_term_eq (V := V) (pow_ne_zero 2 hq0)
  have h1 := kashaevTrunc_sub_leading_ge V c0_4_1 κ m (N := 2 * π / hq ^ 2)
    (by linarith) hκ
  have h2 := two_thirds_lt_one_loop_4_1 hN
  linarith

end QOU.BraidKnot.MuonKashaev
