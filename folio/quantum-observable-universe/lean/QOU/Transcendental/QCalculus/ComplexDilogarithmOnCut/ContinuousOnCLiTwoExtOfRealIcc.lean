import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.CLiTwoExtOfRealEqPrimitive

/-!
# `ComplexDilogarithmOnCut`, step 21 of 26: `continuousOn_cLiTwoExt_ofReal_Icc`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T1 continuousOn_cLiTwoExt_ofReal_Icc
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- **`cLiTwoExt` is continuous along `[0,1]`, up to and including the branch
point.** Because it is a primitive of an integrable function — integrability at
`x = 1` being step (1) with `x = 1`. -/
theorem continuousOn_cLiTwoExt_ofReal_Icc :
    ContinuousOn (fun x : ℝ => cLiTwoExt ((x : ℝ) : ℂ)) (Set.Icc 0 1) := by
  have hint : IntervalIntegrable (liTwoKernel (1 : ℂ)) MeasureTheory.volume 0 1 := by
    have h := intervalIntegrable_clog_one_sub_div_ofReal (x := 1) one_pos
    have hfun : (fun t : ℝ => Complex.log ((1 : ℂ) - ((1 : ℝ) : ℂ) * (t : ℂ)) / (t : ℂ))
        = liTwoKernel (1 : ℂ) := by
      funext t
      simp [liTwoKernel]
    rwa [hfun] at h
  have hprim := intervalIntegral.continuousOn_primitive_interval' hint
    (by simp : (0 : ℝ) ∈ Set.uIcc (0 : ℝ) 1)
  have huIcc : Set.uIcc (0 : ℝ) 1 = Set.Icc 0 1 :=
    Set.uIcc_of_le (by norm_num)
  rw [huIcc] at hprim
  have : (fun x : ℝ => cLiTwoExt ((x : ℝ) : ℂ))
      = fun x : ℝ => -∫ u in (0 : ℝ)..x, liTwoKernel (1 : ℂ) u := by
    funext x; exact cLiTwoExt_ofReal_eq_primitive x
  rw [this]
  exact hprim.neg

end QOU.MathlibExt
