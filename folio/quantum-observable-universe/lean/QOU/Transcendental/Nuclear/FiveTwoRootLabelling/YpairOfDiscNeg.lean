import QOU.Transcendental.Nuclear.FiveTwoRootLabelling.HasDerivAtPairIm

/-!
# `FiveTwoRootLabelling`, step 20 of 37: `Ypair_of_disc_neg`

Split from `QOU.Transcendental.Nuclear.FiveTwoRootLabelling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoRootLabelling.lean`.

Archimedean step: T3 Ypair_of_disc_neg
-/

namespace QOU.QBeta.FiveTwoDeformedSaddle
open Set Filter Topology _root_.MathlibExt

/-- **The complex branch, identified.** `pairDisc φ < 0` selects `otherRoots`'
second case. -/
theorem Ypair_of_disc_neg {φ : ℝ} (h : pairDisc φ < 0) :
    Ypair φ = (((-pairBeta φ / 2 : ℝ) : ℂ) + ((pairIm φ : ℝ) : ℂ) * Complex.I,
               ((-pairBeta φ / 2 : ℝ) : ℂ) - ((pairIm φ : ℝ) : ℂ) * Complex.I) := by
  have hlt : ¬ (0 ≤ pairBeta φ ^ 2 - 4 * pairGamma φ) := by
    unfold pairDisc at h; linarith
  unfold Ypair otherRoots
  rw [if_neg hlt]
  unfold pairIm pairNegDisc
  norm_num

end QOU.QBeta.FiveTwoDeformedSaddle
