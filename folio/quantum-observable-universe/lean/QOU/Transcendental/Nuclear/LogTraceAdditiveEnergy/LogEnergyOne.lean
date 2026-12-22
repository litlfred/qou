import QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy

/-!
# `LogTraceAdditiveEnergy`, step 2 of 10: `logEnergy_one`

Split from `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 logEnergy_one
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- The identity strand (`tr 1 = 1`) carries zero log-energy for every `κ`. -/
theorem logEnergy_one (κ : ℝ) : logEnergy κ 1 = 0 := by
  simp [logEnergy]

end QOU.QBeta.LogTraceAdditiveEnergy
