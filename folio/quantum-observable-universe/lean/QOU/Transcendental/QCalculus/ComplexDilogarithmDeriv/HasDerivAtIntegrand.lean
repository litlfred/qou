import QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv.ExistsUniformLowerBound
import QOU.Core.ComplexCutDomains
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit
import QOU.Transcendental.QCalculus.ComplexDilogarithmSlit.HasDerivAtCLiTwoExtRadial
import Mathlib.Analysis.Calculus.ParametricIntervalIntegral

/-!
# `ComplexDilogarithmDeriv`, step 3 of 8: `hasDerivAt_integrand`

Split from `QOU.Transcendental.QCalculus.ComplexDilogarithmDeriv` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T1 hasDerivAt_integrand
-/

namespace QOU.MathlibExt
open Complex MeasureTheory Metric Set Interval

/-! ### Differentiation under the integral sign -/

/-- The `w`-derivative of the integrand, pointwise in `z`. -/
theorem hasDerivAt_integrand {w : ℂ} {z : ℝ} (hz : z ≠ 0)
    (hslit : 1 - w * (z : ℂ) ∈ slitPlane) :
    HasDerivAt (fun x : ℂ => Complex.log (1 - x * (z : ℂ)) / (z : ℂ))
      (-(1 - w * (z : ℂ))⁻¹) w := by
  have hz' : ((z : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hz
  have hne : (1 : ℂ) - w * (z : ℂ) ≠ 0 := Complex.slitPlane_ne_zero hslit
  have hbase : HasDerivAt (fun x : ℂ => 1 - x * (z : ℂ)) (-(z : ℂ)) w := by
    simpa using ((hasDerivAt_id w).mul_const ((z : ℝ) : ℂ)).const_sub 1
  have hlog := hbase.clog hslit
  have h2 := hlog.div_const ((z : ℝ) : ℂ)
  convert h2 using 1
  field_simp
end QOU.MathlibExt
