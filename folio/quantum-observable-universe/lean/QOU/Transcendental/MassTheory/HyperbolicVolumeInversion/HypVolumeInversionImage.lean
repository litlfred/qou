import QOU.Transcendental.MassTheory.HyperbolicVolumeInversion.HypDensityInversionMul

/-!
# `HyperbolicVolumeInversion`, step 3 of 4: `hypVolume_inversion_image`

Split from `QOU.Transcendental.MassTheory.HyperbolicVolumeInversion` so that each module carries one archimedean step.
The file's overview is in `HyperbolicVolumeInversion.lean`. Statement and proof unchanged.

Archimedean step: T3 hypVolume_inversion_image
-/

namespace QOU.Archimedean.HyperbolicVolume
open MeasureTheory Set

/-- **H2 (Möbius) — `hypVolume` is invariant under inversion in the unit sphere.**
For every measurable `A` in upper half-space, `hypVolume (σ '' A) = hypVolume A`. -/
theorem hypVolume_inversion_image {A : Set (Fin 3 → ℝ)} (hA : MeasurableSet A)
    (hAH : A ⊆ upperHalfSpace) : hypVolume (inversion '' A) = hypVolume A := by
  have hder : ∀ x ∈ A, HasFDerivWithinAt inversion (inversionDeriv x) A x := fun x hx =>
    (hasFDerivAt_inversion (nsq_pos_of_mem (x := x) (hAH hx)).ne').hasFDerivWithinAt
  have hinj : InjOn inversion A := by
    intro x hx y hy hxy
    rw [← inversion_inversion (nsq_pos_of_mem (x := x) (hAH hx)).ne'.isUnit,
      ← inversion_inversion (nsq_pos_of_mem (x := y) (hAH hy)).ne'.isUnit, hxy]
  rw [hypVolume, withDensity_apply' _ _, withDensity_apply' _ _,
    lintegral_image_eq_lintegral_abs_det_fderiv_mul volume hA hder hinj]
  refine setLIntegral_congr_fun hA fun x hx => ?_
  exact hypDensity_inversion_mul (hAH hx)

end QOU.Archimedean.HyperbolicVolume
