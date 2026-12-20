import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 2 of 9: `nzImVolume_phase_even`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nzImVolume_phase_even
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- The bar-odd face is even in the phase: `φ = 0` is a stationary point. -/
theorem nzImVolume_phase_even (r φ : ℝ) : nzImVolume r (-φ) = nzImVolume r φ := by
  simp [nzImVolume, mul_comm]

end QOU.QBeta.ArgUPhaseBranchSelection
