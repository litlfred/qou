import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.AnchorPhaseDifferenceZero
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 8 of 9: `anchor_swing_is_magnitude_only`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 anchor_swing_is_magnitude_only
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- **The corrected wall: the anchor-swing is pure magnitude.** At two real
anchors the phase is `0` at both, and the bar-odd swing collapses to the
magnitude difference `(√3/2)·(rp² − rm²)` — the channel #4288 proved
anchor-smooth. The phase contributes exactly nothing; and by
`nzImVolume_phase_deriv` it could not contribute at first order even if
perturbed. The sign flip is therefore out of reach of both smooth channels. -/
theorem anchor_swing_is_magnitude_only {qp qm : ℝ} (hp : 1 ≤ qp) (hm : 1 ≤ qm)
    (rp rm : ℝ) :
    nzImVolume rp (Complex.arg ((2 * Real.log qp : ℝ) : ℂ))
      - nzImVolume rm (Complex.arg ((2 * Real.log qm : ℝ) : ℂ))
      = Real.sqrt 3 / 2 * (rp ^ 2 - rm ^ 2) := by
  rw [substrate_meridian_arg_zero hp, substrate_meridian_arg_zero hm,
    nzImVolume_real_ray, nzImVolume_real_ray]
  ring

end QOU.QBeta.ArgUPhaseBranchSelection
