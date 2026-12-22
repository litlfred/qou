import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading.KashaevReadingExcluded
import QOU.Transcendental.BraidsAndKnots.MuonKashaevReading

/-!
# `MuonKashaevReading`, step 9 of 9: `kashaev_reading_excluded_4_1`

Split from `QOU.Transcendental.BraidsAndKnots.MuonKashaevReading` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_reading_excluded_4_1
-/

namespace QOU.BraidKnot.MuonKashaev

open Real Finset

/-- The same, instantiated on the identified 4₁ rungs `κ₁…κ₅` (the function is
zero past `n = 5`, so larger `m` adds nothing — this is NOT a claim about the
unidentified tail). -/
theorem kashaev_reading_excluded_4_1 (V hq r : ℝ) (m : ℕ) (hq0 : hq ≠ 0)
    (hN : 2 ≤ 2 * π / hq ^ 2) (hr : r < V / hq ^ 2) :
    r ≠ kashaevTrunc V c0_4_1 kappa_4_1 m (2 * π / hq ^ 2) :=
  kashaev_reading_excluded V hq r kappa_4_1 m hq0 hN
    (fun n _ => kappa_4_1_nonneg n) hr

end QOU.BraidKnot.MuonKashaev
