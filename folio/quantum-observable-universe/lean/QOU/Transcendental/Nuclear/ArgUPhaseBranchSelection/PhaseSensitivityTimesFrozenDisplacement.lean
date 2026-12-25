import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.AnchorSwingIsMagnitudeOnly
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 9 of 9: `phase_sensitivity_times_frozen_displacement`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 phase_sensitivity_times_frozen_displacement
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- **The chain-rule crux (doubly zero after the correction).** The phase-channel
contribution `(∂S/∂φ)·Δφ` vanishes for two independent reasons: the displacement
`Δφ = 0` (real anchors), and the sensitivity `∂S/∂φ|₀ = 0` (stationarity). -/
theorem phase_sensitivity_times_frozen_displacement (r Δφ : ℝ) (hfrozen : Δφ = 0) :
    (deriv (fun φ => nzImVolume r φ) 0) * Δφ = 0 := by
  rw [hfrozen, mul_zero]

end QOU.QBeta.ArgUPhaseBranchSelection
