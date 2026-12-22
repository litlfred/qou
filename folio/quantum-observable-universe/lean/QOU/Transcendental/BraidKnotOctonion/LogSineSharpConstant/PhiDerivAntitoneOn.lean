import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.ContinuousOnPhiDeriv
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 4 of 10: `phiDeriv_antitoneOn`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 phiDeriv_antitoneOn
-/

namespace QOU.Knot.FigureEightVolume
open Real

theorem phiDeriv_antitoneOn {a b : ℝ} (ha : 0 < a) (hb : b < π) :
    AntitoneOn phiDeriv (Set.Icc a b) := by
  rcases le_or_gt a b with hab | hba
  · refine antitoneOn_of_deriv_nonpos (convex_Icc _ _) ?_ ?_ ?_
    · exact continuousOn_phiDeriv ha hb
    · rw [interior_Icc]
      intro x hx
      exact (hasDerivAt_phiDeriv (lt_of_lt_of_le ha hx.1.le)
        (lt_trans hx.2 hb)).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro x hx
      have h0x : 0 < x := lt_of_lt_of_le ha hx.1.le
      have hxπ : x < π := lt_trans hx.2 hb
      rw [(hasDerivAt_phiDeriv h0x hxπ).deriv]
      have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h0x hxπ
      have hlt : Real.sin x < x := Real.sin_lt h0x
      have hsq : Real.sin x ^ 2 < x ^ 2 := by nlinarith
      have h1 : x⁻¹ ^ 2 = (x ^ 2)⁻¹ := by rw [inv_pow]
      have h2 : (Real.sin x)⁻¹ ^ 2 = (Real.sin x ^ 2)⁻¹ := by rw [inv_pow]
      have hspos : (0:ℝ) < Real.sin x ^ 2 := by positivity
      rw [h1, h2, sub_nonpos]
      gcongr
  · rw [Set.Icc_eq_empty (by linarith)]
    intro u hu
    exact absurd hu (Set.notMem_empty u)
end QOU.Knot.FigureEightVolume
