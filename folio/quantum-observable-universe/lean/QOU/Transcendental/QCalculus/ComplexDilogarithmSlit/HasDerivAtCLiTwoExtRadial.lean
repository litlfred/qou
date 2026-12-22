import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.ContinuousAtLiTwoKernel
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm

/-!
# `ComplexDilogarithmSlit`, step 4 of 4: `hasDerivAt_cLiTwoExt_radial`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmSlit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 hasDerivAt_cLiTwoExt_radial
-/


namespace QOU.MathlibExt

open Complex MeasureTheory intervalIntegral


/-- **`d/dt cLiTwoExt (t·y) = −log(1 − y·t)/t`.**

The radial derivative of the dilogarithm, by the fundamental theorem of calculus
rather than by differentiating under an integral sign. Reading it through the
chain rule, `cLiTwoExt'(ty)·y = −log(1−ty)/t`, i.e. `d/dw Li₂(w) = −log(1−w)/w`
along the ray through `y`.

Hypotheses: `t ∈ (0,1]` and `y` off the cut. The interval `[0,t]` is inside
`[0,1]`, where `mem_slitPlane_one_sub_mul` keeps the path off the branch cut. -/
theorem hasDerivAt_cLiTwoExt_radial {y : ℂ} {t : ℝ}
    (hy : y.im ≠ 0 ∨ y.re < 1) (ht0 : 0 < t) (ht1 : t ≤ 1) :
    HasDerivAt (fun s : ℝ => cLiTwoExt ((s : ℂ) * y))
      (-(Complex.log (1 - y * (t : ℂ)) / (t : ℂ))) t := by
  have htne : t ≠ 0 := ne_of_gt ht0
  -- the kernel is integrable on `[0,t]` …
  have hint : IntervalIntegrable (liTwoKernel y) MeasureTheory.volume 0 t := by
    have h1 : IntervalIntegrable (liTwoKernel y) MeasureTheory.volume 0 1 :=
      intervalIntegrable_log_one_sub_div_of_notCut hy
    exact h1.mono_set (by
      rw [Set.uIcc_of_le ht0.le, Set.uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)]
      exact Set.Icc_subset_Icc le_rfl ht1)
  -- … and continuous at `t`
  have hcont : ContinuousAt (liTwoKernel y) t :=
    continuousAt_liTwoKernel htne (mem_slitPlane_one_sub_mul hy ht0.le ht1)
  -- measurability near `t`: the kernel is continuous on the open set where it is
  -- defined at all — off `0` and off the branch cut
  have hUopen : IsOpen ({u : ℝ | u ≠ 0} ∩ (fun u : ℝ => 1 - y * (u : ℂ)) ⁻¹' slitPlane) :=
    isOpen_ne.inter (Complex.isOpen_slitPlane.preimage
      (continuous_const.sub (continuous_const.mul Complex.continuous_ofReal)))
  have htU : t ∈ ({u : ℝ | u ≠ 0} ∩ (fun u : ℝ => 1 - y * (u : ℂ)) ⁻¹' slitPlane) :=
    ⟨htne, mem_slitPlane_one_sub_mul hy ht0.le ht1⟩
  have hUcont : ContinuousOn (liTwoKernel y)
      ({u : ℝ | u ≠ 0} ∩ (fun u : ℝ => 1 - y * (u : ℂ)) ⁻¹' slitPlane) :=
    fun u hu => (continuousAt_liTwoKernel hu.1 hu.2).continuousWithinAt
  have hmeas : StronglyMeasurableAtFilter (liTwoKernel y) (nhds t) :=
    hUcont.stronglyMeasurableAtFilter hUopen t htU
  -- FTC-1 on the primitive, then transport across the substitution
  have hftc : HasDerivAt (fun u : ℝ => ∫ x in (0 : ℝ)..u, liTwoKernel y x)
      (liTwoKernel y t) t := intervalIntegral.integral_hasDerivAt_right hint hmeas hcont
  have := hftc.neg
  refine this.congr_of_eventuallyEq ?_
  filter_upwards [eventually_ne_nhds htne] with s hs
  exact (cLiTwoExt_ofReal_mul (y := y) hs)


end QOU.MathlibExt
