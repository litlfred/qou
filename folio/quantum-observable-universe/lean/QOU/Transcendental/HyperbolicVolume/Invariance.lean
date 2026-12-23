import QOU.Transcendental.HyperbolicVolume.Moebius
import Mathlib.RingTheory.Complex

set_option autoImplicit false

open MeasureTheory Set Complex QOU.FluidDynamics
open scoped ComplexConjugate

namespace QOU.HyperbolicVolume

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

/-! ### Maps `(z, t) ↦ (A z, s t)` with `|det A| = s²` preserve volume -/

/-- The map `(z, t) ↦ (A z, s t)` of `H³`. -/
def linH (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (p : H3) : H3 := ⟨A p.z, s * p.t, mul_pos hs p.pos⟩

/-- The same map on coordinates. -/
noncomputable def linL (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) : (ℂ × ℝ) ≃ₗ[ℝ] (ℂ × ℝ) :=
  A.prodCongr (LinearEquiv.smulOfNeZero ℝ ℝ s hs.ne')

theorem linL_apply (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (x : ℂ × ℝ) :
    linL A hs x = (A x.1, s * x.2) := rfl

theorem det_linL (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) :
    LinearMap.det (linL A hs : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) = LinearMap.det (A : ℂ →ₗ[ℝ] ℂ) * s := by
  have : (linL A hs : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ)) =
      (A : ℂ →ₗ[ℝ] ℂ).prodMap (s • LinearMap.id) := by
    ext x <;> simp [linL_apply]
  rw [this, LinearMap.det_prodMap, LinearMap.det_smul, LinearMap.det_id, Module.finrank_self]
  ring

theorem coords_linH (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (p : H3) :
    H3.coords (linH A hs p) = linL A hs (H3.coords p) := rfl

theorem measurable_linH (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) : Measurable (linH A hs) := by
  refine H3.measurableEmbedding_coords.measurable_comp_iff.1 ?_
  rw [show H3.coords ∘ linH A hs = linL A hs ∘ H3.coords from funext (coords_linH A hs)]
  exact (LinearMap.continuous_of_finiteDimensional
    (linL A hs : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))).measurable.comp
    H3.measurableEmbedding_coords.measurable

theorem vol_image_linH_of_measurable (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s)
    (hA : |LinearMap.det (A : ℂ →ₗ[ℝ] ℂ)| = s ^ 2) {S : Set H3} (hS : MeasurableSet S) :
    H3.vol (linH A hs '' S) = H3.vol S := by
  set L := linL A hs
  set B := H3.coords '' S
  have hBm : MeasurableSet B := H3.measurableEmbedding_coords.measurableSet_image.2 hS
  have himg : H3.coords '' (linH A hs '' S) = L '' B := by
    rw [image_image, image_image]; rfl
  have hLm : MeasurableSet (L '' B) := by
    rw [LinearEquiv.image_eq_preimage]
    exact (LinearMap.continuous_of_finiteDimensional
      (L.symm : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))).measurable hBm
  set f' : ℂ × ℝ →L[ℝ] ℂ × ℝ := LinearMap.toContinuousLinearMap (L : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))
  have hd : ∀ x ∈ B, HasFDerivWithinAt L f' B x := fun x _ =>
    (f'.hasFDerivAt (x := x)).hasFDerivWithinAt
  rw [H3.vol, H3.measurableEmbedding_coords.comap_apply, H3.measurableEmbedding_coords.comap_apply,
    himg, H3.coordVol, withDensity_apply _ hLm, withDensity_apply _ hBm,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul (volume.prod volume) hBm hd
      (L.injective.injOn)]
  refine setLIntegral_congr_fun hBm (fun x _ => ?_)
  have hdet : |f'.det| = s ^ 3 := by
    show |LinearMap.det (L : (ℂ × ℝ) →ₗ[ℝ] (ℂ × ℝ))| = s ^ 3
    rw [det_linL, abs_mul, hA, abs_of_pos hs]; ring
  rw [hdet, ← ENNReal.ofReal_mul (by positivity)]
  congr 1
  show s ^ 3 * ((s * x.2) ^ 3)⁻¹ = (x.2 ^ 3)⁻¹
  rw [mul_pow, mul_inv, ← mul_assoc, mul_inv_cancel₀ (by positivity), one_mul]

theorem linH_symm (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (p : H3) :
    linH A.symm (inv_pos.2 hs) (linH A hs p) = p := by
  ext
  · simp [linH]
  · simp [linH, ← mul_assoc, inv_mul_cancel₀ hs.ne']

theorem linH_symm' (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s) (p : H3) :
    linH A hs (linH A.symm (inv_pos.2 hs) p) = p := by
  ext
  · simp [linH]
  · simp [linH, ← mul_assoc, mul_inv_cancel₀ hs.ne']

/-- **`(z, t) ↦ (A z, s t)` preserves the volume of every set when `|det A| = s²`.** -/
theorem vol_image_linH (A : ℂ ≃ₗ[ℝ] ℂ) {s : ℝ} (hs : 0 < s)
    (hA : |LinearMap.det (A : ℂ →ₗ[ℝ] ℂ)| = s ^ 2) (S : Set H3) :
    H3.vol (linH A hs '' S) = H3.vol S :=
  vol_image_of_inverse (linH_symm A hs) (linH_symm' A hs) (measurable_linH A hs)
    (measurable_linH _ _) (fun _ hS => vol_image_linH_of_measurable A hs hA hS) S

end QOU.HyperbolicVolume
