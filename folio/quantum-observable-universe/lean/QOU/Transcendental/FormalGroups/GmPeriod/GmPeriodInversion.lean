import QOU.Transcendental.FormalGroups.GmPeriod.GmPeriodPullbackZpow
import Mathlib.MeasureTheory.Integral.CircleIntegral

/-!
# `GmPeriod`, step 3 of 4: `gm_period_inversion`

Split from `QOU.Transcendental.FormalGroups.GmPeriod` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 gm_period_inversion
-/


namespace QOU.Transcendental.FormalGroups.GmPeriod

open Complex Real


/-- **The inversion flips the sign of the period** (`k = −1`). -/
theorem gm_period_inversion :
    (∮ z in C(0, 1), (((-1 : ℤ) : ℂ) * z ^ ((-1 : ℤ) - 1)) / z ^ (-1 : ℤ)) = -(2 * π * I) := by
  rw [gm_period_pullback_zpow]
  push_cast
  ring


end QOU.Transcendental.FormalGroups.GmPeriod
