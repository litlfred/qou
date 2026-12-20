import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.NzImVolumePhaseHasDerivAt
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 5 of 9: `nzImVolume_phase_deriv`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nzImVolume_phase_deriv
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- `∂S/∂φ|₀ = 0`. -/
theorem nzImVolume_phase_deriv (r : ℝ) :
    deriv (fun φ => nzImVolume r φ) 0 = 0 :=
  (nzImVolume_phase_hasDerivAt r).deriv

end QOU.QBeta.ArgUPhaseBranchSelection
