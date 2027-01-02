import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.IntervalIntegrableClogOneSubDivOfRealPrime

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# `ComplexDilogarithmOnCut`, step 15 of 26: `hasDerivAt_cLiTwoExt_radial_ofReal'`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 hasDerivAt_cLiTwoExt_radial_ofReal'
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- The radial derivative with the right-endpoint cap removed. -/
theorem hasDerivAt_cLiTwoExt_radial_ofReal' {x : ℝ} (hx : 0 < x) {t : ℝ}
    (ht0 : 0 < t) (hxt : 1 - x * t ≠ 0) :
    HasDerivAt (fun s : ℝ => cLiTwoExt ((s : ℂ) * ((x : ℝ) : ℂ)))
      (-(Complex.log (1 - ((x : ℝ) : ℂ) * (t : ℂ)) / (t : ℂ))) t := by
  have htne : t ≠ 0 := ne_of_gt ht0
  have hint : IntervalIntegrable (liTwoKernel ((x : ℝ) : ℂ)) MeasureTheory.volume 0 t := by
    have := intervalIntegrable_clog_one_sub_div_ofReal' hx ht0
    exact this
  have hcont : ContinuousAt (liTwoKernel ((x : ℝ) : ℂ)) t :=
    continuousAt_liTwoKernel_ofReal htne hxt
  have hUopen : IsOpen ({u : ℝ | u ≠ 0} ∩ {u : ℝ | 1 - x * u ≠ 0}) := by
    refine isOpen_ne.inter ?_
    exact isOpen_ne.preimage (by fun_prop)
  have htU : t ∈ ({u : ℝ | u ≠ 0} ∩ {u : ℝ | 1 - x * u ≠ 0}) := ⟨htne, hxt⟩
  have hUcont : ContinuousOn (liTwoKernel ((x : ℝ) : ℂ))
      ({u : ℝ | u ≠ 0} ∩ {u : ℝ | 1 - x * u ≠ 0}) :=
    fun u hu => (continuousAt_liTwoKernel_ofReal hu.1 hu.2).continuousWithinAt
  have hmeas : StronglyMeasurableAtFilter (liTwoKernel ((x : ℝ) : ℂ)) (nhds t) :=
    hUcont.stronglyMeasurableAtFilter hUopen t htU
  have hftc : HasDerivAt (fun u : ℝ => ∫ z in (0 : ℝ)..u, liTwoKernel ((x : ℝ) : ℂ) z)
      (liTwoKernel ((x : ℝ) : ℂ) t) t := intervalIntegral.integral_hasDerivAt_right hint hmeas hcont
  have hneg := hftc.neg
  refine hneg.congr_of_eventuallyEq ?_
  filter_upwards [eventually_ne_nhds htne] with s hs
  exact (cLiTwoExt_ofReal_mul (y := ((x : ℝ) : ℂ)) hs)

end QOU.MathlibExt
