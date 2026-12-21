import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiDeriv
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 3 of 10: `continuousOn_phiDeriv`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 continuousOn_phiDeriv
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **`φ′` is antitone** on any closed subinterval of `(0, π)` — the
    hypothesis the Euler–Maclaurin bracket needs.  `φ″ = 1/x² − 1/sin²x < 0`
    because `sin x < x`. -/
theorem continuousOn_phiDeriv {a b : ℝ} (ha : 0 < a) (hb : b < π) :
    ContinuousOn phiDeriv (Set.Icc a b) := by
  refine ContinuousOn.sub ?_ ?_
  · refine ContinuousOn.div ?_ ?_ ?_
    · exact (continuous_const.mul Real.continuous_cos).continuousOn
    · exact (continuous_const.mul Real.continuous_sin).continuousOn
    · intro x hx
      have hs : 0 < Real.sin x :=
        Real.sin_pos_of_pos_of_lt_pi (lt_of_lt_of_le ha hx.1)
          (lt_of_le_of_lt hx.2 hb)
      positivity
  · exact continuousOn_inv₀.mono (by
      intro x hx
      exact ne_of_gt (lt_of_lt_of_le ha hx.1))
end QOU.Knot.FigureEightVolume
