import QOU.Transcendental.HyperbolicVolume.Height.VolAbove

set_option autoImplicit false

/-!
# The height integral over a fan: `lintegral_image_affine`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Height`.

Archimedean step: T3 `lintegral_image_affine`
-/

open MeasureTheory Set
open scoped Real

namespace QOU.HyperbolicVolume
open QOU.FluidDynamics

/-- **Change of variables under a complex similarity** `u ↦ o + c u`: the Jacobian is `|c|²`. -/
theorem lintegral_image_affine (o c : ℂ) (hc : c ≠ 0) {S : Set ℂ} (hS : MeasurableSet S)
    (g : ℂ → ENNReal) :
    ∫⁻ w in (fun u => o + c * u) '' S, g w
      = ∫⁻ u in S, ENNReal.ofReal (Complex.normSq c) * g (o + c * u) := by
  have hf' : ∀ x ∈ S, HasFDerivWithinAt (fun u : ℂ => o + c * u)
      (ContinuousLinearMap.mul ℝ ℂ c) S x := by
    intro x _
    have : HasFDerivAt (fun u : ℂ => c * u) (ContinuousLinearMap.mul ℝ ℂ c) x :=
      (ContinuousLinearMap.mul ℝ ℂ c).hasFDerivAt
    exact (this.const_add o).hasFDerivWithinAt
  have hinj : InjOn (fun u : ℂ => o + c * u) S := by
    intro x _ y _ h
    simpa [hc] using h
  rw [lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hS hf' hinj]
  congr 1; funext u
  congr 2
  have : LinearMap.det (ContinuousLinearMap.mul ℝ ℂ c : ℂ →ₗ[ℝ] ℂ) = Complex.normSq c := by
    rw [← Algebra.norm_complex_apply, Algebra.norm_apply]; rfl
  rw [ContinuousLinearMap.det, this, abs_of_nonneg (Complex.normSq_nonneg c)]

end QOU.HyperbolicVolume
