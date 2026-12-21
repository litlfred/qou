import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.NzImVolumePhaseEven
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 3 of 9: `nzImVolume_quarter_turn`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 nzImVolume_quarter_turn
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- **The quarter turn lands on the diagonal zero.** `cos(π/2) = 0`: the
spin-dominated regime `S < 0` begins only past the finite rotation `φ = π/4`. -/
theorem nzImVolume_quarter_turn (r : ℝ) : nzImVolume r (Real.pi / 4) = 0 := by
  unfold nzImVolume
  rw [show 2 * (Real.pi / 4) = Real.pi / 2 by ring, Real.cos_pi_div_two, mul_zero]

end QOU.QBeta.ArgUPhaseBranchSelection
