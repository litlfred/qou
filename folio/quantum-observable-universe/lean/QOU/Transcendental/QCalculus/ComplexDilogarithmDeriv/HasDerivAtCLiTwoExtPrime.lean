import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.HasDerivAtCLiTwoExt
import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 5 of 8: `hasDerivAt_cLiTwoExt'`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 hasDerivAt_cLiTwoExt'
-/

namespace QOU.MathlibExt
open Complex MeasureTheory Metric Set Interval

/-- The closed form, for `w ≠ 0`: `d/dw Li₂(w) = −log(1−w)/w`.

`∫₀¹ (1 − wz)⁻¹ dz = −log(1−w)/w` by the fundamental theorem of calculus, the
antiderivative in `z` being `−log(1 − wz)/w`. -/
theorem hasDerivAt_cLiTwoExt' {w : ℂ} (hw : w ∈ notCut) (hw0 : w ≠ 0) :
    HasDerivAt cLiTwoExt (-(Complex.log (1 - w) / w)) w := by
  have hmain := hasDerivAt_cLiTwoExt hw
  have hval : (-∫ z in (0 : ℝ)..1, -(1 - w * (z : ℂ))⁻¹)
      = -(Complex.log (1 - w) / w) := by
    have hderiv : ∀ z ∈ Set.uIcc (0:ℝ) 1,
        HasDerivAt (fun s : ℝ => Complex.log (1 - w * (s : ℂ)) / w)
          (-(1 - w * (z : ℂ))⁻¹) z := by
      intro z hz
      rw [Set.uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)] at hz
      have hslit := mem_slitPlane_one_sub_mul (mem_notCut_iff.1 hw) hz.1 hz.2
      have hbase : HasDerivAt (fun s : ℝ => 1 - w * (s : ℂ)) (-w) z := by
        simpa using ((Complex.ofRealCLM.hasDerivAt (x := z)).const_mul w).const_sub 1
      have hne : (1 : ℂ) - w * (z : ℂ) ≠ 0 := Complex.slitPlane_ne_zero hslit
      have hlog := hbase.clog_real hslit
      have h2 := hlog.div_const w
      convert h2 using 1
      field_simp
    have hcont : IntervalIntegrable (fun z : ℝ => -(1 - w * (z : ℂ))⁻¹) volume 0 1 := by
      apply ContinuousOn.intervalIntegrable
      rw [Set.uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)]
      intro z hz
      refine ContinuousWithinAt.neg (ContinuousWithinAt.inv₀ ?_ ?_)
      · exact ((continuous_const.sub
          (continuous_const.mul Complex.continuous_ofReal)).continuousWithinAt)
      · exact Complex.slitPlane_ne_zero
          (mem_slitPlane_one_sub_mul (mem_notCut_iff.1 hw) hz.1 hz.2)
    rw [intervalIntegral.integral_eq_sub_of_hasDerivAt hderiv hcont]
    simp
  rwa [hval] at hmain
end QOU.MathlibExt
