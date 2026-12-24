import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.ContinuousAtLiTwoKernelOfReal

/-!
# `ComplexDilogarithmOnCut`, step 13 of 26: `hasDerivAt_cLiTwoExt_radial_ofReal`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 hasDerivAt_cLiTwoExt_radial_ofReal
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **The radial derivative, generalised to real `x > 0` — including on the cut.**

`hasDerivAt_cLiTwoExt_radial` requires `y ∈ notCut`, which real `x > 1` fails.
That hypothesis was doing three jobs: integrability on `[0,t]`, continuity of the
kernel at `t`, and measurability near `t`. All three now hold for real `x`
without it — the first by `intervalIntegrable_clog_one_sub_div_ofReal`, the other
two by `continuousAt_liTwoKernel_ofReal`.

⚠ `hxt : 1 − x·t ≠ 0` is **load-bearing and replaces `notCut`**: at `t = 1/x` the
kernel genuinely diverges. The original excluded that point implicitly via
`slitPlane`; a version admitting it would be false. -/
theorem hasDerivAt_cLiTwoExt_radial_ofReal {x : ℝ} (hx : 0 < x) {t : ℝ}
    (ht0 : 0 < t) (ht1 : t ≤ 1) (hxt : 1 - x * t ≠ 0) :
    HasDerivAt (fun s : ℝ => cLiTwoExt ((s : ℂ) * ((x : ℝ) : ℂ)))
      (-(Complex.log (1 - ((x : ℝ) : ℂ) * (t : ℂ)) / (t : ℂ))) t := by
  have htne : t ≠ 0 := ne_of_gt ht0
  -- integrability: step (1), restricted from `[0,1]` to `[0,t]`
  have hint : IntervalIntegrable (liTwoKernel ((x : ℝ) : ℂ)) MeasureTheory.volume 0 t := by
    have h1 : IntervalIntegrable (liTwoKernel ((x : ℝ) : ℂ)) MeasureTheory.volume 0 1 := by
      have := intervalIntegrable_clog_one_sub_div_ofReal hx
      simpa [liTwoKernel] using this
    exact h1.mono_set (by
      rw [Set.uIcc_of_le ht0.le, Set.uIcc_of_le (by norm_num : (0:ℝ) ≤ 1)]
      exact Set.Icc_subset_Icc le_rfl ht1)
  -- continuity at `t`, with NO slitPlane hypothesis
  have hcont : ContinuousAt (liTwoKernel ((x : ℝ) : ℂ)) t :=
    continuousAt_liTwoKernel_ofReal htne hxt
  -- measurability near `t`: the kernel is continuous on the open set off `0`
  -- and off the single bad point `1/x`
  have hUopen : IsOpen ({u : ℝ | u ≠ 0} ∩ {u : ℝ | 1 - x * u ≠ 0}) := by
    refine isOpen_ne.inter ?_
    exact isOpen_ne.preimage (by fun_prop)
  have htU : t ∈ ({u : ℝ | u ≠ 0} ∩ {u : ℝ | 1 - x * u ≠ 0}) := ⟨htne, hxt⟩
  have hUcont : ContinuousOn (liTwoKernel ((x : ℝ) : ℂ))
      ({u : ℝ | u ≠ 0} ∩ {u : ℝ | 1 - x * u ≠ 0}) :=
    fun u hu => (continuousAt_liTwoKernel_ofReal hu.1 hu.2).continuousWithinAt
  have hmeas : StronglyMeasurableAtFilter (liTwoKernel ((x : ℝ) : ℂ)) (nhds t) :=
    hUcont.stronglyMeasurableAtFilter hUopen t htU
  -- FTC-1, then transport across the substitution
  have hftc : HasDerivAt (fun u : ℝ => ∫ z in (0 : ℝ)..u, liTwoKernel ((x : ℝ) : ℂ) z)
      (liTwoKernel ((x : ℝ) : ℂ) t) t := intervalIntegral.integral_hasDerivAt_right hint hmeas hcont
  have hneg := hftc.neg
  refine hneg.congr_of_eventuallyEq ?_
  filter_upwards [eventually_ne_nhds htne] with s hs
  exact (cLiTwoExt_ofReal_mul (y := ((x : ℝ) : ℂ)) hs)

/-! ## Dropping the right-endpoint cap, and the `x`-derivative that follows

The radial lemma caps `t ≤ 1` only because integrability was established on
`[0,1]`. Generalising the right endpoint removes the cap — and then taking the
**ray direction to be `1`** makes the parameter `s` *be* `x`, so the radial
derivative becomes the `x`-derivative the constancy argument needs. That is what
resolves the "s-derivative vs x-derivative" subtlety recorded in `qou-invr`. -/

end QOU.MathlibExt
