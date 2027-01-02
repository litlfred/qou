import QOU.Transcendental.HyperbolicVolume.Moebius
import Mathlib.LinearAlgebra.Determinant
import Mathlib.RingTheory.Complex
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Similarities of H³ preserve volume: `vol_image_linH_of_measurable`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Invariance`.

Archimedean step: T3 `vol_image_linH_of_measurable`
-/

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

/-! ### Maps `(z, t) ↦ (A z, s t)` with `|det A| = s²` preserve volume -/

/-- The map `(z, t) ↦ (A z, s t)` of `H³`. -/
def linH (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (p : H3) : H3 := ⟨A p.z, s * p.t, mul_pos hs p.pos⟩

/-- The same map on coordinates, `(z, t) ↦ (A z, s t)`. -/
noncomputable def linL (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) : (ℂ × ℝ) ≃ₗ[ℝ] (ℂ × ℝ) :=
  A.prodCongr (LinearEquiv.smulOfNeZero ℝ ℝ s hs.ne')

theorem vol_image_linH_of_measurable (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s)
    (hA : |LinearMap.det (A : ℂ →ₗ[ℝ] ℂ)| = s ^ 2) {S : Set H3} (hS : MeasurableSet S) :
    H3.vol (linH A hs '' S) = H3.vol S := by
  set L := linL A hs
  set B := H3.coords '' S
  have hBm : MeasurableSet B :=
    H3.isOpenEmbedding_coords.measurableEmbedding.measurableSet_image.2 hS
  have himg : H3.coords '' (linH A hs '' S) = L '' B := by
    rw [image_image, image_image]; rfl
  have hLm : MeasurableSet (L '' B) := by
    rw [LinearEquiv.image_eq_preimage_symm]
    exact (LinearMap.continuous_of_finiteDimensional
      (L.symm : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))).measurable hBm
  set f' : ℂ × ℝ →L[ℝ] ℂ × ℝ := LinearMap.toContinuousLinearMap (L : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))
  have hd : ∀ x ∈ B, HasFDerivWithinAt L f' B x := fun x _ =>
    (f'.hasFDerivAt (x := x)).hasFDerivWithinAt
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    himg, H3.coordVol, withDensity_apply _ hLm, withDensity_apply _ hBm,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul (volume.prod volume) hBm hd
      (L.injective.injOn)]
  refine setLIntegral_congr_fun hBm (fun x _ => ?_)
  have hdet : |f'.det| = s ^ 3 := by
    show |LinearMap.det (L : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))| = s ^ 3
    have hL : LinearMap.det (L : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) = LinearMap.det (A : ℂ →ₗ[ℝ] ℂ) * s := by
      have : (L : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) = (A : ℂ →ₗ[ℝ] ℂ).prodMap (s • LinearMap.id) := by
        ext x <;> simp [L, linL]
      rw [this, LinearMap.det_prodMap, LinearMap.det_smul, LinearMap.det_id, Module.finrank_self]
      ring
    rw [hL, abs_mul, hA, abs_of_pos hs]; ring
  rw [hdet, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  show s ^ 3 * ((s * x.2) ^ 3)⁻¹ = (x.2 ^ 3)⁻¹
  rw [mul_pow, mul_inv, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul]

end QOU.HyperbolicVolume
