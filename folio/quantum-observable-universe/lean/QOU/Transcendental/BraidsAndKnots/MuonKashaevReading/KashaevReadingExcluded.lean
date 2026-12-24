import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.KashaevReadingGap
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 8 of 9: `kashaev_reading_excluded`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_reading_excluded
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- **Exclusion (scope (b) for the stated class).** If the measured ratio `r`
lies below the CAL-2 carrier `V/ℏ_q²` — the measured sign of the μ–p residual at
the proton pin, carried as the hypothesis `hr` — then no finite truncation of
the 4₁ Kashaev log-series at `N = 2π/ℏ_q²` with non-negative rungs equals `r`. -/
theorem kashaev_reading_excluded (V hq r : ℝ) (κ : ℕ → ℝ) (m : ℕ) (hq0 : hq ≠ 0)
    (hN : 2 ≤ 2 * π / hq ^ 2) (hκ : ∀ n ∈ Icc 1 m, 0 ≤ κ n)
    (hr : r < V / hq ^ 2) :
    r ≠ kashaevTrunc V c0_4_1 κ m (2 * π / hq ^ 2) := by
  have := kashaev_reading_gap V hq κ m hq0 hN hκ
  intro h
  linarith

end QOU.BraidKnot.MuonKashaev
