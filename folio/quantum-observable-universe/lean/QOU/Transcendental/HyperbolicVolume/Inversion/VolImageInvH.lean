import QOU.Transcendental.HyperbolicVolume.Inversion.MeasurableInv3
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# The inversion of H³: `vol_image_invH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Inversion`.

Archimedean step: T3 `vol_image_invH`
-/

open MeasureTheory Set

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics in
/-- **The inversion preserves hyperbolic volume.** -/
theorem vol_image_invH {S : Set H3} (hS : MeasurableSet S) : H3.vol (invH '' S) = H3.vol S := by
  set A := H3.coords '' S with hA
  have hAm : MeasurableSet A :=
    H3.isOpenEmbedding_coords.measurableEmbedding.measurableSet_image.2 hS
  have hApos : ∀ x ∈ A, 0 < x.2 := by rintro _ ⟨q, _, rfl⟩; exact q.pos
  have hne : ∀ x ∈ A, x ≠ 0 := fun x hx h => by
    have := hApos x hx; rw [h] at this; simp at this
  have himg : H3.coords '' (invH '' S) = inv3 '' A := by
    rw [image_image, hA, image_image]; rfl
  have hB : inv3 '' A = inv3 ⁻¹' A ∩ {x | 0 < x.2} := by
    ext x; constructor
    · rintro ⟨y, hy, rfl⟩
      refine ⟨by rw [mem_preimage, inv3_inv3 y (hApos y hy)]; exact hy, ?_⟩
      show 0 < (‖y.1‖ ^ 2 + y.2 ^ 2)⁻¹ * y.2
      have := hApos y hy
      exact mul_pos (inv_pos.2 (by nlinarith [sq_nonneg ‖y.1‖])) this
    · rintro ⟨hx, hx2⟩
      exact ⟨inv3 x, hx, inv3_inv3 x hx2⟩
  have hBm : MeasurableSet (inv3 '' A) := by
    rw [hB]; exact (measurable_inv3 hAm).inter (measurableSet_lt measurable_const measurable_snd)
  have hinj : InjOn inv3 A := fun x hx y hy h => by
    rw [← inv3_inv3 x (hApos x hx), h, inv3_inv3 y (hApos y hy)]
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    himg, H3.coordVol, withDensity_apply _ hBm, withDensity_apply _ hAm,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul (volume.prod volume) hAm
      (fun x hx => (hasFDerivAt_inv3 (hne x hx)).hasFDerivWithinAt) hinj]
  refine setLIntegral_congr_fun hAm (fun x hx => ?_)
  have ht := hApos x hx
  have hr : 0 < ‖x.1‖ ^ 2 + x.2 ^ 2 := by nlinarith [sq_nonneg ‖x.1‖]
  rw [det_inv3 (hne x hx), ← ENNReal.ofReal_mul (abs_nonneg _)]
  congr 1
  rw [abs_neg, abs_of_pos (by positivity)]
  show ((‖x.1‖ ^ 2 + x.2 ^ 2)⁻¹) ^ 3 * ((((‖x.1‖ ^ 2 + x.2 ^ 2)⁻¹ * x.2)) ^ 3)⁻¹ = (x.2 ^ 3)⁻¹
  field_simp

end QOU.HyperbolicVolume
