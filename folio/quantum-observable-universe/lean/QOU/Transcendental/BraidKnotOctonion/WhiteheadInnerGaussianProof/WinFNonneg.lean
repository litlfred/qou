import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.AbsExpSubOneLe

/-!
# `WhiteheadInnerGaussianProof`, step 2 of 11: `winF_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem winF_nonneg (N : ℕ) {R : ℝ} (hR : 0 ≤ R) : 0 ≤ winF N R := by
  unfold winF
  have := stepErr_nonneg N (R + 2)
  have : 0 ≤ stepErr N (R + 2) * (2 * R + 2) := by positivity
  linarith [Real.add_one_le_exp (stepErr N (R + 2) * (2 * R + 2))]

end QOU.Knot.WhiteheadInner
