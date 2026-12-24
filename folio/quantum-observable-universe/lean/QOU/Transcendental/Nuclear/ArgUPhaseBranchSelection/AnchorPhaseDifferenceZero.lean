import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection.SubstrateMeridianArgZero
import QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection

/-!
# `ArgUPhaseBranchSelection`, step 7 of 9: `anchor_phase_difference_zero`

Split from `QOU.Transcendental.Nuclear.ArgUPhaseBranchSelection` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 anchor_phase_difference_zero
-/

namespace QOU.QBeta.ArgUPhaseBranchSelection

open Real

/-- **Zero phase displacement between anchors** (unchanged). -/
theorem anchor_phase_difference_zero {qp qm : ℝ} (hp : 1 ≤ qp) (hm : 1 ≤ qm) :
    Complex.arg ((2 * Real.log qp : ℝ) : ℂ)
      - Complex.arg ((2 * Real.log qm : ℝ) : ℂ) = 0 := by
  rw [substrate_meridian_arg_zero hp, substrate_meridian_arg_zero hm, sub_self]

end QOU.QBeta.ArgUPhaseBranchSelection
