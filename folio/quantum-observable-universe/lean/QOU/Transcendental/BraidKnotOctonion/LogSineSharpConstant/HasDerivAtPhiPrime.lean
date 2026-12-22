import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 1 of 10: `hasDerivAt_phi'`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hasDerivAt_phi'
-/

namespace QOU.Knot.FigureEightVolume

open Real

-- `sum_Ico_one_telescope` lives in `QOU.Core.KashaevLevelProduct` (any additive group).
export QOU.Core.KashaevLevelProduct (sum_Ico_one_telescope)

/-- `φ′` as an explicit function, matching `hasDerivAt_phi`. -/
noncomputable def phiDeriv (x : ℝ) : ℝ :=
  (2 * Real.cos x) / (2 * Real.sin x) - x⁻¹

theorem hasDerivAt_phi' {x : ℝ} (h0 : 0 < x) (hπ : x < π) :
    HasDerivAt phi (phiDeriv x) x := hasDerivAt_phi h0 hπ
end QOU.Knot.FigureEightVolume
