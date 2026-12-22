import QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof.WinFNonneg

/-!
# `WhiteheadInnerGaussianProof`, step 3 of 11: `tailF_nonneg`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadInnerGaussianProof` so that each module carries one archimedean statement (strangler
lane, per-theorem audit). The overview is in the root file. Names and namespaces are
unchanged.
-/

namespace QOU.Knot.WhiteheadInner

open Real QOU.Knot.FigureEightVolume

theorem tailF_nonneg (N : ℕ) (R : ℝ) : 0 ≤ tailF N R := by unfold tailF; positivity

end QOU.Knot.WhiteheadInner
