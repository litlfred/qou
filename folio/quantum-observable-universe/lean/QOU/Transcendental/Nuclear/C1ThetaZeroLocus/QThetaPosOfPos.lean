import QOU.Transcendental.Nuclear.C1ThetaZeroLocus.QThetaCNeZeroOuter
import QOU.Transcendental.Nuclear.C1ThetaZeroLocus

/-!
# `C1ThetaZeroLocus`, step 4 of 14: `qTheta_pos_of_pos`

Split from `QOU.Transcendental.Nuclear.C1ThetaZeroLocus` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 qTheta_pos_of_pos
-/

open scoped Real

open Metric Filter Topology

namespace QOU.QBeta.C1Poles

/-- **`θ_P` is strictly positive on the positive real axis.**

Every term of `∑ P^{−n(n+1)} wⁿ` is positive when `w > 0`, so the sum is. This is
the cheapest proof that `θ_P` is not identically zero — which is what the
identity theorem needs before it will produce a divisor at all, and what the
`hne` hypotheses below ultimately rest on. -/
theorem qTheta_pos_of_pos (P w : ℝ) (hP : 1 < P) (hw : 0 < w) : 0 < qTheta P w := by
  have hP0 : (0:ℝ) < P := lt_trans zero_lt_one hP
  have hsum : Summable (fun n : ℤ => qThetaTerm P w n) := summable_qThetaTerm P w hP hw.ne'
  refine hsum.tsum_pos (fun n => ?_) 0 ?_
  · rw [qThetaTerm]
    exact le_of_lt (mul_pos (zpow_pos hP0 _) (zpow_pos hw _))
  · rw [qThetaTerm]
    norm_num

end QOU.QBeta.C1Poles
