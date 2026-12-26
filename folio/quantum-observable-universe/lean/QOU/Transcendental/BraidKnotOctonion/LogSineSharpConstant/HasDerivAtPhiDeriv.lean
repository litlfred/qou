import QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant.HasDerivAtPhiPrime
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst
import QOU.Transcendental.BraidKnotOctonion.EulerMaclaurinFirst.CellDefectSubMidpointLe
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart
import QOU.Transcendental.BraidKnotOctonion.LogSineSmoothPart.SmoothDefectSqueeze
import QOU.Core.KashaevLevelProduct

/-!
# `LogSineSharpConstant`, step 2 of 10: `hasDerivAt_phiDeriv`

Split from `QOU.Transcendental.BraidKnotOctonion.LogSineSharpConstant` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T2 hasDerivAt_phiDeriv
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- `φ″(x) = 1/x² − 1/sin²x` on `(0, π)`. -/
theorem hasDerivAt_phiDeriv {x : ℝ} (h0 : 0 < x) (hπ : x < π) :
    HasDerivAt phiDeriv (x⁻¹ ^ 2 - (Real.sin x)⁻¹ ^ 2) x := by
  have hs : 0 < Real.sin x := Real.sin_pos_of_pos_of_lt_pi h0 hπ
  have h2s : (2 : ℝ) * Real.sin x ≠ 0 := by positivity
  have hnum : HasDerivAt (fun t : ℝ => 2 * Real.cos t) (2 * (-Real.sin x)) x := by
    simpa using (Real.hasDerivAt_cos x).const_mul (2 : ℝ)
  have hden : HasDerivAt (fun t : ℝ => 2 * Real.sin t) (2 * Real.cos x) x := by
    simpa using (Real.hasDerivAt_sin x).const_mul (2 : ℝ)
  have hdiv := hnum.div hden h2s
  have hinv : HasDerivAt (fun t : ℝ => t⁻¹) (-(x ^ 2)⁻¹) x :=
    hasDerivAt_inv h0.ne'
  have hcomb := hdiv.sub hinv
  convert hcomb using 1
  · funext t; simp only [phiDeriv, Pi.div_apply, Pi.sub_apply]
  have hpy : Real.sin x ^ 2 + Real.cos x ^ 2 = 1 := Real.sin_sq_add_cos_sq x
  rw [show 2 * -Real.sin x * (2 * Real.sin x) - 2 * Real.cos x * (2 * Real.cos x) = -4 by
    linear_combination -4 * hpy]
  field_simp
  ring
end QOU.Knot.FigureEightVolume
