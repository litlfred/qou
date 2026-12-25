import QOU.Transcendental.HyperbolicVolume.Inversion.HasFDerivAtInv3

set_option autoImplicit false

/-!
# The inversion of H³: `det_inv3`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `det_inv3`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

theorem det_inv3 {p : ℂ × ℝ} (hp : p ≠ 0) :
    ((toE3.symm : E3 →L[ℝ] ℂ × ℝ) ∘L invD p ∘L (toE3 : ℂ × ℝ →L[ℝ] E3)).det
      = -((‖p.1‖ ^ 2 + p.2 ^ 2)⁻¹) ^ 3 := by
  have hx : toE3 p ≠ 0 := fun h => hp (toE3.injective (by rw [h, map_zero]))
  have hconj : (((toE3.symm : E3 →L[ℝ] ℂ × ℝ) ∘L invD p ∘L (toE3 : ℂ × ℝ →L[ℝ] E3) :
      (ℂ × ℝ) →L[ℝ] (ℂ × ℝ)) : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) =
      (toE3.symm.toLinearEquiv : E3 →ₗ[ℝ] ℂ × ℝ) ∘ₗ (invD p : E3 →ₗ[ℝ] E3) ∘ₗ
        (toE3.symm.toLinearEquiv.symm : (ℂ × ℝ) →ₗ[ℝ] E3) := by
    ext q <;> rfl
  rw [ContinuousLinearMap.det, hconj, LinearMap.det_conj, invD, ContinuousLinearMap.coe_smul,
    LinearMap.det_smul]
  have hr : LinearMap.det (((ℝ ∙ (toE3 p - 0))ᗮ.reflection : E3 →L[ℝ] E3) : E3 →ₗ[ℝ] E3) = -1 := by
    have h1 : Module.finrank ℝ ((ℝ ∙ (toE3 p - 0))ᗮᗮ) = 1 := by
      rw [Submodule.orthogonal_orthogonal, finrank_span_singleton (by rw [sub_zero]; exact hx)]
    have := Submodule.det_reflection (K := (ℝ ∙ (toE3 p - 0))ᗮ)
    rw [h1, pow_one] at this
    exact this
  rw [hr, finrank_euclideanSpace_fin, dist_zero_right, div_pow, one_pow, norm_toE3_sq]
  ring

end QOU.HyperbolicVolume
