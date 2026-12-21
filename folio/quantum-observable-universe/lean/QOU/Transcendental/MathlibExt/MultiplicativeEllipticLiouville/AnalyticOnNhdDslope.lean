import QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville.ConstOfDifferentiableOnPuncturedBallMulPeriodic
import Mathlib.Analysis.Complex.AbsMax
import Mathlib.Analysis.Complex.Liouville
import Mathlib.Analysis.Complex.CauchyIntegral
import Mathlib.Analysis.Calculus.DSlope
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding
import QOU.Transcendental.MathlibExt.EllipticAnnulusWinding.AnnulusDivisorSumEqZero

/-!
# `MultiplicativeEllipticLiouville`, step 4 of 8: `analyticOnNhd_dslope`

Split from `QOU.Transcendental.MathlibExt.MultiplicativeEllipticLiouville` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 analyticOnNhd_dslope
-/

set_option autoImplicit false
open Filter Topology Complex Metric
open ArgumentPrincipleAnnulus
open EllipticAnnulusWinding
namespace MultiplicativeEllipticLiouville

/-- `dslope f w₀` preserves `AnalyticOnNhd ℂ` on any set `U`. -/
theorem analyticOnNhd_dslope {f : ℂ → ℂ} {U : Set ℂ} (w₀ : ℂ)
    (hf : AnalyticOnNhd ℂ f U) : AnalyticOnNhd ℂ (dslope f w₀) U := by
  intro z hz
  by_cases hzw : z = w₀
  · subst hzw
    obtain ⟨ps, hps⟩ := hf z hz
    exact hps.has_fpower_series_dslope_fslope.analyticAt
  · have hev : dslope f w₀ =ᶠ[𝓝 z] fun x => (x - w₀)⁻¹ * (f x - f w₀) := by
      filter_upwards [isOpen_ne.mem_nhds hzw] with x hx
      have hsub : (x - w₀) * dslope f w₀ x = f x - f w₀ := by
        simpa [smul_eq_mul] using sub_smul_dslope f w₀ x
      rw [← hsub, inv_mul_cancel_left₀ (sub_ne_zero.mpr hx)]
    rw [analyticAt_congr hev]
    exact ((analyticAt_id.sub analyticAt_const).inv (sub_ne_zero.mpr hzw)).mul
      ((hf z hz).sub analyticAt_const)
end MultiplicativeEllipticLiouville
