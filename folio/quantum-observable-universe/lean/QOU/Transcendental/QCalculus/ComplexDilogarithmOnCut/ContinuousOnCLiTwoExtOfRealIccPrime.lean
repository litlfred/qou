import QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut.CLiTwoExtOne

/-!
# `ComplexDilogarithmOnCut`, step 23 of 26: `continuousOn_cLiTwoExt_ofReal_Icc'`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmOnCut` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ComplexDilogarithmOnCut.lean`.

Archimedean step: T3 continuousOn_cLiTwoExt_ofReal_Icc'
-/

namespace QOU.MathlibExt
open _root_.MathlibExt

open Complex

/-- Continuity of `cLiTwoExt` along `[0,b]` for **any** `b > 0` — the primitive
argument again, now that integrability holds on `0..b`. -/
theorem continuousOn_cLiTwoExt_ofReal_Icc' {b : ℝ} (hb : 0 < b) :
    ContinuousOn (fun x : ℝ => cLiTwoExt ((x : ℝ) : ℂ)) (Set.Icc 0 b) := by
  have hint : IntervalIntegrable (liTwoKernel (1 : ℂ)) MeasureTheory.volume 0 b := by
    have h := intervalIntegrable_clog_one_sub_div_ofReal' (x := 1) one_pos hb
    have hfun : (fun t : ℝ => Complex.log ((1 : ℂ) - ((1 : ℝ) : ℂ) * (t : ℂ)) / (t : ℂ))
        = liTwoKernel (1 : ℂ) := by
      funext t; simp [liTwoKernel]
    rwa [hfun] at h
  have hprim := intervalIntegral.continuousOn_primitive_interval' hint
    (by simp : (0 : ℝ) ∈ Set.uIcc (0 : ℝ) b)
  rw [Set.uIcc_of_le hb.le] at hprim
  have hEq : (fun x : ℝ => cLiTwoExt ((x : ℝ) : ℂ))
      = fun x : ℝ => -∫ u in (0 : ℝ)..x, liTwoKernel (1 : ℂ) u := by
    funext x; exact cLiTwoExt_ofReal_eq_primitive x
  rw [hEq]
  exact hprim.neg

end QOU.MathlibExt
