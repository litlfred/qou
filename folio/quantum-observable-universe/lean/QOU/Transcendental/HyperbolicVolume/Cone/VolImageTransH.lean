import QOU.Transcendental.HyperbolicVolume.Cone.VolIdealTetBInv
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Volume

set_option autoImplicit false

/-!
# Ideal tetrahedra as cones: `vol_image_transH`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.Cone`.

Archimedean step: T3 `vol_image_transH`
-/

open MeasureTheory Set Complex QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The translation `z ↦ z + b` of `H³`. -/
def transH (b : ℂ) (p : H3) : H3 := ⟨p.z + b, p.t, p.pos⟩

/-- **Translations preserve hyperbolic volume**: `vol (S + b) = vol S` for every set `S`. -/
theorem vol_image_transH (b : ℂ) (S : Set H3) : H3.vol (transH b '' S) = H3.vol S := by
  have hinv : ∀ b : ℂ, ∀ p : H3, transH (-b) (transH b p) = p := fun b p => by
    ext <;> simp [transH]
  have hinv' : ∀ b : ℂ, ∀ p : H3, transH b (transH (-b) p) = p := fun b p => by
    ext <;> simp [transH]
  have hco : ∀ b : ℂ, ∀ p : H3, H3.coords (transH b p) = H3.coords p + (b, 0) := fun b p => by
    simp [transH, H3.coords]
  have hmeas : ∀ b : ℂ, Measurable (transH b) := fun b => by
    refine H3.isOpenEmbedding_coords.measurableEmbedding.measurable_comp_iff.1 ?_
    rw [show H3.coords ∘ transH b = (fun x : ℂ × ℝ => x + (b, 0)) ∘ H3.coords from
      funext (hco b)]
    exact (measurable_add_const _).comp H3.isOpenEmbedding_coords.measurableEmbedding.measurable
  refine vol_image_of_inverse (hinv b) (hinv' b) (hmeas b) (hmeas (-b)) (fun S hS => ?_) S
  set A := H3.coords '' S
  have hAm : MeasurableSet A :=
    H3.isOpenEmbedding_coords.measurableEmbedding.measurableSet_image.2 hS
  have himg : H3.coords '' (transH b '' S) = (fun x : ℂ × ℝ => x + (b, 0)) '' A := by
    rw [image_image, image_image]; congr 1; funext p; exact hco b p
  have hBm : MeasurableSet ((fun x : ℂ × ℝ => x + (b, 0)) '' A) := by
    rw [image_add_right]; exact measurable_add_const _ hAm
  rw [H3.vol, H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    H3.isOpenEmbedding_coords.measurableEmbedding.comap_apply,
    himg, H3.coordVol, withDensity_apply _ hBm, withDensity_apply _ hAm,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul (volume.prod volume) hAm
      (f := fun x : ℂ × ℝ => x + (b, 0)) (f' := fun _ => ContinuousLinearMap.id ℝ (ℂ × ℝ))
      (fun x _ => ((ContinuousLinearMap.id ℝ (ℂ × ℝ)).hasFDerivAt.add_const (b, 0)).hasFDerivWithinAt)
      (fun x _ y _ h => add_right_cancel h)]
  refine setLIntegral_congr_fun hAm (fun x _ => ?_)
  simp [ContinuousLinearMap.det]

end QOU.HyperbolicVolume
