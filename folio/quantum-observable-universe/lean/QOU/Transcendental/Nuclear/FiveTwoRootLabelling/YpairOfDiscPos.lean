import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtPairDisc

/-!
# `FiveTwoRootLabelling`, step 26 of 37: `Ypair_of_disc_pos`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 Ypair_of_disc_pos
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

theorem Ypair_of_disc_pos {φ : ℝ} (h : 0 ≤ pairDisc φ) :
    Ypair φ = ((((-pairBeta φ + Real.sqrt (pairDisc φ)) / 2 : ℝ) : ℂ),
               (((-pairBeta φ - Real.sqrt (pairDisc φ)) / 2 : ℝ) : ℂ)) := by
  have hle : 0 ≤ pairBeta φ ^ 2 - 4 * pairGamma φ := by unfold pairDisc at h; linarith
  unfold Ypair otherRoots
  rw [if_pos hle]
  unfold pairDisc
  norm_num

end QOU.QBeta.FiveTwoDeformedSaddle
