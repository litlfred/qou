import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.CLiTwoExtOfRealMul
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoExtOneIm

/-!
# `ComplexDilogarithmSlit`, step 3 of 4: `continuousAt_liTwoKernel`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmSlit` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 continuousAt_liTwoKernel
-/


namespace QOU.MathlibExt

open Complex MeasureTheory intervalIntegral


/-! ### The derivative along a ray, by the fundamental theorem of calculus -/

/-- The kernel is continuous at every `t ≠ 0` off the cut. -/
theorem continuousAt_liTwoKernel {y : ℂ} {t : ℝ} (ht : t ≠ 0)
    (hslit : 1 - y * (t : ℂ) ∈ slitPlane) : ContinuousAt (liTwoKernel y) t := by
  have hbase : ContinuousAt (fun u : ℝ => 1 - y * (u : ℂ)) t :=
    (continuous_const.sub (continuous_const.mul Complex.continuous_ofReal)).continuousAt
  exact (hbase.clog hslit).div
    Complex.continuous_ofReal.continuousAt (Complex.ofReal_ne_zero.mpr ht)


end QOU.MathlibExt
